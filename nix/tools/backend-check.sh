#!/usr/bin/env bash
# 跨编译器 conformance：用自举出来的 native 编译器跑 check 与夹具。
#
# 四个 scope（口径见 docs/reference/testing-checks.md「后端自举 conformance」）：
#   selfhost         逐成员 `check --lib --app <member> --error-format json`（整仓 = 所有成员各查一遍）
#   selfhost-stress  整仓单进程 `check --lib --app . --error-format json`（堆规模读数，不阻塞：超时记 skip）
#   parity           packages/compiler/test/corpus/pure_cross/*.vuna 在 ocaml / wasm / native 三个输出目标上对拍
#   corpus           packages/*/test/corpus 的每个夹具：负例比结构化诊断，正例要求零 error
#
# 用法:
#   backend-check --compiler native [--scope selfhost,selfhost-stress,parity,corpus] [--jobs N]
#                 [--target ocaml,wasm,native] [--filter PAT] [--compiler-bin PATH]
#                 [--keep] [--list]
#
# 依赖 PATH：wasm-tools / node / cc / ocamlopt / jq / timeout（由 `nix run .#backend-check` 注入）。
# 单条夹具命令默认 240 s 上限（VUNA_BACKEND_TIMEOUT）；selfhost 每个成员默认 1200 s
# （VUNA_BACKEND_SELFHOST_TIMEOUT，0 = 不限）；超时按失败计（selfhost-stress 记 skip）。
# selfhost 并行度是 VUNA_BACKEND_SELFHOST_JOBS（默认 1：native 单包峰值 RSS 5–6 GiB；
# 内存允许时调大，与 parity / corpus 的 --jobs 独立）。
# 失败达到 VUNA_BACKEND_MAX_FAILS（默认 0 = 不限）后停止派发剩余夹具：
# 编译器整体坏掉时跑完几百条夹具没有额外信息，只会把 job 拖到超时。
set -euo pipefail

compiler=
compiler_bin=
scopes=
targets=ocaml,wasm,native
jobs=${VUNA_BACKEND_JOBS:-8}
max_fails=${VUNA_BACKEND_MAX_FAILS:-0}
filter=
keep=0
list=0

usage() {
  sed -n '2,21p' "$0" | sed 's/^# \{0,1\}//'
  exit "${1:-0}"
}

while [ $# -gt 0 ]; do
  case $1 in
    --compiler) compiler=${2:-}; shift 2 ;;
    --compiler-bin) compiler_bin=${2:-}; shift 2 ;;
    --scope) scopes=${2:-}; shift 2 ;;
    --target) targets=${2:-}; shift 2 ;;
    --jobs) jobs=${2:-}; shift 2 ;;
    --filter) filter=${2:-}; shift 2 ;;
    --keep) keep=1; shift ;;
    --list) list=1; shift ;;
    -h|--help) usage 0 ;;
    *) printf 'backend-check: unknown argument %s\n' "$1" >&2; usage 2 ;;
  esac
done

case $compiler in
  native) ;;
  "") printf 'backend-check: --compiler native is required\n' >&2; usage 2 ;;
  *) printf 'backend-check: unknown compiler %s\n' "$compiler" >&2; exit 2 ;;
esac

if [ -z "$scopes" ]; then scopes=selfhost,parity; fi
case ",$scopes," in
  *,all,*) scopes=selfhost,parity,corpus ;;
esac

needs() {
  case ",$scopes," in *",$1,"*) return 0 ;; esac
  return 1
}

# 仓库根：向上找 test/features.toml（与 nix/build/run-tests.nix 同口径）。
repo=$PWD
while [ ! -f "$repo/test/features.toml" ]; do
  if [ "$repo" = / ]; then
    printf 'backend-check: cannot find test/features.toml (run from the vuna repo)\n' >&2
    exit 2
  fi
  repo=$(dirname "$repo")
done
base=$repo/packages/base
suite=$repo/test/suite

if [ -z "$compiler_bin" ]; then
  var="VUNA_ALT_${compiler^^}"
  compiler_bin=${!var:-}
fi
if [ -z "$compiler_bin" ] || [ ! -x "$compiler_bin" ]; then
  printf 'backend-check: compiler binary for %s not found (set VUNA_ALT_%s or --compiler-bin)\n' \
    "$compiler" "${compiler^^}" >&2
  exit 2
fi
alt=$compiler_bin

export VUNA_BASE="$base"

# 单条夹具命令上限（秒，VUNA_BACKEND_TIMEOUT 覆盖，0 = 不限）：native 后端在部分夹具上
# 会挂住（延迟 answer 的 handler，debt D101），没有超时整轮会被拖到 job 级 timeout，
# 拿不到失败清单。超时的夹具按 FAIL 计，其它夹具继续跑。
cmd_timeout=${VUNA_BACKEND_TIMEOUT:-240}
# selfhost 每个成员一条命令：native 单包在慢机 / 大包上可到 ~8.5 min；默认给 1200 s。
selfhost_timeout=${VUNA_BACKEND_SELFHOST_TIMEOUT:-1200}
# 每个成员一个编译器进程；native 侧单包峰值 RSS 5–6 GiB，默认串行（内存允许时调大）。
selfhost_jobs=${VUNA_BACKEND_SELFHOST_JOBS:-1}
run_limited() {
  if [ "$cmd_timeout" = 0 ]; then
    "$@"
  else
    timeout "$cmd_timeout" "$@"
  fi
}
run_selfhost_limited() {
  if [ "$selfhost_timeout" = 0 ]; then
    "$@"
  else
    timeout "$selfhost_timeout" "$@"
  fi
}

# 失败熔断：达到 max_fails 后立 stop 标记，剩余夹具直接记 skip（不再启动命令）。
# 计数文件用单行 append，多 worker 并发写是安全的。
fail_count_file=
stop_file=
note_fail() {
  [ "$max_fails" -gt 0 ] || return 0
  printf 'x\n' >>"$fail_count_file" 2>/dev/null || true
  if [ "$(wc -l <"$fail_count_file" 2>/dev/null || echo 0)" -ge "$max_fails" ]; then
    : >"$stop_file"
  fi
}
should_stop() { [ -n "$stop_file" ] && [ -e "$stop_file" ]; }

work=$(mktemp -d "${TMPDIR:-/tmp}/vuna-backend-check.XXXXXX")
fail_count_file="$work/fails"
stop_file="$work/stop"
: >"$fail_count_file"
cleanup() {
  if [ "$keep" = 1 ]; then
    printf 'backend-check: work dir kept at %s\n' "$work"
  else
    rm -rf "$work"
  fi
}
trap cleanup EXIT

matches_filter() {
  [ -z "$filter" ] && return 0
  case "$1" in *"$filter"*) return 0 ;; esac
  return 1
}

# ---------------------------------------------------------------------------
# selfhost：workspace 的每个成员包各跑一次机器格式 check
# ---------------------------------------------------------------------------
# 成员清单从 workspace 根的 `vuna.toml` 读（根只有 [workspace]，不是包）。成员共享调用方
# 包状态目录（VUNA_PKG_STATE），与文本格式按成员 spawn 同口径。逐成员而不是单进程：整仓单进程
# 会让所有成员的接口与中间态留在同一个堆里（native 侧 live 集到 10 GB 量级），见
# docs/reference/native-selfhost.md §4.1。
workspace_members() {
  sed -n 's/^[[:space:]]*members[[:space:]]*=[[:space:]]*\[\(.*\)\].*/\1/p' "$repo/vuna.toml" |
    tr ',' '\n' |
    sed -e 's/^[[:space:]]*"//' -e 's/"[[:space:]]*$//' -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//' |
    sed '/^$/d'
}

selfhost_one() {
  local member=$1 name out err status=0 start end ms errors
  name=$(basename "$member")
  out="$work/selfhost/$name.json"
  err="$work/selfhost/$name.err"
  start=$(date +%s%N)
  # `check` 默认只查库面；selfhost 要覆盖成员的入口闭包，所以显式带上 `--app`。
  ( cd "$repo" && run_selfhost_limited "$alt" check --lib --app "$repo/$member" --error-format json >"$out" 2>"$err" ) || status=$?
  end=$(date +%s%N)
  ms=$(( (end - start + 500000) / 1000000 ))
  if [ ! -s "$out" ]; then
    printf 'bad\t%s\t%s\tno json (exit %s)\n' "$name" "$ms" "$status" >>"$work/selfhost/results"
    sed -n '1,10p' "$err" >"$work/selfhost/$name.log" 2>&1 || true
    return 0
  fi
  errors=$(jq '[.diagnostics[] | select(.severity == "error")] | length' "$out" 2>/dev/null || echo 0)
  if [ "$errors" != 0 ] || [ "$status" != 0 ]; then
    printf 'bad\t%s\t%s\t%s error(s), exit %s\n' "$name" "$ms" "$errors" "$status" >>"$work/selfhost/results"
    jq -r '.diagnostics[] | select(.severity == "error")
           | "  \(.labels[0].span.file // "?"):\(.labels[0].span.start.line // 0): [\(.code)] \(.message)"' \
      "$out" | head -20 >"$work/selfhost/$name.log" 2>/dev/null || true
  else
    printf 'ok\t%s\t%s\n' "$name" "$ms" >>"$work/selfhost/results"
    rm -f "$out" "$err"
  fi
  return 0
}

run_selfhost() {
  local members log
  members=$(workspace_members)
  if [ -z "$members" ]; then
    printf 'FAIL selfhost: no workspace members in vuna.toml\n' >&2
    return 1
  fi
  printf '== selfhost: %s check <member> --error-format json（%s 个成员，%s 路并行，单成员 %s s）\n' \
    "$compiler" "$(printf '%s\n' "$members" | wc -l)" "$selfhost_jobs" "$selfhost_timeout"
  mkdir -p "$work/selfhost"
  : >"$work/selfhost/results"
  printf '%s\n' "$members" |
    xargs -d '\n' -P "$selfhost_jobs" -I{} bash -c 'selfhost_one "$1"' _ {} || true
  printf 'selfhost members:\n'
  sort -k2,2 "$work/selfhost/results" | while IFS=$'\t' read -r state name ms detail; do
    printf '  %-4s %-16s %7s ms %s\n' "$state" "$name" "$ms" "$detail"
  done
  for log in "$work"/selfhost/*.log; do
    [ -f "$log" ] || continue
    printf 'FAIL selfhost/%s\n' "$(basename "$log" .log)" >&2
    sed -n '1,20p' "$log" >&2
  done
  if grep -q '^bad' "$work/selfhost/results"; then
    return 1
  fi
  return 0
}

# ---------------------------------------------------------------------------
# selfhost-stress：整仓单进程（机器格式的一份文档）——成本读数，不阻塞
# ---------------------------------------------------------------------------
# 单进程把整仓的接口与中间态留在同一个堆里（native 侧 live 集到 10 GB 量级），超时是常态。
# 只有「真的报错」算失败；无 json（超时 / 崩溃）记 skip，读数照打。
run_selfhost_stress() {
  local out="$work/selfhost-stress.json" err="$work/selfhost-stress.err" status=0 start end ms errors
  start=$(date +%s%N)
  ( cd "$repo" && run_selfhost_limited "$alt" check --lib --app "$repo" --error-format json >"$out" 2>"$err" ) || status=$?
  end=$(date +%s%N)
  ms=$(( (end - start + 500000) / 1000000 ))
  if [ ! -s "$out" ]; then
    printf 'selfhost-stress: 未完成（exit %s，%s ms）\n' "$status" "$ms"
    sed -n '1,5p' "$err" >&2 || true
    return 2
  fi
  errors=$(jq '[.diagnostics[] | select(.severity == "error")] | length' "$out")
  printf 'selfhost-stress: %s ms, %s error(s)\n' "$ms" "$errors"
  if [ "$errors" != 0 ]; then
    jq -r '.diagnostics[] | select(.severity == "error")
           | "  \(.labels[0].span.file // "?"):\(.labels[0].span.start.line // 0): [\(.code)] \(.message)"' \
      "$out" | head -20 >&2
    return 1
  fi
  [ "$status" = 0 ]
}

# ---------------------------------------------------------------------------
# parity：三个输出目标逐字对拍（单文件夹具：compile + 宿主工具链执行）
# ---------------------------------------------------------------------------
parity_one() {
  local stem=$1 target=$2
  local fixture="$repo/packages/compiler/test/corpus/pure_cross/$stem.vuna"
  local outdir="$work/parity/$stem-$target" want got status=0 wantfile
  if should_stop; then
    printf 'skip\t-\t-\tstopped:parity/%s [%s]\n' "$stem" "$target"
    return 0
  fi
  # 期望输出：`.out` 是 interp/run 共享 golden，`.run.out` 是仅 run 的 golden
  # （与 suite 的 Expect 同口径）。
  wantfile="$repo/packages/compiler/test/corpus/pure_cross/$stem.out"
  [ -f "$wantfile" ] || wantfile="$repo/packages/compiler/test/corpus/pure_cross/$stem.run.out"
  if [ ! -f "$wantfile" ]; then
    printf 'FAIL parity/%s [%s]: no expected output (.out / .run.out)\n' "$stem" "$target" >&2
    printf 'bad\tparity/%s [%s]\n' "$stem" "$target"
    note_fail
    return 0
  fi
  want=$(cat "$wantfile")
  mkdir -p "$outdir"
  cp "$fixture" "$outdir/src.vuna"

  case $target in
    ocaml)
      run_limited "$alt" compile "$outdir/src.vuna" "$outdir/o" --target ocaml >"$outdir/build.log" 2>&1 || status=$?
      if [ "$status" = 0 ]; then
        ( cd "$outdir/o" && run_limited sh build.sh prog ) >>"$outdir/build.log" 2>&1 || status=$?
      fi
      if [ "$status" = 0 ]; then got=$(run_limited "$outdir/o/prog" 2>&1) || status=$?; fi
      ;;
    wasm)
      run_limited "$alt" compile "$outdir/src.vuna" "$outdir/w" --target wasm >"$outdir/build.log" 2>&1 || status=$?
      if [ "$status" = 0 ]; then
        run_limited wasm-tools parse "$outdir/w/main.wat" -o "$outdir/w/main.wasm" >>"$outdir/build.log" 2>&1 || status=$?
      fi
      if [ "$status" = 0 ]; then
        run_limited wasm-opt --enable-gc --enable-bulk-memory --enable-tail-call --enable-reference-types -g -O3 "$outdir/w/main.wasm" -o "$outdir/w/main.opt.wasm" >>"$outdir/build.log" 2>&1 && mv "$outdir/w/main.opt.wasm" "$outdir/w/main.wasm" || status=$?
      fi
      if [ "$status" = 0 ]; then
        got=$( ( cd "$outdir/w" && run_limited node "$repo/wasm-host/run.mjs" main.wasm ) 2>&1 ) || status=$?
      fi
      ;;
    native)
      run_limited "$alt" compile "$outdir/src.vuna" "$outdir/n" --target native >"$outdir/build.log" 2>&1 || status=$?
      if [ "$status" = 0 ]; then
run_limited cc -static -nostdlib -no-pie -Wl,--build-id=none -o "$outdir/n/prog" $(find "$outdir/n" -name '*.s' | sort) >>"$outdir/build.log" 2>&1 || status=$?
      fi
      if [ "$status" = 0 ]; then got=$(run_limited "$outdir/n/prog" 2>&1) || status=$?; fi
      ;;
    *) printf 'backend-check: unknown target %s\n' "$target" >&2; return 0 ;;
  esac

  if [ "$status" != 0 ]; then
    if [ "$status" = 124 ]; then
      printf 'FAIL parity/%s [%s]: timeout after %ss\n' "$stem" "$target" "$cmd_timeout" >&2
    else
      printf 'FAIL parity/%s [%s]: exit %s\n' "$stem" "$target" "$status" >&2
    fi
    sed -n '1,10p' "$outdir/build.log" >&2 || true
    printf 'bad\tparity/%s [%s]\n' "$stem" "$target"
    note_fail
    return 0
  fi
  if [ "$got" != "$want" ]; then
    printf 'FAIL parity/%s [%s]: expected [%s] got [%s]\n' "$stem" "$target" "$want" "$got" >&2
    printf 'bad\tparity/%s [%s]\n' "$stem" "$target"
    note_fail
    return 0
  fi
  printf 'ok\tparity/%s [%s]\n' "$stem" "$target"
}

# ---------------------------------------------------------------------------
# corpus：每个夹具一条 check 断言（负例比结构诊断，正例要求零 error）
# ---------------------------------------------------------------------------
# 诊断投影（与 suite 同口径：只比 (severity, code, file, line, col) 多重集）。
# `file` 只比 basename：完整路径的投影规则由 suite 的 `Expect.projFile` 负责，这里不重复实现
# （目录夹具的期望里带 cwd 前缀，逐字比会引入与后端无关的噪声）。
jq_project() {
  jq -c '
    [ .diagnostics[] | {
        severity: .severity,
        code: .code,
        file: ((.labels[0].span.file // "")
          | (if . == "" then "" else (split("/") | last) end)),
        line: (.labels[0].span.start.line // 0),
        column: (.labels[0].span.start.column // 0)
      } ] | sort_by(.file, .line, .column, .code)'
}

corpus_entry() {
  if [ -f "$1/app/Main.vuna" ]; then printf '%s\n' "$1/app/Main.vuna"
  elif [ -f "$1/lib/Main.vuna" ]; then printf '%s\n' "$1/lib/Main.vuna"
  else return 1; fi
}

corpus_one() {
  local entry=$1 expect=$2 kind=$3 label=$4 mode=$5 root=$6
  local out err status=0 got want errors use_compile=0 target
  if should_stop; then
    printf 'skip\t-\t-\tstopped:corpus/%s\n' "$label"
    return 0
  fi
  out="$work/corpus.$BASHPID.json"
  err="$work/corpus.$BASHPID.err"
  # 包模式交目录（ad-hoc 单文件与包语义不同：lib/ 模块、包诊断码）；单文件夹具交文件。
  if [ "$mode" = pkg ]; then target=$root; else target=$entry; fi

  # 期望含 codegen 阶段诊断（CG_* / phase=codegen）时改走 compile（与 suite 负例口径一致）
  if [ "$kind" = negative ] && jq -e '[.diagnostics[] | select((.code | startswith("CG_")) or .phase == "codegen")] | length > 0' "$expect" >/dev/null 2>&1; then
    use_compile=1
  fi

  if [ "$use_compile" = 1 ]; then
    ( cd "$repo" && run_limited "$alt" compile "$target" "$work/out.$BASHPID" --error-format json --warnings >"$out" 2>"$err" ) || status=$?
  else
    # `check` 默认只查库面；夹具的期望诊断同时覆盖 app 入口，必须显式开 --app。
    ( cd "$repo" && run_limited "$alt" check --lib --app "$target" --error-format json --warnings >"$out" 2>"$err" ) || status=$?
  fi

  if [ ! -s "$out" ]; then
    if [ "$status" = 124 ]; then
      printf 'FAIL corpus/%s: timeout after %ss\n' "$label" "$cmd_timeout" >&2
    else
      printf 'FAIL corpus/%s: no json document (exit %s)\n' "$label" "$status" >&2
    fi
    sed -n '1,10p' "$err" >&2 || true
    printf 'bad\tcorpus/%s\n' "$label"
    note_fail
    return 0
  fi

  if [ "$kind" = negative ]; then
    got=$(jq_project <"$out")
    want=$(jq_project <"$expect")
    if [ "$got" != "$want" ]; then
      printf 'FAIL corpus/%s: diagnostics differ\n  expected: %s\n  actual:   %s\n' \
        "$label" "$want" "$got" >&2
      printf 'bad\tcorpus/%s\n' "$label"
      note_fail
      return 0
    fi
  else
    errors=$(jq '[.diagnostics[] | select(.severity == "error")] | length' "$out")
    if [ "$errors" != 0 ]; then
      printf 'FAIL corpus/%s: %s error diagnostic(s)\n' "$label" "$errors" >&2
      jq -r '.diagnostics[] | select(.severity == "error")
             | "  \(.labels[0].span.file // "?"):\(.labels[0].span.start.line // 0): [\(.code)] \(.message)"' \
        "$out" | head -10 >&2
      printf 'bad\tcorpus/%s\n' "$label"
      note_fail
      return 0
    fi
  fi
  rm -f "$out" "$err"
  printf 'ok\tcorpus/%s\n' "$label"
}

# corpus 里只跑「程序语义」夹具：工具链家族（fmt/lint/fix/doc/cli/repl/search/codegen/cst）
# 的 `.out` 是工具输出而非程序输出；pkg_err / packages 是包诊断与多包/workspace 语义，
# 期望路径与运行方式由 suite 的包上下文夹具专门覆盖（runner 侧也无法派生进程）。
# `pure_cross` 已由 parity scope 做三端对拍，`--scope all` 里不再用 corpus 重复跑一遍。
corpus_skip_family() {
  case $1 in
    fmt|lint|fix|doc|cli|repl|search|lsp|codegen|cst|packages|pure_cross) return 0 ;;
  esac
  return 1
}

corpus_roots() {
  printf '%s\n' \
    "$repo/packages/compiler/test/corpus" \
    "$repo/packages/base/test/corpus" \
    "$repo/packages/cli/test/corpus" \
    "$repo/packages/web-cli/test/corpus"
}

corpus_family() {
  local rel
  rel=$(printf '%s\n' "$1" | sed -E 's|^.*/test/corpus/||')
  printf '%s\n' "${rel%%/*}"
}

collect_jobs() {
  local exp dir entry stem name family mode
  while IFS= read -r exp; do
    matches_filter "$exp" || continue
    family=$(corpus_family "$exp")
    if corpus_skip_family "$family"; then
      printf 'skip\t-\t-\tfamily:%s/%s\t-\t-\n' "$family" "${exp#"$repo/"}"
      continue
    fi
    dir=$(dirname "$exp")
    name=$(basename "$exp")
    if [ "$name" = expected.diag.json ]; then
      entry=$(corpus_entry "$dir") || { printf 'skip\t-\t-\tno-entry:%s\t-\t-\n' "${dir#"$repo/"}"; continue; }
      mode="pkg"
    else
      stem=${exp%.diag.json}
      if [ -f "$stem.vuna" ]; then entry=$stem.vuna; else entry=$(corpus_entry "$dir") || { printf 'skip\t-\t-\tno-entry:%s\t-\t-\n' "${dir#"$repo/"}"; continue; }; fi
      mode="file"
    fi
    printf 'negative\t%s\t%s\t%s\t%s\t%s\n' "$entry" "$exp" "${exp#"$repo/"}" "$mode" "$dir"
  done < <(find $(corpus_roots) -name '*.diag.json' | sort)

  while IFS= read -r exp; do
    matches_filter "$exp" || continue
    family=$(corpus_family "$exp")
    if corpus_skip_family "$family"; then
      printf 'skip\t-\t-\tfamily:%s/%s\t-\t-\n' "$family" "${exp#"$repo/"}"
      continue
    fi
    dir=$(dirname "$exp")
    name=$(basename "$exp")
    if [ "$name" = expected.out ]; then
      entry=$(corpus_entry "$dir") || { printf 'skip\t-\t-\tno-entry:%s\t-\t-\n' "${dir#"$repo/"}"; continue; }
      mode="pkg"
    else
      stem=${exp%.out}
      stem=${stem%.run}
      stem=${stem%.interp}
      [ -f "$stem.vuna" ] || continue
      entry=$stem.vuna
      mode="file"
    fi
    printf 'positive\t%s\t%s\t%s\t%s\t%s\n' "$entry" "$exp" "${exp#"$repo/"}" "$mode" "$dir"
  done < <(find $(corpus_roots) -name '*.out' | sort)
}

export repo base suite alt compiler targets work filter cmd_timeout selfhost_timeout selfhost_jobs
export max_fails fail_count_file stop_file
export -f run_limited run_selfhost_limited selfhost_one note_fail should_stop parity_one corpus_one corpus_entry jq_project matches_filter

if [ "$list" = 1 ]; then
  printf 'compiler: %s (%s)\nscopes: %s\ntargets: %s\n' "$compiler" "$alt" "$scopes" "$targets"
  exit 0
fi

printf 'backend-check: compiler=%s (%s)\n' "$compiler" "$alt"
results="$work/results.tsv"
: >"$results"
status=0

if needs selfhost; then
  if run_selfhost; then printf 'ok\tselfhost\n' >>"$results"; else printf 'bad\tselfhost\n' >>"$results"; status=1; fi
fi

if needs selfhost-stress; then
  rc=0
  run_selfhost_stress || rc=$?
  case $rc in
    0) printf 'ok\tselfhost-stress\n' >>"$results" ;;
    2) printf 'skip\t-\t-\tstress:incomplete\n' >>"$results" ;;
    *) printf 'bad\tselfhost-stress\n' >>"$results"; status=1 ;;
  esac
fi

if needs parity; then
  printf '== parity: %s x target(s) %s\n' "$(find "$repo/packages/compiler/test/corpus/pure_cross" -name '*.vuna' | wc -l)" "$targets"
  for fixture in "$repo"/packages/compiler/test/corpus/pure_cross/*.vuna; do
    matches_filter "$fixture" || continue
    stem=$(basename "$fixture" .vuna)
    for target in ${targets//,/ }; do printf '%s\t%s\n' "$stem" "$target"; done
  done |
    xargs -d '\n' -P "$jobs" -I{} bash -c '
      IFS=$'"'"'\t'"'"' read -r stem target <<< "{}"
      parity_one "$stem" "$target"
    ' >>"$results" || status=1
fi

if needs corpus; then
  printf '== corpus: check-only conformance\n'
  collect_jobs >"$work/corpus-jobs"
  xargs -d '\n' -P "$jobs" -I{} bash -c '
    IFS=$'"'"'\t'"'"' read -r kind entry expect label mode root <<< "{}"
    if [ "$kind" = skip ]; then printf "skip\t%s\n" "$label"; else corpus_one "$entry" "$expect" "$kind" "$label" "$mode" "$root"; fi
  ' <"$work/corpus-jobs" >>"$results" || status=1
fi

passed=$(grep -c '^ok' "$results" || true)
failed=$(grep -c '^bad' "$results" || true)
skipped=$(grep -c '^skip' "$results" || true)
printf '\nbackend-check[%s]: %s passed, %s failed, %s skipped\n' \
  "$compiler" "$passed" "$failed" "$skipped"
if should_stop; then
  printf 'backend-check: stopped after %s failure(s) (VUNA_BACKEND_MAX_FAILS); 剩余夹具未运行\n' \
    "$max_fails" >&2
fi
if [ "$failed" != 0 ]; then
  printf 'failed:\n'
  grep '^bad' "$results" | cut -f2- | sed 's/^/  /'
  exit 1
fi
exit "$status"
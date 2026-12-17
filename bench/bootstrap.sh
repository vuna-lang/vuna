#!/usr/bin/env bash
# vuna-bench: 手动性能基准（构建 / 编译 / 产物尺寸）。
# 由 `nix develop .#check -c bash bench/bootstrap.sh` 提供；默认不是 CI check，运行结果只在 --json
# 指定时写文件。读数不进仓库：`bash bench/record.sh --only bootstrap` 录到
# `~/.vuna/readings/local/`，`--check` 读它做软对比（跨机器或口径不同时只报告）。
# 基线按机器记录 meta（arch/nproc/compiler/runs/warmup），跨机器或口径不同时
# 只软告警、不阻断；--strict 也只把「同机器 + 同 compiler」的超阈值当失败。
#
# 度量对象是当前 native 管线：
#   * anchor_compile / stage1_build：锚点编译编译器源码、链接出 stage1（设置 VUNA_BOOTSTRAP 时）；
#   * stage1_compile / product_compile / product_build：stage1 编译编译器、编译并链接 CLI；
#   * self_compile / tiny_compile / dt_elab / family_compile：CLI / 单文件 / family 批量编译；
#   * artifacts：各阶段 `.s` 文本的字节 / 行数 / 行长分布。
set -euo pipefail

RUNS=3
WARMUP=1
COMPILER=vuna
JSON_OUT=""
BASELINE=""
CHECK=0
STRICT=0
THRESHOLD=20
WITH_TESTS=0
KEEP=0
STATUS=ok
VUNA_BIN=${VUNA:-${VUNAC:-vunac}}
BOOTSTRAP_BIN=${VUNA_BOOTSTRAP:-}
CC_BIN=${CC:-cc}

usage() {
  cat <<'EOF'
usage: bench/bootstrap.sh [options]

手动测量 vuna 的构建/编译性能与生成产物尺寸。请在仓库根目录运行。

options:
  --compiler vuna|bootstrap  被测编译器（默认 vuna = 当前 stage1；bootstrap = VUNA_BOOTSTRAP 锚点）
  --runs N                   计时重复次数（默认 3）
  --quick                    等价于 --runs 1、无 warmup
  --json FILE|-              写出 JSON 报告；`-` 表示只输出 JSON
  --save FILE                与 --json 相同
  --baseline FILE            与之前的 JSON 报告对比，输出 delta（jq 解析）
  --check                    读取基线（--baseline FILE，默认本机录制 bootstrap.json），
                             对超出 --threshold 的指标打印 WARN；软告警，退出 0
  --strict                   与 --check 连用：同机器、同 compiler 的 WARN 变为退出 1；
                             跨机器/口径不同以及 bench 状态失败仍只告警、不阻断
  --threshold N              性能回退阈值，百分比（默认 20）
  --with-tests               额外运行完整 suite（较慢）
  --keep                     保留临时构建目录
  -h, --help                 显示本帮助

环境：
  VUNA / VUNAC               被测编译器（默认 PATH 里的 vuna / vunac）
  VUNA_BOOTSTRAP             锚点编译器；设置后先测 anchor → stage1 链
  CC                         native 链接器（默认 cc）
  TMPDIR                     临时目录根（默认 /tmp；不可写时请指向可写目录）
EOF
}

die() {
  printf 'vuna-bench: %s\n' "$*" >&2
  exit 2
}

note() {
  printf '%s\n' "$*"
}

while [ $# -gt 0 ]; do
  case $1 in
    --compiler)
      [ $# -ge 2 ] || die "--compiler needs a value"
      COMPILER=$2
      shift 2
      ;;
    --compiler=*)
      COMPILER=${1#*=}
      shift
      ;;
    --runs)
      [ $# -ge 2 ] || die "--runs needs a value"
      RUNS=$2
      shift 2
      ;;
    --runs=*)
      RUNS=${1#*=}
      shift
      ;;
    --quick)
      RUNS=1
      WARMUP=0
      shift
      ;;
    --json | --save)
      [ $# -ge 2 ] || die "$1 needs a value"
      JSON_OUT=$2
      shift 2
      ;;
    --json=* | --save=*)
      JSON_OUT=${1#*=}
      shift
      ;;
    --baseline)
      [ $# -ge 2 ] || die "--baseline needs a value"
      BASELINE=$2
      shift 2
      ;;
    --baseline=*)
      BASELINE=${1#*=}
      shift
      ;;
    --check)
      CHECK=1
      shift
      ;;
    --strict)
      STRICT=1
      shift
      ;;
    --threshold)
      [ $# -ge 2 ] || die "--threshold needs a value"
      THRESHOLD=$2
      shift 2
      ;;
    --threshold=*)
      THRESHOLD=${1#*=}
      shift
      ;;
    --with-tests)
      WITH_TESTS=1
      shift
      ;;
    --keep)
      KEEP=1
      shift
      ;;
    -h | --help)
      usage
      exit 0
      ;;
    *) die "unknown argument: $1 (try --help)" ;;
  esac
done

case $RUNS in '' | *[!0-9]* | 0) die "--runs must be a positive integer" ;; esac
case $THRESHOLD in '' | *[!0-9]* | 0) die "--threshold must be a positive integer (percent)" ;; esac
case $COMPILER in
  vuna | stage1) COMPILER=vuna ;;
  bootstrap | stage0) COMPILER=bootstrap ;;
  *) die "--compiler must be vuna or bootstrap" ;;
esac
[ "$STRICT" = 1 ] && CHECK=1

REPO=$PWD
# 读数基线解析（本机录制）。
. "$REPO/bench/lib/readings.sh"
[ -f "$REPO/packages/tools/cli/apps/Main.vuna" ] || die "run from the repo root (cli/apps/Main.vuna not found)"
[ -d "$REPO/packages/compiler/vunac" ] || die "run from the repo root (compiler/vunac not found)"
[ -d "$REPO/packages/tools/cli/lib/Vuna" ] || die "run from the repo root (cli/lib/Vuna not found)"

abspath() {
  case $1 in
    /*) printf '%s\n' "$1" ;;
    -) printf '%s\n' "$1" ;;
    *) printf '%s\n' "$REPO/$1" ;;
  esac
}

if [ "$CHECK" = 1 ] && [ -z "$BASELINE" ]; then
  if resolve_reading bootstrap.json; then BASELINE=$READINGS_PATH; fi
  BASELINE_SOURCE=${READINGS_SOURCE:-}
else
  BASELINE_SOURCE=explicit
fi
if [ "$CHECK" = 1 ] && [ "$JSON_OUT" = "-" ]; then
  die "--check 不能与 --json - 组合（机器 JSON 与 WARN 行会混在一起）"
fi
if [ -n "$JSON_OUT" ]; then JSON_OUT=$(abspath "$JSON_OUT"); fi
if [ -n "$BASELINE" ]; then BASELINE=$(abspath "$BASELINE"); fi
if [ -n "$BASELINE" ]; then
  [ -f "$BASELINE" ] || die "baseline not found: $BASELINE"
  command -v jq >/dev/null 2>&1 || die "jq not found (use: nix develop .#check -c bash bench/bootstrap.sh)"
  jq -e . "$BASELINE" >/dev/null 2>&1 || die "baseline is not valid JSON: $BASELINE"
fi

if ! command -v "$VUNA_BIN" >/dev/null 2>&1; then
  die "compiler not found: $VUNA_BIN（用 VUNA / VUNAC 指定，或在 devShell 里跑）"
fi
if [ "$COMPILER" = bootstrap ] && [ -z "$BOOTSTRAP_BIN" ]; then
  die "--compiler bootstrap 需要 VUNA_BOOTSTRAP"
fi

TMPROOT=${TMPDIR:-/tmp}
mkdir -p "$TMPROOT" 2>/dev/null || true
WORK=$(mktemp -d "$TMPROOT/vuna-bench.XXXXXX" 2>/dev/null) || die "cannot create temp dir under $TMPROOT (set TMPDIR to a writable directory)"
cleanup() {
  if [ "$KEEP" = 1 ]; then
    printf 'vuna-bench: kept %s\n' "$WORK" >&2
  else
    rm -rf "$WORK"
  fi
}
trap cleanup EXIT
export TMPDIR=$WORK

# ---- meta（在复制前从真实仓库采集） -------------------------------------
TIMESTAMP=$(date -u +%Y-%m-%dT%H:%M:%SZ)
ARCH=$(uname -m)
NPROC=$(getconf _NPROCESSORS_ONLN 2>/dev/null || printf 'unknown')
CC_VERSION=$("$CC_BIN" --version 2>/dev/null | head -n 1 || printf 'unknown')
VUNA_VERSION=$("$VUNA_BIN" --version 2>/dev/null || printf 'unknown')
VUNA_PATH=$(command -v "$VUNA_BIN" 2>/dev/null || printf '%s' "$VUNA_BIN")
VUNA_SHA256=$(sha256sum "$VUNA_PATH" 2>/dev/null | cut -d' ' -f1 || printf 'unknown')
[ -n "$VUNA_SHA256" ] || VUNA_SHA256=unknown
SRC_FILES=$(find packages/compiler/vunac packages/tools/cli -type f -name '*.vuna' | sort)
SRC_LINES=$(cat $SRC_FILES | wc -l | tr -d ' ')
SRC_BYTES=$(cat $SRC_FILES | wc -c | tr -d ' ')

GIT_HEAD=unknown
GIT_DIRTY=unknown
if command -v git >/dev/null 2>&1 && git rev-parse --git-dir >/dev/null 2>&1; then
  GIT_HEAD=$(git rev-parse HEAD 2>/dev/null || printf 'unknown')
  GIT_STATUS=$(git status --porcelain 2>/dev/null || true)
  if [ -n "$JSON_OUT" ] && [ "$JSON_OUT" != "-" ]; then
    REL=$(realpath -m --relative-to="$REPO" "$JSON_OUT" 2>/dev/null || printf '%s' "$JSON_OUT")
    GIT_STATUS=$(printf '%s\n' "$GIT_STATUS" | grep -v -F -- "$REL" || true)
  fi
  if [ -n "$GIT_STATUS" ]; then GIT_DIRTY=true; else GIT_DIRTY=false; fi
fi

# ---- 工作副本 ------------------------------------------------------------
mkdir -p "$WORK/src"
cp -r packages vuna.toml "$WORK/src/"
# 构建期生成物（CoreState / CoreSurface）不在源码里；优先用 nix 派生，其次用仓库里的副本。
if [ -n "${VUNA_CORE_STATE:-}" ]; then
  mkdir -p "$WORK/src/packages/compiler/vunac-driver/lib/Vunac/Builtin" \
    "$WORK/src/packages/tools/toolkit-core/lib/Vuna/Toolkit"
  cp "$VUNA_CORE_STATE/CoreState.vuna" \
    "$WORK/src/packages/compiler/vunac-driver/lib/Vunac/Builtin/CoreState.vuna"
  cp "$VUNA_CORE_STATE/CoreSurface.vuna" \
    "$WORK/src/packages/tools/toolkit-core/lib/Vuna/Toolkit/CoreSurface.vuna"
fi
cd "$WORK/src"
export VUNA_BASE="$WORK/src/packages/shared/base"
export VUNA_ELAB_FULL=1
export VUNA_IFACE_WRITE_OFF=1

# 后端构建与链接（bench/lib/targets.sh 的 native 分支）。
. "$REPO/bench/lib/targets.sh"

log() {
  printf '%s\n' "$*" >>"$WORK/cmd.log"
}

run_once() {
  local t0 t1
  t0=$(date +%s%N)
  if ! "$@" >>"$WORK/cmd.log" 2>&1; then
    return 1
  fi
  t1=$(date +%s%N)
  printf '%s\n' $(((t1 - t0) / 1000000))
}

fail_cmd() {
  printf 'vuna-bench: command failed: %s\n' "$*" >&2
  tail -n 30 "$WORK/cmd.log" >&2
  exit 1
}

declare -A MEDIAN MINV MAXV RUNLIST
TIMING_KEYS=()

measure() {
  local label=$1
  shift
  local i ms vals sorted min max median
  for ((i = 0; i < WARMUP; i++)); do
    if ! run_once "$@" >/dev/null; then fail_cmd "$@"; fi
  done
  vals=""
  for ((i = 1; i <= RUNS; i++)); do
    if ! ms=$(run_once "$@"); then fail_cmd "$@"; fi
    vals="$vals $ms"
  done
  # shellcheck disable=SC2086
  sorted=$(printf '%s\n' $vals | sort -n)
  min=$(printf '%s\n' "$sorted" | head -n 1)
  max=$(printf '%s\n' "$sorted" | tail -n 1)
  median=$(printf '%s\n' "$sorted" | awk '{ a[NR] = $1 } END { if (NR % 2) print a[(NR + 1) / 2]; else print int((a[NR / 2] + a[NR / 2 + 1]) / 2) }')
  RUNLIST[$label]=$vals
  MINV[$label]=$min
  MAXV[$label]=$max
  MEDIAN[$label]=$median
  TIMING_KEYS+=("$label")
}

# 编译 + 链接一个输入（单文件或包目录）到 dir/prog。
compile_link() { # src dir
  local src=$1 dir=$2
  if ! vuna_build_target "$src" native "$dir" >&2; then
    fail_cmd "vuna compile $src"
  fi
  if ! vuna_toolchain native "$dir" >&2; then
    fail_cmd "native link $src"
  fi
}

# ---- 构建链 --------------------------------------------------------------
ANCHOR_SRC=$WORK/anchor-src
STAGE1_SRC=$WORK/stage1-src
PRODUCT_SRC=$WORK/product-src
SELF_SRC=$WORK/self-src
TINY_SRC=$WORK/tiny-src
DT_SRC=$WORK/dt-src

if [ -n "$BOOTSTRAP_BIN" ]; then
  VUNA_BIN=$BOOTSTRAP_BIN
  measure anchor_compile compile_link packages/compiler/vunac "$ANCHOR_SRC"
  STAGE1_BIN=$WORK/anchor-src/prog
  VUNA_BIN=$STAGE1_BIN
  measure stage1_compile compile_link packages/compiler/vunac "$STAGE1_SRC"
else
  STAGE1_BIN=$VUNA_BIN
fi

if [ "$COMPILER" = bootstrap ]; then
  [ -n "$BOOTSTRAP_BIN" ] || die "--compiler bootstrap 需要 VUNA_BOOTSTRAP"
  SELF_BIN=$BOOTSTRAP_BIN
else
  SELF_BIN=$STAGE1_BIN
fi
export VUNA_BIN=$SELF_BIN

measure product_compile compile_link packages/tools/cli "$PRODUCT_SRC"
measure self_compile compile_link packages/tools/cli "$SELF_SRC"

printf 'main : Int\nmain = 40 + 2\n' >tiny.vuna
measure tiny_compile compile_link tiny.vuna "$TINY_SRC"
measure dt_elab compile_link packages/compiler/vunac-elab/tests/cases/dt/family/03_compose/03_compose.vuna "$DT_SRC"

# family 批量编译（单次计时，内部循环；只编译不链接）。
cat >"$WORK/family.sh" <<'EOS'
#!/usr/bin/env bash
set -u
rm -rf "$FAMILY_OUT"
mkdir -p "$FAMILY_OUT"
: >"$FAMILY_FAIL"
for f in packages/compiler/vunac-elab/tests/cases/dt/family/*/*.vuna; do
  out="$FAMILY_OUT/$(basename "$f" .vuna)"
  if ! "$FAMILY_BIN" compile --no-print "$f" "$out" >>"$FAMILY_LOG" 2>&1; then
    printf '%s\n' "$f" >>"$FAMILY_FAIL"
  fi
done
exit 0
EOS
chmod +x "$WORK/family.sh"
export FAMILY_BIN=$SELF_BIN
export FAMILY_OUT=$WORK/family
export FAMILY_LOG=$WORK/family.log
export FAMILY_FAIL=$WORK/family.fail
: >"$WORK/family.log"
: >"$WORK/family.fail"
measure family_compile bash "$WORK/family.sh"

FAMILY_TOTAL=$(printf '%s\n' packages/compiler/vunac-elab/tests/cases/dt/family/*/*.vuna | wc -l | tr -d ' ')
FAMILY_FAILS=$(wc -l <"$WORK/family.fail" | tr -d ' ')
FAMILY_OK=$((FAMILY_TOTAL - FAMILY_FAILS))

# ---- 产物指标 ------------------------------------------------------------
declare -A SIZE
collect_s() { # key dir
  local key=$1 dir=$2
  local f list
  list=$(find "$dir" -name '*.s' -type f | LC_ALL=C sort)
  [ -n "$list" ] || return 0
  SIZE["${key}_files"]=$(printf '%s\n' "$list" | wc -l | tr -d ' ')
  SIZE["${key}_bytes"]=$(printf '%s\n' "$list" | xargs cat | wc -c | tr -d ' ')
  SIZE["${key}_lines"]=$(printf '%s\n' "$list" | xargs cat | wc -l | tr -d ' ')
  SIZE["${key}_max_line"]=$(printf '%s\n' "$list" | xargs cat | awk '{ n = length($0); if (n > m) m = n } END { print m + 0 }')
  SIZE["${key}_over120"]=$(printf '%s\n' "$list" | xargs cat | awk 'length($0) > 120 { n++ } END { print n + 0 }')
  SIZE["${key}_over500"]=$(printf '%s\n' "$list" | xargs cat | awk 'length($0) > 500 { n++ } END { print n + 0 }')
}

collect_s stage1 "$STAGE1_SRC"
collect_s product "$PRODUCT_SRC"
collect_s self "$SELF_SRC"
collect_s tiny "$TINY_SRC"

# ---- 状态 ----------------------------------------------------------------
TESTS=skipped
TESTS_SUMMARY=""
if [ "$WITH_TESTS" = 1 ]; then
  if VUNA_BASE="$REPO/packages/shared/base" VUNA=$SELF_BIN \
    "$SELF_BIN" test --all --jobs 1 >"$WORK/tests.log" 2>&1; then
    TESTS=ok
  else
    TESTS=fail
    STATUS=fail
  fi
  TESTS_SUMMARY=$(tail -n 2 "$WORK/tests.log" | tr '\n' ' ')
fi

SELF_MS=${MEDIAN[self_compile]:-0}
if [ "$SELF_MS" != 0 ]; then
  SELF_LINES_PER_SEC=$(awk -v l="$SRC_LINES" -v t="$SELF_MS" 'BEGIN { printf "%.0f", l * 1000 / t }')
  SELF_KB_PER_SEC=$(awk -v b="$SRC_BYTES" -v t="$SELF_MS" 'BEGIN { printf "%.1f", b / 1024 * 1000 / t }')
else
  SELF_LINES_PER_SEC=unknown
  SELF_KB_PER_SEC=unknown
fi

# ---- 报告 ----------------------------------------------------------------
metric_line() {
  local label=$1
  printf '  %-24s %8s %8s %8s %8s\n' "$label" "${MEDIAN[$label]}" "${MINV[$label]}" "${MAXV[$label]}" "${RUNLIST[$label]}"
}

note "== vuna-bench =="
note "compiler: $VUNA_VERSION ($COMPILER)"
note ""
printf '  %-24s %8s %8s %8s %8s\n' metric med_ms min_ms max_ms runs
for k in "${TIMING_KEYS[@]}"; do metric_line "$k"; done
note ""
printf '  %-24s %8s %8s %8s %8s\n' artifact files bytes lines max_line
for k in stage1 product self tiny; do
  [ -n "${SIZE[${k}_bytes]:-}" ] || continue
  printf '  %-24s %8s %8s %8s %8s\n' "$k" "${SIZE[${k}_files]}" "${SIZE[${k}_bytes]}" "${SIZE[${k}_lines]}" "${SIZE[${k}_max_line]}"
done

emit_json() {
  local first=1 k
  printf '{\n'
  printf '  "schema": 2,\n'
  printf '  "meta": {\n'
  printf '    "timestamp": "%s",\n' "$TIMESTAMP"
  printf '    "git_head": "%s",\n' "$GIT_HEAD"
  printf '    "git_dirty": %s,\n' "$GIT_DIRTY"
  printf '    "compiler": "%s",\n' "$(printf '%s' "$VUNA_VERSION" | sed 's/\\/\\\\/g; s/"/\\"/g')"
  printf '    "compiler_sha256": "%s",\n' "$VUNA_SHA256"
  printf '    "cc": "%s",\n' "$(printf '%s' "$CC_VERSION" | sed 's/\\/\\\\/g; s/"/\\"/g')"
  printf '    "arch": "%s",\n' "$ARCH"
  printf '    "nproc": %s,\n' "$(case $NPROC in '' | *[!0-9]*) printf 'null' ;; *) printf '%s' "$NPROC" ;; esac)"
  printf '    "runs": %s,\n' "$RUNS"
  printf '    "warmup": %s,\n' "$WARMUP"
  printf '    "compiler_kind": "%s",\n' "$COMPILER"
  printf '    "status": "%s"\n' "$STATUS"
  printf '  },\n'
  printf '  "metrics": {\n'
  for k in "${TIMING_KEYS[@]}"; do
    [ "$first" = 1 ] || printf ',\n'
    first=0
    printf '    "%s": { "median_ms": %s, "min_ms": %s, "max_ms": %s, "runs": "%s" }' \
      "$k" "${MEDIAN[$k]}" "${MINV[$k]}" "${MAXV[$k]}" "${RUNLIST[$k]# }"
  done
  printf '\n  },\n'
  printf '  "artifacts": {\n'
  first=1
  for k in stage1 product self tiny; do
    [ -n "${SIZE[${k}_bytes]:-}" ] || continue
    [ "$first" = 1 ] || printf ',\n'
    first=0
    printf '    "%s": { "files": %s, "bytes": %s, "lines": %s, "max_line": %s, "over120": %s, "over500": %s }' \
      "$k" "${SIZE[${k}_files]}" "${SIZE[${k}_bytes]}" "${SIZE[${k}_lines]}" \
      "${SIZE[${k}_max_line]}" "${SIZE[${k}_over120]}" "${SIZE[${k}_over500]}"
  done
  printf '\n  },\n'
  printf '  "summary": { "family_total": %s, "family_ok": %s, "family_fail": %s, "self_lines_per_sec": "%s", "self_kb_per_sec": "%s", "tests": "%s", "tests_summary": "%s" }\n' \
    "$FAMILY_TOTAL" "$FAMILY_OK" "$FAMILY_FAILS" "$SELF_LINES_PER_SEC" "$SELF_KB_PER_SEC" "$TESTS" "$TESTS_SUMMARY"
  printf '}\n'
}

# ---- 对比基线 ------------------------------------------------------------
judge_delta() { # cur base threshold
  awk -v c="$1" -v b="$2" -v th="$3" 'BEGIN {
    if (b + 0 == 0) { print "n/a new"; exit }
    d = (c - b) / b * 100
    if (d > th) printf "%.1f WARN\n", d; else printf "%.1f ok\n", d;
  }'
}

compare_baseline() {
  command -v jq >/dev/null 2>&1 || die "jq not found (use: nix develop .#check -c bash bench/bootstrap.sh)"
  local base_arch base_nproc base_compiler same_machine=0
  base_arch=$(jq -r '.meta.arch // "unknown"' "$BASELINE")
  base_nproc=$(jq -r '.meta.nproc // "unknown"' "$BASELINE")
  base_compiler=$(jq -r '.meta.compiler // "unknown"' "$BASELINE")
  [ "$base_arch" = "$ARCH" ] && [ "$base_nproc" = "$NPROC" ] && [ "$base_compiler" = "$VUNA_VERSION" ] && same_machine=1
  local warns=0 fails=0 ok=0 news=0
  note ""
  note "== 对比基线 =="
  note "baseline: $BASELINE（$(readings_note_source "$BASELINE_SOURCE")）"
  note "threshold: WARN ${THRESHOLD}%$([ "$same_machine" = 1 ] && printf '（同机，--strict 生效）')"
  printf '  %-24s %10s %10s %10s  %s\n' metric cur base delta result
  local k cur basev delta verdict
  for k in "${TIMING_KEYS[@]}"; do
    cur=${MEDIAN[$k]}
    basev=$(jq -r --arg k "$k" '.metrics[$k].median_ms // empty' "$BASELINE")
    if [ -z "$basev" ]; then
      printf '  %-24s %10s %10s %10s  %s\n' "$k" "$cur" "-" "-" "new"
      news=$((news + 1))
      continue
    fi
    read -r delta verdict <<<"$(judge_delta "$cur" "$basev" "$THRESHOLD")"
    case $verdict in WARN) warns=$((warns + 1)) ;; new) news=$((news + 1)) ;; *) ok=$((ok + 1)) ;; esac
    [ "$same_machine" = 1 ] || verdict="$verdict (跨机器)"
    printf '  %-24s %10s %10s %10s  %s\n' "$k" "$cur" "$basev" "${delta}%" "$verdict"
  done
  for k in stage1 product self tiny; do
    [ -n "${SIZE[${k}_bytes]:-}" ] || continue
    cur=${SIZE[${k}_bytes]}
    basev=$(jq -r --arg k "$k" '.artifacts[$k].bytes // empty' "$BASELINE")
    [ -n "$basev" ] || {
      printf '  %-24s %10s %10s %10s  %s\n' "${k}_bytes" "$cur" "-" "-" "new"
      news=$((news + 1))
      continue
    }
    read -r delta verdict <<<"$(judge_delta "$cur" "$basev" "$THRESHOLD")"
    case $verdict in WARN) warns=$((warns + 1)) ;; *) ok=$((ok + 1)) ;; esac
    printf '  %-24s %10s %10s %10s  %s\n' "${k}_bytes" "$cur" "$basev" "${delta}%" "$verdict"
  done
  note ""
  note "summary: ok=$ok warn=$warns fail=$fails new=$news"
  if [ "$fails" -gt 0 ]; then
    note "PERF-CHECK-FAIL"
    return 1
  fi
  if [ "$warns" -gt 0 ]; then
    note "PERF-CHECK-WARN（$warns 项超过 ${THRESHOLD}%）"
    [ "$STRICT" = 1 ] && [ "$same_machine" = 1 ] && return 1
    return 0
  fi
  note "PERF-CHECK-OK"
  return 0
}

if [ "$CHECK" = 1 ] && [ -z "$BASELINE" ]; then
  note "baseline: none（没有本机录制）"
  note "PERF-CHECK-NO-BASELINE（只报告本次读数；建参照用 bench/record.sh --only bootstrap）"
fi

if [ "$JSON_OUT" = "-" ]; then
  emit_json
  rc=0
  if [ "$CHECK" = 1 ] && [ -n "$BASELINE" ]; then compare_baseline >&2 || rc=$?; fi
  exit $rc
fi

if [ -n "$JSON_OUT" ]; then
  if [ "$GIT_DIRTY" = true ]; then
    note "warning: 工作树有未提交改动，基线会记 git_dirty=true（$JSON_OUT）" >&2
  fi
  emit_json >"$JSON_OUT"
  note "json: $JSON_OUT"
fi

rc=0
if [ "$CHECK" = 1 ] && [ -n "$BASELINE" ]; then compare_baseline || rc=$?; fi
exit $rc

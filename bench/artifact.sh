#!/usr/bin/env bash
# vuna-artifacts：产物基线（`nix develop .#check -c bash bench/artifact.sh`）。
#
# 与其它基准的分工：
#   * bench/run.sh    —— 生成程序的运行时（native / wasm vs 手写 C）；
#   * bench/compiler.sh / native.sh —— 工具链命令墙钟；
#   * 本脚本 —— 产物的静态指标与产出它的构建时间，按程序规模分档：
#       - 中间文本（native `.s` / wasm `main.wat`）：文件树、文件数、字节、行数；
#       - 最终二进制（`prog` / `main.wasm`）大小；
#       - 分段构建时间：`vuna compile` 的 codegen 与外部工具链（cc / wasm-tools），
#         外加一次热工具链调用（native 为重链；wasm 为重新汇编）。
#
# 用例的两端：`minimal` 是**最小可执行程序**（纯 Int，runtime + 最小 base 闭包，绝对地板），
# `hello` 是**最小效应程序**（多一层 `Base.Effect.Core` 的 handler 面）；两者一起说明产物
# 大小由闭包决定，不随源码行数走。`alloc-200` 是分配点斜率用例：每个定义恰好一个 32 字节
# 尺寸类的构造，`--check` 的字节差直接反映「每个分配点在 `.s` 里摊到多少文本」。
#
# 可比性：
#   * 生成物不含绝对路径/时间戳；build.sh 进入产物目录、用相对模块名编译。
#     `cc`/`wasm-tools` 由 flake 固定版本，所以字节/行数/文件数/二进制大小可跨机器比较；
#   * 构建耗时只与同机（arch + nproc）基线比较，且是**软判定**：尺寸 FAIL 才影响退出码，
#     耗时行只报告；基线 <100ms 的耗时行不判定（调度噪声与读数同量级）。每次构建都用
#     独立空 `VUNA_PKG_STATE`（`<dir>.store`），codegen 冷热不随宿主缓存漂移。
#
# 用法（仓库根目录）：
#   sh bench/artifact.sh                          # 测全部用例 × native
#   sh bench/artifact.sh --only hello --target all
#   sh bench/artifact.sh --check                                 # 与上一版发布的读数比
#   bash bench/record.sh --only artifacts                         # 录一份本机读数
#   sh bench/artifact.sh --check                  # 与基线比（尺寸 5% WARN / 20% FAIL）
#   sh bench/artifact.sh --quick                  # 跳过 self
#   sh bench/artifact.sh --keep                   # 保留临时构建目录（打印路径）
set -euo pipefail

RUNS=1
SIZE_THRESHOLD=5
SIZE_FAIL_THRESHOLD=20
TIMING_THRESHOLD=20
TIMING_FAIL_THRESHOLD=50
LIST=0
CHECK=0
SAVE=0
QUICK=0
KEEP=0
JSON_OUT=""
BASELINE=""
ONLY=""
TARGET=native
VUNA_BIN=${VUNA:-vuna}
CC_BIN=${CC:-cc}

usage() {
  cat <<'EOF'
usage: bench/artifact.sh [options]

在仓库根目录运行。产物指标（文件树/字节/行数/二进制）与构建时间，按规模分档。

options:
  --runs N                  每用例构建重复次数（默认 1；尺寸取最后一次，时间取中位）
  --target T                native / wasm / both / all（默认 native）
  --only CASE               只跑一个用例（可重复）：minimal / hello / defs-10 /
                            defs-100 / defs-1000 / alloc-200 / mods-10 / mods-100 / self
  --quick                   等价于跳过 self（最慢的一项）
  --list                    列出用例与目标，不测量
  --compiler PATH           被测 vuna（默认 PATH 里的 vuna / $VUNA）
  --cc PATH                 native 链接器（默认 PATH 里的 cc / $CC）
  --json FILE|-             写出 JSON 报告；`-` 表示只输出 JSON
  --baseline FILE           基线 JSON（默认取「上一版发布」的读数：$VUNA_READINGS_DIR → 本机录制）
  --check                   与基线对比；尺寸 5%/20%（FAIL 退出 1），时间 20%/50%
                            （软判定，只报告；耗时基线 <100ms 的行只报告）
  --accept PATTERN          接受某项尺寸回归（glob，匹配 <case> 或 <case>:<target>；可重复，也可用 $VUNA_ACCEPT）
  --size-threshold N        尺寸 WARN 阈值（默认 5%）
  --size-fail-threshold N   尺寸 FAIL 阈值（默认 20%）
  --timing-threshold N      耗时 WARN 阈值（默认 20%，仅同机）
  --timing-fail-threshold N 耗时 FAIL 阈值（默认 50%，仅同机）
  --keep                    保留临时目录（打印路径）
  -h, --help                显示帮助

环境：
  VUNA / CC                 工具路径
  TMPDIR                    临时目录根（默认 /tmp）
EOF
}

die() {
  printf 'vuna-artifacts: %s\n' "$*" >&2
  exit 2
}
note() {
  if [ "$JSON_OUT" = "-" ]; then printf '%s\n' "$*" >&2; else printf '%s\n' "$*"; fi
}

while [ $# -gt 0 ]; do
  case $1 in
    --runs)
      [ $# -ge 2 ] || die "--runs needs a value"
      RUNS=$2
      shift 2
      ;;
    --runs=*)
      RUNS=${1#*=}
      shift
      ;;
    --target)
      [ $# -ge 2 ] || die "--target needs a value"
      TARGET=$2
      shift 2
      ;;
    --target=*)
      TARGET=${1#*=}
      shift
      ;;
    --only)
      [ $# -ge 2 ] || die "--only needs a value"
      ONLY="$ONLY $2"
      shift 2
      ;;
    --only=*)
      ONLY="$ONLY ${1#*=}"
      shift
      ;;
    --quick)
      QUICK=1
      shift
      ;;
    --list)
      LIST=1
      shift
      ;;
    --compiler)
      [ $# -ge 2 ] || die "--compiler needs a value"
      VUNA_BIN=$2
      shift 2
      ;;
    --compiler=*)
      VUNA_BIN=${1#*=}
      shift
      ;;
    --cc)
      [ $# -ge 2 ] || die "--cc needs a value"
      CC_BIN=$2
      shift 2
      ;;
    --cc=*)
      CC_BIN=${1#*=}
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
    --accept)
      [ $# -ge 2 ] || die "--accept needs a value"
      VUNA_ACCEPT="${VUNA_ACCEPT:-}${VUNA_ACCEPT:+,}$2"
      shift 2
      ;;
    --accept=*)
      VUNA_ACCEPT="${VUNA_ACCEPT:-}${VUNA_ACCEPT:+,}${1#*=}"
      shift
      ;;
    --check)
      CHECK=1
      shift
      ;;
    --size-threshold)
      [ $# -ge 2 ] || die "--size-threshold needs a value"
      SIZE_THRESHOLD=$2
      shift 2
      ;;
    --size-threshold=*)
      SIZE_THRESHOLD=${1#*=}
      shift
      ;;
    --size-fail-threshold)
      [ $# -ge 2 ] || die "--size-fail-threshold needs a value"
      SIZE_FAIL_THRESHOLD=$2
      shift 2
      ;;
    --size-fail-threshold=*)
      SIZE_FAIL_THRESHOLD=${1#*=}
      shift
      ;;
    --timing-threshold)
      [ $# -ge 2 ] || die "--timing-threshold needs a value"
      TIMING_THRESHOLD=$2
      shift 2
      ;;
    --timing-threshold=*)
      TIMING_THRESHOLD=${1#*=}
      shift
      ;;
    --timing-fail-threshold)
      [ $# -ge 2 ] || die "--timing-fail-threshold needs a value"
      TIMING_FAIL_THRESHOLD=$2
      shift 2
      ;;
    --timing-fail-threshold=*)
      TIMING_FAIL_THRESHOLD=${1#*=}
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
for v in SIZE_THRESHOLD SIZE_FAIL_THRESHOLD TIMING_THRESHOLD TIMING_FAIL_THRESHOLD; do
  eval "case \$$v in ''|*[!0-9]*) die \"--$v must be a non-negative integer\";; esac"
done
[ "$SIZE_FAIL_THRESHOLD" -ge "$SIZE_THRESHOLD" ] || die "--size-fail-threshold must be >= --size-threshold"
[ "$TIMING_FAIL_THRESHOLD" -ge "$TIMING_THRESHOLD" ] || die "--timing-fail-threshold must be >= --timing-threshold"

case $TARGET in
  native) TARGETS="native" ;;
  wasm) TARGETS="wasm" ;;
  both | all) TARGETS="native wasm" ;;
  *) die "--target must be native, wasm, both or all" ;;
esac

REPO=$PWD
[ -d "$REPO/bench/artifacts/cases" ] || die "run from the repo root (bench/artifacts/cases not found)"
[ -d "$REPO/packages/shared/base" ] || die "run from the repo root (packages/shared/base not found)"

. "$REPO/bench/lib/targets.sh"
# 读数基线解析（上一版发布 / 本机录制）。
. "$REPO/bench/lib/readings.sh"

WASM_OPT_BIN=${WASM_OPT_BIN:-wasm-opt}
WASM_OPT_FLAGS="--enable-gc --enable-bulk-memory --enable-tail-call --enable-reference-types"
WASM_OPT_LEVEL=${WASM_OPT_LEVEL:-3}

# ---------------------------------------------------------------- 工具与临时目录
command -v "$VUNA_BIN" >/dev/null 2>&1 || die "vuna not found: $VUNA_BIN"
command -v "$CC_BIN" >/dev/null 2>&1 || die "cc not found: $CC_BIN"
WASM_RUNNER=${VUNA_WASM_RUNNER:-${WASM_RUNNER:-$REPO/wasm-host/run.mjs}}
NODE_BIN=${NODE:-node}
case " $TARGETS " in
  *" wasm "*)
    command -v wasm-tools >/dev/null 2>&1 || die "wasm-tools not found（wasm 产物需要 wasm-tools parse）"
    command -v "$WASM_OPT_BIN" >/dev/null 2>&1 || die "wasm-opt not found（wasm 产物需要 binaryen）"
    command -v "$NODE_BIN" >/dev/null 2>&1 || die "node not found（wasm 产物用 JS 宿主执行）"
    [ -f "$WASM_RUNNER" ] || die "wasm JS host runner not found: $WASM_RUNNER"
    ;;
esac

TMPROOT=${TMPDIR:-/tmp}
mkdir -p "$TMPROOT" 2>/dev/null || true
WORK=$(mktemp -d "$TMPROOT/vuna-art.XXXXXX" 2>/dev/null) || die "cannot create temp dir under $TMPROOT (set TMPDIR)"
mkdir -p "$WORK/src" "$WORK/out"
cleanup() {
  if [ "$KEEP" = 1 ]; then printf 'kept: %s\n' "$WORK" >&2; else rm -rf "$WORK"; fi
}
trap cleanup EXIT INT TERM

# 单文件用例（无 manifest 祖先）走 base-only 上下文。
export VUNA_BASE="$REPO/packages/shared/base"

# 编译 `self` 需要构建期生成的 CoreState / CoreSurface；由 nix 包装注入。
if [ -n "${VUNA_CORE_STATE:-}" ]; then
  mkdir -p "$REPO/packages/compiler/vunac-driver/lib/Vunac/Builtin" \
    "$REPO/packages/tools/toolkit-core/lib/Vuna/Toolkit"
  cp "$VUNA_CORE_STATE/CoreState.vuna" \
    "$REPO/packages/compiler/vunac-driver/lib/Vunac/Builtin/CoreState.vuna"
  cp "$VUNA_CORE_STATE/CoreSurface.vuna" \
    "$REPO/packages/tools/toolkit-core/lib/Vuna/Toolkit/CoreSurface.vuna"
fi

TIMESTAMP=$(date -u +%Y-%m-%dT%H:%M:%SZ)
ARCH=$(uname -m)
NPROC=$(getconf _NPROCESSORS_ONLN 2>/dev/null || printf 'unknown')
LOADAVG=$(cut -d' ' -f1 /proc/loadavg 2>/dev/null || printf 'unknown')
CC_VERSION=$("$CC_BIN" --version 2>/dev/null | head -n 1 || printf 'unknown')
WASM_TOOLS_VERSION=$(wasm-tools --version 2>/dev/null || printf 'unknown')
WASM_OPT_VERSION=$("$WASM_OPT_BIN" --version 2>/dev/null | head -n 1 || printf 'unknown')
VUNA_VERSION=$("$VUNA_BIN" --version 2>/dev/null || printf 'unknown')
VUNA_PATH=$(command -v "$VUNA_BIN" 2>/dev/null || printf '%s' "$VUNA_BIN")
VUNA_SHA256=$(sha256sum "$VUNA_PATH" 2>/dev/null | cut -d' ' -f1 || printf 'unknown')
[ -n "$VUNA_SHA256" ] || VUNA_SHA256=unknown
GIT_HEAD=unknown
GIT_DIRTY=false
if command -v git >/dev/null 2>&1 && git rev-parse --git-dir >/dev/null 2>&1; then
  GIT_HEAD=$(git rev-parse HEAD 2>/dev/null || printf 'unknown')
  GIT_STATUS=$(git status --porcelain 2>/dev/null || true)
  # 基线文件本身是本次输出，不计入 dirty（否则重标每次都记 git_dirty=true）。
  if [ -n "$JSON_OUT" ] && [ "$JSON_OUT" != "-" ]; then
    REL=$(realpath -m --relative-to="$PWD" "$JSON_OUT" 2>/dev/null || printf '%s' "$JSON_OUT")
    GIT_STATUS=$(printf '%s\n' "$GIT_STATUS" | grep -v -F -- "$REL" || true)
  fi
  [ -n "$GIT_STATUS" ] && GIT_DIRTY=true
fi

json_escape() {
  local s=$1
  s=${s//\\/\\\\}
  s=${s//\"/\\\"}
  s=${s//$'\n'/\\n}
  s=${s//$'\t'/\\t}
  printf '%s' "$s"
}

# ---------------------------------------------------------------- 用例
ALL_CASES="minimal hello defs-10 defs-100 defs-1000 alloc-200 mods-10 mods-100 self"
[ "$QUICK" = 1 ] && ALL_CASES=${ALL_CASES% self}
CASES=""
case_selected() {
  case " $ONLY " in
    *" $1 "*) return 0 ;;
    *) [ -z "$ONLY" ] && return 0 || return 1 ;;
  esac
}
for c in $ALL_CASES; do
  if case_selected "$c"; then CASES="$CASES $c"; fi
done
[ -n "$CASES" ] || die "no case selected (see --list)"

# self：wasm 后端不支持编译器目标，静态跳过。
case_targets() {
  local t out=""
  for t in $TARGETS; do
    [ "$1" = self ] && [ "$t" = wasm ] && continue
    out="$out $t"
  done
  printf '%s' "${out# }"
}
target_requested() {
  case " $(case_targets "$1") " in
    *" $2 "*) return 0 ;;
    *) return 1 ;;
  esac
}

# 直连左嵌套加法链：`f0 + f1 + f2 ...` 是源码里最自然的写法，`defs-N` 同时钉住
# 精化入口按表达式规模派生的预算（长算子链不报 `IC_FuelExhausted`）。
# deep 夹具：`packages/compiler/vunac/tests/cases/dt_deep`。
sum_chain() {
  local out="" t
  for t in "$@"; do
    if [ -z "$out" ]; then out="$t"; else out="$out + $t"; fi
  done
  printf '%s' "$out"
}

gen_defs() { # n out
  local n=$1 out=$2 i
  local -a terms=()
  {
    printf '%s\n' '-- 由 bench/artifact.sh 生成：N 个顶层定义（文本行数/字节斜率）。'
    for ((i = 0; i < n; i++)); do
      printf 'f%s : Int\nf%s = %s\n' "$i" "$i" "$i"
      terms+=("f$i")
    done
    printf 'main : Int\nmain = %s\n' "$(sum_chain "${terms[@]}")"
  } >"$out"
}

# 分配点斜率：每个 `bN` 恰好一个 16 字节 payload 的构造（32 字节尺寸类），
# 与运行时/闭包固定成本无关，只看「每多一个分配点，`.s` 涨多少」。
gen_allocs() { # n out
  local n=$1 out=$2 i
  local -a terms=()
  {
    printf '%s\n' '-- 由 bench/artifact.sh 生成：N 个分配点（16 字节 payload / 32 字节尺寸类）。'
    printf '%s\n' 'data Box = Box Int'
    printf '\n%s\n' 'get : Box -> Int'
    printf '%s\n' 'get (Box x) = x'
    for ((i = 0; i < n; i++)); do
      printf '\nb%s : Int -> Int\nb%s x = get (Box x)\n' "$i" "$i"
      terms+=("b$i 0")
    done
    printf '\nmain : Int\nmain = %s\n' "$(sum_chain "${terms[@]}")"
  } >"$out"
}

gen_mods() { # n dir
  local n=$1 dir=$2 i
  local -a terms=()
  mkdir -p "$dir/apps" "$dir/lib/Art"
  {
    printf '[package]\nname = "art-mods-%s"\n\n[dependencies]\nvuna-base = "../pkgs/base"\n' "$n"
  } >"$dir/vuna.toml"
  for ((i = 0; i < n; i++)); do
    printf 'module Art.Mod%s where\n\nexport value : Int\nvalue = %s\n' "$i" "$i" \
      >"$dir/lib/Art/Mod$i.vuna"
    terms+=("M$i.value")
  done
  {
    printf '%s\n' '-- 由 bench/artifact.sh 生成：N 个库模块 + 入口（文件树斜率）。'
    for ((i = 0; i < n; i++)); do printf 'import Art.Mod%s as M%s\n' "$i" "$i"; done
    printf '\nmain : Int\nmain = %s\n' "$(sum_chain "${terms[@]}")"
  } >"$dir/apps/Main.vuna"
}

prepare_case() { # case → 输入路径
  local c=$1 n
  case $c in
    minimal) printf '%s' "$REPO/bench/artifacts/cases/minimal.vuna" ;;
    hello) printf '%s' "$REPO/bench/artifacts/cases/hello.vuna" ;;
    defs-*)
      n=${c#defs-}
      gen_defs "$n" "$WORK/src/$c.vuna"
      printf '%s' "$WORK/src/$c.vuna"
      ;;
    alloc-*)
      n=${c#alloc-}
      gen_allocs "$n" "$WORK/src/$c.vuna"
      printf '%s' "$WORK/src/$c.vuna"
      ;;
    mods-*)
      n=${c#mods-}
      # base 没有外部依赖：链接进工作目录后可直接当路径依赖。
      mkdir -p "$WORK/src/pkgs"
      ln -sfn "$REPO/packages/shared/base" "$WORK/src/pkgs/base"
      gen_mods "$n" "$WORK/src/$c"
      printf '%s' "$WORK/src/$c"
      ;;
    self) printf '%s' "$REPO/packages/compiler/vunac" ;;
  esac
}

expected_output() { # case → 期望 stdout（空 = 不校验）
  local c=$1 n
  case $c in
    minimal) cat "$REPO/bench/artifacts/cases/minimal.out" ;;
    hello) cat "$REPO/bench/artifacts/cases/hello.out" ;;
    defs-*)
      n=${c#defs-}
      printf '%s\n' $((n * (n - 1) / 2))
      ;;
    alloc-*) printf '%s\n' 0 ;;
    mods-*)
      n=${c#mods-}
      printf '%s\n' $((n * (n - 1) / 2))
      ;;
    self) : ;;
  esac
}

source_bytes() {
  if [ -f "$1" ]; then
    wc -c <"$1" | tr -d ' '
  else
    find "$1" -name '*.vuna' -type f -exec cat {} + | wc -c | tr -d ' '
  fi
}
source_lines() {
  if [ -f "$1" ]; then wc -l <"$1" | tr -d ' '; else
    find "$1" -name '*.vuna' -type f -exec cat {} + | wc -l | tr -d ' '
  fi
}

# ---------------------------------------------------------------- 测量
declare -A SRC_BYTES SRC_LINES SRC_KIND \
  ART_FILES ART_BYTES ART_LINES MAX_PATH MAX_BYTES MAX_LINES \
  BIN_PATH BIN_BYTES CG_MS CG_CPU TC_MS TC_CPU TCW_MS TCW_CPU POST_MS POST_CPU RUN_OK SKIP
ORDER=()

if [ "$LIST" = 1 ]; then
  printf '  %-10s %-24s %s\n' case targets source
  for c in $CASES; do
    case $c in
      minimal) s="single-file" ;;
      hello) s="single-file" ;;
      defs-*) s="single-file (generated)" ;;
      mods-*) s="package (generated)" ;;
      self) s="package (compiler)" ;;
    esac
    printf '  %-10s %-24s %s\n' "$c" "$(case_targets "$c")" "$s"
  done
  exit 0
fi

collect_target() { # case target
  local c=$1 t=$2
  local dir=$WORK/out/$c/$t/last
  local key val
  while IFS=$'\t' read -r key val; do
    case $key in
      files) ART_FILES["$c:$t"]=$val ;;
      bytes) ART_BYTES["$c:$t"]=$val ;;
      lines) ART_LINES["$c:$t"]=$val ;;
      max_path) MAX_PATH["$c:$t"]=$val ;;
      max_bytes) MAX_BYTES["$c:$t"]=$val ;;
      max_lines) MAX_LINES["$c:$t"]=$val ;;
      binary) BIN_BYTES["$c:$t"]=$val ;;
    esac
  done < <(vuna_artifact_stats "$t" "$dir")
  BIN_PATH["$c:$t"]=$(basename "$(vuna_binary_path "$t" "$dir")")
}

for c in $CASES; do
  src=$(prepare_case "$c")
  ORDER+=("$c")
  SRC_BYTES["$c"]=$(source_bytes "$src")
  SRC_LINES["$c"]=$(source_lines "$src")
  if [ -f "$src" ]; then SRC_KIND["$c"]="single-file"; else SRC_KIND["$c"]="package"; fi
  expect=$(expected_output "$c")
  note "== $c =="

  for t in $(case_targets "$c"); do
    if ! target_requested "$c" "$t"; then continue; fi
    cg_list=""
    tc_list=""
    post_list=""
    cg_cpu_list=""
    tc_cpu_list=""
    post_cpu_list=""
    for ((r = 1; r <= RUNS; r++)); do
      dir=$WORK/out/$c/$t/last
      if [ "$r" -lt "$RUNS" ]; then dir=$WORK/out/$c/$t/r$r; fi
      # 每次构建用独立空对象库：codegen 与工具链的冷热不随宿主缓存漂移，时间列才可比。
      export VUNA_PKG_STATE="$dir.store"
      rm -rf "$VUNA_PKG_STATE"
      if ! vuna_build_target "$src" "$t" "$dir" >&2; then
        note "  $c ($t): build failed (see $dir.codegen.log / $dir.toolchain.log)"
        die "build failed: $c ($t)"
      fi
      cg_list="$cg_list $LAST_CODEGEN_MS"
      tc_list="$tc_list $LAST_TOOLCHAIN_MS"
      post_list="$post_list $LAST_POST_MS"
      [ -n "$LAST_CODEGEN_CPU_MS" ] && cg_cpu_list="$cg_cpu_list $LAST_CODEGEN_CPU_MS"
      [ -n "$LAST_TOOLCHAIN_CPU_MS" ] && tc_cpu_list="$tc_cpu_list $LAST_TOOLCHAIN_CPU_MS"
      [ -n "$LAST_POST_CPU_MS" ] && post_cpu_list="$post_cpu_list $LAST_POST_CPU_MS"
    done
    # 尺寸只在最后一次构建上收集（同一输入应逐字节一致）。
    collect_target "$c" "$t"
    CG_MS["$c:$t"]=$(vuna_median $cg_list)
    TC_MS["$c:$t"]=$(vuna_median $tc_list)
    POST_MS["$c:$t"]=$(vuna_median $post_list)
    CG_CPU["$c:$t"]=$(vuna_median $cg_cpu_list)
    TC_CPU["$c:$t"]=$(vuna_median $tc_cpu_list)
    POST_CPU["$c:$t"]=$(vuna_median $post_cpu_list)
    if ! vuna_toolchain_warm "$t" "$dir"; then die "warm toolchain failed: $c ($t)"; fi
    TCW_MS["$c:$t"]=$LAST_WARM_MS
    TCW_CPU["$c:$t"]=$LAST_WARM_CPU_MS

    if [ -n "$expect" ]; then
      actual=$(vuna_capture_target "$t" "$(vuna_binary_path "$t" "$dir")" || true)
      if [ "$actual" != "$expect" ]; then
        printf 'expected: %s\nactual:   %s\n' "$(printf '%s' "$expect" | head -c 200)" "$(printf '%s' "$actual" | head -c 200)" >&2
        die "output mismatch: $c ($t)"
      fi
      RUN_OK["$c:$t"]=true
    else
      RUN_OK["$c:$t"]=skipped
    fi

    note "  $(printf '%-7s files=%-4s text=%-9s lines=%-7s max=%-9s binary=%-8s cg=%-6s tc=%-6s opt=%-6s warm=%-6s cpu(cg/tc/opt)=%s/%s/%s' \
      "$t" "${ART_FILES["$c:$t"]}" "${ART_BYTES["$c:$t"]}" "${ART_LINES["$c:$t"]}" \
      "${MAX_BYTES["$c:$t"]}" "${BIN_BYTES["$c:$t"]}" "${CG_MS["$c:$t"]}" "${TC_MS["$c:$t"]}" "${POST_MS["$c:$t"]}" "${TCW_MS["$c:$t"]}" \
      "${CG_CPU["$c:$t"]:-n/a}" "${TC_CPU["$c:$t"]:-n/a}" "${POST_CPU["$c:$t"]:-n/a}")"
  done
  if [ "$c" = self ]; then
    case " $TARGETS " in
      *" wasm "*) note "  wasm skipped (backend does not target the compiler)" ;;
    esac
  fi
done

# ---------------------------------------------------------------- JSON
emit_tree() { # target dir
  local target=$1 dir=$2 first=1 rel b l
  while IFS=$'\t' read -r rel b l; do
    [ "$first" = 1 ] || printf ', '
    first=0
    printf '{ "path": "%s", "bytes": %s, "lines": %s }' "$(json_escape "$rel")" "$b" "$l"
  done < <(vuna_artifact_tree "$target" "$dir")
}

emit_backend_json() { # case target
  local c=$1 t=$2 indent='          '
  local dir=$WORK/out/$c/$t/last
  printf '%s"%s": {\n' "$indent" "$t"
  printf '%s  "artifact": { "files": %s, "bytes": %s, "lines": %s, "max_file": { "path": "%s", "bytes": %s, "lines": %s }, "tree": [' \
    "$indent" "${ART_FILES["$c:$t"]}" "${ART_BYTES["$c:$t"]}" "${ART_LINES["$c:$t"]}" \
    "$(json_escape "${MAX_PATH["$c:$t"]}")" "${MAX_BYTES["$c:$t"]}" "${MAX_LINES["$c:$t"]}"
  emit_tree "$t" "$dir"
  printf '] },\n'
  printf '%s  "binary": { "path": "%s", "bytes": %s },\n' \
    "$indent" "${BIN_PATH["$c:$t"]}" "${BIN_BYTES["$c:$t"]}"
  printf '%s  "build": { "codegen_ms": %s, "codegen_cpu_ms": %s, "toolchain_ms": %s, "toolchain_cpu_ms": %s, "postprocess_ms": %s, "postprocess_cpu_ms": %s, "toolchain_warm_ms": %s, "toolchain_warm_cpu_ms": %s },\n' \
    "$indent" "${CG_MS["$c:$t"]}" "${CG_CPU["$c:$t"]:-null}" \
    "${TC_MS["$c:$t"]}" "${TC_CPU["$c:$t"]:-null}" \
    "${POST_MS["$c:$t"]}" "${POST_CPU["$c:$t"]:-null}" \
    "${TCW_MS["$c:$t"]}" "${TCW_CPU["$c:$t"]:-null}"
  if [ "${RUN_OK["$c:$t"]}" = skipped ]; then
    printf '%s  "run": { "ok": "skipped" }\n' "$indent"
  else
    printf '%s  "run": { "ok": true }\n' "$indent"
  fi
  printf '%s}' "$indent"
}

emit_json() {
  printf '{\n'
  printf '  "schema": 1,\n'
  printf '  "meta": {\n'
  printf '    "timestamp": "%s",\n' "$TIMESTAMP"
  printf '    "git_head": "%s",\n' "$GIT_HEAD"
  printf '    "git_dirty": %s,\n' "$GIT_DIRTY"
  printf '    "compiler": "%s",\n' "$(json_escape "$VUNA_VERSION")"
  printf '    "compiler_sha256": "%s",\n' "$(json_escape "$VUNA_SHA256")"
  printf '    "cc": "%s",\n' "$(json_escape "$CC_VERSION")"
  printf '    "wasm_tools": "%s",\n' "$(json_escape "$WASM_TOOLS_VERSION")"
  printf '    "wasm_opt": "%s",\n' "$(json_escape "$WASM_OPT_VERSION")"
  printf '    "arch": "%s",\n' "$(json_escape "$ARCH")"
  printf '    "nproc": %s,\n' "$(case $NPROC in '' | *[!0-9]*) printf 'null' ;; *) printf '%s' "$NPROC" ;; esac)"
  printf '    "loadavg": "%s",\n' "$(json_escape "$LOADAVG")"
  printf '    "runs": %s,\n' "$RUNS"
  printf '    "target": "%s"\n' "$TARGET"
  printf '  },\n'
  printf '  "cases": {\n'
  local first_c=1 c t first_t
  for c in "${ORDER[@]}"; do
    [ "$first_c" = 1 ] || printf ',\n'
    first_c=0
    printf '    "%s": {\n' "$c"
    printf '      "source": { "kind": "%s", "bytes": %s, "lines": %s },\n' \
      "${SRC_KIND["$c"]}" "${SRC_BYTES["$c"]}" "${SRC_LINES["$c"]}"
    printf '      "targets": {\n'
    first_t=1
    for t in $(case_targets "$c"); do
      if ! target_requested "$c" "$t"; then continue; fi
      [ "$first_t" = 1 ] || printf ',\n'
      first_t=0
      emit_backend_json "$c" "$t"
    done
    if [ "$c" = self ]; then
      case " $TARGETS " in
        *" wasm "*)
          [ "$first_t" = 1 ] || printf ',\n'
          printf '        "wasm": { "skip_reason": "backend does not target the compiler" }'
          ;;
      esac
    fi
    printf '\n      }\n'
    printf '    }'
  done
  printf '\n  }\n}\n'
}

# ---------------------------------------------------------------- 对比基线
judge_delta() { # cur base threshold fail
  awk -v c="$1" -v b="$2" -v th="$3" -v ft="$4" 'BEGIN {
    if (b + 0 == 0) { print "n/a new"; exit }
    d = (c - b) / b * 100
    if (d > ft) printf "%.1f FAIL\n", d;
    else if (d > th) printf "%.1f WARN\n", d;
    else printf "%.1f ok\n", d;
  }'
}

base_value() { # case target jq-expression
  jq -r --arg c "$1" --arg t "$2" ".cases[\$c].targets[\$t] | $3 // empty" "$BASELINE"
}

compare_baseline() {
  command -v jq >/dev/null 2>&1 || die "jq not found (use: nix develop .#check -c bash bench/artifact.sh)"
  [ -f "$BASELINE" ] || die "baseline not found: $BASELINE"
  jq -e . "$BASELINE" >/dev/null 2>&1 || die "baseline is not valid JSON: $BASELINE"

  local base_arch base_nproc base_load
  base_arch=$(jq -r '.meta.arch // "unknown"' "$BASELINE")
  base_nproc=$(jq -r '.meta.nproc // "unknown"' "$BASELINE")
  base_load=$(jq -r '.meta.loadavg // "unknown"' "$BASELINE")
  local same_machine=0
  [ "$base_arch" = "$ARCH" ] && [ "$base_nproc" = "$NPROC" ] && same_machine=1
  local same_arch=0
  [ "$base_arch" = "$ARCH" ] && same_arch=1

  note ""
  note "== 对比基线 =="
  note "baseline: $BASELINE（$(readings_note_source "$BASELINE_SOURCE")）"
  note "size: WARN ${SIZE_THRESHOLD}% / FAIL ${SIZE_FAIL_THRESHOLD}%；timing: WARN ${TIMING_THRESHOLD}% / FAIL ${TIMING_FAIL_THRESHOLD}%（同机才判）"
  note "loadavg: 当前 ${LOADAVG} / 基线 ${base_load}"

  local size_warn=0 size_fail=0 time_warn=0 time_fail=0 news=0 missing=0 ok=0 accepts=0
  local c t key cur basev delta verdict
  local -a size_keys=(artifact.bytes artifact.files artifact.lines binary.bytes)
  local suffix cur_c cur_w base_c base_w cpu_key wall_key
  printf '  %-10s %-11s %-20s %12s %12s %9s  %s\n' case target metric cur base delta result
  for c in "${ORDER[@]}"; do
    for t in $(case_targets "$c"); do
      if ! target_requested "$c" "$t"; then continue; fi
      for key in "${size_keys[@]}"; do
        case $key in
          artifact.bytes) cur=${ART_BYTES["$c:$t"]:-} ;;
          artifact.files) cur=${ART_FILES["$c:$t"]:-} ;;
          artifact.lines) cur=${ART_LINES["$c:$t"]:-} ;;
          binary.bytes) cur=${BIN_BYTES["$c:$t"]:-} ;;
        esac
        basev=$(base_value "$c" "$t" ".$key")
        if [ -z "$basev" ]; then
          printf '  %-10s %-11s %-20s %12s %12s %9s  %s\n' "$c" "$t" "$key" "$cur" "-" "-" "new"
          news=$((news + 1))
          continue
        fi
        if [ "$key" = binary.bytes ] && [ "$same_arch" != 1 ]; then
          printf '  %-10s %-11s %-20s %12s %12s %9s  %s\n' "$c" "$t" "$key" "$cur" "$basev" "-" "arch-mismatch"
          continue
        fi
        read -r delta verdict <<<"$(judge_delta "$cur" "$basev" "$SIZE_THRESHOLD" "$SIZE_FAIL_THRESHOLD")"
        if [ "$verdict" = WARN ] || [ "$verdict" = FAIL ]; then
          if readings_accepted "$c" "$t"; then verdict=accepted; fi
        fi
        case $verdict in WARN) size_warn=$((size_warn + 1)) ;; FAIL) size_fail=$((size_fail + 1)) ;; new) news=$((news + 1)) ;; accepted) accepts=$((accepts + 1)) ;; *) ok=$((ok + 1)) ;; esac
        printf '  %-10s %-11s %-20s %12s %12s %8s%%  %s\n' "$c" "$t" "$key" "$cur" "$basev" "$delta" "$verdict"
      done
      for suffix in codegen toolchain postprocess toolchain_warm; do
        case $suffix in
          codegen)
            cur_c=${CG_CPU["$c:$t"]:-}
            cur_w=${CG_MS["$c:$t"]:-}
            ;;
          toolchain)
            cur_c=${TC_CPU["$c:$t"]:-}
            cur_w=${TC_MS["$c:$t"]:-}
            ;;
          postprocess)
            cur_c=${POST_CPU["$c:$t"]:-}
            cur_w=${POST_MS["$c:$t"]:-}
            ;;
          toolchain_warm)
            cur_c=${TCW_CPU["$c:$t"]:-}
            cur_w=${TCW_MS["$c:$t"]:-}
            ;;
        esac
        cpu_key="build.${suffix}_cpu_ms"
        wall_key="build.${suffix}_ms"
        base_c=$(base_value "$c" "$t" ".$cpu_key")
        base_w=$(base_value "$c" "$t" ".$wall_key")
        if [ -n "$cur_c" ] && [ -n "$base_c" ]; then
          key=$cpu_key
          cur=$cur_c
          basev=$base_c
        elif [ -n "$cur_w" ] && [ -n "$base_w" ]; then
          key=$wall_key
          cur=$cur_w
          basev=$base_w
        else
          key=$wall_key
          cur=$cur_w
          basev=""
        fi
        if [ -z "$basev" ]; then
          printf '  %-10s %-11s %-20s %12s %12s %9s  %s\n' "$c" "$t" "$key" "$cur" "-" "-" "new"
          news=$((news + 1))
          continue
        fi
        if [ "$same_machine" != 1 ]; then
          printf '  %-10s %-11s %-20s %12s %12s %9s  %s\n' "$c" "$t" "$key" "$cur" "$basev" "-" "different-machine"
          continue
        fi
        # 亚 100ms 的耗时读数噪声与进程调度同量级，只报告不判定。
        if [ "$basev" -lt 100 ] 2>/dev/null; then
          printf '  %-10s %-11s %-20s %12s %12s %9s  %s\n' "$c" "$t" "$key" "$cur" "$basev" "-" "below-100ms"
          continue
        fi
        read -r delta verdict <<<"$(judge_delta "$cur" "$basev" "$TIMING_THRESHOLD" "$TIMING_FAIL_THRESHOLD")"
        case $verdict in WARN) time_warn=$((time_warn + 1)) ;; FAIL) time_fail=$((time_fail + 1)) ;; new) news=$((news + 1)) ;; *) ok=$((ok + 1)) ;; esac
        printf '  %-10s %-11s %-20s %12s %12s %8s%%  %s\n' "$c" "$t" "$key" "$cur" "$basev" "$delta" "$verdict"
      done
    done
  done

  # 基线里有、本次没跑（--only / --target 过滤）的用例只报告。
  local missing_names=""
  while read -r c; do
    [ -n "$c" ] || continue
    case " $CASES " in *" $c "*) ;; *) missing_names="$missing_names $c" ;; esac
  done < <(jq -r '.cases | keys[]' "$BASELINE")
  if [ -n "$missing_names" ]; then
    missing=$(printf '%s\n' $missing_names | wc -w | tr -d ' ')
    note "missing (本次未跑):$missing_names"
  fi

  note ""
  note "summary: size ok=$ok warn=$size_warn fail=$size_fail accepted=$accepts; timing warn=$time_warn fail=$time_fail（软，不影响退出码）; new=$news missing=$missing"
  if [ "$size_fail" -gt 0 ]; then
    note "PERF-CHECK-FAIL（尺寸 $size_fail 项超过阈值）"
    return 1
  fi
  if [ "$size_warn" -gt 0 ] || [ "$time_warn" -gt 0 ] || [ "$time_fail" -gt 0 ]; then
    note "PERF-CHECK-WARN（尺寸 $size_warn 项 / 耗时 $((time_warn + time_fail)) 项超过 WARN 阈值）"
    return 0
  fi
  note "PERF-CHECK-OK"
  return 0
}

# ---------------------------------------------------------------- 输出
if [ -n "$CHECK" ] && [ -z "$BASELINE" ]; then
  if resolve_reading artifacts.json; then BASELINE=$READINGS_PATH; fi
  BASELINE_SOURCE=${READINGS_SOURCE:-}
else
  BASELINE_SOURCE=explicit
fi

if [ "$CHECK" = 1 ] && [ -z "$BASELINE" ]; then
  note "baseline: none（没有发布读数 / 本机录制）"
  note "PERF-CHECK-NO-BASELINE（只报告本次读数；建参照用 bench/record.sh 或 scripts/release/readings.sh fetch）"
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

#!/usr/bin/env bash
# vuna-perf：生成程序运行时基准（`nix develop -c bash bench/run.sh`）。
#
# 与 bench/bootstrap.sh 的分工：bootstrap.sh 测构建链各阶段；本脚本以生产/观测两趟测
# 每个 tier 示例的产物尺寸、编译器构建与生成程序运行时。
#
# 两趟口径（同一 stage2 编译器）：
#   * 生产趟（默认）：每个 tier 的 vuna 示例按 `--opt 3` 构建并运行，只收时间/空间指标：
#     最终二进制字节、编译器构建 wall/CPU/峰值 RSS（外部工具链单列）、生成程序运行
#     wall/CPU/峰值 RSS；不统计 `.s`/`.wat` 文本，也不在计时样本里打开 GC 诊断。
#   * 观测趟（`--obs`）：同一编译器/优化级别、独立空 store 重新构建，开 `VUNA_OBS`
#     收编译器 counter 次数（`ph:"C"`，不含时间字段），并单独跑一次程序收 GC 分配/
#     回收次数；输出独立报告，不参与生产基线的阈值。
#
# 口径：
#   * 每个 benchmark 是 `bench/programs/t<N>/<name>/<name>.vuna`；`.out` 是 golden；
#     同目录 `<name>.c` 是可选的手写 C 对照；`t<N>` 是机制分层（见 `bench/programs/TIERS.md`）。
#   * 可选 `<name>.bench` sidecar（`key=value`）：
#       repeat=N      每次计时采样内重复运行 N 次（默认 1；小项 / 启动成本用）
#       ops=N         该程序一次运行的代表性操作数（默认 0 = 不报 ns/op）
#       targets=a,b   只在这些 target 上跑（native / wasm；默认全部）
#       c=path        额外参与 C 对照链接的 C 源（相对 case 所在目录）
#       n=N           C 对照的 argv（有 <name>.c 时用）
#       cc_flags=...  C 对照的额外 cc 参数
#       timeout_x=N   运行超时 = N × 参照耗时（缺省按 tier）
#       timeout_ms=N  绝对运行超时
#       skip=1        不参与默认集合
#   * `--target` 选择被测后端：native（默认）/ wasm / both / all。
#   * 每个样本由 `bench/lib/timestat` 一次运行同时给出三个指标：墙钟（CLOCK_MONOTONIC）、
#     CPU（wait4 rusage 的 user+sys，微秒级）、峰值 RSS（ru_maxrss）；每项先 warmup 再跑
#     --runs 个样本，墙钟与 CPU 取中位数、RSS 取最大值。
#   * native 进程由入口自带栈运行（默认 512 MiB 虚拟，独立于 `ulimit -s`）；`stack_policy`
#     记进 JSON。
#   * 对照列：手写 C（`c_ref`，有 `.c` 就测）。被测后端对 C 给 `vs_c` 的墙钟、CPU、RSS
#     三套比值；没有 C 对照的用例只记录绝对值。wasm 先减掉固定地板（空 node 进程的墙钟 /
#     CPU / RSS），另记 wasm 线性内存。
#   * 每个后端另记最终二进制 `artifact.binary_bytes`（wasm 是 `wasm_bytes`）、构建
#     `build{codegen_ms,codegen_cpu_ms,codegen_rss_kb,toolchain_ms,toolchain_cpu_ms,
#     toolchain_rss_kb,postprocess_ms,postprocess_cpu_ms}`（二进制由 flake 固定工具链生成，
#     大小跨机器可比；耗时/RSS 只同机可比，负载波动时看 CPU）。
#   * 基线是上一版发布的读数（`readings-<version>-…`，见 bench/lib/readings.sh 的解析顺序）；
#     `--check` 只比本次实际跑的 target / benchmark，并报告 `new` / `missing`。
#   * `--ratio-only`（发布门禁口径）：只判 `vs_c` 的 CPU / RSS ratio 与产物字节，墙钟与
#     绝对毫秒只报告。
set -euo pipefail

RUNS=3
WARMUP=1
THRESHOLD=20
FAIL_THRESHOLD=50
ARTIFACT_THRESHOLD=20
STRICT=0
RATIO_ONLY=0
# ratio-only 下 CPU ratio 的 FAIL 阈值：CPU 时间随频率 / 宿主负载整体漂移，小项尤其不稳，
# 硬门只收灾难级回退（2×）；RSS 与产物尺寸仍用普通阈值。
RATIO_CPU_FAIL_THRESHOLD=200
LIST=0
JSON_OUT=""
BASELINE=""
CHECK=0
ONLY=""
TIER_FILTER=""
C_REF=auto
OBS_MODE=0
OBS_LEVEL=${VUNA_OBS_LEVEL:-2}
TARGET=native
STORE_MODE=isolated
# 运行超时：每个 case 用参照实现（手写 C；没有 C 时用第一个被测后端）的实测时间推导，
# 0 = 不限。`timeout_x` 的缺省按 tier 给（见 tier_timeout_x）。
RUN_TIMEOUT_MS=0
PROBE_TIMEOUT_MS=10000
TIMEOUT_X=0
TIMEOUT_MIN_MS=1000
TIMEOUT_MAX_MS=30000
VUNA_BIN=${VUNA:-${VUNA_STAGE0:-vuna}}
CC_BIN=${CC:-cc}

usage() {
  cat <<'EOF'
usage: bench/run.sh [options]

在仓库根目录运行。默认测量全部基准并打印表格。

options:
  --runs N               采样数（每个样本同时给墙钟 / CPU / 峰值 RSS，默认 3）
  --warmup N             计时前预热次数（默认 1；golden 校验那次也计一次）
  --target T             被测后端：native / wasm / both / all（默认 native）
  --only NAME            只跑一个基准（可重复）
  --tier T               只跑某个机制层（如 t1；可重复）
  --c-ref MODE           手写 C 对照：auto（有 <name>.c 就跑，默认）/ on / off
  --obs                  观测趟：原生 counter 次数 + 程序 GC 分配/回收（独立 JSON 报告）
  --obs-level N          `--obs` 的 VUNA_OBS 级别（默认 2）
  --isolate-store        每次运行用 $WORK/store 的独立空对象库（默认；避免复用旧编译器产物）
  --shared-store         复用调用方的 VUNA_PKG_STATE（快，但跨编译器改动会读到旧产物）
  --timeout-x N          golden 校验超时 = N × 参照实现耗时（默认按 tier：t5/t6/t10 为 5，其余 3）
  --timeout-min-ms N     超时下限（默认 1000）
  --timeout-max-ms N     超时上限（默认 30000）
  --probe-timeout-ms N   参照实现自身的探测超时（默认 10000）
  --list                 列出自动发现的基准与 sidecar 元数据，不测量
  --compiler PATH        被测 vuna（默认 PATH 里的 vuna / $VUNA）
  --cc PATH              native 链接器（默认 PATH 里的 cc / $CC）
  --json FILE|-          写出 JSON 报告；`-` 表示只输出 JSON
  --baseline FILE        基线 JSON（默认取「上一版发布」的读数：$VUNA_READINGS_DIR → 本机录制）
  --check                与基线对比；默认软告警（WARN），--strict 时 exit 1
  --accept PATTERN       接受某项回归（glob，匹配 <name> 或 <name>:<target>；可重复，也可用 $VUNA_ACCEPT）
  --ratio-only           比 vs_c / 产物尺寸，不比绝对毫秒；CPU ratio 只判灾难级（默认 2×）
  --ratio-cpu-fail-threshold N  ratio-only 下 CPU ratio 的 FAIL 阈值（默认 200）
  --threshold N          WARN 阈值，百分比（默认 20）
  --fail-threshold N     FAIL 阈值，百分比（默认 50；超过即 exit 1）
  --artifact-threshold N 产物字节数 WARN 阈值，百分比（默认 20；0 关闭）
  --strict               WARN 也 exit 1
  -h, --help             显示帮助

环境：
  VUNA / CC             工具路径（编译器使用随包携带的内置库）
  TMPDIR                 临时目录根
EOF
}

die() {
  printf 'vuna-perf: %s\n' "$*" >&2
  exit 2
}

note() {
  # `--json -` 要求 stdout 只有 JSON；进度与检查都走 stderr。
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
    --warmup)
      [ $# -ge 2 ] || die "--warmup needs a value"
      WARMUP=$2
      shift 2
      ;;
    --warmup=*)
      WARMUP=${1#*=}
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
    --tier)
      [ $# -ge 2 ] || die "--tier needs a value"
      TIER_FILTER="$TIER_FILTER $2"
      shift 2
      ;;
    --tier=*)
      TIER_FILTER="$TIER_FILTER ${1#*=}"
      shift
      ;;
    --isolate-store)
      STORE_MODE=isolated
      shift
      ;;
    --shared-store)
      STORE_MODE=shared
      shift
      ;;
    --c-ref)
      [ $# -ge 2 ] || die "--c-ref needs a value"
      C_REF=$2
      shift 2
      ;;
    --c-ref=*)
      C_REF=${1#*=}
      shift
      ;;
    --no-c-ref)
      C_REF=off
      shift
      ;;
    --obs)
      OBS_MODE=1
      shift
      ;;
    --obs-level)
      [ $# -ge 2 ] || die "--obs-level needs a value"
      OBS_LEVEL=$2
      shift 2
      ;;
    --obs-level=*)
      OBS_LEVEL=${1#*=}
      shift
      ;;
    --timeout-x)
      [ $# -ge 2 ] || die "--timeout-x needs a value"
      TIMEOUT_X=$2
      shift 2
      ;;
    --timeout-x=*)
      TIMEOUT_X=${1#*=}
      shift
      ;;
    --timeout-min-ms)
      [ $# -ge 2 ] || die "--timeout-min-ms needs a value"
      TIMEOUT_MIN_MS=$2
      shift 2
      ;;
    --timeout-min-ms=*)
      TIMEOUT_MIN_MS=${1#*=}
      shift
      ;;
    --timeout-max-ms)
      [ $# -ge 2 ] || die "--timeout-max-ms needs a value"
      TIMEOUT_MAX_MS=$2
      shift 2
      ;;
    --timeout-max-ms=*)
      TIMEOUT_MAX_MS=${1#*=}
      shift
      ;;
    --probe-timeout-ms)
      [ $# -ge 2 ] || die "--probe-timeout-ms needs a value"
      PROBE_TIMEOUT_MS=$2
      shift 2
      ;;
    --probe-timeout-ms=*)
      PROBE_TIMEOUT_MS=${1#*=}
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
    --ratio-only)
      RATIO_ONLY=1
      shift
      ;;
    --ratio-cpu-fail-threshold)
      [ $# -ge 2 ] || die "--ratio-cpu-fail-threshold needs a value"
      RATIO_CPU_FAIL_THRESHOLD=$2
      shift 2
      ;;
    --ratio-cpu-fail-threshold=*)
      RATIO_CPU_FAIL_THRESHOLD=${1#*=}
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
    --fail-threshold)
      [ $# -ge 2 ] || die "--fail-threshold needs a value"
      FAIL_THRESHOLD=$2
      shift 2
      ;;
    --fail-threshold=*)
      FAIL_THRESHOLD=${1#*=}
      shift
      ;;
    --artifact-threshold)
      [ $# -ge 2 ] || die "--artifact-threshold needs a value"
      ARTIFACT_THRESHOLD=$2
      shift 2
      ;;
    --artifact-threshold=*)
      ARTIFACT_THRESHOLD=${1#*=}
      shift
      ;;
    --strict)
      STRICT=1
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
case $WARMUP in *[!0-9]*) die "--warmup must be a non-negative integer" ;; esac
case $THRESHOLD in '' | *[!0-9]* | 0) die "--threshold must be a positive integer (percent)" ;; esac
case $FAIL_THRESHOLD in '' | *[!0-9]* | 0) die "--fail-threshold must be a positive integer (percent)" ;; esac
case $ARTIFACT_THRESHOLD in *[!0-9]*) die "--artifact-threshold must be a non-negative integer (percent)" ;; esac
case $TIMEOUT_X in *[!0-9]*) die "--timeout-x must be a non-negative integer" ;; esac
case $TIMEOUT_MIN_MS in '' | *[!0-9]*) die "--timeout-min-ms must be a non-negative integer" ;; esac
case $TIMEOUT_MAX_MS in '' | *[!0-9]*) die "--timeout-max-ms must be a non-negative integer" ;; esac
case $PROBE_TIMEOUT_MS in '' | *[!0-9]*) die "--probe-timeout-ms must be a non-negative integer" ;; esac
case $OBS_LEVEL in '' | *[!0-9]*) die "--obs-level must be a non-negative integer" ;; esac
[ "$FAIL_THRESHOLD" -ge "$THRESHOLD" ] || die "--fail-threshold must be >= --threshold"
case $RATIO_CPU_FAIL_THRESHOLD in '' | *[!0-9]*) die "--ratio-cpu-fail-threshold must be a non-negative integer (percent)" ;; esac
[ "$RATIO_CPU_FAIL_THRESHOLD" -ge "$THRESHOLD" ] || die "--ratio-cpu-fail-threshold must be >= --threshold"
case $TARGET in
  native) TARGETS="native" ;;
  wasm) TARGETS="wasm" ;;
  both | all) TARGETS="native wasm" ;;
  *) die "--target must be native, wasm, both or all" ;;
esac
if [ "$OBS_MODE" = 1 ] && [ "$TARGET" != native ]; then
  die "--obs 目前只支持 --target native"
fi

REPO=$PWD
[ -d "$REPO/bench/programs" ] || die "run from the repo root (bench/programs not found)"
[ -d "$REPO/packages/base" ] || die "run from the repo root (packages/base not found)"

# 后端构建与产物度量。
. "$REPO/bench/lib/targets.sh"
# 读数基线解析（上一版发布 / 本机录制）。
. "$REPO/bench/lib/readings.sh"

# ---------------------------------------------------------------- 发现与 sidecar
# 用例按机制分层：`bench/programs/t<N>/<name>/` 是单个用例目录，目录名同时是用例名
# （基线 JSON 的键）与入口文件 stem。目录里没有同名 `.vuna` 时不参与发现（可放辅助
# 文件）。`tier` 取用例目录的父目录名；同名用例出现在两个 tier 下会撞键，发现阶段直接报错。
declare -A BENCH_DIR=()
declare -A BENCH_TIER=()
BENCHES=""

bench_meta() { # name key default
  local dir=${BENCH_DIR[$1]:-}
  [ -n "$dir" ] || {
    printf '%s' "$3"
    return
  }
  local f=$dir/$1.bench
  [ -f "$f" ] || {
    printf '%s' "$3"
    return
  }
  local v
  v=$(sed -n "s/^$2=//p" "$f" | tail -n 1)
  printf '%s' "${v:-$3}"
}

discover_benchmarks() {
  local d n f
  BENCHES=""
  for d in "$REPO"/bench/programs/t*/*/; do
    [ -d "$d" ] || continue
    d=${d%/}
    n=$(basename "$d")
    f=$d/$n.vuna
    [ -f "$f" ] || continue
    if [ -n "${BENCH_DIR[$n]:-}" ]; then
      printf 'vuna-perf: duplicate benchmark name %s (%s and %s)\n' \
        "$n" "${BENCH_DIR[$n]}" "$d" >&2
      exit 2
    fi
    BENCH_DIR[$n]=$d
    BENCH_TIER[$n]=$(basename "$(dirname "$d")")
    [ "$(bench_meta "$n" skip 0)" = 1 ] && continue
    BENCHES+="$n"$'\n'
  done
  BENCHES=$(printf '%s' "$BENCHES" | sort)
}

target_allowed() { # target allowed_csv
  local t=$1 a=$2
  [ -z "$a" ] && return 0
  case ",$a," in *",$t,"*) return 0 ;; *) return 1 ;; esac
}

discover_benchmarks
[ -n "$BENCHES" ] || die "no benchmarks found under bench/programs/t*/*"

case $C_REF in auto | on | off) ;; *) die "--c-ref must be auto, on or off" ;; esac

if [ -n "$TIER_FILTER" ]; then
  filtered=""
  for name in $BENCHES; do
    case " $TIER_FILTER " in
      *" ${BENCH_TIER[$name]} "*) filtered+="$name"$'\n' ;;
    esac
  done
  BENCHES=$(printf '%s' "$filtered" | sort)
  [ -n "$BENCHES" ] || die "no benchmark in tier(s):$TIER_FILTER"
fi

if [ "$LIST" = 1 ]; then
  printf '  %-16s %-6s %-14s %-6s %s\n' benchmark tier targets repeat notes
  for name in $BENCHES; do
    t=$(bench_meta "$name" targets "native,wasm")
    r=$(bench_meta "$name" repeat 1)
    c=$(bench_meta "$name" c "")
    o=$(bench_meta "$name" ops 0)
    extra=""
    [ -n "$c" ] && extra="c=$c"
    [ "$o" != 0 ] && extra="$extra ops=$o"
    printf '  %-16s %-6s %-14s %-6s %s\n' "$name" "${BENCH_TIER[$name]}" "$t" "$r" "$extra"
  done
  exit 0
fi

command -v "$VUNA_BIN" >/dev/null 2>&1 || die "vuna not found: $VUNA_BIN"
# timestat（三指标采样）与手写 C 对照都要 cc。
command -v "$CC_BIN" >/dev/null 2>&1 || die "cc not found: $CC_BIN（timestat 与手写 C 对照需要）"
# wasm 的执行宿主是仓库自带的 Node/V8 宿主：与浏览器同一套 WebAssembly API 和 host 层。
WASM_RUNNER=${VUNA_WASM_RUNNER:-${WASM_RUNNER:-$REPO/wasm-host/run.mjs}}
WASM_OPT_BIN=${WASM_OPT_BIN:-wasm-opt}
WASM_OPT_FLAGS="--enable-gc --enable-bulk-memory --enable-tail-call --enable-reference-types"
WASM_OPT_LEVEL=${WASM_OPT_LEVEL:-3}
NODE_BIN=${NODE:-node}
NODE_VERSION=n/a
NODE_STARTUP_MS=n/a
NODE_STARTUP_CPU_MS=n/a
NODE_RSS_KB=n/a
WASM_ENGINE_VERSION=n/a
case " $TARGETS " in
  *" native "*)
    STACK_POLICY=self-managed
    ;;
  *) STACK_POLICY=n/a ;;
esac
case " $TARGETS " in
  *" wasm "*)
    command -v "$NODE_BIN" >/dev/null 2>&1 || die "node not found（wasm 基准用 JS 宿主执行）"
    command -v wasm-tools >/dev/null 2>&1 || die "wasm-tools not found（wasm 产物需要 wasm-tools parse）"
    command -v "$WASM_OPT_BIN" >/dev/null 2>&1 || die "wasm-opt not found（wasm 产物需要 binaryen）"
    [ -f "$WASM_RUNNER" ] || die "wasm JS host runner not found: $WASM_RUNNER"
    NODE_VERSION=$("$NODE_BIN" --version 2>/dev/null || printf 'unknown')
    if [ "$STACK_POLICY" = n/a ]; then
      STACK_POLICY="node (V8 wasm stack ~1 MB default; --stack-size scales, browsers fixed)"
    else
      STACK_POLICY="$STACK_POLICY; node (V8 wasm stack ~1 MB default; --stack-size scales, browsers fixed)"
    fi
    ;;
esac

if [ "$OBS_MODE" = 1 ] && [ "$CHECK" = 1 ]; then
  die "--obs 不支持 --check（观测报告独立记录）"
fi
if [ "$CHECK" = 1 ] && [ -z "$BASELINE" ]; then
  if resolve_reading programs.json; then BASELINE=$READINGS_PATH; fi
  BASELINE_SOURCE=${READINGS_SOURCE:-}
else
  BASELINE_SOURCE=explicit
fi
if [ -n "$BASELINE" ]; then
  [ -f "$BASELINE" ] || die "baseline not found: $BASELINE"
  command -v jq >/dev/null 2>&1 || die "jq not found (use: nix develop -c bash bench/run.sh)"
  jq -e . "$BASELINE" >/dev/null 2>&1 || die "baseline is not valid JSON: $BASELINE"
fi

TMPROOT=${TMPDIR:-/tmp}
mkdir -p "$TMPROOT" 2>/dev/null || true
WORK=$(mktemp -d "$TMPROOT/vuna-perf.XXXXXX" 2>/dev/null) || die "cannot create temp dir under $TMPROOT (set TMPDIR)"
cleanup() { rm -rf "$WORK"; }
trap cleanup EXIT INT TERM

# 对象库：默认每次运行用独立空 store。热 store 里可能留着**旧编译器**生成的模块接口，
# 跨编译器改动后会被误用，读数不可比。要快速迭代可以显式 --shared-store。
if [ "$STORE_MODE" = isolated ]; then
  export VUNA_PKG_STATE="$WORK/store"
fi

# 三指标采样器：一次运行同时给出墙钟 / CPU / 峰值 RSS。
TIMESTAT=$WORK/timestat
if ! "$CC_BIN" -O2 -o "$TIMESTAT" "$REPO/bench/lib/timestat.c" >"$WORK/timestat.cc.log" 2>&1; then
  die "cannot build bench/lib/timestat.c (see $WORK/timestat.cc.log)"
fi
TIMESTAT_BIN=$TIMESTAT
if [ "$OBS_MODE" = 1 ]; then
  command -v jq >/dev/null 2>&1 || die "jq not found（--obs 解析 trace 需要 jq；use: nix develop -c bash bench/run.sh）"
fi

# wasm 的固定地板在 median_of 定义之后测（见 measure_node_floor）。
TIMESTAMP=$(date -u +%Y-%m-%dT%H:%M:%SZ)
ARCH=$(uname -m)
NPROC=$(getconf _NPROCESSORS_ONLN 2>/dev/null || printf 'unknown')
LOADAVG=$(cut -d' ' -f1 /proc/loadavg 2>/dev/null || printf 'unknown')
VUNA_VERSION=$("$VUNA_BIN" --version 2>/dev/null || printf 'unknown')
VUNA_PATH=$(command -v "$VUNA_BIN" 2>/dev/null || printf '%s' "$VUNA_BIN")
VUNA_SHA256=$(sha256sum "$VUNA_PATH" 2>/dev/null | cut -d' ' -f1 || printf 'unknown')
[ -n "$VUNA_SHA256" ] || VUNA_SHA256=unknown
VUNA_BYTES=$(wc -c <"$VUNA_PATH" 2>/dev/null | tr -d ' ' || true)
case $VUNA_BYTES in '' | *[!0-9]*) VUNA_BYTES=null ;; esac
WASM_OPT_VERSION=$("$WASM_OPT_BIN" --version 2>/dev/null | head -n 1 || printf 'unknown')
GIT_HEAD=unknown
GIT_DIRTY=false
if command -v git >/dev/null 2>&1 && git rev-parse --git-dir >/dev/null 2>&1; then
  GIT_HEAD=$(git rev-parse HEAD 2>/dev/null || printf 'unknown')
  # 基线文件本身是本次输出，不计入 dirty（否则重标每次都记 git_dirty=true）。
  STATUS=$(git status --porcelain 2>/dev/null || true)
  if [ -n "${JSON_OUT:-}" ] && [ "$JSON_OUT" != "-" ]; then
    REL=$(realpath --relative-to="$REPO" "$JSON_OUT" 2>/dev/null || printf '%s' "$JSON_OUT")
    STATUS=$(printf '%s\n' "$STATUS" | grep -v -F -- "$REL" || true)
  fi
  if [ -n "$STATUS" ]; then GIT_DIRTY=true; fi
fi

json_escape() {
  local s=$1
  s=${s//\\/\\\\}
  s=${s//\"/\\\"}
  s=${s//$'\n'/\\n}
  s=${s//$'\t'/\\t}
  printf '%s' "$s"
}

now_ns() { date +%s%N; }

# 中位数：参数是若干数字（每行一个）。保留小数：小项（T0）的每轮耗时可能 <1 ms。
median_of() {
  printf '%s\n' "$@" | sort -n | awk '{ a[NR] = $1 } END { if (NR % 2) printf "%.3f\n", a[(NR + 1) / 2]; else printf "%.3f\n", (a[NR / 2] + a[NR / 2 + 1]) / 2 }'
}

# 比率：$1/$2，两位小数；分母 <= 0 时给 0。
ratio_of() {
  awk -v a="$1" -v b="$2" 'BEGIN { if (b + 0 <= 0) print "0"; else printf "%.2f", a / b }'
}

# JSON 数字：有值原样输出，否则 null。
json_or_null() {
  if [ -n "${1:-}" ]; then printf '%s' "$1"; else printf 'null'; fi
}

# 表格单元：有值原样输出，否则 `-`。
disp() {
  if [ -n "${1:-}" ]; then printf '%s' "$1"; else printf '%s' '-'; fi
}

# 一个样本：timestat 一次运行同时给墙钟 / CPU / 峰值 RSS（生产趟不打开 GC 诊断）。
# 读全局 MS_TARGET / MS_K / MS_LOG / MS_CMD（调用方 take_sample 填好）。
# 结果写进 SAMPLE_WALL_MS / SAMPLE_CPU_MS / SAMPLE_RSS_KB / SAMPLE_RC。
measure_sample() {
  "$TIMESTAT" --timeout-ms "$RUN_TIMEOUT_MS" --repeat "$MS_K" --log "$MS_LOG" \
    -- "${MS_CMD[@]}" >"$WORK/sample.out" 2>"$WORK/sample.err" || true
  local w u s r rc
  w=0
  u=0
  s=0
  r=0
  rc=1
  read -r w u s r rc <"$WORK/sample.out" || true
  SAMPLE_WALL_MS=$(awk -v v="${w:-0}" -v k="$MS_K" 'BEGIN { printf "%.3f", v / 1000 / k }')
  SAMPLE_CPU_MS=$(awk -v u="${u:-0}" -v s="${s:-0}" -v k="$MS_K" 'BEGIN { printf "%.3f", (u + s) / 1000 / k }')
  SAMPLE_RSS_KB=${r:-0}
  SAMPLE_RC=${rc:-1}
}

# wasm 的固定地板：空 node 进程的墙钟 / CPU / RSS。三个 net_* = 绝对值 - 地板；
# 地板只含宿主本身，模块编译与实例化留在被测值里（它们也是 wasm 的真实成本）。
measure_node_floor() {
  local i w u s r rc
  local -a walls=() cpus=() rsses=()
  for i in 1 2 3 4 5; do
    "$TIMESTAT" --timeout-ms 10000 -- "$NODE_BIN" -e '' >"$WORK/node.floor" 2>/dev/null || true
    w=0
    u=0
    s=0
    r=0
    rc=1
    read -r w u s r rc <"$WORK/node.floor" || true
    walls+=("$(awk -v v="${w:-0}" 'BEGIN { printf "%.3f", v / 1000 }')")
    cpus+=("$(awk -v u="${u:-0}" -v s="${s:-0}" 'BEGIN { printf "%.3f", (u + s) / 1000 }')")
    rsses+=("${r:-0}")
  done
  NODE_STARTUP_MS=$(median_of "${walls[@]}")
  NODE_STARTUP_CPU_MS=$(median_of "${cpus[@]}")
  NODE_RSS_KB=$(median_of "${rsses[@]}" | awk '{ printf "%.0f", $1 }')
}

# native 产物由入口自带栈运行；wasm 产物由 JS 宿主执行。
run_target() { vuna_run_target "$1" "$2"; }

# 运行超时：按 ms 包一层 coreutils timeout（native / wasm 统一；退出码 124 = 超时）。
# 只用在 golden 校验与参照探测上——同一二进制、同一 N 已经证明会返回之后，计时与
# 采样直接跑裸程序：wrapper 的 fork 成本会污染小项，`timeout` 进程还会污染 RSS。
timeout_secs() { awk -v m="$1" 'BEGIN { printf "%.3f", m / 1000 }'; }

run_timed() { # target prog timeout_ms
  local target=$1 prog=$2 ms=$3
  if [ "$ms" -le 0 ] 2>/dev/null || ! command -v timeout >/dev/null 2>&1; then
    run_target "$target" "$prog"
    return $?
  fi
  local secs
  secs=$(timeout_secs "$ms")
  case $target in
    wasm) timeout -s TERM -k 2 "$secs" "$NODE_BIN" "$WASM_RUNNER" "$prog" ;;
    *) timeout -s TERM -k 2 "$secs" "$prog" ;;
  esac
}

# native 默认栈探针：固定 8 MiB soft limit，记录程序能否正常退出（信息性）。
default_stack_run() { # program [timeout_ms]
  local ms=${2:-$RUN_TIMEOUT_MS} secs=""
  if [ "$ms" -gt 0 ] 2>/dev/null; then secs=$(timeout_secs "$ms"); fi
  if [ -n "$secs" ] && command -v timeout >/dev/null 2>&1; then
    bash -c 'ulimit -s 8192 2>/dev/null; exec timeout -s TERM -k 2 "$1" "$2"' _ "$secs" "$1"
  else
    bash -c 'ulimit -s 8192 2>/dev/null; exec "$1"' _ "$1"
  fi
}

capture_target() { run_target "$1" "$2" 2>&1; }

# 校验 golden：0 = ok，2 = 超时，1 = 输出不符 / 崩溃 / 非零退出。
check_target() { # target prog golden
  local out rc=0
  out=$(run_timed "$1" "$2" "$RUN_TIMEOUT_MS" 2>&1) || rc=$?
  [ "$rc" -eq 124 ] && return 2
  [ "$rc" -eq 0 ] || return 1
  [ "$out" = "$3" ] && return 0
  return 1
}

# 参照实现的探测：校验 golden 并返回实测毫秒（超时用 PROBE_TIMEOUT_MS 兜住）。
probe_ref() { # label target prog golden
  local t0 t1 out rc=0
  t0=$(now_ns)
  out=$(run_timed "$2" "$3" "$PROBE_TIMEOUT_MS" 2>&1) || rc=$?
  t1=$(now_ns)
  if [ "$rc" -eq 124 ]; then
    die "$1: timeout after ${PROBE_TIMEOUT_MS}ms（缩小 N 或放宽 --probe-timeout-ms）"
  fi
  [ "$rc" -eq 0 ] || die "$1: program failed (exit $rc)"
  if [ "$out" != "$4" ]; then
    die "$1: output mismatch
  expected: $4
  actual:   $out"
  fi
  printf '%s' $(((t1 - t0 + 500000) / 1000000))
}

# 超时倍数：缺省按 tier 给，sidecar 的 timeout_x 覆盖。
tier_timeout_x() { # tier
  case $1 in
    t5 | t6 | t10) printf '5' ;;
    *) printf '3' ;;
  esac
}

compute_timeout() { # name t_ref_ms
  local name=$1 t_ref=$2 x ms
  ms=$(bench_meta "$name" timeout_ms "")
  if [ -n "$ms" ]; then
    printf '%s' "$ms"
    return 0
  fi
  x=$(bench_meta "$name" timeout_x "")
  [ -n "$x" ] || x=$TIMEOUT_X
  [ "$x" -gt 0 ] 2>/dev/null || x=$(tier_timeout_x "${BENCH_TIER[$name]}")
  awk -v x="$x" -v t="$t_ref" -v lo="$TIMEOUT_MIN_MS" -v hi="$TIMEOUT_MAX_MS" \
    'BEGIN { v = x * t + 200; if (v < lo) v = lo; if (v > hi) v = hi; printf "%d", v }'
}

selected() {
  case " $ONLY " in
    *" $1 "*) return 0 ;;
    *) [ -z "$ONLY" ] && return 0 || return 1 ;;
  esac
}

declare -A MED CPU NET CPU_NET RSS RSS_NET WALLVALS CPUVALS \
  C_RATIO CPU_C_RATIO RSS_C_RATIO \
  DEFAULT_STACK SKIP CASE_TIMEOUT \
  GCU_ALLOC GCU_ALLOC_OP GCU_COLL_MINOR GCU_COLL_FULL GCU_TIME GCU_TIME_OP \
  GCU_LIVE GCU_TOP GCU_MAPPED GCU_MEM \
  GCU_STEADY_ALLOC GCU_STEADY_ALLOC_OP GCU_STEADY_COLL_MINOR GCU_STEADY_COLL_FULL \
  GCU_STEADY_TIME GCU_STEADY_TIME_OP GCU_STARTUP_ALLOC \
  ART_BYTES ART_LINES SAMPLE_LOG \
  BIN_BYTES BUILD_CG_MS BUILD_TC_MS \
  BUILD_CG_CPU_MS BUILD_TC_CPU_MS BUILD_CG_RSS BUILD_TC_RSS \
  BUILD_POST_MS BUILD_POST_CPU_MS BUILD_POST_RSS \
  OBS_COUNTERS OBS_OK OBS_SKIP
ORDER=()
OBS_ORDER=()

artifact_measure() { # name target dir
  local name=$1 target=$2 dir=$3
  local bin
  bin=$(vuna_binary_path "$target" "$dir")
  BIN_BYTES["$name:$target"]=$(wc -c <"$bin" | tr -d ' ')
}

# 编译一个被测后端到 <dir>/prog；<name>.bench 的 `c=` 参与链接。
build_target() { # name target dir
  local name=$1 target=$2 dir=$3
  local csrc
  csrc=$(bench_meta "$name" c "")
  local -a csrcs=()
  [ -n "$csrc" ] && csrcs=("${BENCH_DIR[$name]}/$csrc")
  vuna_build_target "${BENCH_DIR[$name]}/$name.vuna" "$target" "$dir" "${csrcs[@]}" || return 1
  BUILD_CG_MS["$name:$target"]=$LAST_CODEGEN_MS
  BUILD_TC_MS["$name:$target"]=$LAST_TOOLCHAIN_MS
  BUILD_CG_CPU_MS["$name:$target"]=$LAST_CODEGEN_CPU_MS
  BUILD_TC_CPU_MS["$name:$target"]=$LAST_TOOLCHAIN_CPU_MS
  BUILD_CG_RSS["$name:$target"]="${LAST_CODEGEN_RSS_KB:-}"
  BUILD_TC_RSS["$name:$target"]="${LAST_TOOLCHAIN_RSS_KB:-}"
  BUILD_POST_MS["$name:$target"]=$LAST_POST_MS
  BUILD_POST_CPU_MS["$name:$target"]=$LAST_POST_CPU_MS
  BUILD_POST_RSS["$name:$target"]="${LAST_POST_RSS_KB:-}"
}

# 采样一个数据点并累积三指标；返回 2 = 超时，1 = 其它失败，0 = ok。
# 手写 C 对照直接以 `n=` 作为 argv 运行（不经 shim，避免多一次 exec 抬高 CPU/RSS）。
take_sample() { # name target prog repeat [arg...]
  local name=$1 target=$2 prog=$3 k=$4
  shift 4
  MS_TARGET=$target
  MS_K=$k
  MS_LOG=$WORK/$name.$target.sample
  SAMPLE_LOG["$name:$target"]=$MS_LOG
  case $target in
    wasm) MS_CMD=("$NODE_BIN" "$WASM_RUNNER" "$prog") ;;
    *) MS_CMD=("$prog" "$@") ;;
  esac
  measure_sample
  local rc=$SAMPLE_RC
  if [ "$rc" -ne 0 ]; then
    [ "$rc" -eq 124 ] && return 2
    return 1
  fi
  WALLVALS["$name:$target"]+=" $SAMPLE_WALL_MS"
  CPUVALS["$name:$target"]+=" $SAMPLE_CPU_MS"
  local cur=${RSS["$name:$target"]:-0}
  [ "$SAMPLE_RSS_KB" -gt "$cur" ] && RSS["$name:$target"]=$SAMPLE_RSS_KB
  return 0
}

# 从采样日志里读 GC / 内存统计（统一 schema，按 name:target 存）。
# native 的 alloc 是各次 GC 之间分配之和（到末次 GC 为止，是下界），gc_time_us 取末行累计 gcus。
gc_measure() { # name target
  local name=$1 target=$2 key="$1:$2" log=${SAMPLE_LOG["$1:$2"]:-}
  [ -n "$log" ] && [ -f "$log" ] || return 0
  local ops
  ops=$(bench_meta "$name" ops 0)
  case $target in
    native)
      local agg alloc cmin cfull gc_time live mapped
      local stline enline stot etot sn en sgc egc sm st
      agg=$(grep ' gc n=' "$log" | awk '
        {
          seen = 1
          for (i = 1; i <= NF; i++) {
            split($i, kv, "=")
            k = kv[1]; v = kv[2] + 0
            if (k == "live" && v > maxlive) maxlive = v
            if (k == "mapped" && v > maxmapped) maxmapped = v
            if (k == "alloc") sumalloc += v
            if (k == "gcus") gcus = v
            if (k == "gen" && kv[2] == "minor") minor++
            if (k == "gen" && kv[2] == "full") full++
          }
        }
        END {
          if (!seen) { printf "NA" }
          else { printf "%d %d %d %d %d %d", sumalloc, minor, full, gcus, maxlive, maxmapped }
        }
      ' || true)
      stline=$(grep ' gcstart ' "$log" | tail -n 1 || true)
      enline=$(grep ' gcend ' "$log" | tail -n 1 || true)
      if [ "$agg" != "NA" ]; then
        read -r alloc cmin cfull gc_time live mapped <<<"$agg"
        GCU_ALLOC[$key]=$alloc
        GCU_COLL_MINOR[$key]=$cmin
        GCU_COLL_FULL[$key]=$cfull
        GCU_TIME[$key]=$gc_time
        GCU_LIVE[$key]=$live
        GCU_TOP[$key]=$mapped
        GCU_MAPPED[$key]=$mapped
      fi
      # 没有 gcstart/gcend 说明本产物没有打开 GC 诊断（或没有堆）；保持字段未设，
      # JSON 写 null，不把「没测量到」当成 0 分配。
      if [ -n "$stline" ] && [ -n "$enline" ]; then
        stot=$(printf '%s' "$stline" | sed -n 's/.* total=\([0-9][0-9]*\).*/\1/p')
        etot=$(printf '%s' "$enline" | sed -n 's/.* total=\([0-9][0-9]*\).*/\1/p')
        sn=$(printf '%s' "$stline" | sed -n 's/.* n=\([0-9][0-9]*\).*/\1/p')
        sgc=$(printf '%s' "$stline" | sed -n 's/.* gcus=\([0-9][0-9]*\).*/\1/p')
        egc=$(printf '%s' "$enline" | sed -n 's/.* gcus=\([0-9][0-9]*\).*/\1/p')
        if [ -n "$stot" ] && [ -n "$etot" ]; then
          GCU_STARTUP_ALLOC[$key]=$stot
          GCU_STEADY_ALLOC[$key]=$((etot - stot))
        fi
        if [ -n "$sgc" ] && [ -n "$egc" ]; then
          GCU_STEADY_TIME[$key]=$((egc - sgc))
        fi
        sm=$(grep ' gc n=' "$log" | awk -v s="${sn:-0}" '
          {
            n = 0; gen = ""
            for (i = 1; i <= NF; i++) {
              split($i, kv, "=")
              if (kv[1] == "n") n = kv[2] + 0
              if (kv[1] == "gen") gen = kv[2]
            }
            if (n > s) { if (gen == "minor") mi++; else if (gen == "full") fu++ }
          }
          END { printf "%d %d", mi + 0, fu + 0 }
        ' || true)
        read -r GCU_STEADY_COLL_MINOR[$key] GCU_STEADY_COLL_FULL[$key] <<<"$sm"
      fi
      ;;
    wasm) return 0 ;;
  esac
  if [ "${ops:-0}" -gt 0 ] 2>/dev/null; then
    if [ -n "${GCU_ALLOC[$key]:-}" ]; then
      GCU_ALLOC_OP[$key]=$(awk -v n="${GCU_ALLOC[$key]}" -v o="$ops" 'BEGIN { printf "%.2f", n / o }')
    fi
    if [ -n "${GCU_TIME[$key]:-}" ]; then
      GCU_TIME_OP[$key]=$(awk -v n="${GCU_TIME[$key]}" -v o="$ops" 'BEGIN { printf "%.2f", n / o }')
    fi
    if [ -n "${GCU_STEADY_ALLOC[$key]:-}" ]; then
      GCU_STEADY_ALLOC_OP[$key]=$(awk -v n="${GCU_STEADY_ALLOC[$key]}" -v o="$ops" 'BEGIN { printf "%.2f", n / o }')
    fi
    if [ -n "${GCU_STEADY_TIME[$key]:-}" ]; then
      GCU_STEADY_TIME_OP[$key]=$(awk -v n="${GCU_STEADY_TIME[$key]}" -v o="$ops" 'BEGIN { printf "%.2f", n / o }')
    fi
  fi
}

run_bench() { # name
  local name=$1
  local bdir=${BENCH_DIR[$name]}
  local src=$bdir/$name.vuna
  local golden repeat allowed csrc
  [ -f "$src" ] || die "missing benchmark: $src"
  [ -f "$bdir/$name.out" ] || die "missing golden: $name.out"
  golden=$(cat "$bdir/$name.out")
  repeat=$(bench_meta "$name" repeat 1)
  allowed=$(bench_meta "$name" targets "")
  csrc=$(bench_meta "$name" c "")

  note "== $name =="

  # 手写 C 对照（可选）：sidecar 的 `n=` 作为 argv 传给 C 程序。C 侧用动态链接的
  # `-O2`（devShell 没有静态 libc）；比值只看同一窗口内的相对值，启动地板在长基准上
  # 可忽略，T0 另用 `-nostdlib` 版本比地板。
  local cprog="" creal="" cn
  local csrc_ref=$bdir/$name.c
  cn=$(bench_meta "$name" n "")
  if [ "$C_REF" = on ] && [ ! -f "$csrc_ref" ]; then
    die "$name: --c-ref on but $name.c is missing"
  fi
  if [ -f "$csrc_ref" ] && [ "$C_REF" != off ]; then
    local cdir=$WORK/$name-c
    mkdir -p "$cdir"
    creal=$cdir/prog
    local cflags
    cflags=$(bench_meta "$name" cc_flags "")
    # 词分割是有意的：cc_flags 是给 cc 的额外参数串（例如 T0 的 -nostdlib）。
    # shellcheck disable=SC2086
    if ! "$CC_BIN" -O2 $cflags -o "$creal" "$csrc_ref" >"$WORK/$name.cc.log" 2>&1; then
      die "$name: cc failed for $csrc_ref (see $WORK/$name.cc.log)"
    fi
    # 有 `n=` 才包 shim：C 对照从 argv 读 N，vuna 侧用字面量。
    if [ -n "$cn" ]; then
      printf '#!/bin/sh\nexec "%s" "%s"\n' "$creal" "$cn" >"$cdir/run"
      chmod +x "$cdir/run"
      cprog=$cdir/run
    else
      cprog=$creal
    fi
  fi

  local -A PROGS=()
  local active=""
  local t dir
  for t in $TARGETS; do
    if ! target_allowed "$t" "$allowed"; then
      SKIP["$name:$t"]=excluded
      continue
    fi
    active+=" $t"
    dir=$WORK/$name-$t
    if ! build_target "$name" "$t" "$dir"; then
      # wasm 的构建失败记成跳过（后端拒绝该程序）；native 仍是硬失败。
      if [ "$t" = wasm ]; then
        SKIP["$name:$t"]=build
        continue
      fi
      die "$name ($t): build failed (see $WORK/$name.$t.*.log)"
    fi
    case $t in
      wasm) PROGS[$t]=$dir/main.wasm ;;
      *) PROGS[$t]=$dir/prog ;;
    esac
    artifact_measure "$name" "$t" "$dir"
  done

  # 参照实现探测：校验 golden，并用它的实测耗时推导本轮运行超时。
  local t_ref
  if [ -n "$cprog" ]; then
    t_ref=$(probe_ref "$name (c)" c_ref "$cprog" "$golden")
  else
    local first_t=${active# }
    first_t=${first_t%% *}
    [ -n "$first_t" ] || die "$name: no runnable target"
    t_ref=$(probe_ref "$name ($first_t)" "$first_t" "${PROGS[$first_t]}" "$golden")
  fi
  RUN_TIMEOUT_MS=$(compute_timeout "$name" "$t_ref")
  CASE_TIMEOUT[$name]=$RUN_TIMEOUT_MS
  note "  timeout ${RUN_TIMEOUT_MS} ms (ref ${t_ref} ms)"

  # 被测后端的 golden 校验；超时记 skip，其余不符仍是硬失败。
  local rc actual
  for t in $active; do
    [ -n "${SKIP["$name:$t"]:-}" ] && continue
    rc=0
    check_target "$t" "${PROGS[$t]}" "$golden" || rc=$?
    [ "$rc" -eq 0 ] && continue
    if [ "$rc" -eq 2 ]; then
      SKIP["$name:$t"]=timeout
      note "  $t timeout after ${RUN_TIMEOUT_MS}ms"
      continue
    fi
    # wasm 在浏览器路径上可能超出 V8 的 wasm 栈（非尾深递归），记跳过而不是中断整轮。
    if [ "$t" = wasm ]; then
      SKIP["$name:$t"]=run
      continue
    fi
    actual=$(capture_target "$t" "${PROGS[$t]}" 2>&1 || true)
    die "$name ($t): output mismatch or crash
  expected: $golden
  actual:   $actual"
  done

  local i
  for ((i = 1; i < WARMUP; i++)); do
    [ -n "$cprog" ] && { run_target c_ref "$cprog" >/dev/null 2>&1 || true; }
    for t in $active; do
      [ -n "${SKIP["$name:$t"]:-}" ] && continue
      run_target "$t" "${PROGS[$t]}" >/dev/null 2>&1 || true
    done
  done

  # 采样：每个样本由 timestat 一次给出墙钟 / CPU / 峰值 RSS。超时是硬失败（记 timeout），
  # 不是慢：它说明实现已经越过该层允许的倍数。奇数轮先跑被测后端：参照与被测在
  # 同一次测量里交错，避免宿主负载的单调漂移系统性偏向先跑的一方。
  local phase phases
  for ((i = 0; i < RUNS; i++)); do
    if [ $((i % 2)) -eq 0 ]; then phases="refs targets"; else phases="targets refs"; fi
    for phase in $phases; do
      if [ "$phase" = refs ]; then
        if [ -n "$cprog" ]; then
          # shellcheck disable=SC2086  # n= 可能是多个 argv（如 "5000 10000"）
          take_sample "$name" c_ref "$creal" 1 $cn || die "$name (c_ref): timed sample failed (exit $SAMPLE_RC)"
        fi
        continue
      fi
      for t in $active; do
        [ -n "${SKIP["$name:$t"]:-}" ] && continue
        rc=0
        take_sample "$name" "$t" "${PROGS[$t]}" "$repeat" || rc=$?
        if [ "$rc" -eq 2 ]; then
          SKIP["$name:$t"]=timeout
          note "  $t timeout after ${RUN_TIMEOUT_MS}ms"
          continue
        fi
        [ "$rc" -eq 0 ] || die "$name ($t): timed run failed (exit $SAMPLE_RC)"
      done
    done
  done
  if [ -n "$cprog" ]; then
    MED["$name:c_ref"]=$(median_of ${WALLVALS["$name:c_ref"]})
    CPU["$name:c_ref"]=$(median_of ${CPUVALS["$name:c_ref"]})
    [ -n "${RSS["$name:c_ref"]:-}" ] || RSS["$name:c_ref"]=0
    BIN_BYTES["$name:c_ref"]=$(wc -c <"$creal" | tr -d ' ')
    ART_BYTES["$name:c_ref"]=$(wc -c <"$csrc_ref" | tr -d ' ')
    ART_LINES["$name:c_ref"]=$(wc -l <"$csrc_ref" | tr -d ' ')
  fi
  for t in $TARGETS; do
    [ -n "${SKIP["$name:$t"]:-}" ] && continue
    MED["$name:$t"]=$(median_of ${WALLVALS["$name:$t"]})
    CPU["$name:$t"]=$(median_of ${CPUVALS["$name:$t"]})
    [ -n "${RSS["$name:$t"]:-}" ] || RSS["$name:$t"]=0
    if [ "$t" = wasm ]; then
      NET["$name:$t"]=$(awk -v m="${MED["$name:$t"]}" -v f="$NODE_STARTUP_MS" 'BEGIN { d = m - f; if (d < 0) d = 0; printf "%.3f", d }')
      CPU_NET["$name:$t"]=$(awk -v m="${CPU["$name:$t"]}" -v f="$NODE_STARTUP_CPU_MS" 'BEGIN { d = m - f; if (d < 0) d = 0; printf "%.3f", d }')
      RSS_NET["$name:$t"]=$(awk -v m="${RSS["$name:$t"]:-0}" -v f="$NODE_RSS_KB" 'BEGIN { d = m - f; if (d < 0) d = 0; printf "%.0f", d }')
    fi
  done

  # native 默认栈探针：只在计时之外记录，崩溃不中断基线。
  if [ -n "${PROGS[native]:-}" ] && [ -z "${SKIP["$name:native"]:-}" ]; then
    if default_stack_run "${PROGS[native]}" >/dev/null 2>&1; then
      DEFAULT_STACK["$name:native"]=true
    else
      DEFAULT_STACK["$name:native"]=false
    fi
  fi

  local c_ref_rss=${RSS["$name:c_ref"]:-0}
  local c_ref_cpu=${CPU["$name:c_ref"]:-0}
  for t in $TARGETS; do
    [ -n "${SKIP["$name:$t"]:-}" ] && continue
    # wasm 的比值一律用 net（减掉 node 地板）：宿主启动不是被测代码的成本。
    local w=${MED["$name:$t"]} c=${CPU["$name:$t"]} r=${RSS["$name:$t"]:-0}
    if [ "$t" = wasm ]; then
      w=${NET["$name:$t"]}
      c=${CPU_NET["$name:$t"]}
      r=${RSS_NET["$name:$t"]}
    fi
    if [ -n "${MED["$name:c_ref"]:-}" ]; then
      C_RATIO["$name:$t"]=$(ratio_of "$w" "${MED["$name:c_ref"]}")
      CPU_C_RATIO["$name:$t"]=$(ratio_of "$c" "$c_ref_cpu")
      RSS_C_RATIO["$name:$t"]=$(ratio_of "$r" "$c_ref_rss")
    fi
  done
  ORDER+=("$name")

  if [ -n "$cprog" ]; then
    note "  c_ref     ${MED["$name:c_ref"]} ms / ${CPU["$name:c_ref"]} cpu / ${RSS["$name:c_ref"]:-0} KB"
  else
    note "  no C reference"
  fi
  for t in $TARGETS; do
    if [ -n "${SKIP["$name:$t"]:-}" ]; then
      note "  $t skipped (${SKIP["$name:$t"]})"
      continue
    fi
    local csuffix=""
    [ -n "${C_RATIO["$name:$t"]:-}" ] && csuffix="  vs_c ${C_RATIO["$name:$t"]}x/${CPU_C_RATIO["$name:$t"]}x/${RSS_C_RATIO["$name:$t"]}x"
    if [ "$t" = wasm ]; then
      note "  $t ${MED["$name:$t"]} ms / ${CPU["$name:$t"]} cpu / ${RSS["$name:$t"]:-0} KB (net ${NET["$name:$t"]} / ${CPU_NET["$name:$t"]} cpu / ${RSS_NET["$name:$t"]} KB)$csuffix"
    else
      note "  $t ${MED["$name:$t"]} ms / ${CPU["$name:$t"]} cpu / ${RSS["$name:$t"]:-0} KB$csuffix"
    fi
  done
  if [ -n "${DEFAULT_STACK["$name:native"]:-}" ]; then
    note "  native default_stack_ok=${DEFAULT_STACK["$name:native"]}"
  fi
}

emit_gc_object() { # name target
  local gkey="$1:$2"
  printf '{ "alloc_bytes": %s, "alloc_bytes_per_op": %s, "collections_minor": %s, "collections_full": %s, "gc_time_us": %s, "gc_time_us_per_op": %s, "live_bytes": %s, "top_heap_bytes": %s, "mapped_bytes": %s, "memory_bytes": %s, "startup": { "alloc_bytes": %s }, "steady": { "alloc_bytes": %s, "alloc_bytes_per_op": %s, "collections_minor": %s, "collections_full": %s, "gc_time_us": %s, "gc_time_us_per_op": %s } }' \
    "$(json_or_null "${GCU_ALLOC[$gkey]:-}")" \
    "$(json_or_null "${GCU_ALLOC_OP[$gkey]:-}")" \
    "$(json_or_null "${GCU_COLL_MINOR[$gkey]:-}")" \
    "$(json_or_null "${GCU_COLL_FULL[$gkey]:-}")" \
    "$(json_or_null "${GCU_TIME[$gkey]:-}")" \
    "$(json_or_null "${GCU_TIME_OP[$gkey]:-}")" \
    "$(json_or_null "${GCU_LIVE[$gkey]:-}")" \
    "$(json_or_null "${GCU_TOP[$gkey]:-}")" \
    "$(json_or_null "${GCU_MAPPED[$gkey]:-}")" \
    "$(json_or_null "${GCU_MEM[$gkey]:-}")" \
    "$(json_or_null "${GCU_STARTUP_ALLOC[$gkey]:-}")" \
    "$(json_or_null "${GCU_STEADY_ALLOC[$gkey]:-}")" \
    "$(json_or_null "${GCU_STEADY_ALLOC_OP[$gkey]:-}")" \
    "$(json_or_null "${GCU_STEADY_COLL_MINOR[$gkey]:-}")" \
    "$(json_or_null "${GCU_STEADY_COLL_FULL[$gkey]:-}")" \
    "$(json_or_null "${GCU_STEADY_TIME[$gkey]:-}")" \
    "$(json_or_null "${GCU_STEADY_TIME_OP[$gkey]:-}")"
}

run_obs_bench() { # name
  local name=$1
  local bdir=${BENCH_DIR[$name]}
  local src=$bdir/$name.vuna
  local golden repeat allowed csrc
  [ -f "$src" ] || die "missing benchmark: $src"
  [ -f "$bdir/$name.out" ] || die "missing golden: $name.out"
  golden=$(cat "$bdir/$name.out")
  allowed=$(bench_meta "$name" targets "")
  if ! target_allowed native "$allowed"; then
    OBS_ORDER+=("$name")
    OBS_OK["$name"]=false
    OBS_SKIP["$name"]=excluded
    OBS_COUNTERS["$name"]='{}'
    return 0
  fi
  csrc=$(bench_meta "$name" c "")
  local -a csrcs=()
  [ -n "$csrc" ] && csrcs=("${bdir}/$csrc")
  local dir=$WORK/obs-$name
  mkdir -p "$dir"
  local saved_pkg=${VUNA_PKG_STATE:-}
  local saved_obs=${VUNA_OBS-}
  local saved_obs_file=${VUNA_OBS_FILE-}
  export VUNA_PKG_STATE="$dir.store"
  rm -rf "$VUNA_PKG_STATE"
  export VUNA_OBS="$OBS_LEVEL"
  export VUNA_OBS_FILE="$dir/obs.jsonl"
  note "== $name (obs) =="
  if ! vuna_build_target "$src" native "$dir" "${csrcs[@]}"; then
    note "  obs build failed (see $dir.codegen.log)"
    OBS_SKIP["$name"]=build
    OBS_COUNTERS["$name"]='{}'
  else
    OBS_SKIP["$name"]=""
    if [ -s "$dir/obs.jsonl" ]; then
      local counters
      if counters=$(jq -s 'map(select(.ph == "C")) | group_by(.name) | map({key: .[0].name, value: (map(.args.value) | add)}) | from_entries' "$dir/obs.jsonl" 2>"$dir/obs.jq.log"); then
        OBS_COUNTERS["$name"]=$counters
      else
        note "  obs trace parse failed (see $dir/obs.jq.log)"
        OBS_COUNTERS["$name"]='{}'
      fi
    else
      OBS_COUNTERS["$name"]='{}'
    fi
    # 单独一次带 GC 诊断的运行：只取分配/回收计数，不计入时间/RSS。
    local glog=$dir.run.gc.log gout=$dir.run.out rc=0
    if command -v timeout >/dev/null 2>&1; then
      VUNA_NATIVE_GC_LOG=1 timeout -s TERM -k 2 "${VUNA_OBS_TIMEOUT_SECS:-300}" "$dir/prog" >"$gout" 2>"$glog" || rc=$?
    else
      VUNA_NATIVE_GC_LOG=1 "$dir/prog" >"$gout" 2>"$glog" || rc=$?
    fi
    if [ "$rc" -ne 0 ] || [ "$(cat "$gout")" != "$golden" ]; then
      note "  obs run failed (exit $rc)"
      [ -z "${OBS_SKIP["$name"]:-}" ] && OBS_SKIP["$name"]=run
    else
      SAMPLE_LOG["$name:native"]=$glog
      gc_measure "$name" native
    fi
  fi
  unset VUNA_OBS VUNA_OBS_FILE
  [ -n "$saved_obs" ] && export VUNA_OBS="$saved_obs"
  [ -n "$saved_obs_file" ] && export VUNA_OBS_FILE="$saved_obs_file"
  if [ -n "$saved_pkg" ]; then export VUNA_PKG_STATE="$saved_pkg"; else unset VUNA_PKG_STATE; fi
  if [ -z "${OBS_SKIP["$name"]:-}" ]; then OBS_OK["$name"]=true; else OBS_OK["$name"]=false; fi
  OBS_ORDER+=("$name")
  local ncounters
  local cj=${OBS_COUNTERS["$name"]:-}
  [ -n "$cj" ] || cj='{}'
  ncounters=$(printf '%s' "$cj" | jq 'length' 2>/dev/null || printf '0')
  note "  counters=$ncounters gc=$([ "${OBS_OK[$name]}" = true ] && printf ok || printf "${OBS_SKIP[$name]:-failed}")"
}

obs_zero_gc_status() { # name:target
  local key=$1
  if [ -z "${GCU_STEADY_ALLOC[$key]:-}" ]; then
    printf 'n/a'
  elif [ "${GCU_STEADY_ALLOC[$key]}" -eq 0 ] 2>/dev/null &&
    [ "${GCU_STEADY_COLL_MINOR[$key]:-0}" -eq 0 ] 2>/dev/null &&
    [ "${GCU_STEADY_COLL_FULL[$key]:-0}" -eq 0 ] 2>/dev/null; then
    printf 'zero-gc'
  else
    printf 'allocates'
  fi
}

emit_obs_json() {
  local first=1 name
  local zg_total=0 zg_zero=0 zg_allocates=0 zg_na=0
  printf '{\n'
  printf '  "schema": "vuna-obs-baseline 1",\n'
  printf '  "meta": {\n'
  printf '    "timestamp": "%s",\n' "$(json_escape "$TIMESTAMP")"
  printf '    "git_head": "%s",\n' "$(json_escape "$GIT_HEAD")"
  printf '    "git_dirty": %s,\n' "$GIT_DIRTY"
  printf '    "compiler": "%s",\n' "$(json_escape "$VUNA_VERSION")"
  printf '    "compiler_sha256": "%s",\n' "$(json_escape "$VUNA_SHA256")"
  printf '    "opt_level": %s,\n' "${VUNA_OPT_LEVEL:-3}"
  printf '    "obs_level": %s,\n' "$OBS_LEVEL"
  printf '    "target": "native",\n'
  printf '    "store_mode": "isolated-per-case"\n'
  printf '  },\n'
  printf '  "benchmarks": {\n'
  for name in "${OBS_ORDER[@]}"; do
    [ "$first" = 1 ] || printf ',\n'
    first=0
    printf '    "%s": {\n' "$name"
    printf '      "tier": "%s",\n' "${BENCH_TIER[$name]}"
    printf '      "native": { "run_ok": %s' "${OBS_OK[$name]}"
    if [ "${OBS_OK[$name]}" != true ]; then
      printf ', "skip_reason": "%s"' "${OBS_SKIP[$name]:-failed}"
    fi
    printf ', "gc": '
    emit_gc_object "$name" native
    local gkey="$name:native" zstatus zalloc zallocop zminor zfull
    zstatus=$(obs_zero_gc_status "$gkey")
    zalloc=$(json_or_null "${GCU_STEADY_ALLOC[$gkey]:-}")
    zallocop=$(json_or_null "${GCU_STEADY_ALLOC_OP[$gkey]:-}")
    zminor=$(json_or_null "${GCU_STEADY_COLL_MINOR[$gkey]:-}")
    zfull=$(json_or_null "${GCU_STEADY_COLL_FULL[$gkey]:-}")
    printf ', "zero_gc": { "status": "%s", "steady_alloc_bytes": %s, "steady_alloc_bytes_per_op": %s, "collections_minor": %s, "collections_full": %s }' \
      "$zstatus" "$zalloc" "$zallocop" "$zminor" "$zfull"
    zg_total=$((zg_total + 1))
    case $zstatus in
      zero-gc) zg_zero=$((zg_zero + 1)) ;;
      allocates) zg_allocates=$((zg_allocates + 1)) ;;
      *) zg_na=$((zg_na + 1)) ;;
    esac
    local cj=${OBS_COUNTERS["$name"]:-}
    [ -n "$cj" ] || cj='{}'
    printf ', "compiler": { "counters": %s } }\n' "$cj"
    printf '    }'
  done
  printf '\n  },\n'
  printf '  "summary": { "zero_gc": { "total": %s, "zero_gc": %s, "allocates": %s, "n/a": %s } }\n}\n' \
    "$zg_total" "$zg_zero" "$zg_allocates" "$zg_na"
}

if [ "$NODE_VERSION" != n/a ]; then measure_node_floor; fi

if [ "$OBS_MODE" = 1 ]; then
  for name in $BENCHES; do
    selected "$name" && run_obs_bench "$name"
  done
  [ ${#OBS_ORDER[@]} -gt 0 ] || die "no benchmark selected (--only $ONLY)"
  if [ "$JSON_OUT" = "-" ]; then
    emit_obs_json
    exit 0
  fi
  for name in "${OBS_ORDER[@]}"; do
    cj=${OBS_COUNTERS["$name"]:-}
    [ -n "$cj" ] || cj='{}'
    note "obs $name counters=$(printf '%s' "$cj" | jq 'length' 2>/dev/null || printf 0) run_ok=${OBS_OK[$name]}"
  done
  if [ -n "$JSON_OUT" ]; then
    if [ "$GIT_DIRTY" = true ]; then
      note "warning: 工作树有未提交改动，基线会记 git_dirty=true（$JSON_OUT）" >&2
    fi
    emit_obs_json >"$JSON_OUT"
    note "json: $JSON_OUT"
  fi
  exit 0
fi

for name in $BENCHES; do
  selected "$name" && run_bench "$name"
done
[ ${#ORDER[@]} -gt 0 ] || die "no benchmark selected (--only $ONLY)"

# 写一个后端的测量块；$1=name $2=target，$3=缩进。
emit_backend() {
  local name=$1 target=$2 indent=$3
  if [ -n "${SKIP["$name:$target"]:-}" ]; then
    printf '%s"%s": { "run_ok": false, "skip_reason": "%s" }' \
      "$indent" "$target" "${SKIP["$name:$target"]}"
    return 0
  fi
  printf '%s"%s": { "run_ok": true, "median_ms": %s, "cpu_ms": %s, "rss_kb": %s' \
    "$indent" "$target" "${MED["$name:$target"]}" "${CPU["$name:$target"]:-0}" "${RSS["$name:$target"]:-0}"
  local ops nsop cpu_nsop
  ops=$(bench_meta "$name" ops 0)
  if [ "$ops" -gt 0 ] 2>/dev/null; then
    nsop=$(awk -v ms="${MED["$name:$target"]}" -v n="$ops" 'BEGIN { printf "%.3f", ms * 1000000 / n }')
    cpu_nsop=$(awk -v ms="${CPU["$name:$target"]:-0}" -v n="$ops" 'BEGIN { printf "%.3f", ms * 1000000 / n }')
    printf ', "ops": %s, "ns_per_op": %s, "cpu_ns_per_op": %s' "$ops" "$nsop" "$cpu_nsop"
  fi
  if [ "$target" = wasm ] && [ -n "${NET["$name:$target"]:-}" ]; then
    printf ', "net_median_ms": %s, "net_cpu_ms": %s, "net_rss_kb": %s' \
      "${NET["$name:$target"]}" "${CPU_NET["$name:$target"]:-0}" "${RSS_NET["$name:$target"]:-0}"
  fi
  if [ "$target" = c_ref ]; then
    printf ', "artifact": { "source_bytes": %s, "source_lines": %s, "binary_bytes": %s }' \
      "${ART_BYTES["$name:$target"]}" "${ART_LINES["$name:$target"]}" "${BIN_BYTES["$name:$target"]:-0}"
  elif [ -n "${BIN_BYTES["$name:$target"]:-}" ]; then
    if [ "$target" = wasm ]; then
      printf ', "artifact": { "wasm_bytes": %s }' "${BIN_BYTES["$name:$target"]:-0}"
    else
      printf ', "artifact": { "binary_bytes": %s }' "${BIN_BYTES["$name:$target"]:-0}"
    fi
  fi
  if [ -n "${BUILD_CG_MS["$name:$target"]:-}" ]; then
    printf ', "build": { "codegen_ms": %s, "codegen_cpu_ms": %s, "codegen_rss_kb": %s, "toolchain_ms": %s, "toolchain_cpu_ms": %s, "toolchain_rss_kb": %s, "postprocess_ms": %s, "postprocess_cpu_ms": %s, "postprocess_rss_kb": %s }' \
      "${BUILD_CG_MS["$name:$target"]}" "$(json_or_null "${BUILD_CG_CPU_MS["$name:$target"]:-}")" "$(json_or_null "${BUILD_CG_RSS["$name:$target"]:-}")" \
      "${BUILD_TC_MS["$name:$target"]:-0}" "$(json_or_null "${BUILD_TC_CPU_MS["$name:$target"]:-}")" "$(json_or_null "${BUILD_TC_RSS["$name:$target"]:-}")" \
      "${BUILD_POST_MS["$name:$target"]:-0}" "$(json_or_null "${BUILD_POST_CPU_MS["$name:$target"]:-}")" "$(json_or_null "${BUILD_POST_RSS["$name:$target"]:-}")"
  fi
  if [ "$target" = native ] && [ -n "${DEFAULT_STACK["$name:native"]:-}" ]; then
    printf ', "default_stack_ok": %s' "${DEFAULT_STACK["$name:native"]}"
  fi
  printf ' }'
}

emit_json() {
  local first=1 name t first_t
  printf '{\n'
  printf '  "schema": 9,\n'
  printf '  "meta": {\n'
  printf '    "timestamp": "%s",\n' "$(json_escape "$TIMESTAMP")"
  printf '    "git_head": "%s",\n' "$(json_escape "$GIT_HEAD")"
  printf '    "git_dirty": %s,\n' "$GIT_DIRTY"
  printf '    "compiler": "%s",\n' "$(json_escape "$VUNA_VERSION")"
  printf '    "compiler_sha256": "%s",\n' "$(json_escape "$VUNA_SHA256")"
  printf '    "compiler_binary_bytes": %s,\n' "$VUNA_BYTES"
  printf '    "arch": "%s",\n' "$(json_escape "$ARCH")"
  printf '    "nproc": %s,\n' "$(case $NPROC in *[!0-9]* | '') printf 'null' ;; *) printf '%s' "$NPROC" ;; esac)"
  printf '    "loadavg": "%s",\n' "$(json_escape "$LOADAVG")"
  printf '    "runs": %s,\n' "$RUNS"
  printf '    "warmup": %s,\n' "$WARMUP"
  printf '    "target": "%s",\n' "$TARGET"
  printf '    "store_mode": "%s",\n' "$STORE_MODE"
  printf '    "opt_level": %s,\n' "${VUNA_OPT_LEVEL:-3}"
  printf '    "mode": "prod",\n'
  printf '    "stack_policy": "%s",\n' "$(json_escape "$STACK_POLICY")"
  printf '    "wasm_host_runner": "%s",\n' "$(json_escape "$WASM_RUNNER")"
  printf '    "wasm_opt": "%s",\n' "$(json_escape "$WASM_OPT_VERSION")"
  printf '    "node": "%s",\n' "$(json_escape "$NODE_VERSION")"
  printf '    "node_startup_ms": %s,\n' "$(case $NODE_STARTUP_MS in '' | *[!0-9.]*) printf 'null' ;; *) printf '%s' "$NODE_STARTUP_MS" ;; esac)"
  printf '    "node_startup_cpu_ms": %s,\n' "$(case $NODE_STARTUP_CPU_MS in '' | *[!0-9.]*) printf 'null' ;; *) printf '%s' "$NODE_STARTUP_CPU_MS" ;; esac)"
  printf '    "node_rss_kb": %s,\n' "$(case $NODE_RSS_KB in '' | *[!0-9]*) printf 'null' ;; *) printf '%s' "$NODE_RSS_KB" ;; esac)"
  printf '    "wall_method": "CLOCK_MONOTONIC around fork+wait (bench/lib/timestat)",\n'
  printf '    "cpu_method": "wait4 rusage user+sys (bench/lib/timestat)",\n'
  printf '    "rss_method": "wait4 ru_maxrss on every timed sample; max over samples"\n'
  printf '  },\n'
  printf '  "benchmarks": {\n'
  for name in "${ORDER[@]}"; do
    [ "$first" = 1 ] || printf ',\n'
    first=0
    printf '    "%s": {\n' "$name"
    printf '      "tier": "%s",\n' "${BENCH_TIER[$name]}"
    printf '      "timeout_ms": %s,\n' "${CASE_TIMEOUT[$name]:-0}"
    if [ -n "${MED["$name:c_ref"]:-}" ]; then
      emit_backend "$name" c_ref '      '
      printf ',\n'
    fi
    for t in $TARGETS; do
      emit_backend "$name" "$t" '      '
      printf ',\n'
    done
    printf '      "ratios": {'
    first_t=1
    for t in $TARGETS; do
      [ "$first_t" = 1 ] || printf ', '
      first_t=0
      if [ -n "${SKIP["$name:$t"]:-}" ]; then
        printf '"%s": { "run_ok": false }' "$t"
        continue
      fi
      if [ -n "${C_RATIO["$name:$t"]:-}" ]; then
        printf '"%s": { "vs_c": %s, "cpu_vs_c": %s, "rss_vs_c": %s' \
          "$t" "${C_RATIO["$name:$t"]}" "${CPU_C_RATIO["$name:$t"]}" "${RSS_C_RATIO["$name:$t"]}"
        if [ "$t" = wasm ] && [ -n "${NET["$name:$t"]:-}" ]; then
          printf ', "net_median_ms": %s, "net_cpu_ms": %s, "net_rss_kb": %s' \
            "${NET["$name:$t"]}" "${CPU_NET["$name:$t"]:-0}" "${RSS_NET["$name:$t"]:-0}"
        fi
        printf ' }'
      else
        printf '"%s": {}' "$t"
      fi
    done
    printf ' }\n'
    printf '    }'
  done
  printf '\n  }\n}\n'
}

ns_per_op() { # name target
  local ops
  ops=$(bench_meta "$1" ops 0)
  if [ "$ops" -gt 0 ] 2>/dev/null; then
    awk -v ms="${MED["$1:$2"]:-0}" -v n="$ops" 'BEGIN { printf "%.2f", ms * 1000000 / n }'
  else
    printf '-'
  fi
}

print_table() {
  note ""
  note "-- 时间口径（wall = 墙钟中位数；cpu = rusage user+sys 中位数；vs_c = 对手写 C）"
  printf '  %-15s %-5s %-10s %9s %9s %8s %8s %8s\n' \
    benchmark tier backend wall_ms cpu_ms ns/op vs_c_w vs_c_c vs_c_r
  local name t tier vs_c vs_c_cpu vs_c_rss
  for name in "${ORDER[@]}"; do
    tier=${BENCH_TIER[$name]}
    if [ -n "${MED["$name:c_ref"]:-}" ]; then
      printf '  %-15s %-5s %-10s %9s %9s %8s %8s %8s\n' "$name" "$tier" c_ref \
        "${MED["$name:c_ref"]}" "${CPU["$name:c_ref"]}" "$(ns_per_op "$name" c_ref)" "-" "-" "-"
    fi
    for t in $TARGETS; do
      if [ -n "${SKIP["$name:$t"]:-}" ]; then
        printf '  %-15s %-5s %-10s %9s %9s %8s %8s %8s\n' "$name" "$tier" "$t" "-" "-" "skipped" "-" "-" "-"
        continue
      fi
      vs_c=${C_RATIO["$name:$t"]:-}
      vs_c_cpu=${CPU_C_RATIO["$name:$t"]:-}
      vs_c_rss=${RSS_C_RATIO["$name:$t"]:-}
      printf '  %-15s %-5s %-10s %9s %9s %8s %8s %8s\n' "$name" "$tier" "$t" \
        "${MED["$name:$t"]}" "${CPU["$name:$t"]}" "$(ns_per_op "$name" "$t")" \
        "${vs_c:+${vs_c}x}" "${vs_c_cpu:+${vs_c_cpu}x}" "${vs_c_rss:+${vs_c_rss}x}"
    done
  done

  note ""
  note "-- 内存口径（rss = 样本峰值；wasm 另给 net = 减空 node 地板；vs_c = 对手写 C）"
  printf '  %-16s %-6s %-10s %12s %12s %10s\n' benchmark tier backend rss_kb net_rss_kb vs_c_rss
  local rss_net
  for name in "${ORDER[@]}"; do
    tier=${BENCH_TIER[$name]}
    if [ -n "${MED["$name:c_ref"]:-}" ]; then
      printf '  %-16s %-6s %-10s %12s %12s %10s\n' "$name" "$tier" c_ref \
        "${RSS["$name:c_ref"]:-0}" "-" "-"
    fi
    for t in $TARGETS; do
      if [ -n "${SKIP["$name:$t"]:-}" ]; then
        printf '  %-16s %-6s %-10s %12s %12s %10s\n' "$name" "$tier" "$t" "-" "-" "skipped"
        continue
      fi
      rss_net=-
      [ "$t" = wasm ] && [ -n "${RSS_NET["$name:$t"]:-}" ] && rss_net=${RSS_NET["$name:$t"]}
      printf '  %-16s %-6s %-10s %12s %12s %10s\n' "$name" "$tier" "$t" \
        "${RSS["$name:$t"]:-0}" "$rss_net" "$(disp "${RSS_C_RATIO["$name:$t"]:-}")"
    done
  done

}

# 分层汇总：每个 tier × 后端一行。几何平均压住单点噪声，max 暴露尾部。
geomean_of() { # 每行一个数
  awk 'BEGIN { n = 0; s = 0 }
       $1 + 0 > 0 { n++; s += log($1 + 0) }
       END { if (n == 0) print "-"; else printf "%.2f", exp(s / n) }'
}

print_tier_table() {
  note ""
  note "-- 分层汇总：几何平均 vs 手写 C；wasm 用 net 口径，无 C 对照显示 -"
  printf '  %-6s %-10s %12s %12s %12s %6s\n' tier backend wall cpu rss cases
  local tiers tier t name n vals_w vals_c vals_r
  tiers=$(for name in "${ORDER[@]}"; do printf '%s\n' "${BENCH_TIER[$name]}"; done | sort -u)
  for tier in $tiers; do
    for t in $TARGETS; do
      n=0
      vals_w=""
      vals_c=""
      vals_r=""
      for name in "${ORDER[@]}"; do
        [ "${BENCH_TIER[$name]}" = "$tier" ] || continue
        [ -n "${SKIP["$name:$t"]:-}" ] && continue
        n=$((n + 1))
        [ -n "${C_RATIO["$name:$t"]:-}" ] || continue
        vals_w+="${C_RATIO["$name:$t"]}"$'\n'
        vals_c+="${CPU_C_RATIO["$name:$t"]}"$'\n'
        vals_r+="${RSS_C_RATIO["$name:$t"]}"$'\n'
      done
      [ "$n" -gt 0 ] || continue
      printf '  %-6s %-10s %12s %12s %12s %6s\n' "$tier" "$t" \
        "$(geomean_of < <(printf '%s' "$vals_w"))" "$(geomean_of < <(printf '%s' "$vals_c"))" \
        "$(geomean_of < <(printf '%s' "$vals_r"))" "$n"
    done
  done
}

# 产物/构建表：最终二进制大小、编译器构建 wall/CPU/RSS、外部工具链 wall/CPU/RSS。
print_artifact_table() {
  note ""
  printf '  %-16s %-11s %10s %10s %10s %10s %10s %10s %10s %8s\n' \
    benchmark backend bin_bytes cg_ms cg_cpu cg_rss tc_ms tc_cpu tc_rss opt_ms
  local name t
  for name in "${ORDER[@]}"; do
    for t in $TARGETS; do
      [ -n "${SKIP["$name:$t"]:-}" ] && continue
      printf '  %-16s %-11s %10s %10s %10s %10s %10s %10s %10s %8s\n' "$name" "$t" \
        "${BIN_BYTES["$name:$t"]:-0}" \
        "${BUILD_CG_MS["$name:$t"]:-0}" "${BUILD_CG_CPU_MS["$name:$t"]:-n/a}" "${BUILD_CG_RSS["$name:$t"]:-n/a}" \
        "${BUILD_TC_MS["$name:$t"]:-0}" "${BUILD_TC_CPU_MS["$name:$t"]:-n/a}" "${BUILD_TC_RSS["$name:$t"]:-n/a}" \
        "${BUILD_POST_MS["$name:$t"]:-0}"
    done
  done
}

# 从基线读一个 ratio：kind = wall|cpu|rss（wasm 的值本身已是 net 口径）。
baseline_ratio() { # name target kind
  local name=$1 target=$2 kind=$3 field v
  case $kind in
    wall) field=vs_c ;;
    cpu) field=cpu_vs_c ;;
    rss) field=rss_vs_c ;;
    *) return 0 ;;
  esac
  v=$(jq -r --arg n "$name" --arg t "$target" --arg f "$field" \
    '.benchmarks[$n].ratios[$t][$f] // empty' "$BASELINE")
  printf '%s' "$v"
}

baseline_abs() { # name target kind(wall|cpu|rss)
  local field=median_ms net_field=net_median_ms
  case ${3:-wall} in
    cpu)
      field=cpu_ms
      net_field=net_cpu_ms
      ;;
    rss)
      field=rss_kb
      net_field=net_rss_kb
      ;;
  esac
  jq -r --arg n "$1" --arg t "$2" --arg f "$field" --arg nf "$net_field" \
    'if $t == "wasm" then (.benchmarks[$n][$t][$nf] // .benchmarks[$n][$t][$f]) else .benchmarks[$n][$t][$f] end // empty' "$BASELINE"
}

baseline_artifact() { # name target
  jq -r --arg n "$1" --arg t "$2" '
    .benchmarks[$n][$t].artifact as $a
    | (($a.binary_bytes // $a.wasm_bytes // (if $t == "wasm" then $a.wat_bytes else $a.bytes end))) // empty' "$BASELINE"
}

# 统一比较：current / baseline → "delta_% verdict"。$4=threshold $5=fail-threshold。
judge_delta() { # cur base threshold fail
  awk -v c="$1" -v b="$2" -v th="$3" -v ft="$4" 'BEGIN {
    if (b + 0 == 0) { print "n/a new"; exit }
    d = (c - b) / b * 100
    if (d > ft) printf "%.1f FAIL\n", d;
    else if (d > th) printf "%.1f WARN\n", d;
    else printf "%.1f ok\n", d;
  }'
}

# ratio-only：CPU ratio 在测量太小时不判。rusage 只有微秒级、进程启动占大头；wasm 的
# net 还要减掉 node 地板，地板估计的少量误差会放大成整倍差。两条下限：当前与 C 的 CPU
# 都 >= 2ms；wasm 的 net >= 2x 地板（与 `bench/README.md` 的 net 口径一致）。
cpu_ratio_skip() { # name target
  local cur=${CPU["$1:$2"]:-0}
  [ "$2" = wasm ] && [ -n "${CPU_NET["$1:$2"]:-}" ] && cur=${CPU_NET["$1:$2"]}
  local ref=${CPU["$1:c_ref"]:-0}
  awk -v c="$cur" -v r="$ref" -v f="${NODE_STARTUP_CPU_MS:-0}" -v t="$2" 'BEGIN {
    if (c + 0 < 2 || r + 0 < 2) exit 0
    if (t == "wasm" && c + 0 < 2 * (f + 0)) exit 0
    exit 1
  }'
}

compare_baseline() {
  command -v jq >/dev/null 2>&1 || die "jq not found (use: nix develop -c bash bench/run.sh)"
  local base_compiler base_arch base_nproc base_load
  base_compiler=$(jq -r '.meta.compiler // "unknown"' "$BASELINE")
  base_arch=$(jq -r '.meta.arch // "unknown"' "$BASELINE")
  base_nproc=$(jq -r '.meta.nproc // "unknown"' "$BASELINE")
  base_load=$(jq -r '.meta.loadavg // "unknown"' "$BASELINE")
  local same_machine=0 same_host=0
  [ "$base_arch" = "$ARCH" ] && [ "$base_nproc" = "$NPROC" ] && same_host=1
  if [ "$RATIO_ONLY" = 0 ] && [ "$same_host" = 1 ] && [ "$base_compiler" = "$VUNA_VERSION" ]; then
    same_machine=1
  fi
  note ""
  note "== 对比基线 =="
  note "baseline: $BASELINE（$(readings_note_source "$BASELINE_SOURCE")）"
  if [ "$RATIO_ONLY" = 1 ]; then
    note "ratio-only（--ratio-only）：判 vs_c CPU / RSS 与产物尺寸；墙钟与绝对毫秒只报告（RSS ratio 在 arch/nproc 不一致时也只报告）"
  elif [ "$same_machine" = 0 ]; then
    note "跨口径基线（arch=$base_arch nproc=$base_nproc compiler=$base_compiler；当前 $ARCH/$NPROC/$VUNA_VERSION）：只比 ratio，软告警"
  fi
  note "loadavg: 基线 $base_load / 当前 $LOADAVG（wall 与 RSS 读数都受宿主负载影响）"
  note "threshold: WARN ${THRESHOLD}% / FAIL ${FAIL_THRESHOLD}% / artifact ${ARTIFACT_THRESHOLD}%"
  if [ "$RATIO_ONLY" = 1 ]; then
    note "ratio-only: CPU ratio FAIL ${RATIO_CPU_FAIL_THRESHOLD}%（灾难级；<2ms 或 net<2x 地板的小项只报告）"
  fi
  printf '  %-16s %-11s %-8s %10s %10s %10s  %s\n' benchmark backend metric cur base delta result
  local warns=0 fails=0 ok=0 news=0 missing=0 accepts=0 name t cur basev delta verdict metric
  for name in "${ORDER[@]}"; do
    for t in $TARGETS; do
      if [ -n "${SKIP["$name:$t"]:-}" ]; then
        printf '  %-16s %-11s %-8s %10s %10s %10s  %s\n' "$name" "$t" wall "-" "-" "-" "skipped(${SKIP["$name:$t"]})"
        continue
      fi
      # 有 C 对照的用例先比三个 ratio（wasm 的比值本身已是减地板的 net 口径）。
      local metric cur label basev curabs unit
      if [ -n "${C_RATIO["$name:$t"]:-}" ]; then
        for metric in wall cpu rss; do
          case $metric in
            wall) cur=${C_RATIO["$name:$t"]} ;;
            cpu) cur=${CPU_C_RATIO["$name:$t"]} ;;
            rss) cur=${RSS_C_RATIO["$name:$t"]} ;;
          esac
          label=$metric
          basev=$(baseline_ratio "$name" "$t" "$label")
          if [ -z "$basev" ]; then
            printf '  %-16s %-11s %-8s %10s %10s %10s  %s\n' "$name" "$t" "$label" "${cur}x" "-" "-" "new"
            news=$((news + 1))
            continue
          fi
          local ratio_fail=$FAIL_THRESHOLD
          if [ "$RATIO_ONLY" = 1 ] && [ "$metric" = cpu ]; then ratio_fail=$RATIO_CPU_FAIL_THRESHOLD; fi
          read -r delta verdict <<<"$(judge_delta "$cur" "$basev" "$THRESHOLD" "$ratio_fail")"
          if [ "$same_machine" = 1 ] && [ -n "$(baseline_abs "$name" "$t" "$metric")" ]; then
            verdict=info
          elif [ "$RATIO_ONLY" = 1 ] && [ "$metric" = rss ] && [ "$same_host" = 0 ]; then
            # 跨机器（arch/nproc 不同）的 RSS ratio 只报告：V8 堆与 ru_maxrss 随宿主规格变化，
            # 本机 16 核重标的基线在 4 核 CI 上会给出 50%+ 假阳性；产物字节仍是严格判据。
            verdict=info
          elif [ "$RATIO_ONLY" = 1 ] && [ "$metric" = wall ]; then
            # 墙钟在共享 runner 上受宿主负载影响；ratio-only 只判 CPU / RSS / 产物尺寸。
            verdict=info
          elif [ "$RATIO_ONLY" = 1 ] && [ "$metric" = cpu ] && cpu_ratio_skip "$name" "$t"; then
            # 小项不判：见 cpu_ratio_skip 的下限。
            verdict=info
          fi
          if [ "$verdict" = WARN ] || [ "$verdict" = FAIL ]; then
            if readings_accepted "$name" "$t"; then verdict=accepted; fi
          fi
          case $verdict in WARN) warns=$((warns + 1)) ;; FAIL) fails=$((fails + 1)) ;; new) news=$((news + 1)) ;; accepted) accepts=$((accepts + 1)) ;; ok) ok=$((ok + 1)) ;; esac
          printf '  %-16s %-11s %-8s %10s %10s %10s  %s\n' "$name" "$t" "$label" "${cur}x" "${basev}x" "${delta}%" "$verdict"
        done
      fi
      # 同机器时再比三个指标的绝对值（ratio 会归一化掉整体变慢）。
      if [ "$same_machine" = 1 ]; then
        for metric in wall cpu rss; do
          case $metric in
            cpu)
              curabs=${CPU["$name:$t"]}
              [ "$t" = wasm ] && [ -n "${CPU_NET["$name:$t"]:-}" ] && curabs=${CPU_NET["$name:$t"]}
              unit=ms
              ;;
            rss)
              curabs=${RSS["$name:$t"]:-0}
              [ "$t" = wasm ] && [ -n "${RSS_NET["$name:$t"]:-}" ] && curabs=${RSS_NET["$name:$t"]}
              unit=KB
              ;;
            *)
              curabs=${MED["$name:$t"]}
              [ "$t" = wasm ] && [ -n "${NET["$name:$t"]:-}" ] && curabs=${NET["$name:$t"]}
              unit=ms
              ;;
          esac
          basev=$(baseline_abs "$name" "$t" "$metric")
          if [ -n "$basev" ]; then
            read -r delta verdict <<<"$(judge_delta "$curabs" "$basev" "$THRESHOLD" "$FAIL_THRESHOLD")"
            # wasm 的 net 是「绝对值 - 地板」：net 不到地板两倍时地板噪声主导，只作参考。
            if [ "$t" = wasm ] && [ "$metric" != rss ]; then
              local floor=$NODE_STARTUP_MS
              [ "$metric" = cpu ] && floor=$NODE_STARTUP_CPU_MS
              if awk -v v="$curabs" -v f="$floor" 'BEGIN { exit !(v + 0 < 2 * (f + 0)) }'; then
                verdict=info
              fi
            fi
            if [ "$verdict" = WARN ] || [ "$verdict" = FAIL ]; then
              if readings_accepted "$name" "$t"; then verdict=accepted; fi
            fi
            case $verdict in WARN) warns=$((warns + 1)) ;; FAIL) fails=$((fails + 1)) ;; new) news=$((news + 1)) ;; accepted) accepts=$((accepts + 1)) ;; *) ok=$((ok + 1)) ;; esac
            printf '  %-16s %-11s %-8s %10s %10s %10s  %s\n' "$name" "$t" "abs_${metric}" "${curabs}${unit}" "${basev}${unit}" "${delta}%" "$verdict"
          fi
        done
      fi
      # 产物字节数
      if [ "$ARTIFACT_THRESHOLD" -gt 0 ]; then
        cur=${BIN_BYTES["$name:$t"]:-}
        basev=$(baseline_artifact "$name" "$t")
        if [ -n "$cur" ] && [ -n "$basev" ]; then
          read -r delta verdict <<<"$(judge_delta "$cur" "$basev" "$ARTIFACT_THRESHOLD" "$FAIL_THRESHOLD")"
          if [ "$verdict" = WARN ] || [ "$verdict" = FAIL ]; then
            if readings_accepted "$name" "$t"; then verdict=accepted; fi
          fi
          case $verdict in WARN) warns=$((warns + 1)) ;; FAIL) fails=$((fails + 1)) ;; new) news=$((news + 1)) ;; accepted) accepts=$((accepts + 1)) ;; *) ok=$((ok + 1)) ;; esac
          printf '  %-16s %-11s %-8s %10s %10s %10s  %s\n' "$name" "$t" artifact "${cur}B" "${basev}B" "${delta}%" "$verdict"
        elif [ -n "$cur" ]; then
          printf '  %-16s %-11s %-8s %10s %10s %10s  %s\n' "$name" "$t" artifact "${cur}B" "-" "-" "new"
          news=$((news + 1))
        fi
      fi
      # 编译器构建指标（仅同口径/同机有意义；跨版本只报 new）
      if [ -n "${BUILD_CG_MS["$name:$t"]:-}" ]; then
        for metric in codegen_ms codegen_cpu_ms codegen_rss_kb toolchain_ms toolchain_cpu_ms toolchain_rss_kb postprocess_ms; do
          if [ "$metric" = postprocess_ms ] && [ "$t" != wasm ]; then continue; fi
          case $metric in
            codegen_ms) cur=${BUILD_CG_MS["$name:$t"]:-} ;;
            codegen_cpu_ms) cur=${BUILD_CG_CPU_MS["$name:$t"]:-} ;;
            codegen_rss_kb) cur=${BUILD_CG_RSS["$name:$t"]:-} ;;
            toolchain_ms) cur=${BUILD_TC_MS["$name:$t"]:-} ;;
            toolchain_cpu_ms) cur=${BUILD_TC_CPU_MS["$name:$t"]:-} ;;
            toolchain_rss_kb) cur=${BUILD_TC_RSS["$name:$t"]:-} ;;
            postprocess_ms) cur=${BUILD_POST_MS["$name:$t"]:-} ;;
          esac
          [ -n "$cur" ] || continue
          basev=$(jq -r --arg n "$name" --arg t "$t" --arg k "$metric" '.benchmarks[$n][$t].build[$k] // empty' "$BASELINE")
          if [ -z "$basev" ]; then
            printf '  %-16s %-11s %-8s %10s %10s %10s  %s\n' "$name" "$t" "$metric" "$cur" "-" "-" "new"
            news=$((news + 1))
            continue
          fi
          if [ "$same_machine" != 1 ]; then
            printf '  %-16s %-11s %-8s %10s %10s %10s  %s\n' "$name" "$t" "$metric" "$cur" "$basev" "-" "different-machine"
            continue
          fi
          read -r delta verdict <<<"$(judge_delta "$cur" "$basev" "$THRESHOLD" "$FAIL_THRESHOLD")"
          if [ "$verdict" = WARN ] || [ "$verdict" = FAIL ]; then
            if readings_accepted "$name" "$t"; then verdict=accepted; fi
          fi
          case $verdict in WARN) warns=$((warns + 1)) ;; FAIL) fails=$((fails + 1)) ;; new) news=$((news + 1)) ;; accepted) accepts=$((accepts + 1)) ;; *) ok=$((ok + 1)) ;; esac
          printf '  %-16s %-11s %-8s %10s %10s %10s  %s\n' "$name" "$t" "$metric" "$cur" "$basev" "${delta}%" "$verdict"
        done
      fi
      # 默认栈探针（信息性）
      if [ "$t" = native ] && [ -n "${DEFAULT_STACK["$name:native"]:-}" ]; then
        cur=${DEFAULT_STACK["$name:native"]}
        basev=$(jq -r --arg n "$name" '.benchmarks[$n].native | if has("default_stack_ok") then (.default_stack_ok | tostring) else empty end' "$BASELINE")
        if [ -n "$basev" ]; then
          verdict=ok
          [ "$cur" != "$basev" ] && verdict=changed
          printf '  %-16s %-11s %-8s %10s %10s %10s  %s\n' "$name" "$t" stack "$cur" "$basev" "-" "$verdict"
        fi
      fi
    done
  done
  # 基线里有、本次没跑（或本次被 --only 排除）的 benchmark：一行列出。
  local bname missing_names=""
  while IFS= read -r bname; do
    [ -n "$bname" ] || continue
    case " ${ORDER[*]} " in *" $bname "*) continue ;; esac
    missing_names+=" $bname"
  done < <(jq -r '.benchmarks | keys[]' "$BASELINE")
  if [ -n "$missing_names" ]; then
    missing=$(printf '%s\n' $missing_names | wc -w | tr -d ' ')
    note "missing (本次未跑):$missing_names"
  fi

  note ""
  note "summary: ok=$ok warn=$warns fail=$fails new=$news missing=$missing accepted=$accepts"
  if [ "$fails" -gt 0 ]; then
    note "PERF-CHECK-FAIL（$fails 项超过 ${FAIL_THRESHOLD}%）"
    return 1
  fi
  if [ "$warns" -gt 0 ]; then
    note "PERF-CHECK-WARN（$warns 项超过 ${THRESHOLD}%）"
    [ "$STRICT" = 1 ] && return 1
    return 0
  fi
  note "PERF-CHECK-OK"
  return 0
}

if [ "$CHECK" = 1 ] && [ -z "$BASELINE" ]; then
  note "baseline: none（没有发布读数 / 本机录制）"
  note "PERF-CHECK-NO-BASELINE（只报告本次读数；建参照用 bench/record.sh）"
fi

if [ "$JSON_OUT" = "-" ]; then
  emit_json
  rc=0
  if [ -n "$BASELINE" ]; then compare_baseline >&2 || rc=$?; fi
  exit $rc
else
  print_table
  print_tier_table
  print_artifact_table
  if [ -n "$JSON_OUT" ]; then
    if [ "$GIT_DIRTY" = true ]; then
      note "warning: 工作树有未提交改动，基线会记 git_dirty=true（$JSON_OUT）" >&2
    fi
    emit_json >"$JSON_OUT"
    note "json: $JSON_OUT"
  fi
  rc=0
  if [ -n "$BASELINE" ]; then compare_baseline || rc=$?; fi
  exit $rc
fi

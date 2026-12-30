#!/usr/bin/env bash
# vuna-perf：生成程序运行时基准（`nix develop -c bash bench/run.sh`）。
#
# 与 bench/bootstrap.sh 的分工：bootstrap.sh 测构建链各阶段；本脚本以生产/观测两趟测
# 每个 tier 示例的产物尺寸、编译器构建与生成程序运行时。
#
# 两趟口径（同一 stage2 编译器）：
#   * 生产趟（默认）：每个 tier 的 vuna 示例按发布口径构建并运行，只收时间/空间指标：
#     最终二进制字节、编译器构建 wall/CPU/峰值 RSS（外部工具链单列）、生成程序运行
#     wall/CPU/峰值 RSS；不统计 `.s` 文本，也不在计时样本里打开 GC 诊断。
#   * 观测趟（`--obs`）：同一编译器、独立空 store 重新构建，开 `VUNA_OBS`
#     收编译器 counter 次数（`ph:"C"`，不含时间字段），并单独跑一次程序收 GC 分配/
#     回收次数；输出独立报告，不参与生产基线的阈值。
#
# 口径：
#   * 每个 benchmark 是 `bench/programs/t<N>/<name>/<name>.vuna`；`.out` 是 golden；
#     同目录 `<name>.c` 是可选的手写 C 对照；`t<N>` 是机制分层（见 `bench/programs/TIERS.md`）。
#   * 可选 `<name>.bench` sidecar（`key=value`）：
#       repeat=N      每次计时采样内重复运行 N 次（默认 1；小项 / 启动成本用）
#       ops=N         该程序一次运行的代表性操作数（默认 0 = 不报 ns/op）
#       c=path        额外参与 C 对照链接的 C 源（相对 case 所在目录）
#       n=N           C 对照的 argv（有 <name>.c 时用）
#       cc_flags=...  C 对照的额外 cc 参数
#       timeout_x=N   运行超时 = N × 参照耗时（缺省按 tier）
#       timeout_ms=N  绝对运行超时
#       skip=1        不参与默认集合
#       region_peak_max=N  region 峰值上限（字节，分配门禁断言用；缺省 65536）
#   * 每个样本由 `bench/lib/timestat` 一次运行同时给出三个指标：墙钟（CLOCK_MONOTONIC）、
#     CPU（wait4 rusage 的 user+sys，微秒级）、峰值 RSS（ru_maxrss）；每项先 warmup 再跑
#     --runs 个样本，墙钟与 CPU 取中位数、RSS 取最大值。
#   * native 进程由入口自带栈运行（默认 1 MiB 初始虚拟、按需增长，独立于 `ulimit -s`）；`stack_policy`
#     记进 JSON。
#   * 对照列（可选属性）：手写 C（`c_ref`，有 `.c` 就测）。被测后端对 C 给 `vs_c` 的墙钟、
#     CPU、RSS 三套比值，仅记录在 JSON 作为参考，不参与发布基线对比；没有 C 对照的用例只记录绝对值。
#   * 另记最终二进制 `artifact.binary_bytes`、构建
#     `build{codegen_ms,codegen_cpu_ms,codegen_rss_kb,toolchain_ms,toolchain_cpu_ms,
#     toolchain_rss_kb}`（二进制由 flake 固定工具链生成，大小跨机器可比；耗时/RSS 只同机
#     可比，负载波动时看 CPU）。
#   * 基线是上一版发布的读数（`readings-<version>-…`，见 bench/lib/readings.sh 的解析顺序）；
#     `--check` 只比本次实际跑的 benchmark，并报告 `new` / `missing`。
#   * A/B（发布基线口径）：`--save-binaries DIR` 存档本版编译的 native 产物和清单
#     （每例 source_hash + sha256）；`--ab-dir DIR` 读上一版存档，source_hash 相同时与
#     本版产物在同一 job 内交错采样，输出 `ab` 块（当前/上一版 CPU、RSS、paired ratio）。
set -euo pipefail

RUNS=3
WARMUP=1
THRESHOLD=20
FAIL_THRESHOLD=50
ARTIFACT_THRESHOLD=20
STRICT=0
LIST=0
JSON_OUT=""
BASELINE=""
CHECK=0
ONLY=""
TIER_FILTER=""
C_REF=auto
OBS_MODE=0
SAVE_BINARIES_DIR=""
AB_DIR=""
OBS_LEVEL=${VUNA_OBS_LEVEL:-2}
TARGETS="native"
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
  --accept PATTERN       接受某项回归（glob，匹配 <name> 或 <name>:native；可重复，也可用 $VUNA_ACCEPT）
  --save-binaries DIR    存档本版编译的 native 产物与 manifest.json（供下一版同 job A/B）
  --ab-dir DIR           上一版 `--save-binaries` 目录：源码哈希一致时同 job 交错 A/B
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
    --save-binaries)
      [ $# -ge 2 ] || die "--save-binaries needs a value"
      SAVE_BINARIES_DIR=$2
      shift 2
      ;;
    --save-binaries=*)
      SAVE_BINARIES_DIR=${1#*=}
      shift
      ;;
    --ab-dir)
      [ $# -ge 2 ] || die "--ab-dir needs a value"
      AB_DIR=$2
      shift 2
      ;;
    --ab-dir=*)
      AB_DIR=${1#*=}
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
  printf '  %-16s %-6s %-6s %s\n' benchmark tier repeat notes
  for name in $BENCHES; do
    r=$(bench_meta "$name" repeat 1)
    c=$(bench_meta "$name" c "")
    o=$(bench_meta "$name" ops 0)
    extra=""
    [ -n "$c" ] && extra="c=$c"
    [ "$o" != 0 ] && extra="$extra ops=$o"
    printf '  %-16s %-6s %-6s %s\n' "$name" "${BENCH_TIER[$name]}" "$r" "$extra"
  done
  exit 0
fi

command -v "$VUNA_BIN" >/dev/null 2>&1 || die "vuna not found: $VUNA_BIN"
# timestat（三指标采样）与手写 C 对照都要 cc。
command -v "$CC_BIN" >/dev/null 2>&1 || die "cc not found: $CC_BIN（timestat 与手写 C 对照需要）"
STACK_POLICY=self-managed

if [ "$OBS_MODE" = 1 ] && [ "$CHECK" = 1 ]; then
  die "--obs 不支持 --check（观测报告独立记录）"
fi
if [ "$OBS_MODE" = 1 ] && { [ -n "$AB_DIR" ] || [ -n "$SAVE_BINARIES_DIR" ]; }; then
  die "--obs 不支持 --ab-dir / --save-binaries"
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

# 四位小数 ratio：A/B 输出用，避免 2 位小数吞掉几个百分点的变化。
ratio4_of() {
  awk -v a="$1" -v b="$2" 'BEGIN { if (b + 0 <= 0) print "0"; else printf "%.4f", a / b }'
}

# 每对样本的 ratio 中位数；$1=cur 值列表 $2=prev 值列表（空格分隔，按采样轮配对）。
paired_ratio_median() {
  local cur=$1 prev=$2
  awk -v c="$cur" -v p="$prev" 'BEGIN {
    nc = split(c, a, " "); np = split(p, b, " ")
    n = nc < np ? nc : np
    if (n == 0) { print "0"; exit }
    for (i = 1; i <= n; i++) {
      if ((b[i] + 0) <= 0 || (a[i] + 0) <= 0) { print "0"; exit }
      r[i] = (a[i] + 0) / (b[i] + 0)
    }
    for (i = 2; i <= n; i++) {
      v = r[i]
      for (j = i - 1; j >= 1 && r[j] > v; j--) r[j + 1] = r[j]
      r[j + 1] = v
    }
    if (n % 2) printf "%.4f\n", r[(n + 1) / 2]
    else printf "%.4f\n", (r[n / 2] + r[n / 2 + 1]) / 2
  }'
}

# 用例源指纹：影响 vuna 产物与负载的输入（.vuna / .out / sidecar / sidecar c= 链入的
# C 源）按名字和内容哈希；手写 C 对照 <name>.c 的变化不影响 A/B。
# 只有上一版与当前版指纹一致，才把性能差异归因于编译器。
bench_source_hash() { # name
  local bdir=${BENCH_DIR[$1]}
  local name=$1 cfile
  local -a files=("$name.vuna" "$name.out")
  [ -f "$bdir/$name.bench" ] && files+=("$name.bench")
  cfile=$(bench_meta "$name" c "")
  if [ -n "$cfile" ] && [ -f "$bdir/$cfile" ]; then
    files+=("$cfile")
  fi
  (
    printf '%s\n' "${files[@]}" | LC_ALL=C sort -u | while IFS= read -r fname; do
      printf '%s\0' "$fname"
      sha256sum "$bdir/$fname" | cut -d' ' -f1
    done
  ) | sha256sum | cut -d' ' -f1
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

# native 产物由入口自带栈运行。
run_target() { vuna_run_target "$2"; }

# 运行超时：按 ms 包一层 coreutils timeout（退出码 124 = 超时）。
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
  timeout -s TERM -k 2 "$secs" "$prog"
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

declare -A MED CPU RSS WALLVALS CPUVALS \
  C_RATIO CPU_C_RATIO RSS_C_RATIO \
  DEFAULT_STACK SKIP CASE_TIMEOUT \
  GCU_ALLOC GCU_ALLOC_OP GCU_COLL_MINOR GCU_COLL_FULL GCU_TIME GCU_TIME_OP \
  GCU_LIVE GCU_TOP GCU_MAPPED GCU_MEM \
  GCU_CARDS GCU_SEGS GCU_OBJS GCU_SPAN \
  GCU_STEADY_ALLOC GCU_STEADY_ALLOC_OP GCU_STEADY_COLL_MINOR GCU_STEADY_COLL_FULL \
  GCU_STEADY_TIME GCU_STEADY_TIME_OP GCU_STARTUP_ALLOC \
  GCU_REGION_ALLOC GCU_REGION_LIVE GCU_REGION_PEAK GCU_REGION_FREED GCU_REGION_ENTERS \
  GCU_REGION_COPY_COUNT GCU_REGION_COPY_BYTES \
  GCU_OWNED_ALLOC GCU_OWNED_FREE GCU_OWNED_REUSE \
  GCU_DROP_CLEANUP GCU_DROP_OWNED GCU_DROP_RELEASE \
  OBS_BIN_BYTES OBS_TEXT_BYTES OBS_TEXT_INSNS OBS_INSTR OBS_INSTR_OP OBS_INSTR_NOTE \
  ART_BYTES ART_LINES SAMPLE_LOG \
  BIN_BYTES BUILD_CG_MS BUILD_TC_MS \
  BUILD_CG_CPU_MS BUILD_TC_CPU_MS BUILD_CG_RSS BUILD_TC_RSS \
  OBS_COUNTERS OBS_OK OBS_SKIP \
  AB_PREV_HASH AB_PREV_SHA AB_STATUS AB_SRC_HASH \
  AB_CPU_RATIO AB_RSS_RATIO AB_PAIR_RATIO
ORDER=()
OBS_ORDER=()
AB_ARCH_MISMATCH=0

if [ -n "$SAVE_BINARIES_DIR" ]; then
  mkdir -p "$SAVE_BINARIES_DIR/bin" || die "cannot create --save-binaries dir: $SAVE_BINARIES_DIR"
  SAVE_BINARIES_DIR=$(cd "$SAVE_BINARIES_DIR" && pwd)
  mkdir -p "$SAVE_BINARIES_DIR/bin"
fi
if [ -n "$AB_DIR" ]; then
  [ -d "$AB_DIR" ] || die "--ab-dir not found: $AB_DIR"
  AB_DIR=$(cd "$AB_DIR" && pwd)
  [ -f "$AB_DIR/manifest.json" ] || die "--ab-dir missing manifest.json: $AB_DIR"
  command -v jq >/dev/null 2>&1 || die "jq not found（--ab-dir 解析 manifest 需要 jq）"
  jq -e '.schema == 1 and (.cases | type) == "object"' "$AB_DIR/manifest.json" >/dev/null 2>&1 ||
    die "invalid --ab-dir manifest: $AB_DIR/manifest.json"
  ab_arch=$(jq -r '.meta.arch // ""' "$AB_DIR/manifest.json")
  [ "$ab_arch" = "$ARCH" ] || AB_ARCH_MISMATCH=1
  while IFS=$'\t' read -r name hash sha; do
    [ -n "$name" ] || continue
    AB_PREV_HASH[$name]=$hash
    AB_PREV_SHA[$name]=$sha
  done < <(jq -r '.cases | to_entries[] | [.key, (.value.source_hash // ""), (.value.binary_sha256 // "")] | @tsv' "$AB_DIR/manifest.json")
fi

artifact_measure() { # name target dir
  local name=$1 target=$2 dir=$3
  local bin
  bin=$(vuna_binary_path "$dir")
  BIN_BYTES["$name:$target"]=$(wc -c <"$bin" | tr -d ' ')
}

# 编译一个被测后端到 <dir>/prog；<name>.bench 的 `c=` 参与链接。
build_target() { # name target dir
  local name=$1 target=$2 dir=$3
  local csrc
  csrc=$(bench_meta "$name" c "")
  local -a csrcs=()
  [ -n "$csrc" ] && csrcs=("${BENCH_DIR[$name]}/$csrc")
  vuna_build_target "${BENCH_DIR[$name]}/$name.vuna" "$dir" "${csrcs[@]}" || return 1
  BUILD_CG_MS["$name:$target"]=$LAST_CODEGEN_MS
  BUILD_TC_MS["$name:$target"]=$LAST_TOOLCHAIN_MS
  BUILD_CG_CPU_MS["$name:$target"]=$LAST_CODEGEN_CPU_MS
  BUILD_TC_CPU_MS["$name:$target"]=$LAST_TOOLCHAIN_CPU_MS
  BUILD_CG_RSS["$name:$target"]="${LAST_CODEGEN_RSS_KB:-}"
  BUILD_TC_RSS["$name:$target"]="${LAST_TOOLCHAIN_RSS_KB:-}"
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
  MS_CMD=("$prog" "$@")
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
      local agg alloc cmin cfull gc_time live mapped cards segs objs span
      local stline enline stot etot sn en sgc egc sm st
      local ral rlv rpk rfr ren rcp rcb oal ofr ore dcl dow dro
      agg=$(grep ' gc n=' "$log" | awk '
        {
          seen = 1
          for (i = 1; i <= NF; i++) {
            split($i, kv, "=")
            k = kv[1]; v = kv[2] + 0
            if (k == "live" && v > maxlive) maxlive = v
            if (k == "mapped" && v > maxmapped) maxmapped = v
            if (k == "cards" && v > maxcards) maxcards = v
            if (k == "segs" && v > maxsegs) maxsegs = v
            if (k == "objs" && v > maxobjs) maxobjs = v
            if (k == "span" && v > maxspan) maxspan = v
            if (k == "alloc") sumalloc += v
            if (k == "gcus") gcus = v
            if (k == "gen" && kv[2] == "minor") minor++
            if (k == "gen" && kv[2] == "full") full++
          }
        }
        END {
          if (!seen) { printf "NA" }
          else {
            printf "%d %d %d %d %d %d %d %d %d %d",
              sumalloc, minor, full, gcus, maxlive, maxmapped,
              maxcards, maxsegs, maxobjs, maxspan
          }
        }
      ' || true)
      stline=$(grep ' gcstart ' "$log" | tail -n 1 || true)
      enline=$(grep ' gcend ' "$log" | tail -n 1 || true)
      if [ "$agg" != "NA" ]; then
        read -r alloc cmin cfull gc_time live mapped cards segs objs span <<<"$agg"
        GCU_ALLOC[$key]=$alloc
        GCU_COLL_MINOR[$key]=$cmin
        GCU_COLL_FULL[$key]=$cfull
        GCU_TIME[$key]=$gc_time
        GCU_LIVE[$key]=$live
        GCU_TOP[$key]=$mapped
        GCU_MAPPED[$key]=$mapped
        GCU_CARDS[$key]=$cards
        GCU_SEGS[$key]=$segs
        GCU_OBJS[$key]=$objs
        GCU_SPAN[$key]=$span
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
      # region 生命周期读数：退出快照的累计分配 / 当前保留 / 单 fiber 高水位 / 复位释放 /
      # 进入次数 / 提升复制次数与负载字节；gcend 同带 owned 计数与 drop 计数。
      if [ -n "$enline" ]; then
        ral=$(printf '%s' "$enline" | sed -n 's/.* ralloc=\([0-9][0-9]*\).*/\1/p')
        rlv=$(printf '%s' "$enline" | sed -n 's/.* rlive=\([0-9][0-9]*\).*/\1/p')
        rpk=$(printf '%s' "$enline" | sed -n 's/.* rpeak=\([0-9][0-9]*\).*/\1/p')
        rfr=$(printf '%s' "$enline" | sed -n 's/.* rfreed=\([0-9][0-9]*\).*/\1/p')
        ren=$(printf '%s' "$enline" | sed -n 's/.* renter=\([0-9][0-9]*\).*/\1/p')
        rcp=$(printf '%s' "$enline" | sed -n 's/.* rcopy=\([0-9][0-9]*\).*/\1/p')
        rcb=$(printf '%s' "$enline" | sed -n 's/.* rcopyb=\([0-9][0-9]*\).*/\1/p')
        if [ -n "$ral" ] && [ -n "$rlv" ] && [ -n "$rpk" ] && [ -n "$rfr" ] && [ -n "$ren" ] && [ -n "$rcp" ] && [ -n "$rcb" ]; then
          GCU_REGION_ALLOC[$key]=$ral
          GCU_REGION_LIVE[$key]=$rlv
          GCU_REGION_PEAK[$key]=$rpk
          GCU_REGION_FREED[$key]=$rfr
          GCU_REGION_ENTERS[$key]=$ren
          GCU_REGION_COPY_COUNT[$key]=$rcp
          GCU_REGION_COPY_BYTES[$key]=$rcb
        fi
        oal=$(printf '%s' "$enline" | sed -n 's/.* oalloc=\([0-9][0-9]*\).*/\1/p')
        ofr=$(printf '%s' "$enline" | sed -n 's/.* ofree=\([0-9][0-9]*\).*/\1/p')
        ore=$(printf '%s' "$enline" | sed -n 's/.* oreuse=\([0-9][0-9]*\).*/\1/p')
        if [ -n "$oal" ] && [ -n "$ofr" ] && [ -n "$ore" ]; then
          GCU_OWNED_ALLOC[$key]=$oal
          GCU_OWNED_FREE[$key]=$ofr
          GCU_OWNED_REUSE[$key]=$ore
        fi
        dcl=$(printf '%s' "$enline" | sed -n 's/.* dropclean=\([0-9][0-9]*\).*/\1/p')
        dow=$(printf '%s' "$enline" | sed -n 's/.* dropowned=\([0-9][0-9]*\).*/\1/p')
        dro=$(printf '%s' "$enline" | sed -n 's/.* droprelease=\([0-9][0-9]*\).*/\1/p')
        if [ -n "$dcl" ] && [ -n "$dow" ] && [ -n "$dro" ]; then
          GCU_DROP_CLEANUP[$key]=$dcl
          GCU_DROP_OWNED[$key]=$dow
          GCU_DROP_RELEASE[$key]=$dro
        fi
      fi
      ;;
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
  local golden repeat csrc src_hash
  [ -f "$src" ] || die "missing benchmark: $src"
  [ -f "$bdir/$name.out" ] || die "missing golden: $name.out"
  golden=$(cat "$bdir/$name.out")
  repeat=$(bench_meta "$name" repeat 1)
  csrc=$(bench_meta "$name" c "")
  src_hash=$(bench_source_hash "$name")
  AB_SRC_HASH["$name"]=$src_hash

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
    active+=" $t"
    dir=$WORK/$name-$t
    if ! build_target "$name" "$t" "$dir"; then
      die "$name ($t): build failed (see $WORK/$name.$t.*.log)"
    fi
    PROGS[$t]=$dir/prog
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
    actual=$(capture_target "$t" "${PROGS[$t]}" 2>&1 || true)
    die "$name ($t): output mismatch or crash
  expected: $golden
  actual:   $actual"
  done

  if [ -n "$SAVE_BINARIES_DIR" ] && [ -z "${SKIP["$name:native"]:-}" ] && [ -f "${PROGS[native]:-}" ]; then
    cp "${PROGS[native]}" "$SAVE_BINARIES_DIR/bin/$name"
    chmod +x "$SAVE_BINARIES_DIR/bin/$name"
  fi

  # 上一版二进制：只按源码指纹匹配，不调用旧编译器；校验 golden 后才参与采样。
  local oldprog="" ab_ready=0
  if [ -n "$AB_DIR" ]; then
    if [ "$AB_ARCH_MISMATCH" = 1 ]; then
      AB_STATUS[$name]=arch_mismatch
    elif [ -n "${SKIP["$name:native"]:-}" ]; then
      AB_STATUS[$name]=current_skipped
    elif [ -z "${AB_PREV_HASH[$name]:-}" ]; then
      AB_STATUS[$name]=missing
    elif [ "${AB_PREV_HASH[$name]}" != "$src_hash" ]; then
      AB_STATUS[$name]=source_changed
    else
      oldprog=$AB_DIR/bin/$name
      if [ ! -f "$oldprog" ]; then
        AB_STATUS[$name]=binary_missing
      elif [ "$(sha256sum "$oldprog" | cut -d' ' -f1)" != "${AB_PREV_SHA[$name]:-}" ]; then
        AB_STATUS[$name]=binary_mismatch
      else
        chmod u+x "$oldprog" 2>/dev/null || true
        rc=0
        check_target prev "$oldprog" "$golden" || rc=$?
        if [ "$rc" -eq 0 ]; then
          ab_ready=1
        else
          AB_STATUS[$name]=old_run_failed
          oldprog=""
        fi
      fi
    fi
    if [ "$ab_ready" != 1 ]; then
      note "  ab: skipped (${AB_STATUS[$name]})"
    fi
  fi

  local i
  for ((i = 1; i < WARMUP; i++)); do
    [ -n "$cprog" ] && { run_target c_ref "$cprog" >/dev/null 2>&1 || true; }
    [ "$ab_ready" = 1 ] && { run_target prev "$oldprog" >/dev/null 2>&1 || true; }
    for t in $active; do
      [ -n "${SKIP["$name:$t"]:-}" ] && continue
      run_target "$t" "${PROGS[$t]}" >/dev/null 2>&1 || true
    done
  done

  # 采样：每个样本由 timestat 一次给出墙钟 / CPU / 峰值 RSS。超时是硬失败（记 timeout），
  # 不是慢：它说明实现已经越过该层允许的倍数。奇数轮先跑被测后端：参照与被测在
  # 同一次测量里交错，避免宿主负载的单调漂移系统性偏向先跑的一方；有 A/B 时把上一版
  # 二进制也放进同一轮交错。
  local phase phases
  for ((i = 0; i < RUNS; i++)); do
    if [ $((i % 2)) -eq 0 ]; then
      if [ "$ab_ready" = 1 ]; then phases="refs prev targets"; else phases="refs targets"; fi
    else
      if [ "$ab_ready" = 1 ]; then phases="targets prev refs"; else phases="targets refs"; fi
    fi
    for phase in $phases; do
      if [ "$phase" = refs ]; then
        if [ -n "$cprog" ]; then
          # shellcheck disable=SC2086  # n= 可能是多个 argv（如 "5000 10000"）
          take_sample "$name" c_ref "$creal" 1 $cn || die "$name (c_ref): timed sample failed (exit $SAMPLE_RC)"
        fi
        continue
      fi
      if [ "$phase" = prev ]; then
        rc=0
        take_sample "$name" prev "$oldprog" "$repeat" || rc=$?
        if [ "$rc" -ne 0 ]; then
          AB_STATUS[$name]=old_sample_failed
          ab_ready=0
          oldprog=""
          note "  ab: prev sample failed (exit $SAMPLE_RC)"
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
  done
  if [ -n "$AB_DIR" ] && [ "$ab_ready" = 1 ] && [ -n "${MED["$name:native"]:-}" ]; then
    MED["$name:prev"]=$(median_of ${WALLVALS["$name:prev"]})
    CPU["$name:prev"]=$(median_of ${CPUVALS["$name:prev"]})
    [ -n "${RSS["$name:prev"]:-}" ] || RSS["$name:prev"]=0
    AB_STATUS[$name]=ok
    AB_CPU_RATIO[$name]=$(ratio4_of "${CPU["$name:native"]}" "${CPU["$name:prev"]}")
    AB_RSS_RATIO[$name]=$(ratio4_of "${RSS["$name:native"]:-0}" "${RSS["$name:prev"]:-0}")
    AB_PAIR_RATIO[$name]=$(paired_ratio_median "${CPUVALS["$name:native"]}" "${CPUVALS["$name:prev"]}")
  elif [ -n "$AB_DIR" ] && [ "$ab_ready" = 1 ]; then
    AB_STATUS[$name]=current_skipped
  fi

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
    local w=${MED["$name:$t"]} c=${CPU["$name:$t"]} r=${RSS["$name:$t"]:-0}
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
    note "  $t ${MED["$name:$t"]} ms / ${CPU["$name:$t"]} cpu / ${RSS["$name:$t"]:-0} KB$csuffix"
  done
  if [ -n "${DEFAULT_STACK["$name:native"]:-}" ]; then
    note "  native default_stack_ok=${DEFAULT_STACK["$name:native"]}"
  fi
  if [ -n "$AB_DIR" ] && [ "${AB_STATUS[$name]:-}" = ok ]; then
    note "  ab prev->cur cpu ${CPU["$name:prev"]} -> ${CPU["$name:native"]} ms (${AB_CPU_RATIO[$name]}x, paired ${AB_PAIR_RATIO[$name]}x)"
  fi
}

emit_gc_object() { # name target
  local gkey="$1:$2"
  printf '{ "alloc_bytes": %s, "alloc_bytes_per_op": %s, "collections_minor": %s, "collections_full": %s, "gc_time_us": %s, "gc_time_us_per_op": %s, "live_bytes": %s, "top_heap_bytes": %s, "mapped_bytes": %s, "memory_bytes": %s, "cards_max": %s, "segs_max": %s, "objs_max": %s, "span_max": %s, "startup": { "alloc_bytes": %s }, "steady": { "alloc_bytes": %s, "alloc_bytes_per_op": %s, "collections_minor": %s, "collections_full": %s, "gc_time_us": %s, "gc_time_us_per_op": %s } }' \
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
    "$(json_or_null "${GCU_CARDS[$gkey]:-}")" \
    "$(json_or_null "${GCU_SEGS[$gkey]:-}")" \
    "$(json_or_null "${GCU_OBJS[$gkey]:-}")" \
    "$(json_or_null "${GCU_SPAN[$gkey]:-}")" \
    "$(json_or_null "${GCU_STARTUP_ALLOC[$gkey]:-}")" \
    "$(json_or_null "${GCU_STEADY_ALLOC[$gkey]:-}")" \
    "$(json_or_null "${GCU_STEADY_ALLOC_OP[$gkey]:-}")" \
    "$(json_or_null "${GCU_STEADY_COLL_MINOR[$gkey]:-}")" \
    "$(json_or_null "${GCU_STEADY_COLL_FULL[$gkey]:-}")" \
    "$(json_or_null "${GCU_STEADY_TIME[$gkey]:-}")" \
    "$(json_or_null "${GCU_STEADY_TIME_OP[$gkey]:-}")"
}

emit_region_object() { # name target
  local rkey="$1:$2"
  printf '{ "alloc_bytes": %s, "live_bytes": %s, "peak_bytes": %s, "freed_bytes": %s, "enters": %s, "copy_count": %s, "copy_bytes": %s }' \
    "$(json_or_null "${GCU_REGION_ALLOC[$rkey]:-}")" \
    "$(json_or_null "${GCU_REGION_LIVE[$rkey]:-}")" \
    "$(json_or_null "${GCU_REGION_PEAK[$rkey]:-}")" \
    "$(json_or_null "${GCU_REGION_FREED[$rkey]:-}")" \
    "$(json_or_null "${GCU_REGION_ENTERS[$rkey]:-}")" \
    "$(json_or_null "${GCU_REGION_COPY_COUNT[$rkey]:-}")" \
    "$(json_or_null "${GCU_REGION_COPY_BYTES[$rkey]:-}")"
}

emit_owned_object() { # name target
  local okey="$1:$2"
  printf '{ "alloc_count": %s, "free_count": %s, "reuse_count": %s }' \
    "$(json_or_null "${GCU_OWNED_ALLOC[$okey]:-}")" \
    "$(json_or_null "${GCU_OWNED_FREE[$okey]:-}")" \
    "$(json_or_null "${GCU_OWNED_REUSE[$okey]:-}")"
}

emit_drops_object() { # name target
  local dkey="$1:$2"
  printf '{ "cleanup_count": %s, "owned_count": %s, "release_count": %s }' \
    "$(json_or_null "${GCU_DROP_CLEANUP[$dkey]:-}")" \
    "$(json_or_null "${GCU_DROP_OWNED[$dkey]:-}")" \
    "$(json_or_null "${GCU_DROP_RELEASE[$dkey]:-}")"
}

# 观测趟的产物静态读数：最终二进制字节、ELF `.text` 字节与反汇编指令条数
# （跨机器确定可比；`.text` 指令条数是动态指令数不可用时的确定性静态兜底）。
obs_measure_artifact() { # name dir
  local name=$1 dir=$2 bin text insns
  bin=$(vuna_binary_path "$dir")
  [ -f "$bin" ] || return 0
  OBS_BIN_BYTES[$name]=$(wc -c <"$bin" | tr -d ' ')
  if command -v size >/dev/null 2>&1; then
    text=$(size -A "$bin" 2>/dev/null | awk '$1 == ".text" { print $2; exit }')
    [ -n "$text" ] && OBS_TEXT_BYTES[$name]=$text
  fi
  if command -v objdump >/dev/null 2>&1; then
    insns=$(objdump -d --no-show-raw-insn "$bin" 2>/dev/null |
      awk '/^[[:space:]]+[0-9a-f]+:/ { n++ } END { if (n > 0) print n }')
    [ -n "$insns" ] && OBS_TEXT_INSNS[$name]=$insns
  fi
}

# 观测趟的动态指令数：单独一次干净运行（不打开 GC 日志 / OBS），用
# `perf stat -e instructions:u` 计用户态指令数。注意：依赖 perf_event 权限与可用 PMU；
# GitHub hosted runner 的虚拟机不提供可用的 perf_event/PMU（即使放开 sysctl 也失败），
# 因此 producer 在不可用时记录 null 并在 job 日志说明；PR 门禁只在双方都有读数时把它
# 作为硬指标，缺失时由 artifact.instructions（静态反汇编指令数）与编译器工作计数等
# 确定性指标兜底（见 scripts/ci/check-bench-perf.sh）。
obs_measure_instructions() { # name dir golden
  local name=$1 dir=$2 golden=$3
  local prog=$dir/prog statfile=$dir.instructions.stat out=$dir.instructions.out err=$dir.instructions.err
  local rc=0 num="" ops
  if ! command -v perf >/dev/null 2>&1; then
    OBS_INSTR_NOTE[$name]="perf not found"
    note "  instructions unavailable (perf not found)"
    return 0
  fi
  if command -v timeout >/dev/null 2>&1; then
    env -u VUNA_OBS -u VUNA_OBS_FILE -u VUNA_NATIVE_GC_LOG \
      timeout -s TERM -k 2 "${VUNA_OBS_TIMEOUT_SECS:-300}" \
      perf stat -x, -e instructions:u -o "$statfile" -- "$prog" \
      >"$out" 2>"$err" || rc=$?
  else
    env -u VUNA_OBS -u VUNA_OBS_FILE -u VUNA_NATIVE_GC_LOG \
      perf stat -x, -e instructions:u -o "$statfile" -- "$prog" \
      >"$out" 2>"$err" || rc=$?
  fi
  if [ "$rc" -ne 0 ]; then
    local reason=""
    reason=$(head -n 1 "$err" 2>/dev/null | tr '\t\r\n' '   ' || true)
    if [ -z "$reason" ] && [ -f "$statfile" ]; then
      reason=$(head -n 1 "$statfile" 2>/dev/null | tr '\t\r\n' '   ' || true)
    fi
    OBS_INSTR_NOTE[$name]="perf exit $rc${reason:+: $reason}"
    note "  instructions unavailable (perf exit $rc${reason:+: $reason})"
    return 0
  fi
  if [ "$(cat "$out")" != "$golden" ]; then
    OBS_INSTR_NOTE[$name]="output mismatch"
    note "  instructions run output mismatch"
    return 0
  fi
  num=$(awk -F, '/instructions/ { gsub(/[^0-9]/, "", $1); if ($1 != "") { print $1; exit } }' "$statfile" 2>/dev/null || true)
  if [ -z "$num" ]; then
    OBS_INSTR_NOTE[$name]="cannot parse perf output"
    note "  instructions unavailable (cannot parse perf output)"
    return 0
  fi
  OBS_INSTR[$name]=$num
  ops=$(bench_meta "$name" ops 0)
  if [ "$ops" -gt 0 ] 2>/dev/null; then
    OBS_INSTR_OP[$name]=$(awk -v n="$num" -v o="$ops" 'BEGIN { printf "%.2f", n / o }')
  fi
  note "  instructions=$num"
}

run_obs_bench() { # name
  local name=$1
  local bdir=${BENCH_DIR[$name]}
  local src=$bdir/$name.vuna
  local golden repeat csrc
  [ -f "$src" ] || die "missing benchmark: $src"
  [ -f "$bdir/$name.out" ] || die "missing golden: $name.out"
  golden=$(cat "$bdir/$name.out")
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
  if ! vuna_build_target "$src" "$dir" "${csrcs[@]}"; then
    note "  obs build failed (see $dir.codegen.log)"
    OBS_SKIP["$name"]=build
    OBS_COUNTERS["$name"]='{}'
  else
    OBS_SKIP["$name"]=""
    obs_measure_artifact "$name" "$dir"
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
      obs_measure_instructions "$name" "$dir" "$golden"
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
  local ginstr=${OBS_INSTR[$name]:-n/a}
  note "  counters=$ncounters gc=$([ "${OBS_OK[$name]}" = true ] && printf ok || printf "${OBS_SKIP[$name]:-failed}") instructions=$ginstr"
  # 观测趟每个用例用独立空 store；成功后立即清掉产物/store，避免全量并行 old/new
  # 时临时盘累积。失败用例保留日志到 WORK 清理为止。
  rm -rf "$dir.store"
  if [ -z "${OBS_SKIP[$name]:-}" ]; then
    rm -rf "$dir"
  fi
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
  printf '    "obs_level": %s,\n' "$OBS_LEVEL"
  printf '    "target": "native",\n'
  printf '    "store_mode": "isolated-per-case",\n'
  printf '    "instructions_method": "perf stat -e instructions:u（单独干净运行）"\n'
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
    printf ', "region": '
    emit_region_object "$name" native
    printf ', "owned": '
    emit_owned_object "$name" native
    printf ', "drops": '
    emit_drops_object "$name" native
    printf ', "artifact": { "binary_bytes": %s, "text_bytes": %s, "instructions": %s }' \
      "$(json_or_null "${OBS_BIN_BYTES[$name]:-}")" \
      "$(json_or_null "${OBS_TEXT_BYTES[$name]:-}")" \
      "$(json_or_null "${OBS_TEXT_INSNS[$name]:-}")"
    printf ', "instructions": %s, "instructions_per_op": %s' \
      "$(json_or_null "${OBS_INSTR[$name]:-}")" \
      "$(json_or_null "${OBS_INSTR_OP[$name]:-}")"
    if [ -n "${OBS_INSTR_NOTE[$name]:-}" ]; then
      printf ', "instructions_note": "%s"' "$(json_escape "${OBS_INSTR_NOTE[$name]}")"
    fi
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

emit_binaries_manifest() {
  local first=1 name bin sha bytes
  printf '{\n'
  printf '  "schema": 1,\n'
  printf '  "meta": {\n'
  printf '    "timestamp": "%s",\n' "$(json_escape "$TIMESTAMP")"
  printf '    "compiler": "%s",\n' "$(json_escape "$VUNA_VERSION")"
  printf '    "compiler_sha256": "%s",\n' "$(json_escape "$VUNA_SHA256")"
  printf '    "arch": "%s",\n' "$(json_escape "$ARCH")"
  printf '    "stack_policy": "%s"\n' "$(json_escape "$STACK_POLICY")"
  printf '  },\n'
  printf '  "cases": {\n'
  for name in "${ORDER[@]}"; do
    bin="$SAVE_BINARIES_DIR/bin/$name"
    [ -f "$bin" ] || continue
    [ "$first" = 1 ] || printf ',\n'
    first=0
    sha=$(sha256sum "$bin" | cut -d' ' -f1)
    bytes=$(wc -c <"$bin" | tr -d ' ')
    printf '    "%s": { "tier": "%s", "source_hash": "%s", "binary_sha256": "%s", "binary_bytes": %s, "binary": "bin/%s" }' \
      "$name" "${BENCH_TIER[$name]}" "${AB_SRC_HASH[$name]}" "$sha" "$bytes" "$name"
  done
  printf '\n  }\n}\n'
}

if [ -n "$SAVE_BINARIES_DIR" ]; then
  emit_binaries_manifest >"$SAVE_BINARIES_DIR/manifest.json"
fi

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
  if [ "$target" = c_ref ]; then
    printf ', "artifact": { "source_bytes": %s, "source_lines": %s, "binary_bytes": %s }' \
      "${ART_BYTES["$name:$target"]}" "${ART_LINES["$name:$target"]}" "${BIN_BYTES["$name:$target"]:-0}"
  elif [ -n "${BIN_BYTES["$name:$target"]:-}" ]; then
    printf ', "artifact": { "binary_bytes": %s }' "${BIN_BYTES["$name:$target"]:-0}"
  fi
  if [ -n "${BUILD_CG_MS["$name:$target"]:-}" ]; then
    printf ', "build": { "codegen_ms": %s, "codegen_cpu_ms": %s, "codegen_rss_kb": %s, "toolchain_ms": %s, "toolchain_cpu_ms": %s, "toolchain_rss_kb": %s }' \
      "${BUILD_CG_MS["$name:$target"]}" "$(json_or_null "${BUILD_CG_CPU_MS["$name:$target"]:-}")" "$(json_or_null "${BUILD_CG_RSS["$name:$target"]:-}")" \
      "${BUILD_TC_MS["$name:$target"]:-0}" "$(json_or_null "${BUILD_TC_CPU_MS["$name:$target"]:-}")" "$(json_or_null "${BUILD_TC_RSS["$name:$target"]:-}")"
  fi
  if [ "$target" = native ] && [ -n "${DEFAULT_STACK["$name:native"]:-}" ]; then
    printf ', "default_stack_ok": %s' "${DEFAULT_STACK["$name:native"]}"
  fi
  printf ' }'
}

emit_ab() { # name
  local name=$1 status=${AB_STATUS[$name]:-missing}
  if [ "$status" = ok ]; then
    printf '      "ab": { "status": "ok", "source_hash": "%s", "prev_binary_sha256": "%s", "prev_median_ms": %s, "cur_median_ms": %s, "prev_cpu_ms": %s, "cur_cpu_ms": %s, "cpu_ratio": %s, "cpu_pair_ratio": %s, "prev_rss_kb": %s, "cur_rss_kb": %s, "rss_ratio": %s }' \
      "$(json_escape "${AB_SRC_HASH[$name]}")" "$(json_escape "${AB_PREV_SHA[$name]:-}")" \
      "${MED["$name:prev"]}" "${MED["$name:native"]}" "${CPU["$name:prev"]}" "${CPU["$name:native"]}" \
      "${AB_CPU_RATIO[$name]:-0}" "${AB_PAIR_RATIO[$name]:-0}" \
      "${RSS["$name:prev"]:-0}" "${RSS["$name:native"]:-0}" "${AB_RSS_RATIO[$name]:-0}"
  else
    printf '      "ab": { "status": "%s", "source_hash": "%s" }' \
      "$(json_escape "$status")" "$(json_escape "${AB_SRC_HASH[$name]:-}")"
  fi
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
  printf '    "target": "native",\n'
  printf '    "store_mode": "%s",\n' "$STORE_MODE"
  printf '    "mode": "prod",\n'
  printf '    "stack_policy": "%s",\n' "$(json_escape "$STACK_POLICY")"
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
        printf ' }'
      else
        printf '"%s": {}' "$t"
      fi
    done
    if [ -n "$AB_DIR" ]; then
      printf ' },\n'
      emit_ab "$name"
      printf '\n'
    else
      printf ' }\n'
    fi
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
  note "-- 内存口径（rss = 样本峰值；vs_c = 对手写 C）"
  printf '  %-16s %-6s %-10s %12s %10s\n' benchmark tier backend rss_kb vs_c_rss
  for name in "${ORDER[@]}"; do
    tier=${BENCH_TIER[$name]}
    if [ -n "${MED["$name:c_ref"]:-}" ]; then
      printf '  %-16s %-6s %-10s %12s %10s\n' "$name" "$tier" c_ref \
        "${RSS["$name:c_ref"]:-0}" "-"
    fi
    for t in $TARGETS; do
      if [ -n "${SKIP["$name:$t"]:-}" ]; then
        printf '  %-16s %-6s %-10s %12s %10s\n' "$name" "$tier" "$t" "-" "skipped"
        continue
      fi
      printf '  %-16s %-6s %-10s %12s %10s\n' "$name" "$tier" "$t" \
        "${RSS["$name:$t"]:-0}" "$(disp "${RSS_C_RATIO["$name:$t"]:-}")"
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
  note "-- 分层汇总：几何平均 vs 手写 C；无 C 对照显示 -"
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
  printf '  %-16s %-11s %10s %10s %10s %10s %10s %10s %10s\n' \
    benchmark backend bin_bytes cg_ms cg_cpu cg_rss tc_ms tc_cpu tc_rss
  local name t
  for name in "${ORDER[@]}"; do
    for t in $TARGETS; do
      [ -n "${SKIP["$name:$t"]:-}" ] && continue
      printf '  %-16s %-11s %10s %10s %10s %10s %10s %10s %10s\n' "$name" "$t" \
        "${BIN_BYTES["$name:$t"]:-0}" \
        "${BUILD_CG_MS["$name:$t"]:-0}" "${BUILD_CG_CPU_MS["$name:$t"]:-n/a}" "${BUILD_CG_RSS["$name:$t"]:-n/a}" \
        "${BUILD_TC_MS["$name:$t"]:-0}" "${BUILD_TC_CPU_MS["$name:$t"]:-n/a}" "${BUILD_TC_RSS["$name:$t"]:-n/a}"
    done
  done
}

baseline_abs() { # name target kind(wall|cpu|rss)
  local field=median_ms
  case ${3:-wall} in
    cpu) field=cpu_ms ;;
    rss) field=rss_kb ;;
  esac
  jq -r --arg n "$1" --arg t "$2" --arg f "$field" \
    '.benchmarks[$n][$t][$f] // empty' "$BASELINE"
}

baseline_artifact() { # name target
  jq -r --arg n "$1" --arg t "$2" '
    .benchmarks[$n][$t].artifact
    | (.binary_bytes // .bytes // empty)' "$BASELINE"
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

compare_baseline() {
  command -v jq >/dev/null 2>&1 || die "jq not found (use: nix develop -c bash bench/run.sh)"
  local base_compiler base_arch base_nproc base_load
  base_compiler=$(jq -r '.meta.compiler // "unknown"' "$BASELINE")
  base_arch=$(jq -r '.meta.arch // "unknown"' "$BASELINE")
  base_nproc=$(jq -r '.meta.nproc // "unknown"' "$BASELINE")
  base_load=$(jq -r '.meta.loadavg // "unknown"' "$BASELINE")
  local same_machine=0
  if [ "$base_arch" = "$ARCH" ] && [ "$base_nproc" = "$NPROC" ] && [ "$base_compiler" = "$VUNA_VERSION" ]; then
    same_machine=1
  fi
  note ""
  note "== 对比基线 =="
  note "baseline: $BASELINE（$(readings_note_source "$BASELINE_SOURCE")）"
  if [ "$same_machine" = 0 ]; then
    note "跨口径基线（arch=$base_arch nproc=$base_nproc compiler=$base_compiler；当前 $ARCH/$NPROC/$VUNA_VERSION）：只比产物尺寸，绝对值仅报告（C 比值不参与比较）"
  fi
  note "loadavg: 基线 $base_load / 当前 $LOADAVG（wall 与 RSS 读数都受宿主负载影响）"
  note "threshold: WARN ${THRESHOLD}% / FAIL ${FAIL_THRESHOLD}% / artifact ${ARTIFACT_THRESHOLD}%"
  printf '  %-16s %-11s %-8s %10s %10s %10s  %s\n' benchmark backend metric cur base delta result
  local warns=0 fails=0 ok=0 news=0 missing=0 accepts=0 name t cur basev delta verdict metric
  for name in "${ORDER[@]}"; do
    for t in $TARGETS; do
      if [ -n "${SKIP["$name:$t"]:-}" ]; then
        printf '  %-16s %-11s %-8s %10s %10s %10s  %s\n' "$name" "$t" wall "-" "-" "-" "skipped(${SKIP["$name:$t"]})"
        continue
      fi
      local metric cur basev curabs unit
      # 同机器时再比三个指标的绝对值；C 比值不参与比较。
      if [ "$same_machine" = 1 ]; then
        for metric in wall cpu rss; do
          case $metric in
            cpu)
              curabs=${CPU["$name:$t"]}
              unit=ms
              ;;
            rss)
              curabs=${RSS["$name:$t"]:-0}
              unit=KB
              ;;
            *)
              curabs=${MED["$name:$t"]}
              unit=ms
              ;;
          esac
          basev=$(baseline_abs "$name" "$t" "$metric")
          if [ -n "$basev" ]; then
            read -r delta verdict <<<"$(judge_delta "$curabs" "$basev" "$THRESHOLD" "$FAIL_THRESHOLD")"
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
        for metric in codegen_ms codegen_cpu_ms codegen_rss_kb toolchain_ms toolchain_cpu_ms toolchain_rss_kb; do
          case $metric in
            codegen_ms) cur=${BUILD_CG_MS["$name:$t"]:-} ;;
            codegen_cpu_ms) cur=${BUILD_CG_CPU_MS["$name:$t"]:-} ;;
            codegen_rss_kb) cur=${BUILD_CG_RSS["$name:$t"]:-} ;;
            toolchain_ms) cur=${BUILD_TC_MS["$name:$t"]:-} ;;
            toolchain_cpu_ms) cur=${BUILD_TC_CPU_MS["$name:$t"]:-} ;;
            toolchain_rss_kb) cur=${BUILD_TC_RSS["$name:$t"]:-} ;;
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

#!/usr/bin/env bash
# vunac-perf：编译器自身端到端基准（`sh bench/compiler.sh`）。
#
# 与 bench/run.sh 的分工：run.sh 测**生成程序运行时**（native / wasm vs 手写 C）；
# 本脚本测**编译器/工具链自己的墙钟**（check / pack --no-compile / map / fmt）。
#
# 口径：每项先 warmup 再跑 --runs 次取中位数；墙钟与本进程树峰值 RSS 都只有绝对值
# （跨机器不可比，**同一台机器**上做回归对比）。`--check` 与本机录制
# （`~/.vuna/readings/local/compiler.json`，`bench/record.sh --only compiler`）比，
# 超过 --threshold% 打 WARN、超过 --fail-threshold%（默认 50%）直接 exit 1；
# `--save-baseline --baseline FILE` 写出一份读数（不写仓库）。跨机器/跨输入规模的可比口径是
# `checks/compiler-growth.sh` 的墙钟与堆映射增长率门槛。
#
# 峰值 RSS 由 `bench/lib/timestat` 的 `wait4` rusage 采出：`ru_maxrss` 覆盖被测命令**及其
# 等待过的子进程**，所以 `check .` 的并行成员子进程也算在读数里（取进程树的最大值，不是
# 求和）。没有 `cc` 时退回 `date` 计时，RSS 列打印 `-`。
#
# **范围（不可直接互比）**：
#   check-all            workspace 全部包（`packages/tools/cli/lib/Vuna/*` + packages/compiler/vunac、packages/shared/base 闭包）+ 成员子进程并行
#   check-compiler       仅 compiler 包（base 只是依赖）
#   check-file           单文件冷 check（4 行入口；Core 走内嵌产物）
#   check-warm           同 check-all，但缓存已预热
#   build-all            workspace 全部包（packages/tools/cli + packages/compiler/vunac + packages/shared/base，串行；= check 全部 + codegen）
#   build-compiler       仅 compiler 包（= check-compiler + codegen）
#   build-warm           同 build-compiler，但 codegen 缓存已预热
#   map-cold / map-hot   `vuna-dev map` 索引冷（清 query store）/ 热
#   fmt-check            `vuna fmt --check`
#   lint-check           整仓 `vuna lint --max-warnings 0`（`VUNA_LINT_WORKERS` 由环境透传）
# 冷/热语义：
#   check-all / check-compiler / build-all / build-compiler 先清 query store（冷，代表首次构建）
#   check-warm / build-warm 先预热一次再计时（热，代表缓存命中）
#   map-cold 同样先清 query store；map-hot 直接复用上一次留下的索引
#
# 用法（仓库根目录）：
#   sh bench/compiler.sh                    # 测量全部并打印表格
#   sh bench/compiler.sh --runs 5 --check   # 与基线对比
#   sh bench/compiler.sh --save-baseline --baseline FILE   # 写出一份读数（bench/record.sh 的底层）
#   sh bench/compiler.sh --alloc            # 额外打印冷 check . 的 GC 分配统计
set -euo pipefail

RUNS=3
WARMUP=1
THRESHOLD=20
FAIL_THRESHOLD=50
CHECK=0
ALLOC=0
SAVE=0
JSON_OUT=""
ONLY=""
VUNA_BIN=${VUNA:-vuna}
DEV_BIN=${VUNA_DEV:-vuna-dev}
ROOT=$(cd "$(dirname "$0")/.." && pwd)
# 读数基线解析（本机录制）。
. "$ROOT/bench/lib/readings.sh"
BASELINE=""
WORK=$(mktemp -d "${TMPDIR:-/tmp}/vuna-cperf.XXXXXX")
trap 'rm -rf "$WORK"' EXIT INT TERM
# timestat 一次运行同时给墙钟与峰值 RSS（与 bench/run.sh 同源）；没有 cc 时只用 date。
TIMESTAT=""
CC_BIN=${CC:-cc}
if command -v "$CC_BIN" >/dev/null 2>&1; then
  TIMESTAT=$WORK/timestat
  "$CC_BIN" -O2 -o "$TIMESTAT" "$ROOT/bench/lib/timestat.c" 2>"$WORK/timestat.cc.log" || TIMESTAT=""
fi
TIMEOUT_MS=${VUNA_BENCH_TIMEOUT_MS:-1800000}
# 冷/热必须绑在同一个包状态根上：默认放到本次 WORK，避免复用包内 `.vuna` 的热状态。
export VUNA_PKG_STATE=${VUNA_PKG_STATE:-$WORK/store}
export TMPDIR=$WORK

usage() {
  cat <<'EOF'
usage: vunac-perf [options]

在仓库根目录运行（需要 PATH 里的 vuna 或 --compiler）。

options:
  --runs N               计时重复次数（默认 3）
  --warmup N             计时前预热次数（默认 1）
  --only NAME            只跑一项（可重复）
  --compiler PATH        被测 vuna（默认 PATH 里的 vuna / $VUNA）
  --dev PATH             被测 vuna-dev（map 基准用；默认 PATH 里的 vuna-dev / $VUNA_DEV）
  --json FILE            写出 JSON 报告
  --check                与基线对比，超过 --threshold% 打 WARN
  --baseline FILE        基线路径（--check 缺省取本机录制；--save-baseline 必须显式给）
  --alloc                结束后跑一次冷 check . 并打印分配的 GC 统计（VN_PERF_STATS=1）
  --save-baseline        把本次中位数写到 --baseline
  --threshold N          回退阈值，百分比（默认 20，超过打 WARN）
  --fail-threshold N     硬失败阈值，百分比（默认 50，超过 exit 1；配合 --check）
  -h, --help             显示帮助

benchmark 名: check-all check-file check-compiler check-warm build-all build-compiler build-warm map-cold map-hot fmt-check lint-check

峰值 RSS 需要 cc（编译 bench/lib/timestat.c）；超时上限用 VUNA_BENCH_TIMEOUT_MS 覆盖。
EOF
}

die() {
  printf 'vunac-perf: %s\n' "$*" >&2
  exit 2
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
    --compiler)
      VUNA_BIN=$2
      shift 2
      ;;
    --compiler=*)
      VUNA_BIN=${1#*=}
      shift
      ;;
    --dev)
      DEV_BIN=$2
      shift 2
      ;;
    --dev=*)
      DEV_BIN=${1#*=}
      shift
      ;;
    --json)
      [ $# -ge 2 ] || die "--json needs a value"
      JSON_OUT=$2
      shift 2
      ;;
    --json=*)
      JSON_OUT=${1#*=}
      shift
      ;;
    --check)
      CHECK=1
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
    --alloc)
      ALLOC=1
      shift
      ;;
    --save-baseline)
      SAVE=1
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
    -h | --help)
      usage
      exit 0
      ;;
    *) die "unknown argument: $1 (try --help)" ;;
  esac
done

case $RUNS in '' | *[!0-9]* | 0) die "--runs must be a positive integer" ;; esac

NAMES="check-all check-file check-compiler check-warm build-all build-compiler build-warm map-cold map-hot fmt-check lint-check"
if [ -n "$ONLY" ]; then
  for n in $ONLY; do
    case " $NAMES " in *" $n "*) ;; *) die "unknown benchmark: $n" ;; esac
  done
  NAMES=$ONLY
fi

# 缓存根 = 包状态根（`VUNA_PKG_STATE`）。
cache_root() {
  printf '%s' "${VUNA_PKG_STATE:-${TMPDIR:-/tmp}/vuna-store}"
}

# 冷基准统一清整个 query store（check / codegen / lex / 单元缓存同根）。
clear_store_cache() {
  rm -rf "$(cache_root)"
}

# 一次运行：输出 `ms rss_kb`（失败时打印日志并返回 1）。
# 三指标由 timestat 一次采出（fork+wait 的 CLOCK_MONOTONIC + wait4 rusage）；
# 没有 cc 时退回 date 计时，rss_kb 记 0。
measure() { # dir cmd...
  local dir=$1 t0 t1 rc out wall user sys rss krc
  shift
  if [ -n "$TIMESTAT" ]; then
    rc=0
    out=$(cd "$dir" && "$TIMESTAT" --timeout-ms "$TIMEOUT_MS" --log "$WORK/run.log" -- "$@") || rc=$?
    if [ "$rc" -ne 0 ]; then
      printf 'vunac-perf: command failed (exit %s): %s\n' "$rc" "$*" >&2
      sed -n '1,10p' "$WORK/run.log" >&2 2>/dev/null || true
      return 1
    fi
    read -r wall user sys rss krc <<<"$out"
    printf '%s %s\n' $(((wall + 500) / 1000)) "${rss:-0}"
  else
    t0=$(date +%s%3N)
    rc=0
    (cd "$dir" && "$@") || rc=$?
    t1=$(date +%s%3N)
    if [ "$rc" -ne 0 ]; then
      printf 'vunac-perf: command failed (exit %s): %s\n' "$rc" "$*" >&2
      return 1
    fi
    printf '%s 0\n' $((t1 - t0))
  fi
}

# 单项一次（成功才输出 `ms rss_kb`；失败时打印错误并退出）。
run_once() {
  local name=$1 rc
  case $name in
    check-all)
      clear_store_cache
      measure "$ROOT" "$VUNA_BIN" check .
      ;;
    check-file)
      clear_store_cache
      printf 'main : Int\nmain = 1 + 2\n' >"$WORK/cold.vuna"
      measure "$ROOT" "$VUNA_BIN" check "$WORK/cold.vuna"
      ;;
    check-compiler)
      clear_store_cache
      measure "$ROOT" "$VUNA_BIN" check packages/compiler/vunac
      ;;
    check-warm)
      rc=0
      (cd "$ROOT" && "$VUNA_BIN" check . >/dev/null 2>&1) || rc=$?
      [ "$rc" -eq 0 ] || {
        printf 'vunac-perf: %s warmup failed (exit %s)\n' "$name" "$rc" >&2
        return 1
      }
      measure "$ROOT" "$VUNA_BIN" check .
      ;;
    build-all)
      clear_store_cache
      measure "$ROOT" "$VUNA_BIN" pack --no-compile --out "$WORK/ball" .
      ;;
    build-compiler)
      clear_store_cache
      measure "$ROOT" "$VUNA_BIN" pack --no-compile --out "$WORK/build" packages/compiler/vunac
      ;;
    build-warm)
      rc=0
      (cd "$ROOT" && "$VUNA_BIN" pack --no-compile --out "$WORK/bwarm" packages/compiler/vunac >/dev/null 2>&1) || rc=$?
      [ "$rc" -eq 0 ] || {
        printf 'vunac-perf: %s warmup failed (exit %s)\n' "$name" "$rc" >&2
        return 1
      }
      measure "$ROOT" "$VUNA_BIN" pack --no-compile --out "$WORK/bwarm" packages/compiler/vunac
      ;;
    map-cold)
      clear_store_cache
      measure "$ROOT" "$DEV_BIN" map
      ;;
    map-hot)
      measure "$ROOT" "$DEV_BIN" map
      ;;
    fmt-check)
      measure "$ROOT" "$VUNA_BIN" fmt --check
      ;;
    lint-check)
      # 整仓 lint 有 warning 时退出码为 1（findings 存在），用法 / 解析错误才是 2；
      # 基准只把 0/1 视为测量成功。`VUNA_LINT_WORKERS` 由环境透传。
      measure "$ROOT" sh -c '"$0" lint --max-warnings 0 .; rc=$?; [ "$rc" -le 1 ] || exit "$rc"' "$VUNA_BIN"
      ;;
    *) die "unknown benchmark: $name" ;;
  esac
}

median() { printf '%s\n' "$@" | sort -n | awk '{a[NR]=$1} END { if (NR%2) print a[(NR+1)/2]; else print int((a[NR/2]+a[NR/2+1])/2) }'; }

declare -A MED RMS
printf '%-18s %10s %9s\n' benchmark ms rss_mb
for name in $NAMES; do
  for _ in $(seq 1 "$WARMUP"); do run_once "$name" >/dev/null || exit 1; done
  times=""
  rsss=""
  for _ in $(seq 1 "$RUNS"); do
    out=$(run_once "$name") || exit 1
    read -r t r <<<"$out"
    times="$times $t"
    rsss="$rsss ${r:-0}"
  done
  MED[$name]=$(median $times)
  RMS[$name]=$(median $rsss)
  if [ "${RMS[$name]}" -gt 0 ]; then
    printf '%-18s %10s %9s\n' "$name" "${MED[$name]}" "$((RMS[$name] / 1024))"
  else
    printf '%-18s %10s %9s\n' "$name" "${MED[$name]}" -
  fi
done

# 分配 / GC：--alloc 额外跑一次冷 check .，把 VN_PERF 行汇总进 JSON。
GC_JSON=""
if [ "$ALLOC" -eq 1 ]; then
  clear_store_cache
  echo ""
  echo "== 分配统计（check . 冷，VN_PERF_STATS=1；每个进程一行：主进程 + 并行成员子进程）=="
  alloc_log=$WORK/alloc.log
  (cd "$ROOT" && VN_PERF_STATS=1 "$VUNA_BIN" check . 2>&1 >/dev/null | grep "^VN_PERF " || true) >"$alloc_log"
  cat "$alloc_log"
  GC_JSON=$(awk '
    {
      for (i = 1; i <= NF; i++) {
        split($i, kv, "=")
        k = kv[1]; v = kv[2] + 0
        if (k == "minor_words") mw += v
        if (k == "major_words") maw += v
        if (k == "minor_collections") mc += v
        if (k == "major_collections") mac += v
        if (k == "top_heap_words" && v > th) th = v
        if (k == "allocated_words") aw += v
      }
      n++
    }
    END {
      if (n > 0) {
        printf "\"gc\":{\"processes\":%d,\"alloc_bytes\":%d,\"minor_words\":%d,\"major_words\":%d,\"minor_collections\":%d,\"major_collections\":%d,\"top_heap_bytes\":%d}", n, aw, mw, maw, mc, mac, th * 8
      }
    }
  ' "$alloc_log")
fi

json_escape() {
  local s=$1
  s=${s//\\/\\\\}
  s=${s//\"/\\\"}
  s=${s//$'\n'/\\n}
  s=${s//$'\t'/\\t}
  printf '%s' "$s"
}

results_json() {
  local first=1 name
  printf '{'
  for name in $NAMES; do
    [ $first -eq 1 ] && first=0 || printf ','
    printf '"%s":%s' "$name" "${MED[$name]}"
  done
  printf '}'
}

# 峰值 RSS（KiB，本进程树最大值）。没有 cc 时保持空对象，`--check` 会跳过 RSS 对比。
rss_json() {
  local first=1 name
  printf '{'
  for name in $NAMES; do
    [ "${RMS[$name]:-0}" -gt 0 ] || continue
    [ $first -eq 1 ] && first=0 || printf ','
    printf '"%s":%s' "$name" "${RMS[$name]}"
  done
  printf '}'
}

meta_json() {
  local timestamp arch nproc loadavg git_head git_dirty compiler version sha status rel p
  timestamp=$(date -u +%Y-%m-%dT%H:%M:%SZ)
  arch=$(uname -m)
  nproc=$(getconf _NPROCESSORS_ONLN 2>/dev/null || printf 'unknown')
  loadavg=$(cut -d' ' -f1 /proc/loadavg 2>/dev/null || printf 'unknown')
  git_head=unknown
  git_dirty=false
  if command -v git >/dev/null 2>&1 && git rev-parse --git-dir >/dev/null 2>&1; then
    git_head=$(git rev-parse HEAD 2>/dev/null || printf 'unknown')
    status=$(git status --porcelain 2>/dev/null || true)
    for p in "$JSON_OUT" "$BASELINE"; do
      [ -n "$p" ] || continue
      rel=$(realpath -m --relative-to="$ROOT" "$p" 2>/dev/null || printf '%s' "$p")
      status=$(printf '%s\n' "$status" | grep -v -F -- "$rel" || true)
    done
    [ -n "$status" ] && git_dirty=true
  fi
  compiler=$("$VUNA_BIN" --version 2>/dev/null | head -1 || printf 'unknown')
  [ -n "$compiler" ] || compiler=unknown
  sha=$(sha256sum "$VUNA_BIN" 2>/dev/null | cut -d' ' -f1 || printf 'unknown')
  printf '{"timestamp":"%s","git_head":"%s","git_dirty":%s,"arch":"%s","nproc":%s,"loadavg":"%s","compiler":"%s","compiler_sha256":"%s","runs":%s}' \
    "$(json_escape "$timestamp")" "$(json_escape "$git_head")" "$git_dirty" \
    "$(json_escape "$arch")" "$([ "$nproc" = unknown ] && printf null || printf '%s' "$nproc")" \
    "$(json_escape "$loadavg")" "$(json_escape "$compiler")" "$(json_escape "$sha")" "$RUNS"
}

emit_json() {
  printf '{"schema":1,"meta":%s,"results":%s,"rss_kb":%s' "$(meta_json)" "$(results_json)" "$(rss_json)"
  [ -n "$GC_JSON" ] && printf ',%s' "$GC_JSON"
  printf '}\n'
}

if [ -n "$JSON_OUT" ]; then
  emit_json >"$JSON_OUT"
  echo "json: $JSON_OUT"
fi

if [ "$SAVE" -eq 1 ]; then
  [ -n "$BASELINE" ] || die "--save-baseline 需要 --baseline FILE（读数不写进仓库）"
  emit_json >"$BASELINE"
  echo "baseline: $BASELINE（$(readings_note_source "${BASELINE_SOURCE:-explicit}")）"
fi

if [ "$CHECK" -eq 1 ] && [ -z "$BASELINE" ]; then
  if resolve_reading compiler.json; then BASELINE=$READINGS_PATH; fi
  BASELINE_SOURCE=${READINGS_SOURCE:-}
  if [ -z "$BASELINE" ]; then
    echo "baseline: none（没有本机录制）" >&2
    echo "PERF-CHECK-NO-BASELINE（只报告本次读数；建参照用 bench/record.sh --only compiler）" >&2
    CHECK=0
  fi
fi
if [ "$CHECK" -eq 1 ]; then
  [ -f "$BASELINE" ] || die "baseline missing: $BASELINE (run bench/record.sh --only compiler)"
  command -v jq >/dev/null 2>&1 || die "jq not found"
  jq -e '.results' "$BASELINE" >/dev/null 2>&1 || die "baseline is not a compiler.json: $BASELINE"
  base_arch=$(jq -r '.meta.arch // "unknown"' "$BASELINE")
  base_nproc=$(jq -r '.meta.nproc // "unknown"' "$BASELINE")
  base_compiler=$(jq -r '.meta.compiler // "unknown"' "$BASELINE")
  cross=0
  if [ "$base_arch" != "$(uname -m)" ] || [ "$base_nproc" != "$(getconf _NPROCESSORS_ONLN 2>/dev/null || printf 'unknown')" ] || [ "$base_compiler" != "$("$VUNA_BIN" --version 2>/dev/null | head -1)" ]; then
    cross=1
  fi
  echo ""
  echo "== 对比基线 =="
  echo "baseline: $BASELINE（$(readings_note_source "${BASELINE_SOURCE:-explicit}")）"
  if [ "$cross" -eq 1 ]; then
    echo "跨口径基线（$base_arch/$base_nproc/$base_compiler）：只报告 delta，不计 WARN"
  else
    echo "threshold: ${THRESHOLD}% (fail > ${FAIL_THRESHOLD}%)"
  fi
  printf '%-18s %10s %10s %8s  %s\n' benchmark cur_ms base_ms delta result
  bad=0
  fatal=0
  while IFS=$'\t' read -r bname bms; do
    [ -n "$bname" ] || continue
    cur=${MED[$bname]:-}
    [ -n "$cur" ] || continue
    if [ "$bms" -eq 0 ]; then delta=0; else delta=$(((cur - bms) * 100 / bms)); fi
    if [ "$cross" -eq 1 ]; then
      result=cross
    elif [ "$delta" -gt "$FAIL_THRESHOLD" ]; then
      result=FAIL
      fatal=1
    elif [ "$delta" -gt "$THRESHOLD" ]; then
      result=WARN
      bad=1
    else
      result=ok
    fi
    printf '%-18s %10s %10s %7s%%  %s\n' "$bname" "$cur" "$bms" "$delta" "$result"
  done < <(jq -r '.results | to_entries[] | [.key, .value] | @tsv' "$BASELINE")

  # 峰值 RSS：基线里没有 rss_kb（旧基线或没装 cc）时只提示、不比较。
  if jq -e '.rss_kb | length > 0' "$BASELINE" >/dev/null 2>&1; then
    echo ""
    printf '%-18s %10s %10s %8s  %s\n' benchmark cur_rss_mb base_rss_mb delta result
    while IFS=$'\t' read -r bname bkb; do
      [ -n "$bname" ] || continue
      cur=${RMS[$bname]:-0}
      [ "$cur" -gt 0 ] || continue
      cur_mb=$((cur / 1024))
      base_mb=$((bkb / 1024))
      if [ "$bkb" -le 0 ]; then delta=0; else delta=$(((cur - bkb) * 100 / bkb)); fi
      if [ "$cross" -eq 1 ]; then
        result=cross
      elif [ "$delta" -gt "$FAIL_THRESHOLD" ]; then
        result=FAIL
        fatal=1
      elif [ "$delta" -gt "$THRESHOLD" ]; then
        result=WARN
        bad=1
      else
        result=ok
      fi
      printf '%-18s %10s %10s %7s%%  %s\n' "$bname" "$cur_mb" "$base_mb" "$delta" "$result"
    done < <(jq -r '.rss_kb | to_entries[] | [.key, .value] | @tsv' "$BASELINE")
  elif [ -n "$TIMESTAT" ]; then
    echo ""
    echo "rss: 基线没有 rss_kb，跳过对比（--save-baseline 重写后生效）"
  fi
  if [ "$fatal" -eq 1 ]; then
    echo "COMPILER-PERF-FAIL"
    exit 1
  elif [ "$bad" -eq 1 ]; then
    echo "COMPILER-PERF-WARN"
  else
    echo "COMPILER-PERF-OK"
  fi
fi

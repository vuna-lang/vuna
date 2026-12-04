#!/usr/bin/env bash
# vuna-compiler-perf：编译器自身端到端基准（`sh bench/compiler.sh`）。
#
# 与 bench/run.sh 的分工：run.sh 测**生成程序运行时**（vuna 产物 vs 手写 OCaml）；
# 本脚本测**编译器/工具链自己的墙钟**（check / build --no-compile / map / fmt）。
#
# 口径：每项先 warmup 再跑 --runs 次取中位数；只有绝对 ms（跨机器不可比，**同一台机器**
# 上做回归对比）。`--check` 与 `bench/baselines/compiler.txt` 比，超过 --threshold% 打 WARN、
# 超过 --fail-threshold%（默认 50%）直接 exit 1；`--save-baseline` 重写
# 基线（复核读数后手动执行）。跨机器/跨输入规模的可比口径是 `checks/compiler-growth.sh`
# 的增长率门槛。
#
# **范围（不可直接互比）**：
#   check-all            workspace 全部包（`packages/cli/lib/Vuna/*` + packages/compiler、packages/base 闭包）+ 成员子进程并行
#   check-compiler       仅 compiler 包（base 只是依赖）
#   check-warm           同 check-all，但缓存已预热
#   build-all            workspace 全部包（packages/cli + packages/compiler + packages/base，串行；= check 全部 + codegen）
#   build-compiler       仅 compiler 包（= check-compiler + codegen）
#   build-warm           同 build-compiler，但 split 缓存已预热
#   map-cold / map-hot   `vuna-dev map` 索引冷（清 query store）/ 热
#   fmt-check            `vuna fmt --check`
# 冷/热语义：
#   check-all / check-compiler / build-all / build-compiler 先清 query store（冷，代表首次构建）
#   check-warm / build-warm 先预热一次再计时（热，代表缓存命中）
#   map-cold 同样先清 query store；map-hot 直接复用上一次留下的索引
#
# 用法（仓库根目录）：
#   sh bench/compiler.sh                    # 测量全部并打印表格
#   sh bench/compiler.sh --runs 5 --check   # 与基线对比
#   sh bench/compiler.sh --save-baseline    # 重写 bench/baselines/compiler.txt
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
ROOT=$(cd "$(dirname "$0")/.." && pwd)
BASELINE="$ROOT/bench/baselines/compiler.txt"
WORK=$(mktemp -d "${TMPDIR:-/tmp}/vuna-cperf.XXXXXX")
trap 'rm -rf "$WORK"' EXIT INT TERM

usage() {
  cat <<'EOF'
usage: vuna-compiler-perf [options]

在仓库根目录运行（需要 PATH 里的 vuna 或 --compiler）。

options:
  --runs N               计时重复次数（默认 3）
  --warmup N             计时前预热次数（默认 1）
  --only NAME            只跑一项（可重复）
  --compiler PATH        被测 vuna（默认 PATH 里的 vuna / $VUNA）
  --json FILE            写出 JSON 报告
  --check                与基线对比，超过 --threshold% 打 WARN
  --baseline FILE        基线路径（默认 bench/baselines/compiler.txt）
  --alloc                结束后跑一次冷 check . 并打印分配的 GC 统计（VN_PERF_STATS=1）
  --save-baseline        把本次中位数写回基线（--baseline / 默认路径）
  --threshold N          回退阈值，百分比（默认 20，超过打 WARN）
  --fail-threshold N     硬失败阈值，百分比（默认 50，超过 exit 1；配合 --check）
  -h, --help             显示帮助

benchmark 名: check-all check-compiler check-warm build-all build-compiler build-warm map-cold map-hot fmt-check
EOF
}

die() { printf 'vuna-compiler-perf: %s\n' "$*" >&2; exit 2; }

while [ $# -gt 0 ]; do
  case $1 in
    --runs) [ $# -ge 2 ] || die "--runs needs a value"; RUNS=$2; shift 2 ;;
    --runs=*) RUNS=${1#*=}; shift ;;
    --warmup) [ $# -ge 2 ] || die "--warmup needs a value"; WARMUP=$2; shift 2 ;;
    --warmup=*) WARMUP=${1#*=}; shift ;;
    --only) [ $# -ge 2 ] || die "--only needs a value"; ONLY="$ONLY $2"; shift 2 ;;
    --only=*) ONLY="$ONLY ${1#*=}"; shift ;;
    --compiler) VUNA_BIN=$2; shift 2 ;;
    --compiler=*) VUNA_BIN=${1#*=}; shift ;;
    --json) [ $# -ge 2 ] || die "--json needs a value"; JSON_OUT=$2; shift 2 ;;
    --json=*) JSON_OUT=${1#*=}; shift ;;
    --check) CHECK=1; shift ;;
    --baseline) [ $# -ge 2 ] || die "--baseline needs a value"; BASELINE=$2; shift 2 ;;
    --baseline=*) BASELINE=${1#*=}; shift ;;
    --alloc) ALLOC=1; shift ;;
    --save-baseline) SAVE=1; shift ;;
    --threshold) [ $# -ge 2 ] || die "--threshold needs a value"; THRESHOLD=$2; shift 2 ;;
    --threshold=*) THRESHOLD=${1#*=}; shift ;;
    --fail-threshold) [ $# -ge 2 ] || die "--fail-threshold needs a value"; FAIL_THRESHOLD=$2; shift 2 ;;
    --fail-threshold=*) FAIL_THRESHOLD=${1#*=}; shift ;;
    -h|--help) usage; exit 0 ;;
    *) die "unknown argument: $1 (try --help)" ;;
  esac
done

case $RUNS in ''|*[!0-9]*|0) die "--runs must be a positive integer" ;; esac

NAMES="check-all check-compiler check-warm build-all build-compiler build-warm map-cold map-hot fmt-check"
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

# 冷基准统一清整个 query store（check / split / lex / 单元缓存同根）。
clear_store_cache() {
  rm -rf "$(cache_root)"
}

# 单项一次（成功才输出 ms；失败时打印错误并退出）。
run_once() {
  local name=$1 t0 t1 rc
  case $name in
    check-all)
      clear_store_cache
      t0=$(date +%s%3N); (cd "$ROOT" && "$VUNA_BIN" check . >/dev/null 2>&1); rc=$?; t1=$(date +%s%3N) ;;
    check-compiler)
      clear_store_cache
      t0=$(date +%s%3N); (cd "$ROOT" && "$VUNA_BIN" check packages/compiler >/dev/null 2>&1); rc=$?; t1=$(date +%s%3N) ;;
    check-warm)
      (cd "$ROOT" && "$VUNA_BIN" check . >/dev/null 2>&1)
      t0=$(date +%s%3N); (cd "$ROOT" && "$VUNA_BIN" check . >/dev/null 2>&1); rc=$?; t1=$(date +%s%3N) ;;
    build-all)
      clear_store_cache
      t0=$(date +%s%3N); (cd "$ROOT" && "$VUNA_BIN" build --no-compile --out "$WORK/ball" >/dev/null 2>&1); rc=$?; t1=$(date +%s%3N) ;;
    build-compiler)
      clear_store_cache
      t0=$(date +%s%3N); (cd "$ROOT" && "$VUNA_BIN" build --no-compile --out "$WORK/build" packages/compiler >/dev/null 2>&1); rc=$?; t1=$(date +%s%3N) ;;
    build-warm)
      (cd "$ROOT" && "$VUNA_BIN" build --no-compile --out "$WORK/bwarm" packages/compiler >/dev/null 2>&1)
      t0=$(date +%s%3N); (cd "$ROOT" && "$VUNA_BIN" build --no-compile --out "$WORK/bwarm" packages/compiler >/dev/null 2>&1); rc=$?; t1=$(date +%s%3N) ;;
    map-cold)
      clear_store_cache
      t0=$(date +%s%3N); (cd "$ROOT" && "$VUNA_BIN" map >/dev/null 2>&1); rc=$?; t1=$(date +%s%3N) ;;
    map-hot)
      t0=$(date +%s%3N); (cd "$ROOT" && "$VUNA_BIN" map >/dev/null 2>&1); rc=$?; t1=$(date +%s%3N) ;;
    fmt-check)
      t0=$(date +%s%3N); (cd "$ROOT" && "$VUNA_BIN" fmt --check >/dev/null 2>&1); rc=$?; t1=$(date +%s%3N) ;;
    *) die "unknown benchmark: $name" ;;
  esac
  [ "$rc" -eq 0 ] || { printf 'vuna-compiler-perf: %s failed (exit %s)\n' "$name" "$rc" >&2; return 1; }
  echo $((t1 - t0))
}

median() { printf '%s\n' "$@" | sort -n | awk '{a[NR]=$1} END { if (NR%2) print a[(NR+1)/2]; else print int((a[NR/2]+a[NR/2+1])/2) }'; }

declare -A MED
printf '%-18s %10s\n' benchmark ms
for name in $NAMES; do
  for _ in $(seq 1 "$WARMUP"); do run_once "$name" >/dev/null || exit 1; done
  times=""
  for _ in $(seq 1 "$RUNS"); do
    t=$(run_once "$name") || exit 1
    times="$times $t"
  done
  med=$(median $times)
  MED[$name]=$med
  printf '%-18s %10s\n' "$name" "$med"
done

# 分配 / GC：--alloc 额外跑一次冷 check .，把 VN_PERF 行汇总进 JSON。
GC_JSON=""
if [ "$ALLOC" -eq 1 ]; then
  clear_store_cache
  echo ""
  echo "== 分配统计（check . 冷，VN_PERF_STATS=1；每个进程一行：主进程 + 并行成员子进程）=="
  alloc_log=$WORK/alloc.log
  (cd "$ROOT" && VN_PERF_STATS=1 "$VUNA_BIN" check . 2>&1 >/dev/null | grep "^VN_PERF " || true) > "$alloc_log"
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

if [ -n "$JSON_OUT" ]; then
  {
    printf '{"generated":"%s","runs":%d,"results":{' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$RUNS"
    first=1
    for name in $NAMES; do
      [ $first -eq 1 ] && first=0 || printf ','
      printf '"%s":%s' "$name" "${MED[$name]}"
    done
    printf '}'
    [ -n "$GC_JSON" ] && printf ',%s' "$GC_JSON"
    printf '}\n'
  } > "$JSON_OUT"
  echo "json: $JSON_OUT"
fi

if [ "$SAVE" -eq 1 ]; then
  : > "$BASELINE"
  for name in $NAMES; do printf '%s %s\n' "$name" "${MED[$name]}" >> "$BASELINE"; done
  echo "baseline: $BASELINE"
fi

if [ "$CHECK" -eq 1 ]; then
  [ -f "$BASELINE" ] || die "baseline missing: $BASELINE (run --save-baseline first)"
  echo ""
  echo "== 对比基线 =="
  echo "baseline: $BASELINE"
  echo "threshold: ${THRESHOLD}% (fail > ${FAIL_THRESHOLD}%)"
  printf '%-18s %10s %10s %8s  %s\n' benchmark cur_ms base_ms delta result
  bad=0
  fatal=0
  while read -r bname bms; do
    [ -n "$bname" ] || continue
    cur=${MED[$bname]:-}
    [ -n "$cur" ] || continue
    if [ "$bms" -eq 0 ]; then delta=0; else delta=$(( (cur - bms) * 100 / bms )); fi
    if [ "$delta" -gt "$FAIL_THRESHOLD" ]; then
      result=FAIL
      fatal=1
    elif [ "$delta" -gt "$THRESHOLD" ]; then
      result=WARN
      bad=1
    else
      result=ok
    fi
    printf '%-18s %10s %10s %7s%%  %s\n' "$bname" "$cur" "$bms" "$delta" "$result"
  done < "$BASELINE"
  if [ "$fatal" -eq 1 ]; then
    echo "COMPILER-PERF-FAIL"
    exit 1
  elif [ "$bad" -eq 1 ]; then
    echo "COMPILER-PERF-WARN"
  else
    echo "COMPILER-PERF-OK"
  fi
fi

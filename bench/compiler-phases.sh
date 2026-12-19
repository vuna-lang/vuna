#!/bin/sh
# vunac-phases：把 `VUNA_NATIVE_GC_LOG` 的堆读数按 `VUNA_LOG=info` 的阶段边界分桶。
#
# `gc` / `gcstart` / `gcend` 行带 epoch 微秒前缀，`VUNA_LOG` 的阶段行（`<ts> INFO <scope> …`）
# 用同一个时钟；两路都写到 stderr，按时间戳归并即可得到「每个阶段结束时最后一次回收的
# live / mapped」与「该阶段内的峰值」。这是把编译器峰值 live 归因到阶段的最小口径：
# 不需要外部采样器，也不依赖 `/usr/bin/time`。
#
# 用法（仓库根目录）：
#   sh bench/compiler-phases.sh -- check --lib --app packages/vuna
#   sh bench/compiler-phases.sh --compiler ./result-compiler/bin/vunac -- check packages/base
#
# 只取整堆回收（gen=full）的 live（年轻代回收的 live 含老代未回收垃圾，不能当可达量）。
# 读数只用于同机对比；跨机器可比的是 `checks/compiler-growth.sh` 的增长率门限。
set -eu

VUNA_BIN=${VUNA:-${VUNA_STAGE0:-vuna}}
OUT=""
while [ $# -gt 0 ]; do
  case $1 in
    --compiler)
      [ $# -ge 2 ] || {
        echo "compiler-phases: --compiler needs a value" >&2
        exit 2
      }
      VUNA_BIN=$2
      shift 2
      ;;
    --compiler=*)
      VUNA_BIN=${1#*=}
      shift
      ;;
    --out)
      [ $# -ge 2 ] || {
        echo "compiler-phases: --out needs a value" >&2
        exit 2
      }
      OUT=$2
      shift 2
      ;;
    --out=*)
      OUT=${1#*=}
      shift
      ;;
    --)
      shift
      break
      ;;
    -h | --help)
      sed -n '2,20p' "$0"
      exit 0
      ;;
    *)
      echo "compiler-phases: unknown argument: $1 (usage: ... -- <vuna args...>)" >&2
      exit 2
      ;;
  esac
done
[ $# -gt 0 ] || {
  echo "compiler-phases: missing command after --" >&2
  exit 2
}

log=$(mktemp "${TMPDIR:-/tmp}/vuna-phases.XXXXXX")
trap 'rm -f "$log"' EXIT INT TERM

VUNA_LOG=info VUNA_NATIVE_GC_LOG=1 "$VUNA_BIN" "$@" >/dev/null 2>"$log" || {
  rc=$?
  echo "compiler-phases: command failed (exit $rc); log: $log" >&2
  trap - EXIT
  exit "$rc"
}

{
  echo "phase                                          gcs full  peak_live  mapped   alloc   gcus"
  echo "                                             (n)  (n)      (MB)    (MB)    (MB)   (ms)"
  awk '
    # 事件行：`<epoch-us> gc n=… live=… mapped=… alloc=… gen=… gcus=…`
    / gc n=/ {
      g++; gts[g] = $1; ggen[g] = ""; glive[g] = 0; gmap[g] = 0; galloc[g] = 0; ggcus[g] = 0
      for (i = 2; i <= NF; i++) {
        split($i, kv, "=")
        if (kv[1] == "gen") ggen[g] = kv[2]
        else if (kv[1] == "live") glive[g] = kv[2] + 0
        else if (kv[1] == "mapped") gmap[g] = kv[2] + 0
        else if (kv[1] == "alloc") galloc[g] = kv[2] + 0
        else if (kv[1] == "gcus") ggcus[g] = kv[2] + 0
      }
      next
    }
    # 阶段边界：`<epoch-us> INFO <scope> <text>`
    $2 == "INFO" && $1 + 0 > 0 {
      p++; pts[p] = $1
      name = $3
      sub(/^.*\./, "", name)
      msg = $0
      sub(/^[^ ]+ INFO [^ ]+ /, "", msg)
      pname[p] = name " " msg
      if (length(pname[p]) > 44) pname[p] = substr(pname[p], 1, 44)
    }
    END {
      prev = 0; lastfull = 0; lastmap = 0; lastgcus = 0
      for (k = 1; k <= p; k++) {
        gcs = 0; full = 0; peak = 0; pmap = 0; alloc = 0; gmax = 0
        for (i = 1; i <= g; i++) {
          if (gts[i] > prev && gts[i] <= pts[k]) {
            gcs++
            if (ggen[i] == "full") { full++; if (glive[i] > peak) peak = glive[i] }
            if (gmap[i] > pmap) pmap = gmap[i]
            alloc += galloc[i]
            if (ggcus[i] > gmax) gmax = ggcus[i]
          }
        }
        if (peak == 0) peak = lastfull
        if (pmap == 0) pmap = lastmap
        lastfull = peak
        if (pmap > lastmap) lastmap = pmap
        if (gmax > 0) { lastgcus = gmax }
        printf "%-44s %5d %4d %9.1f %7.1f %7.1f %6.1f\n", pname[k], gcs, full, peak / 1048576, pmap / 1048576, alloc / 1048576, lastgcus / 1000
        prev = pts[k]
      }
      printf "%-44s %5d %4d %9.1f %7.1f %7.1f %6.1f\n", "(after last phase)", 0, 0, lastfull / 1048576, lastmap / 1048576, 0, lastgcus / 1000
    }
  ' "$log"
} | if [ -n "$OUT" ]; then tee "$OUT"; else cat; fi

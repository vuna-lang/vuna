#!/bin/sh
# 对比 stage0（上一版 release 编译器）与 stage2（本版编译器）的 `vuna elab .`
# 墙钟 / CPU / 峰值 RSS，口径与 scripts/ci/check-build-perf.sh 相同。
#
# 用法: scripts/ci/check-elab-perf.sh OUTDIR STAGE0_JSON STAGE2_JSON [--warn PCT] [--fail PCT]
#
# STAGE0_JSON / STAGE2_JSON 由 scripts/ci/check-stage.sh 的 TIMING_JSON 参数写出。
# 写 OUTDIR/elab-perf.json 与 OUTDIR/elab-perf-detail.txt；设了 GITHUB_STEP_SUMMARY
# 时追加同一段摘要。
# 退出码：0 = ok/warn/skipped，1 = 超过硬失败阈值，2 = 用法或输入错误。
# `--fail 0` 关闭硬失败（CI 单次被动样本只告警，硬判定放本地 perf-repro）。
set -eu

outdir=${1:-}
stage0_json=${2:-}
stage2_json=${3:-}
if [ -z "$outdir" ] || [ -z "$stage0_json" ] || [ -z "$stage2_json" ]; then
  echo "usage: check-elab-perf.sh OUTDIR STAGE0_JSON STAGE2_JSON [--warn PCT] [--fail PCT]" >&2
  exit 2
fi
shift 3

warn_pct=10
fail_pct=20
while [ $# -gt 0 ]; do
  case $1 in
    --warn)
      warn_pct=$2
      shift 2
      ;;
    --warn=*)
      warn_pct=${1#*=}
      shift
      ;;
    --fail)
      fail_pct=$2
      shift 2
      ;;
    --fail=*)
      fail_pct=${1#*=}
      shift
      ;;
    -h | --help)
      sed -n '2,14p' "$0" | sed 's/^# \{0,1\}//'
      exit 0
      ;;
    *)
      echo "elab-perf: 未知参数 $1" >&2
      exit 2
      ;;
  esac
done

mkdir -p "$outdir"

field() { # file key
  sed -n "s/.*\"$2\":\([0-9][0-9.]*\).*/\1/p" "$1" 2>/dev/null | head -n 1
}

gt() { awk -v a="$1" -v b="$2" 'BEGIN { exit !(a + 0 > b + 0) }'; }
ratio() { awk -v a="$1" -v b="$2" 'BEGIN { if (b + 0 > 0) printf "%.4f", a / b }'; }
pct() { awk -v r="$1" 'BEGIN { printf "%+.1f%%", (r - 1) * 100 }'; }
secs() { awk -v s="$1" 'BEGIN { printf "%.1fs", s }'; }
hbytes() { # rss_kb
  awk -v kb="$1" 'BEGIN {
    b = kb * 1024
    if (b >= 1073741824) printf "%.2f GB", b / 1073741824
    else if (b >= 1048576) printf "%.1f MB", b / 1048576
    else printf "%.0f KB", kb
  }'
}

emit_summary() {
  if [ -n "${GITHUB_STEP_SUMMARY:-}" ]; then
    cat >>"$GITHUB_STEP_SUMMARY"
  fi
}

skip() { # detail
  detail=$1
  printf '%s\n' "$detail" >"$outdir/elab-perf-detail.txt"
  line="精化性能：$detail。"
  printf '%s\n' "$line"
  printf '\n%s\n' "$line" | emit_summary
  printf '{"schema":1,"status":"skipped"}\n' >"$outdir/elab-perf.json"
  echo "elab-perf: 重跑 CI 不会补出同机计时；性能回退请在本地用 scripts/gate.sh perf-repro DIR 复现。" >&2
  exit 0
}

if [ ! -f "$stage0_json" ] || [ ! -f "$stage2_json" ]; then
  skip 'skipped（缺少 stage0 / stage2 的 elab . 计时文件）'
fi

w0=$(field "$stage0_json" wall_s)
u0=$(field "$stage0_json" user_s)
s0=$(field "$stage0_json" sys_s)
r0=$(field "$stage0_json" rss_kb)
w2=$(field "$stage2_json" wall_s)
u2=$(field "$stage2_json" user_s)
s2=$(field "$stage2_json" sys_s)
r2=$(field "$stage2_json" rss_kb)

if [ -z "$w0" ] || [ -z "$w2" ] || [ -z "$r0" ] || [ -z "$r2" ]; then
  skip 'skipped（计时文件里没有完整的 elab . 墙钟 / 峰值 RSS）'
fi

c0=$(awk -v u="$u0" -v s="$s0" 'BEGIN { printf "%.2f", u + s }')
c2=$(awk -v u="$u2" -v s="$s2" 'BEGIN { printf "%.2f", u + s }')
wall_ratio=$(ratio "$w2" "$w0")
cpu_ratio=$(ratio "$c2" "$c0")
rss_ratio=$(ratio "$r2" "$r0")
wall_pct=$(pct "$wall_ratio")
cpu_pct=$(pct "$cpu_ratio")
rss_pct=$(pct "$rss_ratio")

warn_ratio=$(awk -v p="$warn_pct" 'BEGIN { printf "%.6f", 1 + p / 100 }')
fail_ratio=$(awk -v p="$fail_pct" 'BEGIN { printf "%.6f", 1 + p / 100 }')

status=ok
fail_on=$(awk -v p="$fail_pct" 'BEGIN { print (p > 0) ? "1" : "0" }')
if [ "$fail_on" = 1 ] && { gt "$wall_ratio" "$fail_ratio" || gt "$rss_ratio" "$fail_ratio"; }; then
  status=fail
elif gt "$wall_ratio" "$warn_ratio" || gt "$cpu_ratio" "$warn_ratio" || gt "$rss_ratio" "$warn_ratio"; then
  status=warn
fi

emit_markdown() {
  echo '### 精化耗时与峰值 RSS（elab .，stage2 / stage0）'
  echo
  echo '| 编译器 | 墙钟 | CPU（user+sys） | 峰值 RSS |'
  echo '| --- | ---: | ---: | ---: |'
  printf '| stage0（上一版 release 编译器） | %s | %ss | %s |\n' \
    "$(secs "$w0")" "$c0" "$(hbytes "$r0")"
  printf '| stage2（本版编译器） | %s | %ss | %s |\n' \
    "$(secs "$w2")" "$c2" "$(hbytes "$r2")"
  printf '| 比值（stage2 / stage0） | %sx (%s) | %sx (%s) | %sx (%s) |\n' \
    "$wall_ratio" "$wall_pct" "$cpu_ratio" "$cpu_pct" "$rss_ratio" "$rss_pct"
  echo
  if [ "$fail_on" = 1 ]; then
    printf '判定：`%s`（警告 >%s%%，硬失败 >%s%%；墙钟或峰值 RSS 超硬失败阈值即失败）。\n' \
      "$status" "$warn_pct" "$fail_pct"
  else
    printf '判定：`%s`（警告 >%s%%，硬失败已关闭；单次被动样本只记录，硬判定用本地 perf-repro）。\n' \
      "$status" "$warn_pct"
  fi
}

detail=$(printf 'wall %s→%s (%s) | cpu %ss→%ss (%s) | rss %s→%s (%s)' \
  "$(secs "$w0")" "$(secs "$w2")" "$wall_pct" \
  "$c0" "$c2" "$cpu_pct" \
  "$(hbytes "$r0")" "$(hbytes "$r2")" "$rss_pct")
printf '%s\n' "$detail" >"$outdir/elab-perf-detail.txt"

emit_markdown
emit_markdown | emit_summary

printf '{"schema":1,"status":"%s","stage0":{"wall_s":%s,"cpu_s":%s,"rss_kb":%s},"stage2":{"wall_s":%s,"cpu_s":%s,"rss_kb":%s},"ratios":{"wall":%s,"cpu":%s,"rss":%s},"thresholds":{"warn_pct":%s,"fail_pct":%s}}\n' \
  "$status" "$w0" "$c0" "$r0" "$w2" "$c2" "$r2" \
  "$wall_ratio" "$cpu_ratio" "$rss_ratio" "$warn_pct" "$fail_pct" \
  >"$outdir/elab-perf.json"

case "$status" in
  fail)
    printf 'elab-perf: fail（%s；阈值 warn>%s%% fail>%s%%）\n' "$detail" "$warn_pct" "$fail_pct" >&2
    echo "elab-perf: 不要直接重跑 CI（缓存命中会 skip 对比）；本地复现: scripts/gate.sh perf-repro DIR" >&2
    exit 1
    ;;
  warn)
    printf 'elab-perf: warn（%s；阈值 warn>%s%% fail>%s%%）\n' "$detail" "$warn_pct" "$fail_pct"
    ;;
  *)
    printf 'elab-perf: ok（%s；阈值 warn>%s%% fail>%s%%）\n' "$detail" "$warn_pct" "$fail_pct"
    ;;
esac

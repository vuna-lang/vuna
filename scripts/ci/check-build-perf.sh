#!/bin/sh
# 对比自举链两个阶段的构建耗时与峰值 RSS（同一次运行内的 stage2 / stage1）。
#
# 口径：stage1 是上一版 release 编译器（锚点）编译当前源码，stage2 是本版编译器编译同一份
# 源码。比值天然抵消源码规模与机器快慢，所以只看 stage2 / stage1：>1 表示本版更慢/更费内存。
# 任一阶段来自 Cachix（没有本机计时）时没有同机对照，打印 skipped 并退出 0。
#
# 用法: scripts/ci/check-build-perf.sh CHAIN_DIR [--warn PCT] [--fail PCT]
#
# 读 CHAIN_DIR/stage1.json、stage2.json（scripts/ci/build-timing.sh 写），
# 写 CHAIN_DIR/build-perf.json；设了 GITHUB_STEP_SUMMARY 时追加同一段摘要。
# 退出码：0 = ok/warn/skipped，1 = 超过硬失败阈值，2 = 用法或输入错误。
# `--fail 0` 关闭硬失败（CI 单次被动样本只告警，硬判定放本地 perf-repro）。
set -eu

dir=${1:-}
if [ -z "$dir" ]; then
  echo "usage: check-build-perf.sh CHAIN_DIR [--warn PCT] [--fail PCT]" >&2
  exit 2
fi
if [ $# -gt 0 ]; then shift; fi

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
      sed -n '2,16p' "$0" | sed 's/^# \{0,1\}//'
      exit 0
      ;;
    *)
      echo "build-perf: 未知参数 $1" >&2
      exit 2
      ;;
  esac
done

field() { # file key
  sed -n "s/.*\"$2\":\([0-9][0-9.]*\).*/\1/p" "$1" 2>/dev/null | head -n 1
}

is_built() { # file
  grep -q '"built":true' "$1" 2>/dev/null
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

emit_summary() { # status line already printed
  if [ -n "${GITHUB_STEP_SUMMARY:-}" ]; then
    cat >>"$GITHUB_STEP_SUMMARY"
  fi
}

if [ ! -f "$dir/stage1.json" ] || [ ! -f "$dir/stage2.json" ]; then
  echo "build-perf: 缺少 $dir/stage1.json 或 $dir/stage2.json（先跑 scripts/gate.sh build-chain）" >&2
  exit 2
fi

if ! is_built "$dir/stage1.json" || ! is_built "$dir/stage2.json"; then
  detail='skipped（至少一个阶段来自 Cachix，同一次运行内没有可比对照）'
  printf '%s\n' "$detail" >"$dir/build-perf-detail.txt"
  line="构建性能：$detail。"
  printf '%s\n' "$line"
  printf '\n%s\n' "$line" | emit_summary
  printf '{"schema":1,"status":"skipped"}\n' >"$dir/build-perf.json"
  echo "build-perf: Cachix 命中时重跑 CI 仍会 skipped；性能回退请在本地用 scripts/gate.sh perf-repro DIR 复现。" >&2
  exit 0
fi

w1=$(field "$dir/stage1.json" wall_s)
u1=$(field "$dir/stage1.json" user_s)
s1=$(field "$dir/stage1.json" sys_s)
r1=$(field "$dir/stage1.json" rss_kb)
w2=$(field "$dir/stage2.json" wall_s)
u2=$(field "$dir/stage2.json" user_s)
s2=$(field "$dir/stage2.json" sys_s)
r2=$(field "$dir/stage2.json" rss_kb)

if [ -z "$w1" ] || [ -z "$w2" ] || [ -z "$r1" ] || [ -z "$r2" ]; then
  detail='skipped（构建了但没有解析到计时行，检查 build-timing 日志）'
  printf '%s\n' "$detail" >"$dir/build-perf-detail.txt"
  line="构建性能：$detail。"
  printf '%s\n' "$line"
  printf '\n%s\n' "$line" | emit_summary
  printf '{"schema":1,"status":"skipped"}\n' >"$dir/build-perf.json"
  echo "build-perf: 缺少计时行；性能回退请在本地用 scripts/gate.sh perf-repro DIR 复现。" >&2
  exit 0
fi

c1=$(awk -v u="$u1" -v s="$s1" 'BEGIN { printf "%.2f", u + s }')
c2=$(awk -v u="$u2" -v s="$s2" 'BEGIN { printf "%.2f", u + s }')
wall_ratio=$(ratio "$w2" "$w1")
cpu_ratio=$(ratio "$c2" "$c1")
rss_ratio=$(ratio "$r2" "$r1")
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
  echo '### 构建耗时与峰值 RSS（stage2 / stage1）'
  echo
  echo '| 阶段 | 墙钟 | CPU（user+sys） | 峰值 RSS |'
  echo '| --- | ---: | ---: | ---: |'
  printf '| stage1（上一版 release 编译器） | %s | %ss | %s |\n' \
    "$(secs "$w1")" "$c1" "$(hbytes "$r1")"
  printf '| stage2（本版编译器） | %s | %ss | %s |\n' \
    "$(secs "$w2")" "$c2" "$(hbytes "$r2")"
  printf '| 比值（stage2 / stage1） | %sx (%s) | %sx (%s) | %sx (%s) |\n' \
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
  "$(secs "$w1")" "$(secs "$w2")" "$wall_pct" \
  "$c1" "$c2" "$cpu_pct" \
  "$(hbytes "$r1")" "$(hbytes "$r2")" "$rss_pct")
printf '%s\n' "$detail" >"$dir/build-perf-detail.txt"

emit_markdown
emit_markdown | emit_summary

printf '{"schema":1,"status":"%s","stage1":{"wall_s":%s,"cpu_s":%s,"rss_kb":%s},"stage2":{"wall_s":%s,"cpu_s":%s,"rss_kb":%s},"ratios":{"wall":%s,"cpu":%s,"rss":%s},"thresholds":{"warn_pct":%s,"fail_pct":%s}}\n' \
  "$status" "$w1" "$c1" "$r1" "$w2" "$c2" "$r2" \
  "$wall_ratio" "$cpu_ratio" "$rss_ratio" "$warn_pct" "$fail_pct" \
  >"$dir/build-perf.json"

case "$status" in
  fail)
    printf 'build-perf: fail（%s；阈值 warn>%s%% fail>%s%%）\n' "$detail" "$warn_pct" "$fail_pct" >&2
    echo "build-perf: 不要直接重跑 CI（缓存命中会 skip 对比）；本地复现: scripts/gate.sh perf-repro DIR" >&2
    exit 1
    ;;
  warn)
    printf 'build-perf: warn（%s；阈值 warn>%s%% fail>%s%%）\n' "$detail" "$warn_pct" "$fail_pct"
    ;;
  *)
    printf 'build-perf: ok（%s；阈值 warn>%s%% fail>%s%%）\n' "$detail" "$warn_pct" "$fail_pct"
    ;;
esac

#!/bin/sh
# 对比旧 / 新 vuna 通过 `bench/run.sh --obs --json` 产出的两份观测报告，判定性能回归。
#
# 判定层只比较确定性读数（跨机器 / 同 job 并行 old/new 都可比）：
#   * GC：mapped / live / mapped-per-live / alloc / 回收次数 / steady 分配与回收 /
#     cards / segs / objs / span 高水位；
#   * region 生命周期（alloc / live / peak / freed / enters / copy）；
#   * owned 分配器计数与 drop 计数；artifact 二进制、`.text` 字节与静态反汇编指令数；
#   * 动态指令数 `instructions`（`perf stat -e instructions:u`，见 bench/run.sh 注释：
#     依赖 perf_event 权限与可用 PMU；GitHub hosted runner 不提供可用 PMU/perf_event，
#     此时 producer 记 null，本门禁只在双方都有读数时把它当硬指标，缺失时由
#     `artifact.instructions` 静态指令数与编译器工作计数等确定性指标兜底，并在报告里注明）；
#   * 编译器 `ph:"C"` 工作计数（方向表：hit / clean / kept / reuse_count 越大越好，
#     其余越小越好）。
#
# 墙钟 / CPU / RSS / `gc_time_us` 不作为判定项；`gc_time_us` 只在本报告参考区展示。
# 默认变化 >10% 警告、>20% 回退失败（`--fail 0` 可关闭硬失败，仅本地调试用）。
#
# 用法: scripts/ci/check-bench-perf.sh OLD_JSON NEW_JSON [--warn PCT] [--fail PCT]
#                                         [--json-out FILE]
# 退出码：0 = ok/warn，1 = 超过硬失败阈值或报告有门禁错误，2 = 用法或输入错误。
set -eu

if [ $# -lt 2 ]; then
  echo "usage: check-bench-perf.sh OLD_JSON NEW_JSON [--warn PCT] [--fail PCT] [--json-out FILE]" >&2
  exit 2
fi
old=$1
new=$2
shift 2

warn_pct=10
fail_pct=20
json_out=""
while [ $# -gt 0 ]; do
  case $1 in
    --warn)
      [ $# -ge 2 ] || exit 2
      warn_pct=$2
      shift 2
      ;;
    --warn=*)
      warn_pct=${1#*=}
      shift
      ;;
    --fail)
      [ $# -ge 2 ] || exit 2
      fail_pct=$2
      shift 2
      ;;
    --fail=*)
      fail_pct=${1#*=}
      shift
      ;;
    --json-out)
      [ $# -ge 2 ] || exit 2
      json_out=$2
      shift 2
      ;;
    --json-out=*)
      json_out=${1#*=}
      shift
      ;;
    -h | --help)
      sed -n '2,24p' "$0" | sed 's/^# \{0,1\}//'
      exit 0
      ;;
    *)
      echo "bench-perf: 未知参数 $1" >&2
      exit 2
      ;;
  esac
done
case "$warn_pct" in '' | *[!0-9]*)
  echo "bench-perf: warn 需要非负整数" >&2
  exit 2
  ;;
esac
case "$fail_pct" in '' | *[!0-9]*)
  echo "bench-perf: fail 需要非负整数" >&2
  exit 2
  ;;
esac

for f in "$old" "$new"; do
  [ -f "$f" ] || {
    echo "bench-perf: 找不到报告 $f" >&2
    exit 2
  }
done
for tool in jq awk sort comm wc; do
  command -v "$tool" >/dev/null 2>&1 || {
    echo "bench-perf: 需要工具 $tool" >&2
    exit 2
  }
done

mode_of() {
  jq -r 'if .schema == "vuna-obs-baseline 1" or .meta.mode == "obs" then "obs" else "prod" end' "$1"
}
old_mode=$(mode_of "$old" 2>/dev/null) || {
  echo "bench-perf: 旧报告不是合法 JSON: $old" >&2
  exit 2
}
new_mode=$(mode_of "$new" 2>/dev/null) || {
  echo "bench-perf: 新报告不是合法 JSON: $new" >&2
  exit 2
}
if [ "$old_mode" != obs ] || [ "$new_mode" != obs ]; then
  echo "bench-perf: 只支持 --obs 观测报告（old=$old_mode new=$new_mode）" >&2
  exit 2
fi

work=$(mktemp -d "${TMPDIR:-/tmp}/vuna-bench-perf.XXXXXX")
trap 'rm -rf "$work"' EXIT HUP INT TERM
tab=$(printf '\t')

extract_obs() { # json out
  jq -r '
    def emit($bench; $metric; $value):
      if ($value | type) == "number"
      then [$bench, $metric, ($value | tostring)] | @tsv
      else empty
      end;
    def emit_obj($bench; $prefix; $obj):
      (($obj // {}) | to_entries[] | emit($bench; $prefix + "." + .key; .value));
    .benchmarks | to_entries[] as $b
    | ($b.key) as $n
    | ($b.value.native // {}) as $nat
    | ($nat.gc // {}) as $gc
    | emit($n; "gc.mapped_bytes"; $gc.mapped_bytes),
      emit($n; "gc.live_bytes"; $gc.live_bytes),
      (if (($gc.mapped_bytes | type) == "number" and ($gc.live_bytes | type) == "number" and $gc.live_bytes > 0)
       then emit($n; "gc.mapped_per_live"; ($gc.mapped_bytes / $gc.live_bytes))
       else empty
       end),
      emit($n; "gc.alloc_bytes"; $gc.alloc_bytes),
      emit($n; "gc.collections_minor"; $gc.collections_minor),
      emit($n; "gc.collections_full"; $gc.collections_full),
      emit($n; "gc.cards_max"; $gc.cards_max),
      emit($n; "gc.segs_max"; $gc.segs_max),
      emit($n; "gc.objs_max"; $gc.objs_max),
      emit($n; "gc.span_max"; $gc.span_max),
      emit($n; "gc.startup_alloc_bytes"; $gc.startup.alloc_bytes?),
      emit($n; "gc.steady_alloc_bytes"; $gc.steady.alloc_bytes?),
      emit($n; "gc.steady_collections_minor"; $gc.steady.collections_minor?),
      emit($n; "gc.steady_collections_full"; $gc.steady.collections_full?),
      emit_obj($n; "region"; $nat.region),
      emit_obj($n; "owned"; $nat.owned),
      emit_obj($n; "drops"; $nat.drops),
      emit_obj($n; "artifact"; $nat.artifact),
      emit($n; "instructions"; $nat.instructions),
      (($nat.compiler.counters // {}) | to_entries[] | emit($n; "compiler." + .key; .value))
  ' "$1" >"$2"
}

extract_obs "$old" "$work/old.metrics.tsv"
extract_obs "$new" "$work/new.metrics.tsv"
[ -s "$work/old.metrics.tsv" ] && [ -s "$work/new.metrics.tsv" ] || {
  echo "bench-perf: 报告里没有可比较的指标" >&2
  exit 2
}

# 合并双方都有的 benchmark/metric；旧/新编译器新增或移除了某个计数器时忽略该计数器。
awk -F "$tab" '
  FNR == NR {
    old[$1 FS $2] = $3
    next
  }
  {
    key = $1 FS $2
    if (key in old) printf "%s\t%s\t%s\t%s\n", $1, $2, old[key], $3
  }
' "$work/old.metrics.tsv" "$work/new.metrics.tsv" | LC_ALL=C sort >"$work/joined.tsv"
if [ ! -s "$work/joined.tsv" ]; then
  echo "bench-perf: 两份报告没有共同的 benchmark/metric" >&2
  exit 2
fi

: >"$work/errors.tsv"
missing_instr_old=0
missing_instr_new=0
for side in old new; do
  if [ "$side" = old ]; then json=$old; else json=$new; fi
  jq -r '
    .benchmarks | to_entries[]
    | select(.value.native.run_ok != true)
    | [.key, (.value.native.skip_reason // "failed")] | @tsv
  ' "$json" >"$work/$side.skipped.tsv"
  while IFS=$tab read -r bench reason; do
    [ -n "$bench" ] || continue
    printf '%s\t门禁\t%s 报告 run_ok=false（%s）\n' "$bench" "$side" "$reason" >>"$work/errors.tsv"
  done <"$work/$side.skipped.tsv"
  missing_instr=$(jq -r '
    [.benchmarks | to_entries[]
     | select(.value.native.run_ok == true and .value.native.instructions == null)]
    | length
  ' "$json")
  if [ "$side" = old ]; then missing_instr_old=$missing_instr; else missing_instr_new=$missing_instr; fi
done

jq -r '.benchmarks | keys[]' "$old" | LC_ALL=C sort >"$work/old.keys"
jq -r '.benchmarks | keys[]' "$new" | LC_ALL=C sort >"$work/new.keys"
comm -23 "$work/old.keys" "$work/new.keys" | while IFS= read -r bench; do
  [ -n "$bench" ] || continue
  printf '%s\t门禁\t旧报告有、新报告缺少\n' "$bench" >>"$work/errors.tsv"
done
comm -13 "$work/old.keys" "$work/new.keys" | while IFS= read -r bench; do
  [ -n "$bench" ] || continue
  printf '%s\t门禁\t新报告有、旧报告缺少（旧锚点无法编译当前 bench 用例？）\n' "$bench" >>"$work/errors.tsv"
done

: >"$work/all.tsv"
# 派生比值 mapped/live 在分子分母都未回退时可能因子分母改善而变大（live 降低导致比值上升），
# 这类变化不是内存回退，判定时按 0 处理；mapped_bytes / live_bytes 本身仍独立判定。
awk -F "$tab" '
  FNR == NR { old[$1 FS $2] = $3; next }
  { new[$1 FS $2] = $3 }
  END {
    for (key in new) {
      split(key, a, FS)
      b = a[1]; m = a[2]
      if (m == "gc.mapped_per_live") {
        km = b FS "gc.mapped_bytes"; kl = b FS "gc.live_bytes"
        if ((km in old) && (km in new) && (kl in old) && (kl in new) &&
            (new[km] + 0 <= old[km] + 0) && (new[kl] + 0 <= old[kl] + 0))
          print b
      }
    }
  }
' "$work/old.metrics.tsv" "$work/new.metrics.tsv" | LC_ALL=C sort -u >"$work/ratio_ok.tsv"
fail_on=$(awk -v p="$fail_pct" 'BEGIN { print (p > 0) ? "1" : "0" }')
awk -F "$tab" -v warn="$warn_pct" -v fail="$fail_pct" -v fail_on="$fail_on" -v out="$work/all.tsv" -v ratio_ok="$work/ratio_ok.tsv" '
  BEGIN {
    while ((getline line < ratio_ok) > 0) ratio_ok_benches[line] = 1
  }
  function direction(metric) {
    if (metric ~ /(^|\.)(hit|hits|clean|reuse_count|kept)$/) return "high"
    return "low"
  }
  function fmt(v) {
    if (v == int(v)) return sprintf("%.0f", v)
    return sprintf("%.6g", v)
  }
  {
    bench = $1; metric = $2; o = $3 + 0; n = $4 + 0
    d = direction(metric)
    worse = 0
    if (o == 0) {
      if (n == 0) {
        ch = "0.0%"
      } else if (d == "high") {
        worse = -1000000
        ch = "+∞"
      } else {
        worse = 1000000
        ch = "+∞"
      }
    } else {
      raw = (n - o) / o * 100
      worse = (d == "high") ? -raw : raw
      ch = sprintf("%+.1f%%", raw)
    }
    if (metric == "gc.mapped_per_live" && (bench in ratio_ok_benches) && worse > 0) worse = 0
    verdict = "ok"
    if (fail_on == 1 && worse > fail) verdict = "fail"
    else if (worse > warn) verdict = "warn"
    else if (worse < -warn) verdict = "improve"
    if (verdict == "fail") sev = 0
    else if (verdict == "warn") sev = 1
    else if (verdict == "improve") sev = 2
    else sev = 3
    mag = worse < 0 ? -worse : worse
    printf "%d\t%.6f\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n", \
      sev, mag, bench, metric, fmt(o), fmt(n), ch, verdict, d >> out
  }
' "$work/joined.tsv"

LC_ALL=C sort -t "$tab" -k1,1n -k2,2nr -k3,3 -k4,4 -o "$work/all.sorted" "$work/all.tsv"
LC_ALL=C sort -t "$tab" -k3,3 -k4,4 -o "$work/all.byname" "$work/all.tsv"

counts=$(awk -F "$tab" '
  {
    total++
    if ($8 == "fail") fails++
    else if ($8 == "warn") warns++
    else if ($8 == "improve") improves++
  }
  END { printf "%d %d %d %d\n", total, fails, warns, improves }
' "$work/all.sorted")
read -r total fails warns improves <<EOF
$counts
EOF
errors_count=$(wc -l <"$work/errors.tsv" | tr -d ' ')
regressions=$((fails + warns))
status=ok
if [ "$errors_count" -gt 0 ] || [ "$fails" -gt 0 ]; then
  status=fail
elif [ "$warns" -gt 0 ]; then
  status=warn
fi

extract_ref() { # json out
  jq -r '
    .benchmarks | to_entries[]
    | select(.value.native.gc.gc_time_us != null)
    | [.key, (.value.native.gc.gc_time_us | tostring)] | @tsv
  ' "$1" >"$2"
}
extract_ref "$old" "$work/ref.old.tsv"
extract_ref "$new" "$work/ref.new.tsv"
awk -F "$tab" '
  FNR == NR { o[$1] = $2; next }
  { n[$1] = $2 }
  END {
    for (k in o) seen[k] = 1
    for (k in n) seen[k] = 1
    for (k in seen) printf "%s\t%s\t%s\n", k, (k in o ? o[k] : "-"), (k in n ? n[k] : "-")
  }
' "$work/ref.old.tsv" "$work/ref.new.tsv" | LC_ALL=C sort >"$work/ref.tsv"

old_compiler=$(jq -r '.meta.compiler // "unknown"' "$old")
old_sha=$(jq -r '(.meta.compiler_sha256 // "") | .[0:12]' "$old")
new_compiler=$(jq -r '.meta.compiler // "unknown"' "$new")
new_sha=$(jq -r '(.meta.compiler_sha256 // "") | .[0:12]' "$new")

emit_table_rows() { # filter regex
  awk -F "$tab" -v re="$1" '
    $8 ~ re {
      printf "| %s | %s | %s | %s | %s | `%s` |\n", $3, $4, $5, $6, $7, $8
    }
  ' "$work/all.sorted"
}

{
  echo "### bench 对比（obs，old → new）"
  echo
  echo "old: \`$old_compiler\`（\`$old_sha\`） / new: \`$new_compiler\`（\`$new_sha\`）"
  echo
  echo "判定：\`$status\`（比较 $total 项；回退 $regressions（硬失败 $fails、警告 $warns）、改善 $improves、门禁错误 $errors_count；阈值 warn>${warn_pct}%、fail>${fail_pct}%）。"
  echo
  echo "判定层：GC mapped/live/alloc/回收次数/steady、region、owned/drops、artifact（含静态指令数）、动态指令数（可用时）、编译器工作计数；\`hit\` / \`clean\` / \`kept\` / \`reuse_count\` 越大越好，其余越小越好。"
  echo
  if [ "$missing_instr_old" -gt 0 ] || [ "$missing_instr_new" -gt 0 ]; then
    echo "动态指令数：当前 runner 不可用（old $missing_instr_old 项 / new $missing_instr_new 项；\`perf stat -e instructions:u\` 失败），未参与判定；由 \`artifact.instructions\` 静态指令数与编译器工作计数等确定性指标兜底，双方都有读数时自动作为硬指标。"
    echo
  fi
  if [ "$errors_count" -gt 0 ]; then
    echo "### 门禁错误（$errors_count 项）"
    echo
    echo '| benchmark | 类别 | 详情 |'
    echo '| --- | --- | --- |'
    awk -F "$tab" '{ printf "| %s | %s | %s |\n", $1, $2, $3 }' "$work/errors.tsv"
    echo
  fi
  if [ "$regressions" -gt 0 ]; then
    echo "### 回退（$regressions 项：硬失败 $fails、警告 $warns）"
    echo
    echo '| benchmark | 指标 | old | new | 变化 | 判定 |'
    echo '| --- | --- | ---: | ---: | ---: | --- |'
    emit_table_rows '^(fail|warn)$'
    echo
  elif [ "$errors_count" -eq 0 ]; then
    echo "无超过阈值的回退。"
    echo
  fi
  if [ "$improves" -gt 0 ]; then
    echo "### 改善（$improves 项）"
    echo
    echo '| benchmark | 指标 | old | new | 变化 | 判定 |'
    echo '| --- | --- | ---: | ---: | ---: | --- |'
    emit_table_rows '^improve$'
    echo
  fi
  echo '<details>'
  echo "<summary>完整对比（$total 项）</summary>"
  echo
  echo '| benchmark | 指标 | old | new | 变化 | 判定 |'
  echo '| --- | --- | ---: | ---: | ---: | --- |'
  awk -F "$tab" '
    { printf "| %s | %s | %s | %s | %s | `%s` |\n", $3, $4, $5, $6, $7, $8 }
  ' "$work/all.byname"
  echo
  echo '</details>'
  echo
  if [ -s "$work/ref.tsv" ]; then
    echo '<details>'
    echo '<summary>参考指标（不判定）</summary>'
    echo
    echo '| benchmark | gc_time_us old | gc_time_us new | 变化 |'
    echo '| --- | ---: | ---: | ---: |'
    awk -F "$tab" '
      function pct(o, n) {
        if (o == "-" || n == "-") return "-"
        if ((o + 0) == 0) return ((n + 0) == 0) ? "0.0%" : "+∞"
        return sprintf("%+.1f%%", ((n + 0) - (o + 0)) / (o + 0) * 100)
      }
      { printf "| %s | %s | %s | %s |\n", $1, $2, $3, pct($2, $3) }
    ' "$work/ref.tsv"
    echo
    echo '</details>'
    echo
  fi
  echo '<details>'
  echo '<summary>口径说明</summary>'
  echo
  echo "- 旧编译器 = \`release-vuna\`（上一版锚点），新编译器 = 被测编译器（PR 为 stage1，发布为 stage2）；同一 runner 同一 job 内并行跑全量 \`bench/run.sh --obs\`，两侧独立空 store。"
  echo "- 判定层不比较墙钟 / CPU / RSS / \`gc_time_us\`；时间读数只作参考，真实生产耗时由发布基线在同一 job 内做旧/新二进制 A/B。"
  echo "- 动态 \`instructions\` 来自 \`perf stat -e instructions:u\` 的单次干净运行；GitHub hosted runner 不提供可用 PMU/perf_event（即使放开 sysctl 也失败），缺失时不阻断，由 \`artifact.instructions\`（静态反汇编指令条数）兜底；双方都有读数时自动参与硬判定。"
  echo "- 编译器计数只比较双方都有的项；按方向表判定（\`hit\` / \`clean\` / \`kept\` / \`reuse_count\` 越大越好，其余越小越好）。"
  echo "- 0 → 正数记 \`+∞\`。"
  echo
  echo '</details>'
} >"$work/report.md"

cat "$work/report.md"
if [ -n "${GITHUB_STEP_SUMMARY:-}" ]; then
  {
    printf '\n'
    cat "$work/report.md"
  } >>"$GITHUB_STEP_SUMMARY"
fi

if [ -n "$json_out" ]; then
  mkdir -p "$(dirname "$json_out")"
  printf '{"schema":1,"mode":"obs","status":"%s","total":%s,"regressions":%s,"warns":%s,"fails":%s,"improves":%s,"errors":%s,"thresholds":{"warn_pct":%s,"fail_pct":%s}}\n' \
    "$status" "$total" "$regressions" "$warns" "$fails" "$improves" "$errors_count" \
    "$warn_pct" "$fail_pct" >"$json_out"
fi

case "$status" in
  fail)
    echo "bench-perf: fail（回退 $regressions 项（硬失败 $fails、警告 $warns），门禁错误 $errors_count；阈值 warn>${warn_pct}% fail>${fail_pct}%）" >&2
    exit 1
    ;;
  warn)
    echo "bench-perf: warn（回退 $regressions 项；阈值 warn>${warn_pct}% fail>${fail_pct}%）"
    ;;
  *)
    echo "bench-perf: ok（无超过 ${warn_pct}% 的回退）"
    ;;
esac

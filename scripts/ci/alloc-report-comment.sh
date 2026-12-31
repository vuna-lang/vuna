#!/bin/sh
# 把 `vuna build --alloc-report` 的文本报告渲染成 PR / Release 用的 Markdown 摘要。
# 用法：sh scripts/ci/alloc-report-comment.sh REPORT [LABEL] [BASELINE_REPORT] [BASELINE_LABEL]
#   REPORT          当前报告：PR 为 PR stage1，Release 为本版 stage2
#   LABEL           当前标签，缺省 stage1
#   BASELINE_REPORT 基线报告：PR 为 main stage1，Release 为上一版 stage2（可选）
#   BASELINE_LABEL  基线标签，缺省 baseline
# 有基线时输出基线 → 当前的对比、变化值与变化最大的 unit；没有基线时输出当前绝对汇总。
# 完整逐点报告留在 job artifact / Release 资产。
set -eu

target=${1:?usage: alloc-report-comment.sh REPORT [LABEL] [BASELINE_REPORT] [BASELINE_LABEL]}
target_label=${2:-stage1}
baseline=${3:-}
baseline_label=${4:-baseline}
[ -f "$target" ] || {
  echo "alloc-report-comment: missing report: $target" >&2
  exit 2
}
if [ -n "$baseline" ] && [ ! -f "$baseline" ]; then
  echo "alloc-report-comment: missing baseline report: $baseline" >&2
  exit 2
fi

tab=$(printf '\t')

header_value() { # report key
  awk -v key="$2" '
    NR == 1 {
      for (i = 2; i <= NF; i++) {
        if (substr($i, 1, length(key) + 1) == key "=") {
          print substr($i, length(key) + 2)
          exit
        }
      }
    }
  ' "$1"
}

format_change() { # baseline target
  awk -v b="$1" -v t="$2" 'BEGIN {
    d = t - b
    if (d == 0) { print "0"; exit }
    sign = (d > 0) ? "+" : ""
    if (b > 0) {
      p = d / b * 100
      if (p >= 0) ps = sprintf("+%.1f%%", p)
      else ps = sprintf("%.1f%%", p)
      printf "%s%d (%s)\n", sign, d, ps
    } else {
      printf "%s%d (新增)\n", sign, d
    }
  }'
}

if [ -n "$baseline" ]; then
  work=$(mktemp -d "${TMPDIR:-/tmp}/alloc-report-comment.XXXXXX")
  trap 'rm -rf "$work"' EXIT HUP INT TERM

  printf '%s\n' '<!-- vuna-compiler-alloc-report -->'
  printf '%s\n\n' "### 编译器自身分配审计（$baseline_label → $target_label）"

  printf '| 指标 | %s | %s | 变化 |\n| --- | ---: | ---: | ---: |\n' "$baseline_label" "$target_label"
  for key in points gc-fallback boundaries copy-sites; do
    b=$(header_value "$baseline" "$key")
    t=$(header_value "$target" "$key")
    b=${b:-0}
    t=${t:-0}
    printf "| \`%s\` | %s | %s | %s |\n" "$key" "$b" "$t" "$(format_change "$b" "$t")"
  done
  printf '\n'

  emit_compare_table() { # kind title
    kind=$1
    title=$2
    printf '#### %s\n\n' "$title"
    awk -v kind="$kind" '
      function cell_value(line,   n, i, f) {
        n = split(line, f, " ")
        for (i = 1; i <= n; i++) {
          if (kind == "category" && substr(f[i], 1, 9) == "category=") return substr(f[i], 10)
          if (kind == "place" && substr(f[i], 1, 6) == "place=") return substr(f[i], 7)
          if (kind == "unit" && substr(f[i], 1, 5) == "unit=") return substr(f[i], 6)
        }
        return ""
      }
      function fmt(b, t,   d, p, ps, sign) {
        d = t - b
        if (d == 0) return "0"
        sign = (d > 0) ? "+" : ""
        if (b > 0) {
          p = d / b * 100
          if (p >= 0) ps = sprintf("+%.1f%%", p)
          else ps = sprintf("%.1f%%", p)
          return sprintf("%s%d (%s)", sign, d, ps)
        }
        return sprintf("%s%d (新增)", sign, d)
      }
      FILENAME == ARGV[1] {
        if ($1 ~ /^def=/) { v = cell_value($0); if (v != "") base[v]++ }
        next
      }
      FILENAME == ARGV[2] {
        if ($1 ~ /^def=/) { v = cell_value($0); if (v != "") cur[v]++ }
      }
      END {
        for (v in base) seen[v] = 1
        for (v in cur) seen[v] = 1
        for (v in seen) {
          b = base[v] + 0; c = cur[v] + 0; d = c - b; ad = (d < 0) ? -d : d
          printf "%s\t%d\t%d\t%d\t%d\t%s\n", v, b, c, d, ad, fmt(b, c)
        }
      }
    ' "$baseline" "$target" >"$work/$kind.tsv"
    if [ "$kind" = "unit" ]; then
      changed=$(awk -F "$tab" '$4 != 0 { n++ } END { print n + 0 }' "$work/$kind.tsv")
      if [ "$changed" -eq 0 ]; then
        printf '各 unit 分配点无变化。\n\n'
        return 0
      fi
      top=${ALLOC_REPORT_TOP:-15}
      printf '按变化量绝对值降序前 %s 个（共 %s 个 unit 有变化）：\n\n' "$top" "$changed"
      printf '| %s | %s | %s | 变化 |\n| --- | ---: | ---: | ---: |\n' "$kind" "$baseline_label" "$target_label"
      LC_ALL=C sort -t "$tab" -k5,5nr -k3,3nr -k1,1 "$work/$kind.tsv" |
        awk -F "$tab" '$4 != 0' | head -n "$top" |
        while IFS="$tab" read -r name b c _ _ change; do
          printf "| \`%s\` | %s | %s | %s |\n" "$name" "$b" "$c" "$change"
        done
    else
      printf '| %s | %s | %s | 变化 |\n| --- | ---: | ---: | ---: |\n' "$kind" "$baseline_label" "$target_label"
      LC_ALL=C sort -t "$tab" -k3,3nr -k1,1 "$work/$kind.tsv" |
        while IFS="$tab" read -r name b c _ _ change; do
          printf "| \`%s\` | %s | %s | %s |\n" "$name" "$b" "$c" "$change"
        done
    fi
    printf '\n'
  }

  emit_compare_table category '类别变化'
  emit_compare_table place '放置变化'
  emit_compare_table unit 'unit 变化'
  exit 0
fi

printf '%s\n' '<!-- vuna-compiler-alloc-report -->'
printf '%s\n\n' "### 编译器自身分配审计（$target_label）"
printf '%s\n' '```text'
header=$(sed -n '1p' "$target")
printf '%s\n' "$header"
printf '%s\n\n' '```'

emit_table() { # label
  label=$1
  printf '| %s | points |\n| --- | ---: |\n' "$label"
  awk -v label="$label" '
    /^  def=/ {
      value = ""
      for (i = 1; i <= NF; i++) {
        if (label == "category" && $i ~ /^category=/) value = substr($i, 10)
        if (label == "place" && $i ~ /^place=/) value = substr($i, 7)
        if (label == "unit" && $i ~ /^unit=/) value = substr($i, 6)
      }
      if (value != "") count[value]++
    }
    END {
      for (k in count) printf "%07d\t%s\t%d\n", count[k], k, count[k]
    }
  ' "$target" | LC_ALL=C sort -t "$(printf '\t')" -k1,1nr | head -n "${ALLOC_REPORT_TOP:-15}" |
    awk -F "$(printf '\t')" '{ printf "| `%s` | %d |\n", $2, $3 }'
  printf '\n'
}

emit_table category
emit_table place
emit_table unit

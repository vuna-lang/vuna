#!/bin/sh
# 把 `vuna build --alloc-report` 的文本报告渲染成 PR 评论用的 Markdown 摘要。
# 用法：sh scripts/ci/alloc-report-comment.sh REPORT [LABEL] > comment.md
# LABEL 缺省为 stage1；release 基线传 stage2。只输出确定性汇总（头部计数、类别 / 放置 /
# 热点 unit），完整逐点报告留在 job artifact / Release 资产。
set -eu

report=${1:?usage: alloc-report-comment.sh REPORT [LABEL]}
label=${2:-stage1}
[ -f "$report" ] || {
  echo "alloc-report-comment: missing report: $report" >&2
  exit 2
}

header=$(sed -n '1p' "$report")
printf '%s\n' '<!-- vuna-compiler-alloc-report -->'
printf '%s\n\n' "### 编译器自身分配审计（$label）"
printf '%s\n' '```text'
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
  ' "$report" | LC_ALL=C sort -t "$(printf '\t')" -k1,1nr | head -n "${ALLOC_REPORT_TOP:-15}" |
    awk -F "$(printf '\t')" '{ printf "| `%s` | %d |\n", $2, $3 }'
  printf '\n'
}

emit_table category
emit_table place
emit_table unit

#!/bin/sh
# 冷启动上下文预算（CI check）：约束 AI agent「首次进入仓库」必须读的字节数。
#
# 动机：agent 的改动成本 ≈ 必须读进上下文的字节数。代码按需读（vuna map find +
# span 区间），但入口文档每轮都要读，所以单独设预算。
#
# 判定：超过预算 ⇒ REGRESSION（退出 1）；达到预算 70% ⇒ WARN（只提示，退出 0）。
# 预算即文件里的阈值（由下方 `--record` 按实测重录，见 checks/data/context.budget 头部）。
#
# 用法: sh checks/context-budget.sh [REPO] [BUDGET]
#       sh checks/context-budget.sh --record [REPO]
#   REPO    仓库根，默认当前目录
#   BUDGET  预算文件，默认 <repo>/checks/data/context.budget
#   --record  把当前实测原子写回 <repo>/checks/data/context.budget（只收紧，不抬高）
#
# 指标：
#   coldstart_bytes  AGENTS.md + docs/architecture.md + README.md 的字节数之和
#   agents_lines     AGENTS.md 行数
#   arch_lines       docs/architecture.md 行数
#   readme_lines     README.md 行数
#   max_ref_lines    单篇 docs/reference/**/*.md 的最大行数
#   reference_bytes  docs/reference/**/*.md 的总字节数（去重后应只降不升）
#   reference_pages  docs/reference/**/*.md 的页数
#   max_module_lines 单个 .vuna 源模块的最大行数（单点最大阅读成本）
#
# 有意改动文档结构后，用本脚本复测；确认后 `sh checks/context-budget.sh --record`
# 按实测重录基线，不要手改数值。
set -eu

usage() {
  echo "usage: context-budget.sh [REPO] [BUDGET] | context-budget.sh --record [REPO]" >&2
  exit 2
}

RECORD=0
if [ "${1:-}" = --record ]; then
  [ "$#" -le 2 ] || usage
  REPO=${2:-.}
  RECORD=1
else
  [ "$#" -le 2 ] || usage
  REPO=${1:-.}
  BUDGET=${2:-$REPO/checks/data/context.budget}
fi

cd "$REPO"
if [ "$RECORD" -eq 1 ]; then
  BUDGET=$PWD/checks/data/context.budget
fi

bytes_of() { wc -c <"$1" 2>/dev/null | tr -d ' '; }

lines_of() { wc -l <"$1" 2>/dev/null | tr -d ' '; }

have() { [ -f "$1" ]; }

# ---- coldstart_bytes：三个入口文件之和（缺失按 0 计） ----
coldstart=0
for f in AGENTS.md docs/architecture.md README.md; do
  if have "$f"; then
    n=$(bytes_of "$f")
    coldstart=$((coldstart + n))
  fi
done

agents_lines=0
have AGENTS.md && agents_lines=$(lines_of AGENTS.md)

arch_lines=0
have docs/architecture.md && arch_lines=$(lines_of docs/architecture.md)

readme_lines=0
have README.md && readme_lines=$(lines_of README.md)

# ---- max_ref_lines / reference_bytes / reference_pages：参考页体量 ----
max_ref_lines=0
reference_bytes=0
reference_pages=0
if [ -d docs/reference ]; then
  ref_stats=$(find docs/reference -type f -name '*.md' -print0 |
    xargs -0 -r wc -lc |
    awk '$3 != "total" { pages++; if ($1 > mx) mx = $1; bytes += $2 }
         END { printf "%d %d %d\n", mx, bytes, pages }')
  if [ -n "$ref_stats" ]; then
    set -- $ref_stats
    max_ref_lines=$1
    reference_bytes=$2
    reference_pages=$3
  fi
fi

# ---- max_module_lines：源码模块最大行数（统计各包 lib/ 下的 .vuna 模块） ----
max_module_lines=0
max_module_path=""
module_files=$({
  for d in packages/*/*/lib; do
    [ -d "$d" ] && find "$d" -name '*.vuna'
  done
  [ -d packages/compiler/vunac/apps/Vuna ] && find packages/compiler/vunac/apps/Vuna -name '*.vuna'
} | sort)
if [ -n "$module_files" ]; then
  max_module_path=$(printf '%s\n' "$module_files" | tr '\n' '\0' |
    xargs -0 -r wc -l |
    awk '$2 != "total" { if ($1 > mx) { mx = $1; p = $2 } } END { print p }')
  max_module_lines=$(printf '%s\n' "$module_files" | tr '\n' '\0' |
    xargs -0 -r wc -l |
    awk '$2 != "total" { if ($1 > mx) mx = $1 } END { print mx + 0 }')
fi

say() { printf '%s %s\n' "$1" "$2"; }

# ---- --record：按实测重录预算 ----

ceil15() { echo $((($1 * 3 + 1) / 2)); }

current_budget() { # <指标> → 现有预算值；文件缺失或指标不存在时输出空
  [ -f "$BUDGET" ] || return 0
  awk -v key="$1" '$0 !~ /^#/ && $1 == key { print $2; exit }' "$BUDGET"
}

budget_header() {
  cat <<'EOF'
# 冷启动上下文预算（CI 门槛；超预算 = CI 失败，达到 70% = WARN）。
#
# 动机：AI agent 的改动成本 ≈ 必须读进上下文的字节数。代码可以按需读
# （`vuna map find` + span 区间），但入口文档每轮对话都要读，所以单立预算。
#
# 判定与指标定义见 `checks/context-budget.sh`：超过预算 ⇒ REGRESSION；达到预算的
# 70% ⇒ WARN（早期信号，不失败）。
#
# 取值由 `sh checks/context-budget.sh --record` 按当前实测重录：每个指标取
# min(现有预算, ceil(实测 × 1.5))，只收紧不抬高。预算不够时先合并 / 删页 / 拆模块，
# 不要手改放宽；本文件的头部与取值都由该命令写出。
EOF
}

emit_budget() { # <指标> <实测>：打印 `指标 预算`，并记录变更（只收紧）
  cur=$(current_budget "$1")
  new=$(ceil15 "$2")
  if [ -n "$cur" ] && [ "$cur" -lt "$new" ]; then
    new=$cur
  fi
  if [ -z "$cur" ]; then
    changes="${changes:+$changes, }$1 (new) -> $new"
  elif [ "$cur" -ne "$new" ]; then
    changes="${changes:+$changes, }$1 $cur -> $new"
  fi
  if [ "$2" -gt "$new" ]; then
    over="${over:+$over, }$1 $2 > $new"
  fi
  printf '%s %s\n' "$1" "$new"
}

# 同目录临时文件 + mv：中途失败不留半份基线。
record_budget() {
  changes=""
  over=""
  rec=$(mktemp "$(dirname "$BUDGET")/.context.budget.XXXXXX")
  trap 'rm -f "$rec"' EXIT
  {
    budget_header
    emit_budget coldstart_bytes "$coldstart"
    emit_budget agents_lines "$agents_lines"
    emit_budget arch_lines "$arch_lines"
    emit_budget readme_lines "$readme_lines"
    printf '%s\n' '# 单篇参考页上限：越界先拆分该页。'
    emit_budget max_ref_lines "$max_ref_lines"
    printf '%s\n' '# 参考页总量（find 统计 docs/reference/**/*.md，含子目录）：新增页先合并旧页。'
    emit_budget reference_bytes "$reference_bytes"
    emit_budget reference_pages "$reference_pages"
    printf '%s\n' '# 单模块上限（各包 lib/ 与 vunac/apps/Vuna 下的 .vuna）：越界先拆模块。'
    emit_budget max_module_lines "$max_module_lines"
  } >"$rec"
  cmp -s "$BUDGET" "$rec" || mv "$rec" "$BUDGET"
  echo "context-budget: recorded $BUDGET (${changes:-no metric changed})"
  [ -z "$over" ] || echo "context-budget: 已超预算，--record 不会放宽（先合并 / 删页 / 拆模块）: $over" >&2
}

if [ "$RECORD" -eq 1 ]; then
  record_budget
  exit 0
fi

printf 'context budget for %s\n' "$REPO"
say coldstart_bytes "$coldstart"
say agents_lines "$agents_lines"
say arch_lines "$arch_lines"
say readme_lines "$readme_lines"
say max_ref_lines "$max_ref_lines"
say reference_bytes "$reference_bytes"
say reference_pages "$reference_pages"
say max_module_lines "$max_module_lines"
[ -n "$max_module_path" ] && printf 'max module: %s\n' "$max_module_path"

[ -n "$BUDGET" ] || exit 0
[ -f "$BUDGET" ] || {
  echo "context-budget: budget file not found: $BUDGET" >&2
  exit 1
}

fail=0
warn=0
while read -r name max; do
  case "$name" in '' | \#*) continue ;; esac
  case "$name" in
    coldstart_bytes) v=$coldstart ;;
    agents_lines) v=$agents_lines ;;
    arch_lines) v=$arch_lines ;;
    readme_lines) v=$readme_lines ;;
    max_ref_lines) v=$max_ref_lines ;;
    reference_bytes) v=$reference_bytes ;;
    reference_pages) v=$reference_pages ;;
    max_module_lines) v=$max_module_lines ;;
    *)
      echo "context-budget: unknown metric $name" >&2
      exit 1
      ;;
  esac
  if [ "$v" -gt "$max" ]; then
    printf 'REGRESSION %s: %s > budget %s\n' "$name" "$v" "$max" >&2
    fail=1
  elif [ $((v * 100)) -ge $((max * 70)) ]; then
    printf 'WARN %s: %s / budget %s (%s%%, 已到 70%% 提醒线)\n' \
      "$name" "$v" "$max" "$((v * 100 / max))" >&2
    warn=$((warn + 1))
  fi
done <"$BUDGET"
if [ "$fail" -ne 0 ]; then
  echo "context-budget: exceeded (checks/data/context.budget)" >&2
  exit 1
fi
if [ "$warn" -ne 0 ]; then
  echo "context-budget: within budget (${warn} metric(s) warned at ≥70%)"
else
  echo "context-budget: within budget"
fi

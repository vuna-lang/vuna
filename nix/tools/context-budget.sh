#!/bin/sh
# 冷启动上下文预算（CI check）：约束 AI agent「首次进入仓库」必须读的字节数。
#
# 动机：agent 的改动成本 ≈ 必须读进上下文的字节数。代码按需读（vuna map find +
# span 区间），但入口文档每轮都要读，所以单独设预算。
#
# 判定：超过预算 ⇒ REGRESSION（退出 1）；达到预算 70% ⇒ WARN（只提示，退出 0）。
# 预算本身按「实测 × 1.5」留余量标定（见 checks/data/context.budget 头部策略）。
#
# 用法: sh nix/tools/context-budget.sh [REPO] [BUDGET]
#   REPO    仓库根，默认当前目录
#   BUDGET  预算文件，默认 <repo>/checks/data/context.budget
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
# 有意改动文档结构后，用本脚本复测；压缩了就按实测下调 checks/data/context.budget（附注释说明）。
set -eu

REPO=${1:-.}
BUDGET=${2:-$REPO/checks/data/context.budget}

cd "$REPO"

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
  while IFS= read -r f; do
    n=$(lines_of "$f")
    if [ "$n" -gt "$max_ref_lines" ]; then max_ref_lines=$n; fi
    reference_bytes=$((reference_bytes + $(bytes_of "$f")))
    reference_pages=$((reference_pages + 1))
  done <<EOF
$(find docs/reference -name '*.md' -type f | sort)
EOF
fi

# ---- max_module_lines：源码模块最大行数（统计各包 lib/ 下的 .vuna 模块） ----
max_module_lines=0
max_module_path=""
for f in $(for d in \
  packages/cli/lib/Vuna \
  packages/toolchain/lib/Vuna \
  packages/plugin-kit/lib/Vuna \
  packages/vunac/lib/Vunac \
  packages/vunac/app/Vuna \
  packages/compiler-base/lib/Vunac \
  packages/ir/lib/Vuna \
  packages/target-ocaml/lib/Vuna \
  packages/vunac/app/Vuna \
  packages/target-wasm/lib/Vuna \
  packages/target-llvm/lib/Vuna \
  packages/dev/lib/Vuna \
  packages/core/lib \
  packages/base/lib; do
  if [ -d "$d" ]; then find "$d" -name "*.vuna"; fi
done | sort); do
  [ -f "$f" ] || continue
  n=$(lines_of "$f")
  if [ "$n" -gt "$max_module_lines" ]; then
    max_module_lines=$n
    max_module_path=$f
  fi
done

say() { printf '%s %s\n' "$1" "$2"; }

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
[ -f "$BUDGET" ] || { echo "context-budget: budget file not found: $BUDGET" >&2; exit 1; }

fail=0
warn=0
while read -r name max; do
  case "$name" in ''|\#*) continue ;; esac
  case "$name" in
    coldstart_bytes) v=$coldstart ;;
    agents_lines) v=$agents_lines ;;
    arch_lines) v=$arch_lines ;;
    readme_lines) v=$readme_lines ;;
    max_ref_lines) v=$max_ref_lines ;;
    reference_bytes) v=$reference_bytes ;;
    reference_pages) v=$reference_pages ;;
    max_module_lines) v=$max_module_lines ;;
    *) echo "context-budget: unknown metric $name" >&2; exit 1 ;;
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

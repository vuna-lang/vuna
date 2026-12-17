#!/bin/sh
# checks.vuna-workflow-lint：workflow 与仓库脚本的静态检查。
#
# - `actionlint`：`.github/workflows/*.yml` 的语法、表达式与 shell 片段；
# - `shellcheck`：`scripts/{ci,github,release}/*.sh` 的常见错误。
#
# 失败时把工具的原始输出打到 stdout（check 的 merge 输出），通过时只留一行摘要。
set -eu

OUT=${1:?usage: checks/workflow-lint.sh OUT}

mkdir -p "$OUT"

workflows=$(ls .github/workflows/*.yml)
scripts=$(ls scripts/ci/*.sh scripts/github/*.sh scripts/release/*.sh)

# shellcheck disable=SC2086  # 路径列表由上面的 glob 生成，不含空格
if ! actionlint $workflows >"$OUT/actionlint.txt" 2>&1; then
  echo "actionlint:"
  cat "$OUT/actionlint.txt"
  exit 1
fi

# shellcheck disable=SC2086  # 同上
if ! shellcheck $scripts >"$OUT/shellcheck.txt" 2>&1; then
  echo "shellcheck:"
  cat "$OUT/shellcheck.txt"
  exit 1
fi

echo "workflow-lint: ok（actionlint $(echo "$workflows" | wc -l | tr -d ' ') 个 workflow，shellcheck $(echo "$scripts" | wc -l | tr -d ' ') 个脚本）"

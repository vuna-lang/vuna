#!/bin/sh
# 用指定 vuna 二进制检查当前源码全仓（只做精化 / 检查；零 GC 门禁是独立阶段）。
# 用法: scripts/ci/check-stage.sh COMPILER_DIR
set -eu

compiler=${1:?usage: check-stage.sh COMPILER_DIR}
root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
cd "$root"

# 项目资源预算（budgets.toml）：检查同样受每次运行的内存上限约束。
VUNA_REPO_ROOT="$root"
export VUNA_REPO_ROOT
# shellcheck source=budgets.sh
. "$root/scripts/ci/budgets.sh"

echo "check-stage: $("$compiler/bin/vuna" --version 2>/dev/null || echo "$compiler") 检查 $root ..." >&2
"$compiler/bin/vuna" elab .

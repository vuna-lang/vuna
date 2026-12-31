#!/bin/sh
# 生成当前源码的编译器自身分配审计报告（stage1 / 任意 vuna 二进制）。
# 用法：sh scripts/ci/compiler-alloc-report.sh COMPILER_DIR REPORT
# 注意：这是报告，不是门禁；退出码只反映编译器 / 构建命令本身是否成功。
set -eu

compiler=${1:?usage: compiler-alloc-report.sh COMPILER_DIR REPORT}
report=${2:?usage: compiler-alloc-report.sh COMPILER_DIR REPORT}
root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
cd "$root"

VUNA_REPO_ROOT="$root"
export VUNA_REPO_ROOT
# shellcheck source=budgets.sh
. "$root/scripts/ci/budgets.sh"

mkdir -p "$(dirname "$report")"
"$compiler/bin/vuna" build --alloc-report packages/vuna/apps/Main.vuna >"$report"

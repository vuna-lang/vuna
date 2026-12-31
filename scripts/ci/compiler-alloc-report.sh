#!/bin/sh
# 生成源码的编译器自身分配审计报告（PR stage1 / Release stage2）。
# 用法：sh scripts/ci/compiler-alloc-report.sh COMPILER REPORT [REPO]
#   COMPILER 可以是编译器目录（含 bin/vuna）或 vuna 可执行文件本身；
#   REPO 默认脚本所在仓库，release 基线可传发布 tag 的源码 checkout。
# 注意：这是报告，不是门禁；退出码只反映编译器 / 构建命令本身是否成功。
set -eu

compiler=${1:?usage: compiler-alloc-report.sh COMPILER REPORT [REPO]}
report=${2:?usage: compiler-alloc-report.sh COMPILER REPORT [REPO]}
script_root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
repo=${3:-$script_root}
if [ -d "$compiler/bin" ]; then
  compiler_bin="$compiler/bin/vuna"
else
  compiler_bin=$compiler
fi
[ -x "$compiler_bin" ] || {
  echo "compiler-alloc-report: compiler not executable: $compiler_bin" >&2
  exit 2
}
repo=$(CDPATH='' cd -- "$repo" && pwd)
cd "$repo"

VUNA_REPO_ROOT="$repo"
export VUNA_REPO_ROOT
# shellcheck source=budgets.sh
. "$script_root/scripts/ci/budgets.sh"

mkdir -p "$(dirname "$report")"
"$compiler_bin" build --alloc-report packages/vuna/apps/Main.vuna >"$report"

#!/bin/sh
# 用指定 vuna 二进制检查当前源码全仓（工作区内置源包与随包内置库同名）。
# 用法: scripts/ci/check-stage.sh COMPILER_DIR
set -eu

compiler=${1:?usage: check-stage.sh COMPILER_DIR}
root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
cd "$root"

echo "check-stage: $("$compiler/bin/vuna" --version 2>/dev/null || echo "$compiler") 检查 $root ..." >&2
# 旧锚点只有 check；新编译器用 elab（check 仅保留为过渡别名，见 TODO）。
if "$compiler/bin/vuna" help 2>&1 | grep -q 'vuna elab'; then
  "$compiler/bin/vuna" elab .
else
  "$compiler/bin/vuna" check .
fi

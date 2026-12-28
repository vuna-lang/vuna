#!/bin/sh
# 用指定 vuna 二进制检查当前源码全仓。
# 用法: scripts/ci/check-stage.sh COMPILER_DIR
set -eu

compiler=${1:?usage: check-stage.sh COMPILER_DIR}
root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
cd "$root"

echo "check-stage: $("$compiler/bin/vuna" --version 2>/dev/null || echo "$compiler") 检查 $root ..." >&2
"$compiler/bin/vuna" elab .
sh scripts/ci/check-alloc.sh "$compiler/bin/vuna"

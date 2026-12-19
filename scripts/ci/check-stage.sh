#!/bin/sh
# 用指定 vuna 二进制检查当前源码全仓（五个包逐个检查；内置库走各编译器自身的 home）。
# 用法: scripts/ci/check-stage.sh COMPILER_DIR
set -eu

compiler=${1:?usage: check-stage.sh COMPILER_DIR}
root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
cd "$root"

echo "check-stage: $("$compiler/bin/vuna" --version 2>/dev/null || echo "$compiler") 检查 $root ..." >&2
for pkg in packages/prelude packages/base packages/compiler packages/test packages/vuna; do
  "$compiler/bin/vuna" check "$pkg"
done

#!/bin/sh
# 用指定编译器检查当前源码全仓：vunac check --lib --app .
# 用法: scripts/ci/check-stage.sh COMPILER_DIR
set -eu

compiler=${1:?usage: check-stage.sh COMPILER_DIR}
root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
cd "$root"

builtin=$(nix build --no-link --print-out-paths .#src-vuna-builtin-artifact)
VUNA_BUILTIN_ARTIFACT="$builtin/bin/vunac" sh scripts/gen-builtin.sh "$root"
echo "check-stage: $("$compiler/bin/vunac" --version 2>/dev/null || echo "$compiler") 检查 $root ..." >&2
VUNA_BASE="$root/packages/shared/base" \
  "$compiler/bin/vunac" check --lib --app .

#!/bin/sh
# 从 packages/core/lib/Core.vuna 生成编译器内嵌的 Core 源码模块。
#
# 用法: sh nix/tools/gen-core-source.sh [CORE_SRC [OUT]]
#   无参数：仓库内开发布局，写到 packages/vunac/lib/Vunac/CoreSource.vuna；
#   两个参数：显式路径（Nix 构建在拷贝后的源码树里调用）。
#
# 生成物入库（`checks.vuna-core-source` 校验它与 `Core.vuna` 同步）：Nix 派生在构建期
# 重建；devShell 也调用一次，让树内直接 `vuna check` / `vuna test` 可用。
set -eu

if [ "$#" -eq 2 ]; then
  src=$1
  out=$2
else
  cd "$(dirname "$0")/../.."
  src=${1:-packages/core/lib/Core.vuna}
  out=${2:-packages/vunac/lib/Vunac/CoreSource.vuna}
fi

mkdir -p "$(dirname "$out")"
{
  printf '%s\n' 'module Vunac.CoreSource where' ''
  printf '%s\n' '-- | 语言内建层 `Core` 的源码（构建期生成，不要手改）。'
  printf '%s\n' 'export coreSource : String'
  printf '%s' 'coreSource = """'
  sed -e 's/\\/\\\\/g' -e 's/"/\\"/g' "$src"
  printf '%s\n' '"""'
} > "$out"
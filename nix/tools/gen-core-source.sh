#!/bin/sh
# 从 packages/core/lib/Vuna/Core.vuna 生成编译器内嵌的 Vuna.Core 源码模块。
#
# 用法: sh nix/tools/gen-core-source.sh [CORE_SRC [OUT]]
#   无参数：仓库内开发布局，写到 packages/compiler/lib/Vuna/Compiler/CoreSource.vuna；
#   两个参数：显式路径（Nix 构建在拷贝后的源码树里调用）。
#
# 生成物不提交（见 .gitignore）：Nix 派生在构建期调用本脚本；devShell 也调用一次，
# 让树内直接 `vuna check` 可用。
set -eu

if [ "$#" -eq 2 ]; then
  src=$1
  out=$2
else
  cd "$(dirname "$0")/../.."
  src=${1:-packages/core/lib/Vuna/Core.vuna}
  out=${2:-packages/compiler/lib/Vuna/Compiler/CoreSource.vuna}
fi

mkdir -p "$(dirname "$out")"
{
  printf '%s\n' 'module Vuna.Compiler.CoreSource where' ''
  printf '%s\n' '-- | 语言内建层 `Vuna.Core` 的源码（构建期生成，不要手改）。'
  printf '%s\n' 'export coreSource : String'
  printf '%s\n' 'coreSource = """'
  sed 's/\\/\\\\/g' "$src"
  printf '%s\n' '"""'
} > "$out"
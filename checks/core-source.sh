#!/bin/sh
# checks.vuna-core-source：编译器内嵌的 Core 源码与 packages/core/lib/Core.vuna 同步。
#
# `packages/vunac/lib/Vunac/CoreSource.vuna` 是生成物，但它同时是**普通包源码**：
# 测试与工具会从工作树读取包内容，生成物必须存在且与真源一致（不依赖 nix 构建期生成）。
# 真源仍是 `packages/core/lib/Core.vuna`；本 check 只比较重新生成的结果。
set -eu

OUT=${1:?usage: core-source.sh OUT}
mkdir -p "$OUT"
sh nix/tools/gen-core-source.sh packages/core/lib/Core.vuna "$OUT/CoreSource.vuna"
diff -u packages/vunac/lib/Vunac/CoreSource.vuna "$OUT/CoreSource.vuna"

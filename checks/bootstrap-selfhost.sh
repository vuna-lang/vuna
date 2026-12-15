#!/bin/sh
# checks.bootstrap-selfhost：自举锚点 → stage1 → stage2 → stage3 的 fixed point。
#
# cwd 是已按 fileset 暂存的工作树；$1 是输出目录，$VUNA_BOOTSTRAP 是 `bootstrap.lock`
# 指向的发布编译器（由 Nix 注入）。
#
# 链与发布完全同一份实现（`scripts/release/bootstrap.sh`）：stage1 由锚点编译，stage2 由
# stage1 编译，stage3 由 stage2 编译；硬要求 `stage2 == stage3`（二进制）。`.s` 文件集只做
# 审计，二进制不一致时打印差异帮助定位。
# stage1 与 stage2 **可以**不同：改了 codegen 时旧锚点产出的 stage1 与新一代编译器产出的
# stage2 必然不同，自洽性看的是新编译器能不能重现自己（stage2 编译 stage3 == stage2）。
#
# 锚点能不能编译当前源码是这条链的前置：编译不过在这里直接失败。
set -eu

OUT=${1:?usage: bootstrap-selfhost.sh OUT}
: "${VUNA_BOOTSTRAP:?VUNA_BOOTSTRAP 未设置}"

export VUNA_BASE="$PWD/packages/shared/base"
export VUNA_IFACE_WRITE_OFF=1

VUNA_BUILD_VERSION=0.0.0-check+hcheck \
  VUNA_BUILD_KIND=local \
  sh scripts/release/bootstrap.sh "$OUT/bootstrap"

cat "$OUT/bootstrap/compiler/stage-hashes.txt"

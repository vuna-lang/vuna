#!/bin/sh
# checks.vuna-typecheck：用当前产品 CLI 类型检查自身源码（`vuna check --lib --app .`）。
# warning 与 error 同级把关：`--deny-warnings` 显示全部 `UN_` 告警并让退出码变 1。
#
# 由 vuna-dev checks 调用：cwd 是已暂存的工作树，
# $1 是输出目录，$VUNA 由 Nix 注入。
set -eu

OUT=${1:?usage: vuna-typecheck.sh OUT}
: "${VUNA:?VUNA 未设置}"

"$VUNA" check --lib --app --deny-warnings .
#!/bin/sh
# 仓库门禁：本地 = 当前源码编译器检查（stage0 构建 .#src-vuna）；PR = stage1 检查；
# 发版走 scripts/release/bootstrap.sh。
# BOOTSTRAP-TODO(0.1.0-alpha.22): alpha.21 锚点早于 #1449 的箭头动作表面——解析器不认识
# Base/Test 的复杂行尾 `->{ | ...}`，且 `() ->{r} a` 仍按普通函数检查而不是动作值；只改源码
# 语法不足以让 stage0 通过检查。本地门禁暂用 stage0 构建的 .#src-vuna 检查全仓，锚点升级后
# 恢复 stage0 `elab .`（见 TODO.md）。
# 用法: scripts/gate.sh local|pr
set -eu

mode=${1:-}
root=$(CDPATH='' cd -- "$(dirname "$0")/.." && pwd)
cd "$root"

case "$mode" in
  local)
    compiler=$(nix build --no-link --print-out-paths .#src-vuna)
    ;;
  pr)
    compiler=$(nix build --no-link --print-out-paths .#src-vuna-stage1)
    ;;
  *)
    echo "usage: scripts/gate.sh local|pr" >&2
    exit 2
    ;;
esac

exec sh scripts/ci/check-stage.sh "$compiler"

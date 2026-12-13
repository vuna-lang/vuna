#!/bin/sh
# checks.vuna-static 的一部分：产品 / 开发命令边界的结构守卫。
#
# `vuna-dev …` 是仓库专用独立命令，实现与命令表在独立包 `packages/dev`（二进制
# `vuna-dev`）。产品侧（`packages/cli` / `packages/toolchain`）不得 import 开发命名空间
# 的任何模块，也不把 `vuna-dev` 放进产品插件发现路径——边界已经是包边界。
#
# `vuna-gate` 是门禁执行器（plan / run），只读 git、`checks/` 与测试 inventory，
# 执行时用原始二进制；它不得 import 编译器内部或开发命名空间，也不声明这些依赖。
#
# 一次 `grep -rl` 找出违规文件，不逐文件起进程。
set -eu
export LC_ALL=C

cd "$(pwd)"

fail=0

report() {
  echo "product-boundary: $1" >&2
  fail=1
}

# 开发插件必须自成包，且有入口与命令表。
[ -f packages/dev/app/Main.vuna ] || report "missing packages/dev/app/Main.vuna"
[ -f packages/dev/lib/Vuna/Dev/Cli.vuna ] || report "missing packages/dev/lib/Vuna/Dev/Cli.vuna"
[ -f packages/dev/lib/Vuna/Dev/Commands.vuna ] || report "missing packages/dev/lib/Vuna/Dev/Commands.vuna"
[ -f packages/dev/lib/Vuna/Dev/Wiring.vuna ] || report "missing packages/dev/lib/Vuna/Dev/Wiring.vuna"

# 产品侧（入口 + 工具链）不得 import 开发命名空间。
for f in $(grep -rlE '^import Vuna\.Dev\.' --include='*.vuna' \
  packages/cli/lib packages/cli/app packages/toolchain/lib packages/toolkit-core/lib packages/toolkit-semantic/lib \
  packages/json/lib packages/fmt/lib packages/lint/lib packages/lsp/lib packages/repl/lib \
  2>/dev/null | sort); do
  report "$f imports a Vuna.Dev.* module (dev commands live in packages/dev)"
done

# 开发命令只登记在独立的 dev 命令表里。
if grep -q 'topCmd \["dev"\]\|subCmd \["dev"' packages/toolchain/lib/Vuna/Toolchain/Commands.vuna; then
  report "dev commands are declared in Vuna.Toolchain.Commands (product table) instead of Vuna.Dev.Commands"
fi
if ! grep -q 'topCmd' packages/dev/lib/Vuna/Dev/Commands.vuna; then
  report "Vuna.Dev.Commands must expose top-level commands for the standalone vuna-dev binary"
fi

# 门禁执行器必须自成包，且只依赖工具面公共层。
[ -f packages/gate/app/Main.vuna ] || report "missing packages/gate/app/Main.vuna"
[ -f packages/gate/lib/Vuna/Gate/Cli.vuna ] || report "missing packages/gate/lib/Vuna/Gate/Cli.vuna"
for f in $(grep -rlE '^import (Vuna\.Dev\.|Vunac\.(Driver|Elab|Lowering|Core|Native)\.)' --include='*.vuna' \
  packages/gate/lib packages/gate/app 2>/dev/null | sort); do
  report "$f imports compiler-internal or dev modules (gate runs raw binaries only)"
done
if grep -qE '^vunac-(driver|elab|lowering|core|native) *=' packages/gate/vuna.toml; then
  report "packages/gate/vuna.toml declares a compiler-internal dependency"
fi

[ "$fail" -eq 0 ] || exit 1
echo "product-boundary: ok"
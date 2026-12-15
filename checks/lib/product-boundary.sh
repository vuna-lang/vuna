#!/bin/sh
# checks.vuna-static 的一部分：产品 / 开发命令边界的结构守卫。
#
# `vuna-dev …` 是仓库专用独立命令，实现与命令表在独立包 `packages/tools/dev`（二进制
# `vuna-dev`）。产品侧（`packages/tools/cli` / `packages/tools/toolchain`）不得 import 开发命名空间
# 的任何模块，也不把 `vuna-dev` 放进产品插件发现路径——边界已经是包边界。
#
# `vuna-dev verify` 是门禁执行器；验证模块只读 git、`checks/` 与测试 inventory，
# 不得 import 当前编译器实现（`Vunac.{Driver,Elab,Lowering,Core,Native}`）。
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
[ -f packages/tools/dev/app/Main.vuna ] || report "missing packages/tools/dev/app/Main.vuna"
[ -f packages/tools/dev/lib/Vuna/Dev/Cli.vuna ] || report "missing packages/tools/dev/lib/Vuna/Dev/Cli.vuna"
[ -f packages/tools/dev/lib/Vuna/Dev/Commands.vuna ] || report "missing packages/tools/dev/lib/Vuna/Dev/Commands.vuna"
[ -f packages/tools/dev/lib/Vuna/Dev/Wiring.vuna ] || report "missing packages/tools/dev/lib/Vuna/Dev/Wiring.vuna"

# 产品侧（入口 + 工具链）不得 import 开发命名空间。
for f in $(grep -rlE '^import Vuna\.Dev\.' --include='*.vuna' \
  packages/tools/cli/lib packages/tools/cli/app packages/tools/toolchain/lib packages/tools/toolkit-core/lib packages/tools/toolkit-semantic/lib \
  packages/tools/json/lib packages/tools/fmt/lib packages/tools/lint/lib packages/tools/lsp/lib packages/tools/repl/lib \
  2>/dev/null | sort); do
  report "$f imports a Vuna.Dev.* module (dev commands live in packages/tools/dev)"
done

# 开发命令只登记在独立的 dev 命令表里。
if grep -q 'topCmd \["dev"\]\|subCmd \["dev"' packages/tools/toolchain/lib/Vuna/Toolchain/Commands.vuna; then
  report "dev commands are declared in Vuna.Toolchain.Commands (product table) instead of Vuna.Dev.Commands"
fi
if ! grep -q 'topCmd' packages/tools/dev/lib/Vuna/Dev/Commands.vuna; then
  report "Vuna.Dev.Commands must expose top-level commands for the standalone vuna-dev binary"
fi

# 验证模块不得依赖当前编译器实现：门禁用 bootstrap 锚点与外部二进制。
for f in $(grep -rlE '^import Vunac\.(Driver|Elab|Lowering|Core|Native)\.' --include='*.vuna' \
  packages/tools/dev/lib/Vuna/Dev/Verify 2>/dev/null | sort); do
  report "$f imports the current compiler implementation (verify must use the bootstrap anchor)"
done

[ "$fail" -eq 0 ] || exit 1
echo "product-boundary: ok"
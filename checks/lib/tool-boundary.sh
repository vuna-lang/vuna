#!/bin/sh
# checks.vuna-static 的一部分：工具层（fmt / lint / toolkit-*）与编译器内部的边界。
#
# fmt / lint / toolkit-core / toolkit-semantic 是轻量工具层：它们的生产闭包只应有
# frontend / loader / plugin-kit / base；工具需要的行为投影在 `Vunac.Tool.*`
# （`packages/vunac-tool-api`，唯一允许 import 驱动 / 精化的工具侧包）。
# 编译器驱动、精化、求值与 lowering 只服务编译器本身；工具需要的内建 Core 数据由
# 构建期生成的表面投影（`Vuna.Toolkit.CoreSurface`：导出表 + fixity）提供，不读完整 `ElabUnit`。
#
# `packages/dev` 是仓库专用调试工具（`ir dump` 直接用 lowering / IR），不在本守卫范围。
#
# 这里只做**直接** import / manifest 断言；传递闭包由各包 `[dependencies]` 与 Nix 派生保证。
set -eu
export LC_ALL=C

cd "$(pwd)"

fail=0

report() {
  echo "tool-boundary: $1" >&2
  fail=1
}

for f in $(grep -rlE '^(export )?import Vunac\.(Driver|Elab|Core|Lowering)\.' --include='*.vuna' \
  packages/toolkit-core/lib packages/toolkit-semantic/lib packages/fmt/lib packages/lint/lib \
  packages/test/app packages/toolchain/lib packages/repl/lib packages/cost/lib packages/lsp/lib \
  2>/dev/null | sort); do
  report "$f imports a compiler-internal module"
done

for manifest in packages/toolkit-core/vuna.toml packages/toolkit-semantic/vuna.toml packages/fmt/vuna.toml packages/lint/vuna.toml packages/test/vuna.toml packages/dev/vuna.toml packages/toolchain/vuna.toml \
  packages/repl/vuna.toml packages/cost/vuna.toml packages/lsp/vuna.toml; do
  [ -f "$manifest" ] || {
    report "missing $manifest"
    continue
  }
  if grep -qE '^vunac-(driver|elab) *=' "$manifest"; then
    report "$manifest declares a compiler-internal dependency"
  fi
done

[ "$fail" -eq 0 ] || exit 1
echo "tool-boundary: ok"

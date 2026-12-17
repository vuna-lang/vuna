#!/bin/sh
# 生成内建 `Core` 产物（`Vunac.Builtin.CoreState` + `Vuna.Toolkit.CoreSurface`）。
#
# 两份产物都是构建输出、不入库；工作树里的自检 / 工具面读的是这里写出的那一份。
# 生成器来自 flake 的 `src-vuna-builtin-artifact`（devShell 注入 `VUNA_BUILTIN_ARTIFACT`）。
#
# 用法: scripts/gen-builtin.sh [REPO]
#   缺省 REPO = `git rev-parse --show-toplevel`（失败时用 cwd）。
#   生成器不可用（不在 devShell）时只警告并返回 0：裸 checkout 的 `vuna check` 会自己报缺模块。
set -eu

repo=${1:-$(git rev-parse --show-toplevel 2>/dev/null || pwd)}
gen=${VUNA_BUILTIN_ARTIFACT:-}

[ -f "$repo/packages/shared/prelude/lib/Core.vuna" ] || exit 0
if [ -z "$gen" ] || [ ! -x "$gen" ]; then
  echo "gen-builtin: 跳过（VUNA_BUILTIN_ARTIFACT 未设置；在 nix develop .#check 里运行可生成）" >&2
  exit 0
fi

mkdir -p "$repo/packages/compiler/vunac-driver/lib/Vunac/Builtin" \
  "$repo/packages/tools/toolkit-core/lib/Vuna/Toolkit"
state=$(mktemp -d)
trap 'rm -rf "$state"' EXIT
if ! VUNA_ELAB_FULL=1 VUNA_PKG_STATE="$state" "$gen" \
  --pkg "$repo/packages/shared/prelude" \
  --out "$repo/packages/compiler/vunac-driver/lib/Vunac/Builtin/CoreState.vuna" \
  --surface-out "$repo/packages/tools/toolkit-core/lib/Vuna/Toolkit/CoreSurface.vuna" >/dev/null; then
  echo "gen-builtin: 生成内建 Core 产物失败（自检可能报缺模块）" >&2
fi

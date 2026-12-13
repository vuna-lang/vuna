#!/bin/sh
# checks.vuna-static 的一部分：包区域（`packages/<region>/<pkg>`）的依赖方向。
#
#   shared   → 只依赖 shared
#   compiler → 依赖 shared / compiler
#   tools    → 依赖 shared / tools
#
# 区域是**目录事实**：新包放进哪个区域，规则自动适用，不维护包清单。
# 两个有意的例外（仍是 tools 区的包）：
#   * `vunac-tool-api` 是工具侧唯一的编译器投影（`Vunac.Tool.*`），必须依赖 driver / elab；
#   * `dev` 是仓库专用调试工具（`ir dump` 直接用 lowering / native / IR）。
# `[test-dependencies]` 是夹具边（`vuna-test` 等），不参与区域方向。
#
# 源码面：`packages/tools` 下只许 import `Vunac.Tool.*` 投影，不许直接 import
# `Vunac.{Driver,Elab,Core,Lowering,Native}.*`（上面两个例外包除外）。
set -eu
export LC_ALL=C

cd "$(pwd)"

fail=0

report() {
  echo "tool-boundary: $1" >&2
  fail=1
}

regions="shared compiler tools"

for region in $regions; do
  [ -d "packages/$region" ] || report "缺少区域目录 packages/$region"
done

# 1) 每个成员都必须在已知区域下（`packages/<region>/<pkg>/vuna.toml`）。
for manifest in packages/*/vuna.toml; do
  [ -f "$manifest" ] || continue
  report "包不在 packages/<shared|compiler|tools>/<pkg> 下：$manifest"
done

# 2) 区域依赖方向。
for manifest in packages/*/*/vuna.toml; do
  region=$(printf '%s\n' "$manifest" | cut -d/ -f2)
  case " $regions " in
    *" $region "*) ;;
    *)
      report "未知区域：$manifest"
      continue
      ;;
  esac
  deps=$(awk '/^\[/ { section = $0; next } /\.\.\/\.\.\// && section !~ /test-dependencies/ { print }' "$manifest")
  dep_regions=$(printf '%s\n' "$deps" | sed -n 's#.*\.\./\.\./\([a-z]*\)/.*#\1#p')
  for dep_region in $dep_regions; do
    case "$region:$dep_region" in
      shared:shared | compiler:shared | compiler:compiler | tools:shared | tools:tools) ;;
      tools:compiler)
        case "$manifest" in
          packages/tools/vunac-tool-api/vuna.toml | packages/tools/dev/vuna.toml) ;;
          *) report "$manifest 依赖 compiler 区的包（tools 只能依赖 shared / tools）" ;;
        esac
        ;;
      *) report "$manifest 依赖 $dep_region 区的包（$region 的区域方向不允许）" ;;
    esac
  done
done

# 3) tools 的源码面：编译器内部只经 `Vunac.Tool.*`（`tests/` 是自带 manifest 的夹具，不扫）。
for f in $(grep -rlE '^(export )?import Vunac\.(Driver|Elab|Core|Lowering|Native)\.' --include='*.vuna' packages/tools/*/lib packages/tools/*/app 2>/dev/null | sort); do
  case "$f" in
    packages/tools/vunac-tool-api/* | packages/tools/dev/*) ;;
    *) report "$f imports a compiler-internal module" ;;
  esac
done

[ "$fail" -eq 0 ] || exit 1
echo "tool-boundary: ok"

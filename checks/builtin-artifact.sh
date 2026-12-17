#!/bin/sh
# checks.vuna-builtin-artifact：内建 Core 产物生成器的可重复性与载荷卫生。
#
# 一份完整精化接口（`CoreState`，编译器用）与一份工具侧表面投影（`CoreSurface`：导出表 + fixity）
# 都是构建输出（不入库），真源是 `packages/shared/prelude/lib/Core.vuna`。这里验证两次独立生成
# 逐字节一致、载荷不含构建路径；编码 / 解码的 roundtrip 由生成器自己完成。
set -eu

OUT=${1:?usage: builtin-artifact.sh OUT}
: "${VUNA_BUILTIN_ARTIFACT:?VUNA_BUILTIN_ARTIFACT 未设置}"
mkdir -p "$OUT"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

fail() {
  echo "builtin-artifact: $1" >&2
  exit 1
}

gen() {
  VUNA_ELAB_FULL=1 VUNA_PKG_STATE="$TMP/state-$1" "$VUNA_BUILTIN_ARTIFACT" \
    --pkg packages/shared/prelude \
    --out "$TMP/CoreState-$1.vuna" \
    --surface-out "$TMP/CoreSurface-$1.vuna" >/dev/null
}

gen a
gen b
cmp "$TMP/CoreState-a.vuna" "$TMP/CoreState-b.vuna" || fail "两次生成的 CoreState 不一致"
cmp "$TMP/CoreSurface-a.vuna" "$TMP/CoreSurface-b.vuna" || fail "两次生成的 CoreSurface 不一致"

core_state=packages/compiler/vunac-driver/lib/Vunac/Builtin/CoreState.vuna
core_surface=packages/tools/toolkit-core/lib/Vuna/Toolkit/CoreSurface.vuna
[ -f "$core_state" ] || fail "缺少 $core_state（进入 devShell / 运行 pre-commit，或 nix run .#src-vuna-builtin-artifact -- --pkg packages/shared/prelude --out $core_state --surface-out $core_surface）"
[ -f "$core_surface" ] || fail "缺少 $core_surface（进入 devShell / 运行 pre-commit，或 nix run .#src-vuna-builtin-artifact -- --pkg packages/shared/prelude --out $core_state --surface-out $core_surface）"
cmp "$core_state" "$TMP/CoreState-a.vuna" || fail "$core_state 与生成器输出不一致"
cmp "$core_surface" "$TMP/CoreSurface-a.vuna" || fail "$core_surface 与生成器输出不一致"

grep -q '^coreStatePayload = """' "$TMP/CoreState-a.vuna" || fail "缺少 coreStatePayload"
grep -q '^coreExports =' "$TMP/CoreSurface-a.vuna" || fail "缺少 coreExports"
grep -q '^coreFixities =' "$TMP/CoreSurface-a.vuna" || fail "缺少 coreFixities"
# 载荷 / 投影里不能有构建根 / 绝对路径；逻辑名（`@builtin/Core.vuna`）是允许的。
payload=$(sed -n '/^coreStatePayload = """/,$p' "$TMP/CoreState-a.vuna")
case "$payload" in
  *'/nix/store'* | *'/build/'* | *'packages/shared/prelude'* | *'packages/compiler/vunac'*)
    fail "CoreState payload contains a build path"
    ;;
esac
surface_text=$(sed -n '/^coreExports =/,$p' "$TMP/CoreSurface-a.vuna")
case "$surface_text" in
  *'/nix/store'* | *'/build/'* | *'packages/shared/prelude'* | *'packages/compiler/vunac'*)
    fail "CoreSurface contains a build path"
    ;;
esac

echo "builtin-artifact: ok"

#!/bin/sh
# checks.vuna-builtin-artifact：Core 精化产物生成器的可重复性与载荷卫生。
#
# 产物 `packages/vunac-driver/lib/Vunac/Builtin/CoreState.vuna` 是构建输出（不入库），
# 真源是 `packages/core/lib/Core.vuna`。这里验证两次独立生成逐字节一致、载荷不含构建
# 路径；编码 / 解码的 roundtrip 由生成器自己完成。
set -eu

OUT=${1:?usage: builtin-artifact.sh OUT}
: "${VUNA_BUILTIN_ARTIFACT:?VUNA_BUILTIN_ARTIFACT 未设置}"
mkdir -p "$OUT"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

fail() { echo "builtin-artifact: $1" >&2; exit 1; }

gen() {
  VUNA_ELAB_FULL=1 VUNA_PKG_STATE="$TMP/state-$1" "$VUNA_BUILTIN_ARTIFACT" \
    --pkg packages/core --out "$TMP/CoreState-$1.vuna" >/dev/null
}

gen a
gen b
cmp "$TMP/CoreState-a.vuna" "$TMP/CoreState-b.vuna" || fail "两次生成不一致"

worktree=packages/vunac-driver/lib/Vunac/Builtin/CoreState.vuna
[ -f "$worktree" ] || fail "缺少 $worktree（进入 devShell / 运行 pre-commit，或 nix run .#vuna-builtin-artifact -- --pkg packages/core --out $worktree）"
cmp "$worktree" "$TMP/CoreState-a.vuna" || fail "$worktree 与生成器输出不一致"

grep -q '^coreStatePayload = """' "$TMP/CoreState-a.vuna" || fail "缺少 coreStatePayload"
# 载荷里不能有构建根 / 绝对路径；逻辑名（`@builtin/Core.vuna`）是允许的。
payload=$(sed -n '/^coreStatePayload = """/,$p' "$TMP/CoreState-a.vuna")
case "$payload" in
  *'/nix/store'* | *'/build/'* | *'packages/core'* | *'packages/vunac'*)
    fail "payload contains a build path" ;;
esac

echo "builtin-artifact: ok"

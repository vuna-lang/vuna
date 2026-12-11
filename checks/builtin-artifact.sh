#!/bin/sh
# checks.vuna-builtin-artifact：内嵌 Core 产物与 packages/core 同步、无构建路径、可 roundtrip。
#
# 生成物 `packages/vunac-driver/lib/Vunac/Builtin/CoreState.vuna` 是普通包源码（测试 / 工具从工作树
# 读取包内容），必须入库；真源是 `packages/core/lib/Core.vuna`。生成器末尾已经做了
# 编码 / 解码逐字节比对，这里补「与树里一致」与「载荷不含构建路径」两项。
set -eu

OUT=${1:?usage: builtin-artifact.sh OUT}
mkdir -p "$OUT"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

VUNA_PKG_STATE="$TMP/state" "$VUNA_BUILTIN_ARTIFACT" \
  --pkg packages/core \
  --out "$TMP/CoreState.vuna" >/dev/null

GEN=packages/vunac-driver/lib/Vunac/Builtin/CoreState.vuna
diff -u "$GEN" "$TMP/CoreState.vuna"

# 载荷里不能有构建根 / 绝对路径；逻辑名（`@builtin/Core.vuna`）是允许的。
fail() { echo "builtin-artifact: $1" >&2; exit 1; }
payload=$(sed -n '/^coreStatePayload = """/,$p' "$GEN")
case "$payload" in
  *'/nix/store'* | *'/build/'* | *'packages/core'* | *'packages/vunac'*)
    fail "payload contains a build path" ;;
esac

echo "builtin-artifact: ok"

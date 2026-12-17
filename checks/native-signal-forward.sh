#!/bin/sh
# checks.vuna-native-signal-forward：路由层 `vuna` 被 TERM 时把信号转发给插件子进程。
#
# 用**源码当前 codegen**（`VUNA_ALT_NATIVE` = native 编译器）编译 `packages/tools/cli`，再跑
# `packages/tools/cli/tests/cases/plugin-kill/smoke.sh`：锚点的运行期要等下一次发布 / pin
# 才带上转发器，`114_plugin_timeout` 走的是锚点编译的 `$VUNA`，源码回归必须看当前产物。
set -eu

OUT=${1:?usage: vuna-native-signal-forward.sh OUT}
: "${VUNA_ALT_NATIVE:?VUNA_ALT_NATIVE 未设置（自举出的 native 编译器）}"
: "${VUNA_DEV:?VUNA_DEV 未设置}"

PACK="$OUT/pack"
mkdir -p "$PACK"

"$VUNA_ALT_NATIVE" pack --target native --out "$PACK" packages/tools/cli >"$OUT/pack.log" 2>&1 || {
  cat "$OUT/pack.log" >&2
  echo "vuna-native-signal-forward: 路由层构建失败" >&2
  exit 1
}

ROUTER="$PACK/bin/vuna"
[ -x "$ROUTER" ] || {
  echo "vuna-native-signal-forward: 没有产物 $ROUTER" >&2
  exit 1
}

sh packages/tools/cli/tests/cases/plugin-kill/smoke.sh "$ROUTER"

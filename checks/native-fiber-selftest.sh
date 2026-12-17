#!/bin/sh
# checks.vuna-native-fiber-selftest：栈切换 + 挂起 fiber 的 GC 根 + 槽复用。
#
# `VUNA_NATIVE_FIBER_SELFTEST=1` 时运行时在线程块初始化后跑：
#   * 两个 fiber 来回切换 100000 次，堆指针增量必须为 0；
#   * 两个挂起段各持有一个只被自己栈引用的对象，主栈 `gc_collect` 后哨兵都在；
#   * `fiber_free` 后 `fiber_new` 复用同一槽；
#   * 100000 轮 perform/resume（子 fiber ↔ handler 栈，累加器 + 堆增量）；
#   * handler 帧链：两个嵌套帧（不同 opH 代码指针），perform 按 key 命中并切栈；
#   * 堆 handler 帧：`d_handle`/`d_perform`/`d_resume` 用真实闭包 + `rt_apply`，
#     opH 内强制 `gc_collect`（帧/闭包/挂起栈都是根），结果 105、perform 期间堆增量 0。
# 自检失败以 exit 1 结束，成功时在 `main` 之前 `exit 0`（因此 stdout 为空）。
# 负控制（跳过段表扫描）已单独验证过会失败。
#
# 由 vuna-dev checks 调用：cwd 是已暂存的工作树，$1 是输出目录。
set -eu

export LC_ALL=C

OUT=${1:?usage: vuna-native-fiber-selftest.sh OUT}
: "${VUNAC:?VUNAC 未设置}"

WORK="$OUT/work"
mkdir -p "$WORK/apps"
printf '[package]\nname = "fiber-selftest"\n\n[dependencies]\nvuna-base = "%s/packages/shared/base"\n' \
  "$(pwd)" >"$WORK/vuna.toml"
cat >"$WORK/apps/Main.vuna" <<'EOF'
main : Int
main = strLength (strFromInt 42)
EOF

PACK="$OUT/pack"
if ! "$VUNAC" pack --target native --out "$PACK" "$WORK" >"$OUT/pack.log" 2>&1; then
  cat "$OUT/pack.log" >&2
  echo "native-fiber-selftest: 构建失败" >&2
  exit 1
fi
PROG="$PACK/bin/fiber-selftest"
[ -x "$PROG" ] || {
  echo "native-fiber-selftest: 没有产物 $PROG" >&2
  exit 1
}

plain=$("$PROG")
if [ "$plain" != "2" ]; then
  echo "native-fiber-selftest: 普通运行输出异常：$plain" >&2
  exit 1
fi

if ! out=$(VUNA_NATIVE_FIBER_SELFTEST=1 "$PROG"); then
  echo "native-fiber-selftest: 栈切换 / GC 根自检失败" >&2
  exit 1
fi
if [ -n "$out" ]; then
  echo "native-fiber-selftest: 自检没有在 main 之前退出：$out" >&2
  exit 1
fi

echo "native-fiber-selftest: ok"

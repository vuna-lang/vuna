#!/bin/sh
# checks.vuna-native-ir-stability：native 编译器对同一输入反复编排，产出的 IR payload
# 必须逐字节稳定（#296 的回归探针）。
#
# 缺陷的形状：native 自己编排时把某个活值留在寄存器里、而 GC 只认栈上的根，那个对象在
# 年轻代回收里被当成死块复用，payload 里一个整数字节就变了（下游插件报
# `invalid IR payload`）。它只在特定的分配形状下复现，所以探针必须踩同一条路径：
#
#   * 走 `backend-check --scope parity`（与门禁同一条命令，含 `compile` + `cc`；
#     单独 `compile` 一次不足以复现）；
#   * **共享 `VUNA_PKG_STATE`**：每轮独立空状态时每轮都走完整冷路径，
#     分配形状一致，失败率会掉到 0；共享时第 2 轮起走缓存，形状才和真实构建一样；
#   * 每轮的输出目录名长度递增（payload 里嵌源码与输出路径，长度会改变字符串分配）。
#
# 判定：每轮都必须成功，且归一化路径后的 payload 摘要只有一种。
#
# 用法：sh checks/native-ir-stability.sh OUT
# env：VUNA_ALT_NATIVE（被测的 native 编译器）、VUNA_CHECK_IR_STABILITY_RUNS（默认 24）、
#       VUNA_IR_STABILITY_GC_MIN_BYTES（默认 1 MiB，即缺省）、VUNA_CHECK_IR_STABILITY_FIXTURE
set -eu

OUT=${1:?usage: native-ir-stability.sh OUT}
: "${VUNA_ALT_NATIVE:?VUNA_ALT_NATIVE 未设置}"
RUNS=${VUNA_CHECK_IR_STABILITY_RUNS:-24}
GC_MIN=${VUNA_IR_STABILITY_GC_MIN_BYTES:-1048576}
FIXTURE=${VUNA_CHECK_IR_STABILITY_FIXTURE:-36_eff_pure_entry}
repo=$(pwd)
while [ ! -f "$repo/checks/ledger/costs.baseline" ]; do
  if [ "$repo" = / ]; then
    echo "native-ir-stability: 找不到 checks/ledger/costs.baseline（请在仓库根运行）" >&2
    exit 2
  fi
  repo=$(dirname "$repo")
done

mkdir -p "$OUT"
work=$(mktemp -d "${TMPDIR:-/tmp}/vuna-ir-stability.XXXXXX")
trap 'rm -rf "$work"' EXIT INT TERM

export VUNA_PKG_STATE="$work/state"
# 过渡期双写：`VUNA_NATIVE_GC_MIN_BYTES` 是新名，旧名随锚点前进删除。
export VUNA_NATIVE_GC_MIN_BYTES="$GC_MIN"
export VUNA_NATIVE_GC_MIN="$GC_MIN"
export VUNA_KEEP_PLUGIN_IR=1
mkdir -p "$VUNA_PKG_STATE" "$work/out"

shas=""
i=1
failed=0
while [ "$i" -le "$RUNS" ]; do
  # 目录名长度逐轮递增（1, 2, 3… 个字符），让源码/输出路径的长度每轮都不同。
  pad=$(printf '%*s' "$i" '' | tr ' ' 'o')
  out="$work/out/run-$pad"
  log="$work/log-$i"
  rc=0
  VUNA_ALT_NATIVE="$VUNA_ALT_NATIVE" VUNA_PKG_STATE="$VUNA_PKG_STATE" \
    bash "$repo/checks/lib/backend-check.sh" --compiler native --scope parity \
    --target native --filter "$FIXTURE" --keep >"$log" 2>&1 || rc=$?
  kept=$(sed -n 's/^backend-check: work dir kept at //p' "$log" | tail -1)
  payload=""
  if [ -n "$kept" ] && [ -f "$kept/parity/$FIXTURE-native/n/.vuna-ir-native" ]; then
    payload="$kept/parity/$FIXTURE-native/n/.vuna-ir-native"
  fi
  if [ "$rc" != 0 ] || [ -z "$payload" ]; then
    shas="$shas<fail-$i>
"
    failed=$((failed + 1))
  else
    # 归一化：把本轮的工作目录（含源码与输出路径）替换成标记，再取摘要。
    norm=$(sed "s|$kept|@WORK|g" "$payload" | sha256sum | cut -d' ' -f1)
    shas="$shas$norm
"
  fi
  rm -rf "$kept"
  i=$((i + 1))
done

distinct=$(printf '%s' "$shas" | sort -u | wc -l)
printf 'native-ir-stability: runs=%s gc_min=%s distinct=%s failed=%s\n' "$RUNS" "$GC_MIN" "$distinct" "$failed"
printf '%s' "$shas" | sort | uniq -c | sed 's/^/  /' >"$OUT/shas"

if [ "$distinct" != 1 ] || [ "$failed" != 0 ]; then
  echo "check: native 对同一输入产出的 IR payload 不稳定（distinct=$distinct, failed=$failed）" >&2
  echo "  fixture: $FIXTURE" >&2
  for i in $(seq 1 "$RUNS"); do
    if [ -f "$work/log-$i" ] && grep -qE "invalid IR payload|FAIL" "$work/log-$i"; then
      echo "  首次失败（第 $i 轮）：" >&2
      sed -n '1,10p' "$work/log-$i" >&2
      break
    fi
  done
  exit 1
fi
touch "$OUT/ok"

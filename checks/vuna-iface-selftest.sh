#!/bin/sh
# checks.vuna-iface-selftest：接口载荷必须能重算出记录里的 `miIfaceHash`。
#
# 不变式：`miIfaceHash == hashOfIface` 对该模块载荷的结果。载荷里任何字段（含依赖表）
# 被改写而哈希没跟着变，都会让依赖方按过期接口复用——这类漂移不会报错，只会让增量
# 编译产出错的结果，所以在写侧把它变成会红的事实。
#
# 判据（`VUNA_IFACE_SELFTEST=1` 打开写侧自证）：
#   * check 退出码 0（自证失败时写侧跳过写并留 `iface-selftest=skip-write`）；
#   * stderr 不出现 `iface-hash-mismatch`。
# 每个包用同一个空对象库：第二个包会复用第一个包的接口，顺带覆盖「读回再重算」的路径。
set -eu

OUT=${1:?usage: vuna-iface-selftest.sh OUT}
: "${VUNAC:?VUNAC 未设置}"

work=$(mktemp -d "$OUT/iface-selftest.XXXXXX")
export VUNA_PKG_STATE="$work/store"
export TMPDIR="$work/tmp"
mkdir -p "$TMPDIR"

for pkg in packages/shared/base packages/compiler/vunac-driver; do
  if ! VUNA_IFACE_SELFTEST=1 VUNA_LOG=debug "$VUNAC" check "$pkg" \
    >"$work/out" 2>"$work/err"; then
    echo "iface-selftest: check $pkg 失败（自证失败时写侧不写接口）" >&2
    tail -n 40 "$work/out" "$work/err" >&2
    exit 1
  fi

  if grep -q 'iface-hash-mismatch' "$work/err"; then
    echo "iface-selftest: $pkg 的载荷与记录哈希漂移：" >&2
    grep 'iface-hash-mismatch' "$work/err" >&2
    exit 1
  fi
done

# 负向控制：强制重算哈希错位，门禁必须报 mismatch 并跳过写回；否则上面的「没有
# mismatch」只是因为自证根本没跑。
ctrl="$work/control"
export VUNA_PKG_STATE="$ctrl/store"
export TMPDIR="$ctrl/tmp"
mkdir -p "$TMPDIR"
if ! VUNA_IFACE_SELFTEST=1 VUNA_IFACE_SELFTEST_BREAK=1 VUNA_LOG=debug \
  "$VUNAC" check packages/shared/base >"$ctrl/out" 2>"$ctrl/err"; then
  echo "iface-selftest: 负向控制没有正常退出（自证失败应只跳过写回）" >&2
  tail -n 40 "$ctrl/out" "$ctrl/err" >&2
  exit 1
fi
grep -q 'iface-hash-mismatch' "$ctrl/err" ||
  { echo "iface-selftest: 负向控制没有报出 iface-hash-mismatch" >&2; exit 1; }
grep -q 'iface-selftest=skip-write' "$ctrl/err" ||
  { echo "iface-selftest: 负向控制没有跳过写回（iface-selftest=skip-write）" >&2; exit 1; }

echo "iface-selftest: ok（base + compiler 的载荷都能重算出记录哈希；负向控制会红）" >&2
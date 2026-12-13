#!/bin/sh
# checks.vuna-cost-recompute：类别 1 表条目的源码重算 ratchet。
#
# 类别 1 必须 exact；类别 2 必须带闭合 assumption。任一回归、缺失或新增未分类条目
# 都失败。`--self-test` 把 `List.length` 的基线降级成 `looser`，要求门禁失败。
set -eu

export LC_ALL=C

OUT=${1:?usage: vuna-cost-recompute.sh OUT [--self-test]}
SELF_TEST=0
if [ "${2:-}" = "--self-test" ]; then
  SELF_TEST=1
fi
: "${VUNA_COST:?VUNA_COST 未设置}"

BASELINE=checks/data/cost-recompute-baseline.txt
mkdir -p "$OUT"

fail() {
  echo "vuna-cost-recompute: $*" >&2
  exit 1
}

[ -f "$BASELINE" ] || fail "missing baseline: $BASELINE"

status=0
"$VUNA_COST" cost recompute --check "$BASELINE" . >"$OUT/recompute.txt" 2>&1 || status=$?
cat "$OUT/recompute.txt" >&2
if [ "$status" -ne 0 ]; then
  fail "category 1 recompute regressed (see $OUT/recompute.txt)"
fi

if [ "$SELF_TEST" = "1" ]; then
  tmp="$OUT/baseline-self-test.txt"
  cp "$BASELINE" "$tmp"
  printf 'Base.Data.List.__missing__\texact\tO(1)\tO(1)\t-\n' >>"$tmp"
  if "$VUNA_COST" cost recompute --check "$tmp" . >"$OUT/self-test.txt" 2>&1; then
    fail "self-test: baseline-only missing key was not detected"
  fi
  echo "vuna-cost-recompute: self-test ok (missing key detected)" >>"$OUT/self-test.txt"
fi

echo "vuna-cost-recompute: ok"

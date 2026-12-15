#!/bin/sh
# checks.vuna-cost-audit（vuna-cost-recompute）：类别 1 表条目的源码重算 ratchet。
#
# 类别 1 必须 exact；类别 2 必须带闭合 assumption。任一回归、缺失或新增未分类条目
# 都失败。`--self-test` 把 `List.length` 的基线降级成 `looser`，要求门禁失败。
set -eu

export LC_ALL=C

OUT=${1:?usage: checks/lib/cost-recompute.sh OUT [--self-test]}
SELF_TEST=0
if [ "${2:-}" = "--self-test" ]; then
  SELF_TEST=1
fi
: "${VUNA_COST:?VUNA_COST 未设置}"

BASELINE=checks/data/cost-recompute-baseline.txt
TAB=$(printf '\t')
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

  # 反方向：基线把一条 measured 记成 exact，实际重算降级成 measured 时必须红。
  downgraded="$OUT/baseline-downgrade.txt"
  awk -F "$TAB" -v OFS="$TAB" '$1 == "Base.Container.HashMap.insert" { $2 = "exact" } { print }' "$BASELINE" >"$downgraded"
  downgraded_tag=$(awk -F "$TAB" '$1 == "Base.Container.HashMap.insert" { print $2 }' "$downgraded")
  if [ "$downgraded_tag" != "exact" ]; then
    fail "self-test: could not downgrade HashMap.insert to exact"
  fi
  if "$VUNA_COST" cost recompute --check "$downgraded" . >"$OUT/self-test-downgrade.txt" 2>&1; then
    fail "self-test: class downgrade to measured was not detected"
  fi
  grep -q 'Base.Container.HashMap.insert: regressed to measured' "$OUT/self-test-downgrade.txt" ||
    fail "self-test: downgrade failure did not mention the regressed key"
  echo "vuna-cost-recompute: self-test ok (class downgrade detected)" >>"$OUT/self-test.txt"
fi

echo "vuna-cost-recompute: ok"

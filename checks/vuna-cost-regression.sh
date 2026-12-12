#!/bin/sh
# checks.vuna-cost-regression：类别 1 定义代价的差分基线。
#
# 基线是 `vuna cost analyze --format jsonl` 的输出（逐定义、按 `module.def` 排序）。
# 默认模式只跑 `vuna cost check`：界变差（含 concrete → ⊤）、基线漂移（新增/删除定义）
# 或分析预算耗尽都会失败。`--write` 重新生成基线；`--self-test` 用夹具验证门禁本身。
#
# 夹具覆盖三种判定：
#   * 常数 → 线性：报 COST_INCREASE，且带最贵路径；
#   * 二次 → n log n：更好，不报；
#   * 具体界 → ⊤ / fuel 耗尽：分别报 COST_INCREASE 与 COST_FUEL_CAP。
set -eu

export LC_ALL=C

OUT=${1:?usage: vuna-cost-regression.sh OUT [--write|--self-test]}
MODE=${2:-}
: "${VUNA:?VUNA 未设置}"

BASE=checks/data/vuna-cost-baseline.jsonl
SCOPE="packages/base/lib packages/obs/lib"
SELF=checks/fixtures/vuna-cost-regression

if [ -z "${VUNA_EXEC_PATH:-}" ]; then
  VUNA_EXEC_PATH=$(CDPATH= cd -- "$(dirname "$VUNA")" && pwd)
  export VUNA_EXEC_PATH
fi

mkdir -p "$OUT"

fail() {
  echo "vuna-cost-regression: $*" >&2
  exit 1
}

analyze_to() {
  "$VUNA" cost analyze --format jsonl $SCOPE > "$1"
}

write_baseline() {
  analyze_to "$OUT/baseline.jsonl"
  mv "$OUT/baseline.jsonl" "$BASE"
  echo "vuna-cost-regression: baseline updated"
}

check_real() {
  status=0
  "$VUNA" cost check --baseline "$BASE" --format text $SCOPE > "$OUT/check.txt" 2>&1 || status=$?
  if [ "$status" -ne 0 ]; then
    cat "$OUT/check.txt" >&2
    fail "代价回归或基线漂移（更新基线用 --write，需与改动同提交）"
  fi
}

check_fixture() {
  # $1 基线，$2 源码根，$3 期望退出码，$4 输出文件
  status=0
  "$VUNA" cost check --baseline "$1" --format json "$2" > "$4" 2> "$4.err" || status=$?
  if [ "$status" -ne "$3" ]; then
    cat "$4.err" >&2
    fail "fixture $2: expected exit $3, got $status"
  fi
}

self_test() {
  mkdir -p "$OUT/self"

  check_fixture "$SELF/baseline-good.jsonl" "$SELF/linear" 1 "$OUT/self/linear.json"
  jq -e '.findings | any(.kind == "COST_INCREASE")' "$OUT/self/linear.json" >/dev/null ||
    fail "linear regression not reported as COST_INCREASE"
  jq -e '.findings | any(.kind == "COST_INCREASE" and .witness != null)' "$OUT/self/linear.json" >/dev/null ||
    fail "linear regression has no witness"

  check_fixture "$SELF/baseline-quadratic.jsonl" "$SELF/nlog" 0 "$OUT/self/nlog.json"
  jq -e '.findings | length == 0' "$OUT/self/nlog.json" >/dev/null ||
    fail "n^2 -> n log n was reported"

  check_fixture "$SELF/baseline-good.jsonl" "$SELF/top" 1 "$OUT/self/top.json"
  jq -e '.findings | any(.kind == "COST_INCREASE" and .new == "O(top)")' "$OUT/self/top.json" >/dev/null ||
    fail "concrete -> top was not reported as COST_INCREASE"

  check_fixture "$SELF/baseline-good.jsonl" "$SELF/fuel" 1 "$OUT/self/fuel.json"
  jq -e '.findings | any(.kind == "COST_FUEL_CAP")' "$OUT/self/fuel.json" >/dev/null ||
    fail "fuel exhaustion was not reported as COST_FUEL_CAP"

  "$VUNA" cost analyze --format jsonl "$SELF/good" > "$OUT/self/a.jsonl"
  "$VUNA" cost analyze --format jsonl "$SELF/good" > "$OUT/self/b.jsonl"
  cmp -s "$OUT/self/a.jsonl" "$OUT/self/b.jsonl" ||
    fail "two analyses of the same tree are not byte-identical"

  echo "vuna-cost-regression: self-test ok"
}

case "$MODE" in
  --write)
    write_baseline
    ;;
  --self-test)
    self_test
    ;;
  "")
    check_real
    echo "vuna-cost-regression: ok"
    ;;
  *)
    fail "unknown mode: $MODE"
    ;;
esac
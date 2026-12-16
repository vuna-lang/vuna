#!/bin/sh
# checks.vuna-cost-regression：类别 1 定义代价的跨版本差分。
#
# 参照是「上一版发布」的读数 `cost-baseline.jsonl`（`vuna cost analyze --format jsonl` 的输出，
# 逐定义、按 `module.def` 排序）；本版读数每次都重新产出到 `$OUT`，由发布流水线挂成资产。
# 判定只看**共同定义上的界变差**（含 concrete → ⊤、fuel 耗尽）：定义集合的漂移
# （新增 `missing` / 删除 `stale`）是跨版本对比的正常现象，只报告。
#
# `$VUNA_ACCEPT`（逗号分隔的 glob）按 `module.def` / `pkg:module.def` 接受某条回归；
# 接受记录由发布流水线写进当版读数。`--self-test` 用夹具验证门禁本身。
#
# 夹具覆盖三种判定：
#   * 常数 → 线性：报 COST_INCREASE，且带最贵路径；
#   * 二次 → n log n：更好，不报；
#   * 具体界 → ⊤ / fuel 耗尽：分别报 COST_INCREASE 与 COST_FUEL_CAP。
set -eu

export LC_ALL=C

OUT=${1:?usage: vuna-cost-regression.sh OUT [--self-test]}
MODE=${2:-}
: "${VUNA_COST:?VUNA_COST 未设置}"

SCOPE=${VUNA_COST_SCOPE:-"packages/shared/base/lib packages/tools/obs/lib"}
SELF=checks/fixtures/vuna-cost-regression

: "${VUNA_EXEC_PATH:?VUNA_EXEC_PATH 未设置（后端插件目录）}"

mkdir -p "$OUT"

# 读数基线解析（上一版发布 / 本机录制 / 入库快照）。
. "$(dirname "$0")/../bench/lib/readings.sh"
READINGS_REPO=$(cd "$(dirname "$0")/.." && pwd)

fail() {
  echo "vuna-cost-regression: $*" >&2
  exit 1
}

analyze_to() {
  "$VUNA_COST" cost analyze --format jsonl $SCOPE > "$1"
}

# cost_accepted <module.def> <pkg> → 0 表示 $VUNA_ACCEPT 接受了这一条。
cost_accepted() {
  [ -n "${VUNA_ACCEPT:-}" ] || return 1
  _ca_ifs=$IFS
  IFS=', '
  for _ca_pat in $VUNA_ACCEPT; do
    [ -n "$_ca_pat" ] || continue
    for _ca_cand in "$1" "$2:$1"; do
      case $_ca_cand in
        $_ca_pat)
          IFS=$_ca_ifs
          return 0
          ;;
      esac
    done
  done
  IFS=$_ca_ifs
  return 1
}

check_real() {
  # 本版读数：无论有没有参照都产出，发布流水线把它挂成当版资产。
  analyze_to "$OUT/cost-baseline.jsonl"

  if resolve_reading cost-baseline.jsonl; then base=$READINGS_PATH; else base=""; fi
  source=${READINGS_SOURCE:-}
  if [ -z "$base" ]; then
    echo "baseline: none（没有发布读数 / 本机录制 / 入库快照）" >&2
    echo "PERF-CHECK-NO-BASELINE（只报告本版读数；建参照用 bench/record.sh 或 scripts/release/readings.sh fetch）" >&2
    echo "vuna-cost-regression: ok（no-baseline）"
    return 0
  fi
  echo "baseline: $base（$(readings_note_source "$source")）" >&2

  status=0
  "$VUNA_COST" cost check --baseline "$base" --format json $SCOPE > "$OUT/cost-check.json" 2>"$OUT/cost-check.err" || status=$?
  if [ ! -s "$OUT/cost-check.json" ] || ! jq -e . "$OUT/cost-check.json" >/dev/null 2>&1; then
    cat "$OUT/cost-check.err" >&2 || true
    fail "cost check 没有产出可解析的报告（exit $status）"
  fi
  jq -r '.findings[] | [.pkg, (.module + "." + .def), .kind, .old, .new] | @tsv' \
    "$OUT/cost-check.json" > "$OUT/findings.tsv"
  jq -r '.missing | length' "$OUT/cost-check.json" > "$OUT/missing.count"
  jq -r '.stale | length' "$OUT/cost-check.json" > "$OUT/stale.count"

  findings=0
  accepted=0
  while IFS='	' read -r pkg def kind old new; do
    [ -n "$def" ] || continue
    if cost_accepted "$def" "$pkg"; then
      accepted=$((accepted + 1))
      continue
    fi
    findings=$((findings + 1))
    printf '  %s\t%s\t%s\t%s → %s\n' "$kind" "$def" "$pkg" "$old" "$new" >&2
  done <"$OUT/findings.tsv"

  missing=$(cat "$OUT/missing.count")
  stale=$(cat "$OUT/stale.count")
  echo "vuna-cost-regression: findings=$findings accepted=$accepted new=$missing removed=$stale（定义集合漂移只报告）" >&2
  if [ "$findings" -gt 0 ]; then
    cat "$OUT/cost-check.err" >&2 || true
    fail "代价回归（接受某条用 --accept <module.def>，接受记录随当版读数留档）"
  fi
  echo "vuna-cost-regression: ok"
}

check_fixture() {
  # $1 基线，$2 源码根，$3 期望退出码，$4 输出文件
  status=0
  "$VUNA_COST" cost check --baseline "$1" --format json "$2" > "$4" 2> "$4.err" || status=$?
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

  "$VUNA_COST" cost analyze --format jsonl "$SELF/good" > "$OUT/self/a.jsonl"
  "$VUNA_COST" cost analyze --format jsonl "$SELF/good" > "$OUT/self/b.jsonl"
  cmp -s "$OUT/self/a.jsonl" "$OUT/self/b.jsonl" ||
    fail "two analyses of the same tree are not byte-identical"

  echo "vuna-cost-regression: self-test ok"
}

case "$MODE" in
  --self-test)
    self_test
    ;;
  "")
    check_real
    ;;
  *)
    fail "unknown mode: $MODE"
    ;;
esac

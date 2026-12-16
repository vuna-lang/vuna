#!/bin/sh
# checks.vuna-test-ledger：feature 认领与 discovery 的一致性。
#
#   * 每个 discovery case 都在 family manifest 的 `[case].features` 认领了 feature；
#     `checks/ledger/costs.baseline` 没有 stale id / 未覆盖的 case。
#
# 面积 / owner / case 数不在仓库里记账：planner 直接读 `vuna test --inventory`。
set -eu

OUT=${1:?usage: vuna-test-ledger.sh OUT}
: "${VUNA_TEST:?VUNA_TEST 未设置}"

"$VUNA_TEST" --all --audit-ledger
mkdir -p "$OUT"

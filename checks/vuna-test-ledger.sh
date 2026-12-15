#!/bin/sh
# checks.vuna-test-ledger：认领账本与 discovery 的一致性。
#
#   * `checks/ledger/features.toml` 覆盖全部 discovery case，且没有 stale 选择器 / stale 耗时 id。
#
# 面积 / owner / case 数不在仓库里记账：planner 直接读 `vuna test --inventory`。
set -eu

OUT=${1:?usage: vuna-test-ledger.sh OUT}
: "${VUNA_TEST:?VUNA_TEST 未设置}"

"$VUNA_TEST" --all --audit-ledger
mkdir -p "$OUT"

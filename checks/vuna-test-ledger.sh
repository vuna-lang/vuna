#!/bin/sh
# checks.vuna-test-ledger：覆盖率账本（#382/#383）与生成物一致性。
#
#   * `test/coverage.toml` 覆盖全部 discovery case，且没有 stale 选择器 / stale 耗时 id；
#   * `suite.toml` 的 min_cases、area 切片下限、docs inventory 块与 discovery 一致；
#   * smoke 账本里的 case 都存在且是 e2e。
set -eu

OUT=${1:?usage: vuna-test-ledger.sh OUT}
: "${VUNA_DEV:?VUNA_DEV 未设置}"

"$VUNA_DEV" suite --all --audit-ledger
VUNA_DEV="$VUNA_DEV" sh nix/tools/test-inventory.sh --check
mkdir -p "$OUT"
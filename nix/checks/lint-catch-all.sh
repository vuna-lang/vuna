#!/bin/sh
# checks.vuna-lint-catch-all：`closed-adt-catch-all` 的基线 ratchet（gh#305）。
#
# 规则的默认预设里仍是关闭（清零前进不了 recommended），所以 `vuna-lint` 那一遍看不到它；
# 本 check 用 `--select closed-adt-catch-all` 单独跑一次，把命中与
# `nix/checks/data/closed-adt-catch-all.allowlist` 对齐。实现见
# `nix/checks/lib/lint-catch-all.sh`（同名的 `--update` 用来重建基线）。
set -eu

OUT=${1:?usage: lint-catch-all.sh OUT}
: "${VUNA:?VUNA 未设置}"

sh nix/checks/lib/lint-catch-all.sh

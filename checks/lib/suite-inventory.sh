#!/bin/sh
# 测试清单门禁：family 配置随 family 目录的 `case.toml`（`[family]`）走，不再有包级
# `[test.family.*]`。
#
# 这里不跑 case，只校验结构：
#   * 不允许残留 `packages/*/tests/suite.toml`；
#   * 每个 family manifest 必须声明非空 `[case].areas`（PR 切片选择依据）；
#   * `checks/ledger/ledger.toml` 必须带 `[min_cases]`（计数由 test-inventory 校验）。
set -eu

root=$(pwd)
cd "$root"

bad=0

for stale in packages/*/tests/suite.toml; do
  [ -e "$stale" ] || continue
  echo "suite-inventory: stale suite file: $stale（family 配置应进 family case.toml）" >&2
  bad=1
done

found=0
for manifest in packages/*/tests/cases/*/case.toml; do
  [ -f "$manifest" ] || continue
  grep -q '^\[family\]$' "$manifest" || continue
  found=$((found + 1))
  has_areas=$(awk '
    /^\[case\]$/ { in_case = 1; next }
    /^\[/ { in_case = 0 }
    in_case && /^areas[[:space:]]*=/ {
      if ($0 !~ /^areas[[:space:]]*=[[:space:]]*\[[[:space:]]*\][[:space:]]*$/) has = 1
    }
    END { print has ? 1 : 0 }
  ' "$manifest")
  if [ "$has_areas" -ne 1 ]; then
    echo "suite-inventory: $manifest missing non-empty [case].areas" >&2
    bad=1
  fi
done

if [ "$found" -eq 0 ]; then
  echo "suite-inventory: no family manifest declares [family]" >&2
  bad=1
fi

if [ ! -f checks/ledger/ledger.toml ] || ! grep -q '^\[min_cases\]' checks/ledger/ledger.toml; then
  echo "suite-inventory: checks/ledger/ledger.toml missing [min_cases]" >&2
  bad=1
fi

[ "$bad" -eq 0 ] || exit 1
echo "suite-inventory: ok ($found family manifest(s))"
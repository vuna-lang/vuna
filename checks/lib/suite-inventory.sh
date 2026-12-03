#!/bin/sh
# 测试清单门禁：family 配置随包 manifest（`[test.family.*]`），不再有中间 suite 文件。
#
# 这里不跑 case，只校验结构：
#   * 不允许残留 `packages/*/test/suite.toml` 或根 `test/suite.toml`；
#   * 每个 `[test.family.*]` 必须声明非空 `areas`（PR 切片选择依据）；
#   * `test/ledger.toml` 必须带 `[min_cases]`（计数由 test-inventory 校验）。
set -eu

root=$(pwd)
cd "$root"

bad=0

for stale in test/suite.toml packages/*/test/suite.toml; do
  [ -e "$stale" ] || continue
  echo "suite-inventory: stale suite file: $stale（family 配置应进包 manifest）" >&2
  bad=1
done

found=0
for manifest in packages/*/vuna.toml; do
  grep -q '^\[test\.family\.' "$manifest" || continue
  found=$((found + 1))
  no_areas=$(awk '
    /^\[test\.family\./ { if (fam != "" && !has) print fam; fam = $0; has = 0; next }
    /^\[/ { if (fam != "" && !has) print fam; fam = ""; has = 0; next }
    fam != "" && /^areas[[:space:]]*=/ {
      if ($0 !~ /^areas[[:space:]]*=[[:space:]]*\[[[:space:]]*\][[:space:]]*$/) has = 1
    }
    END { if (fam != "" && !has) print fam }
  ' "$manifest")
  if [ -n "$no_areas" ]; then
    echo "suite-inventory: $manifest families without areas:" >&2
    printf '  %s\n' $no_areas >&2
    bad=1
  fi
done

if [ "$found" -eq 0 ]; then
  echo "suite-inventory: no package declares [test.family.*]" >&2
  bad=1
fi

if [ ! -f test/ledger.toml ] || ! grep -q '^\[min_cases\]' test/ledger.toml; then
  echo "suite-inventory: test/ledger.toml missing [min_cases]" >&2
  bad=1
fi

[ "$bad" -eq 0 ] || exit 1
echo "suite-inventory: ok ($found package(s) with [test.family.*])"
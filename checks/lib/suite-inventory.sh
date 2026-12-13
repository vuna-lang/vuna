#!/bin/sh
# 测试清单门禁：family 配置随 family 目录的 `case.toml`（`[family]`）走，不再有包级
# `[test.family.*]`。
#
# 这里不跑 case，只校验结构：
#   * 不允许残留 `packages/*/*/tests/suite.toml`；
#   * 每个 family manifest 必须声明非空 `[case].areas`（PR 切片选择依据）；
#   * `checks/ledger/ledger.toml` 必须带 `[min_cases]`（计数由 test-inventory 校验）。
#
# 单趟扫描：一个 awk 顺序读完所有 manifest，按文件边界汇总 family 与 [case].areas。
set -eu

root=$(pwd)
cd "$root"

bad=0

for stale in packages/*/*/tests/suite.toml; do
  [ -e "$stale" ] || continue
  echo "suite-inventory: stale suite file: $stale（family 配置应进 family case.toml）" >&2
  bad=1
done

manifests=""
for m in packages/*/*/tests/cases/*/case.toml; do
  [ -f "$m" ] || continue
  manifests="$manifests $m"
done
[ -n "$manifests" ] || manifests=/dev/null

found=0
if ! found=$(awk '
  function flush() {
    if (prev == "") return
    if (!family) return
    found++
    if (!has_areas) {
      printf "suite-inventory: %s missing non-empty [case].areas\n", prev > "/dev/stderr"
      bad = 1
    }
  }
  FNR == 1 { flush(); prev = FILENAME; family = 0; has_areas = 0; in_case = 0 }
  /^\[family\]$/ { family = 1; next }
  /^\[case\]$/ { in_case = 1; next }
  /^\[/ { in_case = 0; next }
  in_case && /^areas[[:space:]]*=/ {
    if ($0 !~ /^areas[[:space:]]*=[[:space:]]*\[[[:space:]]*\][[:space:]]*$/) has_areas = 1
    next
  }
  END {
    flush()
    if (found == 0) {
      print "suite-inventory: no family manifest declares [family]" > "/dev/stderr"
      bad = 1
    }
    print found + 0
    exit bad
  }
' $manifests); then
  bad=1
fi
found=${found:-0}

if [ ! -f checks/ledger/ledger.toml ] || ! grep -q '^\[min_cases\]' checks/ledger/ledger.toml; then
  echo "suite-inventory: checks/ledger/ledger.toml missing [min_cases]" >&2
  bad=1
fi

[ "$bad" -eq 0 ] || exit 1
echo "suite-inventory: ok ($found family manifest(s))"
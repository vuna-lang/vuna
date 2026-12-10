#!/bin/sh
# 测试 inventory 的生成器 / 校验器（#383）。
#
#   sh nix/tools/test-inventory.sh --write   # 重写 min_cases / area-counts.json
#   sh nix/tools/test-inventory.sh --check   # 校验上面两处与 discovery 一致，并检查 smoke 账本
#
# 输入是 `vuna test --all --inventory` 的 JSONL（不编译、不执行 case）。
# 本地不传 VUNA 时按当前树构建一次 `.#vuna`；CI check 里直接用注入的 $VUNA。
set -eu

mode=${1:?usage: test-inventory.sh --write|--check}
case "$mode" in
  --write | --check) ;;
  *)
    echo "test-inventory: unknown mode $mode" >&2
    exit 2
    ;;
esac

repo=$(cd "$(dirname "$0")/../.." && pwd)
cd "$repo"

: "${VUNA:=}"
if [ -z "$VUNA" ]; then
  VUNA=$(nix build .#vuna --no-link --print-out-paths)/bin/vuna
fi

tmp=$(mktemp -d "${TMPDIR:-/tmp}/vuna-inventory.XXXXXX")
trap 'rm -rf "$tmp"' EXIT

"$VUNA" test --all --inventory >"$tmp/inventory.jsonl"

jq -s 'group_by(.owner) | map({key: .[0].owner, value: length}) | from_entries' \
  "$tmp/inventory.jsonl" >"$tmp/owners.json"
jq -s '
  [.[] | select(.cost == "fast" or .cost == "standard") | .areas[]]
  | group_by(.) | map({key: .[0], value: length}) | from_entries
' "$tmp/inventory.jsonl" >"$tmp/areas.json"

owners=$(jq -r 'keys[]' "$tmp/owners.json" | sort)
areas=$(jq -r 'keys[]' "$tmp/areas.json" | sort)

owner_count() { jq -r --arg o "$1" '.[$o] // 0' "$tmp/owners.json"; }
owner_fi_count() {
  jq -s -r --arg o "$1" '
    [.[] | select(.owner == $o and (.cost == "fast" or .cost == "standard"))] | length
  ' "$tmp/inventory.jsonl"
}

total=$(wc -l <"$tmp/inventory.jsonl" | tr -d ' ')
total_fi=$(jq -s '[.[] | select(.cost == "fast" or .cost == "standard")] | length' "$tmp/inventory.jsonl")

# ---- smoke 账本校验 ------------------------------------------------------
check_smoke() {
  smoke=checks/data/smoke-cases.tsv
  [ -f "$smoke" ] || {
    echo "test-inventory: missing $smoke" >&2
    return 1
  }
  awk -F'\t' '!/^#/ && NF >= 2 { print $2 }' "$smoke" | sort >"$tmp/smoke-ids"
  jq -r '[.id, .cost] | @tsv' "$tmp/inventory.jsonl" | sort >"$tmp/id-cost"
  awk -F'\t' '
    NR == FNR { cost[$1] = $2; next }
    {
      if (!($1 in cost)) { print "missing smoke case: " $1; bad = 1 }
      else if (cost[$1] != "slow") { print "smoke case is not slow: " $1 " (" cost[$1] ")"; bad = 1 }
    }
    END { exit bad }
  ' "$tmp/id-cost" "$tmp/smoke-ids"
}

# ---- 切片下限 ------------------------------------------------------------
# case `[suite]` 的期望下限：只处理单 area、fast/standard、无 backend 的切片。
case_suite_min() {
  file=$1
  grep -q '^\[suite\]$' "$file" || return 0
  grep -q '^backends = ' "$file" && return 0
  costs=$(sed -n 's/^costs = \[\(.*\)\]$/\1/p' "$file" | head -1)
  case "$costs" in
    *'"fast"'*'"standard"'* | *'"standard"'*'"fast"'*) ;;
    *) return 0 ;;
  esac
  area=$(sed -n 's/^areas = \["\([^"]*\)"\]$/\1/p' "$file" | head -1)
  [ -n "$area" ] || return 0
  jq -r --arg a "$area" '.[$a] // empty' "$tmp/areas.json"
}

# ---- min_cases / areas JSON 校验 ----------------------------------
case "$mode" in
  --write)
    ledger=test/ledger.toml
    {
      echo '# 测试 count 账本：owner → case 数下限（`test-inventory.sh` 维护）。'
      echo '# family 配置在包 manifest 的 `[test.family.*]`；这里只放 CI 指标。'
      echo ''
      echo '[min_cases]'
      for owner in $owners; do
        printf '%s = %s
' "$owner" "$(owner_count "$owner")"
      done
    } >"$ledger"
    jq -S . "$tmp/areas.json" >checks/data/area-counts.json
    # case 切片：单 area + fast/standard + 无 backend 时，下限 = 该 area 计数。
    for file in checks/cases/*/case.toml; do
      [ -f "$file" ] || continue
      want=$(case_suite_min "$file")
      [ -n "$want" ] || continue
      sed -i.bak -E "s/^min-cases = [0-9]+$/min-cases = $want/" "$file"
      rm -f "$file.bak"
    done
    echo "test-inventory: wrote test/ledger.toml, checks/data/area-counts.json"
    check_smoke
    ;;
  --check)
    rc=0
    for owner in $owners; do
      want=$(owner_count "$owner")
      got=$(awk -v o="$owner" '$1 == o && $2 == "=" { print $3; exit }' test/ledger.toml 2>/dev/null || true)
      if [ "$got" != "$want" ]; then
        echo "test-inventory: test/ledger.toml: $owner expected '$want', got '${got:-missing}'（运行 --write）" >&2
        rc=1
      fi
    done
    jq -S . "$tmp/areas.json" >"$tmp/areas.expected"
    if ! diff -u checks/data/area-counts.json "$tmp/areas.expected"; then
      echo "test-inventory: checks/data/area-counts.json is stale（运行 --write）" >&2
      rc=1
    fi
    for file in checks/cases/*/case.toml; do
      [ -f "$file" ] || continue
      want=$(case_suite_min "$file")
      [ -n "$want" ] || continue
      got=$(sed -n 's/^min-cases = \([0-9][0-9]*\)$/\1/p' "$file" | head -1)
      if [ "$got" != "$want" ]; then
        echo "test-inventory: $file min-cases 过期（运行 --write）：现状 '${got:-missing}'，期望 '$want'" >&2
        rc=1
      fi
    done
    check_smoke || rc=1
    [ "$rc" -eq 0 ] && echo "test-inventory: ok ($total case(s), $total_fi fast+standard)"
    exit "$rc"
    ;;
esac
#!/bin/sh
# 测试 inventory 的生成器 / 校验器（#383）。
#
#   sh nix/tools/test-inventory.sh --write   # 重写 min_cases / docs 生成块 / area-counts.json
#   sh nix/tools/test-inventory.sh --check   # 校验上面三处与 discovery 一致，并检查 smoke 账本
#
# 输入是 `vuna-dev suite --all --inventory` 的 JSONL（不编译、不执行 case）。
# 本地不传 VUNA_DEV 时按当前树构建一次 `.#vuna-dev`；CI check 里直接用注入的 $VUNA_DEV。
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

: "${VUNA_DEV:=}"
if [ -z "$VUNA_DEV" ]; then
  VUNA_DEV=$(nix build .#vuna-dev --no-link --print-out-paths)/bin/vuna-dev
fi

tmp=$(mktemp -d "${TMPDIR:-/tmp}/vuna-inventory.XXXXXX")
trap 'rm -rf "$tmp"' EXIT

"$VUNA_DEV" suite --all --inventory >"$tmp/inventory.jsonl"

jq -s 'group_by(.owner) | map({key: .[0].owner, value: length}) | from_entries' \
  "$tmp/inventory.jsonl" >"$tmp/owners.json"
jq -s '
  [.[] | select(.tier == "fast" or .tier == "integration") | .areas[]]
  | group_by(.) | map({key: .[0], value: length}) | from_entries
' "$tmp/inventory.jsonl" >"$tmp/areas.json"

owners=$(jq -r 'keys[]' "$tmp/owners.json" | sort)
areas=$(jq -r 'keys[]' "$tmp/areas.json" | sort)

owner_count() { jq -r --arg o "$1" '.[$o] // 0' "$tmp/owners.json"; }
owner_fi_count() {
  jq -s -r --arg o "$1" '
    [.[] | select(.owner == $o and (.tier == "fast" or .tier == "integration"))] | length
  ' "$tmp/inventory.jsonl"
}

total=$(wc -l <"$tmp/inventory.jsonl" | tr -d ' ')
total_fi=$(jq -s '[.[] | select(.tier == "fast" or .tier == "integration")] | length' "$tmp/inventory.jsonl")

# ---- docs 生成块 ---------------------------------------------------------
docs=docs/reference/testing.md
begin='<!-- test-inventory:begin -->'
end='<!-- test-inventory:end -->'

write_docs_block() {
  {
    echo "$begin"
    echo "| owner | 全部 case | fast + integration |"
    echo "| --- | --- | --- |"
    for owner in $owners; do
      printf '| `%s` | %s | %s |\n' "$owner" "$(owner_count "$owner")" "$(owner_fi_count "$owner")"
    done
    printf '| **合计** | **%s** | **%s** |\n' "$total" "$total_fi"
    echo "$end"
  }
}

# ---- smoke 账本校验 ------------------------------------------------------
check_smoke() {
  smoke=checks/data/smoke-cases.tsv
  [ -f "$smoke" ] || {
    echo "test-inventory: missing $smoke" >&2
    return 1
  }
  awk -F'\t' '!/^#/ && NF >= 2 { print $2 }' "$smoke" | sort >"$tmp/smoke-ids"
  jq -r '[.id, .tier] | @tsv' "$tmp/inventory.jsonl" | sort >"$tmp/id-tier"
  awk -F'\t' '
    NR == FNR { tier[$1] = $2; next }
    {
      if (!($1 in tier)) { print "missing smoke case: " $1; bad = 1 }
      else if (tier[$1] != "e2e") { print "smoke case is not e2e: " $1 " (" tier[$1] ")"; bad = 1 }
    }
    END { exit bad }
  ' "$tmp/id-tier" "$tmp/smoke-ids"
}

# ---- min_cases / areas JSON / docs 校验 ----------------------------------
case "$mode" in
  --write)
    for file in packages/*/test/suite.toml; do
      owner=$(awk -F'"' '/^owner = / { print $2; exit }' "$file")
      [ -n "$owner" ] || {
        echo "test-inventory: $file has no owner" >&2
        exit 1
      }
      count=$(owner_count "$owner")
      sed -i "s/^min_cases = .*/min_cases = $count/" "$file"
    done
    jq -S . "$tmp/areas.json" >checks/data/area-counts.json
    # registry 切片的 VUNA_TEST_MIN_CASES 与 area 计数同源（vuna-dev checks run 用）。
    for area in $areas; do
      count=$(jq -r --arg a "$area" '.[$a] // 0' checks/data/area-counts.json)
      sed -i "/VUNA_TEST_AREAS = \"$area\"/ s/VUNA_TEST_MIN_CASES = \"[0-9]*\"/VUNA_TEST_MIN_CASES = \"$count\"/" checks/registry.toml
    done
    write_docs_block >"$tmp/block.md"
    awk -v begin="$begin" -v end="$end" -v block="$tmp/block.md" '
      $0 == begin {
        while ((getline line < block) > 0) print line
        skip = 1
        next
      }
      $0 == end { skip = 0; next }
      !skip { print }
    ' "$docs" >"$tmp/docs.md"
    mv "$tmp/docs.md" "$docs"
    echo "test-inventory: wrote min_cases, checks/data/area-counts.json, $docs"
    check_smoke
    ;;
  --check)
    rc=0
    for file in packages/*/test/suite.toml; do
      owner=$(awk -F'"' '/^owner = / { print $2; exit }' "$file")
      want="min_cases = $(owner_count "$owner")"
      got=$(grep -E '^min_cases = ' "$file" | head -1)
      if [ "$got" != "$want" ]; then
        echo "test-inventory: $file: expected '$want', got '$got'（运行 --write）" >&2
        rc=1
      fi
    done
    jq -S . "$tmp/areas.json" >"$tmp/areas.expected"
    if ! diff -u checks/data/area-counts.json "$tmp/areas.expected"; then
      echo "test-inventory: checks/data/area-counts.json is stale（运行 --write）" >&2
      rc=1
    fi
    for area in $areas; do
      # 只有登记了切片 env 的 area 需要同步；codegen-wasm / seed 等没有 PR 切片。
      grep -Fq "VUNA_TEST_AREAS = \"$area\"" checks/registry.toml || continue
      count=$(jq -r --arg a "$area" '.[$a] // 0' checks/data/area-counts.json)
      want="VUNA_TEST_MIN_CASES = \"$count\""
      if ! grep -F "VUNA_TEST_AREAS = \"$area\"" checks/registry.toml | grep -qF "$want"; then
        echo "test-inventory: checks/registry.toml slice $area has stale VUNA_TEST_MIN_CASES（运行 --write）" >&2
        rc=1
      fi
    done
    write_docs_block >"$tmp/block.expected"
    awk -v begin="$begin" -v end="$end" '
      $0 == begin { inblock = 1 }
      inblock { print }
      $0 == end { inblock = 0 }
    ' "$docs" >"$tmp/block.actual"
    if ! diff -u "$tmp/block.actual" "$tmp/block.expected"; then
      echo "test-inventory: $docs inventory block is stale（运行 --write）" >&2
      rc=1
    fi
    check_smoke || rc=1
    [ "$rc" -eq 0 ] && echo "test-inventory: ok ($total case(s), $total_fi fast+integration)"
    exit "$rc"
    ;;
esac
#!/bin/sh
# checks.vuna-cost-audit（vuna-cost-table）：base 容器度量表的三道门禁。
#
#   1. 键可解析：`checks/data/vuna-cost-metrics.tsv` 的每个 type / field / size / 原语访问器
#      都能在源码里定位到；改名即失败。
#   2. 覆盖：`packages/shared/base/lib` 的每个导出 data/record/newtype 要么有显式 metric，要么在
#      `checks/data/vuna-cost-unmodeled.tsv` 里带 reason；新类型不许静默漏掉。
#   3. 可证伪：每条带 Probe 的声明在 N/2N/4N 上实测（确定性计数，不看墙钟）。
#      实测 < N → FAIL（度量低估）；实测 > N → WARN（精度债）。
#
# `--self-test` 额外把 `TreeMap.insert` 的计数改成不递增，要求探针报出低估，证明门禁能失败。
set -eu

export LC_ALL=C

OUT=${1:?usage: checks/lib/cost-table.sh OUT [--self-test]}
SELF_TEST=0
if [ "${2:-}" = "--self-test" ]; then
  SELF_TEST=1
fi
: "${VUNA_TOOLCHAIN:?VUNA_TOOLCHAIN 未设置}"

BASE=${VUNA_BASE:-$PWD/packages/shared/base}
CORE=$PWD/packages/shared/core/lib/Core.vuna
METRICS=checks/data/vuna-cost-metrics.tsv
UNMODELED=checks/data/vuna-cost-unmodeled.tsv
PROBE_SRC=checks/fixtures/vuna-cost-probe/app/Main.vuna
SIZES="64 128 256"
TAB=$(printf '\t')

mkdir -p "$OUT"

fail() {
  echo "vuna-cost-table: $*" >&2
  exit 1
}

warn() {
  echo "vuna-cost-table: WARN $*" >&2
}

# 模块名 → 源码路径（`Core` 是语言内建层，其余在 base）。
module_source() {
  case "$1" in
    Core) printf '%s\n' "$CORE" ;;
    *) printf '%s/lib/%s.vuna\n' "$BASE" "$(printf '%s' "$1" | tr '.' '/')" ;;
  esac
}

# ---------------------------------------------------------------
# 1. 键可解析
# ---------------------------------------------------------------
check_keys() {
  while IFS="$TAB" read -r type module form probe source note; do
    case "$type" in '' | '#'*) continue ;; esac
    src=$(module_source "$module")
    [ -f "$src" ] || fail "$type: module source missing ($module → $src)"
    case "$source" in
      decl)
        grep -qE "^export (data|newtype|record) ${type}([ (]|$)" "$src" ||
          fail "$type: not an exported data/record/newtype in $module"
        case "$form" in
          "field "*)
            field=${form#field }
            grep -qE "^  ${field} :" "$src" ||
              fail "$type: field not found: $field"
            ;;
          "sum "*)
            for field in ${form#sum }; do
              grep -qE "^  ${field} :" "$src" ||
                fail "$type: sum field not found: $field"
            done
            ;;
          size)
            grep -qE "^export size :" "$src" ||
              fail "$type: form=size but $module exports no size"
            ;;
          *)
            fail "$type: unknown form: $form"
            ;;
        esac
        ;;
      builtin)
        case "$form" in
          *:*)
            acc=${form#*:}
            grep -rqE "^export ${acc} :" "$BASE/lib" packages/shared/core/lib ||
              fail "$type: builtin accessor not found: $acc"
            ;;
          *)
            fail "$type: builtin form must be size:<accessor> or index:<accessor>"
            ;;
        esac
        ;;
      *)
        fail "$type: unknown source: $source"
        ;;
    esac
  done < "$METRICS"
}

# ---------------------------------------------------------------
# 2. 覆盖
# ---------------------------------------------------------------
collect_base_types() {
  find "$BASE/lib" -name '*.vuna' | LC_ALL=C sort | while IFS= read -r f; do
    mod=$(sed -n 's/^module \(.*\) where$/\1/p' "$f" | head -1)
    grep -oE '^export (data|newtype|record|axiom) [A-Z][A-Za-z0-9_]*' "$f" |
      sed -E 's/^export (data|newtype|record|axiom) //' |
      while IFS= read -r t; do
        printf '%s\t%s\n' "$t" "$mod"
      done
  done | LC_ALL=C sort -u
}

check_coverage() {
  collect_base_types > "$OUT/base-types.tsv"
  cut -f1 "$OUT/base-types.tsv" | LC_ALL=C sort -u > "$OUT/base-type-names.txt"

  awk -F '\t' '!/^#/ && $1 != "" && $5 == "decl" { print $1 }' "$METRICS" |
    LC_ALL=C sort -u > "$OUT/decl-metrics.txt"
  awk -F '\t' '!/^#/ && $1 != "" && $2 != "Core" { print $1 }' "$UNMODELED" |
    LC_ALL=C sort -u > "$OUT/unmodeled-base.txt"
  awk -F '\t' '!/^#/ && $1 != "" && $2 == "Core" { print $1 }' "$UNMODELED" |
    LC_ALL=C sort -u > "$OUT/unmodeled-core.txt"

  cat "$OUT/decl-metrics.txt" "$OUT/unmodeled-base.txt" | LC_ALL=C sort -u > "$OUT/covered.txt"

  comm -12 "$OUT/decl-metrics.txt" "$OUT/unmodeled-base.txt" > "$OUT/conflict.txt"
  if [ -s "$OUT/conflict.txt" ]; then
    fail "type appears in both metrics and unmodeled: $(tr '\n' ' ' < "$OUT/conflict.txt")"
  fi

  comm -23 "$OUT/covered.txt" "$OUT/base-type-names.txt" > "$OUT/stale.txt"
  if [ -s "$OUT/stale.txt" ]; then
    fail "stale metric/unmodeled entries (no such base type): $(tr '\n' ' ' < "$OUT/stale.txt")"
  fi

  comm -23 "$OUT/base-type-names.txt" "$OUT/covered.txt" > "$OUT/missing.txt"
  if [ -s "$OUT/missing.txt" ]; then
    fail "uncovered base exported types (add metric or unmodeled reason): $(tr '\n' ' ' < "$OUT/missing.txt")"
  fi

  # Core 内建类型必须是真实声明。
  for t in $(cat "$OUT/unmodeled-core.txt") $(awk -F '\t' '!/^#/ && $1 != "" && $5 == "builtin" { print $1 }' "$METRICS"); do
    grep -qE "^export (axiom|data|newtype|record) ${t}([ (]|$)" "$CORE" ||
      fail "builtin type not found in Core: $t"
  done
}

# ---------------------------------------------------------------
# 3. 探针
# ---------------------------------------------------------------
write_manifest() { # base-dir manifest
  printf '[package]\nname = "vuna-cost-probe"\n\n[dependencies]\nvuna-base = "%s"\n' "$1" > "$2"
}

run_probe() { # dir n
  "$VUNA_TOOLCHAIN" run "$1" -- "$2"
}

check_probes() {
  work=$(mktemp -d "${TMPDIR:-/tmp}/vuna-cost-table.XXXXXX")
  trap 'rm -rf "$work"' EXIT INT TERM
  probe="$work/probe"
  mkdir -p "$probe/app"
  cp "$PROBE_SRC" "$probe/app/Main.vuna"
  write_manifest "$BASE" "$probe/vuna.toml"
  export VUNA_PKG_STATE="$work/state"

  for n in $SIZES; do
    if ! run_probe "$probe" "$n" > "$work/probe-$n.txt"; then
      cat "$work/probe-$n.txt" >&2
      fail "probe failed at N=$n"
    fi
  done

  while IFS="$TAB" read -r type module form probeName source note; do
    case "$type" in '' | '#'*) continue ;; esac
    prev=""
    for n in $SIZES; do
      value=$(awk -F '\t' -v k="$probeName" '$1 == k { print $2 }' "$work/probe-$n.txt")
      [ -n "$value" ] || fail "$type: probe output missing '$probeName' at N=$n"
      if [ "$value" -lt "$n" ]; then
        fail "$type: metric underestimates ($probeName=$value < N=$n)"
      elif [ "$value" -gt "$n" ]; then
        warn "$type: metric overestimates ($probeName=$value > N=$n)"
      fi
      if [ -n "$prev" ] && [ "$value" -ne $((prev * 2)) ]; then
        fail "$type: metric is not linear ($probeName: $prev → $value)"
      fi
      prev=$value
    done
    printf '%s\t%s\t%s\n' "$type" "$probeName" "$prev" >> "$OUT/probes.tsv"
  done < "$METRICS"

  if [ "$SELF_TEST" = "1" ]; then
    mut="$work/base-mut"
    cp -R "$BASE" "$mut"
    rm -rf "$mut/.vuna"
    # 复制后的 base 在别处，manifest 里的相对依赖要改成原仓库的绝对路径。
    sed -i "s#^core = .*#core = \"$PWD/packages/shared/core\"#" "$mut/vuna.toml"
    sed -i 's/TreeMap root2 (if added then n + 1 else n)/TreeMap root2 n/' \
      "$mut/lib/Base/Container/TreeMap.vuna"
    grep -q 'TreeMap root2 n' "$mut/lib/Base/Container/TreeMap.vuna" ||
      fail "self-test: could not break treeMapCount"
    mutprobe="$work/probe-mut"
    mkdir -p "$mutprobe/app"
    cp "$PROBE_SRC" "$mutprobe/app/Main.vuna"
    write_manifest "$mut" "$mutprobe/vuna.toml"
    if ! run_probe "$mutprobe" 64 > "$work/probe-mut.txt"; then
      cat "$work/probe-mut.txt" >&2
      fail "self-test: mutated probe failed to run"
    fi
    broken=$(awk -F '\t' '$1 == "tree_map" { print $2 }' "$work/probe-mut.txt")
    [ "$broken" = "0" ] ||
      fail "self-test: broken treeMapCount should read 0, got '$broken'"
    echo "vuna-cost-table: self-test ok (broken treeMapCount detected)" >> "$OUT/self-test.txt"
  fi
}

check_keys
check_coverage
check_probes

echo "vuna-cost-table: ok"

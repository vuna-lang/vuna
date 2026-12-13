#!/bin/sh
# checks.vuna-cost-entries：代价表条目的三道门禁。
#
#   1. 键可解析：`vuna cost report --format json` 的每个 `Base.*` 键都能在对应源码里
#      找到 `export`；每个 `@vuna@prim_*` 键都能在 base / core 源码里找到字面量。
#   2. 覆盖：base / core 里出现的全部 `@vuna@prim_*` 字面量（唯一、排序）都在 entries
#      或 unmodeled 里；unmodeled 的 key 必须存在且 reason 非空；两边不重叠；条目数在
#      [60,100]。
#   3. 可证伪：每条带 probe 的条目在 N/2N/4N（64/128/256）上跑确定性计数。声明界在 N
#      处代入参数（忽略 log 因子），实测大于声明 → FAIL（低估），小于 → WARN（高估）。
#
# `--self-test` 把 `Base.Container.Queue.peek` 的声明改成 `O(1)`，要求门禁报出低估。
set -eu

export LC_ALL=C

OUT=${1:?usage: vuna-cost-entries.sh OUT [--self-test]}
SELF_TEST=0
if [ "${2:-}" = "--self-test" ]; then
  SELF_TEST=1
fi
: "${VUNA_COST:?VUNA_COST 未设置}"
: "${VUNA_TOOLCHAIN:?VUNA_TOOLCHAIN 未设置}"

BASE=${VUNA_BASE:-$PWD/packages/shared/base}
CORE=$PWD/packages/shared/core/lib
PROBE_SRC=checks/fixtures/vuna-cost-entry-probe/app/Main.vuna
SIZES="64 128 256"
TAB=$(printf '\t')

mkdir -p "$OUT"
WORK=""
cleanup() {
  if [ -n "$WORK" ]; then rm -rf "$WORK"; fi
}
trap cleanup EXIT INT TERM

fail() {
  echo "vuna-cost-entries: $*" >&2
  exit 1
}

warn() {
  echo "vuna-cost-entries: WARN $*" >&2
}

report="$OUT/table.json"
"$VUNA_COST" cost report --format json "$BASE" >"$report" || fail "cost report failed"
jq -e '.entries and .unmodeled' "$report" >/dev/null || fail "cost report JSON missing entries/unmodeled"

jq -r '.entries[].key' "$report" >"$OUT/entry-keys.txt"
jq -r '.unmodeled[].key' "$report" >"$OUT/unmodeled-keys.txt"

# ---------------------------------------------------------------
# 1. 键可解析
# ---------------------------------------------------------------
resolve_key() { # key
  key=$1
  case "$key" in
    @vuna@*)
      grep -rqF -e "$key" "$BASE/lib" "$CORE" ||
        fail "$key: primitive not found in base/core"
      ;;
    Base.*)
      mod=${key%.*}
      def=${key##*.}
      path="$BASE/lib/$(printf '%s' "$mod" | tr '.' '/').vuna"
      [ -f "$path" ] || fail "$key: module source missing ($path)"
      if ! grep -qE "^export ${def} :" "$path"; then
        if ! grep -qE "^export (data|newtype|record) ${def}([ (]|\$)" "$path"; then
          fail "$key: export not found in $path"
        fi
      fi
      ;;
    *)
      fail "$key: unsupported key namespace"
      ;;
  esac
}

check_keys() {
  while IFS= read -r key; do
    [ -n "$key" ] || continue
    resolve_key "$key"
  done <"$OUT/entry-keys.txt"
}

# ---------------------------------------------------------------
# 2. 覆盖与未建模清单
# ---------------------------------------------------------------
collect_primitives() {
  grep -rhoE '@vuna@prim_[A-Za-z0-9_]+' "$BASE/lib" "$CORE" |
    grep -v '_$' |
    LC_ALL=C sort -u >"$OUT/primitives.txt"
}

check_unmodeled_shape() {
  jq -e 'all(.unmodeled[]; (.key | length) > 0 and (.reason | length) > 0)' "$report" >/dev/null ||
    fail "unmodeled entries must have non-empty key and reason"

  for list in entry-keys unmodeled-keys; do
    LC_ALL=C sort "$OUT/$list.txt" >"$OUT/$list.sorted"
    uniq -d "$OUT/$list.sorted" >"$OUT/$list.dup"
    if [ -s "$OUT/$list.dup" ]; then
      fail "duplicate $list: $(tr '\n' ' ' <"$OUT/$list.dup")"
    fi
  done

  comm -12 "$OUT/entry-keys.sorted" "$OUT/unmodeled-keys.sorted" >"$OUT/overlap.txt"
  if [ -s "$OUT/overlap.txt" ]; then
    fail "keys both modeled and unmodeled: $(tr '\n' ' ' <"$OUT/overlap.txt")"
  fi
}

check_coverage() {
  collect_primitives
  cat "$OUT/entry-keys.sorted" "$OUT/unmodeled-keys.sorted" |
    LC_ALL=C sort -u >"$OUT/covered.txt"
  comm -23 "$OUT/primitives.txt" "$OUT/covered.txt" >"$OUT/missing.txt"
  if [ -s "$OUT/missing.txt" ]; then
    fail "primitives missing from entries/unmodeled: $(tr '\n' ' ' <"$OUT/missing.txt")"
  fi

  # unmodeled 的每个 key 都必须真实存在（没有过期条目）。
  while IFS= read -r key; do
    [ -n "$key" ] || continue
    resolve_key "$key"
  done <"$OUT/unmodeled-keys.sorted"

  count=$(wc -l <"$OUT/entry-keys.sorted" | tr -d ' ')
  if [ "$count" -lt 60 ] || [ "$count" -gt 100 ]; then
    fail "entry count $count outside [60,100]"
  fi
  printf '%s\n' "$count" >"$OUT/entry-count.txt"
}

# ---------------------------------------------------------------
# 3. 探针
# ---------------------------------------------------------------
write_manifest() { # base-dir manifest
  printf '[package]\nname = "vuna-cost-entry-probe"\n\n[dependencies]\nvuna-base = "%s"\n' "$1" >"$2"
}

run_probes() {
  WORK=$(mktemp -d "${TMPDIR:-/tmp}/vuna-cost-entries.XXXXXX")
  probe="$WORK/probe"
  mkdir -p "$probe/app"
  cp "$PROBE_SRC" "$probe/app/Main.vuna"
  write_manifest "$BASE" "$probe/vuna.toml"
  export VUNA_PKG_STATE="$WORK/state"

  for n in $SIZES; do
    if ! "$VUNA_TOOLCHAIN" run "$probe" -- "$n" >"$WORK/probe-$n.txt"; then
      cat "$WORK/probe-$n.txt" >&2
      fail "probe failed at N=$n"
    fi
  done
}

# 把声明的时间界在 N 处求值：只支持探针实际使用的形态；log 因子记 1。
declared_at() { # time n
  time=$1
  n=$2
  case "$time" in
    'O(1)') printf '%s\n' 1 ;;
    'O(top)') printf '%s\n' 9223372036854775807 ;;
    'O(n)') printf '%s\n' "$n" ;;
    'O(n^2)') printf '%s\n' $((n * n)) ;;
    'O(n + m)' | 'O(m + n)' | 'O(n + k)' | 'O(k + n)' | 'O(m + k)' | 'O(k + m)')
      printf '%s\n' "$n"
      ;;
    *) return 1 ;;
  esac
}

compare_probes() { # table-json
  table=$1
  verdict=0
  jq -r '.entries[] | select(.probe != null) | [.key, .probe, .time] | @tsv' "$table" >"$OUT/probed.tsv"
  while IFS="$TAB" read -r key probe time; do
    [ -n "$key" ] || continue
    for n in $SIZES; do
      value=$(awk -F '\t' -v k="$probe" '$1 == k { print $2 }' "$WORK/probe-$n.txt")
      [ -n "$value" ] || fail "$key: probe '$probe' missing at N=$n"
      declared=$(declared_at "$time" "$n") || fail "$key: unsupported declared time '$time'"
      if [ "$value" -gt "$declared" ]; then
        echo "vuna-cost-entries: $key: measured $value > declared $declared at N=$n" >&2
        verdict=1
      elif [ "$value" -lt "$declared" ]; then
        warn "$key: measured $value < declared $declared at N=$n"
      fi
    done
  done <"$OUT/probed.tsv"
  return "$verdict"
}

check_keys
check_unmodeled_shape
check_coverage
run_probes
if ! compare_probes "$report"; then
  fail "a probed entry exceeds its declared time class"
fi

if [ "$SELF_TEST" = "1" ]; then
  bad="$OUT/table-self-test.json"
  jq '(.entries[] | select(.key == "Base.Container.Queue.peek") | .time) = "O(1)"' "$report" >"$bad"
  if compare_probes "$bad"; then
    fail "self-test: wrong Queue.peek declaration was not detected"
  fi
  echo "vuna-cost-entries: self-test ok (Queue.peek = O(1) detected)" >>"$OUT/self-test.txt"
fi

echo "vuna-cost-entries: ok"
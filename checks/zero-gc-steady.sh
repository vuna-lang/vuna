#!/bin/sh
# checks.zero-gc-steady：零 GC 子集的稳态读数门禁（nightly）。
#
# 口径（见 docs/reference/tooling/performance.md）：
#   * OCaml：`VN_PERF_STATS=1` 的 `VN_PERF` 行里 `steady_alloc_bytes` /
#     `steady_minor_collections` / `steady_major_collections` 必须全为 0；
#   * native：纯标量程序的入口不建堆，`VUNA_NATIVE_GC_LOG=1` 下不得出现
#     `gc n=` / `gcstart` / `gcend`。
#
# 夹具复用 `bench/programs/t1` 的纯算术用例（不新增目标程序）；失败时打印实际读数。
set -eu

OUT=${1:?usage: check.sh OUT}
mkdir -p "$OUT"
OUT=$(CDPATH= cd -- "$OUT" && pwd)

export VUNA_BASE=${VUNA_BASE:-"$PWD/packages/base"}
export VUNA_PKG_STATE="$OUT/state"
: "${VUNA:?VUNA 未设置}"

fail() {
  echo "zero-gc-steady: $*" >&2
  exit 1
}

make_pkg() { # name src
  local name=$1 src=$2 dir=$OUT/$1-pkg
  local pname
  pname=$(printf '%s' "$name" | tr '_' '-')
  mkdir -p "$dir/app"
  cat >"$dir/vuna.toml" <<EOF
[package]
name = "$pname"

[dependencies]
vuna-base = "$VUNA_BASE"
EOF
  cp "$src" "$dir/app/Main.vuna"
}

check_case() { # name
  local name=$1 src=$PWD/bench/programs/t1/$1/$1.vuna
  local golden=$PWD/bench/programs/t1/$1/$1.out
  [ -f "$src" ] || fail "missing fixture: $src"
  make_pkg "$name" "$src"

  local oml=$OUT/$name-ocaml ntv=$OUT/$name-native log=$OUT/$name.log
  local pname
  pname=$(printf '%s' "$name" | tr '_' '-')
  "$VUNA" pack --target ocaml --out "$oml" "$OUT/$name-pkg" >"$OUT/$name-pack-ocaml.log" 2>&1 ||
    fail "ocaml pack failed: $name (see $OUT/$name-pack-ocaml.log)"
  VN_PERF_STATS=1 "$oml/bin/$pname" >"$OUT/$name.out" 2>"$log" ||
    fail "ocaml run failed: $name"
  [ "$(cat "$golden")" = "$(cat "$OUT/$name.out")" ] ||
    fail "ocaml output mismatch: $name"
  grep -q '^VN_PERF ' "$log" || fail "missing VN_PERF line: $name"
  local sa sm sj
  sa=$(sed -n 's/.*steady_alloc_bytes=\([0-9][0-9]*\).*/\1/p' "$log" | tail -n 1)
  sm=$(sed -n 's/.*steady_minor_collections=\([0-9][0-9]*\).*/\1/p' "$log" | tail -n 1)
  sj=$(sed -n 's/.*steady_major_collections=\([0-9][0-9]*\).*/\1/p' "$log" | tail -n 1)
  [ "${sa:-}" = 0 ] || fail "ocaml steady_alloc_bytes=${sa:-?} for $name (expected 0)"
  [ "${sm:-}" = 0 ] || fail "ocaml steady_minor_collections=${sm:-?} for $name (expected 0)"
  [ "${sj:-}" = 0 ] || fail "ocaml steady_major_collections=${sj:-?} for $name (expected 0)"

  "$VUNA" pack "$OUT/$name-pkg" --target native --out "$ntv" >"$OUT/$name-pack-native.log" 2>&1 ||
    fail "native pack failed: $name (see $OUT/$name-pack-native.log)"
  VUNA_NATIVE_GC_LOG=1 "$ntv/bin/$pname" >"$OUT/$name.native.out" 2>"$OUT/$name.native.log" ||
    fail "native run failed: $name"
  [ "$(cat "$golden")" = "$(cat "$OUT/$name.native.out")" ] ||
    fail "native output mismatch: $name"
  if grep -Eq '^(gc n=|gcstart |gcend )' "$OUT/$name.native.log"; then
    echo "--- native GC lines for $name ---" >&2
    grep -E '^(gc n=|gcstart |gcend )' "$OUT/$name.native.log" >&2 || true
    fail "native steady path allocated or collected for $name"
  fi
}

for c in arith scalar_muladd; do
  check_case "$c"
done

touch "$OUT/ok"
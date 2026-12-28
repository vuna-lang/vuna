#!/bin/sh
# 零 GC 长期循环夹具门禁：
#   * 静态：用编译器分配审计报告确认夹具路径没有 GcFallback；
#   * 动态：构建并运行夹具，用 VUNA_NATIVE_GC_LOG 的 gcstart/gcend 差值确认稳态 0 GC 分配 / 0 回收。
# 用法: scripts/ci/check-alloc.sh VUNA_BIN
set -eu

vuna=${1:?usage: check-alloc.sh VUNA_BIN}
root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
cd "$root"

work=$(mktemp -d "${TMPDIR:-/tmp}/vuna-alloc-gate.XXXXXX")
trap 'rm -rf "$work"' EXIT HUP INT TERM
store="$work/store"
fixtures="scoped_region scoped_string scoped_closure scoped_cross_pkg scoped_array"

has_report=0
if "$vuna" help 2>/dev/null | grep -q -- '--alloc-report'; then
  has_report=1
else
  echo "alloc-gate: 当前编译器不支持 --alloc-report；跳过静态分配报告检查（旧锚点兼容）" >&2
fi

name_of_fixture() {
  printf 't5/%s/%s.vuna' "$1" "$1"
}

for name in $fixtures; do
  entry=$(name_of_fixture "$name")
  if [ "$has_report" -eq 1 ]; then
    if ! (cd bench/programs && VUNA_PKG_STATE="$store" "$vuna" build --alloc-report --entry "$entry") \
      >"$work/$name.report" 2>"$work/$name.report.err"; then
      echo "alloc-gate: $name 静态报告失败" >&2
      cat "$work/$name.report.err" >&2 || true
      exit 1
    fi
    header=$(head -n 1 "$work/$name.report")
    case "$header" in
      alloc-audit\ points=*\ gc-fallback=*) ;;
      *)
        echo "alloc-gate: $name 静态报告格式异常: $header" >&2
        exit 1
        ;;
    esac
    # 夹具路径 = 非默认库单元的分配点；默认包的顶层字典 CAF 可能显式回退，不计入夹具循环路径。
    fixture_lines=$(grep '^  def=' "$work/$name.report" | grep -Ev ' unit=(Prelude|Base|Test)([.]| )' || true)
    points=$(printf '%s\n' "$fixture_lines" | grep -c '^  def=' || true)
    fallbacks=$(printf '%s\n' "$fixture_lines" | grep -c 'place=gc-fallback' || true)
    if [ "$points" -le 0 ] 2>/dev/null; then
      echo "alloc-gate: $name 静态报告没有夹具分配点: $header" >&2
      exit 1
    fi
    if [ "$fallbacks" -ne 0 ] 2>/dev/null; then
      echo "alloc-gate: $name 夹具路径静态 GcFallback 非 0（$fallbacks）" >&2
      printf '%s\n' "$fixture_lines" | grep 'place=gc-fallback' >&2 || true
      exit 1
    fi
  fi

  outdir="$work/bin-$name"
  if ! (cd bench/programs && VUNA_PKG_STATE="$store" "$vuna" build --opt 3 --out "$outdir" --entry "$entry") \
    >"$work/$name.build.log" 2>&1; then
    echo "alloc-gate: $name 构建失败" >&2
    tail -n 30 "$work/$name.build.log" >&2 || true
    exit 1
  fi
  bin=$(find "$outdir/bin" -type f -perm -111 | head -n 1)
  [ -n "$bin" ] || {
    echo "alloc-gate: $name 未找到可执行产物" >&2
    exit 1
  }

  rc=0
  if command -v timeout >/dev/null 2>&1; then
    (cd bench/programs && VUNA_NATIVE_GC_LOG=1 timeout -s TERM -k 2 60 "$bin") \
      >"$work/$name.out" 2>"$work/$name.gc.log" || rc=$?
  else
    (cd bench/programs && VUNA_NATIVE_GC_LOG=1 "$bin") \
      >"$work/$name.out" 2>"$work/$name.gc.log" || rc=$?
  fi
  if [ "$rc" -ne 0 ]; then
    echo "alloc-gate: $name 运行失败（exit $rc）" >&2
    tail -n 20 "$work/$name.gc.log" >&2 || true
    exit 1
  fi
  expected=$(cat "bench/programs/t5/$name/$name.out")
  actual=$(cat "$work/$name.out")
  if [ "$actual" != "$expected" ]; then
    echo "alloc-gate: $name 输出不匹配（expected=$expected actual=$actual）" >&2
    exit 1
  fi

  start=$(grep ' gcstart ' "$work/$name.gc.log" | tail -n 1 || true)
  end=$(grep ' gcend ' "$work/$name.gc.log" | tail -n 1 || true)
  if [ -z "$start" ] || [ -z "$end" ]; then
    echo "alloc-gate: $name 缺少 gcstart/gcend 读数" >&2
    exit 1
  fi
  stot=$(printf '%s\n' "$start" | sed -n 's/.* total=\([0-9][0-9]*\).*/\1/p')
  etot=$(printf '%s\n' "$end" | sed -n 's/.* total=\([0-9][0-9]*\).*/\1/p')
  sn=$(printf '%s\n' "$start" | sed -n 's/.* n=\([0-9][0-9]*\).*/\1/p')
  en=$(printf '%s\n' "$end" | sed -n 's/.* n=\([0-9][0-9]*\).*/\1/p')
  [ -n "$stot" ] && [ -n "$etot" ] && [ -n "$sn" ] && [ -n "$en" ] || {
    echo "alloc-gate: $name GC 读数格式异常" >&2
    exit 1
  }
  steady=$((etot - stot))
  collections=$((en - sn))
  if [ "$steady" -ne 0 ] || [ "$collections" -ne 0 ]; then
    echo "alloc-gate: $name 稳态非零：alloc=${steady}B collections=${collections}" >&2
    exit 1
  fi
  static_note="static=skipped"
  [ "$has_report" -eq 1 ] && static_note="static-fallbacks=0"
  echo "alloc-gate: $name ok ($static_note steady-alloc=0 collections=0)"
done

echo "alloc-gate: ok ($fixtures)"

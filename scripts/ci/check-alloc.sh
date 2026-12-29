#!/bin/sh
# 零 GC 长期循环夹具门禁：
#   * 静态：用编译器分配审计报告确认夹具路径没有 GcFallback，且逃逸边界 / 复制点读数一致
#     （副本只允许落在登记提升复制边界，零 GC 夹具 copy-sites 必须为 0、复制读数必须为 0）；
#   * 动态：构建并运行夹具，用 VUNA_NATIVE_GC_LOG 的 gcstart/gcend 差值确认稳态 0 GC 分配 / 0 回收，
#     并确认 region 保留归零、复位有释放、峰值有界、无副本读数；
#   * 提升复制夹具（scoped_escape）：静态登记 promote: 复制边界、copy-sites=1、无 GcFallback，
#     动态复制次数 / 字节与 sidecar 一致、region 有界、稳态 0 GC；
#   * owned 最后使用夹具（owned_reuse_loop）：静态可见 `@ir@owned@drop` last-use 事实，
#     动态稳态 0 GC、每次分配都有释放且空闲链持续复用（oreuse >= 循环次数 - 1）。
# 用法: scripts/ci/check-alloc.sh VUNA_BIN
set -eu

vuna=${1:?usage: check-alloc.sh VUNA_BIN}
root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
cd "$root"

# 项目资源预算（budgets.toml）：夹具构建也走同一份内存上限。
VUNA_REPO_ROOT="$root"
export VUNA_REPO_ROOT
# shellcheck source=budgets.sh
. "$root/scripts/ci/budgets.sh"

work=$(mktemp -d "${TMPDIR:-/tmp}/vuna-alloc-gate.XXXXXX")
trap 'rm -rf "$work"' EXIT HUP INT TERM
store="$work/store"
fixtures="scoped_region scoped_string scoped_closure scoped_cross_pkg scoped_array borrow_read_loop"
escape_fixtures="scoped_escape"
owned_fixtures="owned_reuse_loop"
default_region_peak_max=65536

if ! "$vuna" help 2>/dev/null | grep -q -- '--alloc-report'; then
  echo "alloc-gate: 编译器不支持 --alloc-report；锚点必须能编译当前源码（含分配报告入口）" >&2
  exit 1
fi

name_of_fixture() {
  printf 't5/%s/%s.vuna' "$1" "$1"
}

# 从退出快照行（gcend）取 region 读数：保留归零、复位有释放、进入过作用域、峰值有界、
# 复制次数 / 字节字段齐全（具体期望值由调用方按夹具断言）。
check_region_reading() { # name endline peak_max
  local name=$1 end=$2 peak_max=$3 rlv rpk rfr ren rcp rcb
  rlv=$(printf '%s\n' "$end" | sed -n 's/.* rlive=\([0-9][0-9]*\).*/\1/p')
  rpk=$(printf '%s\n' "$end" | sed -n 's/.* rpeak=\([0-9][0-9]*\).*/\1/p')
  rfr=$(printf '%s\n' "$end" | sed -n 's/.* rfreed=\([0-9][0-9]*\).*/\1/p')
  ren=$(printf '%s\n' "$end" | sed -n 's/.* renter=\([0-9][0-9]*\).*/\1/p')
  rcp=$(printf '%s\n' "$end" | sed -n 's/.* rcopy=\([0-9][0-9]*\).*/\1/p')
  rcb=$(printf '%s\n' "$end" | sed -n 's/.* rcopyb=\([0-9][0-9]*\).*/\1/p')
  if [ -z "$rlv" ] || [ -z "$rpk" ] || [ -z "$rfr" ] || [ -z "$ren" ] || [ -z "$rcp" ] || [ -z "$rcb" ]; then
    echo "alloc-gate: $name 缺少 region 读数" >&2
    exit 1
  fi
  if [ "$ren" -le 0 ] 2>/dev/null; then
    echo "alloc-gate: $name 未进入任何 region 作用域（renter=$ren）" >&2
    exit 1
  fi
  if [ "$rlv" -ne 0 ] 2>/dev/null; then
    echo "alloc-gate: $name 退出时 region 保留未归零（rlive=${rlv}B）" >&2
    exit 1
  fi
  if [ "$rfr" -le 0 ] 2>/dev/null; then
    echo "alloc-gate: $name region 复位没有释放（rfreed=${rfr}B）" >&2
    exit 1
  fi
  if [ "$rpk" -gt "$peak_max" ] 2>/dev/null; then
    echo "alloc-gate: $name region 峰值超出上限（rpeak=${rpk}B > ${peak_max}B）" >&2
    exit 1
  fi
}

for name in $fixtures; do
  started=$(date +%s)
  entry=$(name_of_fixture "$name")
  if ! (cd bench/programs && VUNA_PKG_STATE="$store" "$vuna" build --alloc-report --entry "$entry") \
    >"$work/$name.report" 2>"$work/$name.report.err"; then
    echo "alloc-gate: $name 静态报告失败" >&2
    cat "$work/$name.report.err" >&2 || true
    exit 1
  fi
  header=$(head -n 1 "$work/$name.report")
  case "$header" in
    alloc-audit\ points=*\ gc-fallback=*\ boundaries=*\ copy-sites=0) ;;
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
  if printf '%s\n' "$fixture_lines" | grep -vq 'boundary='; then
    echo "alloc-gate: $name 分配点缺少派生 boundary 字段" >&2
    exit 1
  fi
  escapes=$(printf '%s\n' "$fixture_lines" | grep -c 'boundary=escape:' || true)
  if [ "$escapes" -ne 0 ] 2>/dev/null; then
    echo "alloc-gate: $name 夹具路径登记了 $escapes 个逃逸边界（零 GC 夹具应为 0）" >&2
    exit 1
  fi

  outdir="$work/bin-$name"
  if ! (cd bench/programs && VUNA_PKG_STATE="$store" "$vuna" build --out "$outdir" --entry "$entry") \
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
  peak_max=$(sed -n 's/^region_peak_max=//p' "bench/programs/t5/$name/$name.bench" 2>/dev/null | tail -n 1)
  check_region_reading "$name" "$end" "${peak_max:-$default_region_peak_max}"
  rcp=$(printf '%s\n' "$end" | sed -n 's/.* rcopy=\([0-9][0-9]*\).*/\1/p')
  rcb=$(printf '%s\n' "$end" | sed -n 's/.* rcopyb=\([0-9][0-9]*\).*/\1/p')
  if [ "$rcp" -ne 0 ] || [ "$rcb" -ne 0 ]; then
    echo "alloc-gate: $name 零复制路径出现副本读数（rcopy=$rcp rcopyb=$rcb）" >&2
    exit 1
  fi
  echo "alloc-gate: $name ok (static-fallbacks=0 steady-alloc=0 collections=0 copy=0 region-peak<=${peak_max:-$default_region_peak_max} $(($(date +%s) - started))s)"
done

for name in $escape_fixtures; do
  started=$(date +%s)
  entry=$(name_of_fixture "$name")
  if ! (cd bench/programs && VUNA_PKG_STATE="$store" "$vuna" build --alloc-report --entry "$entry") \
    >"$work/$name.report" 2>"$work/$name.report.err"; then
    echo "alloc-gate: $name 静态报告失败" >&2
    cat "$work/$name.report.err" >&2 || true
    exit 1
  fi
  header=$(head -n 1 "$work/$name.report")
  case "$header" in
    alloc-audit\ points=*\ gc-fallback=*\ boundaries=*\ copy-sites=1) ;;
    *)
      echo "alloc-gate: $name 静态报告格式异常: $header" >&2
      exit 1
      ;;
  esac
  fixture_lines=$(grep '^  def=' "$work/$name.report" | grep -Ev ' unit=(Prelude|Base|Test)([.]| )' || true)
  copies=$(printf '%s\n' "$fixture_lines" | grep -c 'boundary=promote:' || true)
  if [ "$copies" -ne 1 ] 2>/dev/null; then
    echo "alloc-gate: $name 静态报告提升复制点应恰为 1（实际 $copies）" >&2
    exit 1
  fi
  fallbacks=$(printf '%s\n' "$fixture_lines" | grep -c 'place=gc-fallback' || true)
  if [ "$fallbacks" -ne 0 ] 2>/dev/null; then
    echo "alloc-gate: $name 提升复制夹具路径不应有 GcFallback（$fallbacks）" >&2
    printf '%s\n' "$fixture_lines" | grep 'place=gc-fallback' >&2 || true
    exit 1
  fi
  if printf '%s\n' "$fixture_lines" | grep -vq 'boundary='; then
    echo "alloc-gate: $name 分配点缺少派生 boundary 字段" >&2
    exit 1
  fi

  outdir="$work/bin-$name"
  if ! (cd bench/programs && VUNA_PKG_STATE="$store" "$vuna" build --out "$outdir" --entry "$entry") \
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
  end=$(grep ' gcend ' "$work/$name.gc.log" | tail -n 1 || true)
  [ -n "$end" ] || {
    echo "alloc-gate: $name 缺少 gcend 读数" >&2
    exit 1
  }
  peak_max=$(sed -n 's/^region_peak_max=//p' "bench/programs/t5/$name/$name.bench" 2>/dev/null | tail -n 1)
  check_region_reading "$name" "$end" "${peak_max:-$default_region_peak_max}"
  rcp=$(printf '%s\n' "$end" | sed -n 's/.* rcopy=\([0-9][0-9]*\).*/\1/p')
  rcb=$(printf '%s\n' "$end" | sed -n 's/.* rcopyb=\([0-9][0-9]*\).*/\1/p')
  exp_copy_count=$(sed -n 's/^region_copy_count=//p' "bench/programs/t5/$name/$name.bench" 2>/dev/null | tail -n 1)
  exp_copy_bytes=$(sed -n 's/^region_copy_bytes=//p' "bench/programs/t5/$name/$name.bench" 2>/dev/null | tail -n 1)
  if [ "${exp_copy_count:-0}" -gt 0 ] 2>/dev/null; then
    if [ "$rcp" -ne "$exp_copy_count" ] || [ "$rcb" -ne "${exp_copy_bytes:-0}" ]; then
      echo "alloc-gate: $name 提升复制读数不符（expected count=${exp_copy_count} bytes=${exp_copy_bytes:-?} actual count=$rcp bytes=$rcb）" >&2
      exit 1
    fi
  elif [ "$rcp" -le 0 ] || [ "$rcb" -le 0 ] 2>/dev/null; then
    echo "alloc-gate: $name 登记提升复制夹具没有复制读数（rcopy=$rcp rcopyb=$rcb）" >&2
    exit 1
  fi
  echo "alloc-gate: $name ok (promote-copies=$copies copies=$rcp copy-bytes=$rcb region-bounded $(($(date +%s) - started))s)"
done

for name in $owned_fixtures; do
  started=$(date +%s)
  entry=$(name_of_fixture "$name")
  if ! (cd bench/programs && VUNA_PKG_STATE="$store" "$vuna" build --alloc-report --entry "$entry") \
    >"$work/$name.report" 2>"$work/$name.report.err"; then
    echo "alloc-gate: $name 静态报告失败" >&2
    cat "$work/$name.report.err" >&2 || true
    exit 1
  fi
  header=$(head -n 1 "$work/$name.report")
  case "$header" in
    alloc-audit\ points=*\ gc-fallback=0\ boundaries=*\ copy-sites=0) ;;
    *)
      echo "alloc-gate: $name 静态报告格式异常: $header" >&2
      exit 1
      ;;
  esac
  if ! grep -q 'owned-drop def=step unit=Main .*kind=last-use placement=after' "$work/$name.report"; then
    echo "alloc-gate: $name 静态报告缺少 owned last-use drop 事实" >&2
    head -n 30 "$work/$name.report" >&2 || true
    exit 1
  fi

  outdir="$work/bin-$name"
  if ! (cd bench/programs && VUNA_PKG_STATE="$store" "$vuna" build --out "$outdir" --entry "$entry") \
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
  oal=$(printf '%s\n' "$end" | sed -n 's/.* oalloc=\([0-9][0-9]*\).*/\1/p')
  ofr=$(printf '%s\n' "$end" | sed -n 's/.* ofree=\([0-9][0-9]*\).*/\1/p')
  ore=$(printf '%s\n' "$end" | sed -n 's/.* oreuse=\([0-9][0-9]*\).*/\1/p')
  [ -n "$stot" ] && [ -n "$etot" ] && [ -n "$sn" ] && [ -n "$en" ] && [ -n "$oal" ] && [ -n "$ofr" ] && [ -n "$ore" ] || {
    echo "alloc-gate: $name GC / owned 读数格式异常" >&2
    exit 1
  }
  if [ "$((etot - stot))" -ne 0 ] || [ "$((en - sn))" -ne 0 ]; then
    echo "alloc-gate: $name 稳态非零 GC：alloc=$((etot - stot)) collections=$((en - sn))" >&2
    exit 1
  fi
  if [ "$oal" -lt 10000 ] || [ "$ofr" -ne "$oal" ] || [ "$ore" -lt 9999 ]; then
    echo "alloc-gate: $name owned 释放/复用不足（oalloc=$oal ofree=$ofr oreuse=$ore）" >&2
    exit 1
  fi
  rcp=$(printf '%s\n' "$end" | sed -n 's/.* rcopy=\([0-9][0-9]*\).*/\1/p')
  rcb=$(printf '%s\n' "$end" | sed -n 's/.* rcopyb=\([0-9][0-9]*\).*/\1/p')
  if [ "${rcp:-0}" -ne 0 ] || [ "${rcb:-0}" -ne 0 ]; then
    echo "alloc-gate: $name owned 循环出现副本读数（rcopy=$rcp rcopyb=$rcb）" >&2
    exit 1
  fi
  echo "alloc-gate: $name ok (owned oalloc=$oal ofree=$ofr oreuse=$ore steady-alloc=0 collections=0 $(($(date +%s) - started))s)"
done

echo "alloc-gate: ok ($fixtures $escape_fixtures $owned_fixtures)"

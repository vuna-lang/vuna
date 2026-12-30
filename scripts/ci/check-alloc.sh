#!/bin/sh
# 零 GC / 分配回退门禁（已并入 verify / bench）：
#   * 静态：用编译器分配审计报告确认夹具路径没有 GcFallback，且逃逸边界 / 复制点读数一致
#     （副本只允许落在登记提升复制边界，零 GC 夹具 copy-sites 必须为 0）；
#   * 动态：消费 `bench/run.sh --obs` 产出的观测报告，确认稳态 0 GC 分配 / 0 回收，
#     region 保留归零、复位有释放、峰值有界、无副本读数；
#   * 提升复制夹具（scoped_escape）：静态登记 promote: 复制边界、copy-sites=1、无 GcFallback，
#     动态复制次数 / 字节与 sidecar 一致、稳态 0 GC 且 region 有界；
#   * owned 最后使用夹具（owned_reuse_loop）：静态可见 `@ir@owned@drop` last-use 事实，
#     动态稳态 0 GC、每次分配都有释放且空闲链持续复用（reuse >= 循环次数 - 1）。
#
# 用法: scripts/ci/check-alloc.sh VUNA_BIN [OBS_JSON]
#   OBS_JSON 已由 bench 门禁的旧/新 obs 报告提供时直接复用；省略时只为夹具自动生成一份
#   观测报告（发布自举链与本地门禁使用同一实现）。
set -eu

vuna=${1:?usage: check-alloc.sh VUNA_BIN [OBS_JSON]}
obs_json=${2:-}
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

fail() {
  echo "alloc-gate: $*" >&2
  exit 1
}

command -v jq >/dev/null 2>&1 || {
  echo "alloc-gate: 需要 jq（在 nix develop 下运行）" >&2
  exit 2
}

if ! "$vuna" help 2>/dev/null | grep -q -- '--alloc-report'; then
  echo "alloc-gate: 编译器不支持 --alloc-report；锚点必须能编译当前源码（含分配报告入口）" >&2
  exit 1
fi

if [ -n "$obs_json" ]; then
  [ -f "$obs_json" ] || {
    echo "alloc-gate: 找不到 obs 报告 $obs_json" >&2
    exit 2
  }
else
  obs_json="$work/obs.json"
  # shellcheck disable=SC2086
  set -- --obs --compiler "$vuna" --json "$obs_json"
  for name in $fixtures $escape_fixtures $owned_fixtures; do
    set -- "$@" --only "$name"
  done
  if ! bash bench/run.sh "$@" >"$work/obs-gen.log" 2>&1; then
    echo "alloc-gate: 生成夹具 obs 数据失败" >&2
    tail -n 40 "$work/obs-gen.log" >&2 || true
    exit 1
  fi
fi
jq -e '.schema == "vuna-obs-baseline 1" and (.benchmarks | type) == "object"' "$obs_json" >/dev/null 2>&1 ||
  fail "obs 报告格式无效：$obs_json"

name_of_fixture() {
  printf 't5/%s/%s.vuna' "$1" "$1"
}

fixture_peak_max() { # name
  local name=$1 v
  v=$(sed -n 's/^region_peak_max=//p' "bench/programs/t5/$name/$name.bench" 2>/dev/null | tail -n 1)
  printf '%s' "${v:-$default_region_peak_max}"
}

run_static_report() { # name
  local name=$1 entry
  entry=$(name_of_fixture "$name")
  if ! (cd bench/programs && VUNA_PKG_STATE="$store" "$vuna" build --alloc-report --entry "$entry") \
    >"$work/$name.report" 2>"$work/$name.report.err"; then
    echo "alloc-gate: $name 静态报告失败" >&2
    cat "$work/$name.report.err" >&2 || true
    exit 1
  fi
}

fixture_lines_of() { # report
  grep '^  def=' "$1" | grep -Ev ' unit=(Prelude|Base|Test)([.]| )' || true
}

obs_num() { # name path
  jq -r --arg n "$1" ".benchmarks[\$n].native.$2 // empty" "$obs_json"
}

need_num() { # label value
  case ${2:-} in
    '' | *[!0-9]*) fail "$1 缺少数值读数（actual=${2:-null}）" ;;
  esac
}

obs_run_ok() { # name
  local name=$1 ok reason
  ok=$(jq -r --arg n "$name" '.benchmarks[$n].native.run_ok // false' "$obs_json")
  if [ "$ok" != true ]; then
    reason=$(jq -r --arg n "$name" '.benchmarks[$n].native.skip_reason // "missing or failed"' "$obs_json")
    fail "$name obs 报告 run_ok=false（$reason；锚点必须能编译/运行当前 bench 夹具）"
  fi
}

check_zero_gc() { # name
  local name=$1 alloc minor full
  alloc=$(obs_num "$name" gc.steady.alloc_bytes)
  minor=$(obs_num "$name" gc.steady.collections_minor)
  full=$(obs_num "$name" gc.steady.collections_full)
  need_num "$name steady_alloc_bytes" "$alloc"
  need_num "$name steady_collections_minor" "$minor"
  need_num "$name steady_collections_full" "$full"
  if [ "$alloc" -ne 0 ] || [ "$minor" -ne 0 ] || [ "$full" -ne 0 ]; then
    fail "$name 稳态非零：alloc=${alloc}B collections_minor=${minor} collections_full=${full}"
  fi
}

check_region_reading() { # name
  local name=$1 peak_max rlv rpk rfr ren
  peak_max=$(fixture_peak_max "$name")
  rlv=$(obs_num "$name" region.live_bytes)
  rpk=$(obs_num "$name" region.peak_bytes)
  rfr=$(obs_num "$name" region.freed_bytes)
  ren=$(obs_num "$name" region.enters)
  need_num "$name region.live_bytes" "$rlv"
  need_num "$name region.peak_bytes" "$rpk"
  need_num "$name region.freed_bytes" "$rfr"
  need_num "$name region.enters" "$ren"
  if [ "$ren" -le 0 ]; then
    fail "$name 未进入任何 region 作用域（renter=$ren）"
  fi
  if [ "$rlv" -ne 0 ]; then
    fail "$name 退出时 region 保留未归零（rlive=${rlv}B）"
  fi
  if [ "$rfr" -le 0 ]; then
    fail "$name region 复位没有释放（rfreed=${rfr}B）"
  fi
  if [ "$rpk" -gt "$peak_max" ]; then
    fail "$name region 峰值超出上限（rpeak=${rpk}B > ${peak_max}B）"
  fi
}

for name in $fixtures; do
  started=$(date +%s)
  run_static_report "$name"
  header=$(head -n 1 "$work/$name.report")
  case "$header" in
    alloc-audit\ points=*\ gc-fallback=*\ boundaries=*\ copy-sites=0) ;;
    *) fail "$name 静态报告格式异常: $header" ;;
  esac
  # 夹具路径 = 非默认库单元的分配点；默认包的顶层字典 CAF 可能显式回退，不计入夹具循环路径。
  fixture_lines=$(fixture_lines_of "$work/$name.report")
  points=$(printf '%s\n' "$fixture_lines" | grep -c '^  def=' || true)
  fallbacks=$(printf '%s\n' "$fixture_lines" | grep -c 'place=gc-fallback' || true)
  if [ "$points" -le 0 ]; then
    fail "$name 静态报告没有夹具分配点: $header"
  fi
  if [ "$fallbacks" -ne 0 ]; then
    echo "alloc-gate: $name 夹具路径静态 GcFallback 非 0（$fallbacks）" >&2
    printf '%s\n' "$fixture_lines" | grep 'place=gc-fallback' >&2 || true
    exit 1
  fi
  if printf '%s\n' "$fixture_lines" | grep -vq 'boundary='; then
    fail "$name 分配点缺少派生 boundary 字段"
  fi
  escapes=$(printf '%s\n' "$fixture_lines" | grep -c 'boundary=escape:' || true)
  if [ "$escapes" -ne 0 ]; then
    fail "$name 夹具路径登记了 $escapes 个逃逸边界（零 GC 夹具应为 0）"
  fi

  obs_run_ok "$name"
  check_zero_gc "$name"
  check_region_reading "$name"
  rcp=$(obs_num "$name" region.copy_count)
  rcb=$(obs_num "$name" region.copy_bytes)
  need_num "$name region.copy_count" "$rcp"
  need_num "$name region.copy_bytes" "$rcb"
  if [ "$rcp" -ne 0 ] || [ "$rcb" -ne 0 ]; then
    fail "$name 零复制路径出现副本读数（rcopy=$rcp rcopyb=$rcb）"
  fi
  echo "alloc-gate: $name ok (static-fallbacks=0 steady-alloc=0 collections=0 copy=0 region-peak<=$(fixture_peak_max "$name") $(($(date +%s) - started))s)"
done

for name in $escape_fixtures; do
  started=$(date +%s)
  run_static_report "$name"
  header=$(head -n 1 "$work/$name.report")
  case "$header" in
    alloc-audit\ points=*\ gc-fallback=*\ boundaries=*\ copy-sites=1) ;;
    *) fail "$name 静态报告格式异常: $header" ;;
  esac
  fixture_lines=$(fixture_lines_of "$work/$name.report")
  copies=$(printf '%s\n' "$fixture_lines" | grep -c 'boundary=promote:' || true)
  if [ "$copies" -ne 1 ]; then
    fail "$name 静态报告提升复制点应恰为 1（实际 $copies）"
  fi
  fallbacks=$(printf '%s\n' "$fixture_lines" | grep -c 'place=gc-fallback' || true)
  if [ "$fallbacks" -ne 0 ]; then
    echo "alloc-gate: $name 提升复制夹具路径不应有 GcFallback（$fallbacks）" >&2
    printf '%s\n' "$fixture_lines" | grep 'place=gc-fallback' >&2 || true
    exit 1
  fi
  if printf '%s\n' "$fixture_lines" | grep -vq 'boundary='; then
    fail "$name 分配点缺少派生 boundary 字段"
  fi

  obs_run_ok "$name"
  check_zero_gc "$name"
  check_region_reading "$name"
  rcp=$(obs_num "$name" region.copy_count)
  rcb=$(obs_num "$name" region.copy_bytes)
  need_num "$name region.copy_count" "$rcp"
  need_num "$name region.copy_bytes" "$rcb"
  exp_copy_count=$(sed -n 's/^region_copy_count=//p' "bench/programs/t5/$name/$name.bench" 2>/dev/null | tail -n 1)
  exp_copy_bytes=$(sed -n 's/^region_copy_bytes=//p' "bench/programs/t5/$name/$name.bench" 2>/dev/null | tail -n 1)
  if [ "${exp_copy_count:-0}" -gt 0 ] 2>/dev/null; then
    if [ "$rcp" -ne "$exp_copy_count" ] || [ "$rcb" -ne "${exp_copy_bytes:-0}" ]; then
      fail "$name 提升复制读数不符（expected count=${exp_copy_count} bytes=${exp_copy_bytes:-?} actual count=$rcp bytes=$rcb）"
    fi
  elif [ "$rcp" -le 0 ] || [ "$rcb" -le 0 ] 2>/dev/null; then
    fail "$name 登记提升复制夹具没有复制读数（rcopy=$rcp rcopyb=$rcb）"
  fi
  echo "alloc-gate: $name ok (promote-copies=$copies copies=$rcp copy-bytes=$rcb region-bounded $(($(date +%s) - started))s)"
done

for name in $owned_fixtures; do
  started=$(date +%s)
  run_static_report "$name"
  header=$(head -n 1 "$work/$name.report")
  case "$header" in
    alloc-audit\ points=*\ gc-fallback=0\ boundaries=*\ copy-sites=0) ;;
    *) fail "$name 静态报告格式异常: $header" ;;
  esac
  if ! grep -q 'owned-drop def=step unit=Main .*kind=last-use placement=after' "$work/$name.report"; then
    echo "alloc-gate: $name 静态报告缺少 owned last-use drop 事实" >&2
    head -n 30 "$work/$name.report" >&2 || true
    exit 1
  fi

  obs_run_ok "$name"
  check_zero_gc "$name"
  oal=$(obs_num "$name" owned.alloc_count)
  ofr=$(obs_num "$name" owned.free_count)
  ore=$(obs_num "$name" owned.reuse_count)
  need_num "$name owned.alloc_count" "$oal"
  need_num "$name owned.free_count" "$ofr"
  need_num "$name owned.reuse_count" "$ore"
  if [ "$oal" -lt 10000 ] || [ "$ofr" -ne "$oal" ] || [ "$ore" -lt 9999 ]; then
    fail "$name owned 释放/复用不足（oalloc=$oal ofree=$ofr oreuse=$ore）"
  fi
  rcp=$(obs_num "$name" region.copy_count)
  rcb=$(obs_num "$name" region.copy_bytes)
  if [ "${rcp:-0}" -ne 0 ] || [ "${rcb:-0}" -ne 0 ]; then
    fail "$name owned 循环出现副本读数（rcopy=$rcp rcopyb=$rcb）"
  fi
  echo "alloc-gate: $name ok (owned oalloc=$oal ofree=$ofr oreuse=$ore steady-alloc=0 collections=0 $(($(date +%s) - started))s)"
done

echo "alloc-gate: ok ($fixtures $escape_fixtures $owned_fixtures)"

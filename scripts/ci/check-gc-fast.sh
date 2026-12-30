#!/bin/sh
# 快速 GC / 分配器健康检查（约 1 秒，不跑完整自举链）。
#
# 用给定编译器编译并运行一个固定小夹具，只看 GC 日志的 peak mapped / peak live：
#   * 编译进程：检查编译器自身跨尺寸类分配是否被空闲块拆分复用压住（旧实现 mapped/live
#     可到 5 以上，当前基线约 2–3）；
#   * 目标进程：检查生成二进制的分配器在“先大块后小块” churn 下 mapped/live 是否有界；
#   * 设了 VUNA_IFACE_WRITE_OFF=1 时不得落 ModuleIR 产物（一次性对象库跳过缓存读写）。
#
# 用法: scripts/ci/check-gc-fast.sh COMPILER_DIR_OR_BIN
# 退出码：0 = ok，1 = 超阈值/产物或输出错误，2 = 用法或输入错误。
set -eu

compiler=${1:-}
if [ -z "$compiler" ]; then
  echo "usage: check-gc-fast.sh COMPILER_DIR_OR_BIN" >&2
  exit 2
fi

root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
case "$compiler" in
  /*) ;;
  *) compiler="$(pwd)/$compiler" ;;
esac
if [ -f "$compiler" ] && [ -x "$compiler" ]; then
  vuna=$compiler
else
  vuna=$compiler/bin/vuna
fi
if [ ! -x "$vuna" ]; then
  echo "gc-fast: 找不到可执行编译器 $vuna" >&2
  exit 2
fi

VUNA_REPO_ROOT="$root"
export VUNA_REPO_ROOT
# shellcheck source=budgets.sh
. "$root/scripts/ci/budgets.sh"

fixture_dir="$root/bench/programs/t5/gc_size_churn"
fixture="$fixture_dir/gc_size_churn.vuna"
[ -f "$fixture" ] || {
  echo "gc-fast: 缺少夹具 $fixture" >&2
  exit 2
}

work=$(mktemp -d "${TMPDIR:-/tmp}/vuna-gc-fast.XXXXXX")
trap 'rm -rf "$work"' EXIT HUP INT TERM
state="$work/state"
mkdir -p "$state"
out="$work/out"
compiler_log="$work/compiler.log"
target_log="$work/target.log"

export VUNA_PKG_STATE="$state"
export VUNA_IFACE_WRITE_OFF=1
export VUNA_NATIVE_GC_LOG=1

cd "$root"
if ! "$vuna" build --out "$out" "$fixture" >"$work/compiler.out" 2>"$compiler_log"; then
  echo "gc-fast: 夹具编译失败" >&2
  tail -n 40 "$compiler_log" >&2
  exit 1
fi

module_ir=$(find "$state" -name '*.ir' | wc -l | tr -d ' ')

# 从 GC 日志取 peak live / peak mapped / 累计 GC 时间（微秒）。
gc_peaks() { # log
  awk '
    / gc n=/ {
      l = 0
      m = 0
      for (i = 1; i <= NF; i++) {
        if ($i ~ /^live=/) {
          split($i, a, "=")
          l = a[2] + 0
        }
        if ($i ~ /^mapped=/) {
          split($i, a, "=")
          m = a[2] + 0
        }
      }
      if (l > ml) ml = l
      if (m > mm) mm = m
    }
    / gcend / {
      for (i = 1; i <= NF; i++) {
        if ($i ~ /^gcus=/) {
          split($i, a, "=")
          gcus = a[2] + 0
        }
      }
    }
    END { printf "%d %d %d\n", ml + 0, mm + 0, gcus + 0 }
  ' "$1"
}

read -r c_live c_mapped c_gcus <<EOF
$(gc_peaks "$compiler_log")
EOF
if [ "$c_live" -le 0 ] || [ "$c_mapped" -le 0 ]; then
  echo "gc-fast: 编译器进程没有 GC 日志读数（检查 VUNA_NATIVE_GC_LOG 与运行时）" >&2
  exit 1
fi

bin=$(find "$out" -type f -path '*/bin/*' | head -n 1)
[ -n "$bin" ] || {
  echo "gc-fast: 夹具构建没有产物二进制" >&2
  exit 1
}
if ! "$bin" >"$work/target.out" 2>"$target_log"; then
  echo "gc-fast: 夹具运行失败" >&2
  tail -n 40 "$target_log" >&2
  exit 1
fi
if ! diff -u "$fixture_dir/gc_size_churn.out" "$work/target.out" >&2; then
  echo "gc-fast: 夹具输出与 golden 不一致" >&2
  exit 1
fi

read -r t_live t_mapped t_gcus <<EOF
$(gc_peaks "$target_log")
EOF
if [ "$t_live" -le 0 ] || [ "$t_mapped" -le 0 ]; then
  echo "gc-fast: 目标进程没有 GC 日志读数" >&2
  exit 1
fi

# 阈值留出代码生成/对象尺寸微调余量：旧精确尺寸类复用在夹具上 compiler >5、target >17；
# 当前拆分复用基线 compiler ~2.5、target ~9。
compiler_limit=4
target_limit=12
c_ok=$(awk -v m="$c_mapped" -v l="$c_live" -v r="$compiler_limit" 'BEGIN { print (m <= l * r) ? "1" : "0" }')
t_ok=$(awk -v m="$t_mapped" -v l="$t_live" -v r="$target_limit" 'BEGIN { print (m <= l * r) ? "1" : "0" }')
printf '%s\n' \
  "gc-fast: compiler mapped=${c_mapped} live=${c_live} gcus=${c_gcus}us | target mapped=${t_mapped} live=${t_live} gcus=${t_gcus}us | module-ir=0"

if [ "$module_ir" != 0 ]; then
  echo "gc-fast: VUNA_IFACE_WRITE_OFF=1 仍写了 $module_ir 个 ModuleIR 产物" >&2
  exit 1
fi
if [ "$c_ok" != 1 ]; then
  echo "gc-fast: 编译进程 mapped/live 超过 ${compiler_limit}x（mapped=${c_mapped} live=${c_live}）" >&2
  exit 1
fi
if [ "$t_ok" != 1 ]; then
  echo "gc-fast: 目标进程 mapped/live 超过 ${target_limit}x（mapped=${t_mapped} live=${t_live}）" >&2
  exit 1
fi

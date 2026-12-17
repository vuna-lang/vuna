#!/bin/sh
# checks.vuna-native-codegen-determinism：大输入的产码必须与运行次数无关。
#
# 缺陷的形状（gh#1275）：`#1258` 之后，编译器在**大输入**（编译自身）上的产码会随运行抖动
# ——`runtime.s` 里 `rt_gc_workers_start` 的入口 rsp 下降量在 512 / 513 之间翻，于是
# 「stage2 == stage3」变成抛硬币，固定点无法稳定成立。33_cursor 级别的输入从不复现，
# 所以这里拿编译器自身当输入（>100 个模块）。
#
# 判据两条，每轮都要满足：
#   1. 该轮的 `runtime.s` 里，`rt_gc_workers_start` 的入口 rsp 下降量必须是
#      `nativeThreadBlockBytes * 2`（512）——错值本身就是 gh#1275 的症状；
#   2. 所有轮的 `.s` 清单（内容摘要 + 相对路径）逐字节相同。
#
# 采样是**概率性**的（抖动率约 0.5，`RUNS=4` 时漏报约 1/16）；要更严就调大
# `VUNA_CHECK_CODEGEN_DETERMINISM_RUNS`。
#
# 用法：sh checks/native-codegen-determinism.sh OUT
# env：VUNA_ALT_NATIVE（被测编译器，缺省 PATH 里的 `vunac`）、
#       VUNA_CHECK_CODEGEN_DETERMINISM_RUNS（默认 4）、
#       VUNA_CHECK_CODEGEN_DETERMINISM_OPT（默认 2，`pack` 的缺省优化级别）、
#       VUNA_CHECK_WORKER_ENTRY_DROP（canary 期望值，默认 512 = `Abi.nativeThreadBlockBytes * 2`）
set -eu

OUT=${1:?usage: native-codegen-determinism.sh OUT}
COMPILER=${VUNA_ALT_NATIVE:-vunac}
RUNS=${VUNA_CHECK_CODEGEN_DETERMINISM_RUNS:-4}
OPT=${VUNA_CHECK_CODEGEN_DETERMINISM_OPT:-2}
EXPECT_DROP=${VUNA_CHECK_WORKER_ENTRY_DROP:-512}

repo=$(pwd)
while [ ! -f "$repo/checks/ledger/costs.baseline" ]; do
  if [ "$repo" = / ]; then
    echo "native-codegen-determinism: 找不到 checks/ledger/costs.baseline（请在仓库根运行）" >&2
    exit 2
  fi
  repo=$(dirname "$repo")
done

mkdir -p "$OUT"
work=$(mktemp -d "${TMPDIR:-/tmp}/vuna-codegen-determinism.XXXXXX")
trap 'rm -rf "$work"' EXIT INT TERM

# `.s` 清单：内容摘要 + 相对路径（不含 bin/ 、build/ 与伴生文件）。
s_manifest() {
  (
    cd "$1"
    find . -path ./bin -prune -o -path ./build -prune -o -type f -name '*.s' -print |
      LC_ALL=C sort |
      while IFS= read -r f; do
        printf '%s  %s\n' "$(sha256sum <"$f" | cut -d' ' -f1)" "$f"
      done
  )
}

# `rt_gc_workers_start` 里 `sub r14, <n>` 的 n。
worker_drop() {
  sed -n 's/^ *sub r14, \([0-9][0-9]*\)$/\1/p' "$1" | head -1
}

# 每轮独立包状态 + 递增长度的输出目录：路径长度也参与分配形状。各轮进程独立、互不影响
# （采样的是「同一输入在不同进程布局下的产码」），所以并行跑，墙钟时间 ≈ 一轮。
i=1
while [ "$i" -le "$RUNS" ]; do
  pad=$(printf '%*s' "$i" '' | tr ' ' 'o')
  out="$work/out-$pad"
  state="$work/state-$i"
  log="$work/log-$i"
  mkdir -p "$state"
  (
    cd "$repo" && VUNA_PKG_STATE="$state" VUNA_ELAB_FULL=1 "$COMPILER" \
      pack --target native --opt "$OPT" --no-compile --app-name default --out "$out" packages/compiler/vunac
  ) >"$log" 2>&1 &
  eval "pack_pid_$i=$!"
  i=$((i + 1))
done

first=""
i=1
while [ "$i" -le "$RUNS" ]; do
  eval "pid=\$pack_pid_$i"
  if ! wait "$pid"; then
    echo "native-codegen-determinism: 第 $i 轮 pack 失败" >&2
    sed -n '1,20p' "$work/log-$i" >&2
    exit 1
  fi
  pad=$(printf '%*s' "$i" '' | tr ' ' 'o')
  out="$work/out-$pad"
  rs="$out/vunac/runtime.s"
  drop=""
  if [ -f "$rs" ]; then drop=$(worker_drop "$rs"); fi
  if [ "$drop" != "$EXPECT_DROP" ]; then
    echo "native-codegen-determinism: 第 $i 轮的 gc worker 入口下降量是 ${drop:-<缺失>}，应为 $EXPECT_DROP" >&2
    if [ ! -f "$rs" ]; then
      echo "native-codegen-determinism: 该轮没有产出 runtime.s（编译器 $(command -v "$COMPILER")，out=$out）" >&2
      find "$out" -name '*.s' 2>/dev/null | head -5 >&2
      tail -20 "$work/log-$i" >&2
    else
      echo "native-codegen-determinism: 产码随运行抖动，见 gh#1275" >&2
    fi
    exit 1
  fi
  s_manifest "$out/vunac" >"$work/manifest-$i"
  if [ -z "$first" ]; then
    first="$work/manifest-$i"
  elif ! cmp -s "$first" "$work/manifest-$i"; then
    echo "native-codegen-determinism: 第 1 轮与第 $i 轮的 .s 不一致（同一输入产码不确定）" >&2
    diff -u "$first" "$work/manifest-$i" | head -20 >&2 || true
    echo "native-codegen-determinism: 见 gh#1275" >&2
    exit 1
  fi
  i=$((i + 1))
done

echo "native-codegen-determinism: runs=$RUNS opt=$OPT worker_drop=$EXPECT_DROP distinct=1 failed=0"

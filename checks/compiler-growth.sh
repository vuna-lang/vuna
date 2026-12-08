#!/bin/sh
# vunac-growth：编译器**增长率**门槛。
#
# 合成「N 个同形定义」的探针，分别用独立进程、**独立空 `VUNA_PKG_STATE`** 跑 `vuna check`；
# 断言相邻档（N→2N）的墙钟比不超过阈值。绝对时间跨机器不可比，但**增长率**可比：
# 线性路径的比值 ≈2；出现 n²/n³ 或逐档翻倍时会明显越界。这是对
# `bench/compiler.sh --check`（同机绝对基线，软/硬阈值）的补充，进 `checks` 门禁。
#
# 为什么显式隔离 `VUNA_PKG_STATE`：`TMPDIR` 只影响 AST 缓存，**接口对象在
# `VUNA_PKG_STATE`**；devShell 里本地跑时 `VUNA_PKG_STATE` 是已预热的 `.local/store`，于是各档
# 共享热 store，读数被磨平（同一二进制在 N=8000 上是 400 ms 还是 2.2 s 完全取决于这一点）。
# CI 的 mkCheck 没有 `VUNA_PKG_STATE`、`HOME=/homeless-shelter`，天然落在
# `$TMPDIR/vuna-store`；本地必须显式喂空目录才能复现同一口径。
#
# 上限取 N=8000：n² 段（codegen 分组）在 4000 档还只是 2.3×，到 8000 才越过门槛
# （500/1000/2000/4000/8000 = 163/197/318/735/2230 ms，8000 档 3.03×）。
# 阈值留了噪声余量（短探针里进程启动 + 固定加载占相当比例；串行 flake 实测同一二进制
# 在 2.30–2.40 间抖动，故取 2.5）；校准依据见
# docs/reference/performance.md §5。可用 `VUNA_GROWTH_MAX_RATIO_MILLI`（千分比）临时覆盖。
set -eu
out=${1:?usage: compiler-growth.sh OUT}
: "${VUNA:?VUNA 未设置}"

MAX_RATIO_MILLI=${VUNA_GROWTH_MAX_RATIO_MILLI:-2500}
BASE=$PWD/packages/base
work=$(mktemp -d "${TMPDIR:-/tmp}/vuna-growth.XXXXXX")
trap 'rm -rf "$work"' EXIT INT TERM

probe="$work/probe"
mkdir -p "$probe"
printf '[package]\nname = "growth-probe"\n\n[dependencies]\nvuna-base = "%s"\n' "$BASE" >"$probe/vuna.toml"

gen_probe() { # n file
  n=$1 file=$2
  : >"$file"
  i=1
  while [ "$i" -le "$n" ]; do
    printf 'f%s : Int\nf%s = %s\n' "$i" "$i" "$i" >>"$file"
    i=$((i + 1))
  done
}

gen_deep_probe() { # depth file —— `x : Maybe (Maybe … Int)`，层数 = depth
  depth=$1 file=$2
  ty=Int
  i=0
  while [ "$i" -lt "$depth" ]; do
    ty="Maybe ($ty)"
    i=$((i + 1))
  done
  printf 'import Base\n\nx : %s\nx = Nothing\n' "$ty" >"$file"
}

gen_nat_probe() { # n file —— `main : Nat` 字面量；Core 里是 canonical `TNat`
  n=$1 file=$2
  printf 'import Base\n\nmain : Nat\nmain = %s\n' "$n" >"$file"
}

gen_nat_index_probe() { # n file —— 类型层 `Vec n Int` 索引；不得按字面量展开成链
  n=$1 file=$2
  printf 'import Base.Data.Vec as Vec\n\nf : Vec %s Int -> Vec %s Int\nf x = x\n' "$n" "$n" >"$file"
}

gen_nat_pat_probe() { # n file —— 字面量模式与 Succ 混用；矩阵不得展开字面量
  n=$1 file=$2
  printf 'import Base\n\nf : Nat -> Int\nf n =\n  case n of\n    %s => 1\n    Succ k => 2\n    _ => 3\n\nmain : Int\nmain = f 0\n' "$n" >"$file"
}

time_check() { # file -> ms (min of 2 independent cold runs)
  f=$1
  best=999999
  k=0
  while [ "$k" -lt 2 ]; do
    cache=$(mktemp -d "$work/cache.XXXXXX")
    t0=$(date +%s%3N)
    rc=0
    VUNA_PKG_STATE="$cache/store" TMPDIR="$cache" timeout "${VUNA_GROWTH_TIMEOUT:-120}" "$VUNA" check "$f" >"$cache/check.log" 2>&1 || rc=$?
    if [ "$rc" -ne 0 ]; then
      echo "compiler-growth: check failed for $f (rc=$rc, 超时上限 ${VUNA_GROWTH_TIMEOUT:-120}s)" >&2
      sed -n '1,20p' "$cache/check.log" >&2
      exit 1
    fi
    t1=$(date +%s%3N)
    rm -rf "$cache"
    ms=$((t1 - t0))
    [ "$ms" -lt "$best" ] && best=$ms
    k=$((k + 1))
  done
  printf '%s\n' "$best"
}

n=500
prev=""
printf 'compiler-growth: max ratio %s.%03s\n' "$((MAX_RATIO_MILLI / 1000))" "$((MAX_RATIO_MILLI % 1000))"
while [ "$n" -le 8000 ]; do
  f="$probe/p$n.vuna"
  gen_probe "$n" "$f"
  ms=$(time_check "$f")
  if [ -n "$prev" ]; then
    # ratio 用千分比避免浮点：ratio*1000 = ms*1000/prev
    ratio_milli=$((ms * 1000 / prev))
    printf '  N=%-5s %6s ms  (x%s.%s)\n' "$n" "$ms" "$((ratio_milli / 1000))" "$((ratio_milli % 1000))"
    if [ "$ratio_milli" -gt "$MAX_RATIO_MILLI" ]; then
      echo "FAIL: growth ratio $((ratio_milli / 1000)).$((ratio_milli % 1000)) > $((MAX_RATIO_MILLI / 1000)).$((MAX_RATIO_MILLI % 1000)) at N=$n (prev=${prev}ms, cur=${ms}ms)" >&2
      exit 1
    fi
  else
    printf '  N=%-5s %6s ms  (base)\n' "$n" "$ms"
  fi
  prev=$ms
  n=$((n * 2))
done

# 嵌套类型构造子：运行时类型渲染必须随层数线性。渲染器若先把族实参渲染成表交给
# intrinsic 探测、非 intrinsic 族再丢弃这份结果重渲染，每层乘 2（depth 32 就会越过超时）。
deep_prev=""
for depth in 32 64; do
  f="$probe/deep$depth.vuna"
  gen_deep_probe "$depth" "$f"
  ms=$(time_check "$f")
  if [ -n "$deep_prev" ]; then
    ratio_milli=$((ms * 1000 / deep_prev))
    printf '  depth=%-3s %6s ms  (x%s.%03s)\n' "$depth" "$ms" "$((ratio_milli / 1000))" "$((ratio_milli % 1000))"
    if [ "$ratio_milli" -gt "$MAX_RATIO_MILLI" ]; then
      echo "FAIL: 嵌套类型构造子 growth ratio $((ratio_milli / 1000)).$((ratio_milli % 1000)) > $((MAX_RATIO_MILLI / 1000)).$((MAX_RATIO_MILLI % 1000)) at depth=$depth (prev=${deep_prev}ms, cur=${ms}ms)" >&2
      exit 1
    fi
  else
    printf '  depth=%-3s %6s ms  (base)\n' "$depth" "$ms"
  fi
  deep_prev=$ms
done

# Nat 字面量：Core 里是 canonical `TNat`，终止性分析入口直接折回整数；只有开放链
# （`Succ n`）才逐层出现。探针防止字面量再次被物化成构造子链（那会让前向器重写与
# 调用图收集按链长平方增长）。逐档应保持 ≈×1.0–1.2。
nat_prev=""
for n in 10000 20000 40000; do
  f="$probe/nat$n.vuna"
  gen_nat_probe "$n" "$f"
  ms=$(time_check "$f")
  if [ -n "$nat_prev" ]; then
    ratio_milli=$((ms * 1000 / nat_prev))
    printf '  nat N=%-6s %6s ms  (x%s.%s)\n' "$n" "$ms" "$((ratio_milli / 1000))" "$((ratio_milli % 1000))"
    if [ "$ratio_milli" -gt "$MAX_RATIO_MILLI" ]; then
      echo "FAIL: Nat 字面量 growth ratio $((ratio_milli / 1000)).$((ratio_milli % 1000)) > $((MAX_RATIO_MILLI / 1000)).$((MAX_RATIO_MILLI % 1000)) at N=$n (prev=${nat_prev}ms, cur=${ms}ms)" >&2
      exit 1
    fi
  else
    printf '  nat N=%-6s %6s ms  (base)\n' "$n" "$ms"
  fi
  nat_prev=$ms
done

# 类型层 Nat 索引：canonical `VNat` 下与字面量大小无关；旧链形状会按 N 线性增长。
nat_index_prev=""
for n in 10000 100000; do
  f="$probe/natidx$n.vuna"
  gen_nat_index_probe "$n" "$f"
  ms=$(time_check "$f")
  if [ -n "$nat_index_prev" ]; then
    ratio_milli=$((ms * 1000 / nat_index_prev))
    printf '  natidx N=%-6s %6s ms  (x%s.%s)\n' "$n" "$ms" "$((ratio_milli / 1000))" "$((ratio_milli % 1000))"
    if [ "$ratio_milli" -gt "$MAX_RATIO_MILLI" ]; then
      echo "FAIL: Nat index growth ratio $((ratio_milli / 1000)).$((ratio_milli % 1000)) > $((MAX_RATIO_MILLI / 1000)).$((MAX_RATIO_MILLI % 1000)) at N=$n (prev=${nat_index_prev}ms, cur=${ms}ms)" >&2
      exit 1
    fi
  else
    printf '  natidx N=%-6s %6s ms  (base)\n' "$n" "$ms"
  fi
  nat_index_prev=$ms
done

# Nat 字面量模式：矩阵按 Zero/Succ 视图消费，不展开成长链。
nat_pat_prev=""
for n in 10000 100000; do
  f="$probe/natpat$n.vuna"
  gen_nat_pat_probe "$n" "$f"
  ms=$(time_check "$f")
  if [ -n "$nat_pat_prev" ]; then
    ratio_milli=$((ms * 1000 / nat_pat_prev))
    printf '  natpat N=%-6s %6s ms  (x%s.%s)\n' "$n" "$ms" "$((ratio_milli / 1000))" "$((ratio_milli % 1000))"
    if [ "$ratio_milli" -gt "$MAX_RATIO_MILLI" ]; then
      echo "FAIL: Nat pattern growth ratio $((ratio_milli / 1000)).$((ratio_milli % 1000)) > $((MAX_RATIO_MILLI / 1000)).$((MAX_RATIO_MILLI % 1000)) at N=$n (prev=${nat_pat_prev}ms, cur=${ms}ms)" >&2
      exit 1
    fi
  else
    printf '  natpat N=%-6s %6s ms  (base)\n' "$n" "$ms"
  fi
  nat_pat_prev=$ms
done

touch "$out/ok"

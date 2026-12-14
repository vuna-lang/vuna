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
# 单文件「N 个同形定义」那一节的相邻档只打印、不做门槛：它每翻一倍会跨一次 minor heap
# 回收台阶，实测同一二进制在 2.43 / 2.73 / 3.16 之间跳（本地 / 两次 CI）。硬门槛取
# N=2000 -> 8000 的 4x 窗口（线性 ≈4、n² ≈16，实测 ~4.5–5.9）；其余探针（深度 / Nat）
# 仍按相邻档断言，阈值 3.0 留了噪声余量。校准依据见
# docs/reference/tooling/performance.md §5。可用 `VUNA_GROWTH_MAX_RATIO_MILLI` /
# `VUNA_GROWTH_MAX_WINDOW_MILLI`（千分比）临时覆盖。
#
# 同一批运行还读 `VUNA_NATIVE_GC_LOG` 的堆读数（不需要 cc 或 `/usr/bin/time`）：
# `mapped` 只增不减，是进程峰值堆足迹的上界，按同样的千分比门槛断言（线性 ≈2，
# 阈值 3.0，可用 `VUNA_GROWTH_MAX_HEAP_RATIO_MILLI` 覆盖）；`live` 只取整堆回收的
# 读数，两者相除是碎片读数（见 `mods=` 行）。
set -eu
out=${1:?usage: compiler-growth.sh OUT}
: "${VUNAC:?VUNAC 未设置}"

MAX_RATIO_MILLI=${VUNA_GROWTH_MAX_RATIO_MILLI:-3000}
# 单文件 N 序列的硬门槛（4x 窗口）见文件头。
MAX_WINDOW_MILLI=${VUNA_GROWTH_MAX_WINDOW_MILLI:-8000}
MAX_HEAP_RATIO_MILLI=${VUNA_GROWTH_MAX_HEAP_RATIO_MILLI:-3000}
BASE=$PWD/packages/shared/base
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

# 一个包，lib/ 下 N 个同形模块（data + case + 两个定义）：模块之间的 AST / Core /
# 接口编码互不引用，所以每个模块的瞬时工作集都是独立的一段分配。
gen_module_probe() { # dir n
  dir=$1 n=$2
  rm -rf "$dir"
  mkdir -p "$dir/lib"
  {
    printf '[package]\nname = "mem-probe"\n\n[dependencies]\nvuna-base = "%s"\n\n[export]\nmodules = [\n' "$BASE"
    i=1
    while [ "$i" -le "$n" ]; do
      printf '  "M%s",\n' "$i"
      i=$((i + 1))
    done
    printf ']\n'
  } >"$dir/vuna.toml"
  i=1
  while [ "$i" -le "$n" ]; do
    {
      printf 'module M%s where\n\nimport Base\n\n' "$i"
      printf 'data Shape%s\n  = Circle%s\n  | Square%s\n  | Triangle%s\n\n' "$i" "$i" "$i" "$i"
      printf 'area%s : Shape%s -> Int\narea%s s =\n  case s of\n    Circle%s => 1\n    Square%s => 2\n    Triangle%s => 3\n\n' "$i" "$i" "$i" "$i" "$i" "$i"
      printf 'label%s : Shape%s -> String\nlabel%s s =\n  case s of\n    Circle%s => "c"\n    Square%s => "s"\n    Triangle%s => "t"\n\n' "$i" "$i" "$i" "$i" "$i" "$i"
      printf 'g%s : Int\ng%s = area%s Circle%s + %s\n' "$i" "$i" "$i" "$i" "$i"
    } >"$dir/lib/M$i.vuna"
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

# 一次冷 check 的读数写进 MC_MS / MC_MAPPED / MC_LIVE（取三次独立冷运行里最快的那次）。
# MC_MAPPED 是堆**已映射字节**的高水位：堆段只增不减，所以它就是进程峰值堆足迹的上界
# （RSS = 已触碰的栈页 + 已触碰的堆页 ≤ 栈容量 + mapped）。`VUNA_NATIVE_GC_LOG` 的
# `gc …` 行是唯一不需要额外工具就能拿到的堆读数（`/usr/bin/time` 不保证存在）。
# MC_LIVE 只取整堆回收（gen=full）的读数——年轻代回收把老代里不可达的块也算进 live，
# 不能当可达量；两者相除就是「空闲但不可复用」的比例。
MC_MS=0 MC_MAPPED=0 MC_LIVE=0
time_check() { # file
  f=$1
  best=999999
  bestmap=0
  bestlive=0
  k=0
  # 3 次取最小：宿主负载（并行 check、别的构建）会把单次读数抬高几成，最小值最接近
  # 无竞争口径；堆读数在同一次运行里采，跟着最小值一起取。
  while [ "$k" -lt 3 ]; do
    cache=$(mktemp -d "$work/cache.XXXXXX")
    t0=$(date +%s%3N)
    rc=0
    VUNA_PKG_STATE="$cache/store" TMPDIR="$cache" VUNA_NATIVE_GC_LOG=1 \
      timeout "${VUNA_GROWTH_TIMEOUT:-120}" "$VUNAC" check "$f" >"$cache/check.log" 2>"$cache/gc.log" || rc=$?
    if [ "$rc" -ne 0 ]; then
      echo "compiler-growth: check failed for $f (rc=$rc, 超时上限 ${VUNA_GROWTH_TIMEOUT:-120}s)" >&2
      sed -n '1,20p' "$cache/check.log" >&2
      sed -n '1,20p' "$cache/gc.log" >&2
      exit 1
    fi
    t1=$(date +%s%3N)
    mapped=$(awk '
      / gc n=/ {
        for (i = 1; i <= NF; i++) {
          split($i, kv, "=")
          if (kv[1] == "mapped" && kv[2] + 0 > m) m = kv[2] + 0
        }
      }
      END { printf "%d", m + 0 }
    ' "$cache/gc.log")
    live=$(awk '
      / gc n=/ && / gen=full / {
        for (i = 1; i <= NF; i++) {
          split($i, kv, "=")
          if (kv[1] == "live" && kv[2] + 0 > l) l = kv[2] + 0
        }
      }
      END { printf "%d", l + 0 }
    ' "$cache/gc.log")
    rm -rf "$cache"
    ms=$((t1 - t0))
    if [ "$ms" -lt "$best" ]; then
      best=$ms
      bestmap=$mapped
      bestlive=$live
    fi
    k=$((k + 1))
  done
  MC_MS=$best
  MC_MAPPED=$bestmap
  MC_LIVE=$bestlive
}

printf 'compiler-growth: max ratio %s.%03d, heap max ratio %s.%03d\n' \
  "$((MAX_RATIO_MILLI / 1000))" "$((MAX_RATIO_MILLI % 1000))" \
  "$((MAX_HEAP_RATIO_MILLI / 1000))" "$((MAX_HEAP_RATIO_MILLI % 1000))"

# 模块规模：每模块的 token / AST / Core / 接口编码在同一进程里先后出现，前一模块释放的
# 块能否被后一模块复用决定 mapped 是否随模块数线性。碎片比（mapped / 整堆回收后的可达
# 字节）是「空闲但不可复用」的比例，随这一节一起打印，供堆回收改动验收时对齐。
# 这一节放在墙钟门禁之前：墙钟受宿主负载影响，堆读数不受，先打印出来。
# `check <package-dir>` 默认 `--lib`，所以这里传目录即可。
mod_prev_map=0
for n in 100 200 400; do
  gen_module_probe "$probe/mods$n" "$n"
  time_check "$probe/mods$n"
  ms=$MC_MS
  if [ "$mod_prev_map" -gt 0 ]; then
    map_milli=$((MC_MAPPED * 1000 / mod_prev_map))
  else
    map_milli=0
  fi
  if [ "$MC_LIVE" -gt 0 ]; then
    frag_milli=$((MC_MAPPED * 1000 / MC_LIVE))
    printf '  mods=%-4s %6s ms %5s MB mapped, 可达 %s MB, 碎片 x%s.%02d\n' \
      "$n" "$ms" "$((MC_MAPPED / 1048576))" "$((MC_LIVE / 1048576))" \
      "$((frag_milli / 1000))" "$((frag_milli % 1000 / 10))"
  else
    printf '  mods=%-4s %6s ms %5s MB mapped, 无整堆回收读数\n' "$n" "$ms" "$((MC_MAPPED / 1048576))"
  fi
  if [ "$mod_prev_map" -gt 0 ] && [ "$map_milli" -gt "$MAX_HEAP_RATIO_MILLI" ]; then
    echo "FAIL: 模块规模 heap mapped growth ratio $((map_milli / 1000)).$((map_milli % 1000)) > $((MAX_HEAP_RATIO_MILLI / 1000)).$((MAX_HEAP_RATIO_MILLI % 1000)) at mods=$n (prev=${mod_prev_map}B, cur=${MC_MAPPED}B)" >&2
    exit 1
  fi
  mod_prev_map=$MC_MAPPED
done

# 单文件全量定义：整条 check 的墙钟增长率（同一份源码里 N 个同形定义）。
n=500
prev=""
prev_map=0
win_first_ms=0
while [ "$n" -le 8000 ]; do
  f="$probe/p$n.vuna"
  gen_probe "$n" "$f"
  time_check "$f"
  ms=$MC_MS
  if [ -n "$prev" ]; then
    # ratio 用千分比避免浮点：ratio*1000 = ms*1000/prev
    ratio_milli=$((ms * 1000 / prev))
    printf '  N=%-5s %6s ms  (x%s.%03d)\n' "$n" "$ms" "$((ratio_milli / 1000))" "$((ratio_milli % 1000))"
  else
    printf '  N=%-5s %6s ms  (base)\n' "$n" "$ms"
  fi
  if [ "$n" = 2000 ]; then win_first_ms=$ms; fi
  # 堆映射增长率：段只增不减、跨尺寸类不合并，所以「上一档释放的块能不能被这一档复用」
  # 直接表现为 mapped 是否按比例翻倍。这条与墙钟分开，因为堆高水位不受 CPU 竞争影响。
  if [ "$prev_map" -gt 0 ]; then
    map_milli=$((MC_MAPPED * 1000 / prev_map))
    printf '  N=%-5s %6s MB mapped, 可达 %s MB  (heap x%s.%03d)\n' \
      "$n" "$((MC_MAPPED / 1048576))" "$((MC_LIVE / 1048576))" "$((map_milli / 1000))" "$((map_milli % 1000))"
    if [ "$map_milli" -gt "$MAX_HEAP_RATIO_MILLI" ]; then
      echo "FAIL: heap mapped growth ratio $((map_milli / 1000)).$((map_milli % 1000)) > $((MAX_HEAP_RATIO_MILLI / 1000)).$((MAX_HEAP_RATIO_MILLI % 1000)) at N=$n (prev=${prev_map}B, cur=${MC_MAPPED}B)" >&2
      exit 1
    fi
  else
    printf '  N=%-5s %6s MB mapped, 可达 %s MB  (heap base)\n' "$n" "$((MC_MAPPED / 1048576))" "$((MC_LIVE / 1048576))"
  fi
  prev=$ms
  prev_map=$MC_MAPPED
  n=$((n * 2))
done

if [ "$win_first_ms" -gt 0 ]; then
  win_milli=$((prev * 1000 / win_first_ms))
  printf '  N=2000 -> N=8000  4x window  (x%s.%03d, max %s.%03d)\n' \
    "$((win_milli / 1000))" "$((win_milli % 1000))" \
    "$((MAX_WINDOW_MILLI / 1000))" "$((MAX_WINDOW_MILLI % 1000))"
  if [ "$win_milli" -gt "$MAX_WINDOW_MILLI" ]; then
    echo "FAIL: growth 4x window ratio $((win_milli / 1000)).$((win_milli % 1000)) > $((MAX_WINDOW_MILLI / 1000)).$((MAX_WINDOW_MILLI % 1000)) at N=2000 -> 8000 (first=${win_first_ms}ms, last=${prev}ms)" >&2
    exit 1
  fi
fi

# 嵌套类型构造子：运行时类型渲染必须随层数线性。渲染器若先把族实参渲染成表交给
# intrinsic 探测、非 intrinsic 族再丢弃这份结果重渲染，每层乘 2（depth 32 就会越过超时）。
deep_prev=""
for depth in 32 64; do
  f="$probe/deep$depth.vuna"
  gen_deep_probe "$depth" "$f"
  time_check "$f"
  ms=$MC_MS
  if [ -n "$deep_prev" ]; then
    ratio_milli=$((ms * 1000 / deep_prev))
    printf '  depth=%-3s %6s ms  (x%s.%03d)\n' "$depth" "$ms" "$((ratio_milli / 1000))" "$((ratio_milli % 1000))"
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
  time_check "$f"
  ms=$MC_MS
  if [ -n "$nat_prev" ]; then
    ratio_milli=$((ms * 1000 / nat_prev))
    printf '  nat N=%-6s %6s ms  (x%s.%03d)\n' "$n" "$ms" "$((ratio_milli / 1000))" "$((ratio_milli % 1000))"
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
  time_check "$f"
  ms=$MC_MS
  if [ -n "$nat_index_prev" ]; then
    ratio_milli=$((ms * 1000 / nat_index_prev))
    printf '  natidx N=%-6s %6s ms  (x%s.%03d)\n' "$n" "$ms" "$((ratio_milli / 1000))" "$((ratio_milli % 1000))"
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
  time_check "$f"
  ms=$MC_MS
  if [ -n "$nat_pat_prev" ]; then
    ratio_milli=$((ms * 1000 / nat_pat_prev))
    printf '  natpat N=%-6s %6s ms  (x%s.%03d)\n' "$n" "$ms" "$((ratio_milli / 1000))" "$((ratio_milli % 1000))"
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

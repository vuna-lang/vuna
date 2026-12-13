#!/bin/sh
# vuna-resolve-chain-growth：名字收集对**长中缀链**的增长率门槛。
#
# 重排后的左结合链是左嵌套（`((a+b)+c)+…`）。`unusedImportWarnings` 的引用名收集如果
# 按层 `append (左子结果) …`，复制量随链深度平方增长；合成 `g = 1 + 1 + …`（N 项）的
# 单文件探针，读 trace 里 `vuna.resolve.warn` 各次 span 的 `allocWords` 之和，相邻档
# （N→2N）比值有上界（默认 2.5，与其它增长率门槛同一噪声余量）。线性 ≈2、逐层复制 ≈4。
#
# 为什么断言**分配量**而不是墙钟：这条探针的 span 时间在 2k→4k 会跨过 minor heap 台阶
# ——探针 AST 还年轻时留在 8 MB 年轻代里，被提升（promoted）之后落在刚映射的 major
# chunk 上，第一次遍历付一次冷页 / TLB 成本。把同一次 warn 里的同名遍历连做两遍实测
# 4000 项：首次 1.1–1.7 ms、第二遍 0.30–0.50 ms（两遍分配量完全相同），也就是说
# **同一份线性工作**的首次遍历可以被内存层级放大 3–4 倍，墙钟比值在那里没有可比性；
# 分配量只随复制量增长，与 GC 节奏、cache/TLB 阈值无关。
#
# 为什么单独一条：这项成本只在长链上显形，真实源码受 100 列格式化约束、链很短，
# `compiler-growth` 那类「N 个同形定义」的探针看不见它。可用
# `VUNA_RESOLVE_CHAIN_MAX_RATIO_MILLI` 覆盖阈值。
set -eu
out=${1:?usage: resolve-chain-growth.sh OUT}
: "${VUNAC:?VUNAC 未设置}"

MAX_RATIO_MILLI=${VUNA_RESOLVE_CHAIN_MAX_RATIO_MILLI:-2500}
BASE=$PWD/packages/shared/base
work=$(mktemp -d "${TMPDIR:-/tmp}/vuna-resolve-chain.XXXXXX")
trap 'rm -rf "$work"' EXIT INT TERM
mkdir -p "$out"
out=$(CDPATH= cd -- "$out" && pwd)

# 探针自带 manifest：否则会按 cwd 的 workspace manifest 解析，沙箱里缺成员目录会
# 报 PKG_MissingManifest（与 compiler-growth / frontend-growth 同一做法）。
probe="$work/probe"
mkdir -p "$probe"
printf '[package]\nname = "chain-probe"\n\n[dependencies]\nvuna-base = "%s"\n' "$BASE" >"$probe/vuna.toml"

gen_probe() { # n file
  n=$1 file=$2
  printf 'g : Int\ng = 1' >"$file"
  i=1
  while [ "$i" -lt "$n" ]; do
    printf ' + 1' >>"$file"
    i=$((i + 1))
  done
  printf '\n' >>"$file"
}

span_us() { # summary-json span-name -> µs（缺失输出空串）
  grep -o "{\"name\":\"$2\"[^}]*}" "$1" | sed -n 's/.*"totalUs":\([0-9][0-9]*\).*/\1/p' | head -1
}

span_words() { # trace span-name -> 该 span 全部 X 事件的 allocWords 之和（缺失输出空串）
  lines=$(grep "\"name\":\"$2\"" "$1" || true)
  [ -n "$lines" ] || return 0
  printf '%s\n' "$lines" | grep -o '"allocWords":[0-9]*' | sed 's/.*://' |
    awk '{ n += $1 } END { printf "%d", n }'
}

best_case() { # file -> "<allocWords> <µs>"（两次独立冷跑取分配量最小的一次）
  f=$1
  best_w=999999999999
  best_us=0
  k=0
  while [ "$k" -lt 2 ]; do
    cache=$(mktemp -d "$work/cache.XXXXXX")
    dir="$cache/trace"
    VUNA_PKG_STATE="$cache/store" TMPDIR="$cache" VUNA_OBS=1 VUNA_OBS_DIR="$dir" \
      "$VUNAC" check "$f" >"$cache/check.out" 2>&1 || {
      echo "resolve-chain-growth: check failed for $f" >&2
      cat "$cache/check.out" >&2
      exit 1
    }
    trace=$(find "$dir" -name '*.jsonl' -type f | head -1)
    [ -n "$trace" ] || {
      echo "resolve-chain-growth: no trace produced for $f" >&2
      exit 1
    }
    "$VUNA_DEV" obs summarize --json "$trace" >"$cache/summary.json" 2>"$cache/summary.err" || {
      echo "resolve-chain-growth: obs summarize --json failed for $f" >&2
      cat "$cache/summary.err" >&2
      exit 1
    }
    w=$(span_words "$trace" vuna.resolve.warn)
    [ -n "$w" ] || {
      echo "resolve-chain-growth: trace misses the vuna.resolve.warn span" >&2
      exit 1
    }
    us=$(span_us "$cache/summary.json" vuna.resolve.warn)
    [ -n "$us" ] || {
      echo "resolve-chain-growth: trace misses the vuna.resolve.warn span" >&2
      exit 1
    }
    if [ "$w" -lt "$best_w" ]; then
      best_w=$w
    fi
    if [ "$us" -lt "$best_us" ] || [ "$best_us" -eq 0 ]; then
      best_us=$us
    fi
    rm -rf "$cache"
    k=$((k + 1))
  done
  printf '%s %s\n' "$best_w" "$best_us"
}

# 相邻档比值（避免浮点：a/b ≤ MAX/1000）。
check_ratio() { # label prev cur
  label=$1 prev=$2 cur=$3
  [ "$prev" -gt 0 ] || return 0
  if [ $((cur * 1000)) -gt $((prev * MAX_RATIO_MILLI)) ]; then
    echo "resolve-chain-growth: $label grew $prev -> $cur (ratio $((cur * 100)) / 100, max $((MAX_RATIO_MILLI / 1000)).$((MAX_RATIO_MILLI % 1000 / 100))x)" >&2
    return 1
  fi
  return 0
}

report="$out/resolve-chain-growth.txt"
: >"$report"
prev_n=0
prev_w=0
for n in 2000 4000 8000; do
  f="$probe/p$n.vuna"
  gen_probe "$n" "$f"
  case_out=$(best_case "$f")
  w=${case_out% *}
  us=${case_out#* }
  printf 'n=%-5s resolve.warn=%sus alloc=%swords\n' "$n" "$us" "$w" | tee -a "$report"
  if [ "$prev_n" -gt 0 ]; then
    check_ratio "vuna.resolve.warn allocWords (n=$prev_n -> $n)" "$prev_w" "$w" || exit 1
  fi
  prev_n=$n
  prev_w=$w
done

echo "resolve-chain-growth: ok (max ratio $((MAX_RATIO_MILLI / 1000)).$((MAX_RATIO_MILLI % 1000 / 100))x, report in $report)"
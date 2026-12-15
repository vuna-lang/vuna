#!/bin/sh
# vuna-lint-growth：`dollar-application` 在右尾应用链上的增长率门槛。
#
# 合成 N 个同形定义 `fN = g (g (g N))`（每条折出 2 个 `$`），用独立进程跑
# `vuna-lint lint --no-config --select dollar-application`，断言相邻档（N→2N）的墙钟比
# 不超过阈值。线性路径的比值 ≈2；每次切片都从 token 流头部扫描的 n² 实现会到 ≈5。
# 阈值默认 3.0，可用 `VUNA_LINT_GROWTH_MAX_RATIO_MILLI` 覆盖（千分比）。
#
# 探针先确认 N=1000 确实报出 1000 条 finding：规则若因剪枝漏报，读数会失真。
set -eu
out=${1:?usage: vuna-lint-growth.sh OUT}
: "${VUNA_LINT:?VUNA_LINT 未设置}"

MAX_RATIO_MILLI=${VUNA_LINT_GROWTH_MAX_RATIO_MILLI:-3000}
work=$(mktemp -d "${TMPDIR:-/tmp}/vuna-lint-growth.XXXXXX")
trap 'rm -rf "$work"' EXIT INT TERM

# 探针文件：`g` 是普通函数，`g (g (g n))` 是右尾应用脊柱。
gen_probe() { # n file
  n=$1 file=$2
  {
    printf 'module Probe where\n\n'
    printf 'g : Int -> Int\n'
    printf 'g x = x\n\n'
    i=1
    while [ "$i" -le "$n" ]; do
      printf 'f%s : Int\nf%s = g (g (g %s))\n' "$i" "$i" "$i"
      i=$((i + 1))
    done
  } >"$file"
}

# 单档计时（两次取最小）。lint 有 finding 时 rc=1，是预期结果。
time_lint() { # file -> ms
  f=$1
  best=999999
  k=0
  while [ "$k" -lt 2 ]; do
    t0=$(date +%s%3N)
    rc=0
    timeout "${VUNA_LINT_GROWTH_TIMEOUT:-120}" "$VUNA_LINT" lint --no-config --select dollar-application "$f" >"$work/lint.log" 2>&1 || rc=$?
    if [ "$rc" -ne 0 ] && [ "$rc" -ne 1 ]; then
      echo "vuna-lint-growth: lint failed for $f (rc=$rc)" >&2
      sed -n '1,20p' "$work/lint.log" >&2
      exit 1
    fi
    t1=$(date +%s%3N)
    ms=$((t1 - t0))
    [ "$ms" -lt "$best" ] && best=$ms
    k=$((k + 1))
  done
  printf '%s\n' "$best"
}

printf 'vuna-lint-growth: max ratio %d.%03d\n' "$((MAX_RATIO_MILLI / 1000))" "$((MAX_RATIO_MILLI % 1000))"
n=1000
prev=""
while [ "$n" -le 8000 ]; do
  f="$work/p$n.vuna"
  gen_probe "$n" "$f"
  ms=$(time_lint "$f")
  found=$(grep -c LN_DollarApplication "$work/lint.log" || true)
  if [ "$n" -eq 1000 ] && [ "$found" -ne "$n" ]; then
    echo "FAIL: 探针在 N=$n 只报出 $found 条 finding（期望 $n）；规则没有真正遍历脊柱" >&2
    exit 1
  fi
  if [ -n "$prev" ]; then
    ratio_milli=$((ms * 1000 / prev))
    printf '  N=%-5s %6s ms  (x%d.%03d) findings=%s\n' "$n" "$ms" "$((ratio_milli / 1000))" "$((ratio_milli % 1000))" "$found"
    if [ "$ratio_milli" -gt "$MAX_RATIO_MILLI" ]; then
      echo "FAIL: growth ratio $((ratio_milli / 1000)).$((ratio_milli % 1000)) > $((MAX_RATIO_MILLI / 1000)).$((MAX_RATIO_MILLI % 1000)) at N=$n (prev=${prev}ms, cur=${ms}ms)" >&2
      exit 1
    fi
  else
    printf '  N=%-5s %6s ms  (base) findings=%s\n' "$n" "$ms" "$found"
  fi
  prev=$ms
  n=$((n * 2))
done

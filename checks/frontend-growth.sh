#!/bin/sh
# vuna-frontend-growth：前端（词法 / 语法分析 / trivia + 格式化）的**增长率**门槛。
#
# 合成「N 个同形定义」的单文件探针，每轮按档交错、各档用独立进程与独立空
# `VUNA_PKG_STATE` 跑五次（见文末采样循环）：
#   1. `vuna check` + `VUNA_OBS=1`：从 trace 里取 `vuna.parse.lex` / `vuna.parse.syntax`
#      的 `totalUs`（`docs/reference/observability.md` §3.3 的插桩点）；
#   2. `vuna fmt --check`：覆盖第二条词法通道（注释）与渲染，是工具侧真实路径。
#
# 断言（绝对时间跨机器不可比，增长率可比）：三条读数都只作 **8000→32000 的 4x 窗口**
# 断言（≤ 8；线性 ≈4、n² ≈16）。小档（2k→8k）会跨过一次 minor heap 回收台阶，相邻档
# 比值被抬到 2.5–3.4（实测 fmt --check 2.15 / 2.57 / 1.96 / 2.03 逐档，台阶那个窗口
# 就落在中间），和 n² 分不开，只打印作诊断、不做门槛。
# 可用 `VUNA_FRONTEND_MAX_OVERALL_MILLI` 覆盖 4x 窗口的上限。
#
# 计时口径是 **CPU**，不是墙钟：trace 里的 `totalUs` 是墙钟，`checks` 门禁 并发构建
# 其他 check 时会把它拉长（越大越长的探针越容易撞上，产生假回归）。这里用同一进程窗口的
# `times` 子进程 CPU / 墙钟比例把 span 折算成 CPU 时间，`fmt --check` 也直接取 CPU 时间；
# CPU 只随真实工作量增长，增长率仍可比。
#
# 为什么单独一条：`compiler-growth` 看的是整条 check 的墙钟，前端只占其中几个百分点，
# n² 的前端会被精化的固定成本掩盖；这里把 lex / syntax / fmt 的读数直接拿出来比。
set -eu
out=${1:?usage: frontend-growth.sh OUT}
: "${VUNAC:?VUNAC 未设置}"
: "${VUNA_FMT:?VUNA_FMT 未设置}"

MAX_OVERALL_MILLI=${VUNA_FRONTEND_MAX_OVERALL_MILLI:-8000}
BASE=$PWD/packages/shared/base
work=$(mktemp -d "${TMPDIR:-/tmp}/vuna-frontend-growth.XXXXXX")
trap 'rm -rf "$work"' EXIT INT TERM
mkdir -p "$out"
out=$(CDPATH= cd -- "$out" && pwd)

# 探针自带 manifest：否则会按 cwd 的 /build/vuna.toml（workspace）解析，沙箱里
# 缺少 workspace 成员目录时会报 PKG_MissingManifest（与 compiler-growth 同一做法）。
probe="$work/probe"
mkdir -p "$probe"
printf '[package]\nname = "frontend-probe"\n\n[dependencies]\nvuna-base = "%s"\n' "$BASE" >"$probe/vuna.toml"

gen_probe() { # n file
  n=$1 file=$2
  : >"$file"
  i=1
  while [ "$i" -le "$n" ]; do
    # 顶层声明之间 fmt 要求一个空行；文件末尾不留空行（否则 --check 会要重排）。
    if [ "$i" -gt 1 ]; then printf '\n' >>"$file"; fi
    printf 'f%s : Int\nf%s = %s\n' "$i" "$i" "$i" >>"$file"
    i=$((i + 1))
  done
}

span_us() { # summary-json span-name -> µs（缺失输出空串）
  grep -o "{\"name\":\"$2\"[^}]*}" "$1" | sed -n 's/.*"totalUs":\([0-9][0-9]*\).*/\1/p' | head -1
}

stamp_times() { # file —— 保存 shell 的子进程累计时间（第 2 行）
  times >"$1"
}

child_cpu_ms() { # file -> 子进程 user+sys 毫秒
  awk 'NR == 2 {
    ms = 0
    for (i = 1; i <= NF; i++) {
      split($i, p, "m")
      s = p[2]
      sub(/s$/, "", s)
      ms += p[1] * 60000 + s * 1000
    }
    printf "%d\n", ms
  }
  END { if (NR < 2) print 0 }' "$1"
}

one_us() { # file -> "lex syntax"（单次独立冷跑，span 折算成 CPU µs）
  f=$1
  cache=$(mktemp -d "$work/cache.XXXXXX")
  dir="$cache/trace"
  stamp_times "$cache/times-before"
  t0=$(date +%s%3N)
  VUNA_PKG_STATE="$cache/store" TMPDIR="$cache" VUNA_OBS=1 VUNA_OBS_DIR="$dir" \
    "$VUNAC" check "$f" >"$cache/check.out" 2>&1 || {
    echo "frontend-growth: check failed for $f" >&2
    cat "$cache/check.out" >&2
    exit 1
  }
  t1=$(date +%s%3N)
  stamp_times "$cache/times-after"
  wall_ms=$((t1 - t0))
  cpu_ms=$(($(child_cpu_ms "$cache/times-after") - $(child_cpu_ms "$cache/times-before")))
  # 用这个进程窗口的 CPU 占比把墙钟 span 折算成 CPU 时间。CPU 不应超过墙钟；
  # 读数异常（时钟精度 / 子进程统计）时退回墙钟，宁可噪声也不除零。
  [ "$wall_ms" -le 0 ] && wall_ms=1
  if [ "$cpu_ms" -le 0 ] || [ "$cpu_ms" -gt "$wall_ms" ]; then
    cpu_ms=$wall_ms
  fi
  trace=$(find "$dir" -name '*.jsonl' -type f | head -1)
  [ -n "$trace" ] || {
    echo "frontend-growth: no trace produced for $f" >&2
    exit 1
  }
  "$VUNA_DEV" obs summarize --json "$trace" >"$cache/summary.json" 2>"$cache/summary.err" || {
    echo "frontend-growth: obs summarize --json failed for $f" >&2
    cat "$cache/summary.err" >&2
    exit 1
  }
  lex=$(span_us "$cache/summary.json" vuna.parse.lex)
  syn=$(span_us "$cache/summary.json" vuna.parse.syntax)
  [ -n "$lex" ] && [ -n "$syn" ] || {
    echo "frontend-growth: trace misses vuna.parse.lex / vuna.parse.syntax spans" >&2
    exit 1
  }
  lex=$((lex * cpu_ms / wall_ms))
  syn=$((syn * cpu_ms / wall_ms))
  rm -rf "$cache"
  printf '%s %s\n' "$lex" "$syn"
}

one_fmt_ms() { # file -> CPU ms（单次独立冷跑；fmt --check 只做「是否已格式化」判定）
  f=$1
  cache=$(mktemp -d "$work/cache.XXXXXX")
  stamp_times "$cache/times-before"
  VUNA_PKG_STATE="$cache/store" TMPDIR="$cache" "$VUNA_FMT" --check "$f" >"$cache/fmt.out" 2>&1 || {
    echo "frontend-growth: fmt --check failed for $f (probe should be canonical)" >&2
    cat "$cache/fmt.out" >&2
    exit 1
  }
  stamp_times "$cache/times-after"
  ms=$(($(child_cpu_ms "$cache/times-after") - $(child_cpu_ms "$cache/times-before")))
  rm -rf "$cache"
  printf '%s\n' "$ms"
}

update_min() { # file value
  cur=$(cat "$1")
  if [ "$2" -lt "$cur" ]; then printf '%s\n' "$2" >"$1"; fi
}

# 相邻档比值（避免浮点：a/b ≤ MAX/1000）。
# N→4N 的窗口比值（避免浮点：a/b ≤ limit/1000）。
check_overall() { # label first last limit_milli
  label=$1 first=$2 last=$3 limit=$4
  [ "$first" -gt 0 ] || return 0
  if [ $((last * 1000)) -gt $((first * limit)) ]; then
    echo "frontend-growth: $label grew $first -> $last over 4x input (ratio $((last * 100 / first)) / 100, max $((limit / 1000)).$((limit % 1000 / 100))x)" >&2
    return 1
  fi
  return 0
}

report="$out/frontend-growth.txt"
: >"$report"

# 采样必须**按轮交错**：每轮依次跑 2000/4000/8000，再各档取多轮最小值。
# 若先把一档的五次跑完再跑下一档，宿主降频 / 负载漂移只会压慢后测的大档，
# 把相邻档比值拉成假超线性（本机实测 2000→4000 可到 3x，而原始 span 是线性的）。
#
# parse span 的硬门槛用 8000→32000：小档到 8000 之间还有一次 minor heap 回收台阶，
# 台阶之上同形定义的比值才落回线性；32000 只采 parse，不采 fmt。
ns="2000 4000 8000"
parse_first=8000
parse_last=32000
for n in $ns $parse_last; do
  gen_probe "$n" "$probe/p$n.vuna"
  printf '%s\n' 999999999 >"$work/lex.$n"
  printf '%s\n' 999999999 >"$work/syn.$n"
  printf '%s\n' 999999 >"$work/fmt.$n"
done
k=0
while [ "$k" -lt 5 ]; do
  for n in $ns; do
    f="$probe/p$n.vuna"
    read -r lex syn <<EOF
$(one_us "$f")
EOF
    update_min "$work/lex.$n" "$lex"
    update_min "$work/syn.$n" "$syn"
    fmt_ms=$(one_fmt_ms "$f")
    update_min "$work/fmt.$n" "$fmt_ms"
  done
  read -r lex syn <<EOF
$(one_us "$probe/p$parse_last.vuna")
EOF
  update_min "$work/lex.$parse_last" "$lex"
  update_min "$work/syn.$parse_last" "$syn"
  update_min "$work/fmt.$parse_last" "$(one_fmt_ms "$probe/p$parse_last.vuna")"
  k=$((k + 1))
done

for n in $ns; do
  lex=$(cat "$work/lex.$n")
  syn=$(cat "$work/syn.$n")
  fmt_ms=$(cat "$work/fmt.$n")
  printf 'n=%-5s lex=%sus syntax=%sus fmt-check=%sms\n' "$n" "$lex" "$syn" "$fmt_ms" | tee -a "$report"
done
printf 'n=%-5s lex=%sus syntax=%sus fmt-check=%sms\n' "$parse_last" "$(cat "$work/lex.$parse_last")" "$(cat "$work/syn.$parse_last")" "$(cat "$work/fmt.$parse_last")" | tee -a "$report"
check_overall "parse.lex (n=$parse_first -> $parse_last)" "$(cat "$work/lex.$parse_first")" "$(cat "$work/lex.$parse_last")" "$MAX_OVERALL_MILLI" || exit 1
check_overall "parse.syntax (n=$parse_first -> $parse_last)" "$(cat "$work/syn.$parse_first")" "$(cat "$work/syn.$parse_last")" "$MAX_OVERALL_MILLI" || exit 1
check_overall "fmt --check (n=$parse_first -> $parse_last)" "$(cat "$work/fmt.$parse_first")" "$(cat "$work/fmt.$parse_last")" "$MAX_OVERALL_MILLI" || exit 1

echo "frontend-growth: ok (lex/syntax/fmt 4x window max $((MAX_OVERALL_MILLI / 1000))x, report in $report)"

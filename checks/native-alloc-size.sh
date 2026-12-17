#!/bin/sh
# checks.vuna-native-alloc-size：分配点的**边际文本成本**门槛。
#
# 每个 `bN` 恰好一个 32 字节尺寸类的构造。同一生成器跑两档（8 / 264 个定义），
# 用「(bytes264 - bytes8) / 256」得到每多一个分配点，native `.s` 涨多少字节。
# 这个斜率与 runtime.s、入口、闭包固定成本无关：夹具本身就是回归的形状。
#
# 分配快路径必须是**共享的运行时叶子**（`call rt_alloc16` / `rt_alloc32`），不能
# 在每个调用点展开。展开一次 50 条指令的检查 + 空闲链 + bump 时斜率会到 ~3 KB/点。
#
# 由 vuna-dev checks 调用：cwd 是已暂存的工作树，$1 是输出目录。
set -eu

export LC_ALL=C

OUT=${1:?usage: vuna-native-alloc-size.sh OUT}
: "${VUNAC:?VUNAC 未设置}"

WORK="$OUT/work"
mkdir -p "$WORK"

# 每多一个分配点允许的文本上限（字节）。共享叶子约 1 KB/点；把检查 + 空闲链 +
# bump 展开到调用点会到 ~3 KB/点。
LIMIT=${VUNA_CHECK_NATIVE_ALLOC_MAX_BYTES:-1400}

gen_case() { # n dir
  n=$1 dir=$2
  mkdir -p "$dir/apps"
  printf '[package]\nname = "alloc-slope-%s"\n\n[dependencies]\nvuna-base = "%s/packages/shared/base"\n' \
    "$n" "$(pwd)" >"$dir/vuna.toml"
  {
    printf 'data Box = Box Int\n\n'
    printf 'get : Box -> Int\nget (Box x) = x\n'
    i=0
    sum=""
    while [ "$i" -lt "$n" ]; do
      printf '\nb%s : Int -> Int\nb%s x = get (Box x)\n' "$i" "$i"
      if [ -z "$sum" ]; then sum="b$i 0"; else sum="$sum + b$i 0"; fi
      i=$((i + 1))
    done
    printf '\nmain : Int\nmain = %s\n' "$sum"
  } >"$dir/apps/Main.vuna"
}

measure() { # dir out -> bytes
  dir=$1 out=$2
  "$VUNAC" pack --no-compile --target native --out "$out" "$dir" >"$out.log" 2>&1 || {
    cat "$out.log" >&2
    echo "native-alloc-size: 构建失败" >&2
    exit 1
  }
  find "$out" -name '*.s' -type f -exec cat {} + | wc -c | tr -d ' '
}

gen_case 8 "$WORK/n8"
gen_case 264 "$WORK/n264"

small=$(measure "$WORK/n8" "$WORK/out8")
large=$(measure "$WORK/n264" "$WORK/out264")
slope=$(((large - small) / 256))

printf 'native-alloc-size: 8 -> %s B, 264 -> %s B, slope %s B/alloc-site (limit %s)\n' \
  "$small" "$large" "$slope" "$LIMIT"

if [ "$slope" -gt "$LIMIT" ]; then
  echo "native-alloc-size: 每个分配点的文本成本超过上限（$slope > $LIMIT）" >&2
  exit 1
fi

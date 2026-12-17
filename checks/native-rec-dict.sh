#!/bin/sh
# checks.vuna-native-rec-dict：递归参数化类型上的字典递归方法在 O2 去虚化下不放大。
#
# 形状：`instance Show a => Show (T a)` 的方法体引用 `Show (T a)` 自己的字典。
# `Native.Devirt` 一次命中会把字典构造子的实参（方法体）复制到命中点，而副本里又出现
# 同一个字典的投影；按深度封顶只能限住单遍，下一遍从上一遍的产物重新起算，规模是乘法
# 关系、不收敛——最小复现实测 20 min 内不返回、RSS 13 GB，而 `--opt 1` 是 0.3 s。
# 所以这条检查卡**墙钟上限**：折回去的表现是超时，不是悄悄变慢；同时校验产物输出，
# 保证「不折」只是少一次读字段，程序行为不变。
#
# 用 native 编译器（`src-vunac`）而不是 `$VUNAC`（自举锚点）：suite 夹具跑的是锚点二进制，源码回归必须看
# 当前 codegen 编出来的产物（锚点要等下一次发布 / pin 才带上新实现）。
set -eu

OUT=${1:?usage: native-rec-dict.sh OUT}
: "${VUNA_ALT_NATIVE:?VUNA_ALT_NATIVE 未设置（自举出的 native 编译器）}"
LIMIT=${VUNA_CHECK_REC_DICT_TIMEOUT_SECS:-60}

mkdir -p "$OUT"
WORK="$OUT/work"
mkdir -p "$WORK/app"
printf '[package]\nname = "rec-dict"\n\n[dependencies]\nvuna-base = "%s/packages/shared/base"\n' \
  "$(pwd)" >"$WORK/vuna.toml"
cat >"$WORK/app/Main.vuna" <<'EOF'
module Main where

import Base

data T a : Type where
  L : a -> T a
  N : T a -> T a -> T a

instance Show a => Show (T a) where
  show (L x) = show x
  show (N l r) = show l ++ show r

main : String
main = show (L 1) ++ "/" ++ show (N (L 2) (L 3))
EOF

PACK="$OUT/pack"
mkdir -p "$OUT/tmp"
t0=$(date +%s%3N)
rc=0
VUNA_PKG_STATE="$OUT/state" TMPDIR="$OUT/tmp" timeout "$LIMIT" \
  "$VUNA_ALT_NATIVE" pack --target native --out "$PACK" "$WORK" >"$OUT/pack.log" 2>&1 || rc=$?
t1=$(date +%s%3N)
ms=$((t1 - t0))
if [ "$rc" -eq 124 ]; then
  echo "native-rec-dict: 编译在 ${LIMIT}s 内未返回（字典去虚化对递归字典又放大了）" >&2
  tail -20 "$OUT/pack.log" >&2
  exit 1
fi
if [ "$rc" -ne 0 ]; then
  echo "native-rec-dict: 构建失败 rc=$rc" >&2
  tail -20 "$OUT/pack.log" >&2
  exit 1
fi

PROG="$PACK/bin/rec-dict"
[ -x "$PROG" ] || { echo "native-rec-dict: 没有产物 $PROG" >&2; exit 1; }
got=$("$PROG") || { echo "native-rec-dict: 产物运行失败" >&2; exit 1; }
if [ "$got" != '"1/23"' ]; then
  echo "native-rec-dict: 输出异常：$got" >&2
  exit 1
fi

echo "native-rec-dict: ok (${ms} ms)"

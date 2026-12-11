#!/bin/sh
# checks.ir-module-audit：模块级 lowering 必须与整程序 IR 的模块切片一致。
#
# `vuna audit-ir <pkg>` 对每个模块单独 lowering（共享整程序的 `LwEnv` / `IrShared`），
# 与整程序 unit 的同一模块切片比较定义元数据 / SCC 分区 / 类型声明；跨模块 SCC 单独
# 报告（跨模块 SCC 下模块不能独立成单元）。这里对 `packages/base` 守「无跨模块 SCC +
# 每模块一致」。
set -eu

OUT=${1:?usage: ir-module-audit.sh OUT}
: "${VUNA_SEED:?VUNA_SEED 未设置}"

mkdir -p "$OUT"
work=$(mktemp -d "$OUT/ir-audit.XXXXXX")
trap 'rm -rf "$work"' EXIT INT TERM
mkdir -p "$work/tmp"

if ! TMPDIR="$work/tmp" VUNA_PKG_STATE="$work/store" \
  "$VUNA_SEED" audit-ir packages/base >"$work/out" 2>"$work/err"; then
  echo "ir-module-audit: audit-ir packages/base 失败" >&2
  grep -v ' ok$' "$work/out" | head -20 >&2
  tail -20 "$work/err" >&2
  exit 1
fi

if grep -Eq 'audit-ir .* (diff|error)( |$)' "$work/out"; then
  echo "ir-module-audit: 模块级 lowering 与整程序切片不一致" >&2
  grep -E 'audit-ir .* (diff|error)( |$)' "$work/out" | head -20 >&2
  exit 1
fi

if grep -q 'xmodule$' "$work/out"; then
  echo "ir-module-audit: 存在跨模块 SCC，模块不能独立成单元" >&2
  grep 'audit-ir-scc' "$work/out" >&2
  exit 1
fi

if ! grep -q 'audit-ir-scc cross=0' "$work/out"; then
  echo "ir-module-audit: 跨模块 SCC 计数不是 0" >&2
  grep 'audit-ir-scc' "$work/out" >&2
  exit 1
fi

if ! grep -q '^audit-ir-assembly ok$' "$work/out"; then
  echo "ir-module-audit: 模块装配与整程序 unit 不一致" >&2
  grep 'audit-ir-assembly' "$work/out" >&2
  exit 1
fi

n=$(grep -c '^audit-ir .* ok$' "$work/out")
[ "$n" -gt 0 ] || {
  echo "ir-module-audit: audit-ir 没有输出任何模块" >&2
  exit 1
}

# 模块装配必须与整程序单单元 lowering 产出同一份 native 文本（--no-compile 不链接，
# 不依赖 cc）。`VUNA_IR_ASSEMBLY=0` 是整程序旧路径的对拍开关。
app="$work/app"
mkdir -p "$app/app"
printf '[package]\nname = "ir-assembly"\n\n[dependencies]\nvuna-base = "%s"\n' \
  "$(pwd)/packages/base" > "$app/vuna.toml"
printf 'module Main where\n\nimport Base\n\nmain : Int\nmain = 42\n' > "$app/app/Main.vuna"

VUNA_PKG_STATE="$work/store" "$VUNA_SEED" pack --no-compile --target native --out "$work/asm" "$app" >"$work/asm.log" 2>&1 || {
  cat "$work/asm.log" >&2
  echo "ir-module-audit: 模块装配 pack 失败" >&2
  exit 1
}
VUNA_PKG_STATE="$work/store" VUNA_IR_ASSEMBLY=0 "$VUNA_SEED" pack --no-compile --target native --out "$work/whole" "$app" >"$work/whole.log" 2>&1 || {
  cat "$work/whole.log" >&2
  echo "ir-module-audit: 整程序 pack 失败" >&2
  exit 1
}
if ! diff -r "$work/asm" "$work/whole" >"$work/native.diff"; then
  cat "$work/native.diff" >&2
  echo "ir-module-audit: 模块装配与整程序 native 文本不一致" >&2
  exit 1
fi

echo "ir-module-audit: ok（$n 个模块一致，无跨模块 SCC；native 文本一致）" >&2
#!/bin/sh
# checks.ir-module-audit：模块级 lowering 必须与整程序 IR 的模块切片一致。
#
# `vuna audit-ir <pkg>` 对每个模块单独 lowering（共享整程序的 `LwEnv` / `IrShared`），
# 与整程序 unit 的同一模块切片比较定义元数据 / SCC 分区 / 类型声明；跨模块 SCC 单独
# 报告（跨模块 SCC 下模块不能独立成单元）。这里对 `packages/shared/base` 守「无跨模块 SCC +
# 每模块一致」。
set -eu

OUT=${1:?usage: ir-module-audit.sh OUT}
: "${VUNA_BOOTSTRAP:?VUNA_BOOTSTRAP 未设置}"

mkdir -p "$OUT"
work=$(mktemp -d "$OUT/ir-audit.XXXXXX")
trap 'rm -rf "$work"' EXIT INT TERM
mkdir -p "$work/tmp"

if ! TMPDIR="$work/tmp" VUNA_PKG_STATE="$work/store" \
  "$VUNA_BOOTSTRAP" audit-ir packages/shared/base >"$work/out" 2>"$work/err"; then
  echo "ir-module-audit: audit-ir packages/shared/base 失败" >&2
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
mkdir -p "$app/app" "$app/lib"
printf '[package]\nname = "ir-assembly"\n\n[dependencies]\nvuna-base = "%s"\n\n[export]\nmodules = ["A", "B"]\n' \
  "$(pwd)/packages/shared/base" > "$app/vuna.toml"
printf 'module A where\n\nexport add : Int -> Int -> Int\nadd x y = x + y\n' > "$app/lib/A.vuna"
printf 'module B where\n\nexport mul : Int -> Int -> Int\nmul x y = x * y\n' > "$app/lib/B.vuna"
printf 'module Main where\n\nimport Base\nimport A\nimport B\n\nmain : Int\nmain = A.add (B.mul 2 3) 4\n' > "$app/app/Main.vuna"

pack_to() {
  out=$1
  shift
  VUNA_PKG_STATE="$work/store" "$@" "$VUNA_BOOTSTRAP" pack --no-compile --target native --out "$out" "$app"
}

pack_to "$work/asm" >"$work/asm.log" 2>&1 || {
  cat "$work/asm.log" >&2
  echo "ir-module-audit: 模块装配 pack 失败" >&2
  exit 1
}
pack_to "$work/whole" env VUNA_IR_ASSEMBLY=0 >"$work/whole.log" 2>&1 || {
  cat "$work/whole.log" >&2
  echo "ir-module-audit: 整程序 pack 失败" >&2
  exit 1
}
if ! diff -r "$work/asm" "$work/whole" >"$work/native.diff"; then
  cat "$work/native.diff" >&2
  echo "ir-module-audit: 模块装配与整程序 native 文本不一致" >&2
  exit 1
fi

# `ir-unit` 缓存（opt-in）：冷 / 暖两次必须与不缓存路径一致；改一个模块源码后，
# 旧缓存不能被静默复用。
pack_to "$work/cache1" env VUNA_IR_CACHE=1 >"$work/cache1.log" 2>&1 || {
  cat "$work/cache1.log" >&2
  echo "ir-module-audit: IR 缓存冷构建失败" >&2
  exit 1
}
pack_to "$work/cache2" env VUNA_IR_CACHE=1 >"$work/cache2.log" 2>&1 || {
  cat "$work/cache2.log" >&2
  echo "ir-module-audit: IR 缓存暖构建失败" >&2
  exit 1
}
if ! diff -r "$work/asm" "$work/cache1" >"$work/cache1.diff" || ! diff -r "$work/asm" "$work/cache2" >"$work/cache2.diff"; then
  cat "$work/cache1.diff" "$work/cache2.diff" >&2
  echo "ir-module-audit: IR 缓存产物与不缓存路径不一致" >&2
  exit 1
fi
printf 'module A where\n\nexport add : Int -> Int -> Int\nadd x y = x + y + 1\n' > "$app/lib/A.vuna"
pack_to "$work/cache3" env VUNA_IR_CACHE=1 >"$work/cache3.log" 2>&1 || {
  cat "$work/cache3.log" >&2
  echo "ir-module-audit: IR 缓存改源后构建失败" >&2
  exit 1
}
pack_to "$work/nocache3" env VUNA_IR_CACHE=0 >"$work/nocache3.log" 2>&1 || {
  cat "$work/nocache3.log" >&2
  echo "ir-module-audit: 改源后不缓存构建失败" >&2
  exit 1
}
if ! diff -r "$work/cache3" "$work/nocache3" >"$work/cache3.diff"; then
  cat "$work/cache3.diff" >&2
  echo "ir-module-audit: 改源后仍复用了旧 IR 缓存" >&2
  exit 1
fi

# native 模块产码缓存：冷 / 暖 / 关闭三条路径必须逐字节一致。
pack_to "$work/native-cache1" >"$work/native-cache1.log" 2>&1 || {
  cat "$work/native-cache1.log" >&2
  echo "ir-module-audit: native 缓存冷构建失败" >&2
  exit 1
}
pack_to "$work/native-cache2" >"$work/native-cache2.log" 2>&1 || {
  cat "$work/native-cache2.log" >&2
  echo "ir-module-audit: native 缓存暖构建失败" >&2
  exit 1
}
# 过渡期双写：`VUNA_NATIVE_UNIT_CACHE_OFF` 是新名，旧名随锚点前进删除。
pack_to "$work/native-full" env VUNA_NATIVE_UNIT_CACHE_OFF=1 VUNA_NATIVE_UNIT_CACHE=0 >"$work/native-full.log" 2>&1 || {
  cat "$work/native-full.log" >&2
  echo "ir-module-audit: native 不缓存构建失败" >&2
  exit 1
}
if ! diff -r "$work/native-cache1" "$work/native-cache2" >"$work/native-cache.diff" || ! diff -r "$work/native-cache2" "$work/native-full" >>"$work/native-cache.diff"; then
  cat "$work/native-cache.diff" >&2
  echo "ir-module-audit: native 模块缓存产物与不缓存路径不一致" >&2
  exit 1
fi

echo "ir-module-audit: ok（$n 个模块一致，无跨模块 SCC；native 文本一致；ir-unit / native-unit 缓存一致）" >&2
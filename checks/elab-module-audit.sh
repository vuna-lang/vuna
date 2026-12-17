#!/bin/sh
# checks.elab-module-audit：模块级精化必须与整程序精化产出同一个 `ElabUnit`。
#
# `vuna audit-elab <pkg>` 对包内每个模块用「只带导入接口」精化一次，与整程序精化的同一
# 模块比较 datas / defs / globals / insts / classes（defs 先按模块名规范化冻结残余 meta，
# 与落盘口径一致）。任一模块不一致就失败：`ElabUnit` 能作为可缓存阶段产物的前提，就是
# 这条对拍在整包上恒成立。
set -eu

OUT=${1:?usage: elab-module-audit.sh OUT}
: "${VUNA_BOOTSTRAP:?VUNA_BOOTSTRAP 未设置}"

mkdir -p "$OUT"
work=$(mktemp -d "$OUT/elab-audit.XXXXXX")
trap 'rm -rf "$work"' EXIT INT TERM
mkdir -p "$work/tmp"

# 空包状态：对拍不能靠旧缓存命中「看起来一致」。
if ! TMPDIR="$work/tmp" VUNA_PKG_STATE="$work/store" \
  "$VUNA_BOOTSTRAP" audit-elab packages/shared/base >"$work/out" 2>"$work/err"; then
  echo "elab-module-audit: audit-elab packages/shared/base 失败" >&2
  grep -v ' ok$' "$work/out" | head -20 >&2
  tail -20 "$work/err" >&2
  exit 1
fi

if grep -v ' ok$' "$work/out" | grep -q .; then
  echo "elab-module-audit: 模块级精化与整程序精化不一致" >&2
  grep -v ' ok$' "$work/out" | head -20 >&2
  exit 1
fi

n=$(grep -c '^audit .* ok$' "$work/out")
[ "$n" -gt 0 ] || {
  echo "elab-module-audit: audit-elab 没有输出任何模块" >&2
  exit 1
}

echo "elab-module-audit: ok（$n 个模块一致）" >&2

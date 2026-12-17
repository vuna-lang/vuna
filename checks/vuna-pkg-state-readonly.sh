#!/bin/sh
# checks.vuna-pkg-state-readonly：只读包目录（安装布局 / store）的包状态回退。
#
# 只读 base 目录是安装布局的常态（Nix store / 解包后的 bundle）。不设 `VUNA_PKG_STATE`
# 时，包状态必须回退到用户缓存根，而不是在 `<pkg>/.vuna` 上报 `permission denied`（gh#1173）。
#
# 判据（stage1 编译器，只有 `XDG_CACHE_HOME` 可用）：
#   * 只读 base 自己 `check --lib` 成功，精化单元落在缓存根，base 里没有 `.vuna`；
#   * 用户项目把只读 base 当路径依赖：native / wasm 两个后端都构建并跑出 42；
#   * 再 check 一次不重写任何精化单元（写到哪、下一次从哪读是同一条规则）。
set -eu

OUT=${1:?usage: vuna-pkg-state-readonly.sh OUT}
: "${VUNAC:?VUNAC 未设置}"
: "${VUNA_WASM_RUNNER:?VUNA_WASM_RUNNER 未设置}"
: "${VUNA_EXEC_PATH:?VUNA_EXEC_PATH 未设置}"

if [ "$(id -u)" -eq 0 ]; then
  echo "pkg-state-readonly: skip（root 下目录权限不构成只读）" >&2
  exit 0
fi

work="$OUT/pkg-state-readonly"
chmod -R u+w "$work" 2>/dev/null || true
rm -rf "$work"
mkdir -p "$work/apps/apps" "$work/tmp"
cp -R "$PWD/packages/shared/base" "$work/base"
rm -rf "$work/base/.vuna"

cat >"$work/apps/vuna.toml" <<EOF
[package]
name = "readonly-app"

[dependencies]
vuna-base = "../base"
EOF
cat >"$work/apps/apps/Main.vuna" <<'EOF'
import Base.Data.Int

main : Int
main = 42
EOF

chmod -R a-w "$work/base"
trap 'chmod -R u+w "$work" 2>/dev/null || true' 0
unset VUNA_PKG_STATE
export XDG_CACHE_HOME="$work/cache"
export TMPDIR="$work/tmp"
mkdir -p "$XDG_CACHE_HOME"
cache="$XDG_CACHE_HOME/vuna/pkg-state"

"$VUNAC" check --lib "$work/base"
if [ -z "$(find "$cache" -name '*.elab' -print -quit)" ]; then
  echo "pkg-state-readonly: 缓存根里没有精化单元（$cache）" >&2
  exit 1
fi
if [ -e "$work/base/.vuna" ]; then
  echo "pkg-state-readonly: 只读 base 里出现了 .vuna" >&2
  exit 1
fi

before=$(find "$cache" -name '*.elab' -printf '%p %T@ %s\n' | sort | sha256sum)
"$VUNAC" check --lib "$work/base"
after=$(find "$cache" -name '*.elab' -printf '%p %T@ %s\n' | sort | sha256sum)
if [ "$before" != "$after" ]; then
  echo "pkg-state-readonly: 第二次 check 重写了精化单元" >&2
  exit 1
fi

"$VUNAC" pack "$work/apps" --out "$work/native"
out=$("$work/native/bin/readonly-app")
if [ "$out" != "42" ]; then
  echo "pkg-state-readonly: native 运行输出 = $out" >&2
  exit 1
fi

"$VUNAC" pack "$work/apps" --target wasm --out "$work/wasm"
out=$(cd "$work/apps" && node "$VUNA_WASM_RUNNER" "$work/wasm/main.wasm")
if [ "$out" != "42" ]; then
  echo "pkg-state-readonly: wasm 运行输出 = $out" >&2
  exit 1
fi

echo "pkg-state-readonly: ok（check / native / wasm 都落在 $cache）" >&2

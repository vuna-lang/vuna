#!/bin/sh
# 发布产物级验证：解包产品 bundle，用**包里的**二进制跑最小闭环。
#
# 用法（在仓库根、`nix develop .#check` 里）：verify-artifact.sh <TARBALL> <VERSION>
#
# 覆盖 tag 之前的最后一段：打包布局（bin / base / wasm-host / build-version）、版本串、
# 包里的自举编译器能检查当前源码，以及 native / wasm 两个后端走产品 CLI 的插件发现与宿主。
# 门禁里的包内测试测的是 Nix store 里的同一份源码；这一步测的是**要上传的那个 tarball**。
set -eu

tarball=${1:?usage: verify-artifact.sh TARBALL VERSION}
version=${2:?usage: verify-artifact.sh TARBALL VERSION}
test -f "$tarball" || {
  echo "verify-artifact: 找不到 $tarball" >&2
  exit 1
}

work=$(mktemp -d "${TMPDIR:-/tmp}/vuna-release-verify.XXXXXX")
cleanup() {
  chmod -R u+w "$work" 2>/dev/null || true
  rm -rf "$work"
}
trap cleanup EXIT

bundle=$work/bundle
mkdir -p "$bundle"
tar --zstd -xf "$tarball" -C "$bundle"
bin=$bundle/bin
for exe in vuna vunac vuna-target-wasm; do
  test -x "$bin/$exe" || {
    echo "verify-artifact: bundle 缺少 bin/$exe" >&2
    exit 1
  }
done
test -d "$bundle/base" || {
  echo "verify-artifact: bundle 缺少 base/" >&2
  exit 1
}
test -f "$bundle/base/vuna.toml" && test -f "$bundle/base/lib/Base.vuna" || {
  echo "verify-artifact: bundle 的 base/ 不完整" >&2
  exit 1
}
test -d "$bundle/share/vuna/wasm-host" || {
  echo "verify-artifact: bundle 缺少 share/vuna/wasm-host" >&2
  exit 1
}

build_version=$(cat "$bundle/build-version")
case "$build_version" in
  "$version"*) ;;
  *)
    echo "verify-artifact: build-version=$build_version 与发布版本 $version 不一致" >&2
    exit 1
    ;;
esac
[ "$("$bin/vuna" --version)" = "vuna $build_version" ] || {
  echo "verify-artifact: vuna --version 与 build-version 不一致" >&2
  exit 1
}
[ "$("$bin/vunac" --version)" = "vunac $build_version" ] || {
  echo "verify-artifact: vunac --version 与 build-version 不一致" >&2
  exit 1
}

# 包里的自举编译器必须能检查当前源码（CI 在 `nix develop .#check` 里调用，生成的
# CoreState / CoreSurface 由 shell 提供）。
"$bin/vunac" check --lib --app . || {
  echo "verify-artifact: bundle 里的 vunac 无法检查当前源码" >&2
  exit 1
}

# 最小效应程序：两个后端各构建 + 运行一次，走产品 CLI 的插件发现、后端插件与 wasm 宿主。
# 依赖指向 **bundle 自带的只读 `base/`**（安装布局里没有同级的 core，`Core` 由编译器内建注入，
# gh#1166），并且不设 `VUNA_PKG_STATE`：包状态必须回退到用户缓存根（gh#1173）。
pkg=$work/hello
mkdir -p "$pkg/app"
cat >"$pkg/vuna.toml" <<EOF
[package]
name = "release-hello"

[dependencies]
vuna-base = "$bundle/base"
EOF
cat >"$pkg/app/Main.vuna" <<'EOF'
import Base.Effect.Core as Eff
import Base.Effect.Console as EffConsole

main : Eff [ConsoleOp] Int
main =
  do
    _ <- consolePrint "release-hello\n"
    pure 0
EOF

chmod -R a-w "$bundle/base"
export XDG_CACHE_HOME="$work/cache"
mkdir -p "$XDG_CACHE_HOME"
for target in native wasm; do
  out=$("$bin/vuna" run --target "$target" "$pkg")
  if ! printf '%s\n' "$out" | grep -qx "release-hello"; then
    echo "verify-artifact: $target 运行输出不符：" >&2
    printf '%s\n' "$out" | sed 's/^/  /' >&2
    exit 1
  fi
done

if [ -z "$(find "$XDG_CACHE_HOME/vuna/pkg-state" -name '*.elab' -print -quit 2>/dev/null)" ] ||
  [ -e "$bundle/base/.vuna" ]; then
  echo "verify-artifact: 只读 base 的包状态没有落在用户缓存根（gh#1173）" >&2
  exit 1
fi

echo "verify-artifact: ok（$version，native + wasm）"

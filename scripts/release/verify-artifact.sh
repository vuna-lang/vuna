#!/bin/sh
# 发布产物级验证：解包产品 bundle，用**包里的**二进制跑最小闭环。
#
# 用法（在仓库根、`nix develop .#check` 里）：
#   verify-artifact.sh <TARBALL> <VERSION> [--vunac-sha256 SHA]
#
# `--vunac-sha256` 是发布流水线传入的本版 stage3 二进制摘要（`stage-hashes.txt` 的
# `stage3_binary_sha256`）。给定时用**身份对齐**代替包内编译器的全仓自检：发布门禁矩阵
# 已经在同一个二进制上跑过 `vuna-typecheck-all`（发布 profile 里 `anchor` 指的就是这一版
# 的 stage2/stage3），这里只断言 bundle 里的 `bin/vunac` 与它逐字节相同。不给时（本地
# 手工验证 tarball）仍跑一次 `check --lib --app .`。
#
# 覆盖 tag 之前的最后一段：打包布局（vuna home：bin / libexec/vuna / lib/vuna）、版本串、
# 包里的编译器身份，以及 native / wasm 两个后端走产品 CLI 的插件发现与宿主。
set -eu

usage() { echo "usage: verify-artifact.sh TARBALL VERSION [--vunac-sha256 SHA]" >&2; }

tarball=${1:?usage: verify-artifact.sh TARBALL VERSION [--vunac-sha256 SHA]}
version=${2:?usage: verify-artifact.sh TARBALL VERSION [--vunac-sha256 SHA]}
shift 2
vunac_sha=""
while [ $# -gt 0 ]; do
  case "$1" in
    --vunac-sha256)
      [ $# -ge 2 ] || {
        usage
        exit 1
      }
      vunac_sha=$2
      shift 2
      ;;
    *)
      echo "verify-artifact: 未知参数 $1" >&2
      usage
      exit 1
      ;;
  esac
done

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
libexec=$bundle/libexec/vuna
test -x "$bin/vuna" || {
  echo "verify-artifact: bundle 缺少 bin/vuna" >&2
  exit 1
}
for exe in vunac vuna-target-wasm; do
  test -x "$libexec/$exe" || {
    echo "verify-artifact: bundle 缺少 libexec/vuna/$exe" >&2
    exit 1
  }
done
test -d "$bundle/lib/vuna" || {
  echo "verify-artifact: bundle 缺少 lib/vuna/" >&2
  exit 1
}
base=$bundle/lib/vuna/packages/base
test -f "$base/vuna.toml" && test -f "$base/lib/Base.vuna" || {
  echo "verify-artifact: bundle 的 lib/vuna/packages/base 不完整" >&2
  exit 1
}
test -f "$bundle/lib/vuna/packages/prelude/vuna.toml" || {
  echo "verify-artifact: bundle 缺少 lib/vuna/packages/prelude" >&2
  exit 1
}
test -d "$bundle/lib/vuna/wasm-host" || {
  echo "verify-artifact: bundle 缺少 lib/vuna/wasm-host" >&2
  exit 1
}

build_version=$(cat "$bundle/lib/vuna/build-version")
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
[ "$("$libexec/vunac" --version)" = "vunac $build_version" ] || {
  echo "verify-artifact: vunac --version 与 build-version 不一致" >&2
  exit 1
}

if [ -n "$vunac_sha" ]; then
  # 包里的编译器必须就是要发布的那一版：门禁矩阵已经在同一个二进制上跑过全仓检查。
  got=$(sha256sum "$libexec/vunac" | cut -d' ' -f1)
  [ "$got" = "$vunac_sha" ] || {
    echo "verify-artifact: bundle 的 libexec/vuna/vunac 与发布产物不一致：$got != $vunac_sha" >&2
    exit 1
  }
else
  # 包里的自举编译器必须能检查当前源码（CI 在 `nix develop .#check` 里调用，生成的
  # CoreState / CoreSurface 由 shell 提供）。
  "$libexec/vunac" check --lib --app . || {
    echo "verify-artifact: bundle 里的 vunac 无法检查当前源码" >&2
    exit 1
  }
fi

# 最小效应程序：两个后端各构建 + 运行一次，走产品 CLI 的插件发现、后端插件与 wasm 宿主。
# 依赖指向 **bundle 自带的只读 `lib/vuna/packages/base`**（`Core` 由编译器内建注入，gh#1166），
# 并且不设 `VUNA_PKG_STATE`：包状态只落根包自己的 `.vuna`，不写进依赖（gh#1173）。
pkg=$work/hello
mkdir -p "$pkg/apps"
cat >"$pkg/vuna.toml" <<EOF
[package]
name = "release-hello"

[dependencies]
vuna-base = "$base"
EOF
cat >"$pkg/apps/Main.vuna" <<'EOF'
import Base.Effect.Core as Eff
import Base.Effect.Console as EffConsole

main : Eff [ConsoleOp] Int
main =
  do
    _ <- consolePrint "release-hello\n"
    pure 0
EOF

chmod -R a-w "$base"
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

# 包状态只属于根包：`hello/.vuna` 有产物，只读的 `base/` 里不能出现 `.vuna`（gh#1173）。
# 只读**根包**回退到用户缓存根是另一条路径（`vuna-pkg-state-readonly` 门禁用安装布局覆盖），
# 这里跑不到：`run` 要往根包写 `.output`。
if [ -e "$base/.vuna" ] || [ ! -d "$pkg/.vuna" ]; then
  echo "verify-artifact: 只读 base 被写入包状态，或根包没有落状态（gh#1173）" >&2
  exit 1
fi

echo "verify-artifact: ok（$version，native + wasm）"

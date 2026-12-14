#!/bin/sh
# 把 `bootstrap.lock` 指向某个已发布版本的自举产物。
#
# 用法: scripts/release/pin-bootstrap.sh [VERSION]
#   VERSION  发布序列上的版本（如 `0.1.0-alpha.0`）；省略时取最近一个 `v[0-9]*` tag。
#
# 摘要从该版本的 GitHub Release 资产 `SHA256SUMS` 里取，nix 侧用 SRI（`sha256-<base64>`）
# 校验，所以这里做 hex → SRI 的转换。需要 `gh` 已认证（CI 用 `GH_TOKEN`）。
#
# 口径见 docs/reference/compiler/bootstrap.md。
set -eu

root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
cd "$root"

if [ "$#" -ge 1 ]; then
  version=${1#v}
else
  tag=$(git tag -l 'v[0-9]*' | LC_ALL=C sort -V | tail -n 1)
  [ -n "$tag" ] || {
    echo "pin-bootstrap: 没有已发布的 v* tag；先发布一版再 pin（或显式给 VERSION）" >&2
    exit 1
  }
  version=${tag#v}
fi

asset="vunac-${version}-x86_64-linux.tar.zst"
url="https://github.com/vuna-lang/vuna/releases/download/v${version}/${asset}"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

echo "pin-bootstrap: 取 v${version} 的 SHA256SUMS" >&2
gh release download "v${version}" --pattern SHA256SUMS --output - >"$tmp/sums" || {
  echo "pin-bootstrap: 下载 v${version} 的 SHA256SUMS 失败" >&2
  exit 1
}

hex=$(awk -v a="$asset" '$2 == a { print $1 }' "$tmp/sums")
if [ -z "$hex" ]; then
  echo "pin-bootstrap: v${version} 的 SHA256SUMS 里没有 $asset" >&2
  exit 1
fi

# nix 侧的载体是 SRI（`sha256-<base64>`）；`SHA256SUMS` 给的是 hex。
sri=$(nix hash convert --hash-algo sha256 --to sri "$hex")

cat >bootstrap.lock <<EOF
# 自举锚点：最近一次发布产出的 stage 3 编译器（stage 0）。
#
# nix 只消费这个打包好的二进制（\$out/bin/vunac + build-id + build-version），不重编种子；
# \`.s\` 文件集只在发布侧做审计。更新走 \`scripts/release/pin-bootstrap.sh\`，
# 口径见 docs/reference/compiler/bootstrap.md。
version = "${version}"
url = "${url}"
sha256 = "${sri}"
EOF

echo "pin-bootstrap: bootstrap.lock → v${version}（sha256 ${hex}）" >&2

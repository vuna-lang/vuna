#!/bin/sh
# 把默认包源码、运行时与默认包清单装进 vuna 前缀（`bin/` 之外的部分）。
# 用法: scripts/release/install-home.sh PREFIX
set -eu

prefix=${1:?usage: install-home.sh PREFIX}
root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)

mkdir -p "$prefix/lib/vuna/packages" "$prefix/lib/vuna/runtime"
printf 'layout = 1\n' >"$prefix/lib/vuna/layout"
for pkg in base test; do
  rm -rf "$prefix/lib/vuna/packages/$pkg"
  cp -r "$root/packages/$pkg" "$prefix/lib/vuna/packages/$pkg"
  find "$prefix/lib/vuna/packages/$pkg" -type d \
    \( -name .vuna -o -name .vuna-build -o -name .output -o -name .case-tmp -o -name __pycache__ \) \
    -prune -exec rm -rf {} +
done
cp -r "$root/runtime/." "$prefix/lib/vuna/runtime/"
cat >"$prefix/lib/vuna/default-packages.toml" <<'TOML'
# vuna home 默认包清单：默认包角色到安装目录内包目录的映射。
[packages]
base = "lib/vuna/packages/base"
test = "lib/vuna/packages/test"
TOML

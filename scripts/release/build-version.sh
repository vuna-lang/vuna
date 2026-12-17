#!/bin/sh
# 构建版本串：`.#src-vuna-build-version` 派生读出的完整版本（含 build kind 与源身份）。
#
# 用法（仓库根目录）：VUNA_BUILD_KIND=release scripts/release/build-version.sh
#
# 打印到 stdout。`release.yml` 的 preflight 读一次，链、bundle 与产物验证都用同一串。
set -eu

root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
cd "$root"

out=$(nix build --impure --no-link --print-out-paths .#src-vuna-build-version | tail -n 1)
[ -n "$out" ] || {
  echo "build-version: .#src-vuna-build-version 没有输出路径" >&2
  exit 1
}
cat "$out"

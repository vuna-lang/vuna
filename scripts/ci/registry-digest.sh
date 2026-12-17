#!/bin/sh
# 门禁实现的指纹：登记表 + 规划 / 执行代码 + 两个 workflow。
#
# 用法（仓库根目录）：scripts/ci/registry-digest.sh
#
# 打印一个 sha256（小写 hex）。bump 门禁把它写进 proof，`release.yml` 用同一条命令重算并
# 比对，防止「门禁登记变了但还复用旧绿」。`verify.yml` / `_verify.yml` 也在指纹内，所以
# workflow 本身的改动同样会让旧 proof 失效。
set -eu

root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
cd "$root"

find checks packages/tools/dev/lib/Vuna/Dev/Verify \
  .github/workflows/verify.yml .github/workflows/_verify.yml \
  -type f -print0 | sort -z | xargs -0 sha256sum | sha256sum | cut -d' ' -f1

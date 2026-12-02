#!/bin/sh
# checks.vuna-lint：workspace 各包的 lib/ 与 app/ 必须零 lint finding。
# 配置来自根 vuna.toml 的 [lint]；warning 也按失败处理（--max-warnings 0）。
set -eu

OUT=${1:?usage: vuna-lint.sh OUT}
: "${VUNA:?VUNA 未设置}"

"$VUNA" lint --max-warnings 0
# `closed-adt-catch-all` 在 recommended 里，这一遍本来就会跑；它必须留在 recommended
# 的收口断言由 `packages/toolchain/test/ClosedAdtCatchAll.vuna` 承担（toolchain 切片的
# unitTests 包含 `packages/toolchain`），不再对整个 workspace 跑第二遍。

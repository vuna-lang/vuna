#!/bin/sh
# checks.vuna-lint：workspace 各包的 lib/ 与 app/ 必须零 lint finding。
# 配置来自根 vuna.toml 的 [lint]；warning 也按失败处理（--max-warnings 0）。
set -eu

OUT=${1:?usage: vuna-lint.sh OUT}
: "${VUNA:?VUNA 未设置}"

"$VUNA" lint --max-warnings 0
# `closed-adt-catch-all` 已在 recommended 里，上面那一遍本来就会跑；这里用 `--select`
# 再钉一遍，确保它没有被挪出 recommended（gh#305 的收口条件）。原独立 check
# `vuna-lint-catch-all` 合并到这里，PR 少一个重复 job。
"$VUNA" lint --select closed-adt-catch-all --max-warnings 0

#!/bin/sh
# 浏览器可跑面冒烟：默认特性 validate + headless Chromium 实跑 wasm 产物。
#
# 这是 check 脚本，不是 Nix 派生：每次调用都真跑，不会因同树命中二进制缓存而跳过。
# 需要的环境由 `nix develop .#check`（tools 侧）注入：
#   VUNA_PLAYWRIGHT  playwright-core 包目录（`browser.mjs` 从它加载）
#   VUNA_CHROMIUM    可选：chromium 可执行文件（不给时交给 Playwright 解析）
#
# 用法: checks/wasm-browser-smoke.sh OUT
set -eu

OUT=${1:?usage: wasm-browser-smoke.sh OUT}
: "${VUNA_PLAYWRIGHT:?VUNA_PLAYWRIGHT 未设置（在 nix develop .#check 中运行）}"

export VUNA_BASE="${VUNA_BASE:-$PWD/packages/shared/base}"
mkdir -p "$OUT"

sh checks/lib/wasm-browser-smoke.sh "$OUT"
touch "$OUT/ok"

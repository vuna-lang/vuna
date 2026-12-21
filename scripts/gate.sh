#!/bin/sh
# 仓库门禁：本地 = stage0 检查；PR = stage0 + stage1 检查；发版走 scripts/release/bootstrap.sh。
# CI 把 stage0 与 stage1 拆成独立 job 并行执行：
#   stage0       构建锚点并检查全仓
#   stage1-build 只构建 stage1，stdout 输出 store 路径
#   stage1-check 用给定 stage1 路径检查全仓（缺省则先构建）
# 用法: scripts/gate.sh local|pr|stage0|stage1-build|stage1-check [STAGE1_DIR]
set -eu

mode=${1:-}
root=$(CDPATH='' cd -- "$(dirname "$0")/.." && pwd)
cd "$root"

build_stage0() {
  nix build --no-link --print-out-paths .#release-vuna
}

build_stage1() {
  nix build --no-link --print-out-paths .#src-vuna-stage1
}

case "$mode" in
  local | stage0)
    compiler=$(build_stage0)
    ;;
  stage1-build)
    build_stage1
    exit 0
    ;;
  stage1-check)
    if [ $# -ge 2 ] && [ -n "$2" ]; then
      compiler=$2
    else
      compiler=$(build_stage1)
    fi
    ;;
  pr)
    stage0=$(build_stage0)
    sh scripts/ci/check-stage.sh "$stage0"
    compiler=$(build_stage1)
    ;;
  *)
    echo "usage: scripts/gate.sh local|pr|stage0|stage1-build|stage1-check [STAGE1_DIR]" >&2
    exit 2
    ;;
esac

exec sh scripts/ci/check-stage.sh "$compiler"

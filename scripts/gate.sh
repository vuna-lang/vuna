#!/bin/sh
# 仓库门禁：本地 = stage0 检查；PR = stage0 检查 + stage0 测试 + stage0 → stage1 → stage2 构建 + stage2 检查；
# 发版走 scripts/release/bootstrap.sh。
# CI 把 stage0 检查、stage0 测试与 stage2 构建/检查拆成独立 job 并行执行：
#   stage0       构建锚点并检查全仓
#   stage0-test  用 stage0 跑当前源码全部包内测试
#   stage1-build 构建 stage1，stdout 输出 store 路径（Cachix 推送用）
#   stage2-build 经 stage1 构建 stage2，stdout 输出 store 路径
#   stage2-check 用给定 stage2 路径检查全仓（缺省则先构建）
# 用法: scripts/gate.sh local|pr|stage0|stage0-test|stage1-build|stage2-build|stage2-check [STAGE2_DIR]
set -eu

mode=${1:-}
root=$(CDPATH='' cd -- "$(dirname "$0")/.." && pwd)
cd "$root"

build_stage0() {
  nix build -L --no-link --print-out-paths .#release-vuna
}

build_stage1() {
  nix build -L --no-link --print-out-paths .#src-vuna-stage1
}

build_stage2() {
  nix build -L --no-link --print-out-paths .#src-vuna-stage2
}

stage0_test() {
  nix develop -c stage0-vuna test --all
}

case "$mode" in
  local | stage0)
    compiler=$(build_stage0)
    ;;
  stage0-test)
    stage0_test
    exit 0
    ;;
  stage1-build)
    build_stage1
    exit 0
    ;;
  stage2-build)
    build_stage2
    exit 0
    ;;
  stage2-check)
    if [ $# -ge 2 ] && [ -n "$2" ]; then
      compiler=$2
    else
      compiler=$(build_stage2)
    fi
    ;;
  pr)
    stage0=$(build_stage0)
    sh scripts/ci/check-stage.sh "$stage0"
    stage0_test
    compiler=$(build_stage2)
    ;;
  *)
    echo "usage: scripts/gate.sh local|pr|stage0|stage0-test|stage1-build|stage2-build|stage2-check [STAGE2_DIR]" >&2
    exit 2
    ;;
esac

exec sh scripts/ci/check-stage.sh "$compiler"

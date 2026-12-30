#!/bin/sh
# 仓库门禁入口：本地与 CI 共用同一套阶段动作；实现都在 scripts/ci/。
#
# 用法: scripts/gate.sh MODE [ARGS]
#   local             用 stage0 检查全仓（本地快速门禁，分钟级）
#   pr                本地完整 PR 门禁：stage0 检查 + 构建 stage1 + stage1 检查 + stage1 测试
#                     + bench（旧/新全量 obs 对比）
#   stage0-elab       用 stage0 检查全仓
#   build-stage1 DIR  用 stage0 构建当前源码的 stage1 到 DIR；复用 VUNA_PKG_STATE 状态
#   stage1-elab DIR   用 DIR 的 stage1 检查全仓
#   stage1-test DIR   用 DIR 的 stage1 跑 test --all
#   stage1-perf DIR   旧 release-vuna vs DIR 的 stage1 跑全量 obs 并对比确定性指标
#   bench DIR OLD_VUNA NEW_VUNA
#                     同一 runner 并行跑旧/新全量 obs，并由 check-bench-perf.sh 判定
#
set -eu

mode=${1:-}
if [ $# -gt 0 ]; then shift; fi
root=$(CDPATH='' cd -- "$(dirname "$0")/.." && pwd)
cd "$root"

VUNA_REPO_ROOT="$root"
export VUNA_REPO_ROOT
# shellcheck source=ci/budgets.sh
. "$root/scripts/ci/budgets.sh"

die() {
  echo "gate: $*" >&2
  exit 2
}

need_dir() {
  [ -n "${1:-}" ] || die "$mode 需要编译器 / 目录参数"
}

stage0_dir() {
  nix build -L --no-link --print-out-paths .#release-vuna
}

test_jobs() {
  printf '%s\n' "${VUNA_TEST_JOBS:-4}"
}

vuna_test() { # dir
  nix develop -c "$1/bin/vuna" test --all --jobs "$(test_jobs)"
}

stage_elab() { # dir
  sh scripts/ci/check-stage.sh "$1"
}

stage_perf() { # dir
  old=$(stage0_dir)
  bash scripts/ci/bench-gate.sh "$1/bench" "$old/bin/vuna" "$1/bin/vuna"
}

if [ -n "${VUNA_NATIVE_MEM_LIMIT_BYTES:-}" ]; then
  printf 'gate: 内存预算 %s MiB/进程（budgets.toml）\n' \
    "$((VUNA_NATIVE_MEM_LIMIT_BYTES / 1024 / 1024))" >&2
fi

case "$mode" in
  local)
    stage_elab "$(stage0_dir)"
    ;;
  pr)
    chain=$(mktemp -d "${TMPDIR:-/tmp}/vuna-gate-chain.XXXXXX")
    trap 'rm -rf "$chain"' EXIT HUP INT TERM
    state="$chain/stage0-state"
    mkdir -p "$state"
    s0=$(stage0_dir)
    VUNA_PKG_STATE="$state" sh scripts/ci/check-stage.sh "$s0"
    VUNA_PKG_STATE="$state" sh scripts/ci/build-stage1.sh "$chain/stage1"
    mkdir -p "$chain/stage1-state"
    VUNA_PKG_STATE="$chain/stage1-state" sh scripts/ci/check-stage.sh "$chain/stage1"
    vuna_test "$chain/stage1"
    bash scripts/ci/bench-gate.sh \
      "$chain/bench" "$s0/bin/vuna" "$chain/stage1/bin/vuna"
    ;;
  stage0-elab)
    stage_elab "$(stage0_dir)"
    ;;
  build-stage1)
    need_dir "${1:-}"
    mkdir -p "$1"
    sh scripts/ci/build-stage1.sh "$1"
    ;;
  stage1-elab)
    need_dir "${1:-}"
    stage_elab "$1"
    ;;
  stage1-test)
    need_dir "${1:-}"
    vuna_test "$1"
    ;;
  stage1-perf)
    need_dir "${1:-}"
    dir=$1
    stage_perf "$dir"
    ;;
  bench)
    need_dir "${1:-}"
    outdir=$1
    old_bin=${2:-}
    new_bin=${3:-}
    [ -n "$old_bin" ] && [ -n "$new_bin" ] || die "bench 需要 OUTDIR OLD_VUNA NEW_VUNA"
    bash scripts/ci/bench-gate.sh "$outdir" "$old_bin" "$new_bin"
    ;;
  *)
    die "usage: scripts/gate.sh local|pr|stage0-elab|build-stage1 DIR|stage1-elab DIR|stage1-test DIR|stage1-perf DIR|bench DIR OLD_VUNA NEW_VUNA"
    ;;
esac

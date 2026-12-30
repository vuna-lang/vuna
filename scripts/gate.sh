#!/bin/sh
# 仓库门禁入口：本地与 CI 共用同一套阶段动作；实现都在 scripts/ci/。
#
# 用法: scripts/gate.sh MODE [ARGS]
#   local             用 stage0 检查全仓（本地快速门禁，分钟级）
#   pr                本地完整 PR 门禁（约 10-15 分钟）：stage0 检查 + stage0 测试 +
#                     stage1/stage2 构建 + stage2 检查 + stage2 测试 + bench
#                     （旧/新全量 obs 对比 + 零 GC / 分配回退门禁）
#   stage0-check [TIMING_JSON]
#                     用 stage0 检查全仓；给了 TIMING_JSON 时记录 elab 计时（只进本 job 日志）
#   stage0-test       用 stage0 跑 test --all
#   build-chain DIR   依次构建 stage1 / stage2；计时、日志与 store 路径落 DIR；
#                     stdout 打印 `stage1=<path>` / `stage2=<path>`
#   stage2-path       只取 stage2 的 store 路径（Cachix 命中时不重编）
#   stage2-check DIR [TIMING_JSON]
#                     用 DIR 的 stage2 检查全仓；给了 TIMING_JSON 时记录 elab 计时
#   stage2-test DIR   用 DIR 的 stage2 跑 test --all
#   bench DIR OLD_VUNA NEW_VUNA
#                     同 CI verify / bench：同一 runner 并行跑旧/新全量 obs，
#                     跑零 GC / 分配回退门禁并对比确定性指标
#   build-perf DIR    对比 DIR 里 stage1 / stage2 的构建耗时与峰值 RSS（本地复现）
#   elab-perf DIR STAGE0_JSON STAGE2_JSON
#                     对比 stage0 / stage2 的 elab . 耗时与峰值 RSS（本地复现）
#   perf-repro DIR    本地性能复现：--rebuild 重编 stage1 / stage2，并计时对比
#                     build 与 elab .（不走 Cachix 缓存跳过）
#
# CI（.github/workflows/verify.yml）把正确性（stage0-check、stage0-test、build-chain，
# 以及构建完成后的 stage2-check、stage2-test）与性能（bench）拆成独立 job 执行；
# gate 聚合全部必需检查。不做跨 runner 计时对比。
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
  [ -n "${1:-}" ] || die "$mode 需要编译器 / 链目录参数"
}

stage0_dir() {
  nix build -L --no-link --print-out-paths .#release-vuna
}

stage2_path() {
  nix build --no-link --print-out-paths .#src-vuna-stage2
}

build_timed() { # stage attr outdir [extra-nix-flags...]
  local stage=$1 attr=$2 outdir=$3
  shift 3
  bash scripts/ci/build-timing.sh run --stage "$stage" --attr "$attr" --outdir "$outdir" "$@"
}

build_chain() { # outdir [extra-nix-flags...]
  local outdir=$1
  shift
  s1=$(build_timed stage1 .#src-vuna-stage1 "$outdir" "$@")
  s2=$(build_timed stage2 .#src-vuna-stage2 "$outdir" "$@")
  printf 'stage1=%s\nstage2=%s\n' "$s1" "$s2"
}

test_jobs() {
  printf '%s
' "${VUNA_TEST_JOBS:-4}"
}

stage0_test() {
  nix develop -c stage0-vuna test --all --jobs "$(test_jobs)"
}

stage2_test() { # dir
  nix develop -c "$1/bin/vuna" test --all --jobs "$(test_jobs)"
}

if [ -n "${VUNA_NATIVE_MEM_LIMIT_BYTES:-}" ]; then
  printf 'gate: 内存预算 %s MiB/进程（budgets.toml）\n' \
    "$((VUNA_NATIVE_MEM_LIMIT_BYTES / 1024 / 1024))" >&2
fi

case "$mode" in
  local)
    sh scripts/ci/check-stage.sh "$(stage0_dir)"
    ;;
  pr)
    chain=$(mktemp -d "${TMPDIR:-/tmp}/vuna-gate-chain.XXXXXX")
    trap 'rm -rf "$chain"' EXIT HUP INT TERM
    s0=$(stage0_dir)
    VUNA_PKG_STATE="$chain/elab-stage0-state" sh scripts/ci/check-stage.sh "$s0" "$chain/elab-stage0.json"
    stage0_test
    s2=$(build_chain "$chain" | sed -n 's/^stage2=//p')
    [ -n "$s2" ] || die "构建链没有输出 stage2 路径"
    VUNA_PKG_STATE="$chain/elab-stage2-state" sh scripts/ci/check-stage.sh "$s2" "$chain/elab-stage2.json"
    stage2_test "$s2"
    bash scripts/ci/bench-gate.sh "$chain/bench" "$s0/bin/vuna" "$s2/bin/vuna"
    ;;
  stage0-check)
    sh scripts/ci/check-stage.sh "$(stage0_dir)" "${1:-}"
    ;;
  stage0-test)
    stage0_test
    ;;
  build-chain)
    need_dir "${1:-}"
    mkdir -p "$1"
    build_chain "$1"
    ;;
  stage2-path)
    stage2_path
    ;;
  stage2-check)
    need_dir "${1:-}"
    sh scripts/ci/check-stage.sh "$1" "${2:-}"
    ;;
  stage2-test)
    need_dir "${1:-}"
    stage2_test "$1"
    ;;
  bench)
    need_dir "${1:-}"
    outdir=$1
    old_bin=${2:-}
    new_bin=${3:-}
    [ -n "$old_bin" ] && [ -n "$new_bin" ] || die "bench 需要 OUTDIR OLD_VUNA NEW_VUNA"
    bash scripts/ci/bench-gate.sh "$outdir" "$old_bin" "$new_bin"
    ;;
  build-perf)
    need_dir "${1:-}"
    dir=$1
    shift
    sh scripts/ci/check-build-perf.sh "$dir" "$@"
    ;;
  elab-perf)
    need_dir "${1:-}"
    outdir=$1
    shift
    stage0_json=${1:-}
    stage2_json=${2:-}
    shift 2 || true
    sh scripts/ci/check-elab-perf.sh "$outdir" "$stage0_json" "$stage2_json" "$@"
    ;;
  perf-repro)
    need_dir "${1:-}"
    mkdir -p "$1"
    s2=$(build_chain "$1" --rebuild | sed -n 's/^stage2=//p')
    [ -n "$s2" ] || die "构建链没有输出 stage2 路径"
    s0=$(stage0_dir)
    VUNA_PKG_STATE="$1/elab-stage0-state" sh scripts/ci/check-stage.sh "$s0" "$1/elab-stage0.json"
    VUNA_PKG_STATE="$1/elab-stage2-state" sh scripts/ci/check-stage.sh "$s2" "$1/elab-stage2.json"
    sh scripts/ci/check-build-perf.sh "$1"
    sh scripts/ci/check-elab-perf.sh "$1" "$1/elab-stage0.json" "$1/elab-stage2.json"
    ;;
  *)
    die "usage: scripts/gate.sh local|pr|stage0-check [TIMING_JSON]|stage0-test|build-chain DIR|stage2-path|stage2-check DIR [TIMING_JSON]|stage2-test DIR|bench DIR OLD_VUNA NEW_VUNA|build-perf DIR|elab-perf DIR STAGE0_JSON STAGE2_JSON|perf-repro DIR"
    ;;
esac

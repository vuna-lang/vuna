#!/usr/bin/env bash
# 性能门禁：同一 runner / 同一 job 内并行跑基线 / 目标 vuna 的全量 obs 数据，
# 再由 check-bench-perf.sh（确定性指标对比 + Markdown 渲染）判定。不做跨 runner 计时对比。
#
# 用法: scripts/ci/bench-gate.sh OUTDIR BASE_VUNA TARGET_VUNA
#   BASE_VUNA / TARGET_VUNA  基线（PR 为 main 分支 stage1；release 为上一版发布）与
#                            目标（PR 为 stage1，发布为 stage2）编译器可执行路径
# 产物：OUTDIR/old.json / new.json、old.log / new.log、verdict.json、verdict.md
set -euo pipefail

outdir=${1:-}
old_bin=${2:-}
new_bin=${3:-}
if [ -z "$outdir" ] || [ -z "$old_bin" ] || [ -z "$new_bin" ]; then
  echo "usage: bench-gate.sh OUTDIR OLD_VUNA NEW_VUNA" >&2
  exit 2
fi
[ -x "$old_bin" ] || {
  echo "bench-gate: 旧编译器不可执行：$old_bin" >&2
  exit 2
}
[ -x "$new_bin" ] || {
  echo "bench-gate: 新编译器不可执行：$new_bin" >&2
  exit 2
}

root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
cd "$root"
VUNA_REPO_ROOT="$root"
export VUNA_REPO_ROOT
# shellcheck source=budgets.sh
. "$root/scripts/ci/budgets.sh"

mkdir -p "$outdir"
outdir=$(cd "$outdir" && pwd)
old_json="$outdir/old.json"
new_json="$outdir/new.json"
old_log="$outdir/old.log"
new_log="$outdir/new.log"
# 两侧并行时各自独立 TMPDIR：避免像 fs_roundtrip 这类用固定 TMPDIR 文件名的用例互相踩文件。
old_tmp="$outdir/tmp-old"
new_tmp="$outdir/tmp-new"
rm -rf "$old_tmp" "$new_tmp"
mkdir -p "$old_tmp" "$new_tmp"

echo "bench-gate: old=$old_bin new=$new_bin out=$outdir" >&2

old_rc=0
new_rc=0
# 旧/新编译器并行对比：各用一份本次 run 的隔离模块 store，保证 counter 读数确定且可比。
# 日常 bench/run.sh 默认仍复用开发循环的模块 store。
(TMPDIR="$old_tmp" bash bench/run.sh --obs --isolate-store --compiler "$old_bin" --json "$old_json" 2>&1 | tee "$old_log") &
old_pid=$!
(TMPDIR="$new_tmp" bash bench/run.sh --obs --isolate-store --compiler "$new_bin" --json "$new_json" 2>&1 | tee "$new_log") &
new_pid=$!
wait "$old_pid" || old_rc=$?
wait "$new_pid" || new_rc=$?
rm -rf "$old_tmp" "$new_tmp"
if [ "$old_rc" -ne 0 ] || [ "$new_rc" -ne 0 ]; then
  echo "bench-gate: obs 运行失败（old exit $old_rc，new exit $new_rc）" >&2
  exit 1
fi

exec sh scripts/ci/check-bench-perf.sh \
  "$old_json" "$new_json" \
  --json-out "$outdir/verdict.json" \
  --markdown-out "$outdir/verdict.md"

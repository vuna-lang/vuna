#!/bin/sh
# 用指定 vuna 二进制检查当前源码全仓（只做精化 / 检查）。
# 用法: scripts/ci/check-stage.sh COMPILER_DIR
set -eu

compiler=${1:?usage: check-stage.sh COMPILER_DIR}
root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
cd "$root"

# 项目资源预算（budgets.toml）：检查同样受每次运行的内存上限约束。
VUNA_REPO_ROOT="$root"
export VUNA_REPO_ROOT
# shellcheck source=budgets.sh
. "$root/scripts/ci/budgets.sh"

work=$(mktemp -d "${TMPDIR:-/tmp}/vuna-check.XXXXXX")
cleanup() {
  rm -rf "$work"
}
trap cleanup EXIT HUP INT TERM

# 检查日志与观察数据：info 日志只开驱动层（避开 Lowering.Program 的逐 unit 输出），
# CompilerObs trace 写到本次调用的临时目录；调用方已设置的 VUNA_OBS* 优先。
if [ -z "${VUNA_OBS_FILE:-}" ] && [ -z "${VUNA_OBS_DIR:-}" ]; then
  mkdir -p "$work/obs"
  VUNA_OBS_DIR="$work/obs"
fi
if [ -n "${VUNA_OBS_FILE:-}" ]; then
  export VUNA_OBS_FILE
fi
if [ -n "${VUNA_OBS_DIR:-}" ]; then
  export VUNA_OBS_DIR
fi
if [ -z "${VUNA_OBS:-}" ]; then
  VUNA_OBS=1
fi
export VUNA_OBS
export VUNA_LOG=info
export VUNA_LOG_SCOPE=Compiler.Driver.Compile,Compiler.Driver.Target

echo "check-stage: $("$compiler/bin/vuna" --version 2>/dev/null || echo "$compiler") 检查 $root ..." >&2
rc=0
"$compiler/bin/vuna" elab . || rc=$?
obs_target=${VUNA_OBS_FILE:-${VUNA_OBS_DIR:-}}
if [ -n "$obs_target" ]; then
  sh "$root/scripts/ci/summarize-obs.sh" "$obs_target" >&2 || true
fi
exit "$rc"

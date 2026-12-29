#!/bin/sh
# 用指定 vuna 二进制检查当前源码全仓（只做精化 / 检查；零 GC 门禁是独立阶段）。
# 用法: scripts/ci/check-stage.sh COMPILER_DIR [TIMING_JSON]
#   给了 TIMING_JSON 时用 bench/lib/timestat 采样这次 `vuna elab .` 的
#   墙钟 / CPU / 峰值 RSS，写入 JSON（供 scripts/ci/check-elab-perf.sh 对比）。
set -eu

compiler=${1:?usage: check-stage.sh COMPILER_DIR [TIMING_JSON]}
timing_json=${2:-}
root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
cd "$root"

# 项目资源预算（budgets.toml）：检查同样受每次运行的内存上限约束。
VUNA_REPO_ROOT="$root"
export VUNA_REPO_ROOT
# shellcheck source=budgets.sh
. "$root/scripts/ci/budgets.sh"

echo "check-stage: $("$compiler/bin/vuna" --version 2>/dev/null || echo "$compiler") 检查 $root ..." >&2
if [ -z "$timing_json" ]; then
  exec "$compiler/bin/vuna" elab .
fi

work=$(mktemp -d "${TMPDIR:-/tmp}/vuna-check-stage.XXXXXX")
trap 'rm -rf "$work"' EXIT HUP INT TERM
timestat=$work/timestat
cc_bin=${CC:-cc}
if command -v "$cc_bin" >/dev/null 2>&1; then
  "$cc_bin" -O2 -o "$timestat" "$root/bench/lib/timestat.c"
elif command -v nix >/dev/null 2>&1; then
  nix develop -c "$cc_bin" -O2 -o "$timestat" "$root/bench/lib/timestat.c"
else
  echo "check-stage: 需要 cc 编译测时工具（请在 nix develop 下运行或安装 cc）" >&2
  exit 2
fi

measure=$work/measure
rc=0
"$timestat" --timeout-ms "${VUNA_CHECK_TIMEOUT_MS:-1800000}" --inherit \
  --measure-out "$measure" -- "$compiler/bin/vuna" elab . || rc=$?

read -r wall_us user_us sys_us rss_kb child_rc <"$measure"
wall_s=$(awk -v v="$wall_us" 'BEGIN { printf "%.3f", v / 1000000 }')
user_s=$(awk -v v="$user_us" 'BEGIN { printf "%.3f", v / 1000000 }')
sys_s=$(awk -v v="$sys_us" 'BEGIN { printf "%.3f", v / 1000000 }')
mkdir -p "$(dirname "$timing_json")"
printf '{"schema":1,"wall_s":%s,"user_s":%s,"sys_s":%s,"rss_kb":%s,"rc":%s}\n' \
  "$wall_s" "$user_s" "$sys_s" "$rss_kb" "$child_rc" >"$timing_json"
printf 'check-stage: elab . wall=%ss cpu=%ss rss=%sKB\n' \
  "$wall_s" "$(awk -v u="$user_s" -v s="$sys_s" 'BEGIN { printf "%.2f", u + s }')" "$rss_kb" >&2
exit "$rc"

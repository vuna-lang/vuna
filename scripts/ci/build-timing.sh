#!/usr/bin/env bash
# 构建单个自举阶段并把计时落盘。
#
# 计时由 `nix/build/compilers.nix` 的 chainStage 产生：它用 GNU time 包住整条链里唯一一次
# `vuna build`，在构建日志里打一行
#   vuna-chain-timing stage=<stage> wall_s=<秒> user_s=<秒> sys_s=<秒> rss_kb=<KB>
# 本脚本只负责跑 `nix build`、把日志留在 OUTDIR、解析这一行；不改产物、不重复构建。
#
# 用法: scripts/ci/build-timing.sh run --stage NAME --attr ATTR --outdir DIR [--impure] [--rebuild]
#
# stdout: 该阶段的 store 路径（供调用方拼 GITHUB_OUTPUT 或继续使用）。
# 产物: OUTDIR/NAME.log / OUTDIR/NAME.path / OUTDIR/NAME.json
#   NAME.json 的 built=false 表示派生在 Cachix 命中、本机没有构建，也就没有本机计时；
#   scripts/ci/check-build-perf.sh 据此跳过对比。
set -euo pipefail

usage() {
  cat <<'EOF'
usage: build-timing.sh run --stage NAME --attr ATTR --outdir DIR [--impure] [--rebuild]

options:
  --stage NAME   阶段名（stage1 / stage2 / stage3；也是产物文件名前缀）
  --attr ATTR    要构建的 flake 属性（例如 .#src-vuna-stage1）
  --outdir DIR   日志、路径与计时 JSON 的输出目录
  --impure       透传 `nix build --impure`（发版构建版本串需要）
  --rebuild      透传 `nix build --rebuild`（本地性能复现强制重编，绕过 Cachix 命中）
  -h, --help     显示帮助
EOF
}

die() {
  printf 'build-timing: %s\n' "$*" >&2
  exit 2
}

mode=${1:-}
if [ $# -gt 0 ]; then shift; fi
[ "$mode" = run ] || {
  case "$mode" in
    -h | --help | help)
      usage
      exit 0
      ;;
  esac
  die "未知模式 $mode（--help 查看用法）"
}

stage=""
attr=""
outdir=""
impure=0
rebuild=0
while [ $# -gt 0 ]; do
  case $1 in
    --stage)
      [ $# -ge 2 ] || die "--stage 需要值"
      stage=$2
      shift 2
      ;;
    --stage=*)
      stage=${1#*=}
      shift
      ;;
    --attr)
      [ $# -ge 2 ] || die "--attr 需要值"
      attr=$2
      shift 2
      ;;
    --attr=*)
      attr=${1#*=}
      shift
      ;;
    --outdir)
      [ $# -ge 2 ] || die "--outdir 需要值"
      outdir=$2
      shift 2
      ;;
    --outdir=*)
      outdir=${1#*=}
      shift
      ;;
    --impure)
      impure=1
      shift
      ;;
    --rebuild)
      rebuild=1
      shift
      ;;
    -h | --help)
      usage
      exit 0
      ;;
    *) die "未知参数 $1（--help 查看用法）" ;;
  esac
done

[ -n "$stage" ] || die "需要 --stage"
[ -n "$attr" ] || die "需要 --attr"
[ -n "$outdir" ] || die "需要 --outdir"

root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
case "$outdir" in
  /*) ;;
  *) outdir="$(pwd)/$outdir" ;;
esac
mkdir -p "$outdir"
cd "$root"

log="$outdir/$stage.log"
pathfile="$outdir/$stage.path"
json="$outdir/$stage.json"
: >"$log"

nix_args=(build -L --no-link --print-out-paths)
[ "$impure" -eq 1 ] && nix_args=(build --impure -L --no-link --print-out-paths)
[ "$rebuild" -eq 1 ] && nix_args+=(--rebuild)

# 日志边落盘边透传：step 超时被杀时日志仍然可读。
set +e
nix "${nix_args[@]}" "$attr" 2>&1 >"$pathfile" | tee "$log" >&2
rc=${PIPESTATUS[0]}
set -e
if [ "$rc" -ne 0 ]; then
  printf 'build-timing: %s 构建失败（exit %s），日志见 %s\n' "$stage" "$rc" "$log" >&2
  exit "$rc"
fi

path=$(tr -d '\r\n' <"$pathfile")
[ -n "$path" ] || {
  printf 'build-timing: %s 没有输出 store 路径\n' "$stage" >&2
  exit 1
}
printf '%s\n' "$path" >"$pathfile"

# 只有本 job 真的执行了构建才有本机计时；Cachix 命中时日志里只有 copying。
built=false
if grep -q "building '.*src-vuna-$stage-.*\.drv'" "$log"; then
  built=true
fi

marker=$(sed -n \
  "s/.*vuna-chain-timing stage=$stage wall_s=\([0-9][0-9.]*\) user_s=\([0-9][0-9.]*\) sys_s=\([0-9][0-9.]*\) rss_kb=\([0-9][0-9]*\).*/\1 \2 \3 \4/p" \
  "$log" | tail -n 1)

if [ "$built" = true ] && [ -z "$marker" ]; then
  printf 'build-timing: %s 构建了但没有计时行（检查 chainStage 的 GNU time 包装）\n' "$stage" >&2
fi

if [ -n "$marker" ]; then
  read -r wall user sys rss <<<"$marker"
  printf '{"schema":1,"stage":"%s","built":%s,"wall_s":%s,"user_s":%s,"sys_s":%s,"rss_kb":%s,"path":"%s"}\n' \
    "$stage" "$built" "$wall" "$user" "$sys" "$rss" "$path" >"$json"
  printf 'build-timing: %s built=%s wall=%ss cpu=%ss rss=%sKB\n' \
    "$stage" "$built" "$wall" "$(awk -v u="$user" -v s="$sys" 'BEGIN { printf "%.2f", u + s }')" "$rss" >&2
else
  printf '{"schema":1,"stage":"%s","built":%s,"path":"%s"}\n' \
    "$stage" "$built" "$path" >"$json"
  printf 'build-timing: %s built=%s（无本机计时）\n' "$stage" "$built" >&2
fi

printf '%s\n' "$path"

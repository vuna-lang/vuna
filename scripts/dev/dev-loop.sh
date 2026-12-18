#!/usr/bin/env bash
# 树内开发循环：用 native 工具链增量构建当前单一 `vuna` 二进制并执行。
#
# 用法:
#   scripts/dev/dev-loop.sh [--no-build] [--no-cache] [--print-env] [--compiler PATH] -- ARGS...
#
#   --no-build   只组装环境，不构建
#   --no-cache   忽略缓存的编译器路径
#   --print-env  打印 `export KEY=VALUE`（可 eval）后退出
#   --compiler P 指定构建用的 vuna；默认 .#src-vuna（路径缓存在 .local/dev-loop/compiler）
set -euo pipefail

ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)
log() { printf '[dev-loop] %s\n' "$*" >&2; }
die() {
  printf '[dev-loop] error: %s\n' "$*" >&2
  exit 2
}

usage() {
  awk 'NR == 1 { next } /^#/ { sub(/^# ?/, ""); print; next } { exit }' "${BASH_SOURCE[0]}"
}

no_build=0 no_cache=0 print_env=0 compiler_arg=""
args=()
while [ $# -gt 0 ]; do
  case $1 in
    --no-build)
      no_build=1
      shift
      ;;
    --no-cache)
      no_cache=1
      shift
      ;;
    --print-env)
      print_env=1
      shift
      ;;
    --compiler)
      [ $# -ge 2 ] || die "--compiler 需要参数"
      compiler_arg=$2
      shift 2
      ;;
    --compiler=*)
      compiler_arg=${1#*=}
      shift
      ;;
    -h | --help)
      usage
      exit 0
      ;;
    --)
      shift
      args=("$@")
      break
      ;;
    -*) die "未知选项 $1（vuna 参数请放在 -- 之后）" ;;
    *)
      args+=("$1")
      shift
      ;;
  esac
done

resolve_compiler() {
  if [ -n "$compiler_arg" ]; then
    [ -x "$compiler_arg" ] || die "--compiler 不可执行: $compiler_arg"
    printf '%s\n' "$compiler_arg"
    return 0
  fi
  local memo="$ROOT/.local/dev-loop/compiler" memo_bin=
  if [ "$no_cache" -eq 0 ] && [ -s "$memo" ]; then
    memo_bin=$(cat "$memo")
    if [ -x "$memo_bin" ]; then
      printf '%s\n' "$memo_bin"
      return 0
    fi
  fi
  log 'resolving .#src-vuna'
  local out
  out=$(nix build --no-link --print-out-paths "$ROOT#src-vuna" | tail -n 1)
  [ -n "$out" ] || die 'nix build .#src-vuna 没有返回产物路径'
  memo_bin="$out/bin/vuna"
  mkdir -p "$(dirname "$memo")"
  printf '%s\n' "$memo_bin" >"$memo"
  printf '%s\n' "$memo_bin"
}

COMPILER=$(resolve_compiler)
log "compiler: $COMPILER"
OUT="$ROOT/packages/compiler/vunac/.output"

if [ "$no_build" -eq 0 ]; then
  log "build vuna"
  "$COMPILER" pack --target native --out "$OUT" "$ROOT/packages/compiler/vunac"
fi

BIN="$OUT/bin/vuna"
if [ "$print_env" -eq 1 ]; then
  printf 'export VUNA=%q\n' "$BIN"
  printf 'export VUNAC=%q\n' "$BIN"
  printf 'export VUNA_BASE=%q\n' "$ROOT/packages/shared/base"
  printf 'export VUNA_PRELUDE=%q\n' "$ROOT/packages/shared/prelude"
  exit 0
fi

if [ "$no_build" -eq 0 ] && [ ! -x "$BIN" ]; then
  BIN=$(find "$OUT" -type f -path '*/bin/vuna' | head -n 1)
fi
[ -x "$BIN" ] || die "找不到产物 $OUT/bin/vuna"

exec env VUNA="$BIN" VUNAC="$BIN" \
  VUNA_BASE="$ROOT/packages/shared/base" \
  VUNA_PRELUDE="$ROOT/packages/shared/prelude" \
  "$BIN" "${args[@]}"

#!/usr/bin/env bash
# 树内开发循环：用同一个编译器（默认 native 编译器 `src-vunac`）增量构建插件包，然后直接 exec 目标插件二进制。
#
# 为什么不直接 `nix run .#vuna`：产品派生一次构建全部插件，而这里只重建你指定的包；包状态默认写
# 包内 `.vuna`（`VUNA_PKG_STATE` 可覆盖），所以依赖包走接口复用。门禁与本地循环不走产品 CLI：
# 命令按 `cmd` 解析到拥有它的插件二进制（编译器命令直接 exec 编译器），`vuna` 只在 `-p cli` 显式点名时使用。
#
# 用法:
#   scripts/dev/dev-loop.sh [-p PKG]... [--all] [--no-build] [--no-cache] [--print-env] [--compiler PATH] -- ARGS...
#
#   -p, --pkg PKG    构建该包（可重复）。短名: cli / toolchain / test / compiler
#       --all        构建全部插件（cli / toolchain / test；不含 compiler）
#       --no-build   只组装环境，不构建
#       --no-cache   忽略缓存的编译器路径，重新解析 native 编译器
#       --print-env  打印 `export KEY=VALUE`（可 eval）后退出
#       --compiler P 指定构建/执行用的编译器；默认 native 编译器（路径缓存在 .local/dev-loop/compiler）
#   --               之后的参数原样交给目标二进制
#
# 例:
#   scripts/dev/dev-loop.sh -p toolchain -- run smoke/pure
#   scripts/dev/dev-loop.sh -p compiler -- version        # 构建工作树编译器
#   scripts/dev/dev-loop.sh --compiler packages/compiler/vunac/.output/bin/vunac -- check .
#   scripts/dev/dev-loop.sh --all -- version
#   eval "$(scripts/dev/dev-loop.sh --print-env)"
set -euo pipefail

ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)
CORE_PKGS=(vuna vuna-toolchain vuna-test)
PLUGIN_DIRS=(cli toolchain test)

log() { printf '[dev-loop] %s\n' "$*" >&2; }
die() {
  printf '[dev-loop] error: %s\n' "$*" >&2
  exit 2
}

usage() {
  awk 'NR == 1 { next } /^#/ { sub(/^# ?/, ""); print; next } { exit }' "${BASH_SOURCE[0]}"
}

pkg_of_alias() {
  case $1 in
    compiler) printf 'vunac\n' ;;
    cli) printf 'vuna\n' ;;
    toolchain) printf 'vuna-toolchain\n' ;;
    test) printf 'vuna-test\n' ;;
    *) printf '%s\n' "$1" ;;
  esac
}

dir_of_pkg() {
  case $1 in
    vunac) printf 'compiler/vunac\n' ;;
    vuna) printf 'tools/cli\n' ;;
    vuna-toolchain) printf 'tools/toolchain\n' ;;
    vuna-test) printf 'tools/test\n' ;;
    *) printf '' ;;
  esac
}

build_pkg() {
  local pkg=$1 start
  start=$SECONDS
  log "build $pkg"
  if "$COMPILER" pack --package "$pkg" "$ROOT" >&2; then
    if [ $((SECONDS - start)) -le 0 ]; then
      log "build $pkg ok (<1s)"
    else
      log "build $pkg ok ($((SECONDS - start))s)"
    fi
  else
    log "build $pkg failed"
    log 'hint: 换分支/rebase 后编译器可能过旧；删掉 .local/dev-loop/compiler 再重试'
    exit 1
  fi
}

owner_of_cmd() {
  case $1 in
    run | doc | deps | add | clean | fetch | new) printf 'vuna-toolchain\n' ;;
    test) printf 'vuna-test\n' ;;
    *) return 1 ;;
  esac
}

resolve_target() {
  local cmd=${args[0]:-} owner dir
  case "$cmd" in
    '' | -h | --help | help | version | --version | check | build | compile | pack | audit-elab | audit-ir | explain)
      printf '%s\n' "$COMPILER"
      return 0
      ;;
  esac
  if [ ${#pkgs[@]} -eq 1 ] && [ "${pkgs[0]}" = vuna ]; then
    printf '%s\n' "$ROOT/packages/tools/cli/.output/bin/vuna"
    return 0
  fi
  if owner=$(owner_of_cmd "$cmd"); then
    dir=$(dir_of_pkg "$owner")
    [ -n "$dir" ] || return 1
    printf '%s\n' "$ROOT/packages/$dir/.output/bin/$owner"
    return 0
  fi
  if [ ${#pkgs[@]} -eq 1 ]; then
    dir=$(dir_of_pkg "${pkgs[0]}")
    [ -n "$dir" ] || return 1
    printf '%s\n' "$ROOT/packages/$dir/.output/bin/${pkgs[0]}"
    return 0
  fi
  return 1
}

resolve_compiler() {
  if [ -n "${compiler_arg:-}" ]; then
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
  log 'resolving .#src-vunac (native)'
  local out
  out=$(nix build --no-link --print-out-paths "$ROOT#src-vunac" | tail -n 1)
  [ -n "$out" ] || die 'nix build .#src-vunac 没有返回产物路径'
  mkdir -p "$(dirname -- "$memo")"
  printf '%s/bin/vunac\n' "$out" >"$memo"
  printf '%s/bin/vunac\n' "$out"
}

add_exec_dir() {
  local dir=$1
  [ -d "$dir" ] || return 0
  case ":${exec_path:-}:" in
    *":$dir:"*) return 0 ;;
  esac
  if [ -z "${exec_path:-}" ]; then
    exec_path=$dir
  else
    exec_path="$exec_path:$dir"
  fi
}

compiler_arg=
all=0
no_build=0
no_cache=0
print_env=0
pkgs=()
args=()

while [ $# -gt 0 ]; do
  case $1 in
    -h | --help)
      usage
      exit 0
      ;;
    -p | --pkg)
      [ $# -ge 2 ] || die "$1 需要参数"
      pkgs+=("$(pkg_of_alias "$2")")
      shift 2
      ;;
    --pkg=*)
      pkgs+=("$(pkg_of_alias "${1#*=}")")
      shift
      ;;
    --all)
      all=1
      shift
      ;;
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
      [ $# -ge 2 ] || die "$1 需要参数"
      compiler_arg=$2
      shift 2
      ;;
    --compiler=*)
      compiler_arg=${1#*=}
      shift
      ;;
    --)
      shift
      args=("$@")
      break
      ;;
    -*)
      die "未知选项 $1（vuna 参数请放在 -- 之后）"
      ;;
    *)
      die "多余参数 $1（包用 -p/--pkg；vuna 参数请放在 -- 之后）"
      ;;
  esac
done

ensure_builtin_artifacts() {
  local out
  out=$(nix build --no-link --print-out-paths "$ROOT#src-vuna-core-state" | tail -n 1)
  [ -f "$out/CoreState.vuna" ] || die "找不到 .#src-vuna-core-state 产物: ${out:-<空>}"
  [ -f "$out/CoreSurface.vuna" ] || die "找不到 .#src-vuna-core-state 的表面投影: ${out:-<空>}"
  mkdir -p "$ROOT/packages/compiler/vunac-driver/lib/Vunac/Builtin" \
    "$ROOT/packages/tools/toolkit-core/lib/Vuna/Toolkit"
  cp "$out/CoreState.vuna" "$ROOT/packages/compiler/vunac-driver/lib/Vunac/Builtin/CoreState.vuna"
  chmod u+w "$ROOT/packages/compiler/vunac-driver/lib/Vunac/Builtin/CoreState.vuna"
  cp "$out/CoreSurface.vuna" "$ROOT/packages/tools/toolkit-core/lib/Vuna/Toolkit/CoreSurface.vuna"
  chmod u+w "$ROOT/packages/tools/toolkit-core/lib/Vuna/Toolkit/CoreSurface.vuna"
}

COMPILER=$(resolve_compiler)
log "compiler: $COMPILER"
ensure_builtin_artifacts

if [ "$no_build" -eq 0 ]; then
  if [ "$all" -eq 1 ]; then
    for pkg in "${CORE_PKGS[@]}"; do
      build_pkg "$pkg"
    done
  else
    for pkg in "${pkgs[@]}"; do
      build_pkg "$pkg"
    done
  fi
fi

exec_path=
add_exec_dir "$(dirname -- "$COMPILER")"
for dir in "${PLUGIN_DIRS[@]}"; do
  add_exec_dir "$ROOT/packages/$dir/.output/bin"
done

base_dir=$ROOT/packages/shared/base
[ -f "$base_dir/vuna.toml" ] || die "找不到 base: $base_dir"

if [ "$print_env" -eq 1 ]; then
  printf 'export VUNA_BASE=%q\n' "$base_dir"
  printf 'export VUNAC=%q\n' "$COMPILER"
  printf 'export VUNA_EXEC_PATH=%q\n' "$exec_path"
  if [ -x "$ROOT/packages/tools/toolchain/.output/bin/vuna-toolchain" ]; then
    printf 'export VUNA_TOOLCHAIN=%q\n' "$ROOT/packages/tools/toolchain/.output/bin/vuna-toolchain"
  fi
  exit 0
fi

TARGET=$(resolve_target) || die '无法确定目标二进制：用 -p 指定插件，或把编译器命令放在 -- 之后'
[ -x "$TARGET" ] || die "找不到目标二进制 $TARGET；去掉 --no-build 并加 -p <包> 构建它"

env_args=("VUNA_BASE=$base_dir" "VUNAC=$COMPILER" "VUNA_EXEC_PATH=$exec_path")
if [ -x "$ROOT/packages/tools/toolchain/.output/bin/vuna-toolchain" ]; then
  env_args+=("VUNA_TOOLCHAIN=$ROOT/packages/tools/toolchain/.output/bin/vuna-toolchain")
fi

exec env "${env_args[@]}" "$TARGET" "${args[@]}"

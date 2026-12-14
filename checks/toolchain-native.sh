#!/bin/sh
# checks.vuna-toolchain-native-build：每个工具链包用 native 编译器构建，并通过 native
# CLI 跑一轮功能冒烟。
#
# 覆盖 fmt/lint/lsp/repl/test/dev/gate/toolchain 这些包 × native 构建 + 功能：既证明它们
# 能被 native 编译器编出来，也证明组装到一起后命令真的能用（不只是 `--help` 不崩）。
#
# 由 vuna-dev checks 调用：cwd 是已暂存的工作树，$1 是输出目录，$VUNA 是产品 CLI
# （组装冒烟：验证装到一起后命令能用），$VUNAC 是编译器（pack 用）。每个包独立
# `VUNA_PKG_STATE`，不污染开发缓存。
set -eu

OUT=${1:?usage: vuna-toolchain-native.sh OUT}
: "${VUNA:?VUNA 未设置}"
: "${VUNAC:?VUNAC 未设置}"
: "${VUNA_BASE:?VUNA_BASE 未设置}"

work=$(mktemp -d "${TMPDIR:-/tmp}/vuna-toolchain-native.XXXXXX")
trap 'rm -rf "$work"' EXIT
export VUNA_PKG_STATE="$work/state"
mkdir -p "$VUNA_PKG_STATE"

packages="vunac cli toolchain fmt lint lsp repl test dev gate"
rows="$work/rows.tsv"
exec_dir="$work/exec"
: >"$rows"
mkdir -p "$exec_dir"

# 包目录 → 产物二进制名（`pack` 按包名命名）。
binary_of() {
  case "$1" in
    cli) printf 'vuna\n' ;;
    vunac) printf 'vunac\n' ;;
    *) printf 'vuna-%s\n' "$1" ;;
  esac
}

# 包目录名 → 仓库内路径（区域是目录事实）。
pkg_path_of() {
  case "$1" in
    vunac) printf 'packages/compiler/vunac\n' ;;
    *) printf 'packages/tools/%s\n' "$1" ;;
  esac
}

for pkg in $packages; do
  bin=$(binary_of "$pkg")
  out="$work/$pkg"
  log="$work/$pkg.log"
  if ! "$VUNAC" pack --target native --out "$out" "$(pkg_path_of "$pkg")" >"$log" 2>&1; then
    echo "toolchain-native: $pkg build failed" >&2
    tail -20 "$log" >&2
    exit 1
  fi
  if [ ! -x "$out/bin/$bin" ]; then
    echo "toolchain-native: $pkg missing $out/bin/$bin" >&2
    exit 1
  fi
  cp "$out/bin/$bin" "$exec_dir/$bin"
  printf '%s\tnative-built\t%s\n' "$pkg" "$bin" >>"$rows"
done

# ---- 功能冒烟：只用刚组装出的 native 二进制（含 native 编译器）----
export VUNA_EXEC_PATH="$exec_dir"
export VUNA="$exec_dir/vuna"
export VUNA_PKG_STATE="$work/state-func"
mkdir -p "$VUNA_PKG_STATE"

fixture="$work/fixture.vuna"
printf 'main : Int\nmain = 1 + 2\n' >"$fixture"

smoke() {
  name=$1
  shift
  log="$work/smoke-$name.log"
  if ! "$@" >"$log" 2>&1; then
    echo "toolchain-native: functional smoke '$name' failed" >&2
    cat "$log" >&2
    exit 1
  fi
  printf 'functional\t%s\tok\n' "$name" >>"$rows"
}

smoke version "$VUNA" --version
smoke check "$VUNA" check "$fixture"
smoke fmt-check "$VUNA" fmt --check packages/shared/base/lib/Base/Data/Bool.vuna
smoke lint "$VUNA" lint --max-warnings 0 packages/shared/base/lib/Base/Data/Bool.vuna
smoke gate-verify "$exec_dir/vuna-gate" verify list
smoke test-list "$VUNA" test --list
smoke repl sh -c 'printf "1 + 2\n" | "$VUNA" repl | grep -q "vuna> 3"'

{
  echo "# package/phase\tresult\tdetail"
  cat "$rows"
} >"$OUT/toolchain-native.tsv"
count=$(printf '%s\n' $packages | wc -l | tr -d ' ')
echo "toolchain-native: $count packages native-built; 7 functional smokes passed"
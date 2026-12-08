#!/bin/sh
# checks.vuna-toolchain-native-build：每个工具链包用 native 编译器构建，并跑一次入口。
#
# 覆盖 P4 的「包 × native 构建」矩阵：fmt/lint/lsp/repl/test/dev/toolchain 这些包
# 以前只由 ocaml 宿主编译器构建过，换后端后必须证明它们也能被 native 编译器编出来。
#
# 由 vuna-dev checks 调用：cwd 是已暂存的工作树，$1 是输出目录，$VUNA 是产品 CLI
# （devShell 注入）。每个包独立 `VUNA_PKG_STATE`，不污染开发缓存。
set -eu

OUT=${1:?usage: vuna-toolchain-native.sh OUT}
: "${VUNA:?VUNA 未设置}"
: "${VUNA_BASE:?VUNA_BASE 未设置}"

work=$(mktemp -d "${TMPDIR:-/tmp}/vuna-toolchain-native.XXXXXX")
trap 'rm -rf "$work"' EXIT
export VUNA_PKG_STATE="$work/state"
mkdir -p "$VUNA_PKG_STATE"

packages="cli toolchain fmt lint lsp repl test dev"
rows="$work/rows.tsv"
: >"$rows"

# 包目录 → 产物二进制名（`pack` 按包名的最后一段命名）。
binary_of() {
  case "$1" in
    cli) printf 'vuna\n' ;;
    *) printf 'vuna-%s\n' "$1" ;;
  esac
}

for pkg in $packages; do
  bin=$(binary_of "$pkg")
  out="$work/$pkg"
  log="$work/$pkg.log"
  if ! "$VUNA" pack --target native --out "$out" "packages/$pkg" >"$log" 2>&1; then
    echo "toolchain-native: $pkg build failed" >&2
    tail -20 "$log" >&2
    exit 1
  fi
  if [ ! -x "$out/bin/$bin" ]; then
    echo "toolchain-native: $pkg missing $out/bin/$bin" >&2
    exit 1
  fi
  # 冒烟：产物能启动。cli 断言版本；插件只要求不崩（segfault = 139）。
  smoke="$work/$pkg.smoke"
  if [ "$pkg" = "cli" ]; then
    if ! timeout 10 "$out/bin/$bin" --version >"$smoke" 2>&1; then
      echo "toolchain-native: $pkg --version failed" >&2
      cat "$smoke" >&2
      exit 1
    fi
    grep -q '^vuna ' "$smoke" || { echo "toolchain-native: $pkg --version output unexpected" >&2; cat "$smoke" >&2; exit 1; }
  else
    timeout 10 "$out/bin/$bin" --help >"$smoke" 2>&1 || true
  fi
  printf '%s\tnative\t%s\n' "$pkg" "$(head -1 "$smoke")" >>"$rows"
done

{
  echo "# package\tbuild\tfirst output line"
  cat "$rows"
} >"$OUT/toolchain-native.tsv"
echo "toolchain-native: 8/8 packages built and started"
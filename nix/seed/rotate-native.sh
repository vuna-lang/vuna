#!/bin/sh
# native seed rotation：用当前编译器从 compiler 包生成 seed-native/ 的 .s 文件集。
#
# 用法: sh nix/seed/rotate-native.sh [COMPILER]
#   COMPILER  当前 stage 1 编译器（`pack --no-compile --target native` 兼容），
#             默认 ./result-compiler/bin/vunac
#             （`nix build .#vunac-native --out-link result-compiler` 的产物）
#
# 生成与 TCB 断言全部在临时目录完成，通过后才替换 seed-native/。
# native fixed point（stage1 == stage2）由 `checks.seed-native-selfhost` 验证；
# rotation 本身不运行 seed 二进制。
set -eu
cd "$(dirname "$0")/../.."

VUNA=${1:-${VUNA:-./result-compiler/bin/vunac}}
[ -x "$VUNA" ] || { echo "seed-native-rotate: 找不到编译器：$VUNA" >&2; exit 1; }

export VUNA_ELAB_FULL=1
export VUNA_IFACE_WRITE=0

tmp=$(mktemp -d "${TMPDIR:-/tmp}/vunac-native-seed-rotate.XXXXXX") || exit 1
new_seed="seed-native.new.$$"
old_seed="seed-native.old.$$"
version_rel=packages/shared/compiler-base/lib/Vunac/Base/Version.vuna
version_bak="$tmp/Version.vuna.orig"
cleanup() {
  if [ ! -e seed-native ] && [ -e "$old_seed" ]; then
    mv "$old_seed" seed-native
  fi
  if [ -f "$version_bak" ]; then
    cp "$version_bak" "$version_rel"
  fi
  rm -rf "$tmp" "$new_seed" "$old_seed"
}
trap cleanup EXIT INT TERM

# 编译器源码里的内建 `Core` 产物是构建输出（不入库）。rotation 的源码输入
# 必须先在仓库根生成它们，否则 `packages/compiler/vunac-driver` / `packages/tools/toolkit-core` 缺模块。
# 用当前 flake 源的 `vuna-core-state` 派生（而不是 shell 里可能过期的生成器），产物也留在
# 工作树里供后续自检 / 工具面读取。
core_state_rel=packages/compiler/vunac-driver/lib/Vunac/Builtin/CoreState.vuna
core_surface_rel=packages/tools/toolkit-core/lib/Vuna/Toolkit/CoreSurface.vuna
core_state_out=$(nix build --no-link --print-out-paths .#vuna-core-state | tail -n 1)
[ -f "$core_state_out/CoreState.vuna" ] || {
  echo "seed-native-rotate: 找不到 Core 产物：${core_state_out:-<空>}" >&2
  exit 1
}
[ -f "$core_state_out/CoreSurface.vuna" ] || {
  echo "seed-native-rotate: 找不到 Core 表面投影产物：${core_state_out:-<空>}" >&2
  exit 1
}
mkdir -p "$(dirname "$core_state_rel")" "$(dirname "$core_surface_rel")"
cp "$core_state_out/CoreState.vuna" "$core_state_rel"
chmod u+w "$core_state_rel"
cp "$core_state_out/CoreSurface.vuna" "$core_surface_rel"
chmod u+w "$core_surface_rel"

# 版本模块同样是构建期生成物：`.s` 里会带上版本号，所以 rotation 也要用生成的模块
# （release 口径，只由源码内容决定，同源码轮换两次得到同一份 .s）。用完恢复工作树的占位。
cp "$version_rel" "$version_bak"
version_out=$(VUNA_BUILD_KIND=release VUNA_BUILD_DIRTY=0 nix build --impure --no-link --print-out-paths .#vuna-version-module | tail -n 1)
[ -f "$version_out/Version.vuna" ] || {
  echo "seed-native-rotate: 找不到生成的版本模块：${version_out:-<空>}" >&2
  exit 1
}
cp "$version_out/Version.vuna" "$version_rel"
chmod u+w "$version_rel"

# 两遍生成使用各自全新的包状态目录，避免共享缓存改变路径归一。
export VUNA_PKG_STATE="$tmp/store-a"
VUNA_BASE="$PWD/packages/shared/base" "$VUNA" pack --no-compile --target native --out "$tmp/seed" packages/compiler/vunac

sh nix/seed/tcb-check.sh nix/seed/forbidden.txt "$tmp/seed"

# seed 闭包 = `packages/shared` 与 `packages/compiler` 下的全部包；`packages/tools` 永不进 seed。
seed_pkgs=$(printf '%s\n' packages/shared/* packages/compiler/*)
source_files=$(find $seed_pkgs -type f -name '*.vuna' ! -path "$core_state_rel" ! -path "$version_rel" | wc -l | tr -d ' ')
source_digest=$(
  find $seed_pkgs -type f -name '*.vuna' ! -path "$core_state_rel" ! -path "$version_rel" -print |
    LC_ALL=C sort |
    while IFS= read -r f; do sha256sum "$f"; done |
    sha256sum | cut -d' ' -f1
)
seed_s=$(find "$tmp/seed" -type f -name '*.s' | wc -l | tr -d ' ')
seed_files=$(find "$tmp/seed" -type f | wc -l | tr -d ' ')
git_commit=$(git rev-parse HEAD 2>/dev/null || printf 'unknown')
rotated_at=$(date -u +%Y-%m-%dT%H:%M:%SZ)

rm -rf "$new_seed"
cp -r "$tmp/seed" "$new_seed"
if [ -e seed-native ]; then
  mv seed-native "$old_seed"
fi
if ! mv "$new_seed" seed-native; then
  if [ -e "$old_seed" ]; then
    mv "$old_seed" seed-native
  fi
  echo "seed-native-rotate: 错误：无法把新 seed-native 就位，已回滚旧 seed-native" >&2
  exit 1
fi
rm -rf "$old_seed"

( cd seed-native && find . -type f -print | sed 's|^\./||' ) | LC_ALL=C sort >nix/seed/files-native.txt

meta_tmp="nix/seed/rotation-native.txt.tmp"
{
  printf '# 由 nix/seed/rotate-native.sh 生成。记录 seed-native/ 对应（rotation 时）的源码状态。\n'
  printf '# 仅供审计与滞后报告；CI 不因 seed 落后于源码而失败。\n'
  printf 'rotated_at=%s\n' "$rotated_at"
  printf 'source_digest=sha256:%s\n' "$source_digest"
  printf 'source_files=%s\n' "$source_files"
  printf 'seed_s=%s\n' "$seed_s"
  printf 'seed_files=%s\n' "$seed_files"
  printf 'git_commit=%s\n' "$git_commit"
} >"$meta_tmp"
mv "$meta_tmp" nix/seed/rotation-native.txt

echo "seed-native-rotate: 已生成 seed-native/（$(find seed-native -type f | wc -l | tr -d ' ') 个文件），TCB 通过，元数据已写入 nix/seed/rotation-native.txt"
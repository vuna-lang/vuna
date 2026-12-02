#!/bin/sh
# seed rotation：用当前编译器从 compiler 包生成 seed-ocaml/ 多文件文件集。
#
# 前提：当前 seed 能编译当前源码（nix flake check 通过）。
# 用法: sh nix/seed/rotate.sh [COMPILER]
#   COMPILER  当前 stage 1 编译器（`pack --no-compile` 兼容），
#             默认 ./result-compiler/bin/vuna-compiler
#             （`nix build .#vuna-ocaml-compiler --out-link result-compiler` 的产物）
#
# seed 只覆盖编译器入口闭包（packages/compiler/app/Main.vuna 的 import 闭包，
# 含它依赖的 packages/ir 与 packages/compiler-base 模块），
# 工具链（fmt/lint/repl/doc/test）不在种子里。
#
# 生成与校验全部在临时目录完成：只有 TCB 断言与 fixed point 都通过后才替换 seed-ocaml/，
# 因此失败不会破坏工作树里的信任锚点。替换后写入 nix/seed/rotation.txt（审计元数据）。
#
# rotation 按需触发（见 docs/reference/bootstrap.md），不是每次 compiler/base 改动都做。
set -eu
cd "$(dirname "$0")/../.."

# 用法里写的是位置参数；漏赋值会让 `VUNA` 在 set -u 下报 unbound。
# 优先级：位置参数 > 环境变量 > 默认产品 CLI。
VUNA=${1:-${VUNA:-./result-compiler/bin/vuna-compiler}}
# seed rotation 必须让两遍生成走**完全相同的路径**：用各自全新的包状态目录（VUNA_PKG_STATE 指向
# 本次 rotation 的临时根），第一遍由产品 CLI 生成，第二遍由新 seed 生成。共享缓存会让
# runtime 位置表路径归一不同，触发 fixed point 假失败。
export VUNA_ELAB_FULL=1
# 同一原因：接口影子写完后这个 store 不会再被读，接口计算与落盘是纯开销。
export VUNA_IFACE_WRITE=0

tmp=$(mktemp -d "${TMPDIR:-/tmp}/vuna-seed-rotate.XXXXXX") || exit 1
# 分级替换用的临时名：复制到 seed-ocaml.new.$$ 后再 rename，失败时用 seed-ocaml.old.$$ 回滚。
# trap 兜底：若在「旧 seed 已移走、新 seed 尚未就位」的窗口里被信号打断，先把 old
# 移回 seed-ocaml/，再清理临时路径，避免信任锚点缺失。
new_seed="seed-ocaml.new.$$"
old_seed="seed-ocaml.old.$$"
cleanup() {
  if [ ! -e seed-ocaml ] && [ -e "$old_seed" ]; then
    mv "$old_seed" seed-ocaml
  fi
  rm -rf "$tmp" "$new_seed" "$old_seed"
}
trap cleanup EXIT INT TERM

# 从仓库根以包目录 "packages/compiler" 生成，保证嵌入的文件路径与提交后的 seed-ocaml/ 一致。
# 包级输出只有 split 一种模型；`--out` 只 codegen、不链接。
# 两遍各自全新的包状态目录：即使 devShell 默认了共享 VUNA_PKG_STATE，rotation 也不受影响。
export VUNA_PKG_STATE="$tmp/store-a"
"$VUNA" pack --no-compile --out "$tmp/seed" packages/compiler

# 种子必须只含 compiler 闭包：工具模块与旧 dynamic codegen 一旦出现都算错误。
sh nix/seed/tcb-check.sh nix/seed/forbidden.txt "$tmp/seed"

# 用生成的种子构建（在副本里构建，避免 .cmi/.cmx 污染待比较的文件集），
# 并验证它能逐字节重生成同一文件集（fixed point）。
cp -r "$tmp/seed" "$tmp/build-seed"
sh "$tmp/build-seed/build.sh" "$tmp/vuna-seed"
export VUNA_PKG_STATE="$tmp/store-b"
"$tmp/vuna-seed" pack --no-compile --out "$tmp/regen" packages/compiler
if ! diff -r "$tmp/seed" "$tmp/regen" >/dev/null 2>&1; then
  echo "seed-rotate: 错误：种子重生成的文件集与生成结果不一致" >&2
  diff -r "$tmp/seed" "$tmp/regen" | head -20 >&2
  exit 1
fi

# 计算 rotation 元数据（审计用；CI 不因 seed 落后于源码而失败）。
# 在替换 seed-ocaml/ 之前完成：任何计算失败都不会动信任锚点。
# 源码指纹 = 种子闭包源码（compiler/ + ir/ + compiler-base/ + target-ocaml/ + base/）按路径排序后的内容哈希链。
source_files=$(find packages/compiler packages/ir packages/compiler-base packages/target-ocaml packages/base -type f -name '*.vuna' | wc -l | tr -d ' ')
source_digest=$(
  find packages/compiler packages/ir packages/compiler-base packages/target-ocaml packages/base -type f -name '*.vuna' -print |
    LC_ALL=C sort |
    while IFS= read -r f; do sha256sum "$f"; done |
    sha256sum | cut -d' ' -f1
)
seed_ml=$(find "$tmp/seed" -type f -name '*.ml' | wc -l | tr -d ' ')
seed_files=$(find "$tmp/seed" -type f | wc -l | tr -d ' ')
git_commit=$(git rev-parse HEAD 2>/dev/null || printf 'unknown')
rotated_at=$(date -u +%Y-%m-%dT%H:%M:%SZ)

# 全部校验通过后再替换仓库里的 seed-ocaml/。分级替换：先完整复制到 seed-ocaml.new.$$，再把旧
# seed-ocaml/ rename 成 seed-ocaml.old.$$，最后把新副本 rename 就位。这样任意时刻 seed-ocaml/ 要么是
# 旧文件集、要么是新文件集，不会出现「删除后复制失败」的半空状态；就位失败则把旧
# seed-ocaml 移回（回滚）并以非零退出。
rm -rf "$new_seed"
cp -r "$tmp/seed" "$new_seed"
if [ -e seed-ocaml ]; then
  mv seed-ocaml "$old_seed"
fi
if ! mv "$new_seed" seed-ocaml; then
  if [ -e "$old_seed" ]; then
    mv "$old_seed" seed-ocaml
  fi
  echo "seed-rotate: 错误：无法把新 seed-ocaml 就位，已回滚旧 seed-ocaml" >&2
  exit 1
fi
rm -rf "$old_seed"
# 完整文件清单由 checks.seed-selfhost 读取（`.ml` 数量从清单推导）；rotation 时自动
# 同步，避免清单腐化。清单变更会进入 rotation 的 git diff，供 review 确认 TCB 边界。
( cd seed-ocaml && find . -path './.vuna-build' -prune -o -type f -print | sed 's|^\./||' ) | LC_ALL=C sort >nix/seed/files.txt

# 写元数据（同目录临时文件 + mv，尽量原子；元数据只用于审计）。
meta_tmp="nix/seed/rotation.txt.tmp"
{
  printf '# 由 nix/seed/rotate.sh 生成。记录 seed-ocaml/ 对应（rotation 时）的源码状态。\n'
  printf '# 仅供审计与滞后报告；CI 不因 seed 落后于源码而失败。\n'
  printf 'rotated_at=%s\n' "$rotated_at"
  printf 'source_digest=sha256:%s\n' "$source_digest"
  printf 'source_files=%s\n' "$source_files"
  printf 'seed_ml=%s\n' "$seed_ml"
  printf 'seed_files=%s\n' "$seed_files"
  printf 'git_commit=%s\n' "$git_commit"
} >"$meta_tmp"
mv "$meta_tmp" nix/seed/rotation.txt

echo "seed-rotate: 已生成 seed-ocaml/（$(find seed-ocaml -type f | wc -l | tr -d ' ') 个文件），fixed point 通过，元数据已写入 nix/seed/rotation.txt"

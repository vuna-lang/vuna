#!/bin/sh
# 自举链：bootstrap.lock（stage 0）→ stage1 → stage2 → stage3。
#
# 用法: scripts/release/bootstrap.sh OUT
#
# 三跳都是 Nix 派生（`.#src-vuna-stage1/2/3`）：输入是上一跳的 vuna 与当前源码，
# 全新包状态。发布（`release.yml`）与本地/CI 共用这一份实现。
#
# 发布前门禁：断言 stage2 == stage3；用 stage2 检查当前源码、跑 test --all，
# 并用旧锚点 vs stage2 跑全量 obs 确定性性能对比。
#
# OUT 下生成：
#   vuna/bin/vuna         stage 3 单一二进制（发布产物）
#   vuna/lib/vuna/        stage 3 的 vuna home 数据与身份（base / prelude 源码与身份文件）
#   stages.env            stage1 / stage2 / stage3 的 store 路径
#   chain/                stage1 / stage2 / stage3 的构建日志与计时 JSON（只进日志，不进产物）
#   bench/                stage2 性能门禁的 obs 报告与判定（只进日志，不进产物）
set -eu

out=${1:?usage: bootstrap.sh OUT}
: "${VUNA_BUILD_VERSION:?VUNA_BUILD_VERSION 未设置（产物根 build-version 的完整版本串）}"

root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
cd "$root"

case "$out" in
  /*) ;;
  *) out="$root/$out" ;;
esac

VUNA_REPO_ROOT="$root"
export VUNA_REPO_ROOT
# shellcheck source=../ci/budgets.sh
. "$root/scripts/ci/budgets.sh"

version=$VUNA_BUILD_VERSION
say() { printf 'bootstrap: %s\n' "$*" >&2; }
sha_of() { sha256sum "$1" | cut -d' ' -f1; }

rm -rf "$out/vuna"

build_stage() {
  bash scripts/ci/build-timing.sh run --impure --stage "$1" --attr ".#src-vuna-$1" --outdir "$out/chain"
}

anchor=$(nix build --impure --no-link --print-out-paths .#release-vuna)
anchor_bin="$anchor/bin/vuna"
say "stage1 ← 自举锚点（bootstrap.lock，$(sha_of "$anchor_bin" | cut -c1-12)）"
s1=$(build_stage stage1)

say "stage2 ← stage1"
s2=$(build_stage stage2)

say "stage3 ← stage2"
s3=$(build_stage stage3)

for d in "$s1" "$s2" "$s3"; do
  [ -x "$d/bin/vuna" ] || {
    say "$d 缺少 bin/vuna"
    exit 1
  }
done

h1=$(sha_of "$s1/bin/vuna")
h2=$(sha_of "$s2/bin/vuna")
h3=$(sha_of "$s3/bin/vuna")

if [ "$h2" != "$h3" ]; then
  say "stage2 与 stage3 的二进制不一致：$h2 != $h3"
  exit 1
fi

say "stage2 检查当前源码"
sh scripts/ci/check-stage.sh "$s2"

say "stage2 测试当前源码"
test_state="$out/test-state"
rm -rf "$test_state"
mkdir -p "$test_state"
VUNA_PKG_STATE="$test_state" "$s2/bin/vuna" test --all

say "stage2 性能门禁（旧锚点 vs stage2 全量 obs）"
BENCH_BASE_LABEL="上一版锚点" BENCH_TARGET_LABEL="stage2" \
  bash scripts/ci/bench-gate.sh "$out/bench" "$anchor_bin" "$s2/bin/vuna"

mkdir -p "$out/vuna/bin" "$out/vuna/lib"
cp "$s3/bin/vuna" "$out/vuna/bin/vuna"
chmod 0755 "$out/vuna/bin/vuna"
if [ -d "$s3/lib/vuna" ]; then
  cp -r "$s3/lib/vuna" "$out/vuna/lib/vuna"
  chmod -R u+w "$out/vuna/lib/vuna"
fi
printf '%s\n' "$version" >"$out/vuna/lib/vuna/build-version"

{
  printf 'STAGE1=%s\n' "$s1"
  printf 'STAGE2=%s\n' "$s2"
  printf 'STAGE3=%s\n' "$s3"
} >"$out/stages.env"

say "stage2 == stage3（二进制 $h3）"

#!/bin/sh
# 自举链：bootstrap.lock（stage 0）→ stage1 → stage2 → stage3。
#
# 用法: scripts/release/bootstrap.sh OUT
#
# 三跳都是 Nix 派生（`.#src-vunac-stage1/2/3`）：输入是上一跳的编译器与当前源码，`--opt 3`、
# 全新包状态。同一份源码的构建走 store 缓存，bump / release / 门禁共用同一批产物。
# `VUNA_BUILD_VERSION`（产物根 `build-version` 的完整版本串）必填。
#
# 发布（`release.yml`）与本地/CI 共用这一份实现：断言 stage2 == stage3，并用 stage2
# 检查当前源码（`vunac check --lib --app --deny-warnings .`）。
#
# OUT 下生成：
#   compiler/bin/vunac   stage 3 二进制（发布产物）
#   compiler/lib/vuna/    stage 3 的 vuna home 数据与身份（`Vunac.Loader.CompilerId` 读它；消费方靠它分桶）
#   compiler/meta.json   版本、opt 级别、stage0 身份与各跳摘要
#   compiler/stage-hashes.txt  同一份摘要的 `key=value` 形式
#   stages.env           stage1 / stage2 / stage3 的 store 路径（发布侧打包 stage2 用）
#   audit/s/             stage 3 的 .s 文件集（与二进制同一次 pack 产出，只做审计）
#   work/                各跳 `.s` 清单与差异（不随发布上传）
#
# 硬校验（任一不满足退出 1）：
#   * sha256(stage2/bin/vunac) == sha256(stage3/bin/vunac)（二进制 fixed point）
#   * stage2 能检查当前源码（`scripts/ci/check-stage.sh`）
#   * stage3 的 .s 集合非空（审计包必须有内容）
# `.s` 文件集只做审计与定位：二进制不一致时打印 stage2/stage3 的 `.s` 差异帮助排查，
# 但不单独作为失败判据。
set -eu

out=${1:?usage: bootstrap.sh OUT}
: "${VUNA_BUILD_VERSION:?VUNA_BUILD_VERSION 未设置（产物根 build-version 的完整版本串）}"

root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
cd "$root"

# 输出目录固定成绝对路径：审计文件集的复制在子 shell 里 `cd` 之后仍要用它。
case "$out" in
  /*) ;;
  *) out="$root/$out" ;;
esac

kind=${VUNA_BUILD_KIND:-local}
opt=3
version=$VUNA_BUILD_VERSION
work="$out/work"

say() { printf 'bootstrap: %s\n' "$*" >&2; }

# `.s` 文件集的稳定清单：内容摘要 + 相对路径（不含 bin/ 与 build/）。
s_manifest() {
  (
    cd "$1"
    find . -type f -name '*.s' -print | LC_ALL=C sort | while IFS= read -r f; do
      printf '%s  %s\n' "$(sha256sum <"$f" | cut -d' ' -f1)" "$f"
    done
  )
}

sha_of() { sha256sum "$1" | cut -d' ' -f1; }

# 编译器闭包黑名单：工具链与 wasm 插件永不进入编译器闭包。
closure_check() { sh scripts/release/closure-check.sh scripts/release/forbidden.txt "$1"; }

rm -rf "$out/compiler" "$out/audit" "$work"
mkdir -p "$work"

build_stage() {
  nix build --impure --no-link --print-out-paths ".#src-vunac-$1"
}

anchor=$(nix build --impure --no-link --print-out-paths .#release-vunac)
anchor_bin="$anchor/bin/vunac"
say "stage1 ← 自举锚点（bootstrap.lock，$(sha_of "$anchor_bin" | cut -c1-12)）（opt=$opt）"
s1=$(build_stage stage1)
closure_check "$s1"

say "stage2 ← stage1"
s2=$(build_stage stage2)
closure_check "$s2"

say "stage3 ← stage2"
s3=$(build_stage stage3)
closure_check "$s3"

for d in "$s1" "$s2" "$s3"; do
  [ -x "$d/bin/vunac" ] || {
    say "$d 缺少 bin/vunac"
    exit 1
  }
done

if [ -z "$(find "$s3" -type f -name '*.s' -print -quit)" ]; then
  say "stage3 没有 .s 产物，审计包会为空"
  exit 1
fi

s_manifest "$s1" >"$work/s1.manifest"
s_manifest "$s2" >"$work/s2.manifest"
s_manifest "$s3" >"$work/s3.manifest"

h1=$(sha_of "$s1/bin/vunac")
h2=$(sha_of "$s2/bin/vunac")
h3=$(sha_of "$s3/bin/vunac")
m1=$(sha256sum <"$work/s1.manifest" | cut -d' ' -f1)
m2=$(sha256sum <"$work/s2.manifest" | cut -d' ' -f1)
m3=$(sha256sum <"$work/s3.manifest" | cut -d' ' -f1)
s_files=$(find "$s3" -type f -name '*.s' | wc -l | tr -d ' ')

# stage1 与 stage2 之差：编译器源码改动时允许不同，只报告数量。
s12_line=$(diff "$work/s1.manifest" "$work/s2.manifest" 2>/dev/null | grep -c '^[<>]' || true)

if [ "$h2" != "$h3" ]; then
  say "stage2 与 stage3 的二进制不一致：$h2 != $h3"
  if [ "$m2" != "$m3" ]; then
    say "stage2 与 stage3 的 .s 文件集也不同，差异如下（仅用于定位）"
    diff -u "$work/s2.manifest" "$work/s3.manifest" | head -20 >&2 || true
  fi
  exit 1
fi

say "stage2 检查当前源码"
sh scripts/ci/check-stage.sh "$s2"

mkdir -p "$out/compiler/bin" "$out/compiler/lib" "$out/audit/s"
cp "$s3/bin/vunac" "$out/compiler/bin/vunac"
chmod 0755 "$out/compiler/bin/vunac"
if [ -d "$s3/lib/vuna" ]; then
  cp -r "$s3/lib/vuna" "$out/compiler/lib/vuna"
  # store 里的目录是只读的；`package.sh` 还要往 `lib/vuna/` 写 build-version。
  chmod -R u+w "$out/compiler/lib/vuna"
fi
# 编译器身份随产物一起发布：自举锚点被下游直接当 stage0 用，身份不能退化成路径兜底。
build_id=""
if [ -f "$out/compiler/lib/vuna/build-id" ]; then
  build_id=$(cat "$out/compiler/lib/vuna/build-id")
fi
(
  cd "$s3"
  find . -type f -name '*.s' -print | while IFS= read -r f; do
    mkdir -p "$out/audit/s/$(dirname "$f")"
    cp "$f" "$out/audit/s/$f"
  done
)

# 审计文件集必须与 stage3 的 `.s` 集合一一对应（数量断言挡住目录写错位置）。
audit_files=$(find "$out/audit/s" -type f -name '*.s' | wc -l | tr -d ' ')
if [ "$audit_files" != "$s_files" ]; then
  say "审计文件集数量 $audit_files != stage3 的 .s 数量 $s_files"
  exit 1
fi

{
  printf 'STAGE1=%s\n' "$s1"
  printf 'STAGE2=%s\n' "$s2"
  printf 'STAGE3=%s\n' "$s3"
} >"$out/stages.env"

{
  printf 'stage0_binary_sha256=%s\n' "$(sha_of "$anchor_bin")"
  printf 'stage1_binary_sha256=%s\n' "$h1"
  printf 'stage2_binary_sha256=%s\n' "$h2"
  printf 'stage3_binary_sha256=%s\n' "$h3"
  printf 'stage1_s_sha256=%s\n' "$m1"
  printf 'stage2_s_sha256=%s\n' "$m2"
  printf 'stage3_s_sha256=%s\n' "$m3"
  printf 's_files=%s\n' "$s_files"
  printf 'stage1_stage2_s_diff_lines=%s\n' "$s12_line"
} >"$out/compiler/stage-hashes.txt"

# meta.json：固定字段顺序，方便 diff 与人工核对。
cat >"$out/compiler/meta.json" <<EOF
{
  "version": "$version",
  "buildVersion": "$VUNA_BUILD_VERSION",
  "kind": "$kind",
  "optLevel": $opt,
  "stage0": "bootstrap.lock",
  "stage0BinarySha256": "$(sha_of "$anchor_bin")",
  "stage1BinarySha256": "$h1",
  "stage2BinarySha256": "$h2",
  "stage3BinarySha256": "$h3",
  "stage3BuildId": "$build_id",
  "stage2SaSha256": "$m2",
  "stage3SaSha256": "$m3",
  "sFiles": $s_files,
  "fixedPoint": true
}
EOF

say "stage2 == stage3（二进制 $h3；.s 审计 $m3，$s_files 个文件）"

#!/bin/sh
# 自举链：bootstrap.lock（stage 0）→ stage1 → stage2 → stage3。
#
# 用法: scripts/release/bootstrap.sh OUT
#
# 在 `nix develop .#check-compiler` 里跑（需要 `cc`；shellHook 已生成内建 Core 产物）。
# `VUNA_BOOTSTRAP` 是 `bootstrap.lock` 指向的发布编译器；每个 stage 使用各自全新的包状态
# 目录，避免缓存影响文件集比较。`VUNA_BUILD_VERSION`（产物根 `build-version` 的完整版本串）必填。
#
# 发布（`release.yml`）与门禁（`checks/bootstrap-selfhost.sh`）共用这一份实现：门禁只是把
# 这里的输出当断言用，不另写一条链。
#
# OUT 下生成：
#   compiler/bin/vunac   stage 3 二进制（发布产物，`--opt 3`）
#   compiler/build-id    stage 3 的编译器闭包身份（`Vunac.Loader.CompilerId` 读它；消费方靠它分桶）
#   compiler/meta.json   版本、opt 级别、stage0 身份与各跳摘要
#   compiler/stage-hashes.txt  同一份摘要的 `key=value` 形式
#   audit/s/             stage 3 的 .s 文件集（与二进制同一次 pack 产出，只做审计）
#   work/                s1 / s2 / s3 与各跳包状态（不随发布上传）
#
# 硬校验（任一不满足退出 1）：
#   * sha256(stage2/bin/vunac) == sha256(stage3/bin/vunac)（二进制 fixed point）
#   * stage3 的 .s 集合非空（审计包必须有内容）
# `.s` 文件集只做审计与定位：二进制不一致时打印 stage2/stage3 的 `.s` 差异帮助排查，
# 但不单独作为失败判据。
set -eu

out=${1:?usage: bootstrap.sh OUT}
: "${VUNA_BOOTSTRAP:?VUNA_BOOTSTRAP 未设置（请在 nix develop .#check-compiler 里运行）}"
: "${VUNA_BUILD_VERSION:?VUNA_BUILD_VERSION 未设置（产物根 build-version 的完整版本串）}"

root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
cd "$root"

# 输出目录固定成绝对路径：审计文件集的复制在子 shell 里 `cd work/s3` 之后仍要用它，
# 相对路径会把文件写进 `work/s3/<out>`（发布时产物目录空着）。
case "$out" in
  /*) ;;
  *) out="$root/$out" ;;
esac

kind=${VUNA_BUILD_KIND:-local}
opt=${VUNA_BOOTSTRAP_OPT:-3}
version=${VUNA_BUILD_VERSION%%+*}
work="$out/work"

export VUNA_BASE="$root/packages/shared/base"
export VUNA_ELAB_FULL=1
export VUNA_IFACE_WRITE_OFF=1

say() { printf 'bootstrap: %s\n' "$*" >&2; }

# 单次 pack：$1 编译器，$2 输出目录，$3 包状态目录。
pack_stage() {
  rm -rf "$2" "$3"
  mkdir -p "$3"
  VUNA_PKG_STATE="$3" "$1" pack --target native --opt "$opt" --out "$2" packages/compiler/vunac
}

# .s 文件集的稳定清单：内容摘要 + 相对路径（不含 bin/ 与 build/）。
s_manifest() {
  (
    cd "$1"
    find . -type f -name '*.s' -print | LC_ALL=C sort | while IFS= read -r f; do
      printf '%s  %s\n' "$(sha256sum <"$f" | cut -d' ' -f1)" "$f"
    done
  )
}

sha_of() { sha256sum "$1" | cut -d' ' -f1; }

rm -rf "$out/compiler" "$out/audit" "$work"
mkdir -p "$work"

# 编译器闭包黑名单：工具链与 wasm 插件永不进入编译器闭包。
closure_check() { sh nix/bootstrap/closure-check.sh nix/bootstrap/forbidden.txt "$1"; }

say "stage1 ← 自举锚点 $(basename "$VUNA_BOOTSTRAP")（opt=$opt）"
pack_stage "$VUNA_BOOTSTRAP" "$work/s1" "$work/state1"
closure_check "$work/s1"

say "stage2 ← stage1"
pack_stage "$work/s1/bin/vunac" "$work/s2" "$work/state2"
closure_check "$work/s2"

say "stage3 ← stage2"
pack_stage "$work/s2/bin/vunac" "$work/s3" "$work/state3"
closure_check "$work/s3"

if [ -z "$(find "$work/s3" -type f -name '*.s' -print -quit)" ]; then
  say "stage3 没有 .s 文件集"
  exit 1
fi

s_manifest "$work/s1" >"$work/s1.manifest"
s_manifest "$work/s2" >"$work/s2.manifest"
s_manifest "$work/s3" >"$work/s3.manifest"

h1=$(sha_of "$work/s1/bin/vunac")
h2=$(sha_of "$work/s2/bin/vunac")
h3=$(sha_of "$work/s3/bin/vunac")
m1=$(sha256sum <"$work/s1.manifest" | cut -d' ' -f1)
m2=$(sha256sum <"$work/s2.manifest" | cut -d' ' -f1)
m3=$(sha256sum <"$work/s3.manifest" | cut -d' ' -f1)
s_files=$(find "$work/s3" -type f -name '*.s' | wc -l | tr -d ' ')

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

mkdir -p "$out/compiler/bin" "$out/audit/s"
cp "$work/s3/bin/vunac" "$out/compiler/bin/vunac"
chmod 0755 "$out/compiler/bin/vunac"
# 编译器身份随产物一起发布：自举锚点被下游直接当 stage 0 用，身份不能退化成路径兜底。
build_id=""
if [ -f "$work/s3/build-id" ]; then
  build_id=$(cat "$work/s3/build-id")
  cp "$work/s3/build-id" "$out/compiler/build-id"
fi
(
  cd "$work/s3"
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
  printf 'stage0_binary_sha256=%s\n' "$(sha_of "$VUNA_BOOTSTRAP")"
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
  "stage0BinarySha256": "$(sha_of "$VUNA_BOOTSTRAP")",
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

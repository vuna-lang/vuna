#!/bin/sh
# checks.release-gate：发布门禁（序列 / TODO / CHANGELOG / BOOTSTRAP-TODO）。
#
# 用当前 `vuna.toml` 的 workspace 版本作为「本次发布」，已发布版本取 `git tag -l 'v[0-9]*'`。
# 本地与 CI 共用同一个门禁：CI 的 release job 直接把 tag 传给 `vuna-release check`。
set -eu

OUT=${1:?usage: release-gate.sh OUT}
: "${VUNA_RELEASE:?VUNA_RELEASE 未设置}"

mkdir -p "$OUT"
version=$("$VUNA_RELEASE" version)

set --
# 没有 git / 没有 tag 时按空集处理：序列门禁只对「已发布」做严格递增校验。
# 检查可能在按 fileset 暂存的副本里跑，tag 从 `VUNA_REPO_ROOT` 指向的真实仓库取。
repo=${VUNA_REPO_ROOT:-$PWD}
for tag in $(git -C "$repo" tag -l 'v[0-9]*' 2>/dev/null || true); do
  set -- "$@" --tag "$tag"
done

"$VUNA_RELEASE" check --release "$version" "$@"

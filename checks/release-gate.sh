#!/bin/sh
# checks.release-gate：发布门禁（序列 / 正式版 TODO / CHANGELOG / BOOTSTRAP-TODO）。
#
# 用当前 `vuna.toml` 的 workspace 版本作为「本次发布」，已发布版本取 `git tag -l 'v[0-9]*'`。
# 常驻检查带 `--allow-published`：工作区版本等于最近一次发布是发布之间的常态，只有更低才是
# 序列错误。bump 门禁（`_verify.yml` 注入 `VUNA_RELEASE_STRICT=1`）用严格口径，要求版本真的
# 未发布——「bump 到已发布 / 更低的版本」在合并前就失败，不拖到打 tag 之前。
# TODO / BOOTSTRAP-TODO 只在正式版上拦截；预览版发布只校验结构。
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

if [ "${VUNA_RELEASE_STRICT:-}" = 1 ]; then
  "$VUNA_RELEASE" check --release "$version" "$@"
else
  "$VUNA_RELEASE" check --allow-published --release "$version" "$@"
fi

#!/bin/sh
# 发布成功后把 `bootstrap.lock` 指向这一版，直推 main（不走 PR）。
#
# 用法（cwd 是 checkout 的仓库）：
#   PUSH_TOKEN=<有 bypass 权限的用户 PAT> GITHUB_REPOSITORY=vuna-lang/vuna \
#     GH_TOKEN=<用于 gh release download> scripts/release/pin-anchor.sh [VERSION]
#
# 直推 main 需要过 `main-pr-flow` ruleset（`AUTOMERGE_TOKEN` 组织级 secret 指向
# bypass actor 的用户 PAT）；`github.token` 没有 bypass 权限。锚点已经指向这一版时直接
# 成功（Release 已存在时重跑）。main 可能在构建期间前进，push 失败后 fetch + rebase 重试。
set -eu

root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
cd "$root"

if [ "$#" -ge 1 ]; then
  version=${1#v}
else
  version=${VERSION:-}
fi
[ -n "$version" ] || {
  echo "pin-anchor: 需要 VERSION（参数或环境变量）" >&2
  exit 2
}
: "${PUSH_TOKEN:?pin-anchor: 缺少 PUSH_TOKEN（AUTOMERGE_TOKEN）}"
: "${GITHUB_REPOSITORY:?pin-anchor: 缺少 GITHUB_REPOSITORY}"
: "${GH_TOKEN:?pin-anchor: 缺少 GH_TOKEN}"

git fetch -q origin main
git checkout -q -B main origin/main

if grep -qx "version = \"$version\"" bootstrap.lock; then
  echo "pin-anchor: bootstrap.lock 已指向 v$version，跳过"
  exit 0
fi

sh scripts/release/pin-bootstrap.sh "$version"
git add bootstrap.lock
if git diff --cached --quiet; then
  echo "pin-anchor: bootstrap.lock 没有变化，跳过"
  exit 0
fi

git config user.name "github-actions[bot]"
git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
git commit -q -m "chore(release): 自举锚点指向 v$version"

# actions/checkout 在 http.extraheader 里写入了 GITHUB_TOKEN 的 Authorization，
# 它会盖掉 URL 里的 PAT；清掉后按 PAT 身份推送才有 ruleset bypass。
git config --local --unset-all http.https://github.com/.extraheader 2>/dev/null || true
git remote set-url origin "https://x-access-token:${PUSH_TOKEN}@github.com/${GITHUB_REPOSITORY}.git"

for _ in 1 2 3; do
  if git push -q origin main; then
    echo "pin-anchor: bootstrap.lock → v$version 已直推 main"
    exit 0
  fi
  git fetch -q origin main
  if git show origin/main:bootstrap.lock | grep -qx "version = \"$version\""; then
    echo "pin-anchor: origin/main 上的 bootstrap.lock 已指向 v$version"
    exit 0
  fi
  if ! git rebase -q origin/main; then
    git rebase --abort 2>/dev/null || true
    break
  fi
done

echo "pin-anchor: 直推 main 失败（bootstrap.lock → v$version）" >&2
exit 1

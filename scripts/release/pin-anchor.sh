#!/bin/sh
# 发布后把 `bootstrap.lock` 指到这一版，直推 main。
#
# 用法（cwd 是 main 的 checkout）：
#   PUSH_TOKEN=<管理员 PAT> scripts/release/pin-anchor.sh [VERSION]
#   VERSION  发布序列上的版本（如 `0.1.0-alpha.0`）；省略时读 `$VERSION`。
#
# `AUTOMERGE_TOKEN`（管理员 PAT）用于过 ruleset 的 bypass；`GITHUB_REPOSITORY` 由 Actions
# 注入。锚点已经指向这一版时直接成功（发布未完成的重跑）。main 可能在构建期间前进，所以
# push 失败后 retry：fetch + rebase 再推。
set -eu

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
repo=${GITHUB_REPOSITORY:?pin-anchor: 缺少 GITHUB_REPOSITORY}

echo "push token identity: $(GH_TOKEN="$PUSH_TOKEN" gh api user --jq .login 2>/dev/null || echo '<not a user token>')"
git fetch -q origin main
git checkout -q -B main origin/main
if grep -qx "version = \"$version\"" bootstrap.lock; then
  echo "bootstrap.lock 已指向 v$version，跳过"
  exit 0
fi
sh scripts/release/pin-bootstrap.sh "$version"
git add bootstrap.lock
git config user.name "github-actions[bot]"
git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
git commit -q -m "chore(bootstrap): 锚点指向 v$version 的发布产物"
# actions/checkout 在 http.extraheader 里写入了 GITHUB_TOKEN 的 Authorization；
# 它会盖掉 URL 里的 PAT，必须清掉才会按 PAT 的身份推送（PAT 才有 ruleset bypass）。
git config --local --unset-all http.https://github.com/.extraheader 2>/dev/null || true
git remote set-url origin "https://x-access-token:${PUSH_TOKEN}@github.com/${repo}.git"
for _ in 1 2 3; do
  if git push -q origin main; then
    echo "bootstrap.lock → v$version 已直推 main"
    exit 0
  fi
  git fetch -q origin main
  git rebase -q origin/main || { git rebase --abort; break; }
done
echo "直推 main 失败（连续冲突）" >&2
exit 1

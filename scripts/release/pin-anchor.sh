#!/bin/sh
# 发布后把 `bootstrap.lock` 指到这一版，直推 main。
#
# 用法（cwd 是 main 的 checkout）：
#   PUSH_TOKEN=<管理员 PAT> RUN_URL=<run 链接> scripts/release/pin-anchor.sh [VERSION]
#   VERSION  发布序列上的版本（如 `0.1.0-alpha.0`）；省略时读 `$VERSION`。
#
# `AUTOMERGE_TOKEN`（管理员 PAT）用于过 ruleset 的 bypass；`GITHUB_REPOSITORY` / `GH_TOKEN` /
# `RUN_URL` 由 Actions 注入。锚点已经指向这一版时直接成功（发布未完成的重跑）。main 可能在
# 构建期间前进，所以 push 失败后 retry：fetch + rebase 再推。
#
# 锚点没推上去要留痕：非零退出前维护唯一的 `release-anchor` issue（标题固定，同一个 run 只
# 评论一次）；之后某次运行把锚点推上去，会关闭所有 open 的 `release-anchor` issue。
set -eu

label='release-anchor'
title='发布锚点未前进（自动跟踪）'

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
: "${RUN_URL:?pin-anchor: 缺少 RUN_URL（本次运行的链接）}"
: "${GH_TOKEN:?pin-anchor: 缺少 GH_TOKEN}"

# 同一个 run 只评论一次：重跑同一次运行不会把跟踪单刷成流水账。
commented() { # $1 = issue 号
  gh issue view "$1" --repo "$repo" --json comments \
    --jq '[.comments[].body] | join("\n")' 2>/dev/null | grep -Fq -- "$RUN_URL"
}

# 锚点已前进：关掉所有 open 的跟踪单。这里失败只告警，不改变这次运行的结论。
close_issues() {
  issues=$(gh issue list --repo "$repo" --label "$label" --state open \
    --limit 20 --json number --jq '.[].number' 2>/dev/null || true)
  if [ -z "$issues" ]; then
    echo "pin-anchor: 没有 open 的 $label issue"
    return 0
  fi
  while IFS= read -r n; do
    [ -n "$n" ] || continue
    if ! commented "$n"; then
      gh issue comment "$n" --repo "$repo" \
        --body "锚点已前进：bootstrap.lock → v$version（$RUN_URL）" || true
    fi
    gh issue close "$n" --repo "$repo" --reason completed || true
    echo "pin-anchor: 已关闭 #$n"
  done <<EOF
$issues
EOF
}

# 失败留痕：创建或追加固定的跟踪单。issue 里已有本次运行的评论时不再追加。
# shellcheck disable=SC2329 # 由 on_exit 调用
open_issue() { # $1 = 退出码
  gh label create "$label" --color b60205 --description "发布后锚点未前进（自动跟踪）" \
    --force >/dev/null 2>&1 || true
  head=$(git rev-parse --short HEAD 2>/dev/null || echo unknown)
  current=$(sed -n 's/^version = "\(.*\)"/\1/p' bootstrap.lock 2>/dev/null || true)
  [ -n "$current" ] || current='未知'
  body=$(printf '发布 v%s 之后锚点没有前进（release.yml 的 anchor job 失败，退出码 %s）。

- 版本：v%s
- HEAD：%s
- 运行：%s
- bootstrap.lock 当前指向：v%s

锚点是下一个构建的 stage 0：重跑这次运行的 anchor，或等下一次发布成功后，本 issue 会自动关闭。
' "$version" "$1" "$version" "$head" "$RUN_URL" "$current")
  issue=$(gh issue list --repo "$repo" --label "$label" --state open --limit 20 \
    --json number,title 2>/dev/null |
    jq -r --arg t "$title" '[.[] | select(.title == $t) | .number][0] // empty' 2>/dev/null || true)
  if [ -z "$issue" ]; then
    url=$(gh issue create --repo "$repo" --label "$label" --title "$title" --body "$body") || {
      echo "pin-anchor: 创建 $label issue 失败" >&2
      return 1
    }
    echo "pin-anchor: 已创建跟踪单（$url）"
    return 0
  fi
  if commented "$issue"; then
    echo "pin-anchor: #$issue 已记录本次运行（$RUN_URL）"
    return 0
  fi
  if ! gh issue comment "$issue" --repo "$repo" --body "$body"; then
    echo "pin-anchor: 追加到 #$issue 失败" >&2
    return 1
  fi
  echo "pin-anchor: 已追加到 #$issue"
}

# 校验通过之后的任何非零退出都算「锚点没前进」，退出码保持原值。
# shellcheck disable=SC2329 # 由下面的 trap 调用
on_exit() {
  status=$?
  if [ "$status" -ne 0 ]; then
    open_issue "$status" || echo "pin-anchor: 记录 $label issue 失败" >&2
  fi
  exit "$status"
}
trap on_exit EXIT

echo "push token identity: $(GH_TOKEN="$PUSH_TOKEN" gh api user --jq .login 2>/dev/null || echo '<not a user token>')"
git fetch -q origin main
git checkout -q -B main origin/main
if grep -qx "version = \"$version\"" bootstrap.lock; then
  echo "bootstrap.lock 已指向 v$version，跳过"
  close_issues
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
    close_issues
    exit 0
  fi
  git fetch -q origin main
  git rebase -q origin/main || {
    git rebase --abort
    break
  }
done
echo "直推 main 失败（连续冲突）" >&2
exit 1

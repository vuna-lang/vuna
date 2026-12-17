#!/bin/sh
# 版本发布的第一步：生成 **bump PR**（只改 `vuna.toml` 的 workspace 版本）。
#
# 用法（在副 worktree 内、工作树干净）:
#   scripts/release/please.sh <version> [--no-merge]
#
# 做的事：切 `release/<version>` → 改 workspace 版本 → 把这一版的发布说明写进 PR 正文（正式版取
# `CHANGELOG.md` 段落，预览版取 `git log`）→ 提交 → 用 `pr.sh open` 开 PR → 等 PR 门禁
# （`pr` profile）绿 → 显式 `merge-queue.sh enqueue`，由合并队列把批次 rebase 到最新 base。
#
# 全量门禁在合并队列的 `merge_group` 上跑：`verify.yml` 的 `route` 对比 `vuna.toml` 的版本与
# 批次 base，命中 bump 后构建这一版的 stage2（与 stage3 逐字节相同）并跑全部登记项，留下
# `proof-<merge group tree>`——也就是最终落地的那棵树。版本门禁（序列 / 正式版 TODO /
# CHANGELOG / BOOTSTRAP-TODO）也在其中，用严格口径（`VUNA_RELEASE_STRICT=1`）。队列失败只把
# bump PR 踢出来，不消耗版本号；修好后重新入队即可。
#
# `release/*` 仍不参与 automerge / sweep（避免失败后自动重试），入队只由本脚本显式做一次。
# 需要接受已知回归时，把仓库变量 `VUNA_RELEASE_ACCEPT` 设为 `<version>:<globs>` 再入队，发布后删除。
#
# 合并之后 `.github/workflows/release.yml` 只校验 proof、组装产物、打 tag、发布 Release，然后把只改
# `bootstrap.lock` 的提交直推 main，把锚点指到这一版。
#
# 正式版要求 `CHANGELOG.md` 已有 `## [<version>]` 段；预览版不需要（notes 由 git log 生成）。
set -eu

root=$(git rev-parse --show-toplevel)
cd "$root"

usage() {
  sed -n '2,23p' "$0" | sed 's/^# \{0,1\}//'
}

case "${1:-}" in
  -h | --help)
    usage
    exit 0
    ;;
  '')
    usage >&2
    exit 2
    ;;
esac
version=$1
shift

merge=1
for arg in "$@"; do
  case "$arg" in
    --no-merge) merge=0 ;;
    -h | --help)
      usage
      exit 0
      ;;
    *)
      echo "please: 未知参数 $arg" >&2
      exit 2
      ;;
  esac
done

say() { printf 'please: %s\n' "$*" >&2; }

if [ -n "$(git status --porcelain)" ]; then
  say "工作树不干净；先提交或清理"
  exit 1
fi

git fetch origin --quiet
prev_branch=$(git rev-parse --abbrev-ref HEAD)
branch="release/$version"

git switch -c "$branch" origin/main

abort() {
  say "$*；切回 $prev_branch"
  git switch "$prev_branch" >/dev/null
  git branch -D "$branch" >/dev/null 2>&1 || true
  exit 1
}

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

say "把 vuna.toml 的 workspace 版本改为 $version"
sed -i "s/^version = .*/version = \"$version\"/" vuna.toml
if ! grep -qx "version = \"$version\"" vuna.toml; then
  abort "vuna.toml 的版本行没改成功"
fi

say "生成发布说明（正式版取 CHANGELOG 段落，预览版取 git log）"
notes_status=0
sh scripts/release/notes.sh "$version" "$tmp/notes" 2>"$tmp/notes.err" || notes_status=$?
case "$notes_status" in
  0) ;;
  *)
    cat "$tmp/notes.err" >&2
    abort "发布说明生成失败（正式版需要 CHANGELOG.md 的 \`## [$version]\` 段落）"
    ;;
esac

say "提交 bump"
git add vuna.toml
git commit -q -m "chore(release): $version"
git push -q origin "$branch"

{
  echo "## 发布 $version"
  echo
  echo "由 \`scripts/release/please.sh\` 生成：只把 \`vuna.toml\` 的 workspace 版本 bump 到 \`$version\`。"
  echo
  echo "合并之后 \`release.yml\` 会在**这个合并提交**上构建全部产物、打 tag \`v$version\`、发布"
  echo "Release，然后把只改 \`bootstrap.lock\` 的提交直推 main（锚点指到这一版）。"
  echo
  echo "## 发布说明（审核重点）"
  echo
  cat "$tmp/notes"
} >"$tmp/body"

say "开 PR"
scripts/github/pr.sh open --body-file "$tmp/body" --no-issue --no-arm --no-wait

if [ "$merge" = 0 ]; then
  say "已开 PR（--no-merge：门禁绿后手动 rebase 合并）"
  exit 0
fi

pr=$(gh pr view "$branch" --json number --jq .number)
say "等 PR 门禁（pr profile，verify / gate，PR #$pr）"

# 仓库的 required check 在 repository ruleset 里；gh 的 `--required` 只读分支保护、读不到
# ruleset 的 `verify / gate`，所以这里按名字显式等它。`verify / gate` 要等 plan / run 结束才
# 出现，缺它是正常的，只看「一个 check 都没有」判断 verify.yml 没触发。
gate_name="verify / gate"
gate_state() {
  gh pr checks "$pr" --json name,state \
    --jq "[.[] | select(.name == \"$gate_name\")][0].state // \"\"" 2>/dev/null || true
}
any_checks() {
  gh pr checks "$pr" --json name --jq 'length' 2>/dev/null || echo 0
}
registered_deadline=$(($(date +%s) + 300))
gate_deadline=$(($(date +%s) + ${VUNA_RELEASE_GATE_TIMEOUT:-5400}))
last_state=""
while :; do
  state=$(gate_state)
  if [ "$state" != "$last_state" ]; then
    say "  ${gate_name}: ${state:-未注册}"
    last_state=$state
  fi
  case "$state" in
    SUCCESS) break ;;
    FAILURE | CANCELLED | TIMED_OUT | ACTION_REQUIRED | SKIPPED | STALE)
      say "bump 门禁未通过（${gate_name}: ${state}）；修好后重新运行本脚本（不要合入现在的 PR）"
      gh pr checks "$pr" --json name,state \
        --jq '.[] | select(.state != "SUCCESS") | "  \(.state)\t\(.name)"' 2>/dev/null || true
      exit 1
      ;;
  esac
  if [ "$(any_checks)" = "0" ] && [ "$(date +%s)" -ge "$registered_deadline" ]; then
    say "PR #$pr 五分钟内没有注册任何门禁；检查 verify.yml 是否触发"
    exit 1
  fi
  if [ "$(date +%s)" -ge "$gate_deadline" ]; then
    say "等 PR 门禁超时（${gate_name}: ${state:-未注册}）；可用 VUNA_RELEASE_GATE_TIMEOUT 调大"
    exit 1
  fi
  sleep 20
done

say "门禁绿，入合并队列"
# 全量门禁在 merge_group 上跑：队列把批次 rebase 到最新 base，proof 认的就是最终落地的那棵树。
sh scripts/github/merge-queue.sh enqueue "$pr"

say "等合并队列（merge_group 上 chain + bump 全量门禁，通常 35-40 分钟）"
queue_timeout=${VUNA_RELEASE_QUEUE_TIMEOUT:-5400}
sh scripts/github/merge-queue.sh wait "$pr" "$queue_timeout" || {
  rc=$?
  say "队列未合并（exit=$rc）；最近的 merge_group 运行："
  gh run list --event merge_group --limit 5 \
    --json databaseId,conclusion,headSha \
    --jq '.[] | "  \(.databaseId) \(.conclusion // "-") \(.headSha[0:9])"' 2>/dev/null || true
  say "修好后重新入队：scripts/github/merge-queue.sh enqueue $pr"
  say "需要接受已知回归时，先把仓库变量 VUNA_RELEASE_ACCEPT 设为 \"$version:<globs>\" 再入队"
  exit 1
}
say "已合并；release.yml 会在合并提交上校验 proof、构建产物、打 tag 并发布"

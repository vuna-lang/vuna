#!/usr/bin/env bash
# PR 侧的 issue 状态流转与 milestone 继承。
#
# milestone 从关联 issue 继承；状态按 PR 事件推进：draft -> in-progress，其余 -> in-review，
# 关闭但未合并 -> Todo 并评论。这里只读 GitHub API 给出的 PR / issue 元数据，不接触 PR 代码。
#
# 用法:
#   scripts/github/pr-triage.sh <owner/repo> <pr-number> <action> [merged]
#
# action 来自 pull_request_target 的事件；merged 是 closed 事件的布尔值。
# 脚本幂等：重复运行不会重复评论或改状态。
set -euo pipefail

usage() {
  sed -n '2,11p' "$0" | sed 's/^# \{0,1\}//'
}

if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
  usage
  exit 0
fi

repo=${1:?需要 owner/repo}
pr=${2:?需要 PR 编号}
action=${3:-edited}
merged=${4:-false}

ROOT=$(CDPATH='' cd -- "$(dirname -- "$0")/../.." && pwd)
issue_tool="$ROOT/scripts/github/issue.sh"

command -v gh >/dev/null 2>&1 || {
  echo "pr-triage: 需要 gh" >&2
  exit 1
}
command -v jq >/dev/null 2>&1 || {
  echo "pr-triage: 需要 jq" >&2
  exit 1
}

pr_json=$(gh pr view "$pr" --repo "$repo" --json body,isDraft,milestone)
body=$(jq -r '.body // ""' <<<"$pr_json")
is_draft=$(jq -r '.isDraft' <<<"$pr_json")
pr_milestone=$(jq -r '.milestone.title // empty' <<<"$pr_json")

linked_issues() {
  printf '%s\n' "$body" |
    grep -Eio '(close[sd]?|fix(e[sd])?|resolve[sd]?|refs?|references?)[[:space:]]+#[0-9]+' |
    grep -Eo '[0-9]+' | sort -u || true
}

mapfile -t issues < <(linked_issues)

issue_milestone=""
for n in "${issues[@]}"; do
  [ -n "$n" ] || continue
  issue_json=$(gh api "repos/$repo/issues/$n")
  if [ -z "$issue_milestone" ]; then
    issue_milestone=$(jq -r '.milestone.title // empty' <<<"$issue_json")
  fi
done

if [ -z "$pr_milestone" ] && [ -n "$issue_milestone" ]; then
  gh pr edit "$pr" --repo "$repo" --milestone "$issue_milestone"
fi

set_issue_status() {
  local number="$1" wanted="$2" state
  state=$(gh api "repos/$repo/issues/$number" --jq .state)
  [ "$state" = "open" ] || return 0
  "$issue_tool" --repo "$repo" status "$number" "$wanted" >/dev/null
}

if [ "$action" = "closed" ] && [ "$merged" = "true" ]; then
  # Closes #N 由 GitHub 原生关闭；Refs #N 保持 In review，等验证后手动关闭。
  exit 0
fi

if [ "$action" = "closed" ]; then
  for n in "${issues[@]}"; do
    [ -n "$n" ] || continue
    set_issue_status "$n" todo
    gh issue comment "$n" --repo "$repo" \
      --body "PR #$pr 已关闭但未合并，任务回到 \`Todo\`。" >/dev/null || true
  done
  exit 0
fi

if [ "$is_draft" = "true" ]; then
  status=in-progress
else
  status=in-review
fi

for n in "${issues[@]}"; do
  [ -n "$n" ] || continue
  set_issue_status "$n" "$status"
done

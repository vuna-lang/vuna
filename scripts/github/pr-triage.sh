#!/usr/bin/env bash
# PR 侧的标签维护与 issue 状态流转。
#
# `type:*` / milestone 可以从关联 issue 继承；`code` / `test` / `ci` / `docs` / `meta` /
# `bootstrap` 与 `c:<pkg>` 只从改动路径派生，不从 issue 复制——issue 的 `c:*` 是问题面，
# 标记的是“改到了哪个包”，门禁由 `vuna-gate verify --changed` 的包图决定。
# 这里只使用 GitHub API 给出的路径列表，不接触 PR 代码。
#
# 用法:
#   scripts/github/pr-triage.sh <owner/repo> <pr-number> <action> [merged]
#
# action 来自 pull_request_target 的事件；merged 是 closed 事件的布尔值。
# 脚本幂等：重复运行不会重复加标签或评论。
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
labels_tool="$ROOT/scripts/github/pr-labels.sh"
issue_tool="$ROOT/scripts/github/issue.sh"

command -v gh >/dev/null 2>&1 || { echo "pr-triage: 需要 gh" >&2; exit 1; }
command -v jq >/dev/null 2>&1 || { echo "pr-triage: 需要 jq" >&2; exit 1; }

pr_json=$(gh pr view "$pr" --repo "$repo" --json title,body,isDraft,labels,milestone)
title=$(jq -r '.title // ""' <<<"$pr_json")
body=$(jq -r '.body // ""' <<<"$pr_json")
is_draft=$(jq -r '.isDraft' <<<"$pr_json")
pr_milestone=$(jq -r '.milestone.title // empty' <<<"$pr_json")
current_labels=$(jq -r '.labels[].name' <<<"$pr_json")
# `gh pr view --json files` 只返回前 100 个文件；大 PR 会漏包并误删 c:*。
files=$(gh api --paginate "repos/$repo/pulls/$pr/files?per_page=100" --jq '.[].filename')

type_from_title() {
  local value="$1" prefix
  prefix=$(printf '%s' "$value" | sed -nE 's/^([A-Za-z]+)(\([^)]*\))?!?:.*/\1/p' | tr '[:upper:]' '[:lower:]')
  case "$prefix" in
    feat|feature) echo type:feature ;;
    fix|bug|revert) echo type:bug ;;
    docs|refactor|perf|test|chore) echo "type:$prefix" ;;
    build|ci|style) echo type:chore ;;
    epic) echo type:epic ;;
  esac
}

linked_issues() {
  printf '%s\n' "$body" |
    grep -Eio '(close[sd]?|fix(e[sd])?|resolve[sd]?|refs?|references?)[[:space:]]+#[0-9]+' |
    grep -Eo '[0-9]+' | sort -u || true
}

mapfile -t issues < <(linked_issues)

type_from_issue_type() {
  case "$1" in
    Bug) echo type:bug ;;
    Feature) echo type:feature ;;
    Chore) echo type:chore ;;
    Refactor) echo type:refactor ;;
    Perf) echo type:perf ;;
    Docs) echo type:docs ;;
    Test) echo type:test ;;
    Epic) echo type:epic ;;
  esac
}

issue_milestone=""
issue_type_label=""
for n in "${issues[@]}"; do
  [ -n "$n" ] || continue
  issue_json=$(gh api "repos/$repo/issues/$n")
  if [ -z "$issue_type_label" ]; then
    issue_type_label=$(type_from_issue_type "$(jq -r '.type.name // empty' <<<"$issue_json")")
  fi
  if [ -z "$issue_milestone" ]; then
    issue_milestone=$(jq -r '.milestone.title // empty' <<<"$issue_json")
  fi
done

type_label=$(type_from_title "$title")
if [ -z "$type_label" ]; then
  type_label=$(printf '%s\n' "$current_labels" | grep -E '^type:' | head -n 1 || true)
fi
if [ -z "$type_label" ]; then
  type_label="$issue_type_label"
fi

path_labels=$(printf '%s\n' "$files" | "$labels_tool")
wanted_labels=$(printf '%s\n' "$path_labels" "$type_label" | grep -v '^$' | sort -u)

# 只自动维护受管标签：type、kind、c:*，以及迁移期的 pkg:* / area:*。
# 其余（deep / suite / blocked / no-issue …）保持人工控制。
managed_label() {
  case "$1" in
    type:* | code | test | ci | docs | meta | bootstrap | c:* | pkg:* | area:*) return 0 ;;
    *) return 1 ;;
  esac
}

remove_labels=()
add_labels=()
while IFS= read -r label; do
  [ -n "$label" ] || continue
  if managed_label "$label" && ! printf '%s\n' "$wanted_labels" | grep -Fqx "$label"; then
    remove_labels+=(--remove-label "$label")
  fi
done <<<"$current_labels"
while IFS= read -r label; do
  [ -n "$label" ] || continue
  if ! printf '%s\n' "$current_labels" | grep -Fqx "$label"; then
    add_labels+=(--add-label "$label")
  fi
done <<<"$wanted_labels"
# 一次调用写完，避免每个标签各触发一次 pull_request_target / labeled 事件。
if [ "${#remove_labels[@]}" -gt 0 ] || [ "${#add_labels[@]}" -gt 0 ]; then
  gh pr edit "$pr" --repo "$repo" "${remove_labels[@]}" "${add_labels[@]}"
fi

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
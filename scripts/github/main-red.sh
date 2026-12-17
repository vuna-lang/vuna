#!/usr/bin/env bash
# main push 门禁失败时维护唯一的 `main-red` 事故单（`main-red.yml` 调用）：失败就创建 /
# 追加，恢复绿就关闭。多个会话按 issue 的 assignee / In progress 认领，避免同时开修复 PR。
#
# 环境变量：
#   GH_TOKEN     仓库 token（issues: write）
#   REPO         owner/name
#   RUN_ID       verify 运行 id
#   RUN_URL      运行链接
#   RUN_EVENT    运行事件（push / workflow_dispatch）
#   CONCLUSION   运行结论
#   HEAD_SHA     运行对应的 main 提交
set -euo pipefail

label='main-red'
title='main 门禁红（自动跟踪）'

if [ "$CONCLUSION" = "success" ]; then
  issues=$(gh issue list --repo "$REPO" --label "$label" --state open \
    --limit 20 --json number,title |
    jq -r --arg t "$title" '.[] | select(.title == $t) | .number')
  if [ -z "$issues" ]; then
    echo "$label: main 已绿，没有 open 事故单"
    exit 0
  fi
  while IFS= read -r n; do
    [ -n "$n" ] || continue
    gh issue comment "$n" --repo "$REPO" \
      --body "main 已恢复绿：$RUN_URL"
    gh issue close "$n" --repo "$REPO" --reason completed
    echo "$label: 已关闭 #$n"
  done <<<"$issues"
  exit 0
fi

if [ "$CONCLUSION" != "failure" ] && [ "$CONCLUSION" != "timed_out" ]; then
  echo "$label: 忽略 conclusion=$CONCLUSION"
  exit 0
fi

# shellcheck disable=SC2016 # jq 过滤器里的 `\(...)` 是 jq 插值
failing=$(gh api "repos/$REPO/actions/runs/$RUN_ID/jobs?per_page=100" --jq '
  [.jobs[] | select(.conclusion == "failure" or .conclusion == "timed_out") |
    "- `\(.name)` ([log](\(.html_url)))"] | join("\n")')
[ -n "$failing" ] || failing='- （未能读取失败 job；请打开 run 查看）'

related=$(gh api "repos/$REPO/commits/$HEAD_SHA/pulls" --jq '
  [.[] | "- #\(.number) \(.title)"] | join("\n")' 2>/dev/null || true)
[ -n "$related" ] || related='- （未找到关联 PR）'

claim='3. 修复 PR 写 Closes #<本 issue> 并加 main-red 标签；main 还没绿时不要给无关 PR arm auto-merge。
4. 只有 main 的 verify 重新为绿（本 workflow 会自动关闭 issue）或修复 PR 合入后才算完成。'

body=$(mktemp)
trap 'rm -f "$body"' EXIT
cat <<EOF >"$body"
main 门禁失败：$RUN_URL

- workflow: verify（$RUN_EVENT）
- head: $HEAD_SHA
- 失败 job：
$failing
- 相关 PR：
$related

## 认领

1. 先看本 issue 是否已有 assignee 或状态 In progress；有就让出，不要开第二个修复 PR。
2. 认领：评论 claim，然后
   gh issue edit <n> --add-assignee @me
   scripts/github/issue.sh status <n> in-progress
$claim
EOF

issue=$(gh issue list --repo "$REPO" --label "$label" --state open \
  --limit 20 --json number,title |
  jq -r --arg t "$title" '[.[] | select(.title == $t) | .number][0] // empty')

if [ -z "$issue" ]; then
  url=$(gh issue create --repo "$REPO" --title "$title" --body-file "$body" \
    --label "$label" --label ci)
  issue=${url##*/}
  priority_field=$(gh api "orgs/${REPO%%/*}/issue-fields" \
    --jq '.[] | select(.name == "Priority") | .id' 2>/dev/null || true)
  if [ -z "$priority_field" ]; then
    priority_field=$(gh api "users/${REPO%%/*}/issue-fields" \
      --jq '.[] | select(.name == "Priority") | .id' 2>/dev/null || true)
  fi
  payload=$(jq -n --argjson field "${priority_field:-null}" '{
    status: "Todo",
    type: "Bug",
    issue_field_values: (if $field == null then [] else [{field_id: $field, value: "Urgent"}] end)
  }')
  printf '%s' "$payload" |
    gh api -X PATCH "repos/$REPO/issues/$issue" --input - >/dev/null
  echo "$label: 已创建事故单 #$issue"
else
  gh issue comment "$issue" --repo "$REPO" --body-file "$body"
  echo "$label: 已追加到 #$issue"
fi

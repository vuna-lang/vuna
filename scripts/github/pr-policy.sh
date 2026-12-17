#!/usr/bin/env bash
# PR 策略检查：PR 必须关联 issue，或带 `no-issue` 标签（merge_group / pull_request）。
#
# 由 `.github/workflows/_verify.yml` 的 plan job 在 checkout 之后、装 Nix 之前调用：这里只做
# gh 读操作。门禁选择只来自 `--changed` 的包图，不读标签。
# 输入全部来自环境变量（GitHub 事件字段）：
#
#   GH_TOKEN REPO EVENT PR BRANCH MERGE_HEAD_REF
#
# 结果追加到 $GITHUB_STEP_SUMMARY。
set -euo pipefail

command -v gh >/dev/null 2>&1 || {
  echo "pr-policy: 需要 gh" >&2
  exit 1
}
command -v jq >/dev/null 2>&1 || {
  echo "pr-policy: 需要 jq" >&2
  exit 1
}

# merge_group 没有 pull_request 字段：从 head_ref（gh-readonly-queue/main/pr-N-…）
# 取组头 PR；workflow_dispatch 按当前分支反查 open PR；PR 事件直接用事件里的 PR 号。
if [ "$EVENT" = "merge_group" ]; then
  PR=$(printf '%s\n' "$MERGE_HEAD_REF" | sed -nE 's#.*/pr-([0-9]+)(-.*)?$#\1#p')
  if [ -z "$PR" ]; then
    echo "::error::无法从 merge_group.head_ref 解析 PR 号：$MERGE_HEAD_REF"
    exit 1
  fi
elif [ "$EVENT" = "workflow_dispatch" ]; then
  PR=$(gh pr list --repo "$REPO" --head "$BRANCH" --state open \
    --json number --jq '.[0].number // empty')
  if [ -z "$PR" ]; then
    echo "::error::workflow_dispatch 需要分支 $BRANCH 有 open PR"
    exit 1
  fi
fi

pr_json=$(gh pr view "$PR" --repo "$REPO" --json body,labels)
BODY=$(jq -r '.body // ""' <<<"$pr_json")
current_labels=$(jq -r '.labels[].name' <<<"$pr_json")

if ! printf '%s\n' "$BODY" |
  grep -Eqi '(close[sd]?|fix(e[sd])?|resolve[sd]?|refs?|references?)[[:space:]]+#[0-9]+'; then
  if ! printf '%s\n' "$current_labels" | grep -Fqx 'no-issue'; then
    echo "::error::PR 描述必须包含 'Closes #N' 或 'Refs #N'；例外请加 no-issue 标签。"
    exit 1
  fi
fi

echo "- PR #$PR：issue 关联符合要求" >>"$GITHUB_STEP_SUMMARY"

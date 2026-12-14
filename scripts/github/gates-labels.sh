#!/usr/bin/env bash
# 为 gates 计算 PR 的 `type:*` / `bootstrap` 标签（merge_group / pull_request）。
#
# 由 `.github/workflows/_verify.yml` 的 plan job 在 checkout 之后、装 Nix 之前调用：这里只做
# git 与 gh 读操作。路径维度由 `--changed` 在 plan 里用包图计算，不在这条链路上；
# `code` / `test` / `ci` / `docs` / `meta` / `c:<pkg>` 只做展示（`pr-triage` 维护）。
# 输入全部来自环境变量（GitHub 事件字段）：
#
#   GH_TOKEN REPO EVENT PR BASE BRANCH MERGE_BASE_SHA MERGE_HEAD_SHA MERGE_HEAD_REF
#
# 写 `labels=` 到 $GITHUB_OUTPUT，并把「gates plan」摘要追加到 $GITHUB_STEP_SUMMARY。
set -euo pipefail

# merge_group 没有 pull_request 字段：从 head_ref（gh-readonly-queue/main/pr-N-…）
# 取组头 PR，diff 覆盖整组 PR；workflow_dispatch 按当前分支反查 open PR；
# PR 事件仍按 origin/<base>...HEAD 取。
if [ "$EVENT" = "merge_group" ]; then
  PR=$(printf '%s\n' "$MERGE_HEAD_REF" | sed -nE 's#.*/pr-([0-9]+)(-.*)?$#\1#p')
  if [ -z "$PR" ]; then
    echo "::error::无法从 merge_group.head_ref 解析 PR 号：$MERGE_HEAD_REF"
    exit 1
  fi
  files=$(git diff --name-only "$MERGE_BASE_SHA...$MERGE_HEAD_SHA")
  range="$MERGE_BASE_SHA...$MERGE_HEAD_SHA"
else
  if [ "$EVENT" = "workflow_dispatch" ]; then
    PR=$(gh pr list --repo "$REPO" --head "$BRANCH" --state open \
      --json number --jq '.[0].number // empty')
    if [ -z "$PR" ]; then
      echo "::error::workflow_dispatch 需要分支 $BRANCH 有 open PR"
      exit 1
    fi
    BASE=$(gh pr view "$PR" --repo "$REPO" --json baseRefName --jq .baseRefName)
  fi
  git fetch --no-tags origin "$BASE"
  files=$(git diff --name-only "origin/$BASE...HEAD")
  range="origin/$BASE...HEAD"
fi

pr_json=$(gh pr view "$PR" --repo "$REPO" --json title,body,labels)
TITLE=$(jq -r '.title // ""' <<<"$pr_json")
BODY=$(jq -r '.body // ""' <<<"$pr_json")
current_labels=$(jq -r '.labels[].name' <<<"$pr_json")
bootstrap_label=""
if printf '%s\n' "$files" | grep -qx 'bootstrap.lock'; then
  bootstrap_label="bootstrap"
fi

# 门禁只按改动面包：路径维度来自 `--changed`（包图），`type:*` 与 `bootstrap` 是这里唯一的
# 非路径输入。关联 issue 的 `c:*` 不参与（issue 的包归属是问题面，不是本次改动面）。
# issue 元信息只用来补 `type`。
issue_number=$(printf '%s\n' "$BODY" |
  grep -Eio '(close[sd]?|fix(e[sd])?|resolve[sd]?|refs?|references?)[[:space:]]+#[0-9]+' |
  grep -Eo '[0-9]+' | head -n 1 || true)
issue_type=""
if [ -n "$issue_number" ]; then
  issue_meta=$(gh api "repos/$REPO/issues/$issue_number" \
    --jq '{type: .type.name}' 2>/dev/null || true)
  [ -n "$issue_meta" ] || issue_meta='{}'
  issue_type=$(jq -r '.type // empty' <<<"$issue_meta")
fi

type_label=""
prefix=$(printf '%s' "$TITLE" | sed -nE 's/^([A-Za-z]+)(\([^)]*\))?!?:.*/\1/p' | tr '[:upper:]' '[:lower:]')
case "$prefix" in
  feat|feature) type_label="type:feature" ;;
  fix|bug|revert) type_label="type:bug" ;;
  docs|refactor|perf|test|chore) type_label="type:$prefix" ;;
  build|ci|style) type_label="type:chore" ;;
  epic) type_label="type:epic" ;;
esac
if [ -z "$type_label" ]; then
  type_label=$(printf '%s\n' "$current_labels" | grep -E '^type:' | head -n 1 || true)
fi
if [ -z "$type_label" ]; then
  case "$issue_type" in
    Bug) type_label="type:bug" ;;
    Feature) type_label="type:feature" ;;
    Chore) type_label="type:chore" ;;
    Refactor) type_label="type:refactor" ;;
    Perf) type_label="type:perf" ;;
    Docs) type_label="type:docs" ;;
    Test) type_label="type:test" ;;
    Epic) type_label="type:epic" ;;
  esac
fi
if [ -z "$type_label" ]; then
  echo "::error::PR 缺少 type:* 标签；请在标题写 Conventional Commits 前缀，或给关联 issue 设 issue type。"
  exit 1
fi

if ! printf '%s\n' "$BODY" |
  grep -Eqi '(close[sd]?|fix(e[sd])?|resolve[sd]?|refs?|references?)[[:space:]]+#[0-9]+'; then
  if ! printf '%s\n' "$current_labels" | grep -Fqx 'no-issue'; then
    echo "::error::PR 描述必须包含 'Closes #N' 或 'Refs #N'；例外请加 no-issue 标签。"
    exit 1
  fi
fi

labels=$(printf '%s\n' "$type_label" "$bootstrap_label" |
  grep -v '^$' | sort -u | tr '\n' ' ')
labels=${labels% }

echo "labels=$labels" >> "$GITHUB_OUTPUT"
{
  echo "## gates plan"
  echo
  echo "- event: \`$EVENT\`"
  echo "- PR: #$PR"
  echo "- diff: \`$range\`"
  echo "- type: \`$type_label\`"
  echo "- bootstrap: \`${bootstrap_label:-none}\`"
} >> "$GITHUB_STEP_SUMMARY"

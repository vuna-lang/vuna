#!/usr/bin/env bash
# 门禁全绿的 PR 自动进入合并队列（`automerge.yml` 在 pull_request_target 上调用）。
#
# 环境变量：
#   GH_TOKEN  入队用的 token（CI 用 AUTOMERGE_TOKEN，未配置时回落 github.token）
#   REPO      owner/name
#   PR        PR 号
#   HEAD_REF  PR 的 head 分支
#
# 非 draft、同仓库分支、没有 hold 标签时打开 auto-merge；draft / hold 时先从队列移除再关闭
# auto-merge。队列的合并由 GitHub 执行，这里不直接 merge。`release/*` 是例外：bump PR 必须
# 直合（proof 按 tree 认证，队列成组重构建会改 tree），既不 arm 也不入队。
#
# GitHub 回归（community#209348）后 armed PR 不会在 checks 变绿时自动入队：事件恰好发生在
# 变绿之后时由本脚本直接补一次 enqueue；其余由 `merge-queue-sweep.yml` 兜底。
set -euo pipefail

pr_json=$(gh pr view "$PR" --repo "$REPO" \
  --json id,headRefOid,isDraft,labels,headRepository,autoMergeRequest,mergeStateStatus)
pr_id=$(jq -r '.id' <<<"$pr_json")
head_oid=$(jq -r '.headRefOid' <<<"$pr_json")
merge_state=$(jq -r '.mergeStateStatus // empty' <<<"$pr_json")
is_draft=$(jq -r '.isDraft' <<<"$pr_json")
head_repo=$(jq -r '.headRepository.nameWithOwner // empty' <<<"$pr_json")
labels=$(jq -r '.labels[].name' <<<"$pr_json")
auto=$(jq -r '.autoMergeRequest // empty' <<<"$pr_json")

# 队列状态只能走 GraphQL。
in_queue=false
queue_enabled=false
# shellcheck disable=SC2016 # GraphQL 查询里的 $var 是查询变量
if queue_json=$(gh api graphql \
  -f owner="${REPO%/*}" -f name="${REPO#*/}" -F number="$PR" \
  -f query='
    query($owner:String!,$name:String!,$number:Int!){
      repository(owner:$owner,name:$name){
        pullRequest(number:$number){
          isInMergeQueue
          isMergeQueueEnabled
        }
      }
    }' 2>/dev/null); then
  in_queue=$(jq -r '.data.repository.pullRequest.isInMergeQueue // false' <<<"$queue_json")
  queue_enabled=$(jq -r '.data.repository.pullRequest.isMergeQueueEnabled // false' <<<"$queue_json")
fi

# ---------- arm / disarm ----------
# `release/*` 是 bump PR：proof 按 git tree 认证，必须直合（`please.sh` 用 `--admin`）。
# 队列会成组重新构建，组里有别的 PR 时合并后的 tree 就变了，release.yml 的 proof 校验会
# 失败，所以这里既不 arm 也不让它留在队列。
if [ "${HEAD_REF#release/}" != "$HEAD_REF" ]; then
  if [ "$in_queue" = "true" ]; then
    # shellcheck disable=SC2016
    gh api graphql \
      -f query='mutation($id:ID!){dequeuePullRequest(input:{id:$id}){clientMutationId}}' \
      -f id="$pr_id" >/dev/null 2>&1 || true
  fi
  if [ -n "$auto" ]; then
    gh pr merge "$PR" --repo "$REPO" --disable-auto >/dev/null 2>&1 || true
  fi
  echo "automerge: #$PR 是 release 分支（$HEAD_REF），跳过自动入队"
  exit 0
fi

hold=""
if printf '%s\n' "$labels" | grep -Eq '^(blocked|needs-info)$'; then
  hold=yes
fi

if [ "$is_draft" = "true" ] || [ -n "$hold" ] || [ "$head_repo" != "$REPO" ]; then
  # 只 disable auto-merge 不会把已经在队列里的 PR 拿掉；hold 必须显式 dequeue。
  if [ "$in_queue" = "true" ]; then
    # shellcheck disable=SC2016
    if ! gh api graphql \
      -f query='mutation($id:ID!){dequeuePullRequest(input:{id:$id}){clientMutationId}}' \
      -f id="$pr_id" >/dev/null; then
      echo "automerge: 无法把 PR #$PR 移出队列" >&2
    fi
  fi
  if [ -n "$auto" ]; then
    gh pr merge "$PR" --repo "$REPO" --disable-auto || true
  fi
  exit 0
fi

if [ "$in_queue" = "true" ]; then
  exit 0
fi

# 已 arm 的 PR 在事件发生时已经变绿，就直接补一次 enqueue：GitHub 回归后它不会自动入队，
# 等 sweep 还要多一个回合。
if [ -n "$auto" ] && [ "$merge_state" = "CLEAN" ] && [ "$queue_enabled" = "true" ]; then
  # shellcheck disable=SC2016
  if gh api graphql \
    -f query='mutation($id:ID!,$head:GitObjectID){
      enqueuePullRequest(input:{pullRequestId:$id,expectedHeadOid:$head}){clientMutationId}
    }' \
    -f id="$pr_id" -f head="$head_oid" >/dev/null; then
    echo "automerge: #$PR 在事件时已 CLEAN，直接入队"
  else
    echo "automerge: #$PR 入队失败（留给 sweep 重试）" >&2
  fi
fi

if [ -z "$auto" ]; then
  if [ "$queue_enabled" = "true" ]; then
    # 队列自己决定 merge 方法（ruleset 里是 REBASE），arm 时不需要指定策略。
    gh pr merge "$PR" --repo "$REPO" --auto
  else
    gh pr merge "$PR" --repo "$REPO" --auto --rebase
  fi
fi

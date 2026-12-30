#!/usr/bin/env bash
# GitHub 合并队列的常用操作。gh CLI 没有查看 / 移出队列的子命令，这里统一走 GraphQL。
#
# 用法:
#   .agents/skills/vuna-pr/scripts/merge-queue.sh status [branch]
#   .agents/skills/vuna-pr/scripts/merge-queue.sh enqueue <pr> [--jump]
#   .agents/skills/vuna-pr/scripts/merge-queue.sh dequeue <pr>
#   .agents/skills/vuna-pr/scripts/merge-queue.sh wait [<pr|branch>] [timeout-seconds] [interval-seconds]
#
# 依赖：gh（已登录，且有 pull-requests: write）、jq。
#
# 说明：不使用 GitHub auto-merge。wait 等 PR 满足合并条件（mergeStateStatus 为
# CLEAN / UNSTABLE）后调用 enqueuePullRequest 入队，再等待队列合并；若 PR 之前已有
# auto-merge，会先关闭再入队。
#
# wait 只读轮询，遇到无法自行推进的状态立即退出：
#   0 已合并 / 1 关闭未合并 / 2 冲突 / 3 检查失败 / 4 changes requested
#   5 被移出合并队列 / 6 draft / 124 超时
# 不 rebase、不 force push、不改分支；BEHIND 与 pending checks 继续等；
# 被取消 / 跳过的检查视为等待重跑，只有真实失败才以 3 退出。
# 目标省略时取当前分支，也可以直接给分支名（内部解析成 PR 号）。
# shellcheck disable=SC2016
set -euo pipefail

usage() {
  cat <<'EOF'
usage: merge-queue.sh <command> [args]

  status [branch]            查看队列（默认 main）
  enqueue <pr> [--jump]      手动入队；--jump 插到队首（会重建后面的组）
  dequeue <pr>               移出队列
  wait [<pr|branch>] [timeout] [interval]
                             等 PR 全绿后入队并守候到合并或无法推进的状态；
                             默认当前分支、1800 秒、10 秒轮询；
                             退出码 0/1/2/3/4/5/6/124（见文件头）
EOF
}

require_number() {
  case "${1:-}" in
    '' | *[!0-9]*)
      echo "merge-queue: 需要正整数，收到: ${1:-<空>}" >&2
      exit 2
      ;;
  esac
}

command -v gh >/dev/null 2>&1 || {
  echo "merge-queue: 需要 gh" >&2
  exit 1
}
command -v jq >/dev/null 2>&1 || {
  echo "merge-queue: 需要 jq（nix develop 提供）" >&2
  exit 1
}
gh auth status >/dev/null 2>&1 || {
  echo "merge-queue: gh 未登录" >&2
  exit 1
}

cmd="${1:-}"
[ -n "$cmd" ] || {
  usage >&2
  exit 2
}
shift

repo="${GH_REPO:-$(gh repo view --json nameWithOwner --jq .nameWithOwner)}"
owner="${repo%/*}"
name="${repo#*/}"

gql() {
  gh api graphql -f owner="$owner" -f name="$name" "$@"
}

pr_state() {
  local pr="$1"
  gql -F number="$pr" -f query='
    query($owner:String!,$name:String!,$number:Int!){
      repository(owner:$owner,name:$name){
        pullRequest(number:$number){
          id
          state
          mergedAt
          headRefOid
          headRefName
          isDraft
          isInMergeQueue
          isMergeQueueEnabled
          mergeStateStatus
          mergeable
          reviewDecision
          mergeCommit { oid }
          commits(last:1) {
            nodes {
              commit {
                statusCheckRollup {
                  state
                  contexts(first:100) {
                    nodes {
                      __typename
                      ... on CheckRun { name conclusion status }
                      ... on StatusContext { context state }
                    }
                  }
                }
              }
            }
          }
          mergeQueueEntry { position state estimatedTimeToMerge }
        }
      }
    }'
}

# 把 wait 的目标归一成 PR 号：纯数字原样返回；否则当分支名解析，省略时取当前分支。
resolve_pr() {
  local ref="${1:-}" number
  if [ -z "$ref" ]; then
    ref=$(git branch --show-current 2>/dev/null || true)
    [ -n "$ref" ] || {
      echo "merge-queue: 当前是 detached HEAD，请显式给出 PR 号或分支" >&2
      exit 1
    }
  fi
  case "$ref" in
    '' | *[!0-9]*) ;;
    *)
      echo "$ref"
      return 0
      ;;
  esac
  number=$(gh pr view "$ref" --repo "$repo" --json number --jq .number 2>/dev/null || true)
  case "$number" in
    '' | *[!0-9]*)
      echo "merge-queue: 分支 $ref 没有对应的 open PR" >&2
      exit 1
      ;;
  esac
  echo "$number"
}

# 把 PR 加入队列；成功输出 position / state。已在队列视为成功。
enqueue_pr() {
  local pr="$1" jump="${2:-false}"
  local pr_json pr_id head out s
  s=$(pr_state "$pr")
  if [ "$(jq -r '.data.repository.pullRequest.isInMergeQueue // false' <<<"$s")" = "true" ]; then
    echo "merge-queue: PR #$pr 已在队列中"
    return 0
  fi
  pr_json=$(gh pr view "$pr" --repo "$repo" --json id,headRefOid,isDraft,state,autoMergeRequest)
  if [ "$(jq -r '.isDraft' <<<"$pr_json")" = "true" ]; then
    echo "merge-queue: PR #$pr 是 draft，不能入队" >&2
    return 1
  fi
  if [ "$(jq -r '.state' <<<"$pr_json")" != "OPEN" ]; then
    echo "merge-queue: PR #$pr 不是 open 状态" >&2
    return 1
  fi
  if [ "$(jq -r '.autoMergeRequest != null' <<<"$pr_json")" = "true" ]; then
    if ! gh pr merge "$pr" --repo "$repo" --disable-auto >/dev/null 2>&1; then
      echo "merge-queue: 关闭 PR #$pr 的 auto-merge 失败，继续入队" >&2
    fi
  fi
  pr_id=$(jq -r '.id' <<<"$pr_json")
  head=$(jq -r '.headRefOid' <<<"$pr_json")

  if ! out=$(gql -f id="$pr_id" -f head="$head" -F jump="$jump" -f query='
    mutation($id:ID!,$head:GitObjectID,$jump:Boolean!){
      enqueuePullRequest(input:{
        pullRequestId:$id,
        expectedHeadOid:$head,
        jump:$jump
      }){
        mergeQueueEntry { position state }
      }
    }' 2>&1); then
    echo "$out" >&2
    s=$(pr_state "$pr")
    if [ "$(jq -r '.data.repository.pullRequest.isInMergeQueue // false' <<<"$s")" = "true" ]; then
      echo "merge-queue: PR #$pr 已在队列中" >&2
      return 0
    fi
    return 1
  fi
  jq -r '.data.enqueuePullRequest.mergeQueueEntry |
    "merge-queue: PR #'"$pr"' 已入队 position=\(.position) state=\(.state)"' <<<"$out"
}

case "$cmd" in
  status | ls)
    branch="${1:-main}"
    json=$(gql -f branch="$branch" -f query='
      query($owner:String!,$name:String!,$branch:String!){
        repository(owner:$owner,name:$name){
          mergeQueue(branch:$branch){
            entries(first:50){
              nodes{
                position
                state
                estimatedTimeToMerge
                enqueuedAt
                pullRequest{ number title }
              }
            }
          }
        }
      }')
    if [ "$(jq -r '.data.repository.mergeQueue == null' <<<"$json")" = "true" ]; then
      echo "merge-queue: $repo 的 $branch 没有启用合并队列" >&2
      exit 1
    fi
    nodes=$(jq -c '.data.repository.mergeQueue.entries.nodes // []' <<<"$json")
    if [ "$nodes" = "[]" ]; then
      echo "merge-queue: $branch 队列为空"
      exit 0
    fi
    printf '%-4s %-16s %-8s %-8s %s\n' POS STATE ETA_SEC PR TITLE
    jq -r '.[] |
      [ .position,
        .state,
        (.estimatedTimeToMerge // "-"),
        ("#" + (.pullRequest.number | tostring)),
        .pullRequest.title ] | @tsv' <<<"$nodes" |
      while IFS=$'\t' read -r pos state eta pr title; do
        printf '%-4s %-16s %-8s %-8s %s\n' "$pos" "$state" "$eta" "$pr" "$title"
      done
    ;;

  enqueue)
    pr="${1:-}"
    require_number "$pr"
    jump=false
    if [ "${2:-}" = "--jump" ]; then jump=true; fi
    enqueue_pr "$pr" "$jump" || exit 1
    ;;

  dequeue)
    pr="${1:-}"
    require_number "$pr"
    pr_id=$(gh pr view "$pr" --repo "$repo" --json id --jq .id)
    if ! gql -f id="$pr_id" -f query='
      mutation($id:ID!){
        dequeuePullRequest(input:{id:$id}){ clientMutationId }
      }' >/dev/null 2>&1; then
      s=$(pr_state "$pr")
      if [ "$(jq -r '.data.repository.pullRequest.isInMergeQueue // false' <<<"$s")" = "true" ]; then
        echo "merge-queue: PR #$pr 移出队列失败" >&2
        exit 1
      fi
      echo "merge-queue: PR #$pr 不在队列中" >&2
      exit 0
    fi
    echo "merge-queue: PR #$pr 已移出队列"
    ;;

  wait)
    target="${1:-}"
    if [ $# -gt 0 ]; then shift; fi
    pr=$(resolve_pr "$target")
    timeout="${1:-1800}"
    require_number "$timeout"
    interval="${2:-10}"
    require_number "$interval"
    queue_grace="${PR_WATCH_QUEUE_GRACE:-30}"
    require_number "$queue_grace"
    deadline=$(($(date +%s) + timeout))
    was_queued=false
    removed_since=""
    last_note=""
    enqueue_done_head=""
    enqueue_retry_head=""
    enqueue_retry_at=0
    note() {
      # 同一条提示只在内容变化时打印，避免 10 秒一行把日志刷满；空串只清掉上一条。
      [ -n "$1" ] || {
        last_note=""
        return 0
      }
      [ "$1" = "$last_note" ] && return 0
      last_note="$1"
      printf '  %s\n' "$1"
    }
    finish() {
      # $1 = 退出码, $2 = 诊断（空则不打印）
      [ -n "$2" ] && printf 'merge-queue: %s\n' "$2" >&2
      exit "$1"
    }
    while :; do
      if ! json=$(pr_state "$pr" 2>/dev/null); then
        printf '%s gh 查询失败，%ss 后重试\n' "$(date -u +%H:%M:%S)" "$interval" >&2
        sleep "$interval"
        continue
      fi
      tsv=$(jq -r '
        .data.repository.pullRequest as $p
        | [
            ($p.state // "UNKNOWN"),
            ($p.mergedAt // ""),
            ($p.mergeCommit.oid // "?"),
            ($p.mergeStateStatus // "-"),
            ($p.mergeable // "UNKNOWN"),
            ($p.reviewDecision // "NONE"),
            ($p.commits.nodes[0].commit.statusCheckRollup.state // "NONE"),
            ($p.isInMergeQueue // false | tostring),
            ($p.isMergeQueueEnabled // false | tostring),
            ($p.isDraft // false | tostring),
            ($p.mergeQueueEntry.position // "-" | tostring),
            ($p.mergeQueueEntry.estimatedTimeToMerge // "-" | tostring),
            ([ $p.commits.nodes[0].commit.statusCheckRollup.contexts.nodes[]?
               | if .__typename == "CheckRun"
                 then select(.conclusion != null and .conclusion != "SUCCESS"
                             and .conclusion != "NEUTRAL" and .conclusion != "SKIPPED"
                             and .conclusion != "CANCELLED")
                      | "\(.name)=\(.conclusion)"
                 else select(.state != "SUCCESS" and .state != "PENDING")
                      | "\(.context)=\(.state)"
                 end
             ] | join(", "))
          ] | join("\u001f")' <<<"$json")
      IFS=$'\x1f' read -r state merged_at oid merge_state mergeable review checks \
        in_queue queue_enabled draft pos eta failed <<<"$tsv"
      head_oid=$(jq -r '.data.repository.pullRequest.headRefOid // ""' <<<"$json")
      if [ -n "$merged_at" ] || [ "$state" = "MERGED" ]; then
        echo "merge-queue: PR #$pr 已合并（$oid）"
        exit 0
      fi
      [ "$state" = "CLOSED" ] && finish 1 "PR #$pr 已关闭（未合并）"
      printf '%s pr=#%s state=%s merge=%s checks=%s review=%s queue=%s pos=%s eta=%s\n' \
        "$(date -u +%H:%M:%S)" "$pr" "$state" "$merge_state" "$checks" "$review" "$in_queue" "$pos" "$eta"

      # 无法自行推进的状态：立即退出，让调用方（agent）能继续。
      transient_checks=false
      [ "$draft" = "true" ] && finish 6 "PR #$pr 是 draft：转 ready for review 后再守候"
      [ "$mergeable" = "CONFLICTING" ] && finish 2 "PR #$pr 与 main 冲突：git fetch origin && git rebase origin/main 解冲突后 push --force-with-lease"
      [ "$merge_state" = "DIRTY" ] && finish 2 "PR #$pr 与 main 冲突（DIRTY）：git fetch origin && git rebase origin/main 解冲突后 push --force-with-lease"
      case "$checks" in
        FAILURE | ERROR)
          if [ -n "$failed" ]; then
            # UNSTABLE 表示只有非必需检查失败；必需检查失败会表现为 BLOCKED。
            if [ "$merge_state" != "UNSTABLE" ]; then
              finish 3 "PR #$pr 有检查失败（${failed}）：修好后重新守候"
            fi
          else
            # 取消/跳过通常是被新事件取代，等重跑；真实失败才退出。
            transient_checks=true
          fi
          ;;
      esac
      [ "$review" = "CHANGES_REQUESTED" ] && finish 4 "PR #$pr 被要求修改：处理后重新守候"
      if [ "$was_queued" = "true" ] && [ "$in_queue" != "true" ]; then
        now=$(date +%s)
        if [ -z "$removed_since" ]; then
          removed_since=$now
        elif [ "$now" -ge $((removed_since + queue_grace)) ]; then
          finish 5 "PR #$pr 已被移出合并队列（可能检查失败或超时）：修好后重新守候"
        fi
      else
        removed_since=""
      fi
      [ "$in_queue" = "true" ] && was_queued=true

      # 等 PR 全绿（CLEAN / UNSTABLE）后显式调用 enqueuePullRequest 入队；
      # 失败按 60 秒退避重试，换 head 后重置。刚离开队列时先等终态落定，不抢着重入队。
      if [ -z "$removed_since" ] && [ "$queue_enabled" = "true" ] && [ "$in_queue" != "true" ] &&
        { [ "$merge_state" = "CLEAN" ] || [ "$merge_state" = "UNSTABLE" ]; }; then
        now=$(date +%s)
        if [ "$head_oid" != "$enqueue_done_head" ] &&
          { [ "$head_oid" != "$enqueue_retry_head" ] || [ "$now" -ge "$enqueue_retry_at" ]; }; then
          if out=$(enqueue_pr "$pr" 2>&1); then
            printf '%s\n' "$out"
            enqueue_done_head="$head_oid"
          else
            printf 'merge-queue: PR #%s 入队暂未成功，稍后重试：%s\n' "$pr" "$out" >&2
            enqueue_retry_head="$head_oid"
            enqueue_retry_at=$(($(date +%s) + 60))
          fi
        fi
      fi

      if [ -n "$removed_since" ] && [ "$in_queue" != "true" ]; then
        note "已离开队列：等待 ${queue_grace}s 确认是否已合并"
      elif [ "$transient_checks" = true ]; then
        note "检查失败但都是取消/跳过：等待重跑"
      elif [ "$merge_state" = "BEHIND" ]; then
        note "落后 main：合并队列会在最新 main 上重跑，不需要 rebase"
      elif [ "$merge_state" = "UNSTABLE" ]; then
        note "有非必需检查未通过：等待必需检查结果"
      elif [ "$in_queue" != "true" ] && [ "$merge_state" = "CLEAN" ]; then
        note "已全绿：等待入队生效"
      elif [ "$in_queue" != "true" ] && [ "$merge_state" = "BLOCKED" ]; then
        note "等待必需检查与合并条件全部通过后入队"
      else
        note ""
      fi

      if [ "$(date +%s)" -ge "$deadline" ]; then
        echo "merge-queue: 等待 PR #$pr 超时（${timeout}s）" >&2
        exit 124
      fi
      sleep "$interval"
    done
    ;;

  -h | --help | help)
    usage
    ;;
  *)
    echo "merge-queue: 未知命令 $cmd" >&2
    usage >&2
    exit 2
    ;;
esac

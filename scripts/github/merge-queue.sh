#!/usr/bin/env bash
# GitHub 合并队列的常用操作。gh CLI 没有查看 / 移出队列的子命令，这里统一走 GraphQL。
#
# 用法:
#   scripts/github/merge-queue.sh status [branch]
#   scripts/github/merge-queue.sh enqueue <pr> [--jump]
#   scripts/github/merge-queue.sh dequeue <pr>
#   scripts/github/merge-queue.sh wait [<pr|branch>] [timeout-seconds] [interval-seconds]
#   scripts/github/merge-queue.sh arm <pr>
#   scripts/github/merge-queue.sh disarm <pr>
#   scripts/github/merge-queue.sh sweep [--dry-run] [<pr>...]
#   scripts/github/merge-queue.sh sweep-with-wait [--dry-run] [<pr>...]
#       先等 $TRIGGER_PRS（空格分隔）的 mergeStateStatus 落定，再 sweep；CI 在
#       workflow_run 完成时用它，避免把刚完成、状态仍是 UNKNOWN 的 PR 当成未绿。
#
# 依赖：gh（已登录，且有 pull-requests: write）、jq。
#
# 说明：正常合并只需 arm auto-merge（automerge.yml 会做）；enqueue / dequeue 用于手动干预。
# `release/*`（bump PR）由 `please.sh` 显式 enqueue（门禁在 merge_group 上跑）；arm 拒绝、
# sweep 跳过，避免失败后被自动重新入队。
# sweep 补 enqueue：GitHub 回归（community#209348）后，已 arm 的 PR 在 required checks 变绿时
# 不会自动进入规则集合并队列，需要外部再调用一次 enqueue。对 BLOCKED + Expected（最新
# suite 被取消，gh#399），sweep 会重跑该 head 上最新的 cancelled gates / ci run。
# wait 只读轮询，遇到**无法自行推进**的状态立即退出，避免后台守候永不结束：
#   0 已合并 / 1 关闭未合并 / 2 冲突 / 3 检查失败 / 4 changes requested
#   5 被移出合并队列 / 6 draft / 7 未 arm（宽限期后）/ 8 hold 标签 / 124 超时
# 不 rebase、不 force push、不改分支；BEHIND 与 pending checks 继续等；
# 被取消 / 跳过的检查视为等待重跑，只有真实失败才以 3 退出。
# 目标省略时取当前分支，也可以直接给分支名（内部解析成 PR 号）。
# agent 用它在后台守候，不要另写 sleep 循环。
# shellcheck disable=SC2016
set -euo pipefail

usage() {
  cat <<'EOF'
usage: merge-queue.sh <command> [args]

  status [branch]            查看队列（默认 main）
  enqueue <pr> [--jump]      手动入队；--jump 插到队首（会重建后面的组）
  dequeue <pr>               移出队列
  wait [<pr|branch>] [timeout] [interval]
                             守候到合并或无法推进的状态；默认当前分支、1800 秒、10 秒轮询
                             退出码 0/1/2/3/4/5/6/7/8/124（见文件头）
  arm <pr>                   arm auto-merge
  disarm <pr>                关闭 auto-merge
  sweep [--dry-run] [<pr>...] 把已 arm 且可合并的 PR 补入队列，并自愈 BLOCKED/Expected（默认扫全部 open）
  sweep-with-wait [--dry-run] [<pr>...]
                             先等 TRIGGER_PRS 的 mergeStateStatus 落定，再 sweep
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
          labels(first:100) { nodes { name } }
          autoMergeRequest { mergeMethod }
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
  pr_json=$(gh pr view "$pr" --repo "$repo" --json id,headRefOid,isDraft,state)
  if [ "$(jq -r '.isDraft' <<<"$pr_json")" = "true" ]; then
    echo "merge-queue: PR #$pr 是 draft，不能入队" >&2
    return 1
  fi
  if [ "$(jq -r '.state' <<<"$pr_json")" != "OPEN" ]; then
    echo "merge-queue: PR #$pr 不是 open 状态" >&2
    return 1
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

# 分支是否启用了合并队列。
queue_present() {
  gql -f branch="${1:-main}" -f query='
    query($owner:String!,$name:String!,$branch:String!){
      repository(owner:$owner,name:$name){
        mergeQueue(branch:$branch){ id }
      }
    }' | jq -r '.data.repository.mergeQueue != null'
}

# 指定 workflow 在该 head 上最新一次 PR run：输出 "<run-id>\t<conclusion>\t<status>"。
# 用于 BLOCKED + Expected 自愈：只有最新 suite 是 cancelled 时才重跑（gh#399）。
latest_pr_run() {
  local wf="$1" branch="$2" head="$3" json
  json=$(gh run list --repo "$repo" --workflow "$wf" --branch "$branch" \
    --event pull_request --limit 20 --json databaseId,conclusion,status,headSha 2>/dev/null || true)
  [ -n "$json" ] || return 0
  jq -r --arg h "$head" '
    map(select(.headSha == $h)) | .[0] | select(. != null)
    | "\(.databaseId)\t\(.conclusion // "-")\t\(.status // "-")"' <<<"$json"
}

# 扫全部 open PR（或给定 PR）：arm 且可合并的补入队列，并自愈 BLOCKED + Expected。
run_sweep() {
  dry_run=false
  prs=()
  for arg in "$@"; do
    case "$arg" in
      --dry-run) dry_run=true ;;
      -h | --help)
        usage
        exit 0
        ;;
      *)
        require_number "$arg"
        prs+=("$arg")
        ;;
    esac
  done
  if [ "$(queue_present main)" != "true" ]; then
    echo "merge-queue: main 没有启用合并队列，sweep 跳过"
    exit 0
  fi
  if [ "${#prs[@]}" -eq 0 ]; then
    mapfile -t prs < <(gh pr list --repo "$repo" --state open --limit 1000 --json number --jq '.[].number')
  fi
  if [ "${#prs[@]}" -eq 0 ]; then
    echo "merge-queue: 没有 open PR"
    exit 0
  fi

  queued=0
  skipped=0
  failed=0
  healed=0
  for pr in "${prs[@]}"; do
    s=$(pr_state "$pr")
    row=$(jq -r '
      .data.repository.pullRequest as $p
      | [
          ($p.state // "UNKNOWN"),
          ($p.isDraft // false | tostring),
          ($p.isInMergeQueue // false | tostring),
          ($p.autoMergeRequest != null | tostring),
          ($p.mergeStateStatus // "UNKNOWN"),
          ([ $p.labels.nodes[].name
             | select(. == "blocked" or . == "needs-info") ] | first // ""),
          ($p.headRefName // "")
        ] | join("\u001f")' <<<"$s")
    IFS=$'\x1f' read -r state draft in_queue armed ms hold head_ref <<<"$row"

    if [ "$state" != "OPEN" ] || [ "$draft" = "true" ]; then
      echo "sweep: #$pr 跳过（state=$state draft=$draft）"
      skipped=$((skipped + 1))
      continue
    fi
    case "$head_ref" in
      release/*)
        echo "sweep: #$pr 跳过（release 分支由 please.sh 显式入队）"
        skipped=$((skipped + 1))
        continue
        ;;
    esac
    if [ -n "$hold" ]; then
      echo "sweep: #$pr 跳过（hold=$hold）"
      skipped=$((skipped + 1))
      continue
    fi
    if [ "$in_queue" = "true" ]; then
      echo "sweep: #$pr 跳过（已在队列）"
      skipped=$((skipped + 1))
      continue
    fi
    if [ "$armed" != "true" ]; then
      echo "sweep: #$pr 跳过（未 arm auto-merge）"
      skipped=$((skipped + 1))
      continue
    fi
    # BLOCKED + Expected 自愈：最新 check suite 被取消时，required check 不会
    # 重新出现（gh#399）。重跑该 head 上最新的 cancelled gates / ci run，下一次
    # workflow_run 完成时再入队。
    if [ "$ms" = "BLOCKED" ]; then
      head=$(jq -r '.data.repository.pullRequest.headRefOid // empty' <<<"$s")
      branch=$(jq -r '.data.repository.pullRequest.headRefName // empty' <<<"$s")
      reran=0
      if [ -n "$head" ] && [ -n "$branch" ]; then
        for wf in verify; do
          run=$(latest_pr_run "$wf" "$branch" "$head")
          [ -n "$run" ] || continue
          rid=${run%%$'\t'*}
          rest=${run#*$'\t'}
          conclusion=${rest%%$'\t'*}
          status=${rest#*$'\t'}
          if [ "$conclusion" = "cancelled" ] && [ "$status" = "completed" ]; then
            if [ "$dry_run" = "true" ]; then
              echo "sweep: #$pr 需要重跑被取消的 $wf run $rid（--dry-run）"
              reran=1
            elif GH_TOKEN="${ACTIONS_TOKEN:-$GH_TOKEN}" gh run rerun "$rid" --repo "$repo" >/dev/null 2>&1; then
              echo "sweep: #$pr 重跑最新被取消的 $wf run $rid（Expected 自愈）"
              reran=1
            else
              echo "sweep: #$pr 重跑 $wf run $rid 失败（留给人工）" >&2
            fi
          fi
        done
      fi
      if [ "$reran" = "1" ]; then
        healed=$((healed + 1))
        continue
      fi
      echo "sweep: #$pr 跳过（mergeStateStatus=BLOCKED，没有可重跑的 cancelled suite）"
      skipped=$((skipped + 1))
      continue
    fi
    if [ "$ms" != "CLEAN" ] && [ "$ms" != "UNSTABLE" ]; then
      echo "sweep: #$pr 跳过（mergeStateStatus=$ms）"
      skipped=$((skipped + 1))
      continue
    fi

    if [ "$dry_run" = "true" ]; then
      echo "sweep: #$pr 需要入队（--dry-run）"
      queued=$((queued + 1))
      continue
    fi
    if enqueue_pr "$pr"; then
      queued=$((queued + 1))
    else
      echo "sweep: #$pr 入队失败" >&2
      failed=$((failed + 1))
    fi
  done
  if [ "$dry_run" = "true" ]; then
    echo "merge-queue: 待处理 ${#prs[@]} 个 PR，其中 $queued 个需要入队，$healed 个需要重跑，跳过 $skipped 个（--dry-run 未改动）"
  else
    echo "merge-queue: 处理 ${#prs[@]} 个 PR，入队 $queued 个，重跑 $healed 个，跳过 $skipped 个，失败 $failed 个"
  fi
  [ "$failed" -eq 0 ] || exit 1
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

  arm)
    pr="${1:-}"
    require_number "$pr"
    s=$(pr_state "$pr")
    queue_enabled=$(jq -r '.data.repository.pullRequest.isMergeQueueEnabled // false' <<<"$s")
    state=$(jq -r '.data.repository.pullRequest.state' <<<"$s")
    draft=$(jq -r '.data.repository.pullRequest.isDraft' <<<"$s")
    if [ "$state" != "OPEN" ] || [ "$draft" = "true" ]; then
      echo "merge-queue: PR #$pr 不是 open 或仍是 draft" >&2
      exit 1
    fi
    # bump PR 由 `please.sh` 显式 enqueue，不走 arm（否则 sweep 会在门禁失败后自动重试）。
    head_ref=$(jq -r '.data.repository.pullRequest.headRefName // ""' <<<"$s")
    case "$head_ref" in
      release/*)
        echo "merge-queue: PR #$pr 是 release 分支（$head_ref），由 please.sh 显式 enqueue" >&2
        exit 1
        ;;
    esac
    if [ "$(jq -r '.data.repository.pullRequest.autoMergeRequest != null' <<<"$s")" = "true" ]; then
      echo "merge-queue: PR #$pr 已 arm"
      exit 0
    fi

    if [ "$queue_enabled" = "true" ]; then
      gh pr merge "$pr" --repo "$repo" --auto
    else
      gh pr merge "$pr" --repo "$repo" --auto --rebase
    fi
    echo "merge-queue: PR #$pr 已 arm"
    ;;

  disarm)
    pr="${1:-}"
    require_number "$pr"
    s=$(pr_state "$pr")
    if [ "$(jq -r '.data.repository.pullRequest.autoMergeRequest != null' <<<"$s")" != "true" ]; then
      echo "merge-queue: PR #$pr 未 arm"
      exit 0
    fi
    gh pr merge "$pr" --repo "$repo" --disable-auto
    echo "merge-queue: PR #$pr 已 disarm"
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
    arm_grace="${PR_WATCH_ARM_GRACE:-60}"
    require_number "$arm_grace"
    deadline=$(($(date +%s) + timeout))
    arm_deadline=""
    was_queued=false
    last_note=""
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
            ($p.autoMergeRequest != null | tostring),
            ($p.isDraft // false | tostring),
            ($p.mergeQueueEntry.position // "-" | tostring),
            ($p.mergeQueueEntry.state // "-"),
            ($p.mergeQueueEntry.estimatedTimeToMerge // "-" | tostring),
            ([ $p.labels.nodes[].name
               | select(. == "blocked" or . == "needs-info") ] | join(",")),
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
        in_queue armed draft pos qstate eta holds failed <<<"$tsv"
      if [ -n "$merged_at" ] || [ "$state" = "MERGED" ]; then
        echo "merge-queue: PR #$pr 已合并（${oid}）"
        exit 0
      fi
      [ "$state" = "CLOSED" ] && finish 1 "PR #$pr 已关闭（未合并）"
      printf '%s pr=#%s state=%s merge=%s checks=%s review=%s armed=%s queue=%s pos=%s eta=%s\n' \
        "$(date -u +%H:%M:%S)" "$pr" "$state" "$merge_state" "$checks" "$review" "$armed" "$in_queue" "$pos" "$eta"

      # 无法自行推进的状态：立即退出，让调用方（agent）能继续。
      transient_checks=false
      [ -n "$holds" ] && finish 8 "PR #$pr 带 hold 标签（${holds}）：解除后再守候"
      [ "$draft" = "true" ] && finish 6 "PR #$pr 是 draft：转 ready for review 后再守候"
      [ "$mergeable" = "CONFLICTING" ] && finish 2 "PR #$pr 与 main 冲突：git fetch origin && git rebase origin/main 解冲突后 push --force-with-lease"
      [ "$merge_state" = "DIRTY" ] && finish 2 "PR #$pr 与 main 冲突（DIRTY）：git fetch origin && git rebase origin/main 解冲突后 push --force-with-lease"
      case "$checks" in
        FAILURE | ERROR)
          if [ -n "$failed" ]; then
            finish 3 "PR #$pr 有检查失败（${failed}）：修好后重新 arm"
          fi
          # 取消/跳过通常是被新事件取代，等重跑；真实失败才退出。
          transient_checks=true
          ;;
      esac
      [ "$review" = "CHANGES_REQUESTED" ] && finish 4 "PR #$pr 被要求修改：处理后重新 arm"
      if [ "$was_queued" = "true" ] && [ "$in_queue" != "true" ]; then
        finish 5 "PR #$pr 已被移出合并队列（可能检查失败或超时）：修好后重新 arm / sweep"
      fi
      [ "$in_queue" = "true" ] && was_queued=true

      if [ "$armed" != "true" ] && [ "$in_queue" != "true" ]; then
        [ -z "$arm_deadline" ] && arm_deadline=$(($(date +%s) + arm_grace))
        if [ "$(date +%s)" -ge "$arm_deadline" ]; then
          finish 7 "PR #$pr 未 arm 且不在队列：scripts/github/merge-queue.sh arm $pr"
        fi
        note "尚未 arm：${arm_grace}s 内未恢复则退出（scripts/github/merge-queue.sh arm $pr）"
      else
        arm_deadline=""
      fi

      if [ "$transient_checks" = true ]; then
        note "检查失败但都是取消/跳过：等待重跑"
      elif [ "$merge_state" = "BEHIND" ]; then
        note "落后 main：合并队列会在最新 main 上重跑，不需要 rebase"
      elif [ "$merge_state" = "UNSTABLE" ]; then
        note "有非必需检查未通过：等待必需检查结果"
      elif [ "$in_queue" != "true" ] && [ "$armed" = "true" ] && [ "$merge_state" = "CLEAN" ]; then
        note "已 arm 且 CLEAN：等待 sweep 入队（GitHub 不会总是自动入队）"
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

  sweep)
    run_sweep "$@"
    ;;

  sweep-with-wait)
    # 最后一个 required check 刚完成时 mergeStateStatus 可能仍是 UNKNOWN；等触发
    # 运行的 PR 落定再扫，否则会被当成“未绿”跳过（#220/#221/#222 的实际问题）。
    for _ in 1 2 3 4 5 6 7 8 9; do
      unknown=0
      for pr in ${TRIGGER_PRS:-}; do
        ms=$(gh pr view "$pr" --repo "$repo" --json mergeStateStatus --jq .mergeStateStatus)
        if [ "$ms" = "UNKNOWN" ]; then
          unknown=1
        fi
      done
      if [ "$unknown" -eq 0 ]; then
        break
      fi
      sleep 10
    done
    run_sweep "$@"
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

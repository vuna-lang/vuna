#!/usr/bin/env bash
# 放行 pr-triage / automerge / main-red-guard 使用的 pull_request_target。
#
# GitHub 自 2026-12-02 起对公开仓库默认阻止该事件；没有覆盖策略时这三个 workflow 的 run
# 直接 startup_failure（0s、无日志）。它们只读 PR 元数据并通过 gh API 写标签 / issue / 队列；
# `pr-triage` 只 checkout base 分支，不 checkout 也不执行 PR 代码，所以按 workflow 路径放行
# 是安全的。策略只匹配这三个文件，其它 workflow 的 pull_request_target 仍被默认策略挡住。
#
# 依赖：gh（已登录，且有仓库 admin 权限）、jq。
#
# 用法:
#   scripts/github/github-actions-policy.sh [--dry-run] [--repo OWNER/REPO]

set -euo pipefail

usage() {
  cat <<'EOF'
usage: github-actions-policy.sh [options]

  --dry-run          只打印将写入的策略，不做修改
  --repo OWNER/REPO  默认取当前仓库
  -h, --help         显示本帮助
EOF
}

policy_name="pull-request-target-ops"
repo=""
dry_run=0

while [ $# -gt 0 ]; do
  case "$1" in
    --dry-run) dry_run=1 ;;
    --repo)
      repo="${2:?--repo 需要 OWNER/REPO}"
      shift
      ;;
    -h | --help)
      usage
      exit 0
      ;;
    *)
      echo "github-actions-policy: 未知参数 $1" >&2
      usage >&2
      exit 2
      ;;
  esac
  shift
done

if [ -z "$repo" ]; then
  repo=$(gh repo view --json nameWithOwner --jq .nameWithOwner)
fi

workflow_paths='[
  ".github/workflows/pr-triage.yml",
  ".github/workflows/main-red-guard.yml",
  ".github/workflows/automerge.yml"
]'

policy=$(jq -n \
  --arg name "$policy_name" \
  --argjson paths "$workflow_paths" \
  '{
    name: $name,
    enforcement: "active",
    conditions: { workflow_path: { include: $paths, exclude: [] } },
    rules: [
      { type: "restrict_action_events", parameters: { allowed_events: ["pull_request_target"] } }
    ]
  }')

if [ "$dry_run" = "1" ]; then
  printf '%s\n' "$policy"
  exit 0
fi

policy_id=$(gh api "repos/$repo/actions/policies" \
  --jq ".policies[] | select(.name == \"$policy_name\") | .id" | head -n1)

if [ -n "$policy_id" ]; then
  gh api -X PUT "repos/$repo/actions/policies/$policy_id" --input - <<<"$policy" >/dev/null
  echo "github-actions-policy: 已更新 $repo 的策略 $policy_name (id=$policy_id)"
else
  policy_id=$(gh api -X POST "repos/$repo/actions/policies" --input - --jq .id <<<"$policy")
  echo "github-actions-policy: 已创建 $repo 的策略 $policy_name (id=$policy_id)"
fi

#!/usr/bin/env bash
# 开 PR 并守候到终态的统一入口。
#
# 用法:
#   .agents/skills/vuna-pr/scripts/pr.sh open [选项]
#   .agents/skills/vuna-pr/scripts/pr.sh wait [<pr|branch>] [timeout] [interval]
#   .agents/skills/vuna-pr/scripts/pr.sh status [branch]
#
# open 依次做：前置校验 -> push -> gh pr create -> 守候。
# 守候默认阻塞到合并或需要人工处理的状态；检查全绿后由 merge-queue.sh 入队；交互时用 --no-wait。
# wait / status 直接转给 merge-queue.sh：队列状态与退出码只有那一个实现。
#
# open 自己的失败码（10-15/17），守候沿用 merge-queue.sh 的 0-7/124：
#   10 不在 git 仓库 / 在 main / detached HEAD
#   11 工作区不干净
#   12 有 merge commit 或 WIP/fixup!/squash! 提交
#   13 相对 origin/main 没有提交
#   14 push 失败
#   15 创建或更新 PR 失败
#   17 标题或正文不符合规范（含缺少 issue 联动且未声明 --no-issue）
set -euo pipefail

script_dir=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
merge_queue="$script_dir/merge-queue.sh"

usage() {
  cat <<'EOF'
usage: pr.sh <command> [args]

  open [--title T] [--body-file F | --body TEXT]
       [--issue N]... [--no-issue]
       [--draft] [--no-wait]
       [--wait-timeout S] [--dry-run] [--json] [--no-fetch]
                             校验 -> push -> 建 PR -> 守候（默认阻塞，全绿后自动入队）
                             正文须含 Closes/Refs #N；--issue N 自动补 Closes #N，
                             无关联 issue 时用 --no-issue 显式声明
                             --dry-run 不触网，只打印计划
                             --json 与 --no-wait 一起用，输出单行结果
  wait [<pr|branch>] [timeout] [interval]
                             守候到合并或无法推进的状态；默认当前分支
  status [branch]            队列位置 / 状态 / ETA
EOF
}

die() {
  local code="$1"
  shift
  echo "pr.sh: $*" >&2
  exit "$code"
}

require_number() {
  case "${1:-}" in
    '' | *[!0-9]*) die 2 "需要正整数，收到: ${1:-<空>}" ;;
  esac
}

cmd="${1:-}"
[ -n "$cmd" ] || {
  usage >&2
  exit 2
}
shift

case "$cmd" in
  wait) exec "$merge_queue" wait "$@" ;;
  status) exec "$merge_queue" status "$@" ;;
  -h | --help | help)
    usage
    exit 0
    ;;
  open) ;;
  *)
    echo "pr.sh: 未知命令 $cmd" >&2
    usage >&2
    exit 2
    ;;
esac

title=""
body_file=""
body=""
issues=()
no_issue=false
draft=false
wait_mode=true
wait_timeout=1800
dry_run=false
json=false
do_fetch=true

while [ $# -gt 0 ]; do
  case "$1" in
    --title)
      title="${2:?--title 需要参数}"
      shift 2
      ;;
    --body-file)
      body_file="${2:?--body-file 需要参数}"
      shift 2
      ;;
    --body)
      body="${2:?--body 需要参数}"
      shift 2
      ;;
    --issue)
      issue="${2:?--issue 需要参数}"
      require_number "$issue"
      issues+=("$issue")
      shift 2
      ;;
    --no-issue)
      no_issue=true
      shift
      ;;
    --draft)
      draft=true
      shift
      ;;
    --no-wait)
      wait_mode=false
      shift
      ;;
    --wait-timeout)
      wait_timeout="${2:?--wait-timeout 需要参数}"
      shift 2
      ;;
    --dry-run)
      dry_run=true
      shift
      ;;
    --json)
      json=true
      shift
      ;;
    --no-fetch)
      do_fetch=false
      shift
      ;;
    -h | --help)
      usage
      exit 0
      ;;
    *) die 2 "未知参数: $1" ;;
  esac
done

require_number "$wait_timeout"
[ -z "$body_file" ] || [ -z "$body" ] || die 2 "--body-file 与 --body 只能给一个"
[ "$no_issue" = false ] || [ "${#issues[@]}" -eq 0 ] || die 2 "--issue 与 --no-issue 不能同时使用"
[ "$json" = false ] || [ "$wait_mode" = false ] || die 2 "--json 需要与 --no-wait 一起用"

# 之后会 cd 到仓库根；相对路径按调用时的目录解析。
invoke_dir=$(pwd -P)
if [ -n "$body_file" ]; then
  case "$body_file" in
    /*) ;;
    *) body_file="$invoke_dir/$body_file" ;;
  esac
fi

# ---------- 前置校验 ----------

git rev-parse --show-toplevel >/dev/null 2>&1 || die 10 "不在 git 仓库里"
cd "$(git rev-parse --show-toplevel)"

branch=$(git branch --show-current)
[ -n "$branch" ] || die 10 "detached HEAD：先 git switch -c <type>/<slug> origin/main"
case "$branch" in
  main | master) die 10 "当前在 $branch：改动只能在分支上" ;;
esac

[ -z "$(git status --porcelain)" ] || die 11 "工作区不干净：先提交，临时文件放 _scratch/"

if [ "$do_fetch" = true ] && [ "$dry_run" = false ]; then
  git fetch origin --quiet || die 14 "git fetch origin 失败"
fi
git rev-parse --verify --quiet origin/main >/dev/null || die 10 "缺少 origin/main：先 git fetch origin"

ahead=$(git rev-list --count origin/main..HEAD)
[ "$ahead" -gt 0 ] || die 13 "相对 origin/main 没有提交"

[ -z "$(git rev-list --merges origin/main..HEAD)" ] || die 12 "分支里有 merge commit：保持线性历史"

wip=$(git log --format=%s origin/main..HEAD | grep -nE '^(WIP|wip|fixup!|squash!)' || true)
[ -z "$wip" ] || die 12 "有 WIP/fixup!/squash! 提交：先 git rebase -i origin/main"

if [ -z "$title" ]; then
  title=$(git log --format=%s origin/main..HEAD | tail -n 1)
fi
grep -qE '^(feat|fix|docs|chore|refactor|test|perf|build|ci|style|revert)(\([^)]+\))?: .+' <<<"$title" ||
  die 17 "标题不是 Conventional Commits: $title"

tmp_dir=""
cleanup() {
  [ -n "$tmp_dir" ] && rm -rf "$tmp_dir"
  return 0
}
trap cleanup EXIT

ensure_tmp() {
  [ -n "$tmp_dir" ] || tmp_dir=$(mktemp -d "${TMPDIR:-/tmp}/pr-sh.XXXXXX")
}

# 给正文补齐 --issue 对应的 Closes #N；已有同号关闭关键字时不重复追加。
normalize_issue_links() {
  local src="$1" dst="$2" added=false n
  cp "$src" "$dst"
  if [ "${#issues[@]}" -gt 0 ]; then
    for n in "${issues[@]}"; do
      if ! grep -qiE "(^|[^[:alnum:]_])(close[sd]?|fix(e[sd])?|resolve[sd]?)[[:space:]]+#${n}([^0-9]|$)" "$dst"; then
        if [ "$added" = false ]; then
          printf '\n' >>"$dst"
          added=true
        fi
        printf 'Closes #%s\n' "$n" >>"$dst"
      fi
    done
  fi
}

# 正文必须关联 issue（Closes/Fixes/Resolves 或 Refs），除非显式 --no-issue。
validate_issue_links() {
  local file="$1"
  [ "$no_issue" = false ] || return 0
  grep -qiE '(^|[^[:alnum:]_])(close[sd]?|fix(e[sd])?|resolve[sd]?|refs?)[[:space:]]+#[0-9]+([^0-9]|$)' "$file" ||
    die 17 "正文缺少 issue 联动：完整完成写 Closes #N，部分完成写 Refs #N；无关联 issue 用 --no-issue，或用 --issue N 自动补 Closes"
}

if [ -n "$body_file" ]; then
  [ -f "$body_file" ] || die 17 "找不到正文文件: $body_file"
  body_path=$(cd "$(dirname -- "$body_file")" && pwd -P)/$(basename -- "$body_file")
elif [ -n "$body" ]; then
  ensure_tmp
  body_path="$tmp_dir/body.md"
  printf '%s\n' "$body" >"$body_path"
else
  die 17 "缺少正文：用 --body-file <file> 或 --body <text>"
fi
[ -s "$body_path" ] || die 17 "正文为空: $body_path"

ensure_tmp
normalized_body="$tmp_dir/body-final.md"
normalize_issue_links "$body_path" "$normalized_body"
validate_issue_links "$normalized_body"

# 已存在同 head 的 open PR 时复用，重试不会重复创建。
pr=""
url=""
created=false
if [ "$dry_run" = false ]; then
  existing=$(gh pr list --head "$branch" --state open --json number,url \
    --jq '.[0] | if . == null then empty else "\(.number) \(.url)" end' 2>/dev/null || true)
  case "${existing%% *}" in
    '' | *[!0-9]*) existing="" ;;
  esac
  if [ -n "$existing" ]; then
    pr=${existing%% *}
    url=${existing#* }
    echo "pr.sh: 分支 $branch 已有 open PR #$pr，复用" >&2
    remote_before="$tmp_dir/remote-body.md"
    remote_after="$tmp_dir/remote-body-final.md"
    gh pr view "$pr" --json body --jq .body >"$remote_before" || die 15 "读取 PR #$pr 正文失败"
    normalize_issue_links "$remote_before" "$remote_after"
    validate_issue_links "$remote_after"
    if ! cmp -s "$remote_before" "$remote_after"; then
      gh pr edit "$pr" --body-file "$remote_after" >/dev/null || die 15 "更新 PR #$pr 正文失败"
      echo "pr.sh: 已为 PR #$pr 补充 issue 联动" >&2
    fi
  fi
fi

if [ "$draft" = true ] && [ "$wait_mode" = true ]; then
  echo "pr.sh: draft PR 不守候；转 ready 后用 pr.sh wait $branch" >&2
  wait_mode=false
fi

if [ "$dry_run" = true ]; then
  echo "pr.sh: dry-run（不触网）"
  echo "  branch: $branch（相对 origin/main 有 $ahead 个提交）"
  echo "  title: $title"
  echo "  body: $body_path"
  if [ "${#issues[@]}" -gt 0 ]; then
    echo "  issue: $(printf 'Closes #%s ' "${issues[@]}")"
  elif [ "$no_issue" = true ]; then
    echo "  issue: --no-issue"
  fi
  echo "  push: git push -u origin HEAD"
  echo "  create: gh pr create --base main --head $branch --title '<title>' --body-file <body>$([ "$draft" = true ] && echo ' --draft')"
  echo "  wait: $([ "$wait_mode" = true ] && echo "全绿后入队并守候 ${wait_timeout}s" || echo '跳过')"
  exit 0
fi

# ---------- push / create ----------

git push -u origin HEAD || die 14 "git push 失败：先处理分支状态（脚本不 force push）"

if [ -z "$pr" ]; then
  create_args=(--base main --head "$branch" --title "$title" --body-file "$normalized_body")
  [ "$draft" = false ] || create_args+=(--draft)
  url=$(gh pr create "${create_args[@]}") || die 15 "gh pr create 失败"
  pr=${url##*/}
  created=true
fi
case "$pr" in
  '' | *[!0-9]*) die 15 "无法解析 PR 编号: ${url:-<空>}" ;;
esac

if [ "$json" = true ]; then
  printf '{"number":%s,"url":"%s","created":%s,"draft":%s}\n' \
    "$pr" "$url" "$created" "$draft"
else
  echo "pr=$pr url=$url created=$created"
fi

if [ "$wait_mode" = true ]; then
  echo "pr.sh: 守候 PR #$pr（${wait_timeout}s，退出码见 merge-queue.sh）" >&2
  "$merge_queue" wait "$pr" "$wait_timeout"
fi

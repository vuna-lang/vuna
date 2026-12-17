#!/usr/bin/env bash
# 开 PR 并守候到终态的统一入口。
#
# 用法:
#   scripts/github/pr.sh open [选项]
#   scripts/github/pr.sh wait [<pr|branch>] [timeout] [interval]
#   scripts/github/pr.sh status [branch]
#
# open 依次做：前置校验 -> push -> gh pr create -> arm -> 守候。
# 工具链预热与二进制缓存只由 CI 的 plan job 负责（`_verify.yml`），本机不建也不推。
# 守候默认阻塞到合并或需要人工处理的状态；交互时用 --no-wait。
# wait / status 直接转给 merge-queue.sh：队列状态与退出码只有那一个实现。
#
# open 自己的失败码（10-17），守候沿用 merge-queue.sh 的 0-8/124：
#   10 不在副 worktree / 在 main / detached HEAD
#   11 工作区不干净
#   12 有 merge commit 或 WIP/fixup!/squash! 提交
#   13 相对 origin/main 没有提交
#   14 push 失败
#   15 创建 PR 失败
#   16 main 红灯（main-red issue 开放）
#   17 标题或正文不符合规范
set -euo pipefail

ROOT=$(CDPATH='' cd -- "$(dirname -- "$0")/../.." && pwd)
merge_queue="$ROOT/scripts/github/merge-queue.sh"

usage() {
  cat <<'EOF'
usage: pr.sh <command> [args]

  open [--title T] [--body-file F | --body TEXT]
       [--issue N | --no-issue] [--draft] [--no-arm]
       [--no-wait] [--wait-timeout S] [--allow-main-red]
       [--dry-run] [--json] [--no-fetch]
                             校验 -> push -> 建 PR -> arm -> 守候（默认阻塞）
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
issue=""
no_issue=false
draft=false
arm=1
wait_mode=true
wait_timeout=1800
allow_main_red=false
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
    --no-arm)
      arm=0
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
    --allow-main-red)
      allow_main_red=true
      shift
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
[ -z "$issue" ] || require_number "$issue"
[ -z "$body_file" ] || [ -z "$body" ] || die 2 "--body-file 与 --body 只能给一个"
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
  main | master) die 10 "当前在 $branch：改动只能在副 worktree 的分支上" ;;
esac

git_dir=$(cd "$(git rev-parse --git-dir)" && pwd -P)
common_dir=$(cd "$(git rev-parse --git-common-dir)" && pwd -P)
[ "$git_dir" != "$common_dir" ] || die 10 "当前是主 worktree：请在副 worktree 里开 PR"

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

link=$(grep -oE '(Closes|Refs) #[0-9]+' "$body_path" | head -n 1 || true)
if [ -n "$issue" ]; then
  [ "$no_issue" = false ] || die 17 "--issue 与 --no-issue 不能同时给"
  if [ -n "$link" ]; then
    case "$link" in
      *" #$issue") ;;
      *) die 17 "正文里的 $link 与 --issue $issue 不一致" ;;
    esac
  else
    ensure_tmp
    new_body="$tmp_dir/body.with-issue.md"
    {
      printf 'Closes #%s\n\n' "$issue"
      cat "$body_path"
    } >"$new_body"
    body_path="$new_body"
  fi
elif [ -n "$link" ]; then
  [ "$no_issue" = false ] || die 17 "正文已有 $link，不能同时给 --no-issue"
else
  [ "$no_issue" = true ] || die 17 "正文缺少 Closes #N / Refs #N：PR-only 改动加 --no-issue"
fi

if [ "$dry_run" = false ] && [ "$allow_main_red" = false ]; then
  red=$(gh issue list --label main-red --state open --json number --jq 'length' 2>/dev/null || echo unknown)
  case "$red" in
    '' | *[!0-9]*) echo "pr.sh: 无法检查 main-red issue，继续" >&2 ;;
    0) ;;
    *) die 16 "main 红灯（main-red issue 开放）：先按 workflow.md §8 处理，或用 --allow-main-red" ;;
  esac
fi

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
  echo "  labels: $([ "$no_issue" = true ] && echo no-issue || echo '-')"
  echo "  push: git push -u origin HEAD"
  echo "  create: gh pr create --base main --head $branch --title '<title>' --body-file <body>$([ "$draft" = true ] && echo ' --draft')"
  echo "  arm: 非 draft 时 scripts/github/merge-queue.sh arm <pr>"
  echo "  wait: $([ "$wait_mode" = true ] && echo "${wait_timeout}s" || echo '跳过')"
  exit 0
fi

# ---------- push / create / arm ----------

git push -u origin HEAD || die 14 "git push 失败：先处理分支状态（脚本不 force push）"

if [ -z "$pr" ]; then
  create_args=(--base main --head "$branch" --title "$title" --body-file "$body_path")
  [ "$draft" = false ] || create_args+=(--draft)
  url=$(gh pr create "${create_args[@]}") || die 15 "gh pr create 失败"
  pr=${url##*/}
  created=true
fi
case "$pr" in
  '' | *[!0-9]*) die 15 "无法解析 PR 编号: ${url:-<空>}" ;;
esac

if [ "$no_issue" = true ]; then
  gh pr edit "$pr" --add-label no-issue >/dev/null 2>&1 ||
    echo "pr.sh: 添加 no-issue 标签失败，请手动添加" >&2
fi

armed=false
if [ "$draft" = false ] && [ "${arm:-1}" = 1 ]; then
  case "$branch" in
    release/*)
      echo "pr.sh: release 分支由 please.sh 显式入队，跳过 arm" >&2
      ;;
    *)
      if "$merge_queue" arm "$pr"; then
        armed=true
      else
        echo "pr.sh: arm 失败，automerge.yml 会重试" >&2
      fi
      ;;
  esac
fi

if [ "$json" = true ]; then
  printf '{"number":%s,"url":"%s","created":%s,"armed":%s,"draft":%s}\n' \
    "$pr" "$url" "$created" "$armed" "$draft"
else
  echo "pr=#$pr url=$url created=$created armed=$armed"
fi

if [ "$wait_mode" = true ]; then
  echo "pr.sh: 守候 PR #$pr（${wait_timeout}s，退出码见 merge-queue.sh）" >&2
  "$merge_queue" wait "$pr" "$wait_timeout"
fi

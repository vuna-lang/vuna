#!/bin/sh
# 用固定 marker 创建或更新 PR 评论（GitHub Actions 同仓 PR 使用）。
# 用法：PR_NUMBER=123 GH_TOKEN=... sh scripts/ci/upsert-pr-comment.sh MARKER BODY_FILE
set -eu

marker=${1:?usage: upsert-pr-comment.sh MARKER BODY_FILE}
body_file=${2:?usage: upsert-pr-comment.sh MARKER BODY_FILE}
: "${PR_NUMBER:?PR_NUMBER is required}"
: "${GH_TOKEN:?GH_TOKEN is required}"
: "${GITHUB_REPOSITORY:?GITHUB_REPOSITORY is required}"
[ -f "$body_file" ] || {
  echo "upsert-pr-comment: missing body file: $body_file" >&2
  exit 2
}

id=$(gh api --paginate "repos/$GITHUB_REPOSITORY/issues/$PR_NUMBER/comments" \
  --jq ".[] | select(.body | contains(\"$marker\")) | .id" | tail -n 1 || true)
payload=$(mktemp "${TMPDIR:-/tmp}/pr-comment.XXXXXX")
trap 'rm -f "$payload"' EXIT HUP INT TERM
jq -n --rawfile body "$body_file" '{body: $body}' >"$payload"
if [ -n "$id" ]; then
  gh api -X PATCH "repos/$GITHUB_REPOSITORY/issues/comments/$id" --input "$payload" >/dev/null
else
  gh api -X POST "repos/$GITHUB_REPOSITORY/issues/$PR_NUMBER/comments" --input "$payload" >/dev/null
fi

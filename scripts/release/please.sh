#!/bin/sh
# 版本发布的第一步：生成 **bump PR**（只改 `vuna.toml` 的 workspace 版本）。
#
# 用法（在副 worktree 内、工作树干净）:
#   scripts/release/please.sh <version> [--arm]
#
# 做的事：切 `release/<version>` → 改 workspace 版本 → 跑发布门禁（序列 / 正式版 TODO /
# CHANGELOG / BOOTSTRAP-TODO）→ 把这一版的发布说明写进 PR 正文（正式版取 `CHANGELOG.md` 段落，预览版取
# `git log`）→ 提交 → 用 `pr.sh open` 开 PR。
#
# 合并之后 `.github/workflows/release.yml` 在**这个合并提交**上构建全部产物、打 tag、发布
# Release，然后自动开一个只改 `bootstrap.lock` 的 PR 把锚点指到这一版。构建失败只浪费一个
# 版本号：修好后重新 bump 即可。
#
# 正式版要求 `CHANGELOG.md` 已有 `## [<version>]` 段；预览版不需要（notes 由 git log 生成）。
set -eu

root=$(git rev-parse --show-toplevel)
cd "$root"

usage() {
  sed -n '2,18p' "$0" | sed 's/^# \{0,1\}//'
}

case "${1:-}" in
  -h | --help)
    usage
    exit 0
    ;;
  '')
    usage >&2
    exit 2
    ;;
esac
version=$1
shift

wait_args="--no-wait"
arm=0
for arg in "$@"; do
  case "$arg" in
    --arm) arm=1 ;;
    --wait) wait_args="" ;;
    -h | --help)
      usage
      exit 0
      ;;
    *)
      echo "please: 未知参数 $arg" >&2
      exit 2
      ;;
  esac
done

say() { printf 'please: %s\n' "$*" >&2; }

if [ -n "$(git status --porcelain)" ]; then
  say "工作树不干净；先提交或清理"
  exit 1
fi

git fetch origin --quiet
prev_branch=$(git rev-parse --abbrev-ref HEAD)
branch="release/$version"

git switch -c "$branch" origin/main

abort() {
  say "$*；切回 $prev_branch"
  git switch "$prev_branch" >/dev/null
  git branch -D "$branch" >/dev/null 2>&1 || true
  exit 1
}

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

say "把 vuna.toml 的 workspace 版本改为 $version"
sed -i "s/^version = .*/version = \"$version\"/" vuna.toml
if ! grep -qx "version = \"$version\"" vuna.toml; then
  abort "vuna.toml 的版本行没改成功"
fi

say "发布门禁（序列 / 正式版 TODO / CHANGELOG / BOOTSTRAP-TODO）"
set --
for tag in $(git tag -l 'v[0-9]*'); do set -- "$@" --tag "$tag"; done
gate_status=0
nix run .#vuna-release -- check --release "$version" "$@" >"$tmp/gate" 2>&1 || gate_status=$?
case "$gate_status" in
  0) say "发布门禁通过" ;;
  *)
    if grep -qE '必须严格大于|已经发布过' "$tmp/gate"; then
      cat "$tmp/gate" >&2
      abort "版本不在发布序列上"
    fi
    say "发布门禁未通过（在本 PR 内补齐后再合）："
    sed 's/^/  /' "$tmp/gate" >&2
    ;;
esac

say "发布计划预览（release profile）"
plan_status=0
nix run .#vuna-dev -- verify plan --profile release >"$tmp/plan" 2>"$tmp/plan.err" || plan_status=$?
if [ "$plan_status" -eq 0 ]; then
  say "发布计划：$(grep -c '^check:' "$tmp/plan" || true) 项，$(grep -c '^omitted:' "$tmp/plan" || true) 条挂起"
else
  cat "$tmp/plan.err" >&2
  printf '（计划生成失败；发布 job 会在 tag 前重新计算）\n' >"$tmp/plan"
  say "发布计划生成失败（不影响 bump，release.yml 会在 tag 前重算）"
fi

say "生成发布说明（正式版取 CHANGELOG 段落，预览版取 git log）"
notes_status=0
sh scripts/release/notes.sh "$version" "$tmp/notes" 2>"$tmp/notes.err" || notes_status=$?
case "$notes_status" in
  0) ;;
  *)
    cat "$tmp/notes.err" >&2
    abort "发布说明生成失败（正式版需要 CHANGELOG.md 的 \`## [$version]\` 段落）"
    ;;
esac

say "提交 bump"
git add vuna.toml
git commit -q -m "chore(release): $version"
git push -q origin "$branch"

{
  echo "## 发布 $version"
  echo
  echo "由 \`scripts/release/please.sh\` 生成：只把 \`vuna.toml\` 的 workspace 版本 bump 到 \`$version\`。"
  echo
  echo "合并之后 \`release.yml\` 会在**这个合并提交**上构建全部产物、打 tag \`v$version\`、发布"
  echo "Release，然后把只改 \`bootstrap.lock\` 的提交直推 main（锚点指到这一版）。"
  echo
  echo "## 发布说明（审核重点）"
  echo
  cat "$tmp/notes"
  echo
  echo "## 发布门禁"
  echo
  echo '```text'
  cat "$tmp/gate"
  echo '```'
  echo
  echo "## 发布计划（release profile）"
  echo
  echo 'release.yml 在 tag 之前用这份计划跑全量门禁；omitted 是显式挂起（带 issue）。'
  echo
  echo '```text'
  cat "$tmp/plan"
  echo '```'
} >"$tmp/body"

say "开 PR"
if [ "$arm" = 1 ]; then
  scripts/github/pr.sh open --body-file "$tmp/body" --no-issue $wait_args
else
  # bump PR 默认不 arm：发布说明与版本号需要人审后再合。
  scripts/github/pr.sh open --body-file "$tmp/body" --no-issue --no-arm $wait_args
fi

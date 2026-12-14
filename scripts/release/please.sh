#!/bin/sh
# 版本发布 PR 生成器。
#
# 用法（在副 worktree 内、工作树干净）:
#   scripts/release/please.sh <version> [--no-pin] [--wait]
#
# 做的事：切 `release/<version>` 分支 → 改 `vuna.toml` 的 `[workspace] version` →
# 把 `bootstrap.lock` 指到最近一个已发布的自举产物（默认；需要 gh 认证）→ 跑发布门禁
# （失败只报告，留给你在同一个 PR 里补齐 TODO / CHANGELOG）→ 提交 → 用 `pr.sh open` 开 PR
# （默认不守候）。
#
# 正式版要求 `CHANGELOG.md` 已有 `## [<version>]` 段；预览版不需要（notes 由 git log 生成）。
set -eu

root=$(git rev-parse --show-toplevel)
cd "$root"

usage() {
  sed -n '2,12p' "$0" | sed 's/^# \{0,1\}//'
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

pin=1
pin_committed=0
wait_args="--no-wait"
for arg in "$@"; do
  case "$arg" in
    --no-pin) pin=0 ;;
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

git fetch origin >/dev/null
prev_branch=$(git rev-parse --abbrev-ref HEAD)
branch="release/$version"

git switch -c "$branch" origin/main

abort() {
  say "$*；切回 $prev_branch"
  git switch "$prev_branch" >/dev/null
  git branch -D "$branch" >/dev/null 2>&1 || true
  exit 1
}

say "把 vuna.toml 的 workspace 版本改为 $version"
sed -i "s/^version = .*/version = \"$version\"/" vuna.toml
if ! grep -qx "version = \"$version\"" vuna.toml; then
  abort "vuna.toml 的版本行没改成功"
fi

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

say "发布门禁（序列 / TODO / CHANGELOG / BOOTSTRAP-TODO）"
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

say "提交版本 bump"
git add vuna.toml
git commit -q -m "chore(release): $version"

if [ "$pin" = 1 ]; then
  say "把 bootstrap.lock 指到最近一个已发布的自举产物"
  scripts/release/pin-bootstrap.sh >"$tmp/pin" 2>&1 || {
    cat "$tmp/pin" >&2
    abort "pin 自举锚点失败（没有可用的发布产物时用 --no-pin）"
  }
  sed 's/^/  /' "$tmp/pin" >&2
  git add bootstrap.lock
  # 锚点已经指向上一版时（连着两个发布 PR）不产生空提交。
  if git diff --cached --quiet; then
    say "bootstrap.lock 没变（已指向上一版），跳过 chore(bootstrap) 提交"
    pin_committed=0
  else
    git commit -q -m "chore(bootstrap): 锚点指向上一版发布产物"
    pin_committed=1
  fi
fi

{
  echo "## 发布 $version"
  echo
  echo "由 \`scripts/release/please.sh\` 生成：\`vuna.toml\` 的 workspace 版本 bump 到 \`$version\`"
  if [ "$pin" = 1 ] && [ "$pin_committed" = 1 ]; then
    echo "+ \`chore(bootstrap)\`：\`bootstrap.lock\` 指向上一版的发布产物。"
  else
    echo "（\`bootstrap.lock\` 未动）。"
  fi
  echo
  echo '```text'
  cat "$tmp/gate"
  echo '```'
  echo
  echo "合并后 \`.github/workflows/release.yml\` 会打 tag \`v$version\`、跑自举链并发布本版产物。"
} >"$tmp/body"

say "开 PR"
scripts/github/pr.sh open --body-file "$tmp/body" --no-issue $wait_args

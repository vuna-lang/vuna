#!/bin/sh
# 版本发布 PR 生成器。
#
# 用法（在副 worktree 内、工作树干净）:
#   scripts/release/please.sh <version> [--wait]
#
# 做的事：切 `release/<version>` 分支 → 放一个空提交占位 → 推分支 → 用 `pr.sh open` 开 PR
# （默认不守候）。**版本号、锚点与产物由 PR 的 CI 负责**（`.github/workflows/release-prep.yml`）：
# 它在分支上把这一版的 bundle / 自举产物全部构建出来、上传到自举产物库，然后把
# `vuna.toml` 与 `bootstrap.lock` 写成同一个版本提交回 PR 分支。
#
# 合并之后 `.github/workflows/release.yml` 只打 tag 并把同一批字节转正，不再重建。
#
# 正式版要求 `CHANGELOG.md` 已有 `## [<version>]` 段；预览版不需要（notes 由 git log 生成）。
set -eu

root=$(git rev-parse --show-toplevel)
cd "$root"

usage() {
  sed -n '2,13p' "$0" | sed 's/^# \{0,1\}//'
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
for arg in "$@"; do
  case "$arg" in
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

# 预检：版本必须在发布序列上（严格大于所有已发布版本），TODO / CHANGELOG / BOOTSTRAP-TODO
# 也在这里先过一遍。真正的产物构建与门禁在 PR 的 CI 里再跑一次。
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

say "推送占位提交（CI 会把版本与锚点 amend 进这个提交）"
git commit -q --allow-empty -m "chore(release): $version"
git push -q origin "$branch"

{
  echo "## 发布 $version"
  echo
  echo "由 \`scripts/release/please.sh\` 生成。**版本号与锚点由 CI 写**（\`release-prep\`）："
  echo
  echo "1. 在本分支上跑发布门禁，构建 bundle、自举链与 \`vunac-$version\`，上传到\`bootstrap\` 产物库；"
  echo "2. 把 \`vuna.toml\` 与 \`bootstrap.lock\` 都指向 \`$version\`，amend 进这个提交并推回分支；"
  echo "3. 补跑一次全量 \`verify\`（新 head 的 required check）。"
  echo
  echo "合并后 \`release.yml\` 只打 tag \`v$version\` 并用同一批字节建 Release，不重建。"
  echo
  echo "PR 以 draft 打开：\`release-prep\` 写完版本/锚点、补跑 verify 后会自动转 ready 并 arm。"
  echo
  echo "预检输出："
  echo
  echo '```text'
  cat "$tmp/gate"
  echo '```'
} >"$tmp/body"

say "开 PR（draft：CI 完成后由 release-prep 转 ready 并 arm）"
scripts/github/pr.sh open --body-file "$tmp/body" --no-issue --draft $wait_args

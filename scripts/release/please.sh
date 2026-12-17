#!/bin/sh
# 版本发布的第一步：生成 **bump PR**（只改 `vuna.toml` 的 workspace 版本）。
#
# 用法（在副 worktree 内、工作树干净）:
#   scripts/release/please.sh <version> [--no-merge]
#
# 做的事：切 `release/<version>` → 改 workspace 版本 → 把这一版的发布说明写进 PR 正文（正式版取
# `CHANGELOG.md` 段落，预览版取 `git log`）→ 提交 → 用 `pr.sh open` 开 PR → 等 `verify / gate` 绿 →
# **直接 rebase 合并**（`--admin` 绕过合并队列：bump 必须在同一 base 上合并，否则 release 的 proof 对不上）。
# `release/*` 不参与 automerge / merge-queue sweep（`.github/workflows/automerge.yml`、
# `scripts/github/merge-queue.sh sweep`），合并前仍会兜底 dequeue 一次。
#
# bump PR 的门禁是 `bump` profile：构建这一版的 stage2（与 stage3 逐字节相同）并在它上面跑全部
# 登记项，通过后留下 `proof-<tree>`。版本门禁（序列 / 正式版 TODO / CHANGELOG / BOOTSTRAP-TODO）
# 也是登记项之一，用严格口径（`VUNA_RELEASE_STRICT=1`）：脚本不在这里预跑，失败在门禁结果里报出。
# 合并之后 `.github/workflows/release.yml` 只校验 proof、组装产物、打 tag、发布 Release，然后把只改
# `bootstrap.lock` 的提交直推 main，把锚点指到这一版。门禁没过就不要合；失败只浪费一个版本号，修好
# 后重新整理 PR 即可。
#
# 正式版要求 `CHANGELOG.md` 已有 `## [<version>]` 段；预览版不需要（notes 由 git log 生成）。
set -eu

root=$(git rev-parse --show-toplevel)
cd "$root"

usage() {
  sed -n '2,20p' "$0" | sed 's/^# \{0,1\}//'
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

merge=1
for arg in "$@"; do
  case "$arg" in
    --no-merge) merge=0 ;;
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
base_main=$(git rev-parse origin/main)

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
} >"$tmp/body"

say "开 PR"
scripts/github/pr.sh open --body-file "$tmp/body" --no-issue --no-arm --no-wait

if [ "$merge" = 0 ]; then
  say "已开 PR（--no-merge：门禁绿后手动 rebase 合并）"
  exit 0
fi

pr=$(gh pr view "$branch" --json number --jq .number)
say "等 bump 门禁（verify / gate，PR #$pr）"

# 仓库的 required check 在 repository ruleset 里；gh 的 `--required` 只读分支保护、读不到
# ruleset 的 `verify / gate`，所以这里按名字显式等它。`verify / gate` 要等 plan / run 结束才
# 出现，缺它是正常的，只看「一个 check 都没有」判断 verify.yml 没触发。
gate_name="verify / gate"
gate_state() {
  gh pr checks "$pr" --json name,state \
    --jq "[.[] | select(.name == \"$gate_name\")][0].state // \"\"" 2>/dev/null || true
}
any_checks() {
  gh pr checks "$pr" --json name --jq 'length' 2>/dev/null || echo 0
}
registered_deadline=$(( $(date +%s) + 300 ))
gate_deadline=$(( $(date +%s) + ${VUNA_RELEASE_GATE_TIMEOUT:-5400} ))
last_state=""
while :; do
  state=$(gate_state)
  if [ "$state" != "$last_state" ]; then
    say "  ${gate_name}: ${state:-未注册}"
    last_state=$state
  fi
  case "$state" in
    SUCCESS) break ;;
    FAILURE | CANCELLED | TIMED_OUT | ACTION_REQUIRED | SKIPPED | STALE)
      say "bump 门禁未通过（${gate_name}: ${state}）；修好后重新运行本脚本（不要合入现在的 PR）"
      gh pr checks "$pr" --json name,state \
        --jq '.[] | select(.state != "SUCCESS") | "  \(.state)\t\(.name)"' 2>/dev/null || true
      exit 1
      ;;
  esac
  if [ "$(any_checks)" = "0" ] && [ "$(date +%s)" -ge "$registered_deadline" ]; then
    say "PR #$pr 五分钟内没有注册任何门禁；检查 verify.yml 是否触发"
    exit 1
  fi
  if [ "$(date +%s)" -ge "$gate_deadline" ]; then
    say "等 bump 门禁超时（${gate_name}: ${state:-未注册}）；可用 VUNA_RELEASE_GATE_TIMEOUT 调大"
    exit 1
  fi
  sleep 20
done

say "门禁绿，直接 rebase 合并（绕过合并队列）"
git fetch origin --quiet
if [ "$(git rev-parse origin/main)" != "$base_main" ]; then
  say "main 已前进（$base_main → $(git rev-parse --short origin/main)）：合并后的 tree 会变，proof 对不上；先 rebase bump 分支再重跑门禁"
  exit 1
fi
# automerge / merge-queue sweep 可能已经把 PR arm 或送进队列（入队的 PR 不能 `--admin`
# 直合）。`release/*` 现在被两者跳过，这里只是兜底。
sh scripts/github/merge-queue.sh dequeue "$pr" 2>/dev/null || true
gh pr merge "$pr" --disable-auto >/dev/null 2>&1 || true
gh pr merge "$pr" --rebase --admin
merged_state=$(gh pr view "$pr" --json state --jq .state)
if [ "$merged_state" != "MERGED" ]; then
  say "合并后状态是 $merged_state（不是 MERGED）；请人工确认 PR #$pr"
  exit 1
fi
# proof 认的是 bump 提交的 git tree；合并后的提交必须同树，否则 release.yml 的 preflight
# 会在打 tag 前失败（这里提前给出更直接的原因）。
merged_oid=$(gh pr view "$pr" --json mergeCommit --jq .mergeCommit.oid)
git fetch origin --quiet
if ! git rev-parse --verify --quiet "${merged_oid}^{commit}" >/dev/null; then
  git fetch origin --quiet "$merged_oid" 2>/dev/null || true
fi
merged_tree=$(git rev-parse --verify --quiet "${merged_oid}^{tree}" || true)
bump_tree=$(git rev-parse HEAD^{tree})
if [ "$merged_tree" != "$bump_tree" ]; then
  say "合并提交 ${merged_oid} 的 tree（${merged_tree:-未知}）与 bump 提交（${bump_tree}）不同：proof 会失配"
  exit 1
fi
say "已合并：${merged_oid}（tree=${merged_tree}）"

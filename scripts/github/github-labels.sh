#!/usr/bin/env bash
# 仓库标签同步与清理。
#
# 用法:
#   scripts/github/github-labels.sh [--sync] [--prune] [--dry-run]
#                              [--repo OWNER/REPO] [--file PATH]
#
#   --sync     按 .github/labels.yml 创建/更新标签（默认）
#   --prune    删除 labels.yml 里没有的标签（危险，需显式开启）
#   --dry-run  只打印将执行的命令
set -euo pipefail

usage() {
  sed -n '2,10p' "$0" | sed 's/^# \{0,1\}//'
}

repo=""
file=""
prune=0
dry_run=0

ROOT=$(CDPATH='' cd -- "$(dirname -- "$0")/../.." && pwd)
file="$ROOT/.github/labels.yml"

while [ $# -gt 0 ]; do
  case "$1" in
    --sync) ;;
    --prune) prune=1 ;;
    --dry-run) dry_run=1 ;;
    --repo)
      repo="${2:?--repo 需要 OWNER/REPO}"
      shift
      ;;
    --file)
      file="${2:?--file 需要路径}"
      shift
      ;;
    -h | --help)
      usage
      exit 0
      ;;
    *)
      echo "github-labels: 未知参数 $1" >&2
      usage >&2
      exit 2
      ;;
  esac
  shift
done

command -v gh >/dev/null 2>&1 || {
  echo "github-labels: 需要 gh" >&2
  exit 1
}
command -v python3 >/dev/null 2>&1 || {
  echo "github-labels: 需要 python3" >&2
  exit 1
}
gh auth status >/dev/null 2>&1 || {
  echo "github-labels: gh 未登录" >&2
  exit 1
}

if [ -z "$repo" ]; then
  repo=$(gh repo view --json nameWithOwner --jq .nameWithOwner)
fi

run() {
  if [ "$dry_run" -eq 1 ]; then
    printf 'would run:'
    printf ' %q' "$@"
    printf '\n'
  else
    "$@"
  fi
}

# labels.yml 的固定形状解析：只认 `- name:` / `color:` / `description:`。
# 输出 TSV，交给下面的 while read 使用。
read_labels() {
  python3 - "$file" <<'PY'
import json
import re
import sys

path = sys.argv[1]
items = []
current = None
with open(path, encoding="utf-8") as fh:
    for raw in fh:
        line = raw.rstrip("\n")
        m = re.match(r'\s*-\s*name:\s*"?(.*?)"?\s*$', line)
        if m:
            if current is not None:
                items.append(current)
            current = {"name": m.group(1)}
            continue
        if current is None:
            continue
        m = re.match(r'\s*color:\s*"?(.*?)"?\s*$', line)
        if m:
            current["color"] = m.group(1)
            continue
        m = re.match(r'\s*description:\s*"?(.*?)"?\s*$', line)
        if m:
            current["description"] = m.group(1)
            continue
if current is not None:
    items.append(current)

for item in items:
    for key in ("name", "color", "description"):
        if not item.get(key):
            sys.exit(f"labels.yml: 条目缺少 {key}: {json.dumps(item, ensure_ascii=False)}")
    print(f'{item["name"]}\t{item["color"]}\t{item["description"]}')
PY
}

sync_labels() {
  echo "github-labels: sync $file -> $repo" >&2
  while IFS=$'\t' read -r name color description; do
    [ -n "$name" ] || continue
    run gh label create "$name" \
      --repo "$repo" \
      --color "$color" \
      --description "$description" \
      --force
  done < <(read_labels)
}

existing_labels() {
  gh label list --repo "$repo" --limit 200 --json name --jq '.[].name'
}

prune_labels() {
  local keep
  keep=$(read_labels | cut -f1 | sort)
  echo "github-labels: prune labels not in $file" >&2
  while IFS= read -r name; do
    [ -n "$name" ] || continue
    if ! printf '%s\n' "$keep" | grep -Fqx "$name"; then
      run gh label delete "$name" --repo "$repo" --yes
    fi
  done < <(existing_labels)
}

sync_labels

if [ "$prune" -eq 1 ]; then
  prune_labels
fi

#!/usr/bin/env bash
# 原生 Package issue 字段的声明式维护（需要 admin:org）。
#
# options 是 vuna.toml [workspace].members 的包名：字段缺失时创建为 multi_select，
# 已存在时把 options 对齐到成员列表（同名 option 保留 id、描述与颜色）。token 缺
# admin:org 时由 gh 直接返回 403/404。
#
# 用法:
#   scripts/github/issue-fields.sh [--sync] [--dry-run] [--repo OWNER/REPO]
#
#   --sync     创建或对齐 Package 字段（默认）
#   --dry-run  只打印将执行的写请求（查询字段仍会读取）
set -euo pipefail

usage() {
  sed -n '2,12p' "$0" | sed 's/^# \{0,1\}//'
}

repo=""
dry_run=0

ROOT=$(CDPATH='' cd -- "$(dirname -- "$0")/../.." && pwd)

while [ $# -gt 0 ]; do
  case "$1" in
    --sync) ;;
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
      echo "issue-fields: 未知参数 $1" >&2
      usage >&2
      exit 2
      ;;
  esac
  shift
done

command -v gh >/dev/null 2>&1 || {
  echo "issue-fields: 需要 gh" >&2
  exit 1
}
command -v jq >/dev/null 2>&1 || {
  echo "issue-fields: 需要 jq" >&2
  exit 1
}
gh auth status >/dev/null 2>&1 || {
  echo "issue-fields: gh 未登录" >&2
  exit 1
}

if [ -z "$repo" ]; then
  repo=$(gh repo view --json nameWithOwner --jq .nameWithOwner)
fi
owner=${repo%%/*}

run() {
  if [ "$dry_run" -eq 1 ]; then
    printf 'would run:'
    printf ' %q' "$@"
    printf '\n'
  else
    "$@" >/dev/null
  fi
}

# 成员包名：`packages/<region>/<pkg>` 取 `<pkg>`，排序去重。
read_members() {
  sed -n '/^\[workspace\]/,/^\[/p' "$ROOT/vuna.toml" |
    tr ',' '\n' |
    sed -n 's|.*"packages/[^"/]*/\([^"/]*\)".*|\1|p' |
    sort -u
}

# options 数组：成员顺序即 priority 顺序；已存在的 option 保留 id / 描述 / 颜色 / 优先级，
# 新增的接在现有最大 priority 之后。
build_options() {
  local members=$1 existing=$2
  local members_json
  members_json=$(printf '%s\n' "$members" | jq -R . | jq -s -c .)
  jq -n --argjson members "$members_json" --argjson existing "$existing" '
    ($existing | map(select(.name as $n | $members | index($n)) | .priority // 0) | max // 0) as $max
    | reduce $members[] as $name (
        {next: ($max + 1), out: []};
        (first($existing[]? | select(.name == $name)) // {}) as $old
        | .out += [({
            name: $name,
            description: ($old.description // "workspace 成员包 \($name)"),
            color: ($old.color // "blue"),
            priority: ($old.priority // .next)
          } + (if $old.id then {id: $old.id} else {} end))]
        | (if $old.priority then . else .next += 1 end)
      )
    | .out'
}

tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT

members=$(read_members)
[ -n "$members" ] || {
  echo "issue-fields: vuna.toml 没有 [workspace].members" >&2
  exit 1
}

field=$(gh api "orgs/$owner/issue-fields" --jq '.[] | select(.name == "Package")')
field_id=$(jq -r '.id // ""' <<<"${field:-null}")
existing=$(jq -c '.options // []' <<<"${field:-null}")

options=$(build_options "$members" "$existing")

if [ -z "$field_id" ]; then
  jq -n --argjson options "$options" '{
    name: "Package",
    description: "issue 归属的 workspace 包（vuna.toml [workspace].members）",
    data_type: "multi_select",
    visibility: "all",
    options: $options
  }' >"$tmp"
  echo "issue-fields: create Package（$(printf '%s\n' "$members" | wc -l) 个 option）" >&2
  run gh api -X POST "orgs/$owner/issue-fields" --input "$tmp"
else
  jq -n --argjson options "$options" '{options: $options}' >"$tmp"
  echo "issue-fields: sync Package $field_id 的 options（$(printf '%s\n' "$members" | wc -l) 个）" >&2
  added=$(comm -23 <(printf '%s\n' "$members") \
    <(jq -r '.options[]?.name' <<<"$field" | sort))
  removed=$(comm -13 <(printf '%s\n' "$members") \
    <(jq -r '.options[]?.name' <<<"$field" | sort))
  if [ -n "$added" ]; then
    echo "issue-fields: 新增 $(printf '%s' "$added" | paste -sd, -)" >&2
  fi
  if [ -n "$removed" ]; then
    echo "issue-fields: 移除 $(printf '%s' "$removed" | paste -sd, -)" >&2
  fi
  run gh api -X PATCH "orgs/$owner/issue-fields/$field_id" --input "$tmp"
fi

if [ "$dry_run" -eq 1 ]; then
  echo "would send: $(cat "$tmp")"
fi

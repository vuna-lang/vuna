#!/bin/sh
# 生成发布说明（PR 里与 Release 里用同一份实现）。
#
# 用法: scripts/release/notes.sh <version> [<output>]
#
# 正式版（不含 `-`）：取 `CHANGELOG.md` 里 `## [<version>]` 段落；段落必须存在且非空。
# 预览版：取上一个 `v[0-9]*` tag 起的 `git log`（首个发布时取最近 100 条，GitHub 的说明
# 上限 125 KB）。
set -eu

version=${1:?usage: notes.sh <version> [<output>]}
out=${2:-/dev/stdout}
root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
cd "$root"

case "$version" in
  *-*)
    prev=$(git describe --tags --abbrev=0 --match 'v[0-9]*' 2>/dev/null || true)
    if [ -n "$prev" ]; then
      git log --no-merges --pretty='- %s' -n 100 "$prev"..HEAD >"$out"
    else
      git log --no-merges --pretty='- %s' -n 100 >"$out"
    fi
    ;;
  *)
    awk -v v="$version" 'index($0, "## [" v "]") == 1 { f = 1; next } f && /^## \[/ { exit } f' \
      CHANGELOG.md >"$out"
    if [ ! -s "$out" ]; then
      echo "notes: CHANGELOG.md 缺少 \`## [$version]\` 段落（正式版必须成段）" >&2
      exit 1
    fi
    ;;
esac

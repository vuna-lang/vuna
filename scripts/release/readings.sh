#!/bin/sh
# 读数资产的定位与抓取：回归对比只和「上一版发布」比，所以消费方需要的是
# 「最近一个带某个读数的发布」，不是某个固定文件名。
#
# 读数由发布流水线产出并随 Release 一起挂上（immutable release：建 Release 前必须备齐）：
#   readings-<version>-<check>-<file>    如 readings-0.1.0-alpha.5-vuna-perf-programs-programs.json
#
# 用法（仓库根目录）：
#   scripts/release/readings.sh list    [--name NAME]...            每个发布里命中的资产
#   scripts/release/readings.sh latest  --name NAME [--exclude TAG] 打印最近一个带它的 tag
#   scripts/release/readings.sh fetch   --into DIR [--name NAME]... [--tag TAG] [--exclude TAG]
#   scripts/release/readings.sh collect --from DIR --into DIR --version V
#   scripts/release/readings.sh verify  --dir DIR --version V
#
# `--name` 是读数文件名（programs.json / artifacts.json / cost-baseline.jsonl /
# cost-check.json），资产名按后缀 `-<name>` 匹配。`fetch` 逐个名字各自找最近的发布
# （不同读数可以来自不同版本）。
#
# 抓取后按该 Release 的 SHA256SUMS 校验；旧版本没有把读数写进 SHA256SUMS 时只告警。
# `gh` 已认证（CI 用 `GH_TOKEN`）只有 list / latest / fetch 需要。
#
# collect 把门禁上传的读数整理成发布资产。`actions/download-artifact` 去掉了上传路径的
# 公共前缀 `.ci/checks`，文件落在 `<from>/<check>/<file>`；只取这一层，子目录（如 cost
# 自测夹具）不进资产。少于四个读数、或缺少必需读数，都是错误。
# verify 用同一条必需清单校验下载回来的资产。
#
# 口径见 docs/reference/tooling/performance.md「读数与基线」。
set -eu

export LC_ALL=C

NAMES_DEFAULT="programs.json artifacts.json cost-baseline.jsonl cost-check.json"
# 发布前必须备齐的读数；`collect` 与 `verify` 共用这一条清单。
REQUIRED="vuna-perf-programs-programs.json \
vuna-artifacts-artifacts.json \
vuna-cost-regression-cost-baseline.jsonl \
vuna-cost-regression-cost-check.json"

die() {
  printf 'readings: %s\n' "$*" >&2
  exit 1
}

need_gh() {
  command -v gh >/dev/null 2>&1 || die "gh not found（需要读取 Release 资产）"
}

usage() {
  sed -n '8,27p' "$0" | sed 's/^# \{0,1\}//'
}

cmd=${1:-}
if [ $# -gt 0 ]; then shift; fi

NAMES=""
TAG=""
EXCLUDE=""
INTO=""
FROM=""
DIR=""
VERSION=""

while [ $# -gt 0 ]; do
  case $1 in
    --name)
      [ $# -ge 2 ] || die "--name needs a value"
      NAMES="$NAMES $2"
      shift 2
      ;;
    --name=*)
      NAMES="$NAMES ${1#*=}"
      shift
      ;;
    --tag)
      [ $# -ge 2 ] || die "--tag needs a value"
      TAG=$2
      shift 2
      ;;
    --tag=*)
      TAG=${1#*=}
      shift
      ;;
    --exclude)
      [ $# -ge 2 ] || die "--exclude needs a value"
      EXCLUDE=$2
      shift 2
      ;;
    --exclude=*)
      EXCLUDE=${1#*=}
      shift
      ;;
    --into)
      [ $# -ge 2 ] || die "--into needs a value"
      INTO=$2
      shift 2
      ;;
    --into=*)
      INTO=${1#*=}
      shift
      ;;
    --from)
      [ $# -ge 2 ] || die "--from needs a value"
      FROM=$2
      shift 2
      ;;
    --from=*)
      FROM=${1#*=}
      shift
      ;;
    --dir)
      [ $# -ge 2 ] || die "--dir needs a value"
      DIR=$2
      shift 2
      ;;
    --dir=*)
      DIR=${1#*=}
      shift
      ;;
    --version)
      [ $# -ge 2 ] || die "--version needs a value"
      VERSION=$2
      shift 2
      ;;
    --version=*)
      VERSION=${1#*=}
      shift
      ;;
    -h | --help)
      usage
      exit 0
      ;;
    *) die "unknown argument: $1" ;;
  esac
done

[ -n "$NAMES" ] || NAMES=$NAMES_DEFAULT

# 新→旧：gh 的 --json 不带排序保证，这里按 createdAt 显式排序。
release_tags() {
  gh release list --limit 80 --exclude-drafts --json tagName,createdAt \
    --jq 'sort_by(.createdAt) | reverse | .[].tagName' |
    while IFS= read -r _rt; do
      [ -n "$_rt" ] || continue
      [ "$_rt" = "${EXCLUDE:-}" ] && continue
      printf '%s\n' "$_rt"
    done
}

# assets_of TAG → 该发布的资产名，一行一个。
assets_of() {
  gh release view "$1" --json assets --jq '.assets[].name'
}

# match_asset ASSETS NAME → 命中的资产名；多于一个时宁可报错，不静默挑。
match_asset() {
  printf '%s\n' "$1" | while IFS= read -r a; do
    case $a in
      readings-*"-$2") printf '%s\n' "$a" ;;
    esac
  done
}

# find_release NAME → "TAG<TAB>ASSET"（最近的发布）；没有则返回 1。
find_release() {
  _fr_name=$1
  if [ -n "$TAG" ]; then _fr_tags=$TAG; else _fr_tags=$(release_tags); fi
  for _fr_tag in $_fr_tags; do
    _fr_assets=$(assets_of "$_fr_tag") || continue
    _fr_hit=$(match_asset "$_fr_assets" "$_fr_name")
    _fr_n=$(printf '%s\n' "$_fr_hit" | grep -c . || true)
    [ "$_fr_n" -gt 0 ] || continue
    [ "$_fr_n" -eq 1 ] || die "$_fr_tag 有多个资产匹配 -$_fr_name：$(printf '%s' "$_fr_hit" | tr '\n' ' ')"
    printf '%s\t%s\n' "$_fr_tag" "$_fr_hit"
    return 0
  done
  return 1
}

case $cmd in
  list)
    need_gh
    for name in $NAMES; do
      for tag in $(release_tags); do
        assets=$(assets_of "$tag") || continue
        hit=$(match_asset "$assets" "$name")
        [ -n "$hit" ] || continue
        printf '%s\t%s\n' "$tag" "$hit"
      done | head -n 5
    done
    ;;

  latest)
    need_gh
    for name in $NAMES; do
      line=$(find_release "$name") || die "没有发布带 -$name（先行一次带读数的发布）"
      printf '%s\n' "$line" | cut -f1
    done
    ;;

  fetch)
    need_gh
    [ -n "$INTO" ] || die "fetch 需要 --into DIR"
    mkdir -p "$INTO"
    manifest="$INTO/.sources"
    : >"$manifest.tmp"
    fetched=0
    for name in $NAMES; do
      line=$(find_release "$name") || {
        echo "readings: 没有发布带 -$name" >&2
        continue
      }
      tag=$(printf '%s\n' "$line" | cut -f1)
      asset=$(printf '%s\n' "$line" | cut -f2)
      if [ -f "$INTO/$name" ] && awk -v n="$name" -v t="$tag" -v a="$asset" \
        '$1 == n && $2 == t && $3 == a { found = 1 } END { exit !found }' "$manifest" 2>/dev/null; then
        printf '%s %s %s\n' "$name" "$tag" "$asset" >>"$manifest.tmp"
        continue
      fi
      echo "readings: $name ← $tag/$asset" >&2
      gh release download "$tag" --pattern "$asset" --dir "$INTO" --clobber >&2
      cp "$INTO/$asset" "$INTO/$name"
      rm -f "$INTO/$asset"
      printf '%s %s %s\n' "$name" "$tag" "$asset" >>"$manifest.tmp"
      fetched=$((fetched + 1))
    done
    mv "$manifest.tmp" "$manifest"

    # 摘要校验：新版本的 SHA256SUMS 覆盖读数；旧版本只签 tarball，只能告警。
    if [ "$fetched" -gt 0 ]; then
      sums=$(mktemp)
      : >"$sums"
      cut -d' ' -f2 "$manifest" | sort -u | while read -r tag; do
        gh release download "$tag" --pattern SHA256SUMS --output - >>"$sums" 2>/dev/null || true
      done
      while read -r name tag asset; do
        [ -n "$name" ] || continue
        hex=$(awk -v a="$asset" '$2 == a { print $1 }' "$sums" | head -n 1)
        if [ -z "$hex" ]; then
          echo "readings: $tag 的 SHA256SUMS 不含 $asset（旧版本），跳过校验" >&2
          continue
        fi
        # `$name` 是 `$asset` 的字节拷贝（下载后按读数的裸文件名落地），哈希等价。
        actual=$(sha256sum "$INTO/$name" | cut -d' ' -f1)
        [ "$actual" = "$hex" ] || die "$name 摘要不符（$tag/$asset：期望 $hex，实际 $actual）"
      done <"$manifest"
      rm -f "$sums"
    fi
    echo "readings: $INTO（$(wc -l <"$manifest" | tr -d ' ') 项）" >&2
    # 一项都没找到时给调用方一个失败信号（CI 据此把回归对比降级为只报告）。
    [ -s "$manifest" ] || exit 1
    ;;

  collect)
    [ -n "$FROM" ] || die "collect 需要 --from DIR"
    [ -n "$INTO" ] || die "collect 需要 --into DIR"
    [ -n "$VERSION" ] || die "collect 需要 --version V"
    mkdir -p "$INTO"
    # `$FROM/<check>/<file>` 是上传路径去掉公共前缀后的形状；更深的是夹具，不进资产。
    files=$(find "$FROM" -mindepth 2 -maxdepth 2 -type f \
      \( -name '*.json' -o -name '*.jsonl' \) || true)
    found=$(printf '%s\n' "$files" | grep -c . || true)
    if [ "$found" -lt 4 ]; then
      echo "缺少读数（期望 programs / artifacts / cost-baseline / cost-check，实际 $found 个）" >&2
      find "$FROM" -type f >&2 || true
      exit 1
    fi
    # 资产是扁平的：`readings-<version>-<check>-<file>`（目录名同时是 check 名）。
    printf '%s\n' "$files" | while IFS= read -r f; do
      [ -n "$f" ] || continue
      check=$(basename "$(dirname "$f")")
      cp "$f" "$INTO/readings-$VERSION-$check-$(basename "$f")"
    done
    for want in $REQUIRED; do
      test -f "$INTO/readings-$VERSION-$want" || die "缺少读数 $want"
    done
    ls -1 "$INTO/readings-$VERSION-"*
    ;;

  verify)
    [ -n "$DIR" ] || die "verify 需要 --dir DIR"
    [ -n "$VERSION" ] || die "verify 需要 --version V"
    for want in $REQUIRED; do
      test -f "$DIR/readings-$VERSION-$want" || die "缺少读数 readings-$VERSION-$want（$DIR）"
    done
    ;;

  "" | -h | --help)
    usage
    exit 0
    ;;

  *)
    die "unknown command: $cmd"
    ;;
esac

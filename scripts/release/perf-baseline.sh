#!/usr/bin/env bash
# 发布后性能基线：下载该版本的发布物，用发布物里的 vuna 跑 programs（生产趟）
# 与 obs（观测趟，native），对比最近一个带基线的历史 Release，上传读数资产并更新
# Release 说明。zero_gc 状态直接嵌在 obs 报告里（native.zero_gc / summary.zero_gc）。
#
# 用法（仓库根目录；需要 gh 已认证，CI 在 `nix develop` 里跑）：
#   bash scripts/release/perf-baseline.sh --version VERSION [--repo DIR] [--force]
#
# 资产（挂在 Release 上）：
#   readings-<version>-programs.json     生产趟：二进制尺寸 + 编译器构建 + 程序运行时间/空间
#   readings-<version>-obs.json          观测趟：compiler counters + 程序 GC 分配/回收 + zero_gc 状态
#   bench-binaries-<version>.tar.zst     本版 native bench 产物 + source_hash 清单（供下一版同 job A/B）
#   readings-<version>-manifest.json     记录发布物摘要/编译器摘要/各资产 sha256/runner
#
# manifest 最后上传，作为「该版本基线完整」的标记；`--force` 才覆盖已存在的基线。
# 本脚本只把回归写进摘要（按同 job A/B、产物字节与稳态分配口径），不因 bench 失败退出（发布已不可回滚）。
# 摘要同时写入 Release 说明与 job 的 GITHUB_STEP_SUMMARY（Markdown 渲染）。
set -euo pipefail

VERSION=""
FORCE=0
script_root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
REPO=$script_root

usage() {
  cat <<'EOF'
usage: perf-baseline.sh --version VERSION [options]

options:
  --version VERSION  已发布的版本（如 0.1.0-alpha.20；也可带 v 前缀）
  --repo DIR         发布 tag 的 checkout（默认脚本所在仓库）
  --force            覆盖已存在的同一版本基线
  -h, --help         显示帮助

环境：
  GH_TOKEN           访问 GitHub Release / 更新说明（Actions 用 github.token）
EOF
}

die() {
  printf 'perf-baseline: %s\n' "$*" >&2
  exit 2
}

while [ "$#" -gt 0 ]; do
  case $1 in
    --version)
      [ "$#" -ge 2 ] || die "--version 需要值"
      VERSION=$2
      shift 2
      ;;
    --version=*)
      VERSION=${1#*=}
      shift
      ;;
    --repo)
      [ "$#" -ge 2 ] || die "--repo 需要值"
      REPO=$2
      shift 2
      ;;
    --repo=*)
      REPO=${1#*=}
      shift
      ;;
    --force)
      FORCE=1
      shift
      ;;
    -h | --help)
      usage
      exit 0
      ;;
    *)
      die "未知参数 $1（--help 查看用法）"
      ;;
  esac
done

[ -n "$VERSION" ] || die "需要 --version"
VERSION=${VERSION#v}
[ -d "$REPO" ] || die "repo 不存在：$REPO"
REPO=$(cd "$REPO" && pwd)
cd "$REPO"

# 只有支持 --save-binaries/--ab-dir 的 bench/run.sh 才能做同 job 二进制 A/B；
# 旧 tag 的基线重跑保持原口径，不硬塞新参数。
supports_ab=0
if grep -q -- '--save-binaries' bench/run.sh 2>/dev/null; then supports_ab=1; fi
# 稳态分配回退/改善的绝对量下限：过滤 32B→64B 这类百分比很大但量级可忽略的变化。
alloc_min_delta_bytes=4096

for tool in gh jq git tar zstd sha256sum awk sort wc uname getconf; do
  command -v "$tool" >/dev/null 2>&1 || die "缺少工具 $tool"
done

tag="v$VERSION"
manifest_name="readings-$VERSION-manifest.json"
programs_asset="readings-$VERSION-programs.json"
obs_asset="readings-$VERSION-obs.json"
legacy_release="perf-baselines"

repo_slug=${GH_REPO:-}
if [ -z "$repo_slug" ]; then
  repo_slug=$(gh repo view --json nameWithOwner --jq .nameWithOwner 2>/dev/null || true)
fi
[ -n "$repo_slug" ] || die "无法确定仓库名（设置 GH_REPO 或在仓库目录内运行）"

release_has_asset() { # release, asset-name
  local assets
  assets=$(gh release view "$1" --json assets 2>/dev/null) || return 1
  printf '%s' "$assets" | jq -e --arg n "$2" 'any(.assets[]; .name == $n)' >/dev/null
}

existing_assets_release=""
if release_has_asset "$tag" "$manifest_name"; then
  existing_assets_release=$tag
elif release_has_asset "$legacy_release" "$manifest_name"; then
  existing_assets_release=$legacy_release
fi
if [ "$FORCE" != 1 ] && [ -n "$existing_assets_release" ]; then
  echo "perf-baseline: $tag 已有完整基线（$existing_assets_release 的 $manifest_name）；需要重跑请加 --force" >&2
  exit 0
fi

release_assets=$(gh release view "$tag" --json assets 2>/dev/null) || die "Release $tag 不存在"
release_immutable=$(gh api "repos/$repo_slug/releases/tags/$tag" 2>/dev/null | jq -r '.immutable // false') ||
  die "读取 Release $tag 的不可变状态失败"
assets_release=$tag
if [ "$release_immutable" = true ]; then
  assets_release=$legacy_release
  gh release view "$assets_release" >/dev/null 2>&1 ||
    die "旧发布不可变，需要专用存储 Release $assets_release"
fi
asset="vuna-$VERSION-x86_64-linux.tar.zst"
printf '%s' "$release_assets" |
  jq -e --arg n "$asset" 'any(.assets[]; .name == $n)' >/dev/null ||
  die "Release $tag 没有 $asset"

commit=$(git rev-parse HEAD)
tag_commit=$(git rev-parse -q --verify "$tag^{commit}") ||
  die "本地没有 tag $tag（先 checkout 发布 tag）"
[ "$commit" = "$tag_commit" ] || die "HEAD（$commit）不是 $tag 指向的提交（$tag_commit）"

WORK=$(mktemp -d "${RUNNER_TEMP:-${TMPDIR:-/tmp}}/vuna-perf-baseline-$VERSION.XXXXXX")
trap 'rm -rf "$WORK"' EXIT INT TERM
mkdir -p "$WORK/release" "$WORK/unpack" "$WORK/out" "$WORK/prev"

echo "perf-baseline: 下载 $tag 的发布物" >&2
gh release download "$tag" --pattern "$asset" --pattern SHA256SUMS --dir "$WORK/release"
release_hex=$(awk -v a="$asset" '$2 == a { print $1 }' "$WORK/release/SHA256SUMS")
[ -n "$release_hex" ] || die "$tag 的 SHA256SUMS 里没有 $asset"
actual_hex=$(sha256sum "$WORK/release/$asset" | awk '{ print $1 }')
[ "$actual_hex" = "$release_hex" ] || die "$asset 的 sha256 与 $tag 的 SHA256SUMS 不一致"

tar --zstd -xf "$WORK/release/$asset" -C "$WORK/unpack"
chmod -R u+w "$WORK/unpack"
if [ -x "$WORK/unpack/bin/vuna" ]; then
  VUNA_BIN="$WORK/unpack/bin/vuna"
else
  die "发布物缺少可执行的 bin/vuna"
fi
version_file="$WORK/unpack/lib/vuna/build-version"
[ -f "$version_file" ] || die "发布物缺少 build-version"
build_version=$(head -n 1 "$version_file" | tr -d '\r\n')
case "$build_version" in
  "$VERSION" | "$VERSION"+* | "$VERSION".* | "$VERSION"-*) ;;
  *) die "发布物 build-version=$build_version 与版本 $VERSION 不一致" ;;
esac
compiler_sha256=$(sha256sum "$VUNA_BIN" | awk '{ print $1 }')
compiler_binary_bytes=$(wc -c <"$VUNA_BIN" | tr -d ' ')

find_previous_baseline() {
  local current_tag=$tag
  local current_published releases legacy_assets t pv pm assets
  local -a prev_tags=()
  releases=$(gh release list --exclude-drafts --limit 500 --json tagName,publishedAt) ||
    die "读取 Release 列表失败"
  current_published=$(printf '%s' "$releases" |
    jq -r --arg t "$current_tag" '.[] | select(.tagName == $t) | .publishedAt' | head -n 1)
  [ -n "$current_published" ] || die "Release 列表里没有 $current_tag"
  mapfile -t prev_tags < <(
    printf '%s' "$releases" | jq -r --arg t "$current_published" '
      map(select(.tagName | test("^v[0-9]")) | select(.publishedAt < $t))
      | sort_by(.publishedAt) | reverse | .[].tagName
    '
  )
  legacy_assets=$(gh release view "$legacy_release" --json assets 2>/dev/null || printf '{"assets":[]}')
  for t in "${prev_tags[@]}"; do
    pv=${t#v}
    pm="readings-$pv-manifest.json"
    if assets=$(gh release view "$t" --json assets 2>/dev/null) &&
      printf '%s' "$assets" | jq -e --arg n "$pm" 'any(.assets[]; .name == $n)' >/dev/null; then
      prev_tag=$t
      prev_version=$pv
      prev_assets_release=$t
      return 0
    fi
    if printf '%s' "$legacy_assets" | jq -e --arg n "$pm" 'any(.assets[]; .name == $n)' >/dev/null; then
      prev_tag=$t
      prev_version=$pv
      prev_assets_release=$legacy_release
      return 0
    fi
  done
  return 1
}

prev_tag=""
prev_version=""
prev_assets_release=""
prev_programs=""
prev_obs=""
prev_ab_dir=""

if find_previous_baseline; then
  echo "perf-baseline: 对比上一版 $prev_tag（资产在 $prev_assets_release）" >&2
  gh release download "$prev_assets_release" \
    --pattern "readings-$prev_version-manifest.json" \
    --pattern "readings-$prev_version-programs.json" \
    --dir "$WORK/prev"
  prev_manifest="$WORK/prev/readings-$prev_version-manifest.json"
  prev_programs="$WORK/prev/readings-$prev_version-programs.json"
  prev_ab_dir=""
  jq -e --arg v "$prev_version" '.schema == 1 and .version == $v' "$prev_manifest" >/dev/null ||
    die "上一版基线 manifest 无效：$prev_tag"
  verify_asset() {
    local name=$1 file=$2 want got
    want=$(jq -r --arg n "$name" '.assets[]? | select(.name == $n) | .sha256' "$prev_manifest")
    [ -n "$want" ] || die "上一版 manifest 没有 $name"
    got=$(sha256sum "$file" | awk '{ print $1 }')
    [ "$got" = "$want" ] || die "上一版 $name 的 sha256 不匹配"
  }
  verify_asset "readings-$prev_version-programs.json" "$prev_programs"
  prev_obs_name="readings-$prev_version-obs.json"
  if jq -e --arg n "$prev_obs_name" '.assets[]? | select(.name == $n)' "$prev_manifest" >/dev/null 2>&1; then
    gh release download "$prev_assets_release" --pattern "$prev_obs_name" --dir "$WORK/prev"
    prev_obs="$WORK/prev/$prev_obs_name"
    verify_asset "$prev_obs_name" "$prev_obs"
  fi
  prev_ab_asset="bench-binaries-$prev_version.tar.zst"
  if [ "$supports_ab" = 1 ] && jq -e --arg n "$prev_ab_asset" '.assets[]? | select(.name == $n)' "$prev_manifest" >/dev/null 2>&1; then
    gh release download "$prev_assets_release" --pattern "$prev_ab_asset" --dir "$WORK/prev"
    verify_asset "$prev_ab_asset" "$WORK/prev/$prev_ab_asset"
    mkdir -p "$WORK/prev-binaries"
    tar --zstd -xf "$WORK/prev/$prev_ab_asset" -C "$WORK/prev-binaries"
    prev_ab_dir="$WORK/prev-binaries"
  fi
  prev_gc_source=$prev_programs
  [ -n "$prev_obs" ] && prev_gc_source=$prev_obs
  sh "$script_root/bench/zero-gc.sh" "$prev_gc_source" \
    --json-out "$WORK/prev/zero-gc-cases.json" >/dev/null
else
  echo "perf-baseline: 没有更早的基线资产，本次记为首个基线" >&2
fi

out_programs="$WORK/out/$programs_asset"
out_obs="$WORK/out/$obs_asset"
zero_gc_cases="$WORK/current-zero-gc-cases.json"
zero_gc_diff="$WORK/zero-gc-diff.json"
programs_log="$WORK/programs.log"
obs_log="$WORK/obs.log"

programs_repo=$REPO

list_programs() {
  local repo=$1
  (cd "$repo" && bash bench/run.sh --compiler "$VUNA_BIN" --list 2>/dev/null) |
    awk 'NR > 1 && NF && $1 != "benchmark" { print $1 }'
}

skipped_programs=""
programs_rc=0
run_programs() {
  local attempt=0 failed name
  local -a args=() all=()
  while :; do
    attempt=$((attempt + 1))
    [ "$attempt" -le 20 ] || die "programs 基准连续失败，无法收敛"
    args=(--compiler "$VUNA_BIN" --runs 5 --warmup 2 --json "$out_programs")
    if [ "$supports_ab" = 1 ]; then
      rm -rf "$WORK/cur-binaries"
      mkdir -p "$WORK/cur-binaries"
      args+=(--save-binaries "$WORK/cur-binaries")
      if [ -n "$prev_ab_dir" ]; then args+=(--ab-dir "$prev_ab_dir"); fi
    fi
    if [ -n "$skipped_programs" ]; then
      mapfile -t all < <(list_programs "$programs_repo")
      [ "${#all[@]}" -gt 0 ] || die "无法列出 programs 基准清单"
      for name in "${all[@]}"; do
        case ", $skipped_programs, " in
          *", $name, "*) continue ;;
        esac
        args+=(--only "$name")
      done
    fi
    rm -f "$out_programs"
    programs_rc=0
    run_suite_in "$programs_repo" "$programs_log" bash bench/run.sh "${args[@]}" || programs_rc=$?
    if jq -e . "$out_programs" >/dev/null 2>&1; then
      return 0
    fi
    failed=$(sed -n 's/^vuna-perf: \([^ ]*\) (.*/\1/p' "$programs_log" | tail -n 1)
    if [ -n "$failed" ]; then
      case ", $skipped_programs, " in
        *", $failed, "*)
          die "programs 基准 $failed 重试仍失败（exit $programs_rc）"
          ;;
      esac
      echo "perf-baseline: programs 跳过失败的基准 $failed（发布编译器无法通过）" >&2
      skipped_programs="${skipped_programs:+$skipped_programs, }$failed"
      continue
    fi
    die "programs 基准没有产出有效 JSON（exit $programs_rc）"
  done
}

run_suite_in() {
  local repo=$1 log=$2
  shift 2
  set +e
  (cd "$repo" && "$@") 2>&1 | tee "$log"
  local rc=${PIPESTATUS[0]}
  set -e
  return "$rc"
}

echo "== programs（native，5 runs / 2 warmup）==" >&2
run_programs
bin_asset="bench-binaries-$VERSION.tar.zst"
bin_sha256=""
if [ "$supports_ab" = 1 ] && [ -f "$WORK/cur-binaries/manifest.json" ]; then
  echo "== 打包本版 bench 二进制存档 ==" >&2
  tar --zstd -cf "$WORK/out/$bin_asset" -C "$WORK/cur-binaries" .
  bin_sha256=$(sha256sum "$WORK/out/$bin_asset" | awk '{ print $1 }')
fi
obs_verdict="recorded"
echo "== obs（native，counters + GC）==" >&2
obs_rc=0
run_suite_in "$programs_repo" "$obs_log" bash bench/run.sh --obs \
  --compiler "$VUNA_BIN" --json "$out_obs" || obs_rc=$?
jq -e . "$out_obs" >/dev/null 2>&1 || die "obs 基准没有产出有效 JSON（exit $obs_rc）"
sh "$script_root/bench/zero-gc.sh" "$out_obs" --json-out "$zero_gc_cases" >/dev/null

timestamp=$(date -u +%Y-%m-%dT%H:%M:%SZ)
arch=$(uname -m)
nproc=$(getconf _NPROCESSORS_ONLN 2>/dev/null || printf 'unknown')
runner_image=${ImageOS:-unknown}
run_url=""
if [ -n "${GITHUB_SERVER_URL:-}" ] && [ -n "${GITHUB_REPOSITORY:-}" ] && [ -n "${GITHUB_RUN_ID:-}" ]; then
  run_url="${GITHUB_SERVER_URL}/${GITHUB_REPOSITORY}/actions/runs/${GITHUB_RUN_ID}"
fi

artifacts_tsv="$WORK/artifacts.tsv"
ab_tsv="$WORK/ab.tsv"
ab_new_tsv="$WORK/ab-new.tsv"
ab_skipped_tsv="$WORK/ab-skipped.tsv"
zero_gc_full_tsv="$WORK/zero-gc-full.tsv"
changes_tsv="$WORK/changes.tsv"
changes_sorted="$WORK/changes.sorted.tsv"
zero_gc_transitions_tsv="$WORK/zero-gc-transitions.tsv"
summary="$WORK/summary.md"

if [ -n "$prev_programs" ]; then
  jq -r --slurpfile old "$prev_programs" '
    .benchmarks | to_entries[]
    | .key as $n
    | ((.value.native.artifact // {}) | (.binary_bytes // .bytes // 0)) as $c
    | ($old[0].benchmarks[$n].native.artifact.binary_bytes
       // $old[0].benchmarks[$n].native.artifact.bytes // null) as $b
    | (if ($b | type) == "number" and $b > 0
       then (($c - $b) / $b * 100 | tostring) else "-" end) as $p
    | [$n, (if ($b | type) == "number" then ($b | tostring) else "-" end), ($c | tostring), $p] | @tsv
  ' "$out_programs" >"$artifacts_tsv"
else
  jq -r '
    .benchmarks | to_entries[]
    | .key as $n
    | ((.value.native.artifact // {}) | (.binary_bytes // .bytes // 0)) as $c
    | [$n, "-", ($c | tostring), "-"] | @tsv
  ' "$out_programs" >"$artifacts_tsv"
fi
jq -r '
  def s: if . == null then "-" else tostring end;
  .benchmarks | to_entries[] | .key as $n
  | (.value.ab // {status: "none"}) as $a
  | [$n, ($a.status // "none"), ($a.cpu_ratio | s), ($a.rss_ratio | s),
     ($a.prev_cpu_ms | s), ($a.cur_cpu_ms | s),
     ($a.prev_rss_kb | s), ($a.cur_rss_kb | s)] | @tsv
' "$out_programs" >"$ab_tsv"
ab_have=$(awk -F '\t' '$2 != "none" { n++ } END { print n + 0 }' "$ab_tsv")
ab_ok_count=$(awk -F '\t' '$2 == "ok" { n++ } END { print n + 0 }' "$ab_tsv")
: >"$ab_new_tsv"
: >"$ab_skipped_tsv"
if [ -n "$prev_programs" ]; then
  jq -r --slurpfile old "$prev_programs" '
    .benchmarks | to_entries[] | .key as $n
    | select($old[0].benchmarks[$n] == null)
    | $n
  ' "$out_programs" | LC_ALL=C sort >"$ab_new_tsv"
  jq -r --slurpfile old "$prev_programs" '
    .benchmarks | to_entries[] | .key as $n
    | (.value.ab // {status: "none"}) as $a
    | select($old[0].benchmarks[$n] != null)
    | select($a.status != "ok" and $a.status != "none")
    | [$n, $a.status] | @tsv
  ' "$out_programs" | LC_ALL=C sort >"$ab_skipped_tsv"
fi
ab_new_count=$(wc -l <"$ab_new_tsv" | tr -d ' ')
ab_skip_count=$(wc -l <"$ab_skipped_tsv" | tr -d ' ')

zero_gc_total=$(jq -r '.cases | length' "$zero_gc_cases")
zero_gc_zero=$(jq -r '[.cases[] | select(.status == "zero-gc")] | length' "$zero_gc_cases")
zero_gc_alloc=$(jq -r '[.cases[] | select(.status == "allocates")] | length' "$zero_gc_cases")
zero_gc_na=$(jq -r '[.cases[] | select(.status == "n/a")] | length' "$zero_gc_cases")
zg_common=0
zg_measured=0
zg_added=0
zg_added_zero=0
zg_removed=0
zg_lost_data=0
zg_gained_data=0
zg_zero_old=0
zg_zero_cur=0
zg_alloc_cases=0
zg_alloc_only=0
zg_sum_old=0
zg_sum_cur=0
zg_new_n=0
zg_lost_n=0
zg_inc_n=0
zg_dec_n=0
zg_inc_sum=0
zg_dec_sum=0
zg_top_name=""
zg_top_delta=0
if [ -n "$prev_programs" ]; then
  jq -n --slurpfile cur "$zero_gc_cases" --slurpfile old "$WORK/prev/zero-gc-cases.json" '
    def key: (.name + "|" + (.backend // "native"));
    ($old[0].cases | map({key: key, value: .}) | from_entries) as $old_map
    | ($cur[0].cases | map({key: key, value: .}) | from_entries) as $cur_map
    | ([$cur[0].cases[] | select($old_map[key] == null)]) as $added
    | ([$old[0].cases[] | select($cur_map[key] == null)]) as $removed
    | ([$cur[0].cases[] | . as $c | ($old_map[key]) as $o | select($o != null) | {c: $c, o: $o}]) as $common
    | ([$common[] | select(.o.status != "n/a" and .c.status != "n/a")]) as $measured
    | ([$common[] | select(.o.status != "n/a" and .c.status == "n/a")]) as $lost_data
    | ([$common[] | select(.o.status == "n/a" and .c.status != "n/a")]) as $gained_data
    | ([$measured[]
        | select((.o.steady_alloc_bytes | type) == "number" and (.c.steady_alloc_bytes | type) == "number")]) as $paired
    | {
        common: ($common | length),
        added: ($added | length),
        added_zero_gc: ([$added[] | select(.status == "zero-gc")] | length),
        removed: ($removed | length),
        common_measured: ($measured | length),
        common_lost_data: ($lost_data | length),
        common_gained_data: ($gained_data | length),
        common_zero_old: ([$measured[] | select(.o.status == "zero-gc")] | length),
        common_zero_cur: ([$measured[] | select(.c.status == "zero-gc")] | length),
        common_alloc_cases: ($paired | length),
        common_alloc_only: ([$measured[] | select(.o.status == "allocates" and .c.status == "allocates")] | length),
        common_alloc_old: ([$paired[].o.steady_alloc_bytes] | add // 0),
        common_alloc_cur: ([$paired[].c.steady_alloc_bytes] | add // 0),
        new_zero: [$measured[]
          | select(.o.status == "allocates" and .c.status == "zero-gc")
          | {name: .c.name, tier: .c.tier, backend: .c.backend,
             old_status: .o.status, old_bytes: .o.steady_alloc_bytes}],
        lost_zero: [$measured[]
          | select(.o.status == "zero-gc" and .c.status == "allocates")
          | {name: .c.name, tier: .c.tier, backend: .c.backend,
             cur_status: .c.status, cur_bytes: .c.steady_alloc_bytes}],
        reduced: ([$paired[]
          | select(.o.status == "allocates" and .c.status == "allocates")
          | select(.c.steady_alloc_bytes < .o.steady_alloc_bytes)
          | {name: .c.name, tier: .c.tier, backend: .c.backend,
             old: .o.steady_alloc_bytes, cur: .c.steady_alloc_bytes,
             delta: (.c.steady_alloc_bytes - .o.steady_alloc_bytes),
             pct: (if .o.steady_alloc_bytes > 0 then
                     ((.c.steady_alloc_bytes - .o.steady_alloc_bytes) / .o.steady_alloc_bytes * 100)
                   else null end)}]
          | sort_by(.delta)),
        increased: ([$paired[]
          | select(.o.status == "allocates" and .c.status == "allocates")
          | select(.c.steady_alloc_bytes > .o.steady_alloc_bytes)
          | {name: .c.name, tier: .c.tier, backend: .c.backend,
             old: .o.steady_alloc_bytes, cur: .c.steady_alloc_bytes,
             delta: (.c.steady_alloc_bytes - .o.steady_alloc_bytes),
             pct: (if .o.steady_alloc_bytes > 0 then
                     ((.c.steady_alloc_bytes - .o.steady_alloc_bytes) / .o.steady_alloc_bytes * 100)
                   else null end)}]
          | sort_by(.delta) | reverse)
      }' >"$zero_gc_diff"
  zg_common=$(jq -r '.common' "$zero_gc_diff")
  zg_measured=$(jq -r '.common_measured' "$zero_gc_diff")
  zg_added=$(jq -r '.added' "$zero_gc_diff")
  zg_added_zero=$(jq -r '.added_zero_gc' "$zero_gc_diff")
  zg_removed=$(jq -r '.removed' "$zero_gc_diff")
  zg_lost_data=$(jq -r '.common_lost_data' "$zero_gc_diff")
  zg_gained_data=$(jq -r '.common_gained_data' "$zero_gc_diff")
  zg_zero_old=$(jq -r '.common_zero_old' "$zero_gc_diff")
  zg_zero_cur=$(jq -r '.common_zero_cur' "$zero_gc_diff")
  zg_alloc_cases=$(jq -r '.common_alloc_cases' "$zero_gc_diff")
  zg_alloc_only=$(jq -r '.common_alloc_only' "$zero_gc_diff")
  zg_sum_old=$(jq -r '.common_alloc_old' "$zero_gc_diff")
  zg_sum_cur=$(jq -r '.common_alloc_cur' "$zero_gc_diff")
  zg_new_n=$(jq -r '.new_zero | length' "$zero_gc_diff")
  zg_lost_n=$(jq -r '.lost_zero | length' "$zero_gc_diff")
  zg_inc_n=$(jq -r '.increased | length' "$zero_gc_diff")
  zg_dec_n=$(jq -r '.reduced | length' "$zero_gc_diff")
  zg_inc_sum=$(jq -r '[.increased[].delta] | add // 0' "$zero_gc_diff")
  zg_dec_sum=$(jq -r '[.reduced[].delta] | add // 0' "$zero_gc_diff")
  zg_top_name=$(jq -r '.increased[0].name // empty' "$zero_gc_diff")
  zg_top_delta=$(jq -r '.increased[0].delta // 0' "$zero_gc_diff")
fi

if [ -n "$prev_programs" ]; then
  jq -n -r --slurpfile cur "$zero_gc_cases" --slurpfile old "$WORK/prev/zero-gc-cases.json" '
    def key: (.name + "|" + (.backend // "native"));
    def fmt_bytes: if . == null then "-" else tostring end;
    ($old[0].cases | map({key: key, value: .}) | from_entries) as $om
    | ($cur[0].cases | map({key: key, value: .}) | from_entries) as $cm
    | (([$old[0].cases[], $cur[0].cases[]] | map(key) | unique[])) as $k
    | ($om[$k]) as $o
    | ($cm[$k]) as $c
    | (if $c != null then $c else $o end) as $x
    | (if $o != null then $o.status else "-" end) as $os
    | (if $c != null then $c.status else "-" end) as $cs
    | (if $o != null then ($o.steady_alloc_bytes | fmt_bytes) else "-" end) as $ob
    | (if $c != null then ($c.steady_alloc_bytes | fmt_bytes) else "-" end) as $cb
    | (if ($o != null and $c != null and ($o.steady_alloc_bytes | type) == "number"
          and ($c.steady_alloc_bytes | type) == "number" and $o.steady_alloc_bytes > 0)
       then ((($c.steady_alloc_bytes - $o.steady_alloc_bytes) / $o.steady_alloc_bytes * 100) | tostring)
       else "-" end) as $p
    | [$x.name, $os, $ob, $cs, $cb, $p] | @tsv
  ' >"$zero_gc_full_tsv"
else
  jq -r '.cases[] | [
    .name, "-", "-", .status,
    (if .steady_alloc_bytes == null then "-" else (.steady_alloc_bytes | tostring) end), "-"
  ] | @tsv' "$zero_gc_cases" >"$zero_gc_full_tsv"
fi
LC_ALL=C sort -t $'\t' -k1,1 -o "$zero_gc_full_tsv" "$zero_gc_full_tsv"

: >"$changes_tsv"
if [ -n "$prev_programs" ]; then
  awk -F '\t' '
    $4 != "-" && ($4 > 10 || $4 < -10) {
      p = $4 + 0
      d = $3 - $2
      ad = d < 0 ? -d : d
      printf "%d\t%s\t3\t%.0f\t%s\t产物\t%s\t%s\t%.6f\t%+.0f B\tbytes\n",
        (p > 0 ? 1 : 2), (p > 0 ? "regress" : "improve"), ad, $1, $2, $3, p, d
    }
  ' "$artifacts_tsv" >>"$changes_tsv"
  awk -F '\t' '
    $2 == "ok" && $3 != "-" && $3 + 0 > 0 {
      p = ($3 - 1) * 100
      if (p > 10 || p < -10) {
        d = ($5 != "-" && $6 != "-") ? $6 - $5 : 0
        ad = d < 0 ? -d : d
        disp = ($5 != "-" && $6 != "-") ? sprintf("%+.3f ms", d) : "-"
        printf "%d\t%s\t1\t%.6f\t%s\tCPU\t1\t%s\t%.6f\t%s\tratio\n",
          (p > 0 ? 1 : 2), (p > 0 ? "regress" : "improve"), ad, $1, $3, p, disp
      }
    }
    $2 == "ok" && $4 != "-" && $4 + 0 > 0 {
      p = ($4 - 1) * 100
      if (p > 10 || p < -10) {
        d = ($7 != "-" && $8 != "-") ? $8 - $7 : 0
        ad = d < 0 ? -d : d
        disp = ($7 != "-" && $8 != "-") ? sprintf("%+.0f KB", d) : "-"
        printf "%d\t%s\t2\t%.6f\t%s\tRSS\t1\t%s\t%.6f\t%s\tratio\n",
          (p > 0 ? 1 : 2), (p > 0 ? "regress" : "improve"), ad, $1, $4, p, disp
      }
    }
  ' "$ab_tsv" >>"$changes_tsv"
  jq -r --argjson min "$alloc_min_delta_bytes" '
    (.increased[]
      | select((.pct == null or .pct > 10) and (.delta >= $min))
      | ["1", "regress", "4", (.delta | tostring), .name, "分配",
         (.old | tostring), (.cur | tostring),
         (if .pct == null then "-" else (.pct | tostring) end),
         ("+" + (.delta | tostring) + " B"), "bytes"] | @tsv),
    (.reduced[]
      | select(.pct != null and .pct < -10 and (-.delta >= $min))
      | ["2", "improve", "4", (-.delta | tostring), .name, "分配",
         (.old | tostring), (.cur | tostring), (.pct | tostring),
         ((.delta | tostring) + " B"), "bytes"] | @tsv)
  ' "$zero_gc_diff" >>"$changes_tsv"
fi
LC_ALL=C sort -t $'\t' -k1,1n -k3,3n -k4,4nr -k5,5 "$changes_tsv" >"$changes_sorted"
reg_count=$(awk -F '\t' '$2 == "regress" { n++ } END { print n + 0 }' "$changes_tsv")
imp_count=$(awk -F '\t' '$2 == "improve" { n++ } END { print n + 0 }' "$changes_tsv")

comparable_count=0
if [ -n "$prev_programs" ]; then
  artifact_cmp=$(awk -F '\t' '$4 != "-" { n++ } END { print n + 0 }' "$artifacts_tsv")
  runtime_cmp=$(awk -F '\t' '
    $2 == "ok" && $3 != "-" { n++ }
    $2 == "ok" && $4 != "-" { n++ }
    END { print n + 0 }
  ' "$ab_tsv")
  comparable_count=$((artifact_cmp + runtime_cmp + zg_alloc_cases))
  jq -r '
    (.new_zero | sort_by(.name)[] |
      ["new", .name, .old_status,
       (if .old_bytes == null then "-" else (.old_bytes | tostring) end),
       "zero-gc", "0"] | @tsv),
    (.lost_zero | sort_by(.name)[] |
      ["lost", .name, "zero-gc", "0", .cur_status,
       (if .cur_bytes == null then "-" else (.cur_bytes | tostring) end)] | @tsv)
  ' "$zero_gc_diff" >"$zero_gc_transitions_tsv"
else
  : >"$zero_gc_transitions_tsv"
fi
transition_count=$(wc -l <"$zero_gc_transitions_tsv" | tr -d ' ')

emit_change_rows() {
  local dir=$1
  awk -F '\t' -v dir="$dir" '
    $2 == dir {
      if ($11 == "ratio") arrow = sprintf("1.000x→%.3fx", $8 + 0)
      else arrow = $7 "→" $8 " B"
      if ($9 == "-") change = $10
      else change = sprintf("%+.1f%%", $9) " (" $10 ")"
      printf "| %s | %s | %s | %s |\n", $5, $6, arrow, change
    }
  ' "$changes_sorted"
}

emit_name_list() { # tsv: name [reason]
  awk -F '\t' '
    function label(s) {
      if (s == "missing") return "无上一版产物"
      if (s == "source_changed") return "源码变更"
      if (s == "binary_missing") return "缺上一版产物"
      if (s == "binary_mismatch") return "产物校验失败"
      if (s == "old_run_failed") return "旧产物运行失败"
      if (s == "current_skipped") return "本版跳过"
      if (s == "arch_mismatch") return "架构不一致"
      if (s == "old_sample_failed") return "旧产物采样失败"
      return s
    }
    {
      if (NR > 1) printf "、"
      if (NF >= 2) printf "%s（%s）", $1, label($2)
      else printf "%s", $1
    }
  ' "$1"
}

emit_full_rows() { # show_ab
  local show_ab=$1
  local prev_flag=0
  [ -n "$prev_programs" ] && prev_flag=1
  awk -F '\t' -v show_ab="$show_ab" -v has_prev="$prev_flag" '
    function hb(n) {
      if (n == "" || n == "-") return "-"
      n += 0
      if (n >= 1000000000) return sprintf("%.2f GB", n / 1000000000)
      if (n >= 1000000) return sprintf("%.2f MB", n / 1000000)
      if (n >= 1000) return sprintf("%.1f KB", n / 1000)
      return sprintf("%.0f B", n)
    }
    function gc_text(status, bytes) {
      if (status == "-" || status == "") return "-"
      if (status == "n/a") return "n/a"
      if (status == "zero-gc") return "zero-gc"
      if (status == "allocates") return "allocates " (bytes == "-" ? "-" : hb(bytes))
      return status
    }
    FILENAME == ARGV[1] { art[$1] = $0; next }
    FILENAME == ARGV[2] { ab[$1] = $0; next }
    {
      name = $1
      if (name in art) {
        split(art[name], a, "\t")
        if (has_prev && a[2] == "-") {
          acell = a[3] "（新增）"
        } else if (has_prev && a[4] != "-") {
          ap = a[4] + 0
          if (ap > -0.05 && ap < 0.05) acell = a[3]
          else acell = a[3] " (" sprintf("%+.1f%%", ap) ")"
        } else {
          acell = a[3]
        }
      } else {
        acell = "-"
      }
      ccell = "-"
      rcell = "-"
      if (show_ab && name in ab) {
        split(ab[name], b, "\t")
        if (b[2] == "ok") {
          if (b[3] != "-") {
            cp = (b[3] - 1) * 100
            if (cp > -0.05 && cp < 0.05) ccell = sprintf("%.3fx", b[3])
            else ccell = sprintf("%.3fx (%+.1f%%)", b[3], cp)
          }
          if (b[4] != "-") {
            rp = (b[4] - 1) * 100
            if (rp > -0.05 && rp < 0.05) rcell = sprintf("%.3fx", b[4])
            else rcell = sprintf("%.3fx (%+.1f%%)", b[4], rp)
          }
        }
      }
      os = $2; ob = $3; cs = $4; cb = $5; pct = $6
      gcell = gc_text(cs, cb)
      if (os == "-") {
        if (has_prev) gcell = gcell "（新增）"
      } else if (cs == "-") {
        gcell = "移除（原 " gc_text(os, ob) "）"
      } else if (os != cs) {
        gcell = gc_text(os, ob) " → " gc_text(cs, cb)
      } else if (os == "allocates" && pct != "-") {
        p = pct + 0
        if (p > 0.05 || p < -0.05) gcell = gcell " (" sprintf("%+.1f%%", p) ")"
      }
      if (show_ab) printf "| %s | %s | %s | %s | %s |\n", name, acell, ccell, rcell, gcell
      else printf "| %s | %s | %s |\n", name, acell, gcell
    }
  ' "$artifacts_tsv" "$ab_tsv" "$zero_gc_full_tsv"
}

emit_zero_gc_transition_rows() {
  awk -F '\t' '
    function hb(n) {
      if (n == "" || n == "-") return "-"
      n += 0
      if (n >= 1000000) return sprintf("%.2f MB", n / 1000000)
      if (n >= 1000) return sprintf("%.1f KB", n / 1000)
      return sprintf("%.0f B", n)
    }
    function st(s, b) {
      if (s == "allocates") return "allocates " hb(b)
      return s
    }
    {
      printf "| %s | %s → %s |\n", $2, st($3, $4), st($5, $6)
    }
  ' "$zero_gc_transitions_tsv"
}

{
  echo '<!-- perf-baseline:start -->'
  echo '## 性能基线'
  echo
  if [ -n "$prev_programs" ]; then
    echo "\`v$prev_version\` → \`v$VERSION\`"
    echo
    if [ "$ab_have" -gt 0 ]; then
      ab_parts="匹配 $ab_ok_count 项"
      [ "$ab_new_count" -gt 0 ] && ab_parts="$ab_parts，新增 $ab_new_count 项"
      [ "$ab_skip_count" -gt 0 ] && ab_parts="$ab_parts，跳过 $ab_skip_count 项"
      echo "同 job A/B：$ab_parts。"
    else
      echo '同 job A/B：没有可用的上一版二进制存档。'
    fi
    echo "超过阈值的变化：回退 $reg_count 项、改善 $imp_count 项；零 GC 状态变化 $transition_count 项。"
    if [ "$zg_measured" -gt 0 ]; then
      zg_zero_delta=$(printf '%+d' "$((zg_zero_cur - zg_zero_old))")
      zg_line="零 GC：共同 $zg_measured 项，\`zero-gc\` $zg_zero_old → $zg_zero_cur（$zg_zero_delta）"
      if [ "$zg_added" -gt 0 ]; then
        if [ "$zg_added_zero" -gt 0 ]; then
          zg_line="$zg_line；新增 $zg_added 项（zero-gc $zg_added_zero），总计 $zero_gc_zero 项"
        else
          zg_line="$zg_line；新增 $zg_added 项，总计 $zero_gc_zero 项"
        fi
      else
        zg_line="$zg_line；总计 $zero_gc_zero 项"
      fi
      [ "$zg_removed" -gt 0 ] && zg_line="$zg_line；移除 $zg_removed 项"
      echo "$zg_line。"
      if [ "$zg_alloc_cases" -gt 0 ]; then
        zg_sum_delta=$(awk -v c="$zg_sum_cur" -v o="$zg_sum_old" 'BEGIN { printf "%+.0f", c - o }')
        zg_sum_pct=$(awk -v c="$zg_sum_cur" -v o="$zg_sum_old" 'BEGIN {
          if (o > 0) printf "%+.1f%%", (c - o) / o * 100
          else printf "-"
        }')
        zg_flat_n=$((zg_alloc_only - zg_inc_n - zg_dec_n))
        zg_inc_sum_s=$(awk -v v="$zg_inc_sum" 'BEGIN { printf "+%.0f", v }')
        zg_dec_sum_s=$(awk -v v="$zg_dec_sum" 'BEGIN { printf "%.0f", v }')
        zg_net="$zg_sum_old → $zg_sum_cur B（$zg_sum_delta，$zg_sum_pct）"
        if [ "$zg_inc_n" -eq 0 ] && [ "$zg_dec_n" -eq 0 ]; then
          zg_alloc_summary="稳态分配：$zg_alloc_only 项持平，净合计 $zg_net"
        else
          zg_alloc_summary="稳态分配：$zg_alloc_only 项中 $zg_flat_n 持平、$zg_inc_n 增（$zg_inc_sum_s B）、$zg_dec_n 减（$zg_dec_sum_s B）；净合计 $zg_net"
          if [ "$zg_inc_n" -gt 0 ]; then
            zg_alloc_summary="$zg_alloc_summary；最大单项 \`$zg_top_name\` +$zg_top_delta B"
          fi
        fi
        echo "$zg_alloc_summary。"
      fi
    else
      echo '零 GC：没有同时具备 GC 读数的共同用例，无法与上一版比较。'
    fi
  else
    echo "\`v$VERSION\`（首个基线，无上一版对比）"
    echo
    echo "零 GC：共 $zero_gc_total 项：\`zero-gc\` $zero_gc_zero、\`allocates\` $zero_gc_alloc、\`n/a\` $zero_gc_na。"
  fi
  echo
  if [ -n "$prev_programs" ]; then
    if [ "$reg_count" -gt 0 ] || [ "$imp_count" -gt 0 ]; then
      echo "### 超过阈值的变化（回退 $reg_count、改善 $imp_count）"
      echo
      echo '| 用例 | 指标 | 上版→本版 | 变化 |'
      echo '| --- | --- | --- | ---: |'
      emit_change_rows regress
      emit_change_rows improve
      echo
    fi
    if [ "$transition_count" -gt 0 ]; then
      echo "### 零 GC 状态变化（$transition_count 项）"
      echo
      echo '| 用例 | 变化 |'
      echo '| --- | --- |'
      emit_zero_gc_transition_rows
      echo
    fi
    if [ "$reg_count" -eq 0 ] && [ "$imp_count" -eq 0 ] && [ "$transition_count" -eq 0 ]; then
      echo "无超过阈值的变化（共比较 $comparable_count 项）。"
      echo
    fi
  fi
  echo '<details>'
  echo '<summary>完整数据（全部用例）</summary>'
  echo
  if [ -n "$prev_programs" ] && [ "$ab_have" -gt 0 ]; then
    echo '| 用例 | 产物字节 | CPU(A/B) | RSS(A/B) | 零 GC（稳态分配） |'
    echo '| --- | ---: | ---: | ---: | --- |'
    emit_full_rows 1
  else
    echo '| 用例 | 产物字节 | 零 GC（稳态分配） |'
    echo '| --- | ---: | --- |'
    emit_full_rows 0
  fi
  echo
  if [ -n "$prev_programs" ] && [ -s "$ab_new_tsv" ]; then
    printf '新增：'
    emit_name_list "$ab_new_tsv"
    echo
  fi
  if [ -n "$prev_programs" ] && [ -s "$ab_skipped_tsv" ]; then
    printf '跳过 A/B：'
    emit_name_list "$ab_skipped_tsv"
    echo
  fi
  echo '</details>'
  echo
  echo '<details>'
  echo '<summary>口径说明</summary>'
  echo
  echo "- 编译器：\`v$VERSION\`（commit \`${commit:0:12}\`，build-version \`$build_version\`，二进制 $compiler_binary_bytes 字节；stage2 == stage3）"
  asset_names="\`$programs_asset\`、\`$obs_asset\`"
  [ -n "$bin_sha256" ] && asset_names="$asset_names、\`$bin_asset\`"
  asset_names="$asset_names、\`$manifest_name\`"
  if [ "$assets_release" = "$tag" ]; then
    echo "- 基线资产：$asset_names"
  else
    server_url=${GITHUB_SERVER_URL:-https://github.com}
    echo "- 基线资产：旧发布不可变，存于 [\`$assets_release\`](${server_url}/${repo_slug}/releases/tag/$assets_release)：$asset_names"
  fi
  if [ -n "$prev_programs" ]; then
    echo "- 对比检查：回退 $reg_count 项、改善 $imp_count 项（按基线口径）；obs=\`$obs_verdict\`"
  else
    echo "- 对比检查：无上一版对比；obs=\`$obs_verdict\`"
  fi
  if [ -n "$skipped_programs" ]; then
    echo "- 跳过 programs 基准：\`$skipped_programs\`（发布编译器无法通过该基准，详见 manifest）"
  fi
  echo '- 指标口径：回退/改善只统计同 job A/B 的 native CPU / RSS（上版=1.000x，本版/上版，越小越好）、产物字节与 native 稳态分配；绝对耗时、构建耗时与原始 RSS 见资产 JSON。'
  echo '- 同 job A/B：上一版发布时存档的 native bench 二进制与本版二进制在同一 runner 上交错运行；用例源码/sidecar 哈希一致才比较；新增基准单独列出，源码变更或产物缺失跳过。'
  echo '- 相对手写 C 的比值（`c_ref` / `ratios.*_vs_c`）是可选参考属性，仅存于 programs 资产，不参与基线对比、汇总或排序。'
  echo "- 变化阈值：顶部只列 |变化| > 10% 的项；稳态分配同时要求 |Δ| ≥ ${alloc_min_delta_bytes} B。同一指标内按绝对变化量降序（产物字节/稳态分配按字节差，CPU/RSS 按 ms/KB 差）；ratio、产物字节与稳态分配均以更小为更好。零 GC 状态切换没有百分比含义，单独列出。"
  zg_def="- 零 GC 口径：\`native\` 稳态（入口之后到退出）；\`zero-gc\` 为稳态分配 0 字节且无回收，\`allocates\` 为仍有分配，\`n/a\` 为无 GC 读数。"
  if [ -n "$prev_programs" ]; then
    echo "$zg_def共同用例 $zg_common 项（双边可测 $zg_measured、新增 $zg_added、移除 $zg_removed）。"
  else
    echo "$zg_def"
  fi
  echo '- 稳态分配汇总：净合计按双边可测项求和（含 `zero-gc` 的 0 字节）；同时列出 `allocates` 用例中持平/增加/减少项数、增减合计与最大单项。'
  if [ "$zg_lost_data" -gt 0 ] || [ "$zg_gained_data" -gt 0 ]; then
    echo "- 零 GC 读数变化：上版有读数 / 本版 n/a $zg_lost_data 项；上版 n/a / 本版有读数 $zg_gained_data 项（不计入零 GC 状态与分配合计）。"
  fi
  echo "- 完整读数见 \`$obs_asset\`（含 native.zero_gc 状态与观测数据）。"
  echo
  echo '</details>'
  echo '<!-- perf-baseline:end -->'
} >"$summary"

programs_sha256=$(sha256sum "$out_programs" | awk '{ print $1 }')
obs_sha256=$(sha256sum "$out_obs" | awk '{ print $1 }')
if [[ $nproc =~ ^[0-9]+$ ]]; then nproc_json=$nproc; else nproc_json=null; fi
jq -n \
  --arg version "$VERSION" \
  --arg tag "$tag" \
  --arg commit "$commit" \
  --arg build_version "$build_version" \
  --arg release_asset "$asset" \
  --arg release_asset_sha256 "$release_hex" \
  --arg assets_release "$assets_release" \
  --arg compiler_sha256 "$compiler_sha256" \
  --argjson compiler_binary_bytes "$compiler_binary_bytes" \
  --arg prev_version "$prev_version" \
  --arg prev_assets_release "$prev_assets_release" \
  --arg p_name "$programs_asset" \
  --arg p_sha "$programs_sha256" \
  --arg p_skipped "$skipped_programs" \
  --arg o_name "$obs_asset" \
  --arg o_sha "$obs_sha256" \
  --arg b_name "$bin_asset" \
  --arg b_sha "$bin_sha256" \
  --arg timestamp "$timestamp" \
  --arg arch "$arch" \
  --argjson nproc "$nproc_json" \
  --arg runner_image "$runner_image" \
  --arg run_url "$run_url" \
  '{
    schema: 1,
    version: $version,
    tag: $tag,
    commit: $commit,
    build_version: $build_version,
    release_asset: $release_asset,
    release_asset_sha256: $release_asset_sha256,
    assets_release: $assets_release,
    compiler_sha256: $compiler_sha256,
    compiler_binary_bytes: $compiler_binary_bytes,
    baseline: (if $prev_version == "" then null else { version: $prev_version, tag: ("v" + $prev_version), assets_release: $prev_assets_release } end),
    assets: [
      { name: $p_name, sha256: $p_sha },
      { name: $o_name, sha256: $o_sha }
    ] + (if $b_sha != "" then [{ name: $b_name, sha256: $b_sha }] else [] end),
    config: {
      programs: {
        target: "native", runs: 5, warmup: 2, mode: "ab",
        skipped: ($p_skipped | split(", ") | map(select(. != ""))),
        ab: ($b_sha != "")
      },
      obs: { target: "native" }
    },
    runner: { image: $runner_image, arch: $arch, nproc: $nproc },
    timestamp: $timestamp,
    workflow_run: (if $run_url == "" then null else $run_url end)
  }' >"$WORK/out/$manifest_name"

echo "== 性能基线摘要 =="
cat "$summary"
if [ -n "${GITHUB_STEP_SUMMARY:-}" ]; then
  {
    printf '\n'
    cat "$summary"
  } >>"$GITHUB_STEP_SUMMARY"
fi

echo "== 上传 $assets_release 基线资产 ==" >&2
upload_assets=("$out_programs" "$out_obs")
[ -n "$bin_sha256" ] && upload_assets+=("$WORK/out/$bin_asset")
gh release upload "$assets_release" "${upload_assets[@]}" --clobber
gh release upload "$assets_release" "$WORK/out/$manifest_name" --clobber

echo "== 更新 $tag Release 说明 ==" >&2
gh release view "$tag" --json body --jq '.body // ""' >"$WORK/body.md"
awk '
  /<!-- perf-baseline:start -->/ { skip = 1; next }
  /<!-- perf-baseline:end -->/ { skip = 0; next }
  !skip { print }
' "$WORK/body.md" >"$WORK/body.clean.md"
awk '
  { lines[NR] = $0 }
  END {
    n = NR
    while (n > 0 && lines[n] ~ /^[[:space:]]*$/) n--
    for (i = 1; i <= n; i++) print lines[i]
  }
' "$WORK/body.clean.md" >"$WORK/body.trim.md"
{
  if [ -s "$WORK/body.trim.md" ]; then
    cat "$WORK/body.trim.md"
    printf '\n'
  fi
  cat "$summary"
} >"$WORK/notes.md"
gh release edit "$tag" --notes-file "$WORK/notes.md"

echo "perf-baseline: v$VERSION 完成（回退=$reg_count 改善=$imp_count obs=$obs_verdict zero_gc=$zero_gc_zero/$zero_gc_total）" >&2

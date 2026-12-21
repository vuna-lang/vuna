#!/usr/bin/env bash
# 发布后性能基线：下载该版本的发布物，用发布物里的 vuna 跑 programs + artifacts
# （native），对比最近一个带基线的历史 Release，上传读数资产并更新 Release 说明。
# 零 GC 进度从同一次 programs 读数派生，不额外跑基准。
#
# 用法（仓库根目录；需要 gh 已认证，CI 在 `nix develop` 里跑）：
#   bash scripts/release/perf-baseline.sh --version VERSION [--repo DIR] [--force]
#
# 资产（挂在 Release 上）：
#   readings-<version>-programs.json
#   readings-<version>-artifacts.json
#   readings-<version>-zero-gc.json      native 稳态分配 / 回收次数与 zero-gc 状态
#   readings-<version>-manifest.json     记录发布物摘要/编译器摘要/各资产 sha256/runner
#
# manifest 最后上传，作为「该版本基线完整」的标记；`--force` 才覆盖已存在的基线。
# 本脚本只把回归写进摘要，不因 bench --check 的 WARN/FAIL 退出（发布已不可回滚）。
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

for tool in gh jq git tar zstd sha256sum awk sort wc uname getconf; do
  command -v "$tool" >/dev/null 2>&1 || die "缺少工具 $tool"
done

tag="v$VERSION"
manifest_name="readings-$VERSION-manifest.json"
programs_asset="readings-$VERSION-programs.json"
artifacts_asset="readings-$VERSION-artifacts.json"
zero_gc_asset="readings-$VERSION-zero-gc.json"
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
# alpha.0-8 的发布归档叫 vuna-*；alpha.9-10 只有 vunac-*；alpha.11 起统一为 vuna-*。
asset=""
for candidate in "vuna-$VERSION-x86_64-linux.tar.zst" "vunac-$VERSION-x86_64-linux.tar.zst"; do
  if printf '%s' "$release_assets" |
    jq -e --arg n "$candidate" 'any(.assets[]; .name == $n)' >/dev/null; then
    asset=$candidate
    break
  fi
done
[ -n "$asset" ] || die "Release $tag 没有 vuna-* 或 vunac-* 的发布归档"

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
# 旧发布物（alpha.0-8）保留 Nix store 的只读权限，解包后先加写权限才能清理临时目录。
chmod -R u+w "$WORK/unpack"
# 统一二进制是 bin/vuna；alpha.9-10 的编译器归档只有 bin/vunac。
if [ -x "$WORK/unpack/bin/vuna" ]; then
  VUNA_BIN="$WORK/unpack/bin/vuna"
elif [ -x "$WORK/unpack/bin/vunac" ]; then
  VUNA_BIN="$WORK/unpack/bin/vunac"
else
  die "发布物缺少可执行的 bin/vuna 或 bin/vunac"
fi
version_file=""
if [ -f "$WORK/unpack/lib/vuna/build-version" ]; then
  version_file="$WORK/unpack/lib/vuna/build-version"
elif [ -f "$WORK/unpack/build-version" ]; then
  version_file="$WORK/unpack/build-version"
fi
[ -n "$version_file" ] || die "发布物缺少 build-version"
build_version=$(head -n 1 "$version_file" | tr -d '\r\n')
case "$build_version" in
  "$VERSION" | "$VERSION"+* | "$VERSION".* | "$VERSION"-*) ;;
  *) die "发布物 build-version=$build_version 与版本 $VERSION 不一致" ;;
esac
compiler_sha256=$(sha256sum "$VUNA_BIN" | awk '{ print $1 }')

find_previous_baseline() {
  local current_tag=$tag
  local -a tags=() prev_tags=()
  local seen=0 t i pt pv pm assets
  mapfile -t tags < <(git tag -l 'v[0-9]*' | LC_ALL=C sort -V)
  for t in "${tags[@]}"; do
    if [ "$t" = "$current_tag" ]; then
      seen=1
      break
    fi
    prev_tags+=("$t")
  done
  [ "$seen" = 1 ] || die "git tag 中没有 $current_tag"
  legacy_assets=$(gh release view "$legacy_release" --json assets 2>/dev/null || printf '{"assets":[]}')
  for ((i = ${#prev_tags[@]} - 1; i >= 0; i--)); do
    pt=${prev_tags[$i]}
    pv=${pt#v}
    pm="readings-$pv-manifest.json"
    if assets=$(gh release view "$pt" --json assets 2>/dev/null) &&
      printf '%s' "$assets" | jq -e --arg n "$pm" 'any(.assets[]; .name == $n)' >/dev/null; then
      prev_tag=$pt
      prev_version=$pv
      prev_assets_release=$pt
      return 0
    fi
    if printf '%s' "$legacy_assets" | jq -e --arg n "$pm" 'any(.assets[]; .name == $n)' >/dev/null; then
      prev_tag=$pt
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
prev_artifacts=""

if find_previous_baseline; then
  echo "perf-baseline: 对比上一版 $prev_tag（资产在 $prev_assets_release）" >&2
  gh release download "$prev_assets_release" \
    --pattern "readings-$prev_version-manifest.json" \
    --pattern "readings-$prev_version-programs.json" \
    --pattern "readings-$prev_version-artifacts.json" \
    --dir "$WORK/prev"
  prev_manifest="$WORK/prev/readings-$prev_version-manifest.json"
  prev_programs="$WORK/prev/readings-$prev_version-programs.json"
  prev_artifacts="$WORK/prev/readings-$prev_version-artifacts.json"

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
  verify_asset "readings-$prev_version-artifacts.json" "$prev_artifacts"
  sh "$script_root/bench/zero-gc.sh" "$prev_programs" \
    --json-out "$WORK/prev/zero-gc-cases.json" >/dev/null
else
  echo "perf-baseline: 没有更早的基线资产，本次记为首个基线" >&2
fi

out_programs="$WORK/out/$programs_asset"
out_artifacts="$WORK/out/$artifacts_asset"
out_zero_gc="$WORK/out/$zero_gc_asset"
zero_gc_cases="$WORK/current-zero-gc-cases.json"
zero_gc_diff="$WORK/zero-gc-diff.json"
programs_log="$WORK/programs.log"
artifacts_log="$WORK/artifacts.log"

# alpha.0-2 的基准套件不兼容：programs 的手写 OCaml 对照在新 OCaml 上因 lsl 63 语义
# 与旧 golden 不一致；artifacts 的 mods 依赖解析会在旧 base manifest 上失败。这三版
# 统一改用首个去 OCaml 对照的 schema 8 基准套件（alpha.3）；alpha.3 的 artifacts
# self 会编译 alpha.3 自己的编译器源码，旧 release 二进制编不过，所以跳过 self。
programs_repo=$REPO
programs_bench_tag=$tag
artifacts_repo=$REPO
artifacts_bench_tag=$tag
artifacts_quick=0
if grep -q 'OCAMLOPT_BIN' "$REPO/bench/run.sh"; then
  compat_tag="v0.1.0-alpha.3"
  git rev-parse -q --verify "$compat_tag^{commit}" >/dev/null ||
    die "旧 bench 脚本需要兼容基准源 $compat_tag（本地缺 tag）"
  programs_repo="$WORK/bench-src"
  mkdir -p "$programs_repo"
  git archive "$compat_tag" | tar -x -C "$programs_repo"
  programs_bench_tag=$compat_tag
  artifacts_repo="$programs_repo"
  artifacts_bench_tag=$compat_tag
  artifacts_quick=1
fi
# alpha.3-10 的 artifacts self 编译编译器源码时需要 Nix 生成的 CoreState/CoreSurface
# （VUNA_CORE_STATE），这里没有该构建期产物，跳过 self。
if grep -q 'VUNA_CORE_STATE' "$artifacts_repo/bench/artifact.sh"; then
  artifacts_quick=1
fi
# 五包 workspace 之后（alpha.11+）bench/artifacts 的单文件用例位于 workspace 内，
# 编译器会同时注入 workspace 成员 prelude/base 与自身 vuna home 的内置库，报重复包名/歧义模块。
# artifacts 改在去掉根 workspace manifest 的临时源树里跑；各包自己的 manifest 保留。
if [ "$artifacts_repo" = "$REPO" ] && grep -q '"packages/vuna"' "$REPO/vuna.toml" 2>/dev/null; then
  artifacts_repo="$WORK/art-src"
  artifacts_bench_tag=$tag
  mkdir -p "$artifacts_repo"
  git archive "$tag" | tar -x -C "$artifacts_repo"
  rm -f "$artifacts_repo/vuna.toml"
fi

artifacts_args=(--compiler "$VUNA_BIN" --target native --runs 3 --json "$out_artifacts")
if [ "$artifacts_quick" = 1 ]; then
  artifacts_args+=(--quick)
fi
if [ -n "$prev_artifacts" ]; then
  artifacts_args+=(--check --baseline "$prev_artifacts")
fi

list_programs() {
  local repo=$1
  (cd "$repo" && bash bench/run.sh --compiler "$VUNA_BIN" --list 2>/dev/null) |
    awk 'NR > 1 && NF && $1 != "benchmark" { print $1 }'
}

skipped_programs=""
run_programs() {
  local attempt=0 failed args name repo_bench
  local -a all=()
  while :; do
    attempt=$((attempt + 1))
    [ "$attempt" -le 20 ] || die "programs 基准连续失败，无法收敛"
    repo_bench="$programs_repo/bench/run.sh"
    args=(--compiler "$VUNA_BIN" --target native --runs 5 --warmup 2 --json "$out_programs")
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
    if [ -n "$prev_programs" ]; then
      args+=(--check --baseline "$prev_programs")
      if grep -q -- '--ratio-only' "$repo_bench"; then
        args+=(--ratio-only)
      fi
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
      echo "perf-baseline: programs 跳过失败的旧基准 $failed" >&2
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
sh "$script_root/bench/zero-gc.sh" "$out_programs" --json-out "$zero_gc_cases" >/dev/null

echo "== artifacts（native，3 runs）==" >&2
artifacts_rc=0
run_suite_in "$artifacts_repo" "$artifacts_log" bash bench/artifact.sh "${artifacts_args[@]}" || artifacts_rc=$?
jq -e . "$out_artifacts" >/dev/null 2>&1 || die "artifacts 基准没有产出有效 JSON（exit $artifacts_rc）"

verdict_of() {
  local log=$1 fallback=$2 found
  found=$(grep -o 'PERF-CHECK-[A-Z-]*' "$log" | tail -n 1 || true)
  if [ -n "$found" ]; then printf '%s' "$found"; else printf '%s' "$fallback"; fi
}
if [ -n "$prev_programs" ]; then
  programs_verdict=$(verdict_of "$programs_log" "exit-$programs_rc")
  artifacts_verdict=$(verdict_of "$artifacts_log" "exit-$artifacts_rc")
else
  programs_verdict="首个基线"
  artifacts_verdict="首个基线"
fi

timestamp=$(date -u +%Y-%m-%dT%H:%M:%SZ)
arch=$(uname -m)
nproc=$(getconf _NPROCESSORS_ONLN 2>/dev/null || printf 'unknown')
runner_image=${ImageOS:-unknown}
run_url=""
if [ -n "${GITHUB_SERVER_URL:-}" ] && [ -n "${GITHUB_REPOSITORY:-}" ] && [ -n "${GITHUB_RUN_ID:-}" ]; then
  run_url="${GITHUB_SERVER_URL}/${GITHUB_REPOSITORY}/actions/runs/${GITHUB_RUN_ID}"
fi

format_cell() { # cur base（base 为空或 0 表示没有上一版）
  local cur=$1 base=$2
  if [ -z "$base" ] || [ "$base" = 0 ]; then
    printf '%s' "$cur"
  else
    awk -v c="$cur" -v b="$base" 'BEGIN { printf "%s (%+.1f%%)", c, (c - b) / b * 100 }'
  fi
}

emit_artifact_rows() {
  local c text_cur text_base bin_cur bin_base
  if [ -n "$prev_artifacts" ]; then
    while IFS=$'\t' read -r c text_cur text_base bin_cur bin_base; do
      printf '| %s | %s | %s |\n' "$c" \
        "$(format_cell "$text_cur" "$text_base")" "$(format_cell "$bin_cur" "$bin_base")"
    done < <(jq -r --slurpfile old "$prev_artifacts" '
      .cases | to_entries[]
      | .key as $c | .value.targets.native as $t
      | ($old[0].cases[$c].targets.native // null) as $b
      | [
          $c,
          ($t.artifact.bytes | tostring),
          (if $b == null then "" else ($b.artifact.bytes | tostring) end),
          ($t.binary.bytes | tostring),
          (if $b == null then "" else ($b.binary.bytes | tostring) end)
        ] | @tsv
    ' "$out_artifacts")
  else
    while IFS=$'\t' read -r c text_cur bin_cur; do
      printf '| %s | %s | %s |\n' "$c" "$(format_cell "$text_cur" "")" "$(format_cell "$bin_cur" "")"
    done < <(jq -r '
      .cases | to_entries[]
      | [.key, (.value.targets.native.artifact.bytes | tostring),
         (.value.targets.native.binary.bytes | tostring)] | @tsv
    ' "$out_artifacts")
  fi
}

summary="$WORK/summary.md"
runtime_total=0
reg_count=0
imp_count=0
if [ -n "$prev_programs" ]; then
  runtime_total=$(jq -r --slurpfile old "$prev_programs" '
    .benchmarks as $cur | ($old[0].benchmarks // {}) as $old
    | [
        $cur | to_entries[] | .key as $name
        | .value.ratios.native as $r
        | ["cpu_vs_c", "rss_vs_c"][] as $k
        | ($r[$k] // null) as $c
        | ($old[$name].ratios.native[$k] // null) as $b
        | select(($c | type) == "number" and ($b | type) == "number" and $b > 0)
      ] | length
  ' "$out_programs")
  jq -r --slurpfile old "$prev_programs" '
    .benchmarks as $cur | ($old[0].benchmarks // {}) as $old
    | $cur | to_entries[] | .key as $name
    | .value.ratios.native as $r
    | ["cpu_vs_c", "rss_vs_c"][] as $k
    | ($r[$k] // null) as $c
    | ($old[$name].ratios.native[$k] // null) as $b
    | select(($c | type) == "number" and ($b | type) == "number" and $b > 0)
    | (((($c - $b) / $b * 100) * 10 | round) / 10) as $d
    | select($d >= 20 or $d <= -20)
    | [$name, ($k | sub("_vs_c$"; "")), ($b | tostring), ($c | tostring), ($d | tostring)]
    | @tsv
  ' "$out_programs" >"$WORK/runtime.tsv"
  reg_count=$(awk -F '\t' '$5 >= 20 { n++ } END { print n + 0 }' "$WORK/runtime.tsv")
  imp_count=$(awk -F '\t' '$5 <= -20 { n++ } END { print n + 0 }' "$WORK/runtime.tsv")
fi

emit_runtime_rows() {
  local mode=$1
  if [ "$mode" = regress ]; then
    awk -F '\t' '$5 >= 20' "$WORK/runtime.tsv" |
      LC_ALL=C sort -t $'\t' -k5,5nr |
      awk -F '\t' 'NR <= 8 { printf "| %s | %s | %.2fx | %.2fx | %+.1f%% |\n", $1, $2, $3, $4, $5 }'
  else
    awk -F '\t' '$5 <= -20' "$WORK/runtime.tsv" |
      LC_ALL=C sort -t $'\t' -k5,5n |
      awk -F '\t' 'NR <= 8 { printf "| %s | %s | %.2fx | %.2fx | %+.1f%% |\n", $1, $2, $3, $4, $5 }'
  fi
}

zero_gc_total=$(jq -r '.cases | length' "$zero_gc_cases")
zero_gc_zero=$(jq -r '[.cases[] | select(.status == "zero-gc")] | length' "$zero_gc_cases")
zero_gc_alloc=$(jq -r '[.cases[] | select(.status == "allocates")] | length' "$zero_gc_cases")
zero_gc_na=$(jq -r '[.cases[] | select(.status == "n/a")] | length' "$zero_gc_cases")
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
        removed: ($removed | length),
        common_measured: ($measured | length),
        common_lost_data: ($lost_data | length),
        common_gained_data: ($gained_data | length),
        common_zero_old: ([$measured[] | select(.o.status == "zero-gc")] | length),
        common_zero_cur: ([$measured[] | select(.c.status == "zero-gc")] | length),
        common_alloc_cases: ($paired | length),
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
fi

emit_zero_gc_transition_rows() { # new_zero | lost_zero
  local kind=$1
  jq -r --arg k "$kind" '
    .[$k][] | [
      .name,
      (if $k == "new_zero" then .old_status else .cur_status end),
      ((if $k == "new_zero" then .old_bytes else .cur_bytes end) // "-" | tostring)
    ] | @tsv
  ' "$zero_gc_diff" | awk -F '\t' 'NR <= 8 { printf "| %s | %s | %s |\n", $1, $2, $3 }'
}

emit_zero_gc_change_rows() { # reduced | increased
  local kind=$1
  jq -r --arg k "$kind" '
    .[$k][] | [
      .name, (.old | tostring), (.cur | tostring), (.delta | tostring),
      (if .pct == null then "" else (.pct | tostring) end)
    ] | @tsv
  ' "$zero_gc_diff" | awk -F '\t' '
    NR <= 8 {
      if ($5 == "") printf "| %s | %s | %s | %+.0f |\n", $1, $2, $3, $4
      else printf "| %s | %s | %s | %+.0f (%+.1f%%) |\n", $1, $2, $3, $4, $5
    }'
}

{
  echo '<!-- perf-baseline:start -->'
  echo '## 性能基线'
  echo
  echo "- 编译器：\`v$VERSION\`（commit \`${commit:0:12}\`，build-version \`$build_version\`）"
  if [ "$assets_release" = "$tag" ]; then
    echo "- 基线资产：\`$programs_asset\`、\`$artifacts_asset\`、\`$zero_gc_asset\`、\`$manifest_name\`"
  else
    server_url=${GITHUB_SERVER_URL:-https://github.com}
    echo "- 基线资产：旧发布不可变，存于 [\`$assets_release\`](${server_url}/${repo_slug}/releases/tag/$assets_release)：\`$programs_asset\`、\`$artifacts_asset\`、\`$zero_gc_asset\`、\`$manifest_name\`"
  fi
  if [ -n "$prev_version" ]; then
    echo "- 对比版本：\`v$prev_version\` → \`v$VERSION\`（只列跨机器可比指标；绝对耗时见资产 JSON）"
  else
    echo "- 对比版本：无（本版是首个基线）"
  fi
  echo "- 对比检查：programs=\`$programs_verdict\`，artifacts=\`$artifacts_verdict\`"
  if [ -n "$skipped_programs" ]; then
    echo "- 跳过 programs 基准：\`$skipped_programs\`（旧编译器无法通过该基准，详见 manifest）"
  fi
  echo
  echo '### 产物尺寸'
  echo
  echo "| 用例 | \`.s\` 字节 | 二进制字节 |"
  echo '| --- | ---: | ---: |'
  emit_artifact_rows
  echo
  echo '### 运行时（native，相对手写 C）'
  echo
  echo "\`cpu_vs_c\` / \`rss_vs_c\` 越低越好；下表只列变化超过 ±20% 的项（各最多 8 条），完整数据见资产 JSON。"
  echo
  if [ -z "$prev_programs" ]; then
    echo '无上一版基线，下一版起展示变化。'
  elif [ "$runtime_total" -eq 0 ]; then
    echo '没有可比的 CPU / RSS ratio 项。'
  elif [ "$reg_count" -eq 0 ] && [ "$imp_count" -eq 0 ]; then
    echo "无超过 ±20% 的项（共比较 $runtime_total 项）。"
  else
    echo "共比较 $runtime_total 项：回退 ≥20% $reg_count 项，改善 ≥20% $imp_count 项。"
    echo
    if [ "$reg_count" -gt 0 ]; then
      echo '| 回退 | 指标 | 上版 | 本版 | 变化 |'
      echo '| --- | --- | ---: | ---: | ---: |'
      emit_runtime_rows regress
      echo
    fi
    if [ "$imp_count" -gt 0 ]; then
      echo '| 改善 | 指标 | 上版 | 本版 | 变化 |'
      echo '| --- | --- | ---: | ---: | ---: |'
      emit_runtime_rows improve
      echo
    fi
  fi
  echo
  echo '### 零 GC 进度'
  echo
  echo "\`native\` 稳态口径（入口之后到退出）；共 $zero_gc_total 项：\`zero-gc\` $zero_gc_zero、\`allocates\` $zero_gc_alloc、\`n/a\` $zero_gc_na。"
  echo
  if [ -z "$prev_programs" ]; then
    echo '无上一版基线，下一版起展示零 GC 变化。'
  else
    zg_common=$(jq -r '.common' "$zero_gc_diff")
    zg_measured=$(jq -r '.common_measured' "$zero_gc_diff")
    zg_added=$(jq -r '.added' "$zero_gc_diff")
    zg_removed=$(jq -r '.removed' "$zero_gc_diff")
    zg_lost_data=$(jq -r '.common_lost_data' "$zero_gc_diff")
    zg_gained_data=$(jq -r '.common_gained_data' "$zero_gc_diff")
    zg_zero_old=$(jq -r '.common_zero_old' "$zero_gc_diff")
    zg_zero_cur=$(jq -r '.common_zero_cur' "$zero_gc_diff")
    zg_alloc_cases=$(jq -r '.common_alloc_cases' "$zero_gc_diff")
    zg_sum_old=$(jq -r '.common_alloc_old' "$zero_gc_diff")
    zg_sum_cur=$(jq -r '.common_alloc_cur' "$zero_gc_diff")
    echo "- 对比版本：\`v$prev_version\` → \`v$VERSION\`（共同用例 $zg_common 项，其中双边可测 $zg_measured 项，新增 $zg_added 项、移除 $zg_removed 项）"
    if [ "$zg_measured" -eq 0 ]; then
      echo '- 零 GC 进度：没有同时具备 GC 读数的共同用例，无法与上一版比较。'
    else
      zg_zero_delta=$(printf '%+d' "$((zg_zero_cur - zg_zero_old))")
      echo "- 零 GC 用例（双边可测共同用例）：$zg_zero_old → $zg_zero_cur（$zg_zero_delta）"
      if [ "$zg_alloc_cases" -gt 0 ]; then
        zg_sum_delta=$(awk -v c="$zg_sum_cur" -v o="$zg_sum_old" 'BEGIN { printf "%+.0f", c - o }')
        zg_sum_pct=$(awk -v c="$zg_sum_cur" -v o="$zg_sum_old" 'BEGIN {
          if (o > 0) printf "%+.1f%%", (c - o) / o * 100
          else printf "-"
        }')
        echo "- 共同用例稳态分配合计（双边可测 $zg_alloc_cases 项）：$zg_sum_old → $zg_sum_cur 字节（$zg_sum_delta 字节，$zg_sum_pct）"
      fi
      if [ "$zg_lost_data" -gt 0 ] || [ "$zg_gained_data" -gt 0 ]; then
        echo "- 读数变化：上版有读数 / 本版 n/a $zg_lost_data 项；上版 n/a / 本版有读数 $zg_gained_data 项（不计入零 GC 状态与分配合计）"
      fi
      zg_new_n=$(jq -r '.new_zero | length' "$zero_gc_diff")
      zg_lost_n=$(jq -r '.lost_zero | length' "$zero_gc_diff")
      zg_reduced_n=$(jq -r '.reduced | length' "$zero_gc_diff")
      zg_increased_n=$(jq -r '.increased | length' "$zero_gc_diff")
      if [ "$zg_new_n" -eq 0 ] && [ "$zg_lost_n" -eq 0 ] &&
        [ "$zg_reduced_n" -eq 0 ] && [ "$zg_increased_n" -eq 0 ]; then
        echo
        echo '双边可测共同用例的零 GC 状态与稳态分配均无变化。'
      else
        echo
        echo '仅列有变化的双边可测共同用例（每表最多 8 条，完整数据见资产 JSON）。'
        if [ "$zg_new_n" -gt 0 ]; then
          echo
          echo "**新进入零 GC（$zg_new_n 项）**"
          echo
          echo '| 用例 | 上版状态 | 上版稳态字节 |'
          echo '| --- | --- | ---: |'
          emit_zero_gc_transition_rows new_zero
        fi
        if [ "$zg_lost_n" -gt 0 ]; then
          echo
          echo "**退出零 GC（$zg_lost_n 项）**"
          echo
          echo '| 用例 | 本版状态 | 本版稳态字节 |'
          echo '| --- | --- | ---: |'
          emit_zero_gc_transition_rows lost_zero
        fi
        if [ "$zg_reduced_n" -gt 0 ]; then
          echo
          echo "**稳态分配减少（$zg_reduced_n 项）**"
          echo
          echo '| 用例 | 上版稳态字节 | 本版稳态字节 | 变化 |'
          echo '| --- | ---: | ---: | ---: |'
          emit_zero_gc_change_rows reduced
        fi
        if [ "$zg_increased_n" -gt 0 ]; then
          echo
          echo "**稳态分配增加（$zg_increased_n 项）**"
          echo
          echo '| 用例 | 上版稳态字节 | 本版稳态字节 | 变化 |'
          echo '| --- | ---: | ---: | ---: |'
          emit_zero_gc_change_rows increased
        fi
      fi
    fi
  fi
  echo
  echo "完整读数见 \`$zero_gc_asset\`。"
  echo '<!-- perf-baseline:end -->'
} >"$summary"

programs_sha256=$(sha256sum "$out_programs" | awk '{ print $1 }')
artifacts_sha256=$(sha256sum "$out_artifacts" | awk '{ print $1 }')
jq -n \
  --arg version "$VERSION" \
  --arg tag "$tag" \
  --arg commit "$commit" \
  --arg compiler_sha256 "$compiler_sha256" \
  --arg p_name "$programs_asset" \
  --arg p_sha "$programs_sha256" \
  --arg prev_version "$prev_version" \
  --arg prev_assets_release "$prev_assets_release" \
  --arg timestamp "$timestamp" \
  --slurpfile zg "$zero_gc_cases" \
  '{
    schema: "zero-gc-baseline 1",
    version: $version,
    tag: $tag,
    commit: $commit,
    compiler_sha256: $compiler_sha256,
    source: { name: $p_name, sha256: $p_sha },
    baseline: (if $prev_version == "" then null else { version: $prev_version, tag: ("v" + $prev_version), assets_release: $prev_assets_release } end),
    timestamp: $timestamp,
    summary: {
      total: ($zg[0].cases | length),
      zero_gc: ([$zg[0].cases[] | select(.status == "zero-gc")] | length),
      allocates: ([$zg[0].cases[] | select(.status == "allocates")] | length),
      na: ([$zg[0].cases[] | select(.status == "n/a")] | length)
    },
    cases: $zg[0].cases
  }' >"$out_zero_gc"
zero_gc_sha256=$(sha256sum "$out_zero_gc" | awk '{ print $1 }')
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
  --arg prev_version "$prev_version" \
  --arg prev_assets_release "$prev_assets_release" \
  --arg p_name "$programs_asset" \
  --arg p_sha "$programs_sha256" \
  --arg p_tag "$programs_bench_tag" \
  --arg a_name "$artifacts_asset" \
  --arg a_sha "$artifacts_sha256" \
  --arg a_tag "$artifacts_bench_tag" \
  --arg a_quick "$artifacts_quick" \
  --arg z_name "$zero_gc_asset" \
  --arg z_sha "$zero_gc_sha256" \
  --arg p_skipped "$skipped_programs" \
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
    baseline: (if $prev_version == "" then null else { version: $prev_version, tag: ("v" + $prev_version), assets_release: $prev_assets_release } end),
    assets: [
      { name: $p_name, sha256: $p_sha },
      { name: $a_name, sha256: $a_sha },
      { name: $z_name, sha256: $z_sha }
    ],
    config: {
      programs: { target: "native", runs: 5, warmup: 2, mode: "ratio-only", source_tag: $p_tag, skipped: ($p_skipped | split(", ") | map(select(. != ""))) },
      artifacts: { target: "native", runs: 3, source_tag: $a_tag, quick: ($a_quick == "1") }
    },
    runner: { image: $runner_image, arch: $arch, nproc: $nproc },
    timestamp: $timestamp,
    workflow_run: (if $run_url == "" then null else $run_url end)
  }' >"$WORK/out/$manifest_name"

echo "== 性能基线摘要 =="
cat "$summary"

echo "== 上传 $assets_release 基线资产 ==" >&2
gh release upload "$assets_release" "$out_programs" "$out_artifacts" "$out_zero_gc" --clobber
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

echo "perf-baseline: v$VERSION 完成（programs=$programs_verdict artifacts=$artifacts_verdict zero_gc=$zero_gc_zero/$zero_gc_total）" >&2

#!/usr/bin/env bash
# 分区 CI 统计：按 `side`（compiler / tools / both）汇总最近一个窗口的 verify 运行。
#
# 数据来自 plan job 上传的 `ci-scope` artifact（profile / side / warm / 估算 / items），
# 时长来自 `gh run view <id> --json jobs`（每个 job 的 startedAt / completedAt）。
#
# 用法:
#   scripts/github/ci-scope.sh week [--days N] [--json]
#
# 输出（文本）：每个 side 的运行数、跨区占比、中位墙钟、中位排队时间（job 从 run 创建到
# 开始）。`--json` 输出一行 JSON，便于贴进 issue / 决策记录。
set -euo pipefail

REPO=${REPO:-vuna-lang/vuna}
DAYS=7
JSON=0
while [ $# -gt 0 ]; do
  case $1 in
    week) shift ;;
    --days)
      DAYS=${2:?--days 需要参数}
      shift 2
      ;;
    --json)
      JSON=1
      shift
      ;;
    -h | --help)
      sed -n '2,12p' "$0" | sed 's/^# \{0,1\}//'
      exit 0
      ;;
    *)
      echo "ci-scope: 未知参数 $1" >&2
      exit 2
      ;;
  esac
done

command -v gh >/dev/null 2>&1 || {
  echo "ci-scope: 需要 gh" >&2
  exit 2
}
command -v jq >/dev/null 2>&1 || {
  echo "ci-scope: 需要 jq" >&2
  exit 2
}

cutoff=$(jq -nr --argjson days "$DAYS" 'now - ($days * 86400) | floor')

tmp=$(mktemp -d "${TMPDIR:-/tmp}/ci-scope.XXXXXX")
trap 'rm -rf "$tmp"' EXIT

# 1) 取窗口内的 ci-scope artifact（每个 verify run 一个）。
gh api --paginate "repos/$REPO/actions/artifacts?name=ci-scope&per_page=100" \
  --jq '.artifacts[] | [.workflow_run.id, .created_at, .archive_download_url] | @tsv' >"$tmp/artifacts.tsv"

: >"$tmp/runs.jsonl"
while IFS=$'\t' read -r run created url; do
  [ -n "${run:-}" ] || continue
  created_epoch=$(date -d "$created" +%s 2>/dev/null || echo 0)
  [ "$created_epoch" -ge "$cutoff" ] || continue
  if ! gh api "$url" >"$tmp/a.zip" 2>/dev/null; then
    continue
  fi
  payload=$(unzip -p "$tmp/a.zip" ci-scope.json 2>/dev/null || true)
  [ -n "$payload" ] || continue
  # 排队/墙钟要用 run 自己的时间戳：artifact 的 `created_at` 是 plan job 末尾上传时的时间，
  # 拿它算「run 创建 → job 开始」只会得到负数。
  meta=$(gh api "repos/$REPO/actions/runs/$run" \
    --jq '{created: .created_at, started: (.run_started_at // .created_at)}' 2>/dev/null || echo '{}')
  jobs=$(gh api "repos/$REPO/actions/runs/$run/jobs?per_page=100" \
    --jq '[.jobs[] | {started: (.started_at // .created_at), done: (.completed_at // .started_at)}]' 2>/dev/null || echo '[]')
  jq -cn --argjson run "$run" --arg created "$created" --argjson meta "$meta" --argjson scope "$payload" --argjson jobs "$jobs" \
    '$scope + {run: $run, artifactCreatedAt: $created, createdAt: ($meta.created // $created), startedAt: ($meta.started // $created), jobs: $jobs}' >>"$tmp/runs.jsonl"
done <"$tmp/artifacts.tsv"

if [ ! -s "$tmp/runs.jsonl" ]; then
  echo "ci-scope: 最近 ${DAYS} 天没有带 ci-scope artifact 的 verify 运行" >&2
  exit 1
fi

jq -s --argjson days "$DAYS" '
  def median:
    sort as $s
    | if ($s | length) == 0 then null
      else $s[((($s | length) / 2) | floor)] end;
  # 时间戳缺失（job 还没开始）时按 0 处理，避免 `fromdateiso8601` 拿到 null。
  def epoch: if type == "string" then fromdateiso8601 else null end;
  # 最早的 job 开始 / 最晚的 job 结束（run 级时间戳）。
  def firstStart: [.jobs[]? | .started] | map(epoch) | map(select(. != null)) | min;
  def lastDone: [.jobs[]? | .done] | map(epoch) | map(select(. != null)) | max;
  # 墙钟 = run 开始到最晚 job 结束（并行 job 不重复计算）。
  def wall:
    (.startedAt | epoch) as $s
    | lastDone as $e
    | if $s == null or $e == null then 0 else $e - $s end
    | if . < 0 then 0 else . end;
  # 排队 = run 创建到最早 job 开始。
  def queue:
    (.createdAt | epoch) as $c
    | firstStart as $s
    | if $c == null or $s == null then 0 else $s - $c end
    | if . < 0 then 0 else . end;
  . as $runs
  | ($runs | group_by(.side)) as $groups
  | {
      days: $days,
      runs: ($runs | length),
      bothRatio: (($runs | map(select(.side == "both")) | length) / ($runs | length)),
      sides: ($groups | map({
        side: .[0].side,
        runs: length,
        warm: (map(.warm) | unique),
        medianEstimateSeconds: (map(.estimatedSeconds) | median),
        medianWallSeconds: (map(wall) | median),
        medianQueueSeconds: (map(queue) | median)
      }))
    }
' "$tmp/runs.jsonl" >"$tmp/report.json"

if [ "$JSON" -eq 1 ]; then
  jq -c . "$tmp/report.json"
else
  jq -r '
    "分区 CI 统计（最近 \(.days) 天，\(.runs) 次运行，跨区占比 \(.bothRatio * 100 | floor)%）",
    "side\truns\twarm\t中位估算(s)\t中位墙钟(s)\t中位排队(s)",
    (.sides[] | "\(.side)\t\(.runs)\t\(.warm | join(","))\t\(.medianEstimateSeconds)\t\(.medianWallSeconds)\t\(.medianQueueSeconds)")
  ' "$tmp/report.json"
fi

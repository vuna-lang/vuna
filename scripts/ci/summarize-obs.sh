#!/bin/sh
# 汇总 VUNA_OBS 的 Chrome Trace Event JSONL（schema `vuna-obs 1`）。
#
# 用法: scripts/ci/summarize-obs.sh FILE_OR_DIR...
#   * 目录：汇总目录下所有 *.jsonl（编译器每个进程写一个 vuna-<pid>.jsonl）
#   * 文件：直接读取
# 输出按 span 名聚合的 count / total_ms / max_ms，以及 counter 求和（cache hit、
# direct defs 等）；无法解析的行跳过，不改变调用方退出码。
set -eu

[ $# -gt 0 ] || {
  echo "usage: summarize-obs.sh FILE_OR_DIR..." >&2
  exit 2
}

collect() {
  for arg in "$@"; do
    if [ -d "$arg" ]; then
      for f in "$arg"/*.jsonl; do
        if [ -f "$f" ]; then
          printf '%s\n' "$f"
        fi
      done
    elif [ -f "$arg" ]; then
      printf '%s\n' "$arg"
    fi
  done
  return 0
}

files=$(collect "$@")
if [ -z "$files" ]; then
  echo "obs-summary: no events"
  exit 0
fi

if ! command -v jq >/dev/null 2>&1; then
  echo "obs-summary: jq not available; skipped" >&2
  exit 0
fi

printf '%s\n' "$files" | while IFS= read -r f; do
  cat "$f"
done | jq -Rrn '
  reduce (inputs | fromjson?) as $e (
    {spans: {}, counters: {}};
    if ($e.ph // "") == "X" then
      ($e.name // "?") as $n
      | ($e.dur // 0) as $d
      | .spans[$n] = ((.spans[$n] // {count: 0, total_us: 0, max_us: 0})
          | .count += 1
          | .total_us += $d
          | .max_us = ([.max_us, $d] | max))
    elif ($e.ph // "") == "C" then
      ($e.name // "?") as $n
      | .counters[$n] = ((.counters[$n] // 0) + ($e.args.value // 0))
    else . end
  )
  | "obs-summary: spans (count total_ms max_ms):",
    (if (.spans | length) == 0 then
       "obs-summary:   (none)"
     else
       (.spans | to_entries
        | sort_by(-(.value.total_us), .key)
        | .[]
        | "obs-summary:   \(.key) count=\(.value.count) total_ms=\(.value.total_us / 1000) max_ms=\(.value.max_us / 1000)")
     end),
    "obs-summary: counters:",
    (if (.counters | length) == 0 then
       "obs-summary:   (none)"
     else
       (.counters | to_entries | sort_by(.key) | .[]
        | "obs-summary:   \(.key)=\(.value)")
     end)
'

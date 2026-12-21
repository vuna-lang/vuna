#!/bin/sh
# 零 GC 进度看板：读 `bench/run.sh --obs --json` 的观测报告（含 native.zero_gc 字段；
# 旧版 programs.json 从 gc.steady 现场派生），按稳态分配列出每个 case 的状态。
#
#   sh bench/zero-gc.sh REPORT.json [--json-out FILE]
#
# 状态：
#   zero-gc     启动之后分配 0 字节且没有回收（子集内的目标状态）
#   allocates   启动之后仍有分配（看 alloc_bytes / alloc_bytes_per_op）
#   n/a         该后端没有读数（wasm 不插桩；或程序没有堆）
#
# 这只读报告、不起构建；生成报告用：
#   nix develop -c bash bench/run.sh --obs --target native --json /tmp/obs.json
# 新版本的零 GC 状态已嵌入 obs 报告自身（native.zero_gc + summary.zero_gc）；
# 本脚本保留为纯渲染 / 旧版 programs.json 兼容派生入口（--json-out 仅供内部对比）。
set -eu

report=${1:?usage: zero-gc.sh REPORT.json [--json-out FILE]}
shift || true
json_out=""
while [ $# -gt 0 ]; do
  case $1 in
    --json-out)
      json_out=${2:?--json-out needs a path}
      shift 2
      ;;
    -h | --help)
      sed -n '2,13p' "$0" | sed 's/^# \{0,1\}//'
      exit 0
      ;;
    *)
      echo "zero-gc: unknown argument: $1" >&2
      exit 2
      ;;
  esac
done

command -v jq >/dev/null 2>&1 || {
  echo "zero-gc: jq is required" >&2
  exit 2
}

rows=$(jq -r '
  def zg_of:
    if (.zero_gc != null) then .zero_gc
    else
      (.gc.steady // {}) as $s
      | {steady_alloc_bytes: ($s.alloc_bytes // null),
         steady_alloc_bytes_per_op: ($s.alloc_bytes_per_op // null),
         collections_minor: ($s.collections_minor // null),
         collections_full: ($s.collections_full // null),
         status: (if ($s.alloc_bytes // null) == null then "n/a"
                  elif ($s.alloc_bytes == 0 and (($s.collections_minor // 0) == 0) and (($s.collections_full // 0) == 0)) then "zero-gc"
                  else "allocates" end)}
    end;
  .benchmarks | to_entries[] as $b
  | $b.value | to_entries[]
  | select(.key as $k | ["tier","timeout_ms","c_ref","ratios"] | index($k) | not)
  | .key as $t
  | (.value | zg_of) as $z
  | [
      $b.key,
      ($b.value.tier // "-"),
      $t,
      (if $z.steady_alloc_bytes == null then "-" else ($z.steady_alloc_bytes | tostring) end),
      (if $z.steady_alloc_bytes_per_op == null then "-" else ($z.steady_alloc_bytes_per_op | tostring) end),
      (if $z.collections_minor == null then "-" else ($z.collections_minor | tostring) end),
      (if $z.collections_full == null then "-" else ($z.collections_full | tostring) end),
      $z.status
    ] | @tsv
' "$report")

printf '%-18s %-5s %-10s %14s %14s %10s %8s %-10s\n' \
  benchmark tier backend steady_bytes steady_bytes/op coll_minor coll_full status
printf '%s\n' "$rows" | while IFS='	' read -r name tier target alloc op cmin cfull status; do
  printf '%-18s %-5s %-10s %14s %14s %10s %8s %-10s\n' \
    "$name" "$tier" "$target" "$alloc" "$op" "$cmin" "$cfull" "$status"
done

if [ -n "$json_out" ]; then
  printf '%s\n' "$rows" | jq -R -s '
    {"schema": "zero-gc-progress 1", "cases": (
      split("\n") | map(select(length > 0) | split("\t")
        | {name: .[0], tier: .[1], backend: .[2],
           steady_alloc_bytes: (if .[3] == "-" then null else (.[3] | tonumber) end),
           steady_alloc_bytes_per_op: (if .[4] == "-" then null else (.[4] | tonumber) end),
           collections_minor: (if .[5] == "-" then null else (.[5] | tonumber) end),
           collections_full: (if .[6] == "-" then null else (.[6] | tonumber) end),
           status: .[7]})
    )}' >"$json_out"
  echo "zero-gc: wrote $json_out" >&2
fi

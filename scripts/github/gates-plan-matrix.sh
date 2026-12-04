#!/usr/bin/env bash
# 把 `vuna-dev checks plan` 的输出折成 `suite` 的 matrix，并自校验计划完整性。
#
# 用法:
#   nix run .#vuna-dev -- checks plan --profile pr --matrix ... |
#     scripts/github/gates-plan-matrix.sh
#
# 从 stdin 读计划 JSON，写 `matrix=` / `suite=` 到 $GITHUB_OUTPUT，并把「门禁切分」
# 摘要追加到 $GITHUB_STEP_SUMMARY。
#
# matrix 元素是 {name, refs, jobs}：每项一个 runner，`refs` 是该 runner 上要跑的
# 全部 check 名，`jobs` 是片内并发。轻量检查（static / diag / single-pass …）合成
# 一个 core 项，与 area 切片、smoke 同批并行，不再串在 suite 之后。
set -euo pipefail

plan=$(cat)

matrix=$(printf '%s' "$plan" | jq -c '
  def shard($g; $n): [range(0; $n) | {name: "\($g)-\(.)", refs: "check:vuna-tests-\($g)-shard-\(.)", jobs: 1}];
  def one($r): {name: $r, refs: $r, jobs: 1};
  .core as $core
  | ($core | map(select((test("^check:vuna-tests-(gate|e2e)$") or test("^check:vuna-tests-pkg-shard-[0-9]+$")) | not))) as $rest
  | {item: (
      (if ($core | index("check:vuna-tests-gate")) then shard("gate"; 4) else [] end)
      + (if ($core | index("check:vuna-tests-e2e")) then shard("e2e"; 8) else [] end)
      + ([$core[] | select(test("^check:vuna-tests-pkg-shard-[0-9]+$")) | one(.)])
      + (.parallel | map(one(.)))
      + (if ($rest | length) > 0 then [{name: "core", refs: ($rest | join(" ")), jobs: 4}] else [] end)
    )}')

# 计划 → matrix 的自校验：轻量检查必须逐项进 core 项。上游输出断链 / 过滤规则
# 失配时这里失败，而不是让 `suite` 少跑一组检查后照样绿（gh#503 的口径）。
want=$(printf '%s' "$plan" | jq -r '[.core[] | select((test("^check:vuna-tests-(gate|e2e)$") or test("^check:vuna-tests-pkg-shard-[0-9]+$")) | not)] | sort | .[]')
got=$(printf '%s' "$matrix" | jq -r '[.item[] | select(.name == "core") | .refs | split(" ") | .[]] | sort | .[]')
if [ "$want" != "$got" ]; then
  echo "plan: 轻量检查在 matrix 中不完整。计划：${want} / matrix：${got}" >&2
  exit 1
fi

# 计划里的重件也必须在 matrix 中出现（除 gate/e2e 被切成 shard 名）。
missing=$(printf '%s' "$plan" | jq -r --argjson m "$matrix" '
  [.parallel[] | select(. as $r | ($m.item | map(.refs) | index($r)) == null)] | join(" ")')
if [ -n "$missing" ]; then
  echo "plan: 计划里的重件没进 matrix：${missing}" >&2
  exit 1
fi

# 包内测试分片不是 `parallel` 项，单独核对：计划里出现的 pkg shard 必须各自占一项。
missing_pkg_tests=$(printf '%s' "$plan" | jq -r --argjson m "$matrix" '
  [.core[] | select(test("^check:vuna-tests-pkg-shard-[0-9]+$"))
    | select(. as $r | ($m.item | map(.refs) | index($r)) == null)] | join(" ")')
if [ -n "$missing_pkg_tests" ]; then
  echo "plan: 包内测试分片没进 matrix：${missing_pkg_tests}" >&2
  exit 1
fi

suite=$(printf '%s' "$matrix" | jq '(.item | length) > 0')
# 空 matrix 不进 `strategy`：计划里没有重件时矩阵给一个占位，
# `suite` job 由调用方的 `if` 跳过。
if [ "$suite" != "true" ]; then
  matrix='{"item":[{"name":"none","refs":"","jobs":1}]}'
fi

echo "matrix=$matrix" >> "$GITHUB_OUTPUT"
echo "suite=$suite" >> "$GITHUB_OUTPUT"
{
  echo ""
  echo "## 门禁切分"
  echo
  echo "- matrix: \`$matrix\`"
} >> "$GITHUB_STEP_SUMMARY"

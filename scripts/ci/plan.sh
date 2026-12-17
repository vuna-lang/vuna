#!/usr/bin/env bash
# 门禁计划：把事件输入（标签、profile、base、并发上限）换成 `_verify.yml` 的矩阵与预热提示。
#
# 用法（仓库根目录，CI 里由 `_verify.yml` 的 plan 步骤调用）：
#   LABELS=... PROFILE=... [BASE_SHA=...] [MAX_JOBS=12] scripts/ci/plan.sh
#
# 产出：
#   .ci/plan.json         planner 的完整输出（jobs 分组、items、warm、side）
#   .ci/ci-scope.json     分区统计（发布侧按它复核矩阵规模）
#   $GITHUB_OUTPUT        matrix / empty / warm / side / native
#   $GITHUB_STEP_SUMMARY  plan 的摘要行与全文
#
# `type:*` / `bootstrap` 是 plan 唯一的非路径输入；路径维度由 `--changed` 在 plan 里用包图
# 计算。这里只读 git、`checks/` 登记表与 case 清单：用最小化的 `.#plan`（vuna-dev +
# vuna-test），不进 `.#check` 那个会拉 gdb / node / 工具链闭包的 shell。
set -euo pipefail

: "${PROFILE:?plan.sh 需要 PROFILE（pr / merge / main / bump）}"
LABELS=${LABELS:-}
BASE_SHA=${BASE_SHA:-}
# matrix 组上限：每个 job 都要独立的 runner、checkout 与预热；超出并发额度只会排队。
# 计划按估算 LPT 装箱，把全量 profile 的几十个 job 压到十来个，组内并行由 `jobs` 控。
MAX_JOBS=${MAX_JOBS:-12}
out=${GITHUB_OUTPUT:-/dev/stdout}
summary=${GITHUB_STEP_SUMMARY:-/dev/stdout}

root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
cd "$root"

read -r -a labels <<<"$LABELS"
args=()
for label in "${labels[@]}"; do args+=(--label "$label"); done
changed=()
if [ -n "$BASE_SHA" ]; then changed=(--changed "$BASE_SHA"); fi

mkdir -p .ci
nix develop .#plan -c vuna-dev verify plan --profile "$PROFILE" "${args[@]}" "${changed[@]}" \
  --max-jobs "$MAX_JOBS" --json >.ci/plan.json

# 装箱结果由 planner 给出（`groups`），CI 不再复制一份分组逻辑。
matrix=$(jq -c '{item: .groups}' .ci/plan.json)
warm=$(jq -r '.warm // "compiler"' .ci/plan.json)
side=$(jq -r '.side // ""' .ci/plan.json)
native=$(jq -r '[.items[] | select(.subject == "stage1")] | length > 0' .ci/plan.json)
case "$matrix" in
  *'"name":"none"'*) empty=true ;;
  *) empty=false ;;
esac

{
  echo "matrix=$matrix"
  echo "empty=$empty"
  echo "warm=$warm"
  echo "side=$side"
  echo "native=$native"
} >>"$out"

jq -c '{profile,side,warm,estimatedSeconds,items:(.items|length),jobs:(.groups|length)}' \
  .ci/plan.json >.ci/ci-scope.json
echo "=== verify profile=$PROFILE side=$side warm=$warm" >>"$summary"
cat .ci/plan.json >>"$summary"

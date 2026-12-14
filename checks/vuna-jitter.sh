#!/bin/sh
# checks.vuna-jitter：nightly 抖动探测。
#
# 从 `checks/ledger/costs.baseline` 取 top 20 慢 case，重复 N 次，输出 `jitter:` 行
# （runs / min / max / spread / flips）。失败可复现：每行带 case 名，重复种子由
# `VUNA_JITTER_SEED` 固定。
set -eu

OUT=${1:?usage: vuna-jitter.sh OUT}
: "${VUNA_TEST:?VUNA_TEST 未设置}"
: "${VUNA_DEV:?VUNA_DEV 未设置}"
: "${VUNA_BOOTSTRAP:?VUNA_BOOTSTRAP 未设置}"
VUNA_BASE=$PWD/packages/shared/base
export VUNA_BASE VUNA_DEV VUNA_BOOTSTRAP

state_root=$(mktemp -d "${TMPDIR:-/tmp}/vuna-jitter-state.XXXXXX")
export VUNA_PKG_STATE="$state_root/state"
mkdir -p "$VUNA_PKG_STATE"

REPEAT=${VUNA_JITTER_REPEAT:-5}
SEED=${VUNA_JITTER_SEED:-1}
JOBS=${VUNA_JITTER_JOBS:-${NIX_BUILD_CORES:-1}}
[ "$JOBS" -gt 0 ] 2>/dev/null || JOBS=1

# top 20：基线格式 `<id>\t<ms>`；跳过注释与非数字耗时。
TOP=$(awk -F'\t' '!/^#/ && NF >= 2 && $2 ~ /^[0-9]+$/ { print $2 "\t" $1 }' checks/ledger/costs.baseline \
  | sort -rn | head -20 | cut -f2 | sort -u)
[ -n "$TOP" ] || { echo "vuna-jitter: no costs baseline" >&2; exit 1; }

set --
for id in $TOP; do
  set -- "$@" --only "$id"
done

mkdir -p "$OUT"
"$VUNA_TEST" --all --no-pkg-tests --jobs "$JOBS" --repeat "$REPEAT" --seed "$SEED" "$@" \
  | tee "$OUT/jitter.log" \
  | grep '^jitter:' > "$OUT/jitter.tsv" || true

want=$(printf '%s\n' "$TOP" | wc -l | tr -d ' ')
got=$(wc -l < "$OUT/jitter.tsv" | tr -d ' ')
echo "vuna-jitter: top=$want jitter-rows=$got repeat=$REPEAT seed=$SEED" >&2
[ "$got" -ge "$want" ] || exit 1
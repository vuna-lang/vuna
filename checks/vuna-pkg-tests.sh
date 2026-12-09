#!/bin/sh
# checks.vuna-tests-pkg-shard-N：包内 typed 测试（`vuna test --all --pkg-tests-only`，
# 各包 test/Typed/*.vuna），按 `VUNA_TEST_SHARD=i/N` 分片。
#
# 与 suite 分开成独立 job：suite 分片只承担 corpus / cases，包内测试单独分片，既不挂在
# gate 的尾巴上串行，也不会被每个 suite shard 重复执行。
set -eu

OUT=${1:?usage: vuna-pkg-tests.sh OUT}
: "${VUNA:?VUNA 未设置}"
: "${VUNA_SEED:?VUNA_SEED 未设置}"
VUNA_BASE=$PWD/packages/base
export VUNA_BASE VUNA_SEED

VUNA_PKG_STATE=$(mktemp -d "${TMPDIR:-/tmp}/vuna-pkg-test-store.XXXXXX")
export VUNA_PKG_STATE

# 与 suite 同口径：把 Nix 预热的对象库（base / vunac 接口）拷进本次 run 的私有 store。
# 冷 store 会让 REPL 类型打印退化成 `Core.Int`、缓存命中用例全部显示 stale。
if [ -n "${VUNA_PKG_STATE_SEED:-}" ]; then
  old_ifs=$IFS
  IFS=':'
  for seed in $VUNA_PKG_STATE_SEED; do
    [ -d "$seed" ] || continue
    cp -a --reflink=auto --no-preserve=mode "$seed/." "$VUNA_PKG_STATE/"
  done
  IFS=$old_ifs
  chmod -R u+w "$VUNA_PKG_STATE"
fi

JOBS=${VUNA_TEST_JOBS:-${NIX_BUILD_CORES:-1}}
[ "$JOBS" -gt 0 ] 2>/dev/null || JOBS=1

# CI 分片：`--shard i/N` 仍是划分不是采样，各片并为完整包内测试集合。
SHARD_ARGS=""
if [ -n "${VUNA_TEST_SHARD:-}" ]; then
  SHARD_ARGS="--shard $VUNA_TEST_SHARD"
fi

ONLY_ARGS=""
for pat in ${VUNA_TEST_ONLY:-}; do
  ONLY_ARGS="$ONLY_ARGS --only $pat"
done

COST_ARGS=""
if [ -n "${VUNA_TEST_COSTS:-}" ]; then
  for t in $VUNA_TEST_COSTS; do
    COST_ARGS="$COST_ARGS --cost $t"
  done
fi

# 分片过滤后 case 数下限：先 `--list` 数一遍，低于下限直接失败——挡住「tier 名打错 /
# 用例掉出包内发现」变成 0 个 case 的全绿。`--list` 不编译、不执行 case。
if [ -n "${VUNA_TEST_MIN_CASES:-}" ]; then
  # shellcheck disable=SC2086
  selected=$("$VUNA" test --all --list --pkg-tests-only $SHARD_ARGS $COST_ARGS $ONLY_ARGS | grep -cE '^[A-Za-z][A-Za-z-]*/[A-Za-z0-9_]+/' || true)
  if [ "$selected" -lt "$VUNA_TEST_MIN_CASES" ]; then
    echo "vuna-tests: only $selected case(s) selected, VUNA_TEST_MIN_CASES requires >= $VUNA_TEST_MIN_CASES" >&2
    exit 1
  fi
fi

# shellcheck disable=SC2086
exec "$VUNA" test --all --pkg-tests-only --jobs "$JOBS" $SHARD_ARGS $COST_ARGS $ONLY_ARGS

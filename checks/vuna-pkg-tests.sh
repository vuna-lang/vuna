#!/bin/sh
# checks.vuna-tests-pkg-shard-N：包内 typed 测试（`vuna test --all --pkg-tests-only`，
# 各包 test/Typed/*.vuna），按 `VUNA_TEST_SHARD=i/N` 分片。
#
# 与 suite 分开成独立 job：suite 分片只承担 corpus / steps，包内测试单独分片，既不挂在
# gate 的尾巴上串行，也不会被每个 suite shard 重复执行。
set -eu

OUT=${1:?usage: vuna-pkg-tests.sh OUT}
: "${VUNA:?VUNA 未设置}"
: "${VUNA_SEED:?VUNA_SEED 未设置}"
VUNA_BASE=$PWD/packages/base
export VUNA_BASE VUNA_SEED

VUNA_PKG_STATE=$(mktemp -d "${TMPDIR:-/tmp}/vuna-pkg-test-store.XXXXXX")
export VUNA_PKG_STATE

JOBS=${VUNA_TEST_JOBS:-${NIX_BUILD_CORES:-1}}
[ "$JOBS" -gt 0 ] 2>/dev/null || JOBS=1

# CI 分片：`--shard i/N` 仍是划分不是采样，各片并为完整包内测试集合。
SHARD_ARGS=""
if [ -n "${VUNA_TEST_SHARD:-}" ]; then
  SHARD_ARGS="--shard $VUNA_TEST_SHARD"
fi

# shellcheck disable=SC2086
exec "$VUNA" test --all --pkg-tests-only --jobs "$JOBS" $SHARD_ARGS

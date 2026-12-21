#!/bin/sh
# 仓库门禁：本地 = stage0 检查；PR = stage0 + stage1 检查；发版走 scripts/release/bootstrap.sh。
# 用法: scripts/gate.sh local|pr
set -eu

mode=${1:-}
root=$(CDPATH='' cd -- "$(dirname "$0")/.." && pwd)
cd "$root"

case "$mode" in
  local)
    compiler=$(nix build --no-link --print-out-paths .#release-vuna)
    ;;
  pr)
    stage0=$(nix build --no-link --print-out-paths .#release-vuna)
    sh scripts/ci/check-stage.sh "$stage0"
    compiler=$(nix build --no-link --print-out-paths .#src-vuna-stage1)
    ;;
  *)
    echo "usage: scripts/gate.sh local|pr" >&2
    exit 2
    ;;
esac

exec sh scripts/ci/check-stage.sh "$compiler"

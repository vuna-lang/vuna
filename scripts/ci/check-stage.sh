#!/bin/sh
# 用指定编译器检查整个仓库，供门禁与自举链复用。
# 用法: scripts/ci/check-stage.sh STAGE（stage 目录或编译器可执行路径）
set -eu

stage=${1:?usage: check-stage.sh STAGE}
if [ -d "$stage" ]; then
  bin="$stage/bin/vuna"
else
  bin=$stage
fi
[ -x "$bin" ] || {
  echo "check-stage: 编译器不可执行：$bin" >&2
  exit 2
}
root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
cd "$root"
exec "$bin" check "$root" --stdlib "$root/packages/base/lib"

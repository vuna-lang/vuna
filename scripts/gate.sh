#!/bin/sh
# 仓库门禁入口：本地与 CI 共用；编译器默认取 `bootstrap.lock` 锚点（nix build .#release-vuna）。
#
# 用法: scripts/gate.sh MODE [ARGS]
#   local              用锚点检查并测试整仓
#   pr                 local + 自举固定点 + ASan 运行时压力
#   anchor             打印解析到的锚点编译器路径
#   check [BIN]        用锚点（或 BIN）检查整仓
#   test [BIN]         用锚点（或 BIN）跑整仓测试
#   build-stage1 DIR   用锚点构建当前源码到 DIR（bin/vuna + vuna home）
#   stage1-elab DIR    用 DIR 的 stage1 检查整仓
#   stage1-test DIR    用 DIR 的 stage1 跑整仓测试
#   selfhost           自举固定点 + stage1/stage2 两轮测试
#   asan               运行时 ASan/UBSan/LSan 压力
#   perf [ARGS...]     性能基线（透传 scripts/vn.py perf）
set -eu

mode=${1:-}
if [ $# -gt 0 ]; then shift; fi
root=$(CDPATH='' cd -- "$(dirname "$0")/.." && pwd)
cd "$root"

VUNA_REPO_ROOT="$root"
export VUNA_REPO_ROOT

die() {
  echo "gate: $*" >&2
  exit 2
}

anchor_bin() {
  VUNA_COMPILER=${VUNA_COMPILER:-} python3 scripts/vn.py anchor
}

case "$mode" in
  local)
    bin=$(anchor_bin)
    sh scripts/ci/check-stage.sh "$bin"
    "$bin" test "$root" --stdlib "$root/packages/base/lib" --runtime "$root/runtime" --cc clang
    ;;
  pr)
    bin=$(anchor_bin)
    sh scripts/ci/check-stage.sh "$bin"
    "$bin" test "$root" --stdlib "$root/packages/base/lib" --runtime "$root/runtime" --cc clang
    python3 scripts/vn.py check-selfhost --compiler "$bin"
    python3 scripts/vn.py asan
    ;;
  anchor)
    anchor_bin
    ;;
  check)
    bin=${1:-$(anchor_bin)}
    sh scripts/ci/check-stage.sh "$bin"
    ;;
  test)
    bin=${1:-$(anchor_bin)}
    "$bin" test "$root" --stdlib "$root/packages/base/lib" --runtime "$root/runtime" --cc clang
    ;;
  build-stage1)
    out=${1:?build-stage1 需要输出目录}
    case "$out" in
      /*) ;;
      *) out="$(pwd)/$out" ;;
    esac
    bin=$(anchor_bin)
    rm -rf "$out"
    mkdir -p "$out/bin"
    "$bin" build packages/vuna/apps/Main.vuna \
      -o "$out/bin/vuna" \
      --root packages/vuna \
      --stdlib packages/base/lib \
      --runtime runtime \
      --cc clang
    rm -f "$out/bin/vuna.gen.ll" "$out/bin/vuna.vn_rt.o" "$out/bin/vuna.gen.o"
    sh scripts/release/install-home.sh "$out"
    ;;
  stage1-elab)
    sh scripts/ci/check-stage.sh "${1:?stage1-elab 需要 stage1 目录}"
    ;;
  stage1-test)
    dir=${1:?stage1-test 需要 stage1 目录}
    "$dir/bin/vuna" test "$root" --stdlib "$root/packages/base/lib" --runtime "$root/runtime" --cc clang
    ;;
  selfhost)
    python3 scripts/vn.py check-selfhost
    ;;
  asan)
    python3 scripts/vn.py asan
    ;;
  perf)
    exec python3 scripts/vn.py perf "$@"
    ;;
  *)
    die "usage: scripts/gate.sh local|pr|anchor|check [BIN]|test [BIN]|build-stage1 DIR|stage1-elab DIR|stage1-test DIR|selfhost|asan|perf [ARGS...]"
    ;;
esac

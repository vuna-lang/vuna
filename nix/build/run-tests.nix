# vuna 原生测试 runner：`nix run .#vuna-run-tests`。
#
# 没有 shell 编排层：`vuna test --all` 跑 driver 清单与全部成员 unit，共享同一个
# VUNA_PKG_STATE。编译器固定为自举锚点（stage 0），通过 VUNA_BOOTSTRAP 注入；
# case 的并行度由 runner 的 `--jobs auto` 探测全部可用核。
#
# 工具面是 CLI + `VUNA_EXEC_PATH` 上的插件目录（由 `nix/build/packages.nix` 组合），
# 不依赖面向用户的完整捆绑包 `vuna`。
{
  pkgs,
  tools,
  vuna-cli,
  vuna-test,
  vuna-toolchain,
  vuna-release,
  vunaExecPath,
  vunac-bootstrap,
  vuna-core-state,
  vuna-dev,
  vuna-native-ir,
}:
let
  inherit (pkgs) lib;
in
pkgs.writeShellScriptBin "vuna-run-tests" ''
  set -eu
  export PATH="${lib.makeBinPath (tools ++ [ vuna-native-ir ])}:$PATH"
  repo=$PWD
  while [ ! -f "$repo/checks/ledger/features.toml" ]; do
    if [ "$repo" = "/" ]; then
      echo "vuna-run-tests: 找不到 checks/ledger/features.toml（请从 vuna 仓库内运行）" >&2
      exit 2
    fi
    repo=$(dirname "$repo")
  done
  # 内建 `Core` 产物是构建输出（不入库）：把当前 flake 源的产物补进工作树。
  if [ -d "$repo/packages/compiler/vunac-driver" ]; then
    mkdir -p "$repo/packages/compiler/vunac-driver/lib/Vunac/Builtin"
    cp ${vuna-core-state}/CoreState.vuna "$repo/packages/compiler/vunac-driver/lib/Vunac/Builtin/CoreState.vuna"
    chmod u+w "$repo/packages/compiler/vunac-driver/lib/Vunac/Builtin/CoreState.vuna"
  fi
  if [ -d "$repo/packages/tools/toolkit-core" ]; then
    mkdir -p "$repo/packages/tools/toolkit-core/lib/Vuna/Toolkit"
    cp ${vuna-core-state}/CoreSurface.vuna "$repo/packages/tools/toolkit-core/lib/Vuna/Toolkit/CoreSurface.vuna"
    chmod u+w "$repo/packages/tools/toolkit-core/lib/Vuna/Toolkit/CoreSurface.vuna"
  fi
  export VUNA_BASE="$repo/packages/shared/base"
  export VUNA_OBS_PKG="$repo/packages/tools/obs"
  # `vuna-dev verify` 按 `VUNA_REPO_ROOT` 找 `checks/specs`（devShell 也注入同一个值）。
  export VUNA_REPO_ROOT="$repo"
  export VUNA="${vuna-cli}/bin/vuna"
  export VUNAC="${vunac-bootstrap}/bin/vunac"
  export VUNA_DEV="${vuna-dev}/bin/vuna-dev"
  export VUNA_TOOLCHAIN="${vuna-toolchain}/bin/vuna-toolchain"
  export VUNA_RELEASE="${vuna-release}/bin/vuna-release"
  export VUNA_BOOTSTRAP="${vunac-bootstrap}/bin/vunac"
  export VUNA_WASM_RUNNER="''${VUNA_WASM_RUNNER:-$repo/wasm-host/run.mjs}"
  export VUNA_EXEC_PATH="${vunaExecPath}"
  # `vuna-dev ir dump --after native.*|repr*` 的调试入口（native 后端在编译器 app 里）。
  export VUNA_NATIVE_IR="${vuna-native-ir}/bin/vuna-native-ir"
  # suite 用**独立**包状态：`52_cache_framing` 会故意破坏接口对象，与开发缓存共用
  # 会把所有 worktree 的重建成本一次性打回冷态。持久根保证 `--only <owner/family>`
  # 反复跑仍有命中；`VUNA_PKG_STATE` 已设置时尊重调用方。
  export VUNA_PKG_STATE="''${VUNA_PKG_STATE:-$HOME/.vuna/test-state}"
  mkdir -p "$VUNA_PKG_STATE"
  cd "$repo"
  # 唯一测试入口：suite 与 unit 都由 `vuna-test` 执行（不走产品 CLI 路由）。
  exec "${vuna-test}/bin/vuna-test" --all "$@"
''
// {
  meta = {
    description = "vuna 原生测试（vuna test --all，原生 case 级并行）";
  };
}

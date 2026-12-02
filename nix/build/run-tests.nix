# vuna 原生测试 runner：`nix run .#vuna-run-tests`。
#
# 没有 shell 编排层：`vuna-dev suite --all` 按 test/suite.toml 的 driver 清单逐个调用
# 各包独立 suite，共享同一个 VUNA_PKG_STATE。编译器固定为同一个 seed 构建产物（stage 0），
# 种子通过 VUNA_SEED 注入；case 的并行度由 runner 的 `--jobs auto` 探测全部可用核。
#
# 工具面是 CLI + `VUNA_EXEC_PATH` 上的插件目录（由 `nix/build/packages.nix` 组合），
# 不依赖面向用户的完整捆绑包 `vuna`。
{
  pkgs,
  tools,
  vuna-cli,
  vunaExecPath,
  vuna-ocaml-seed,
  vuna-web-cli,
  vuna-dev,
}:
let
  inherit (pkgs) lib;
in
pkgs.writeShellScriptBin "vuna-run-tests" ''
  set -eu
  export PATH="${lib.makeBinPath tools}:$PATH"
  repo=$PWD
  while [ ! -f "$repo/test/suite.toml" ]; do
    if [ "$repo" = "/" ]; then
      echo "vuna-run-tests: 找不到 test/suite.toml（请从 vuna 仓库内运行）" >&2
      exit 2
    fi
    repo=$(dirname "$repo")
  done
  export VUNA_BASE="$repo/packages/base"
  export VUNA_OBS_PKG="$repo/packages/obs"
  export VUNA="${vuna-cli}/bin/vuna"
  export VUNA_DEV="${vuna-dev}/bin/vuna-dev"
  export VUNA_SEED="${vuna-ocaml-seed}/bin/vuna-seed"
  export VUNA_WEB_CLI="${vuna-web-cli}/bin/vuna-web-cli"
  export VUNA_WASM_RUNNER="''${VUNA_WASM_RUNNER:-$repo/wasm-host/run.mjs}"
  export VUNA_EXEC_PATH="${vunaExecPath}"
  # suite 用**独立**包状态：`52_cache_framing` 会故意破坏接口对象，与开发缓存共用
  # 会把所有 worktree 的重建成本一次性打回冷态。持久根保证 `--only <owner/family>`
  # 反复跑仍有命中；`VUNA_PKG_STATE` 已设置时尊重调用方。
  export VUNA_PKG_STATE="''${VUNA_PKG_STATE:-$HOME/.vuna/test-state}"
  mkdir -p "$VUNA_PKG_STATE"
  cd "$repo"
  # `--all` 读 test/suite.toml 的 driver 清单；清单只维护这一份。
  failed=0
  "${vuna-dev}/bin/vuna-dev" suite --all "$@" || failed=1
  # 包内单测（顶层 test/*.vuna）。
  for pkg in "$repo"/packages/*; do
    [ -d "$pkg/test" ] || continue
    set -- "$pkg"/test/*.vuna
    [ -e "$1" ] || continue
    "${vuna-cli}/bin/vuna" test "$pkg" || failed=1
  done
  exit "$failed"
''
// {
  meta = {
    description = "vuna 原生测试（vuna-dev suite，原生 case 级并行）";
  };
}

# devShell：稳定工具链（stage0-vuna、native cc、gdb / perf、格式化与开发工具）。
# 不包含当前源码构建的 `vuna`，避免源码 dirty 每次令 devShell 失效；
# 当前 native 编译器由 `scripts/dev/dev-loop.sh`（或 `nix build .#src-vuna`）按需构建。
{
  pkgs,
  devTools,
  packages,
  treefmt,
}:
let
  stage0Vuna = pkgs.writeShellScriptBin "stage0-vuna" ''
    exec ${packages.release-vuna}/bin/vuna "$@"
  '';

  shellPackages = devTools ++ [
    pkgs.gdb
    pkgs.perf
    pkgs.nixfmt
    treefmt
    stage0Vuna
  ];

  shellHook = ''
    root=$(git rev-parse --show-toplevel 2>/dev/null || pwd)
    export VUNA_REPO_ROOT="$root"
    # 项目资源预算：与门禁 / 自举链共用 budgets.toml 的同一份数值。
    if [ -f "$root/scripts/ci/budgets.sh" ]; then
      . "$root/scripts/ci/budgets.sh"
    fi
    export VUNA_STAGE0="${stage0Vuna}/bin/stage0-vuna"
    export VUNA_COMPILER="${stage0Vuna}/bin/stage0-vuna"
    export VUNA_TREEFMT="${treefmt}/bin/treefmt"
  '';
in
pkgs.mkShell {
  packages = shellPackages;
  inherit shellHook;
}

# devShell：稳定工具链（stage0-vuna、native cc、gdb、格式化与开发工具）。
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
    pkgs.nixfmt
    treefmt
    stage0Vuna
  ];

  shellHook = ''
    root=$(git rev-parse --show-toplevel 2>/dev/null || pwd)
    export VUNA_REPO_ROOT="$root"
    export VUNA_STAGE0="${stage0Vuna}/bin/stage0-vuna"
    export VUNA_TREEFMT="${treefmt}/bin/treefmt"
    export VUNA_BASE="$root/packages/base"
    export VUNA_PRELUDE="$root/packages/prelude"
  '';
in
pkgs.mkShell {
  packages = shellPackages;
  inherit shellHook;
}

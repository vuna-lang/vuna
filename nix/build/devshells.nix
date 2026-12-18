# devShells：默认与 check shell 都提供当前源码 native 构建的 `vuna` 与上一版钉住的
# `stage0-vuna`（由 `bootstrap.lock` 解包），以及格式化与 native 工具链。
{
  pkgs,
  lib,
  e2eTools,
  packages,
  treefmt,
}:
let
  stage0Vuna = pkgs.writeShellScriptBin "stage0-vuna" ''
    exec ${packages.release-vuna}/bin/vuna "$@"
  '';

  shellPackages = e2eTools ++ [
    pkgs.nixfmt
    treefmt
    stage0Vuna
    packages.src-vuna
  ];

  shellHook = ''
    root=$(git rev-parse --show-toplevel 2>/dev/null || pwd)
    export VUNA_REPO_ROOT="$root"
    export VUNA="${packages.src-vuna}/bin/vuna"
    export VUNAC="$VUNA"
    export VUNA_STAGE0="${stage0Vuna}/bin/stage0-vuna"
    export VUNA_TREEFMT="${treefmt}/bin/treefmt"
    export VUNA_BASE="$root/packages/shared/base"
    export VUNA_PRELUDE="$root/packages/shared/prelude"
    export VUNA_OBS_PKG="$root/packages/tools/obs"
  '';

  mkShell =
    extraPackages:
    pkgs.mkShell {
      packages = shellPackages ++ extraPackages;
      inherit shellHook;
    };
in
{
  default = mkShell [ ];
  check = mkShell [ pkgs.gdb ];
}

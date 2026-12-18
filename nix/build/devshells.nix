# devShells：只负责「有工具可用」。默认 check shell 提供锚点编译器、当前插件、格式化与生成器。
{
  pkgs,
  lib,
  e2eTools,
  packages,
  plugins,
  policy,
  treefmt,
}:
let
  automationExecPath = lib.concatMapStringsSep ":" (p: "${p}/bin") (
    [ packages.release-vunac ] ++ map (dir: plugins.byDir.${dir}) (policy.select "automation" true)
  );

  checkShell = pkgs.mkShell {
    packages =
      e2eTools
      ++ [
        pkgs.nixfmt
        treefmt
        pkgs.gdb
        packages.release-vunac
        packages.src-vuna-builtin-artifact
        packages.src-vuna-native-ir
      ]
      ++ map (dir: plugins.byDir.${dir}) (policy.select "checkShell" "always")
      ++ map (dir: plugins.byDir.${dir}) (policy.select "checkShell" "tools");

    shellHook = ''
      root=$(git rev-parse --show-toplevel 2>/dev/null || pwd)
      export VUNA_REPO_ROOT="$root"
      export VUNAC="${packages.release-vunac}/bin/vunac"
      export VUNA_DEV="${packages.vuna-dev}/bin/vuna-dev"
      export VUNA_FMT="${packages.vuna-fmt}/bin/vuna-fmt"
      export VUNA_LINT="${packages.vuna-lint}/bin/vuna-lint"
      export VUNA_TREEFMT="${treefmt}/bin/treefmt"
      export VUNA_TEST="${packages.vuna-test}/bin/vuna-test"
      export VUNA_TOOLCHAIN="${packages.vuna-toolchain}/bin/vuna-toolchain"
      export VUNA="${packages.vuna-cli}/bin/vuna"
      export VUNA_RELEASE="${packages.vuna-release}/bin/vuna-release"
      export VUNA_BUILTIN_ARTIFACT="${packages.src-vuna-builtin-artifact}/bin/vunac"
      export VUNA_CORE_STATE="${packages.src-vuna-core-state}"
      export VUNA_NATIVE_IR="${packages.src-vuna-native-ir}/bin/vuna-native-ir"
      export VUNA_EXEC_PATH="${automationExecPath}"
      export VUNA_BOOTSTRAP="${packages.release-vunac}/bin/vunac"
      export VUNA_BASE="$root/packages/shared/base"
      export VUNA_OBS_PKG="$root/packages/tools/obs"
      "$root/scripts/gen-builtin.sh" "$root"
    '';
  };
in
{
  default = pkgs.mkShellNoCC { };
  check = checkShell;
}

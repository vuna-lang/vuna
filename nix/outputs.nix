# 按系统组装 flake outputs：每个系统一份派生集合，再按 flake 的输出类型转置。
{ nixpkgs, self }:
let
  inherit (nixpkgs) lib;

  systems = import ./lib/systems.nix { inherit nixpkgs; };
  srcRoot = self.outPath;

  buildInfo = import ./lib/version.nix {
    lastModified = self.lastModified or 0;
    shortRev = self.shortRev or null;
    dirtyShortRev = self.dirtyShortRev or null;
    dirty = self ? dirtyRev;
  };

  graph = import ./lib/graph.nix { };
  source = import ./lib/source.nix { inherit lib srcRoot graph; };
  budgets = import ./lib/budgets.nix;

  perSystem =
    system:
    let
      pkgs = systems.pkgsFor system;
      home = import ./lib/home.nix { inherit lib; };
      builders = import ./build/builders.nix {
        inherit pkgs lib home;
        budgetEnv = budgets.env;
      };
      anchor = import ./anchor.nix { inherit pkgs lib home; };
      artifacts = import ./build/artifacts.nix {
        inherit pkgs buildInfo source;
      };
      libs = import ./build/libs.nix {
        inherit
          buildInfo
          graph
          builders
          source
          artifacts
          anchor
          ;
      };
      compilers = import ./build/compilers.nix {
        inherit
          pkgs
          lib
          home
          buildInfo
          graph
          source
          builders
          artifacts
          libs
          anchor
          ;
        budgetEnv = budgets.env;
      };
      packages =
        artifacts.packages
        // compilers.packages
        // {
          # 默认 package 是锚点（stage0，`bootstrap.lock` 固定的上一版 vuna 二进制）。
          default = anchor.pkg;
          release-vuna = anchor.pkg;
          src-base = source.baseSrc;
          src-prelude = source.preludeSrc;
          src-test = source.testSrc;
        };

      treefmt = import ./build/formatter.nix { inherit pkgs; };
    in
    {
      inherit packages;
      libStores = libs.stores;
      devShells.default = import ./build/devshells.nix {
        inherit
          pkgs
          packages
          treefmt
          ;
        devTools = systems.devTools pkgs;
      };
      formatter = treefmt;
    };

  all = lib.genAttrs systems.systems perSystem;
in
{
  inherit (systems) systems;
  perSystem = all;
  lib = import ./build/api.nix { inherit lib all; };
}

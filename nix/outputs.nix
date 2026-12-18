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

  perSystem =
    system:
    let
      pkgs = systems.pkgsFor system;
      home = import ./lib/home.nix { inherit lib; };
      builders = import ./build/builders.nix { inherit pkgs lib home; };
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
      };
      packages =
        artifacts.packages
        // compilers.packages
        // {
          default = compilers.packages.vuna;
          # 自举锚点（stage0，`bootstrap.lock` 固定的上一版 vuna 二进制）。
          release-vuna = anchor.pkg;
          src-vuna-base = source.vunaBase;
          src-vuna-obs = source.vunaObs;
        };

      treefmt = import ./build/formatter.nix { inherit pkgs; };
    in
    {
      inherit packages;
      libStores = libs.stores;
      devShells = import ./build/devshells.nix {
        inherit
          pkgs
          lib
          packages
          treefmt
          ;
        e2eTools = systems.e2eTools pkgs;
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

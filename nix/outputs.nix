# 按系统组装 flake outputs：每个系统一份派生集合，再按 flake 的输出类型转置。
{ nixpkgs, self }:
let
  inherit (nixpkgs) lib;

  systems = import ./lib/systems.nix { inherit nixpkgs; };

  # 源输入统一取 flake 的 git 源：未跟踪 / 被 .gitignore 忽略的文件不进派生。
  srcRoot = self.outPath;

  # 版本号与构建类别（`VERSION` 是唯一真源）。CI 用 `VUNA_BUILD_KIND=release` 注入发布口径；
  # 本地可用 `VUNA_BUILD_DATE` 追加时刻（`nix build --impure`）。
  # 源身份取 git 提交：干净树是短 sha，dirty 树是 `<短 sha>-dirty`。
  buildInfo = import ./lib/version.nix {
    lastModified = self.lastModified or 0;
    shortRev = self.shortRev or null;
    dirtyShortRev = self.dirtyShortRev or null;
    dirty = self ? dirtyRev;
  };

  # 包图与源码输入：与系统无关，只做一次。
  graph = import ./lib/graph.nix { };
  source = import ./lib/source.nix { inherit lib srcRoot graph; };
  policy = import ./build/plugin-policy.nix { inherit graph; };

  # 每个系统一份完整输出。
  perSystem =
    system:
    let
      pkgs = systems.pkgsFor system;
      home = import ./lib/home.nix { inherit lib; };
      builders = import ./build/builders.nix { inherit pkgs lib home; };
      anchor = import ./anchor.nix { inherit pkgs lib home; };
      artifacts = import ./build/artifacts.nix {
        inherit
          pkgs
          buildInfo
          anchor
          builders
          source
          graph
          ;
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
      plugins = import ./build/plugins.nix {
        inherit
          lib
          buildInfo
          graph
          builders
          source
          artifacts
          libs
          anchor
          policy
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
          plugins
          anchor
          ;
      };
      bundle = import ./build/bundle.nix {
        inherit
          pkgs
          lib
          home
          buildInfo
          graph
          plugins
          policy
          source
          anchor
          ;
      };
      prewarm = import ./build/prewarm.nix {
        inherit
          buildInfo
          builders
          plugins
          policy
          libs
          artifacts
          anchor
          ;
      };

      packages =
        artifacts.packages
        // plugins.packages
        // compilers.packages
        // bundle.packages
        // prewarm.packages
        // {
          # 自举锚点（stage0，`release-vunac`）与生态包源码树不归任何一族构建，直接挂在这里。
          default = bundle.packages.vuna;
          release-vunac = anchor.pkg;
          src-vuna-base = source.vunaBase;
          src-vuna-obs = source.vunaObs;
        };

      # 统一格式化入口（`formatter.<system>` 与 devShell 的 `treefmt` 同源）。
      treefmt = import ./build/formatter.nix { inherit pkgs packages; };

    in
    {
      inherit packages;
      libStores = libs.stores;
      devShells = import ./build/devshells.nix {
        inherit
          pkgs
          lib
          packages
          plugins
          policy
          treefmt
          ;
        e2eTools = systems.e2eTools pkgs;
      };
      formatter = treefmt;
    };

  all = lib.genAttrs systems.systems perSystem;
in
{
  # 每系统一份派生集合；导出面（哪些包 / apps / devShells 对外）在 flake.nix。
  inherit (systems) systems;
  perSystem = all;
  lib = import ./build/api.nix {
    inherit lib all;
    overlayNames = map (dir: "vuna-${dir}") (policy.select "overlay" true);
  };
}

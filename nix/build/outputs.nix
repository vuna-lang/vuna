# 按系统组装 flake outputs：每个系统一份派生集合，再按 flake 的输出类型转置。
{ nixpkgs, self }:
let
  inherit (nixpkgs) lib;

  systems = import ../lib/systems.nix { inherit nixpkgs; };

  # 源输入统一取 flake 的 git 源：未跟踪 / 被 .gitignore 忽略的文件不进派生。
  srcRoot = self.outPath;

  # 版本号与构建类别（`VERSION` 是唯一真源）。CI 用 `VUNA_BUILD_KIND=release` 注入发布口径；
  # 本地可用 `VUNA_BUILD_DATE` 覆盖日期（`nix build --impure`）。
  buildInfo = import ../lib/version.nix {
    inherit lib srcRoot;
    lastModified = self.lastModified or 0;
    dirty = self ? dirtyRev;
  };

  # 包图与源码输入：与系统无关，只做一次。
  graph = import ../lib/graph.nix { };
  source = import ../lib/source.nix { inherit lib srcRoot graph; };
  policy = import ./plugin-policy.nix { inherit graph; };

  # 每个系统一份完整输出。
  perSystem =
    system:
    let
      pkgs = systems.pkgsFor system;
      builders = import ./builders.nix { inherit pkgs lib; };
      anchor = import ../anchor.nix { inherit pkgs; };
      artifacts = import ./artifacts.nix {
        inherit
          pkgs
          buildInfo
          anchor
          builders
          source
          graph
          ;
      };
      libs = import ./libs.nix {
        inherit
          buildInfo
          graph
          builders
          source
          artifacts
          anchor
          ;
      };
      plugins = import ./plugins.nix {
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
      compilers = import ./compilers.nix {
        inherit
          pkgs
          lib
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
      bundle = import ./bundle.nix {
        inherit
          pkgs
          lib
          buildInfo
          graph
          plugins
          policy
          source
          anchor
          ;
      };
      prewarm = import ./prewarm.nix {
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
          # 自举锚点（stage 0）与生态包源码树不归任何一族构建，直接挂在这里。
          default = bundle.packages.vuna;
          vunac-bootstrap = anchor.pkg;
          vuna-base = source.vunaBase;
          vuna-obs = source.vunaObs;
        };

      # check 登记：`checks/specs/<name>.toml` 是每条检查的声明。
      # 求值期只确认登记目录非空；字段合法性由 `vuna-dev verify validate` 校验。
      specRoot = ../../checks/specs;
      specEntries = builtins.readDir specRoot;
      specFiles = builtins.filter (n: specEntries.${n} == "regular" && lib.hasSuffix ".toml" n) (
        builtins.attrNames specEntries
      );
      checksError =
        if !(builtins.pathExists specRoot) then
          "checks/specs 不存在"
        else if specFiles == [ ] then
          "checks/specs 下没有 .toml 登记"
        else
          null;
    in
    if checksError != null then
      throw "checks: ${checksError}"
    else
      {
        inherit packages;
        libStores = libs.stores;
        devShells = import ./devshells.nix {
          inherit
            pkgs
            lib
            packages
            plugins
            policy
            ;
          e2eTools = systems.e2eTools pkgs;
        };
        formatter = pkgs.nixfmt-tree;
      };

  all = lib.genAttrs systems.systems perSystem;

  forEach = attr: lib.genAttrs systems.systems (system: all.${system}.${attr});
in
{
  packages = forEach "packages";

  # 库包 store 是插件构建的接口缓存，不是可安装产物：对外只经 `legacyPackages.<sys>.internal`
  # 暴露，避免 `packages` 里出现「装了没用」的东西。
  legacyPackages = lib.genAttrs systems.systems (system: {
    internal.libStores = all.${system}.libStores;
  });

  devShells = forEach "devShells";
  formatter = forEach "formatter";
  lib = import ./api.nix {
    inherit lib all;
    overlayNames = map (dir: "vuna-${dir}") (policy.select "overlay" true);
  };
}

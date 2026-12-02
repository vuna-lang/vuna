# 按系统组装 flake outputs；flake.nix 只负责输入与委托。
{ nixpkgs, self }:
let
  common = import ./common.nix { inherit nixpkgs; };
  inherit (common) systems forAllSystems pkgsFor;
  # 源输入统一取 flake 的 git 源：未跟踪 / 被 .gitignore 忽略的文件不进派生。
  srcRoot = self.outPath;
  inherit (nixpkgs) lib;

  # 每个系统一份完整输出；再按 flake 的输出类型转置。
  perSystem =
    system:
    let
      pkgs = pkgsFor system;
      ocamlTools = common.ocamlTools pkgs;
      wasmTools = common.wasmTools pkgs;
      e2eTools = common.e2eTools pkgs;
      packages = import ./packages.nix {
        inherit pkgs ocamlTools srcRoot;
        shellTools = common.shellTools pkgs;
        e2eTools = common.e2eTools pkgs;
        inherit (common) version;
      };
      # 自动化工具面：CLI + 插件目录，用 VUNA_EXEC_PATH 组合；不依赖产品捆绑包 `vuna`。
      automationPlugins = [
        packages.vuna-toolchain
        packages.vuna-ocaml-compiler-with-native
        packages.vuna-target-wasm
      ];
      automation = {
        cli = packages.vuna-cli;
        dev = packages.vuna-dev;
        execPath = lib.concatMapStringsSep ":" (p: "${p}/bin") automationPlugins;
      };
      checks = import ../../checks {
        inherit
          pkgs
          packages
          ocamlTools
          e2eTools
          automation
          srcRoot
          ;
      };

      # 门禁分组覆盖（checks/groups.nix）：分组引用必须存在，每个 check 至少进
      # 一个门禁分组，`.github/workflows/ci.yml` 的 group 输入必须是分组名；
      # `vuna-ocaml-seed` / `vuna-native-seed` / `vuna-*-compiler` 是构建产物，不要求分组。
      groups = import ../../checks/groups.nix;
      groupNames = builtins.attrNames groups;
      prGates = import ../../checks/pr-gates.nix;

      # 登记表与派生双向一致：`checks/registry.toml` 是逻辑登记（名字 / 脚本 / 分组），
      # `checks/default.nix` 是派生细节（源集合 / 工具）。两边名字漂移在求值期失败。
      registry = builtins.fromTOML (builtins.readFile ../../checks/registry.toml);
      buildProductChecks = [
        "vuna-ocaml-seed"
        "vuna-ocaml-compiler"
      ];
      registryNames = builtins.attrNames registry.checks;
      unregisteredChecks = builtins.filter (n: !(builtins.elem n registryNames)) (
        builtins.filter (n: !(builtins.elem n buildProductChecks)) (builtins.attrNames checks)
      );
      unknownRegistryChecks = builtins.filter (
        n: !(builtins.elem n (builtins.attrNames checks))
      ) registryNames;
      registryAreaDrift =
        builtins.filter (a: !(builtins.elem a registry.meta.areas)) (builtins.attrNames prGates.areas)
        ++ builtins.filter (a: !(builtins.elem a (builtins.attrNames prGates.areas))) registry.meta.areas;

      # `.github/workflows/ci.yml` 的 `with: group:` 原样传给 `nix run .#ci -- <group>`
      # （该文件不走 run-plan 分支），所以每个值都必须是 groups.nix 里的分组名；
      # matrix 生成的值（`gate-shard-${{ matrix.shard }}`）按去掉表达式后的前缀匹配。
      # 其它 workflow 的 `group:` 有的是 concurrency 名、有的配套 `refs` / `use-refs`
      # 直接构建（如 `gates`），不属于这个约束，这里只读 ci.yml。
      ciWorkflowGroups = builtins.filter (m: m != null) (
        map (
          line:
          let
            m = builtins.match " {6,}group: +([^[:space:]]+)" line;
          in
          if m == null then null else builtins.head m
        ) (pkgs.lib.splitString "\n" (builtins.readFile ../../.github/workflows/ci.yml))
      );
      ciWorkflowUnknownGroups = builtins.filter (
        name:
        let
          prefix = builtins.head (pkgs.lib.splitString "\${" name);
        in
        !(builtins.any (g: g == name || (prefix != name && pkgs.lib.hasPrefix prefix g)) groupNames)
      ) ciWorkflowGroups;
      refs = builtins.concatLists (
        map (g: groups.${g}) (
          [
            "deep"
            "gate"
            "slices"
            "smoke"
            "suite"
            "backends"
            "native"
            "browser"
          ]
          ++ builtins.filter (n: builtins.match "(gate|e2e)-shard-[0-9]+" n != null) (
            builtins.attrNames groups
          )
        )
      );
      prGateRefs =
        builtins.concatLists (builtins.attrValues prGates.types)
        ++ builtins.concatLists (map (a: a.default ++ a.perf) (builtins.attrValues prGates.areas));
      prGateParsed = map (ref: {
        inherit ref;
        m = builtins.match "(check|package):(.+)" ref;
      }) prGateRefs;
      prGateMalformed = map (x: x.ref) (builtins.filter (x: x.m == null) prGateParsed);
      prGateCheckRefs = map (x: builtins.elemAt x.m 1) (
        builtins.filter (x: x.m != null && builtins.head x.m == "check") prGateParsed
      );
      prGatePackageRefs = map (x: builtins.elemAt x.m 1) (
        builtins.filter (x: x.m != null && builtins.head x.m == "package") prGateParsed
      );
      prGateUnknownChecks = builtins.filter (
        n: !(builtins.elem n (builtins.attrNames checks))
      ) prGateCheckRefs;
      prGateUnknownPackages = builtins.filter (
        n: !(builtins.elem n (builtins.attrNames packages))
      ) prGatePackageRefs;
      prGateAreaNames = builtins.attrNames prGates.areas;
      prGateBadAreas = builtins.filter (
        name:
        let
          area = prGates.areas.${name};
        in
        area.default == [ ] || area.perf == [ ]
      ) prGateAreaNames;
      prGateBadPkgs = builtins.filter (
        name: builtins.any (area: !(builtins.elem area prGateAreaNames)) prGates.pkgs.${name}
      ) (builtins.attrNames prGates.pkgs);
      prGateBadFallback = !(builtins.elem prGates.fallback prGateAreaNames);
      parsed = map (ref: {
        inherit ref;
        m = builtins.match "(check|package):(.+)" ref;
      }) refs;
      malformed = map (x: x.ref) (builtins.filter (x: x.m == null) parsed);
      checkRefs = map (x: builtins.elemAt x.m 1) (
        builtins.filter (x: x.m != null && builtins.head x.m == "check") parsed
      );
      packageRefs = map (x: builtins.elemAt x.m 1) (
        builtins.filter (x: x.m != null && builtins.head x.m == "package") parsed
      );
      gateChecks = builtins.filter (
        n:
        !(builtins.elem n [
          "vuna-ocaml-seed"
          "vuna-ocaml-compiler"
        ])
      ) (builtins.attrNames checks);
      missing = builtins.filter (n: !(builtins.elem n checkRefs)) gateChecks;
      unknownChecks = builtins.filter (n: !(builtins.elem n (builtins.attrNames checks))) checkRefs;
      unknownPackages = builtins.filter (n: !(builtins.elem n (builtins.attrNames packages))) packageRefs;
      # check 账本：每个非 shard check 必须有一行唯一理由，且不能留已删除的 check。
      checkLedgerLines = builtins.filter (line: line != "" && !(lib.hasPrefix "#" line)) (
        lib.splitString "\n" (builtins.readFile ../../checks/data/check-ledger.tsv)
      );
      checkLedgerNames = map (line: builtins.head (lib.splitString "\t" line)) checkLedgerLines;
      isShardCheck = name: builtins.match "vuna-tests-(gate|e2e)-shard-[0-9]+" name != null;
      ledgerChecks = builtins.filter (n: !(isShardCheck n)) (builtins.attrNames checks);
      missingReasons = builtins.filter (n: !(builtins.elem n checkLedgerNames)) ledgerChecks;
      staleReasons = builtins.filter (n: !(builtins.elem n ledgerChecks)) checkLedgerNames;
      groupError =
        if malformed != [ ] then
          "分组项必须是 check:<name> 或 package:<name>：${toString malformed}"
        else if unregisteredChecks != [ ] then
          "check 未在 checks/registry.toml 登记：${toString unregisteredChecks}"
        else if unknownRegistryChecks != [ ] then
          "checks/registry.toml 登记了不存在的 check：${toString unknownRegistryChecks}"
        else if registryAreaDrift != [ ] then
          "checks/registry.toml 的 meta.areas 与 pr-gates.nix 的 area 不一致：${toString registryAreaDrift}"
        else if unknownChecks != [ ] then
          "分组引用了不存在的 check：${toString unknownChecks}"
        else if unknownPackages != [ ] then
          "分组引用了不存在的 package：${toString unknownPackages}"
        else if missing != [ ] then
          "check 未进入任何门禁分组（deep/gate/slices/suite/backends）：${toString missing}"
        else if ciWorkflowUnknownGroups != [ ] then
          "ci.yml 引用了不存在的门禁分组：${toString ciWorkflowUnknownGroups}"
        else if prGateMalformed != [ ] then
          "pr-gates 项必须是 check:<name> 或 package:<name>：${toString prGateMalformed}"
        else if prGateUnknownChecks != [ ] then
          "pr-gates 引用了不存在的 check：${toString prGateUnknownChecks}"
        else if prGateUnknownPackages != [ ] then
          "pr-gates 引用了不存在的 package：${toString prGateUnknownPackages}"
        else if prGateBadAreas != [ ] then
          "pr-gates 的 area 缺少 default/perf：${toString prGateBadAreas}"
        else if prGateBadPkgs != [ ] then
          "pr-gates 的 pkg 映射到不存在的 area：${toString prGateBadPkgs}"
        else if prGateBadFallback then
          "pr-gates fallback 不是已存在的 area：${prGates.fallback}"
        else if missingReasons != [ ] then
          "check-ledger.tsv 缺少理由：${toString missingReasons}"
        else if staleReasons != [ ] then
          "check-ledger.tsv 有已删除的 check：${toString staleReasons}"
        else
          null;
    in
    if groupError != null then
      throw "checks: ${groupError}"
    else
      let
        # 门禁环境：`vuna-dev checks` 需要的二进制与工具都在 PATH / 环境变量里。
        # 检查逻辑在 `checks/*.sh`（POSIX sh）与 `vuna-dev`，这里只负责“有工具可用”。
        # `extraPackages` / `extraHook` 给 `check-native` 这类更重的 profile 追加能力。
        checkShell =
          extraPackages: extraHook:
          pkgs.mkShell {
            packages =
              e2eTools
              ++ [
                pkgs.nixfmt
                automation.cli
                automation.dev
                packages.vuna-ocaml-seed
                packages.vuna-target-native
                packages.vuna-target-wasm
                packages.vuna-web-cli
              ]
              ++ extraPackages;
            shellHook = ''
              root=$(git rev-parse --show-toplevel 2>/dev/null || pwd)
              export VUNA_REPO_ROOT="$root"
              export VUNA="${automation.cli}/bin/vuna"
              export VUNA_DEV="${automation.dev}/bin/vuna-dev"
              export VUNA_EXEC_PATH="${automation.execPath}"
              export VUNA_SEED="${packages.vuna-ocaml-seed}/bin/vuna-seed"
              export VUNA_TARGET_NATIVE="${packages.vuna-target-native}/bin"
              export VUNA_WEB_CLI="${packages.vuna-web-cli}/bin/vuna-web-cli"
              export VUNA_BASE="$root/packages/base"
              export VUNA_OBS_PKG="$root/packages/obs"
              export VUNA_WASM_RUNNER="$root/wasm-host/run.mjs"
              # suite check 的预热包状态：与 Nix 派生的 `pkgState` 同源。
              export VUNA_PKG_STATE_SEED="${packages.vuna-lib-compiler}/store"
              if [ -t 1 ] && [ -z "''${NIX_DEVSHELL_QUIET:-}" ]; then
                echo "vuna check shell — vuna-dev checks list|validate|run"
              fi
            ''
            + extraHook;
          };
      in
      {
        inherit packages checks;

        # default 是全量开发环境；ocaml 只含工具链，不依赖仓库源码。
        # 默认环境不带 vuna-seed：内部编译器一律通过 `VUNA_BASE` 找 base；
        # 需要种子时显式 `nix shell .#vuna-ocaml-seed`。
        devShells = {
          default = pkgs.mkShell {
            packages = e2eTools;
            # 单一包状态口径：默认包内 `.vuna`（`VUNA_PKG_STATE` 可整体重定向）。
            # 测试用独立根（`nix/build/run-tests.nix`），因为 suite 会故意破坏对象。
            shellHook = ''
              # 仓库内（含副 worktree）把 hooks 路径指向 .githooks：pre-commit 跑全仓库 fmt/lint/check。
              if git rev-parse --git-dir >/dev/null 2>&1 && [ "$(git config --get core.hooksPath || true)" != ".githooks" ]; then
                git config core.hooksPath .githooks
              fi
              # 无 manifest 的单文件编译只认 base：指向当前仓库，而不是安装布局。
              if root=$(git rev-parse --show-toplevel 2>/dev/null); then
                export VUNA_BASE="$root/packages/base"
              fi
              # 横幅只在交互式终端出现：`nix develop --command` 之类调用（含 NIX_DEVSHELL_QUIET=1）保持静默。
              if [ -t 1 ] && [ -z "''${NIX_DEVSHELL_QUIET:-}" ]; then
                echo "vuna dev shell — OCaml $(ocaml -version)（VUNA_PKG_STATE=''${VUNA_PKG_STATE:-默认包内 .vuna}）"
              fi
            '';
          };

          ocaml = pkgs.mkShell {
            packages = ocamlTools ++ wasmTools;
            shellHook = ''
              if [ -t 1 ] && [ -z "''${NIX_DEVSHELL_QUIET:-}" ]; then
                echo "vuna OCaml shell — OCaml $(ocaml -version)（不含 vuna-seed；需要时用 nix shell .#vuna-ocaml-seed）"
              fi
            '';
          };

          # 门禁环境：`vuna-dev checks` 需要的二进制与工具都在 PATH / 环境变量里。
          # 检查逻辑在 `checks/*.sh`（POSIX sh）与 `vuna-dev`，这里只负责“有工具可用”。
          # native 自举类检查需要 stage1 native 编译器，放在 `check-native`，避免 `pr`
          # 档被迫构建它。
          check = checkShell [ ] "";
          check-native = checkShell [ packages.vuna-native-compiler-with-native ] ''
            export VUNA_ALT_NATIVE="${packages.vuna-native-compiler-with-native}/bin/vuna-compiler"
          '';
        };
      };

  all = forAllSystems perSystem;

  forEach = attr: forAllSystems (system: all.${system}.${attr});
in
{
  packages = forEach "packages";
  checks = forEach "checks";
  devShells = forEach "devShells";
  formatter = forAllSystems (system: (pkgsFor system).nixfmt-tree);
}

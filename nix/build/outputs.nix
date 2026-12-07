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
      # 编译器用 seed 二进制（与库包 store、插件 identity 文件同源），理由见
      # `packages.nix` 的 `automationPlugins`。
      automationPlugins = [
        packages.vuna-toolchain
        packages.vuna-fmt
        packages.vuna-lint
        packages.vuna-lsp
        packages.vuna-repl
        packages.vuna-test
        packages.vuna-ocaml-seed-compiler
        packages.vuna-target-native
        packages.vuna-target-wasm
      ];
      automation = {
        cli = packages.vuna-cli;
        dev = packages.vuna-dev;
        execPath = lib.concatMapStringsSep ":" (p: "${p}/bin") automationPlugins;
      };
      # 门禁分组覆盖（checks/groups.nix）：分组引用必须存在，每个登记 check 至少进
      # 一个门禁分组，`.github/workflows/ci.yml` 的 group 输入必须是分组名。
      groups = import ../../checks/groups.nix;
      groupNames = builtins.attrNames groups;

      # `checks/registry.toml` 是 check 与 PR 计划的唯一登记；CI 与本地都用
      # `vuna-dev checks run` / `checks plan` 执行。这里只做分组与 workflow 的求值期校验。
      registry = builtins.fromTOML (builtins.readFile ../../checks/registry.toml);
      registryNames = builtins.attrNames registry.checks;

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
          ++ builtins.filter (n: builtins.match "(gate|e2e|pkg)-shard-[0-9]+" n != null) (
            builtins.attrNames groups
          )
        )
      );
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
      missing = builtins.filter (n: !(builtins.elem n checkRefs)) registryNames;
      unknownChecks = builtins.filter (n: !(builtins.elem n registryNames)) checkRefs;
      unknownPackages = builtins.filter (n: !(builtins.elem n (builtins.attrNames packages))) packageRefs;

      # check 账本：每个非 shard check 必须有一行唯一理由，且不能留已删除的 check。
      checkLedgerLines = builtins.filter (line: line != "" && !(lib.hasPrefix "#" line)) (
        lib.splitString "\n" (builtins.readFile ../../checks/data/check-ledger.tsv)
      );
      checkLedgerNames = map (line: builtins.head (lib.splitString "\t" line)) checkLedgerLines;
      isShardCheck = name: builtins.match "vuna-tests-(gate|e2e|pkg)-shard-[0-9]+" name != null;
      ledgerChecks = builtins.filter (n: !(isShardCheck n)) registryNames;
      missingReasons = builtins.filter (n: !(builtins.elem n checkLedgerNames)) ledgerChecks;
      staleReasons = builtins.filter (n: !(builtins.elem n ledgerChecks)) checkLedgerNames;
      groupError =
        if malformed != [ ] then
          "分组项必须是 check:<name> 或 package:<name>：${toString malformed}"
        else if unknownChecks != [ ] then
          "分组引用了不存在的 check：${toString unknownChecks}"
        else if unknownPackages != [ ] then
          "分组引用了不存在的 package：${toString unknownPackages}"
        else if missing != [ ] then
          "check 未进入任何门禁分组（deep/gate/slices/suite/backends）：${toString missing}"
        else if ciWorkflowUnknownGroups != [ ] then
          "ci.yml 引用了不存在的门禁分组：${toString ciWorkflowUnknownGroups}"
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
              # 编译器内嵌 Vuna.Core 源码：devShell 生成到树内（.gitignore）；Nix 派生在构建期生成。
              if [ -f "$root/packages/core/lib/Vuna/Core.vuna" ]; then
                sh "$root/nix/tools/gen-core-source.sh"
              fi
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
                echo "vuna check shell — vuna-dev checks plan --list|validate|run"
              fi
            ''
            + extraHook;
          };
      in
      {
        inherit packages;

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
                if [ -f "$root/packages/core/lib/Vuna/Core.vuna" ]; then
                  sh "$root/nix/tools/gen-core-source.sh"
                fi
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
  devShells = forEach "devShells";
  formatter = forAllSystems (system: (pkgsFor system).nixfmt-tree);
}

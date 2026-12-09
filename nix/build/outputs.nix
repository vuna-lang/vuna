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
      llvmTools = common.llvmTools pkgs;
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
        packages.vunac-seed
        packages.vuna-target-wasm
        packages.vuna-target-llvm
      ];
      automation = {
        cli = packages.vuna-cli;
        dev = packages.vuna-dev;
        execPath = lib.concatMapStringsSep ":" (p: "${p}/bin") automationPlugins;
      };
      # `checks/registry.toml` 与 `checks/cases/` 是 check 的登记来源；选择由
      # `vuna-dev verify plan` 计算。求值期只校验 registry 结构：脚本/包二选一、
      # kind/cost 合法、trigger 非空、area 在词表内、package 存在，以及 check-ledger
      # 的覆盖关系；case 条目由 `vuna-dev verify validate` 校验。
      registry = builtins.fromTOML (builtins.readFile ../../checks/registry.toml);
      registryNames = builtins.attrNames registry.checks;
      areas = registry.meta.areas;
      validKinds = [
        "static"
        "test"
        "bootstrap"
        "perf"
        "artifact"
        "backend"
        "package"
        "build"
      ];
      validCosts = [
        "fast"
        "standard"
        "slow"
      ];
      specProblems = lib.concatLists (
        map (
          n:
          let
            c = registry.checks.${n};
            hasScript = c ? script;
            hasPackage = c ? package;
            trig = c.triggers or { };
            trigAreas = trig.areas or [ ];
            typeList = trig.types or [ ];
            triggered = (trig.always or false) || trigAreas != [ ] || typeList != [ ] || (trig.seed or false);
          in
          (if !(builtins.elem (c.kind or "") validKinds) then [ "${n}: 未知 kind" ] else [ ])
          ++ (if !(builtins.elem (c.cost or "") validCosts) then [ "${n}: 未知 cost" ] else [ ])
          ++ (if hasScript == hasPackage then [ "${n}: 必须且只能有 script 或 package" ] else [ ])
          ++ (if triggered then [ ] else [ "${n}: 没有 triggers" ])
          ++ (map (a: "${n}: 未知 area ${a}") (builtins.filter (a: !(builtins.elem a areas)) trigAreas))
          ++ (
            if hasPackage && !(builtins.elem c.package (builtins.attrNames packages)) then
              [ "${n}: 未知 package ${c.package}" ]
            else
              [ ]
          )
        ) registryNames
      );

      # check 账本：每个 check 必须有一行唯一理由，且不能留已删除的 check。
      checkLedgerLines = builtins.filter (line: line != "" && !(lib.hasPrefix "#" line)) (
        lib.splitString "\n" (builtins.readFile ../../checks/data/check-ledger.tsv)
      );
      checkLedgerNames = map (line: builtins.head (lib.splitString "\t" line)) checkLedgerLines;
      missingReasons = builtins.filter (n: !(builtins.elem n checkLedgerNames)) registryNames;
      staleReasons = builtins.filter (n: !(builtins.elem n registryNames)) checkLedgerNames;
      registryError =
        if specProblems != [ ] then
          "${toString specProblems}"
        else if missingReasons != [ ] then
          "check-ledger.tsv 缺少理由：${toString missingReasons}"
        else if staleReasons != [ ] then
          "check-ledger.tsv 有已删除的 check：${toString staleReasons}"
        else
          null;
    in
    if registryError != null then
      throw "checks: ${registryError}"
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
                packages.vunac-ocaml-seed
                packages.vuna-target-wasm
                packages.vuna-target-llvm
                packages.vuna-builtin-artifact
                packages.vuna-native-ir
              ]
              ++ extraPackages;
            shellHook = ''
              root=$(git rev-parse --show-toplevel 2>/dev/null || pwd)
              export VUNA_REPO_ROOT="$root"
              export VUNA="${automation.cli}/bin/vuna"
              export VUNA_DEV="${automation.dev}/bin/vuna-dev"
              export VUNA_BUILTIN_ARTIFACT="${packages.vuna-builtin-artifact}/bin/vunac"
              export VUNA_EXEC_PATH="${automation.execPath}"
              export VUNA_SEED="${packages.vunac-ocaml-seed}/bin/vunac-seed"
              export VUNA_NATIVE_IR="${packages.vuna-native-ir}/bin/vuna-native-ir"
              export VUNA_BASE="$root/packages/base"
              export VUNA_OBS_PKG="$root/packages/obs"
              export VUNA_WASM_RUNNER="$root/wasm-host/run.mjs"
              # suite check 的预热包状态：与 Nix 派生的 `pkgState` 同源。
              export VUNA_PKG_STATE_SEED="${packages.vunac-lib}/store"
              if [ -t 1 ] && [ -z "''${NIX_DEVSHELL_QUIET:-}" ]; then
                echo "vuna check shell — vuna-dev verify list|validate|plan|run"
              fi
            ''
            + extraHook;
          };
      in
      {
        inherit packages;

        # default 是全量开发环境；ocaml 只含工具链，不依赖仓库源码。
        # 默认环境不带 vunac-seed：内部编译器一律通过 `VUNA_BASE` 找 base；
        # 需要种子时显式 `nix shell .#vunac-ocaml-seed`。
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
                echo "vuna OCaml shell — OCaml $(ocaml -version)（不含 vunac-seed；需要时用 nix shell .#vunac-ocaml-seed）"
              fi
            '';
          };

          # LLVM 后端环境：OCaml 工具链 + clang / llc / opt。后端只发文本 IR，
          # 产物由 clang 汇编链接；这里不装 wasm 工具，保持依赖面最小。
          llvm = pkgs.mkShell {
            packages =
              ocamlTools
              ++ llvmTools
              ++ [
                pkgs.bash
                pkgs.coreutils
                pkgs.diffutils
                pkgs.findutils
                pkgs.gawk
                pkgs.gnugrep
                pkgs.gnused
                pkgs.jq
                pkgs.util-linux
                pkgs.git
              ];
            shellHook = ''
              if root=$(git rev-parse --show-toplevel 2>/dev/null); then
                export VUNA_BASE="$root/packages/base"
              fi
              if [ -t 1 ] && [ -z "''${NIX_DEVSHELL_QUIET:-}" ]; then
                echo "vuna LLVM shell — clang $(clang --version | head -1)"
              fi
            '';
          };

          # 门禁环境：`vuna-dev checks` 需要的二进制与工具都在 PATH / 环境变量里。
          # 检查逻辑在 `checks/*.sh`（POSIX sh）与 `vuna-dev`，这里只负责“有工具可用”。
          # native 自举类检查需要 stage1 native 编译器，放在 `check-native`，避免 `pr`
          # 档被迫构建它。
          check = checkShell [ ] "";
          check-native = checkShell [ packages.vunac-native-with-native ] ''
            export VUNA_ALT_NATIVE="${packages.vunac-native-with-native}/bin/vunac"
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

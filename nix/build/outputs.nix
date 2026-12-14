# 按系统组装 flake outputs；flake.nix 只负责输入与委托。
{ nixpkgs, self }:
let
  common = import ./common.nix { inherit nixpkgs; };
  inherit (common) systems forAllSystems pkgsFor;
  # 源输入统一取 flake 的 git 源：未跟踪 / 被 .gitignore 忽略的文件不进派生。
  srcRoot = self.outPath;
  inherit (nixpkgs) lib;

  # 版本号与构建类别（`VERSION` 是唯一真源）。release / nightly 由 CI 用
  # `VUNA_BUILD_KIND` / `VUNA_BUILD_DATE` 注入（`nix build --impure`）。
  buildInfo = import ./version.nix {
    inherit lib srcRoot;
    lastModified = self.lastModified or 0;
    dirty = self ? dirtyRev;
  };

  # 每个系统一份完整输出；再按 flake 的输出类型转置。
  perSystem =
    system:
    let
      pkgs = pkgsFor system;
      wasmTools = common.wasmTools pkgs;
      e2eTools = common.e2eTools pkgs;
      packages = import ./packages.nix {
        inherit pkgs srcRoot buildInfo;
        shellTools = common.shellTools pkgs;
        e2eTools = common.e2eTools pkgs;
      };
      # 自动化工具面：CLI + 插件目录，用 VUNA_EXEC_PATH 组合；不依赖产品捆绑包 `vuna`。
      # 编译器用 seed 二进制（与库包 store、插件 identity 文件同源），理由见
      # `packages.nix` 的 `automationPlugins`。
      automationPlugins = [
        packages.vuna-toolchain
        packages.vuna-fmt
        packages.vuna-lint
        packages.vuna-cost
        packages.vuna-lsp
        packages.vuna-repl
        packages.vuna-test
        packages.vunac-seed
        packages.vuna-target-wasm
      ];
      automation = {
        cli = packages.vuna-cli;
        dev = packages.vuna-dev;
        execPath = lib.concatMapStringsSep ":" (p: "${p}/bin") automationPlugins;
      };
      # check 登记：`checks/cases/<name>/case.toml` 是每条检查的声明。
      # 求值期只确认 case 目录完整；字段合法性由 `vuna-gate verify validate` 校验。
      caseRoot = ../../checks/cases;
      caseEntries = builtins.readDir caseRoot;
      caseDirs = builtins.filter (n: caseEntries.${n} == "directory") (builtins.attrNames caseEntries);
      missingCases = builtins.filter (n: !(builtins.pathExists (caseRoot + "/${n}/case.toml"))) caseDirs;
      checksError =
        if !(builtins.pathExists caseRoot) then
          "checks/cases 不存在"
        else if missingCases != [ ] then
          "case 目录缺少 case.toml：${toString missingCases}"
        else
          null;
    in
    if checksError != null then
      throw "checks: ${checksError}"
    else
      let
        # 工作树里的内建 `Core` 产物是构建输出（不入库）：一份完整精化接口、一份表面投影（导出表 + fixity）。
        # 进入 devShell 时用 Nix 构建的生成器刷一遍，保证自检 / 工具面读到的包源码完整。
        builtinArtifactsHook = ''
          if [ -f "$root/packages/shared/core/lib/Core.vuna" ] && [ -n "''${VUNA_BUILTIN_ARTIFACT:-}" ]; then
            mkdir -p "$root/packages/compiler/vunac-driver/lib/Vunac/Builtin" \
              "$root/packages/tools/toolkit-core/lib/Vuna/Toolkit"
            _builtin_state=$(mktemp -d)
            if VUNA_ELAB_FULL=1 VUNA_PKG_STATE="$_builtin_state" \
              "$VUNA_BUILTIN_ARTIFACT" --pkg "$root/packages/shared/core" \
              --out "$root/packages/compiler/vunac-driver/lib/Vunac/Builtin/CoreState.vuna" \
              --surface-out "$root/packages/tools/toolkit-core/lib/Vuna/Toolkit/CoreSurface.vuna" >/dev/null; then
              :
            else
              echo "warning: 生成内建 Core 产物失败（自检可能报缺模块）" >&2
            fi
            rm -rf "$_builtin_state"
          fi
        '';
        # 门禁环境：检查需要的二进制与工具都在 PATH / 环境变量里。
        # `toolsScope` 决定装不装工具插件（cli / cost / lsp / repl）：编译器侧的检查只跑
        # fmt / lint / toolchain / dev / test + 后端，工具侧才加产品面与 lsp/repl/cost。
        # `extraPackages` / `extraHook` 给 native profile 追加能力。
        checkShellOf =
          {
            toolsScope,
            extraPackages ? [ ],
            extraHook ? "",
          }:
          let
            pluginPackages = [
              packages.vunac-seed
              packages.vuna-gate
              packages.vuna-fmt
              packages.vuna-lint
              packages.vuna-test
              packages.vuna-toolchain
              packages.vuna-dev
              packages.vuna-target-wasm
              packages.vuna-builtin-artifact
              packages.vuna-native-ir
              packages.vunac-native-seed
            ]
            ++ (
              if toolsScope then
                [
                  automation.cli
                  packages.vuna-cost
                  packages.vuna-lsp
                  packages.vuna-repl
                  packages.vuna-release
                ]
              else
                [ ]
            );
            execPath =
              if toolsScope then
                automation.execPath
              else
                lib.concatMapStringsSep ":" (p: "${p}/bin") [ packages.vuna-target-wasm ];
          in
          pkgs.mkShell {
            packages =
              e2eTools
              ++ [
                pkgs.nixfmt
                pkgs.gdb
              ]
              ++ pluginPackages
              ++ extraPackages;
            shellHook = ''
              root=$(git rev-parse --show-toplevel 2>/dev/null || pwd)
              export VUNA_REPO_ROOT="$root"
              export VUNAC="${packages.vunac-seed}/bin/vunac"
              export VUNA_GATE="${packages.vuna-gate}/bin/vuna-gate"
              export VUNA_DEV="${packages.vuna-dev}/bin/vuna-dev"
              export VUNA_FMT="${packages.vuna-fmt}/bin/vuna-fmt"
              export VUNA_LINT="${packages.vuna-lint}/bin/vuna-lint"
              export VUNA_TEST="${packages.vuna-test}/bin/vuna-test"
              export VUNA_TOOLCHAIN="${packages.vuna-toolchain}/bin/vuna-toolchain"
              ${lib.optionalString toolsScope ''export VUNA="${automation.cli}/bin/vuna"''}
              ${lib.optionalString toolsScope ''export VUNA_COST="${packages.vuna-cost}/bin/vuna-cost"''}
              ${lib.optionalString toolsScope ''export VUNA_LSP="${packages.vuna-lsp}/bin/vuna-lsp"''}
              ${lib.optionalString toolsScope ''export VUNA_REPL="${packages.vuna-repl}/bin/vuna-repl"''}
              ${lib.optionalString toolsScope ''export VUNA_RELEASE="${packages.vuna-release}/bin/vuna-release"''}
              export VUNA_BUILTIN_ARTIFACT="${packages.vuna-builtin-artifact}/bin/vunac"
              export VUNA_EXEC_PATH="${execPath}"
              export VUNA_SEED="${packages.vunac-native-seed}/bin/vunac-seed"
              export VUNA_NATIVE_IR="${packages.vuna-native-ir}/bin/vuna-native-ir"
              export VUNA_BASE="$root/packages/shared/base"
              export VUNA_OBS_PKG="$root/packages/tools/obs"
              export VUNA_WASM_RUNNER="$root/wasm-host/run.mjs"
              # suite check 的预热包状态：与 Nix 派生的 `pkgState` 同源。
              export VUNA_PKG_STATE_SEED="${packages.vunac-lib}/store"
              ${builtinArtifactsHook}
              if [ -t 1 ] && [ -z "''${NIX_DEVSHELL_QUIET:-}" ]; then
                echo "vuna check shell (${
                  if toolsScope then "tools" else "compiler"
                }) — vuna-gate verify list|validate|plan|run"
              fi
            ''
            + extraHook;
          };
      in
      {
        inherit packages;

        # default 只给一个空 shell：工具与门禁命令都在 `.#check` / `.#check-native`
        # 的 `VUNA_*` 环境里，不在这里注入任何二进制或变量。
        devShells = {
          default = pkgs.mkShellNoCC { };

          # plan 环境：CI 的 plan 步骤只跑 `vuna-gate verify plan`（读 git、`checks/` 与
          # `vuna-test --inventory` 的 case 清单），不需要 check shell 的工具链闭包。
          plan = pkgs.mkShellNoCC {
            packages = [
              packages.vuna-gate
              packages.vuna-test
            ];
            shellHook = ''
              export VUNA_GATE="${packages.vuna-gate}/bin/vuna-gate"
              export VUNA_TEST="${packages.vuna-test}/bin/vuna-test"
            '';
          };

          # 门禁环境：检查逻辑在 `checks/*.sh`（POSIX sh）与 `vuna-gate`，这里只负责
          # “有工具可用”。`check` = 工具面全量（本地默认）；`check-compiler` 只装编译器侧
          # 需要的插件；native 自举类检查在 check-native / check-native-compiler。
          check = checkShellOf { toolsScope = true; };
          check-tools = checkShellOf { toolsScope = true; };
          check-compiler = checkShellOf { toolsScope = false; };
          check-native = checkShellOf {
            toolsScope = true;
            extraPackages = [ packages.vunac-native-with-native ];
            extraHook = ''
              export VUNA_ALT_NATIVE="${packages.vunac-native-with-native}/bin/vunac"
            '';
          };
          check-native-compiler = checkShellOf {
            toolsScope = false;
            extraPackages = [ packages.vunac-native-with-native ];
            extraHook = ''
              export VUNA_ALT_NATIVE="${packages.vunac-native-with-native}/bin/vunac"
            '';
          };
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

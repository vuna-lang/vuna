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
      wasmTools = common.wasmTools pkgs;
      e2eTools = common.e2eTools pkgs;
      packages = import ./packages.nix {
        inherit pkgs srcRoot;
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
      # 求值期只确认 case 目录完整；字段合法性由 `vuna-dev verify validate` 校验。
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
          if [ -f "$root/packages/core/lib/Core.vuna" ] && [ -n "''${VUNA_BUILTIN_ARTIFACT:-}" ]; then
            mkdir -p "$root/packages/vunac-driver/lib/Vunac/Builtin" \
              "$root/packages/toolkit-core/lib/Vuna/Toolkit"
            _builtin_state=$(mktemp -d)
            if VUNA_ELAB_FULL=1 VUNA_PKG_STATE="$_builtin_state" \
              "$VUNA_BUILTIN_ARTIFACT" --pkg "$root/packages/core" \
              --out "$root/packages/vunac-driver/lib/Vunac/Builtin/CoreState.vuna" \
              --surface-out "$root/packages/toolkit-core/lib/Vuna/Toolkit/CoreSurface.vuna" >/dev/null; then
              :
            else
              echo "warning: 生成内建 Core 产物失败（自检可能报缺模块）" >&2
            fi
            rm -rf "$_builtin_state"
          fi
        '';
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
                pkgs.gdb
                automation.cli
                automation.dev
                packages.vunac-native-seed
                packages.vuna-target-wasm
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
              export VUNA_SEED="${packages.vunac-native-seed}/bin/vunac-seed"
              export VUNA_NATIVE_IR="${packages.vuna-native-ir}/bin/vuna-native-ir"
              export VUNA_BASE="$root/packages/base"
              export VUNA_OBS_PKG="$root/packages/obs"
              export VUNA_WASM_RUNNER="$root/wasm-host/run.mjs"
              # suite check 的预热包状态：与 Nix 派生的 `pkgState` 同源。
              export VUNA_PKG_STATE_SEED="${packages.vunac-lib}/store"
              ${builtinArtifactsHook}
              if [ -t 1 ] && [ -z "''${NIX_DEVSHELL_QUIET:-}" ]; then
                echo "vuna check shell — vuna-dev verify list|validate|plan|run"
              fi
            ''
            + extraHook;
          };
      in
      {
        inherit packages;

        # default 是全量开发环境；需要种子时显式 `nix shell .#vunac-native-seed`。
        devShells = {
          default = pkgs.mkShell {
            packages = e2eTools ++ [
              pkgs.gdb
              packages.vuna-builtin-artifact
            ];
            # 单一包状态口径：默认包内 `.vuna`（`VUNA_PKG_STATE` 可整体重定向）。
            # 测试用独立根（`nix/build/run-tests.nix`），因为 suite 会故意破坏对象。
            shellHook = ''
              # 仓库内（含副 worktree）把 hooks 路径指向 .githooks：pre-commit 跑全仓库 fmt/lint/check。
              if git rev-parse --git-dir >/dev/null 2>&1 && [ "$(git config --get core.hooksPath || true)" != ".githooks" ]; then
                git config core.hooksPath .githooks
              fi
              export VUNA_BUILTIN_ARTIFACT="${packages.vuna-builtin-artifact}/bin/vunac"
              # 无 manifest 的单文件编译只认 base：指向当前仓库，而不是安装布局。
              if root=$(git rev-parse --show-toplevel 2>/dev/null); then
                export VUNA_BASE="$root/packages/base"
                ${builtinArtifactsHook}
              fi
              # 横幅只在交互式终端出现：`nix develop --command` 之类调用（含 NIX_DEVSHELL_QUIET=1）保持静默。
              if [ -t 1 ] && [ -z "''${NIX_DEVSHELL_QUIET:-}" ]; then
                echo "vuna dev shell（VUNA_PKG_STATE=''${VUNA_PKG_STATE:-默认包内 .vuna}）"
              fi
            '';
          };

          # plan 环境：CI 的 plan 步骤只跑 `vuna-dev verify plan`（读 git、`checks/` 与
          # `vuna test --inventory` 的 case 清单），不需要 check shell 的工具链闭包。
          plan = pkgs.mkShellNoCC {
            packages = [
              automation.cli
              automation.dev
            ];
            shellHook = ''
              export VUNA="${automation.cli}/bin/vuna"
              export VUNA_EXEC_PATH="${automation.execPath}"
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

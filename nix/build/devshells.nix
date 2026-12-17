# devShells：只负责「有工具可用」。命令行为、测试编排、门禁与基准都是仓库脚本。
#
# `default` 是空 shell（不注入任何工具或变量）；门禁环境都在 `check*` 的 `VUNA_*` 里，
# 由 `checks/*.sh` 与 `vuna-dev verify` 消费。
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
  # 自动化工具面：自举锚点编译器（`release-vunac`）+ 策略表里 `automation = true` 的插件，用
  # `VUNA_EXEC_PATH` 组合；不依赖产品捆绑包 `vuna`。编译器用锚点，与库包 store、
  # 插件 identity 文件同源。
  automationExecPath = lib.concatMapStringsSep ":" (p: "${p}/bin") (
    [ packages.release-vunac ] ++ map (dir: plugins.byDir.${dir}) (policy.select "automation" true)
  );

  # 工作树里的内建 `Core` 产物是构建输出（不入库）：一份完整精化接口、一份表面投影
  # （导出表 + fixity）。进入 devShell 时刷一遍，保证自检 / 工具面读到的包源码完整；
  # 生成逻辑在 `scripts/gen-builtin.sh`（与 pre-commit / 手工调用同一份）。
  builtinArtifactsHook = ''
    "$root/scripts/gen-builtin.sh" "$root"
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
        packages.release-vunac
      ]
      ++ map (dir: plugins.byDir.${dir}) (policy.select "checkShell" "always")
      ++ lib.optionals toolsScope (map (dir: plugins.byDir.${dir}) (policy.select "checkShell" "tools"))
      ++ [
        packages.src-vuna-builtin-artifact
        packages.src-vuna-native-ir
      ];
      # 编译器侧的 shell 只给自己选定的后端插件（tools 侧拿全量）。
      execPath =
        if toolsScope then
          automationExecPath
        else
          lib.concatMapStringsSep ":" (p: "${p}/bin") [ packages.vuna-target-wasm ];
    in
    pkgs.mkShell {
      packages =
        e2eTools
        ++ [
          pkgs.nixfmt
          treefmt
          pkgs.gdb
        ]
        ++ pluginPackages
        ++ extraPackages
        # 浏览器可跑面冒烟（`checks.vuna-wasm-browser-smoke`）只在 tools 侧跑。
        ++ lib.optionals toolsScope [
          pkgs.playwright
          pkgs.playwright-driver.browsers-chromium
        ];
      shellHook = ''
        root=$(git rev-parse --show-toplevel 2>/dev/null || pwd)
        export VUNA_REPO_ROOT="$root"
        export VUNAC="${packages.release-vunac}/bin/vunac"
        export VUNA_DEV="${packages.vuna-dev}/bin/vuna-dev"
        export VUNA_FMT="${packages.vuna-fmt}/bin/vuna-fmt"
        export VUNA_LINT="${packages.vuna-lint}/bin/vuna-lint"
        export VUNA_TREEFMT="${treefmt}/bin/treefmt"
        export VUNA_ACTIONLINT="${pkgs.actionlint}/bin/actionlint"
        export VUNA_SHELLCHECK="${pkgs.shellcheck}/bin/shellcheck"
        export VUNA_TEST="${packages.vuna-test}/bin/vuna-test"
        export VUNA_TOOLCHAIN="${packages.vuna-toolchain}/bin/vuna-toolchain"
        ${lib.optionalString toolsScope ''export VUNA="${packages.vuna-cli}/bin/vuna"''}
        ${lib.optionalString toolsScope ''export VUNA_COST="${packages.vuna-cost}/bin/vuna-cost"''}
        ${lib.optionalString toolsScope ''export VUNA_LSP="${packages.vuna-lsp}/bin/vuna-lsp"''}
        ${lib.optionalString toolsScope ''export VUNA_REPL="${packages.vuna-repl}/bin/vuna-repl"''}
        ${lib.optionalString toolsScope ''export VUNA_PLAYWRIGHT="${pkgs.playwright}"''}
        ${lib.optionalString toolsScope ''
          export VUNA_CHROMIUM="$(ls -d ${pkgs.playwright-driver.browsers-chromium}/chromium-*/chrome-linux64/chrome | head -1)"
        ''}
        export VUNA_RELEASE="${packages.vuna-release}/bin/vuna-release"
        export VUNA_BUILTIN_ARTIFACT="${packages.src-vuna-builtin-artifact}/bin/vunac"
        export VUNA_CORE_STATE="${packages.src-vuna-core-state}"
        export VUNA_EXEC_PATH="${execPath}"
        export VUNA_BOOTSTRAP="${packages.release-vunac}/bin/vunac"
        export VUNA_NATIVE_IR="${packages.src-vuna-native-ir}/bin/vuna-native-ir"
        export VUNA_BASE="$root/packages/shared/base"
        export VUNA_OBS_PKG="$root/packages/tools/obs"
        export VUNA_WASM_RUNNER="$root/wasm-host/run.mjs"
        ${builtinArtifactsHook}
        if [ -t 1 ] && [ "''${VUNA_DEVSHELL_QUIET:-}" != "1" ]; then
          echo "vuna check shell (${
            if toolsScope then "tools" else "compiler"
          }) — vuna-dev verify list|validate|plan|run"
        fi
      ''
      + extraHook;
    };
in
{
  default = pkgs.mkShellNoCC { };

  # plan 环境：CI 的 plan 步骤只跑 `vuna-dev verify plan`（读 git、`checks/` 与
  # `vuna-test --inventory` 的 case 清单），不需要 check shell 的工具链闭包。
  plan = pkgs.mkShellNoCC {
    packages = [
      packages.vuna-dev
      packages.vuna-test
    ];
    shellHook = ''
      export VUNA_DEV="${packages.vuna-dev}/bin/vuna-dev"
      export VUNA_TEST="${packages.vuna-test}/bin/vuna-test"
    '';
  };

  # 门禁环境：`check` = 工具面全量（本地默认）；`check-compiler` 只装编译器侧需要的
  # 插件；`subject = "native"` 的检查在 check-native / check-native-compiler。
  check = checkShellOf { toolsScope = true; };
  # CI 的 warm=tools job 按名字取这个 shell，与 `check` 同一份环境。
  check-tools = checkShellOf { toolsScope = true; };
  check-compiler = checkShellOf { toolsScope = false; };
  check-native = checkShellOf {
    toolsScope = true;
    extraPackages = [ packages.src-vunac ];
    extraHook = ''
      export VUNA_ALT_NATIVE="${packages.src-vunac}/bin/vunac"
    '';
  };
  check-native-compiler = checkShellOf {
    toolsScope = false;
    extraPackages = [ packages.src-vunac ];
    extraHook = ''
      export VUNA_ALT_NATIVE="${packages.src-vunac}/bin/vunac"
    '';
  };
}

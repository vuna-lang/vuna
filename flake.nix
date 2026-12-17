{
  description = "vuna — 函数式编程语言 vuna 的编译器";

  # 跟随 nixos-26.11 分支；具体 revision 由 flake.lock 固定。
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  # 公开只读二进制缓存：CI 推 `.#prewarm-<warm>` 工具链产物；受信用户或启用
  # `accept-flake-config` 的环境自动命中，不受信环境仍用 `cachix use vuna-lang`。
  # 它只对顶层 flake 生效，被当 input 引入时不会自动带过来。
  nixConfig = {
    extra-substituters = [ "https://vuna-lang.cachix.org" ];
    extra-trusted-public-keys = [
      "vuna-lang.cachix.org-1:ev2NdpUc0g168HjFRXL5l3+7bAxULY94mHrjJt2/pb4="
    ];
    connect-timeout = 10;
  };

  # 本文件是导出面：下面列出的名字就是对外契约；每个派生怎么构建在 nix/（见 nix/README.md）。
  #
  # 前缀只回答「字节从哪来」：
  #   release-*  已发布产物（`bootstrap.lock` 固定的自举锚点）
  #   src-*      本仓库源码 + 锚点现场产出（编译器各阶段、构建期生成物、生态包源码树）
  #   其余       用户面产品与命令（装了能跑），按定义由源码构建
  outputs =
    { self, nixpkgs, ... }:
    let
      sets = import ./nix/outputs.nix { inherit nixpkgs self; };
      each = f: nixpkgs.lib.genAttrs sets.systems (system: f sets.perSystem.${system});
      eachPkg = f: each (s: f s.packages);
      app = p: {
        type = "app";
        program = "${p}/bin/${p.meta.mainProgram}";
      };
    in
    {
      # ── packages：用户面（装了能跑）+ 仓库构建产物 ─────────────────────────
      packages = eachPkg (p: {
        # 用户面。`vuna` 自带 base / obs / wasm-host，单装其它插件不含标准库。
        default = p.vuna;
        vuna = p.vuna;
        vuna-fmt = p.vuna-fmt;
        vuna-lint = p.vuna-lint;
        vuna-lsp = p.vuna-lsp;
        vuna-repl = p.vuna-repl;
        vuna-cost = p.vuna-cost;
        vuna-test = p.vuna-test;
        vuna-toolchain = p.vuna-toolchain;
        # 后端插件：编译器按 `VUNA_EXEC_PATH` 找它。
        vuna-target-wasm = p.vuna-target-wasm;

        # 编译器（`src-`：锚点编当前源码）。`src-vunac` 是开发 / 门禁口径的 native
        # 编译器，不在自举链上；`--target native` 在进程内完成，后端插件按 `VUNA_EXEC_PATH` 组合。
        src-vunac = p.src-vunac;
        src-vunac-wasm = p.src-vunac-wasm;
        src-vunac-debug = p.src-vunac-debug; # 未 strip，只给 gdb
        # 自举链：锚点 → stage1 → stage2 → stage3（stage2 == stage3）。
        src-vunac-stage1 = p.src-vunac-stage1;
        src-vunac-stage2 = p.src-vunac-stage2;
        src-vunac-stage3 = p.src-vunac-stage3;

        # 生态包源码树（三方按 path 依赖或 `VUNA_BASE` 用），不是可执行。
        src-vuna-base = p.src-vuna-base;
        src-vuna-obs = p.src-vuna-obs;

        # 仓库构建产物：生成物 / 调试入口 / 预热集合。
        src-vuna-core-state = p.src-vuna-core-state; # CoreState + CoreSurface，构建期生成
        src-vuna-builtin-artifact = p.src-vuna-builtin-artifact; # 上面那份产物的生成器
        src-vuna-version-module = p.src-vuna-version-module;
        src-vuna-build-version = p.src-vuna-build-version; # 完整版本串（发布流水线读它）
        src-vuna-native-ir = p.src-vuna-native-ir; # native 后端 IR dump 入口
        vuna-cli = p.vuna-cli; # 只有路由，不含插件目录
        vuna-dev = p.vuna-dev; # 仓库专用（verify / obs / map）
        vuna-release = p.vuna-release; # 发布门禁
        prewarm-compiler = p.prewarm-compiler; # CI 推 Cachix 的符号链接聚合
        prewarm-tools = p.prewarm-tools;

        # 自举锚点（stage0）：`bootstrap.lock` 指向的已发布二进制，解包 + sha256 校验。
        release-vunac = p.release-vunac;
      });

      # ── apps：只有「命令名 ≠ 包名」的入口需要登记 ──────────────────────────
      # 其余 `nix run .#vuna-fmt` 之类由 nix run 回退到 `packages.<sys>.<name>`。
      apps = eachPkg (p: {
        default = app p.vuna;
        vuna = app p.vuna;
        vunac = app p.release-vunac; # 自举锚点：与 `vuna` 捆绑包、门禁同源
      });

      # ── devShells：工具与 VUNA_* 环境；default 是空 shell ─────────────────
      devShells = each (s: {
        default = s.devShells.default;
        plan = s.devShells.plan; # CI plan：vuna-dev + vuna-test
        check = s.devShells.check; # 工具面全量（本地默认）
        check-tools = s.devShells.check-tools; # 与 check 同环境；CI 的 warm=tools 用它
        check-compiler = s.devShells.check-compiler; # 只装编译器侧插件
        check-native = s.devShells.check-native; # check + src-vunac（VUNA_ALT_NATIVE）
        check-native-compiler = s.devShells.check-native-compiler;
      });

      # ── 其余输出 ────────────────────────────────────────────────────────
      # 库包接口缓存：插件构建读它，对外没有语义，不要当 API。
      legacyPackages = each (s: {
        internal.libStores = s.libStores;
      });
      formatter = each (s: s.formatter);
      # 三方仓库入口：mkVunaPackage（构建包）+ overlay（nixpkgs 属性）。
      lib = sets.lib;
      overlays.default = sets.lib.overlay;
    };
}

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
        # 当前源码编出的编译器（stage 1）；`--target native` 在进程内完成。
        vunac-native = p.vunac-native;
        vunac-native-with-wasm = p.vunac-native-with-wasm;
        # 生态包源码树（三方按 path 依赖或 `VUNA_BASE` 用），不是可执行。
        vuna-base = p.vuna-base;
        vuna-obs = p.vuna-obs;

        # 仓库构建产物：自举链 / 生成物 / 调试入口 / 预热集合。
        vunac-bootstrap = p.vunac-bootstrap; # stage 0：bootstrap.lock 的已发布二进制
        vunac-stage1 = p.vunac-stage1;
        vunac-stage2 = p.vunac-stage2;
        vunac-stage3 = p.vunac-stage3; # stage2 == stage3
        vuna-core-state = p.vuna-core-state; # CoreState + CoreSurface，构建期生成
        vuna-builtin-artifact = p.vuna-builtin-artifact; # 上面那份产物的生成器
        vuna-version-module = p.vuna-version-module;
        vuna-build-version = p.vuna-build-version; # 完整版本串（发布流水线读它）
        vuna-native-ir = p.vuna-native-ir; # native 后端 IR dump 入口
        vunac-native-debug = p.vunac-native-debug; # 未 strip，只给 gdb
        vuna-cli = p.vuna-cli; # 只有路由，不含插件目录
        vuna-dev = p.vuna-dev; # 仓库专用（verify / obs / map）
        vuna-release = p.vuna-release; # 发布门禁
        prewarm-compiler = p.prewarm-compiler; # CI 推 Cachix 的符号链接聚合
        prewarm-tools = p.prewarm-tools;
      });

      # ── apps：`nix run .#<name>` 的可执行入口 ─────────────────────────────
      apps = eachPkg (p: {
        default = app p.vuna;
        vuna = app p.vuna;
        vuna-fmt = app p.vuna-fmt;
        vuna-lint = app p.vuna-lint;
        vuna-lsp = app p.vuna-lsp;
        vuna-repl = app p.vuna-repl;
        vuna-cost = app p.vuna-cost;
        vuna-test = app p.vuna-test;
        vuna-toolchain = app p.vuna-toolchain;
        vuna-dev = app p.vuna-dev;
        vuna-release = app p.vuna-release;
        vunac = app p.vunac-bootstrap; # 门禁 / CI 用的自举锚点编译器
      });

      # ── devShells：工具与 VUNA_* 环境；default 是空 shell ─────────────────
      devShells = each (s: {
        default = s.devShells.default;
        plan = s.devShells.plan; # CI plan：vuna-dev + vuna-test
        check = s.devShells.check; # 工具面全量（本地默认）
        check-tools = s.devShells.check-tools; # 与 check 同环境；CI 的 warm=tools 用它
        check-compiler = s.devShells.check-compiler; # 只装编译器侧插件
        check-native = s.devShells.check-native; # check + stage 1（VUNA_ALT_NATIVE）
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

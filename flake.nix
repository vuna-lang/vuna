{
  description = "vuna — 函数式编程语言 vuna 的编译器";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  nixConfig = {
    extra-substituters = [ "https://vuna-lang.cachix.org" ];
    extra-trusted-public-keys = [
      "vuna-lang.cachix.org-1:ev2NdpUc0g168HjFRXLl3+7bAxULY94mHrjJt2/pb4="
    ];
    connect-timeout = 10;
  };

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
      # ── packages：单一 vuna 二进制与仓库构建产物 ─────────────────────────
      packages = eachPkg (p: {
        default = p.vuna;
        vuna = p.vuna;

        # 当前源码 native 构建与自举链。
        src-vuna = p.src-vuna;
        src-vuna-debug = p.src-vuna-debug;
        src-vuna-stage1 = p.src-vuna-stage1;
        src-vuna-stage2 = p.src-vuna-stage2;
        src-vuna-stage3 = p.src-vuna-stage3;

        # 生态包源码树（三方按 path 依赖或 `VUNA_BASE` 用），不是可执行。
        src-vuna-base = p.src-vuna-base;
        src-vuna-obs = p.src-vuna-obs;

        # 仓库构建产物。
        src-vuna-version-module = p.src-vuna-version-module;
        src-vuna-build-version = p.src-vuna-build-version;

        # 自举锚点（stage0）：`bootstrap.lock` 指向的上一版 vuna 二进制。
        release-vuna = p.release-vuna;
      });

      # ── apps：默认 app 是 pin 的上一版 vuna 二进制 ───────────────────────
      apps = eachPkg (p: {
        default = app p.release-vuna;
        vuna = app p.vuna;
        stage0-vuna = app p.release-vuna;
      });

      devShells = each (s: {
        default = s.devShells.default;
        check = s.devShells.check;
      });

      legacyPackages = each (s: {
        internal.libStores = s.libStores;
      });
      formatter = each (s: s.formatter);
      lib = sets.lib;
      overlays.default = sets.lib.overlay;
    };
}

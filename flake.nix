{
  description = "vuna — 函数式编程语言 vuna 的编译器";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  nixConfig = {
    extra-substituters = [ "https://vuna-lang.cachix.org" ];
    extra-trusted-public-keys = [
      "vuna-lang.cachix.org-1:ev2NdpUc0g168HjFRXL5l3+7bAxULY94mHrjJt2/pb4="
    ];
    connect-timeout = 10;
  };

  outputs =
    { self, nixpkgs, ... }:
    let
      sets = import ./nix/outputs.nix { inherit nixpkgs self; };
      each = f: nixpkgs.lib.genAttrs sets.systems (system: f sets.perSystem.${system});
      eachPkg = f: each (s: f s.packages);
    in
    {
      # ── packages：默认是 pin 的 stage0；其余为当前源码构建与自举链 ─────────
      packages = eachPkg (p: {
        default = p.release-vuna;

        # 当前源码 native 构建与自举链。
        src-vuna = p.src-vuna;
        src-vuna-debug = p.src-vuna-debug;
        src-vuna-stage1 = p.src-vuna-stage1;
        src-vuna-stage2 = p.src-vuna-stage2;
        src-vuna-stage3 = p.src-vuna-stage3;

        # 默认包源码树（打包进编译器 home 的默认库源），不是可执行。
        src-base = p.src-base;
        src-prelude = p.src-prelude;
        src-test = p.src-test;

        # 仓库构建产物。
        src-vuna-version-module = p.src-vuna-version-module;
        src-vuna-build-version = p.src-vuna-build-version;

        # 自举锚点（stage0）：`bootstrap.lock` 指向的上一版 vuna 二进制。
        release-vuna = p.release-vuna;
      });

      devShells = each (s: {
        default = s.devShells.default;
      });

      legacyPackages = each (s: {
        internal.libStores = s.libStores;
      });
      formatter = each (s: s.formatter);
      lib = sets.lib;
      overlays.default = sets.lib.overlay;
    };
}

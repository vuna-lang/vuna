# 三方仓库的入口：构建 Vuna 包的派生（`mkVunaPackage`）与 nixpkgs overlay。
#
# 只列构建 / 组合需要的东西；不把内部派生名做成 API（那些走 `packages` / `internal`）。
{ lib, all }:
let
  mkVunaPackage = (import ./mk-vuna-package.nix { inherit lib; }).mkVunaPackage;

  # overlay 的包来自本 flake 自己的 nixpkgs（构建图以它为输入），不是 `prev`；
  # 对 NixOS 用户来说这是唯一需要知道的差别。
  pick =
    system: name:
    if all ? ${system} && all.${system}.packages ? ${name} then
      all.${system}.packages.${name}
    else
      throw "vuna overlay: ${name} 不支持 ${system}";

  overlay =
    final: prev:
    let
      system = prev.stdenv.hostPlatform.system;
    in
    {
      vuna = pick system "vuna";
      vuna-fmt = pick system "vuna-fmt";
      vuna-lint = pick system "vuna-lint";
      vuna-lsp = pick system "vuna-lsp";
      vuna-repl = pick system "vuna-repl";
      vuna-test = pick system "vuna-test";
      vuna-toolchain = pick system "vuna-toolchain";
      vunac-native = pick system "vunac-native";
      vunac-native-with-wasm = pick system "vunac-native-with-wasm";
    };
in
{
  inherit
    mkVunaPackage
    overlay
    ;
}

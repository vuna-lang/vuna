# 三方仓库的入口：构建 Vuna 包的派生（`mkVunaPackage`）与 nixpkgs overlay。
{
  lib,
  all,
}:
let
  mkVunaPackage = (import ./mk-vuna-package.nix { inherit lib; }).mkVunaPackage;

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
      vuna = pick system "src-vuna";
    };
in
{
  inherit
    mkVunaPackage
    overlay
    ;
}

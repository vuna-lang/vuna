# 构建版本串（`<version>[.local.<源身份>]`）：发布流水线读它，写入产物 `lib/vuna/build-version`。
{ pkgs, buildInfo }:
let
  buildVersionFile = pkgs.writeText "src-vuna-build-version" "${buildInfo.full}\n";
in
{
  src-vuna-build-version = buildVersionFile;

  packages = {
    src-vuna-build-version = buildVersionFile;
  };
}

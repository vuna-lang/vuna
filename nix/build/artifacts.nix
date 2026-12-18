# 构建期生成的版本模块（发布序列上的版本号）。
#
# 编译器内建 `Core` 已改为运行时从随安装分发的 prelude 源码读取，不再生成
# `CoreState` / `CoreSurface` 内嵌产物。
{
  pkgs,
  buildInfo,
  source,
}:
let
  inherit (buildInfo) version;
in
rec {
  src-vuna-version-module = pkgs.runCommand "src-vuna-version-module" { } ''
    mkdir -p "$out"
    cp ${pkgs.writeText "Version.vuna" buildInfo.module} "$out/Version.vuna"
  '';

  # 把生成的版本模块装回被拷贝的包源码树。
  installVersionModule = ''
    if [ -d packages/shared/compiler-base ]; then
      mkdir -p packages/shared/compiler-base/lib/Vunac/Base
      cp ${src-vuna-version-module}/Version.vuna packages/shared/compiler-base/lib/Vunac/Base/Version.vuna
      chmod u+w packages/shared/compiler-base/lib/Vunac/Base/Version.vuna
    fi
  '';

  # 完整构建串（`<version>[.local.<日期>]`）：发布流水线在小步骤里读它。
  src-vuna-build-version = pkgs.writeText "src-vuna-build-version" "${buildInfo.full}\n";

  packages = {
    inherit
      src-vuna-version-module
      src-vuna-build-version
      ;
  };
}

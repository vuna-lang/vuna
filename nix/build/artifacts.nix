# 构建期生成的产物：Core 内建模块、版本模块、native IR 调试入口。
#
# 这些派生的输入只有当前源码与自举锚点；产物路径里的逻辑名不携带构建根，可以安全放进
# store。会编译 vuna 源码的派生都通过 `installBuiltinArtifacts` 把生成物装进被拷贝的
# 包源码树。
{
  pkgs,
  buildInfo,
  anchor,
  builders,
  source,
  graph,
}:
let
  inherit (builders) mkStage;
  inherit (buildInfo) version;
  inherit (source) srcFor;
  inherit (graph) closure;
in
rec {
  # 生成器自身的构建占位：`BuiltinArtifact` 静态 import 驱动，驱动又 import
  # `Vunac.Builtin.CoreState`。生成器只编译 `packages/shared/prelude`（`packageOwnsBuiltin` 为真），
  # 不会读 payload，所以占位模块足以打破「生成器依赖自己的产物」这个环。
  coreStateStub = pkgs.writeText "Vunac-Builtin-CoreState-stub.vuna" ''
    module Vunac.Builtin.CoreState where

    export coreStateCodec : String
    coreStateCodec = "elab-unit 2"

    export coreStateSrcDigest : String
    coreStateSrcDigest = ""

    export coreStatePayload : String
    coreStatePayload = "@core-state-stub"
  '';

  # Core 内建产物生成器：用**自举锚点**编 `vunac` 的 `Apps.Debug.BuiltinArtifact` 入口成独立二进制。二进制只装在
  # `$out/bin/vunac`；`src-vuna-core-state` 与 devShell / 构建派生在仓库根布局里运行它生成真实产物。
  src-vuna-builtin-artifact = mkStage {
    name = "src-vuna-builtin-artifact-${version}";
    description = "generate Vunac.Builtin.CoreState from packages/shared/prelude";
    mainProgram = "vunac";
    build = ''
      mkdir -p "$out/bin"
      cp -r ${srcFor "vunac" closure.vunac}/packages packages
      chmod -R u+w .
      mkdir -p packages/compiler/vunac-driver/lib/Vunac/Builtin
      cp ${coreStateStub} packages/compiler/vunac-driver/lib/Vunac/Builtin/CoreState.vuna
      chmod u+w packages/compiler/vunac-driver/lib/Vunac/Builtin/CoreState.vuna
      export VUNA_ELAB_FULL=1
      # 全新包状态：产物必须只由当前源码 + 当前编译器决定，不能吃上一次构建的接口缓存。
      export VUNA_PKG_STATE="$TMPDIR/state"
      mkdir -p "$VUNA_PKG_STATE"
      ${anchor.pkg}/bin/vunac pack --target native --app-name vuna-builtin-artifact --out "$TMPDIR/gen" packages/compiler/vunac
      cp "$TMPDIR/gen/vuna-builtin-artifact/bin/vuna-builtin-artifact" "$out/bin/vunac"
    '';
  };

  # 真正的内建 `Core` 产物：构建期从 `packages/shared/prelude` 生成，不入库。
  # 一份完整精化接口（编译器用），一份表面投影（导出表 + fixity，工具链用）；同一次精化、
  # 同一份真源。
  src-vuna-core-state =
    pkgs.runCommand "src-vuna-core-state-${version}"
      {
        meta.description = "generated Core artifacts from packages/shared/prelude (elab unit + tool surface)";
      }
      ''
        mkdir -p "$out"
        cp -r ${srcFor "prelude" closure.prelude}/packages packages
        chmod -R u+w packages
        export VUNA_ELAB_FULL=1
        export VUNA_PKG_STATE="$TMPDIR/state"
        mkdir -p "$VUNA_PKG_STATE"
        ${src-vuna-builtin-artifact}/bin/vunac --pkg packages/shared/prelude \
          --out "$out/CoreState.vuna" \
          --surface-out "$out/CoreSurface.vuna"
      '';

  # 构建期生成的版本模块（发布序列上的版本号）。会编译 vuna 源码的派生都通过
  # `installBuiltinArtifacts` 把它装进被拷贝的包源码树，覆盖仓库里提交的占位模块。
  src-vuna-version-module = pkgs.runCommand "src-vuna-version-module" { } ''
    mkdir -p "$out"
    cp ${pkgs.writeText "Version.vuna" buildInfo.module} "$out/Version.vuna"
  '';

  # 把生成的内建产物装回被拷贝的包源码树：编译 `vunac-driver` 的派生要 CoreState，
  # 编译 / 消费 `vuna-toolkit-core` 的派生要表面投影；所有编译 vuna 源码的派生都要版本模块。
  installBuiltinArtifacts = ''
    if [ -d packages/shared/compiler-base ]; then
      mkdir -p packages/shared/compiler-base/lib/Vunac/Base
      cp ${src-vuna-version-module}/Version.vuna packages/shared/compiler-base/lib/Vunac/Base/Version.vuna
      chmod u+w packages/shared/compiler-base/lib/Vunac/Base/Version.vuna
    fi
    if [ -d packages/compiler/vunac-driver ]; then
      mkdir -p packages/compiler/vunac-driver/lib/Vunac/Builtin
      cp ${src-vuna-core-state}/CoreState.vuna packages/compiler/vunac-driver/lib/Vunac/Builtin/CoreState.vuna
      chmod u+w packages/compiler/vunac-driver/lib/Vunac/Builtin/CoreState.vuna
    fi
    if [ -d packages/tools/toolkit-core ]; then
      mkdir -p packages/tools/toolkit-core/lib/Vuna/Toolkit
      cp ${src-vuna-core-state}/CoreSurface.vuna packages/tools/toolkit-core/lib/Vuna/Toolkit/CoreSurface.vuna
      chmod u+w packages/tools/toolkit-core/lib/Vuna/Toolkit/CoreSurface.vuna
    fi
  '';

  # 完整构建串（`<version>[.local.<日期>]`）：发布流水线在小步骤里读它，不必为此构建整个
  # `vuna` 捆绑包；`VUNA_BUILD_KIND` 与 bundle 用同一个（需要 `nix --impure`）。
  src-vuna-build-version = pkgs.writeText "src-vuna-build-version" "${buildInfo.full}\n";

  # native 后端的 IR 调试入口（`packages/compiler/vunac/apps/Debug/NativeIr.vuna`）：只服务
  # 工具 / 排障（`vuna-dev ir dump --after native.*` 转发到这里），不发布、不进 bundle。
  src-vuna-native-ir = mkStage {
    name = "src-vuna-native-ir-${version}";
    description = "native backend IR dump (debug entry)";
    mainProgram = "vuna-native-ir";
    build = ''
      mkdir -p "$out/bin"
      cp -r ${srcFor "vunac" closure.vunac}/packages packages
      chmod -R u+w .
      ${installBuiltinArtifacts}
      export VUNA_ELAB_FULL=1
      export VUNA_PKG_STATE="$TMPDIR/state"
      mkdir -p "$VUNA_PKG_STATE"
      ${anchor.pkg}/bin/vunac pack --target native --app-name vuna-native-ir --out "$TMPDIR/ir" packages/compiler/vunac
      cp "$TMPDIR/ir/vuna-native-ir/bin/vuna-native-ir" "$out/bin/vuna-native-ir"
    '';
  };

  packages = {
    inherit
      src-vuna-builtin-artifact
      src-vuna-core-state
      src-vuna-version-module
      src-vuna-build-version
      src-vuna-native-ir
      ;
    core-state-stub = coreStateStub;
  };
}

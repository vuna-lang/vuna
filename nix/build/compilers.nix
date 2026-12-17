# 编译器产物（`src-` 前缀）：锚点编当前源码的 native 编译器、调试版、自举链三跳，
# 以及带后端插件的组合。锚点本身在 `nix/anchor.nix`（`release-vunac`）。
{
  pkgs,
  lib,
  buildInfo,
  graph,
  source,
  builders,
  artifacts,
  libs,
  plugins,
  anchor,
}:
let
  inherit (builders) mkStage;
  inherit (buildInfo) version;
  inherit (source) srcFor;
  inherit (graph.closure) vunac;
  inherit (artifacts) installBuiltinArtifacts;

  vunacLib = libs.libPkgs.vunac;

  compiler = anchor.pkg;

  # native 编译器：由自举锚点把当前编译器源码编到 native（开发 / 门禁口径，不在自举链上）。
  # 它是开发 / CI 产物（不进编译器闭包），口径见 docs/reference/backends/native-selfhost.md。
  # 产物自己的运行期例程由锚点（stage0）的生成器发射，与 `src-vunac-stage1` 同一性质；验证
  # 生成器改动要看 `src-vunac-stage2`（见 docs/reference/backends/native-runtime.md「验证」）。
  #
  # 只装二进制和身份文件：`--target native` 在进程内完成，多个后端用 `VUNA_EXEC_PATH` 组合。
  # `build-id` 由 `pack` 写进产物目录（编译器源码闭包身份），`cache-tag` 是二进制摘要
  # （Loader.Fingerprint 分别读它们）。
  vunacNativeBuild = ''
    mkdir -p "$out/bin"
    cp -r ${srcFor "native" vunac}/packages packages
    chmod -R u+w packages
    ${installBuiltinArtifacts}
    export VUNA_PKG_STATE="$TMPDIR/vuna-state"
    export VUNA_ELAB_FULL=1
    mkdir -p "$VUNA_PKG_STATE"
    # 复用 vunac-lib 的包状态：接口与目标无关（`--target native` 只影响 codegen），
    # 这里只算 compiler 自己的模块。
    cp -a --reflink=auto --no-preserve=mode ${vunacLib}/store/. "$VUNA_PKG_STATE/"
    chmod -R u+w "$VUNA_PKG_STATE"
    ${compiler}/bin/vunac pack --app-name default packages/compiler/vunac --target native --out "$TMPDIR/native"
    cp "$TMPDIR/native/vunac/bin/vunac" "$out/bin/vunac"
    if [ -f "$TMPDIR/native/vunac/build-id" ]; then cp "$TMPDIR/native/vunac/build-id" "$out/build-id"; fi
    sha256sum "$out/bin/vunac" | cut -d' ' -f1 > "$out/cache-tag"
  '';

  # 编译派生：输入只有当前源码与自举锚点。完整构建串**不写在这里**——local 串带构建
  # 日期，写进 build script 会让跨天提交把未变的编译器重编一遍。
  src-vunac-compiled = mkStage {
    name = "src-vunac-compiled-${version}";
    description = "vuna compiler built for x86-64 native (self-host checks)";
    mainProgram = "vunac";
    build = vunacNativeBuild;
  };

  # 身份包装：只拷二进制与身份文件，再把完整构建串写到产物根（`vunac --version` 读它）。
  # 版本串变化时只有这一层重编。
  src-vunac =
    pkgs.runCommand "src-vunac-${version}"
      {
        meta = {
          description = "vuna compiler built from current sources (native host) with build identity";
          mainProgram = "vunac";
          license = lib.licenses.mit;
        };
      }
      ''
        mkdir -p "$out/bin"
        cp ${src-vunac-compiled}/bin/vunac "$out/bin/vunac"
        cp ${src-vunac-compiled}/cache-tag "$out/cache-tag"
        if [ -f ${src-vunac-compiled}/build-id ]; then
          cp ${src-vunac-compiled}/build-id "$out/build-id"
        fi
        printf '%s\n' "${buildInfo.full}" > "$out/build-version"
      '';

  # 未 strip 的同源编译器：只给 gdb / DWARF 级调试（不进编译器闭包，也不参与门禁）。
  src-vunac-debug = mkStage {
    name = "src-vunac-debug-${version}";
    description = "vuna compiler built for x86-64 native, unstripped (gdb)";
    mainProgram = "vunac";
    build = vunacNativeBuild;
    strip = false;
  };

  # 自举链的每一跳：上一跳的编译器用 `--opt 3` 与全新包状态编当前源码。口径与
  # `scripts/release/bootstrap.sh` 相同；派生化让 bump / release / 门禁共享 store 缓存
  # （输入只由源码与锚点决定）。保留 `pack` 的伴生文件与 `.s` 审计集，产物不 strip
  # （发布资产就是 `pack` 的输出）。
  chainStage =
    { stage, prev }:
    mkStage {
      name = "src-vunac-${stage}-${version}";
      description = "vuna bootstrap chain ${stage} (source build, x86-64 native)";
      mainProgram = "vunac";
      strip = false;
      build = ''
        cp -r ${srcFor "native" vunac}/packages packages
        chmod -R u+w packages
        ${installBuiltinArtifacts}
        mkdir -p "$out" "$TMPDIR/state"
        export VUNA_PKG_STATE="$TMPDIR/state"
        export VUNA_ELAB_FULL=1
        export VUNA_IFACE_WRITE_OFF=1
        ${prev}/bin/vunac pack --app-name default --target native --opt 3 --out "$TMPDIR/stage" packages/compiler/vunac
        cp -r "$TMPDIR/stage/vunac/." "$out/"
      '';
    };

  src-vunac-stage1 = chainStage {
    stage = "stage1";
    prev = compiler;
  };

  src-vunac-stage2 = chainStage {
    stage = "stage2";
    prev = src-vunac-stage1;
  };

  src-vunac-stage3 = chainStage {
    stage = "stage3";
    prev = src-vunac-stage2;
  };

  # 编译器 + 选定后端插件：产物目录里装哪些 `vuna-target-*` 就是它能直接编哪些目标。
  # native 已内建在 `vunac` 里；wasm 仍是独立进程插件，组装只拷贝、不重编。
  compilerHosts = {
    native = src-vunac;
  };

  pluginBins = {
    wasm = plugins.packages.vuna-target-wasm;
  };

  mkCompilerWith =
    {
      name,
      host,
      backends,
    }:
    pkgs.runCommand name
      {
        meta = {
          description = "vuna compiler (${host} host) with ${lib.concatStringsSep ", " backends} backend plugin(s)";
          mainProgram = "vunac";
          license = lib.licenses.mit;
        };
      }
      ''
        mkdir -p "$out/bin"
        cp ${compilerHosts.${host}}/bin/vunac "$out/bin/vunac"
        ${lib.concatMapStrings (b: ''
          cp ${pluginBins.${b}}/bin/vuna-target-${b} "$out/bin/"
        '') backends}
        cp ${compilerHosts.${host}}/cache-tag "$out/cache-tag"
        if [ -f ${compilerHosts.${host}}/build-id ]; then cp ${compilerHosts.${host}}/build-id "$out/build-id"; fi
        if [ -f ${compilerHosts.${host}}/build-version ]; then cp ${compilerHosts.${host}}/build-version "$out/build-version"; fi
      '';

  src-vunac-wasm = mkCompilerWith {
    name = "src-vunac-wasm-${version}";
    host = "native";
    backends = [ "wasm" ];
  };
in
{
  packages = {
    inherit
      src-vunac
      src-vunac-debug
      src-vunac-wasm
      src-vunac-stage1
      src-vunac-stage2
      src-vunac-stage3
      ;
  };
}

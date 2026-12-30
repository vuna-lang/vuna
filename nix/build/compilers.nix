# 单一 vuna 二进制产物：当前源码 native 构建与自举链 stage1/2/3。
{
  pkgs,
  lib,
  home,
  buildInfo,
  graph,
  source,
  builders,
  artifacts,
  anchor,
  # 项目资源预算的环境导出（`nix/lib/budgets.nix` 的 env）。
  budgetEnv ? "",
}:
let
  inherit (builders) mkStage;
  inherit (buildInfo) version;
  inherit (source)
    srcFor
    baseSrc
    preludeSrc
    testSrc
    ;
  # 编译器源码和三个默认库都从当前仓库源码编译；构建目录带根 manifest，
  # 通过 workspace override 解析当前默认包而不是上一跳随包携带的源码。
  workspaceSrcDeps = graph.dirs;
  inherit (artifacts) installVersionModule;

  compiler = anchor.pkg;

  # 当前源码 built 的 native 统一二进制（开发 / 门禁口径，也在自举链之外）。
  vunaNativeBuild = ''
    mkdir -p "$out/bin"
    cp -r ${srcFor "native" workspaceSrcDeps}/packages packages
    cp ${srcFor "native" workspaceSrcDeps}/vuna.toml vuna.toml
    chmod -R u+w packages
    ${installVersionModule}
    ${budgetEnv}
    export VUNA_PKG_STATE="$TMPDIR/vuna-state"
    export VUNA_ELAB_FULL=1
    mkdir -p "$VUNA_PKG_STATE"
    vuna=${compiler}/bin/vuna
    "$vuna" build --out "$TMPDIR/native" packages/vuna
    bin=$(find "$TMPDIR/native" -type f -path '*/bin/*' | head -n 1)
    [ -n "$bin" ] || { echo "vuna: build produced no binary" >&2; exit 1; }
    cp "$bin" "$out/bin/vuna"
    ${home.installData {
      base = baseSrc;
      prelude = preludeSrc;
      test = testSrc;
    }}
    if [ -f "${compiler}/lib/vuna/build-id" ]; then
      cp "${compiler}/lib/vuna/build-id" "$out/lib/vuna/build-id"
    elif [ -f "$TMPDIR/native/build-id" ]; then
      cp "$TMPDIR/native/build-id" "$out/lib/vuna/build-id"
    fi
    ids=$("$out/bin/vuna" build --identity-only packages/vuna)
    buildid=$(printf '%s\n' "$ids" | sed -n 's/^build-id=//p' | head -n 1)
    cachetag=$(printf '%s\n' "$ids" | sed -n 's/^cache-tag=//p' | head -n 1)
    [ -n "$buildid" ] || { echo "vuna: identity-only 没有输出 build-id" >&2; exit 1; }
    [ -n "$cachetag" ] || { echo "vuna: identity-only 没有输出 cache-tag" >&2; exit 1; }
    rm -f "$out/lib/vuna/build-id" "$out/lib/vuna/cache-tag"
    printf '%s\n' "$buildid" > "$out/lib/vuna/build-id"
    printf '%s\n' "$cachetag" > "$out/lib/vuna/cache-tag"
  '';

  src-vuna-compiled = mkStage {
    name = "src-vuna-compiled-${version}";
    description = "vuna unified binary built from current sources (native host)";
    mainProgram = "vuna";
    build = vunaNativeBuild;
  };

  src-vuna =
    pkgs.runCommand "src-vuna-${version}"
      {
        meta = {
          description = "vuna binary built from current sources (native host) with build identity";
          mainProgram = "vuna";
          license = lib.licenses.mit;
        };
      }
      ''
        mkdir -p "$out/bin"
        cp ${src-vuna-compiled}/bin/vuna "$out/bin/vuna"
        ${home.copyLibVuna "${src-vuna-compiled}"}
        printf '%s\n' "${buildInfo.full}" > "$out/lib/vuna/build-version"
      '';

  src-vuna-debug = mkStage {
    name = "src-vuna-debug-${version}";
    description = "vuna unified binary built from current sources, unstripped (gdb)";
    mainProgram = "vuna";
    build = vunaNativeBuild;
    strip = false;
  };

  chainStage =
    { stage, prev }:
    mkStage {
      name = "src-vuna-${stage}-${version}";
      description = "vuna bootstrap chain ${stage} (source build, x86-64 native)";
      mainProgram = "vuna";
      strip = false;
      nativeBuildInputs = [ pkgs.time ];
      build = ''
        cp -r ${srcFor "native" workspaceSrcDeps}/packages packages
        cp ${srcFor "native" workspaceSrcDeps}/vuna.toml vuna.toml
        chmod -R u+w packages
        ${installVersionModule}
        mkdir -p "$out/bin" "$out/lib/vuna" "$TMPDIR/state"
        ${budgetEnv}
        export VUNA_PKG_STATE="$TMPDIR/state"
        export VUNA_ELAB_FULL=1
        export VUNA_IFACE_WRITE_OFF=1
        vuna=${prev}/bin/vuna
        ${pkgs.time}/bin/time \
          -f 'vuna-chain-timing stage=${stage} wall_s=%e user_s=%U sys_s=%S rss_kb=%M' \
          "$vuna" build --out "$TMPDIR/stage" packages/vuna
        bin=$(find "$TMPDIR/stage" -type f -path '*/bin/*' | head -n 1)
        [ -n "$bin" ] || { echo "stage: build produced no binary" >&2; exit 1; }
        cp "$bin" "$out/bin/vuna"
        ${home.installData {
          base = baseSrc;
          prelude = preludeSrc;
          test = testSrc;
        }}
        if [ -f "${prev}/lib/vuna/build-id" ]; then
          cp "${prev}/lib/vuna/build-id" "$out/lib/vuna/build-id"
        elif [ -f "$TMPDIR/stage/build-id" ]; then
          cp "$TMPDIR/stage/build-id" "$out/lib/vuna/build-id"
        fi
        ids=$("$out/bin/vuna" build --identity-only packages/vuna)
        buildid=$(printf '%s\n' "$ids" | sed -n 's/^build-id=//p' | head -n 1)
        cachetag=$(printf '%s\n' "$ids" | sed -n 's/^cache-tag=//p' | head -n 1)
        [ -n "$buildid" ] || { echo "stage: identity-only 没有输出 build-id" >&2; exit 1; }
        [ -n "$cachetag" ] || { echo "stage: identity-only 没有输出 cache-tag" >&2; exit 1; }
        rm -f "$out/lib/vuna/build-id" "$out/lib/vuna/cache-tag"
        printf '%s\n' "$buildid" > "$out/lib/vuna/build-id"
        printf '%s\n' "$cachetag" > "$out/lib/vuna/cache-tag"
      '';
    };

  src-vuna-stage1 = chainStage {
    stage = "stage1";
    prev = compiler;
  };

  src-vuna-stage2 = chainStage {
    stage = "stage2";
    prev = src-vuna-stage1;
  };

  src-vuna-stage3 = chainStage {
    stage = "stage3";
    prev = src-vuna-stage2;
  };
in
{
  packages = {
    inherit
      src-vuna
      src-vuna-debug
      src-vuna-stage1
      src-vuna-stage2
      src-vuna-stage3
      ;
  };
}

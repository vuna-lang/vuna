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
  libs,
  anchor,
}:
let
  inherit (builders) mkStage;
  inherit (buildInfo) version;
  inherit (source)
    srcFor
    vunaBase
    vunaPrelude
    vunaTest
    ;
  vunaSrcDeps = graph.closure.vuna;
  inherit (artifacts) installVersionModule;

  vunaLib = libs.libPkgs.vuna;
  compiler = anchor.pkg;

  # 当前源码 built 的 native 统一二进制（开发 / 门禁口径，也在自举链之外）。
  vunaNativeBuild = ''
    mkdir -p "$out/bin"
    cp -r ${srcFor "native" vunaSrcDeps}/packages packages
    chmod -R u+w packages
    ${installVersionModule}
    export VUNA_PKG_STATE="$TMPDIR/vuna-state"
    export VUNA_ELAB_FULL=1
    mkdir -p "$VUNA_PKG_STATE"
    cp -a --reflink=auto --no-preserve=mode ${vunaLib}/store/. "$VUNA_PKG_STATE/"
    chmod -R u+w "$VUNA_PKG_STATE"
    vuna=${compiler}/bin/vuna
    if "$vuna" help 2>&1 | grep -q 'vuna elab'; then
      "$vuna" build --target native --out "$TMPDIR/native" packages/vuna
    else
      "$vuna" pack --target native --out "$TMPDIR/native" packages/vuna
    fi
    bin=$(find "$TMPDIR/native" -type f -path '*/bin/*' | head -n 1)
    [ -n "$bin" ] || { echo "vuna: build produced no binary" >&2; exit 1; }
    cp "$bin" "$out/bin/vuna"
    buildid=$(find "$TMPDIR/native" -type f -name build-id | head -n 1)
    ${home.installData {
      base = vunaBase;
      prelude = vunaPrelude;
      test = vunaTest;
    }}
    if [ -n "$buildid" ]; then cp "$buildid" "$out/lib/vuna/build-id"; fi
    sha256sum "$out/bin/vuna" | cut -d' ' -f1 > "$out/lib/vuna/cache-tag"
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
      build = ''
        cp -r ${srcFor "native" vunaSrcDeps}/packages packages
        chmod -R u+w packages
        ${installVersionModule}
        mkdir -p "$out/bin" "$out/lib/vuna" "$TMPDIR/state"
        export VUNA_PKG_STATE="$TMPDIR/state"
        export VUNA_ELAB_FULL=1
        export VUNA_IFACE_WRITE_OFF=1
        vuna=${prev}/bin/vuna
        if "$vuna" help 2>&1 | grep -q 'vuna elab'; then
          "$vuna" build --target native --opt 3 --out "$TMPDIR/stage" packages/vuna
        else
          "$vuna" pack --target native --opt 3 --out "$TMPDIR/stage" packages/vuna
        fi
        bin=$(find "$TMPDIR/stage" -type f -path '*/bin/*' | head -n 1)
        [ -n "$bin" ] || { echo "stage: build produced no binary" >&2; exit 1; }
        cp "$bin" "$out/bin/vuna"
        buildid=$(find "$TMPDIR/stage" -type f -name build-id | head -n 1)
        if [ -n "$buildid" ]; then cp "$buildid" "$out/lib/vuna/build-id"; fi
        sha256sum "$out/bin/vuna" | cut -d' ' -f1 > "$out/lib/vuna/cache-tag"
        ${home.installData {
          base = vunaBase;
          prelude = vunaPrelude;
          test = vunaTest;
        }}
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

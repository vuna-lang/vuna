# 单一 vuna 二进制产物：当前源码 native 构建与自举链 stage1/2/3。
{
  pkgs,
  lib,
  home,
  buildInfo,
  graph,
  source,
  builders,
  anchor,
  budgetEnv ? "",
}:
let
  inherit (builders) mkStage;
  inherit (buildInfo) version;
  inherit (source) baseSrc testSrc runtimeSrc;
  workspaceSrcDeps = graph.dirs;
  compiler = anchor.pkg;

  # Nix 的 clang wrapper 会把当前派生自身的 `$out/lib` 写进 RPATH；各 stage 的 $out 路径
  # 不同会导致 stage2/stage3 二进制字节不一致。去掉自引用项，只保留 glibc/libgcc 等输入路径。
  normalizeRpath = ''
    rpath=$(${pkgs.patchelf}/bin/patchelf --print-rpath "$out/bin/vuna" || true)
    cleaned=$(printf '%s' "$rpath" | tr ':' '\n' | grep -vxF "$out/lib" | paste -sd: - || true)
    if [ -n "$cleaned" ]; then
      ${pkgs.patchelf}/bin/patchelf --set-rpath "$cleaned" "$out/bin/vuna"
    else
      ${pkgs.patchelf}/bin/patchelf --remove-rpath "$out/bin/vuna"
    fi
  '';

  buildFromSource = ''
    cp -r ${source.srcFor "native" workspaceSrcDeps}/packages packages
    cp ${source.srcFor "native" workspaceSrcDeps}/vuna.toml vuna.toml
    cp -r ${runtimeSrc} runtime
    chmod -R u+w packages runtime
    mkdir -p "$out/bin"
    ${budgetEnv}
    ${compiler}/bin/vuna build packages/vuna/apps/Main.vuna \
      -o "$out/bin/vuna" \
      --root packages/vuna \
      --stdlib packages/base/lib \
      --runtime runtime \
      --cc ${pkgs.clang}/bin/clang
    rm -f "$out/bin/vuna.gen.ll" "$out/bin/vuna.vn_rt.o" "$out/bin/vuna.gen.o"
    chmod 0755 "$out/bin/vuna"
    ${normalizeRpath}
  '';

  vunaNativeBuild = buildFromSource + ''
    ${home.installData {
      base = baseSrc;
      test = testSrc;
      runtime = runtimeSrc;
    }}
  '';

  src-vuna-compiled = mkStage {
    name = "src-vuna-compiled-${version}";
    description = "vuna unified binary built from current sources (native host)";
    mainProgram = "vuna";
    nativeBuildInputs = [
      pkgs.clang
      pkgs.patchelf
    ];
    build = vunaNativeBuild;
  };

  src-vuna =
    pkgs.runCommand "src-vuna-${version}"
      {
        meta = {
          description = "vuna binary built from current sources (native host)";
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
    nativeBuildInputs = [
      pkgs.clang
      pkgs.patchelf
    ];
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
      nativeBuildInputs = [
        pkgs.clang
        pkgs.patchelf
        pkgs.time
      ];
      build = ''
        cp -r ${source.srcFor "native" workspaceSrcDeps}/packages packages
        cp ${source.srcFor "native" workspaceSrcDeps}/vuna.toml vuna.toml
        cp -r ${runtimeSrc} runtime
        chmod -R u+w packages runtime
        mkdir -p "$out/bin"
        ${budgetEnv}
        ${pkgs.time}/bin/time \
          -f 'vuna-chain-timing stage=${stage} wall_s=%e user_s=%U sys_s=%S rss_kb=%M' \
          ${prev}/bin/vuna build packages/vuna/apps/Main.vuna \
            -o "$out/bin/vuna" \
            --root packages/vuna \
            --stdlib packages/base/lib \
            --runtime runtime \
            --cc ${pkgs.clang}/bin/clang
        rm -f "$out/bin/vuna.gen.ll" "$out/bin/vuna.vn_rt.o" "$out/bin/vuna.gen.o"
        chmod 0755 "$out/bin/vuna"
        ${normalizeRpath}
        ${home.installData {
          base = baseSrc;
          test = testSrc;
          runtime = runtimeSrc;
        }}
        printf '%s\n' "${buildInfo.full}" > "$out/lib/vuna/build-version"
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

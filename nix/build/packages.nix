# 自举链的构建产物与按需 / 开发用包装：
#   seed-ocaml/ → vuna-seed（stage 0）→ vuna-ocaml-compiler（stage 1，宿主 ocaml）
#   → 每库包一个派生（接口预热）→ 每插件一个派生
#   → vuna-compiler-<host>-with-<backend>（编译器 + 选定后端插件）
#   → vuna（面向最终用户的完整捆绑包；nix 生态与自动化不依赖它）
#   编译器按宿主拆成 ocaml / native 两个派生；native 宿主由 ocaml 宿主 + native 插件编出。
#   派生只依赖自己用到的后端插件：需要 native 的构建用 vuna-ocaml-compiler-with-native。
#   vuna-web-cli / vuna-wasm-browser-smoke 按需构建；vuna-run-tests / vuna-bench /
#   vuna-perf / vuna-artifacts / backend-check / vuna-native-conformance 是开发用包装
#   （nix run .#vuna-run-tests / .#vuna-bench / .#vuna-perf / .#vuna-artifacts）。
{
  pkgs,
  ocamlTools,
  shellTools,
  e2eTools,
  version,
  # flake 的 git 源（`self.outPath`）：源输入统一从这里取，未跟踪 / 被 .gitignore
  # 忽略的文件（`.vuna`、`.output`、`*.stamp`、`.git`）不进派生。
  srcRoot,
}:
let
  inherit (pkgs) lib;

  # 包依赖闭包由 vuna.toml 派生（`nix/build/graph.nix`）。
  graph = import ./graph.nix { };

  # CI 门禁分组与 PR gate 计划。
  groups = import ../../checks/groups.nix;
  prGates = import ../../checks/pr-gates.nix;

  # 安装时剥符号表：vuna 的运行时报错/回栈标签来自 `dt_def_locs`（`.data` 里的
  # 数据表）+ frametable（`-g` 编进去的 `.data`），不依赖 ELF 的 `.symtab` / `.debug_*`
  # ——剥离后的二进制作过回栈验证，仍打印 `名字 (文件:行)`。单个二进制小 ~25%。
  # 需要 gdb / DWARF 级调试时在源码树里自己重编（`-g` 仍在 build.sh 里）。
  stripBins = ''
    for f in "$out"/bin/*; do
      if [ -f "$f" ]; then
        chmod u+w "$f"
        ${pkgs.binutils}/bin/strip "$f"
      fi
    done
  '';

  # 所有 stage 产物共享的派生形状；build 脚本内容决定 drvPath，改动会改变
  # vuna-seed / vuna-compiler-* 的派生哈希。
  mkStage =
    {
      name,
      description,
      mainProgram,
      build,
    }:
    pkgs.runCommand name {
      nativeBuildInputs = ocamlTools ++ [ pkgs.binutils ];
      meta = {
        inherit description mainProgram;
        license = lib.licenses.mit;
      };
    } (build + stripBins);

  # 包依赖闭包由 vuna.toml 派生（`nix/build/graph.nix`）；属性名保持 `<短目录名>`
  # 的旧形状，供 `srcFor` 过滤源码输入。
  pkgDeps = graph.closure;

  # 预热 store 覆盖的包：所有「插件构建会当依赖读、但不作为插件单独构建」的库包。
  # 顺序是调度选择（依赖在前）；集合必须与 manifest 派生的库包一致。
  pluginDirs = [
    "cli"
    "toolchain"
    "dev"
    "plugin-web"
    "target-native"
    "target-wasm"
  ];
  libDirs = builtins.filter (d: !(builtins.elem d pluginDirs)) graph.topo;
  # 每个库包一个派生，集合与顺序都由 manifest 派生（依赖在前）。
  libPkgDirs = libDirs;

  # 去掉 store-path 字符串的 context：`builtins.path` 会把复制出来的子树作为依赖，
  # 原树不必再单独进 closure；带 context 的 store path 也不能用 `/. +` 拼接。
  srcRootStr = builtins.unsafeDiscardStringContext srcRoot;

  # 源码输入过滤：`srcRoot` 是 flake 的 git 源，未跟踪 / 被忽略的文件不在里面。
  # 每个派生只拿「本包 + 传递依赖」的 lib / app / vuna.toml，各自得到独立的 store 路径：
  # 改一个包只失效引用它的派生（改 wasm 后端不再连带 stage1 与其它插件）。
  srcFor =
    name: deps:
    builtins.path {
      name = "vuna-src-${name}";
      path = srcRootStr;
      filter =
        p: _type:
        let
          isRoot = toString p == srcRootStr;
          rel = lib.removePrefix (srcRootStr + "/") (toString p);
          segs = if isRoot then [ ] else lib.splitString "/" rel;
          n = builtins.length segs;
        in
        if n == 0 then
          true
        else if n == 1 then
          lib.elem (lib.head segs) [ "packages" ]
        else if lib.head segs != "packages" then
          false
        else if n == 2 then
          lib.elem (lib.elemAt segs 1) deps
        else if n == 3 then
          lib.elem (lib.elemAt segs 2) [
            "lib"
            "app"
            "vuna.toml"
          ]
        else
          true;
    };

  # 单目录源码（seed / base / wasm-host / 运行时安装的包源码）：从 git 源取子树，
  # 得到与整棵树无关的独立 store 路径。
  dirSrc =
    name: rel:
    builtins.path {
      inherit name;
      path = "${srcRootStr}/${rel}";
    };

  baseSrc = dirSrc "vuna-base-src" "packages/base";
  obsSrc = dirSrc "vuna-obs-src" "packages/obs";
  httpSrc = dirSrc "vuna-http-src" "packages/http";
  webSrc = dirSrc "vuna-web-src" "packages/web";
  seedSrc = dirSrc "vuna-ocaml-seed-src" "seed-ocaml";
  nativeSeedSrc = dirSrc "vuna-native-seed-src" "seed-native";
  wasmHostSrc = dirSrc "vuna-wasm-host-src" "wasm-host";

  # stage 0：提交入库的多文件信任锚点种子，用 seed-ocaml/build.sh 构建。
  # 产物只依赖 `seed-ocaml/`；内部使用者（checks / suite / rotation）自己设 `VUNA_BASE`。
  vuna-ocaml-seed = mkStage {
    name = "vuna-ocaml-seed-${version}";
    description = "vuna seed compiler (stage 0, multi-file seed)";
    mainProgram = "vuna-seed";
    build = ''
      mkdir -p "$out/bin"
      cp -r ${seedSrc} seed
      chmod -R u+w seed
      cd seed
      sh build.sh "$out/bin/vuna-seed"
      sha256sum "$out/bin/vuna-seed" | cut -d' ' -f1 > "$out/cache-tag"
      # 编译器身份随产物安装（`Fingerprint` 读 `$out/build-id`）。
      if [ -f build-id ]; then cp build-id "$out/build-id"; fi
    '';
  };

  # stage 0（native）：提交入库的 .s 文件集，用 seed-native/build.sh（cc）构建。
  # 产物只依赖 `seed-native/`；它不经过 ocaml 宿主编译器。
  vuna-native-seed = mkStage {
    name = "vuna-native-seed-${version}";
    description = "vuna native seed compiler (stage 0, .s file set)";
    mainProgram = "vuna-seed";
    build = ''
      mkdir -p "$out/bin"
      cp -r ${nativeSeedSrc} seed
      chmod -R u+w seed
      cd seed
      sh build.sh
      cp bin/vuna-compiler "$out/bin/vuna-seed"
      sha256sum "$out/bin/vuna-seed" | cut -d' ' -f1 > "$out/cache-tag"
      if [ -f build-id ]; then cp build-id "$out/build-id"; fi
    '';
  };

  # stage 1 编译器：种子对 compiler 包做逐模块 codegen，用生成的 build.sh 构建。
  # 宿主 ocaml（主后端）；不带 base / 插件，做构建工具用。
  vuna-ocaml-compiler = mkStage {
    name = "vuna-ocaml-compiler-${version}";
    description = "vuna compiler (stage 1, host ocaml, split-compiled from compiler/)";
    mainProgram = "vuna-compiler";
    build = ''
      mkdir -p "$out/bin"
      cp -r ${srcFor "compiler" pkgDeps.compiler}/packages packages
      chmod -R u+w .
      # 接口影子写完后这个 store 不会再被读，接口计算与落盘是纯开销。
      export VUNA_IFACE_WRITE=0
      ${vuna-ocaml-seed}/bin/vuna-seed pack --no-compile --out stage1 packages/compiler
      sh stage1/build.sh "$out/bin/vuna-compiler"
      sha256sum "$out/bin/vuna-compiler" | cut -d' ' -f1 > "$out/cache-tag"
      if [ -f stage1/build-id ]; then cp stage1/build-id "$out/build-id"; fi
    '';
  };

  # ocaml 宿主相等于「编译器 + ocaml 后端」：ocaml 后端在进程内，没有额外二进制。
  vuna-ocaml-compiler-with-ocaml = vuna-ocaml-compiler;

  # 单个库包派生：用 seed 编译器先接上直接依赖的包状态，再对该包做一次 build
  # （Core 库：接口 + Core 对象），把完整包状态（接口 / 模块顺序 / 包身份）留在
  # `$out/store`。包状态按地址寻址，下游派生把它拷进自己的 `$TMPDIR` 就能直接复用；
  # 改一个库包只重建它和依赖它的派生。stage1 只用于编译器测试，不参与产品包构建。
  mkLib =
    {
      name,
      pkg,
      dir,
      deps,
      stores ? [ ],
      description,
    }:
    pkgs.runCommand name
      {
        nativeBuildInputs = ocamlTools;
        meta = {
          inherit description;
          license = lib.licenses.mit;
        };
      }
      ''
        mkdir -p "$out"
        cp -r ${srcFor pkg deps}/packages packages
        chmod -R u+w packages
        export VUNA_PKG_STATE="$TMPDIR/vuna-state"
        mkdir -p "$VUNA_PKG_STATE"
        ${lib.concatMapStringsSep "\n" (
          s: ''cp -a --reflink=auto --no-preserve=mode ${s}/store/. "$VUNA_PKG_STATE/"''
        ) stores}
        chmod -R u+w "$VUNA_PKG_STATE"
        ${vuna-ocaml-seed}/bin/vuna-seed build "packages/${dir}"
        cp -a --reflink=auto "$VUNA_PKG_STATE" "$out/store"
        cp ${vuna-ocaml-seed}/cache-tag "$out/cache-tag"
        if [ -f ${vuna-ocaml-seed}/build-id ]; then cp ${vuna-ocaml-seed}/build-id "$out/build-id"; fi
      '';

  # 库包派生图：store 输入取 manifest 的直接依赖（每个依赖派生已含自己的闭包）。
  libPkgs = builtins.listToAttrs (
    map (d: {
      name = d;
      value = mkLib {
        name = "vuna-lib-${d}-${version}";
        pkg = graph.nameOf.${d};
        dir = d;
        deps = pkgDeps.${d};
        stores = map (x: libPkgs.${x}) (builtins.filter (x: builtins.elem x libPkgDirs) graph.direct.${d});
        description = "vuna library ${graph.nameOf.${d}} (package state for plugin builds)";
      };
    }) libPkgDirs
  );
  libOutputs = builtins.listToAttrs (
    map (d: {
      name = "vuna-lib-${d}";
      value = libPkgs.${d};
    }) libPkgDirs
  );
  # 一个包的构建只需直接依赖的库 store（每份 store 已含自己的闭包）。
  libStoresFor =
    dir: map (x: libPkgs.${x}) (builtins.filter (x: builtins.elem x libPkgDirs) graph.direct.${dir});

  # 单个插件派生：拷贝工作树 + 直接依赖的库 store，只构建一个包，安装成
  # `$out/bin/<installAs>`。`propagateStore` 把构建后的包状态留在 `$out/store`，供依赖它的
  # 插件派生复用（`extraStores`）。
  mkPlugin =
    {
      name,
      pkg,
      dir,
      deps,
      installAs ? pkg,
      description,
      extraStores ? [ ],
      propagateStore ? false,
    }:
    mkStage {
      inherit name description;
      mainProgram = installAs;
      build = ''
        mkdir -p "$out/bin"
        cp -r ${srcFor pkg deps}/packages packages
        chmod -R u+w packages
        mkdir -p "$TMPDIR/vuna-state"
        ${lib.concatMapStringsSep "\n" (
          s: ''cp -a --reflink=auto --no-preserve=mode ${s}/store/. "$TMPDIR/vuna-state/"''
        ) (libStoresFor dir ++ extraStores)}
        chmod -R u+w "$TMPDIR/vuna-state"
        export VUNA_PKG_STATE="$TMPDIR/vuna-state"
        ${vuna-ocaml-seed}/bin/vuna-seed pack "packages/${dir}" --out "$TMPDIR/vuna-out"
        cp "$TMPDIR/vuna-out/bin/${pkg}" "$out/bin/${installAs}"
        # 插件进程里的工具链读可执行文件旁的编译器身份：与构建它的 seed 对齐，否则它写出的
        # 接口/产物与编译器插件各命中一套 key。
        cp ${vuna-ocaml-seed}/cache-tag "$out/cache-tag"
        if [ -f ${vuna-ocaml-seed}/build-id ]; then cp ${vuna-ocaml-seed}/build-id "$out/build-id"; fi
        ${lib.optionalString propagateStore ''
          cp -a --reflink=auto "$TMPDIR/vuna-state" "$out/store"
        ''}
      '';
    };

  vuna-cli = mkPlugin {
    name = "vuna-cli-${version}";
    pkg = "vuna";
    dir = "cli";
    deps = pkgDeps.cli;
    installAs = "vuna";
    description = "vuna CLI entry (plugin discovery + routing)";
  };

  vuna-toolchain = mkPlugin {
    name = "vuna-toolchain-${version}";
    pkg = "vuna-toolchain";
    dir = "toolchain";
    deps = pkgDeps.toolchain;
    description = "vuna product toolchain plugin";
    propagateStore = true;
  };

  vuna-target-native = mkPlugin {
    name = "vuna-target-native-${version}";
    pkg = "vuna-target-native";
    dir = "target-native";
    deps = pkgDeps.target-native;
    description = "vuna native backend plugin";
    propagateStore = true;
  };

  vuna-target-wasm = mkPlugin {
    name = "vuna-target-wasm-${version}";
    pkg = "vuna-target-wasm";
    dir = "target-wasm";
    deps = pkgDeps.target-wasm;
    description = "vuna wasm backend plugin";
    propagateStore = true;
  };

  vuna-plugin-web = mkPlugin {
    name = "vuna-plugin-web-${version}";
    pkg = "vuna-plugin-web";
    dir = "plugin-web";
    deps = pkgDeps.plugin-web;
    installAs = "vuna-web";
    description = "vuna web application plugin";
  };

  vuna-dev = mkPlugin {
    name = "vuna-dev-${version}";
    pkg = "vuna-dev";
    dir = "dev";
    deps = pkgDeps.dev;
    description = "vuna repository-only dev plugin";
    extraStores = [
      vuna-toolchain
      vuna-target-native
      vuna-target-wasm
    ];
  };

  # 面向最终用户的完整捆绑包：入口 + 工具链 / web 插件 + 编译器 + 两个后端插件
  # `vuna-dev` 是独立命令，不随产品安装。
  # + base / wasm-host / 身份文件。nix 生态与自动化不依赖它（用 `automationPlugins` 组合
  # CLI + `VUNA_EXEC_PATH`），只在用户安装 / 手工跑产品时使用。
  # 必须**拷贝**而不是符号链接：入口用可执行文件自身位置（/proc/self/exe）定位
  # `<exeDir>` 做插件发现，链接会让 exeDir 指回插件派生的 bin（那里只有它自己）。
  vuna =
    pkgs.runCommand "vuna-${version}"
      {
        meta = {
          description = "vuna CLI (seed-built, plugins + seed compiler)";
          mainProgram = "vuna";
          license = lib.licenses.mit;
        };
      }
      ''
        mkdir -p "$out/bin" "$out/share/vuna"
        cp ${vuna-cli}/bin/vuna "$out/bin/vuna"
        cp ${vuna-toolchain}/bin/vuna-toolchain "$out/bin/vuna-toolchain"
        cp ${vuna-target-native}/bin/vuna-target-native "$out/bin/vuna-target-native"
        cp ${vuna-target-wasm}/bin/vuna-target-wasm "$out/bin/vuna-target-wasm"
        cp ${vuna-plugin-web}/bin/vuna-web "$out/bin/vuna-web"
        cp ${vuna-ocaml-seed}/bin/vuna-seed "$out/bin/vuna-compiler"
        cp ${vuna-ocaml-seed}/cache-tag "$out/cache-tag"
        cp -r ${baseSrc} "$out/base"
        # 应用面观测库是生态包：随产品安装源码，用户显式写路径依赖后使用。
        cp -r ${obsSrc} "$out/obs"
        # `vuna run --target wasm` 的执行宿主（Node/V8，`Vuna.Run.wasmRunner` 按此布局查找）。
        cp -r ${wasmHostSrc} "$out/share/vuna/wasm-host"
        if [ -f ${vuna-ocaml-seed}/build-id ]; then cp ${vuna-ocaml-seed}/build-id "$out/build-id"; fi
      '';

  # 自动化 / 工具面的默认组合：CLI + 插件目录，用 `VUNA_EXEC_PATH` 串联，不复制成产品包。
  # `vuna-ocaml-compiler-with-native` 已把 native 插件放在自己 `bin/` 里，compiler 的
  # `<exeDir>` 就能找到它；wasm 插件单独一个目录进 exec path。
  automationPlugins = [
    vuna-toolchain
    vuna-ocaml-compiler-with-native
    vuna-target-wasm
  ];
  automationExecPath = lib.concatMapStringsSep ":" (p: "${p}/bin") automationPlugins;

  # 手动性能基准与原生测试 runner；编译器在运行时解析，不在构建期绑定。
  vuna-bench =
    (pkgs.writeShellScriptBin "vuna-bench" ''
      export PATH="${lib.makeBinPath shellTools}:$PATH"
      exec ${pkgs.bash}/bin/bash ${../../bench/bootstrap.sh} "$@"
    '')
    // {
      meta.description = "手动 vuna 性能基准（构建/编译/产物尺寸）";
    };

  # 产物基线（bench/artifact.sh）：中间文本文件树 / 最终二进制 / 分段构建时间。
  vuna-artifacts =
    (pkgs.writeShellScriptBin "vuna-artifacts" ''
      export PATH="${
        lib.makeBinPath ([ vuna-cli ] ++ e2eTools ++ shellTools ++ [ pkgs.stdenv.cc ])
      }:$PATH"
      export VUNA_EXEC_PATH="${automationExecPath}"
      export VUNA_WASM_RUNNER="${wasmHostSrc}/run.mjs"
      exec ${pkgs.bash}/bin/bash ${../../bench/artifact.sh} "$@"
    '')
    // {
      meta.description = "三端产物基线（文本文件树 / 二进制大小 / 构建时间）";
    };

  # 生成程序运行时基准（bench/run.sh；vuna 用 nix 构建的产物）。
  vuna-perf =
    (pkgs.writeShellScriptBin "vuna-perf" ''
      export PATH="${
        lib.makeBinPath (
          [ vuna-cli ]
          ++ shellTools
          ++ [
            pkgs.time
            pkgs.stdenv.cc
          ]
        )
      }:$PATH"
      export VUNA_EXEC_PATH="${automationExecPath}"
      export VUNA_WASM_RUNNER="${wasmHostSrc}/run.mjs"
      exec ${pkgs.bash}/bin/bash ${../../bench/run.sh} "$@"
    '')
    // {
      meta.description = "生成程序与运行时性能基准（ocaml / native / wasm 产物 vs 手写 OCaml / 手写 C；wall / CPU / RSS 三口径）";
    };

  vuna-run-tests = import ./run-tests.nix {
    inherit
      pkgs
      vuna-ocaml-seed
      vuna-web-cli
      ;
    vuna-cli = vuna-cli;
    vuna-dev = vuna-dev;
    vunaExecPath = automationExecPath;
    # 与 checks 的 e2e 同一份 PATH：wasm-tools/cc/node 都在。
    tools = e2eTools;
  };

  # vuna-web 的编排工具（生态层，不进 seed）：把应用包接到 Web.Main 上，
  # 复用同一个 seed 编译器构建产物；运行期需要 base / http / web 的源码做适配包依赖。
  vuna-web-cli = mkStage {
    name = "vuna-web-cli-${version}";
    description = "vuna-web full-stack build orchestrator (server artifacts)";
    mainProgram = "vuna-web-cli";
    build = ''
      mkdir -p "$out/bin"
      cp -r ${srcFor "web-cli" pkgDeps.web-cli}/packages packages
      chmod -R u+w packages
      export VUNA_PKG_STATE="$TMPDIR/vuna-state"
      mkdir -p "$VUNA_PKG_STATE"
      # 复用 vuna-lib-web-cli 的包状态：base / http / web / compiler 的接口按地址命中，
      # 这里只算 web-cli 自己的模块。
      cp -a --reflink=auto --no-preserve=mode ${libPkgs.web-cli}/store/. "$VUNA_PKG_STATE/"
      chmod -R u+w "$VUNA_PKG_STATE"
      ${vuna-ocaml-seed}/bin/vuna-seed pack packages/web-cli --out "$TMPDIR/webcli"
      cp "$TMPDIR/webcli/bin/vuna-web-cli" "$out/bin/vuna-web-cli"
      cp -r ${baseSrc} "$out/base"
      cp -r ${httpSrc} "$out/http"
      cp -r ${webSrc} "$out/web"
      if [ -f "$TMPDIR/webcli/build-id" ]; then cp "$TMPDIR/webcli/build-id" "$out/build-id"; fi
    '';
  };

  # native 宿主编译器：由 `seed-native`（stage 0）把当前编译器源码编到 native。
  # 它是开发 / CI 产物（不进 seed、不进 TCB），口径见 docs/reference/native-selfhost.md。
  #
  # 只装二进制和身份文件：native 插件在 `vuna-native-compiler-with-native` 里，
  # 需要它直接产 native 的消费者依赖那个组装产物；多个后端用 `VUNA_EXEC_PATH` 组合。
  # `build-id` 由 `pack` 写进产物目录（编译器源码闭包身份），`cache-tag` 是二进制摘要
  # （Loader.Fingerprint 分别读它们）。
  vuna-native-compiler = mkStage {
    name = "vuna-native-compiler-${version}";
    description = "vuna compiler built for x86-64 native (self-host checks)";
    mainProgram = "vuna-compiler";
    build = ''
      mkdir -p "$out/bin"
      cp -r ${srcFor "native" pkgDeps.compiler}/packages packages
      chmod -R u+w packages
      export VUNA_PKG_STATE="$TMPDIR/vuna-state"
      mkdir -p "$VUNA_PKG_STATE"
      # 复用 vuna-lib-compiler 的包状态：接口与目标无关（`--target native` 只影响 codegen），
      # 这里只算 compiler 自己的模块。
      cp -a --reflink=auto --no-preserve=mode ${libPkgs.compiler}/store/. "$VUNA_PKG_STATE/"
      chmod -R u+w "$VUNA_PKG_STATE"
      # 编译这一步经插件边界交给 native 后端；插件由 ocaml 宿主编译器构建。
      export VUNA_EXEC_PATH="${vuna-target-native}/bin"
      ${vuna-native-seed}/bin/vuna-seed pack packages/compiler --target native --out "$TMPDIR/native"
      cp "$TMPDIR/native/bin/vuna-compiler" "$out/bin/vuna-compiler"
      if [ -f "$TMPDIR/native/build-id" ]; then cp "$TMPDIR/native/build-id" "$out/build-id"; fi
      sha256sum "$out/bin/vuna-compiler" | cut -d' ' -f1 > "$out/cache-tag"
    '';
  };

  # native 宿主相等于「编译器 + ocaml 后端」（ocaml 后端在进程内）。
  vuna-native-compiler-with-ocaml = vuna-native-compiler;

  # 编译器 + 选定后端插件：产物目录里装哪些 `vuna-target-*` 就是它能直接编哪些目标。
  # 都不是"内置"，插件仍是独立进程；组装只拷贝，不重编。
  compilerHosts = {
    ocaml = vuna-ocaml-compiler;
    native = vuna-native-compiler;
  };
  pluginBins = {
    native = vuna-target-native;
    wasm = vuna-target-wasm;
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
          mainProgram = "vuna-compiler";
          license = lib.licenses.mit;
        };
      }
      ''
        mkdir -p "$out/bin"
        cp ${compilerHosts.${host}}/bin/vuna-compiler "$out/bin/vuna-compiler"
        ${lib.concatMapStrings (b: ''
          cp ${pluginBins.${b}}/bin/vuna-target-${b} "$out/bin/"
        '') backends}
        cp ${compilerHosts.${host}}/cache-tag "$out/cache-tag"
        if [ -f ${compilerHosts.${host}}/build-id ]; then cp ${compilerHosts.${host}}/build-id "$out/build-id"; fi
      '';

  vuna-ocaml-compiler-with-native = mkCompilerWith {
    name = "vuna-ocaml-compiler-with-native-${version}";
    host = "ocaml";
    backends = [ "native" ];
  };

  vuna-ocaml-compiler-with-wasm = mkCompilerWith {
    name = "vuna-ocaml-compiler-with-wasm-${version}";
    host = "ocaml";
    backends = [ "wasm" ];
  };

  vuna-native-compiler-with-native = mkCompilerWith {
    name = "vuna-native-compiler-with-native-${version}";
    host = "native";
    backends = [ "native" ];
  };

  # 浏览器可跑面冒烟（e2e / 按需；**不进 `checks` 门禁**）：Playwright 驱动
  # `pkgs.playwright-driver` 的 chromium（revision 与 `pkgs.playwright` 对齐），
  # 在构建里跑默认特性 validate + headless 实跑（`chromium.launch` + `page.evaluate`）。
  vuna-wasm-browser-smoke =
    pkgs.runCommand "vuna-wasm-browser-smoke"
      {
        nativeBuildInputs = [ vuna-cli ] ++ e2eTools ++ [ pkgs.playwright-driver.browsers-chromium ];
        VUNA = "${vuna-cli}/bin/vuna";
        VUNA_EXEC_PATH = "${automationExecPath}:${vuna-plugin-web}/bin";
        VUNA_WASM_RUNNER = "${wasmHostSrc}/run.mjs";
        VUNA_PLAYWRIGHT = "${pkgs.playwright}";
        PLAYWRIGHT_BROWSERS_PATH = "${pkgs.playwright-driver.browsers-chromium}";
        # checks 不进二进制缓存：同树命中会跳过实跑，掩盖抖动。
        allowSubstitutes = false;
        meta.description = "浏览器可跑面冒烟（默认特性 validate + Playwright chromium 实跑）";
      }
      ''
        cp -r ${srcRoot} repo
        cd repo
        chmod -R u+w .
        export VUNA_BASE="$PWD/packages/base"
        export VUNA_CHROMIUM="$(ls -d ${pkgs.playwright-driver.browsers-chromium}/chromium-*/chrome-linux64/chrome)"
        export TMPDIR="$PWD/.tmp"
        # 浏览器需要可写的 HOME/XDG：崩溃上报器（crashpad）没有 database 目录会 SIGTRAP。
        export HOME="$PWD/.home"
        export XDG_CONFIG_HOME="$HOME/.config"
        export XDG_CACHE_HOME="$HOME/.cache"
        mkdir -p "$TMPDIR" "$XDG_CONFIG_HOME" "$XDG_CACHE_HOME"
        sh checks/wasm-browser-smoke.sh "$PWD/out"
        touch "$out"
      '';

  # CI 门禁分组 runner：本地与 CI 共用 `nix run .#ci -- <group>`。
  # 组成员在构建期从 checks/groups.nix 展开成 installable，运行时不再枚举 flake；
  # `--list` 打印每组包含的 installable。CI_TOKENS（默认 nproc）/ CI_JOBS（默认 2）
  # / CI_CORES 决定 nix build 的并行度。
  ci =
    let
      groupNames = builtins.attrNames groups;
      system = pkgs.stdenv.hostPlatform.system;
      attrOf =
        ref:
        let
          m = builtins.match "(check|package):(.*)" ref;
        in
        if m == null then
          throw "checks/pr-gates.nix: 引用必须是 check:<name> 或 package:<name>：${ref}"
        else if builtins.head m == "check" then
          throw "check 引用没有 Nix 派生：用 `nix develop .#check -c vuna-dev checks run ${builtins.elemAt m 1}`"
        else
          ".#packages.${system}.${builtins.elemAt m 1}";
      attrsOf = g: lib.concatStringsSep " " (map attrOf groups.${g});
      isPackageGroup = g: builtins.all (r: builtins.match "package:.*" r != null) groups.${g};
      groupCase =
        g:
        if isPackageGroup g then
          "    ${g}) attrs='${attrsOf g}' ;;"
        else
          "    ${g}) echo 'ci: ${g} 是 check 组，用 `nix develop .#check -c vuna-dev checks run --group ${g}`' >&2; exit 2 ;;";
      listCase =
        g:
        if isPackageGroup g then
          ''
            echo "${g}:"
            for a in ${attrsOf g}; do echo "  $a"; done''
        else
          ''echo "${g}:（check 组，用 vuna-dev checks run）"'';
      prGatesJson = builtins.toJSON prGates;
      groupDefsJson = builtins.toJSON groups;
    in
    (pkgs.writeShellScriptBin "ci" ''
      set -eu
      export PATH="${
        lib.makeBinPath [
          pkgs.coreutils
          pkgs.jq
        ]
      }:$PATH"
      groups="${lib.concatStringsSep " " groupNames}"
      pr_gates_json='${prGatesJson}'
      group_defs_json='${groupDefsJson}'

      usage() {
        echo "usage: ci <group> [nix build args...]" >&2
        echo "groups: $groups" >&2
        echo "       ci --list" >&2
        echo "       ci --plan <type:... pkg:... area:...>" >&2
        echo "       ci --plan-json <type:... pkg:... area:...>" >&2
        echo "       ci --plan-matrix [--without-suite-covered] <type:... pkg:... area:...>" >&2
        echo "       ci --run-plan [--without-suite|--without-suite-covered] <type:... pkg:... area:...>" >&2
      }

      attr_of() {
        case "$1" in
          check:*) echo "ci: check 引用没有 Nix 派生：用 nix develop .#check -c vuna-dev checks run ''${1#check:}" >&2; exit 2 ;;
          package:*) echo ".#packages.${system}.''${1#package:}" ;;
          *) echo "ci: 未知引用 $1" >&2; exit 2 ;;
        esac
      }

      plan_refs() {
        if [ "$#" -eq 0 ]; then
          echo "ci: --plan/--run-plan 需要至少一个 type:/pkg:/area: 标签" >&2
          return 2
        fi
        jq -rn --argjson gates "$pr_gates_json" --argjson group_defs "$group_defs_json" --args '
          ($ARGS.positional) as $labels
          | ($labels | map(select(startswith("type:")) | .[5:])) as $types
          | ($labels | map(select(startswith("area:")) | .[5:])) as $area_labels
          | ($labels | map(select(startswith("pkg:")) | .[4:])) as $pkg_labels
          | (if ($types | length) == 0 then error("缺少 type:* 标签") else . end)
          | (if ($area_labels | length) > 0 then $area_labels
             elif ($pkg_labels | length) > 0 then ([$pkg_labels[] as $p | $gates.pkgs[$p] // empty] | add // [])
             else [$gates.fallback] end) as $areas0
          | (if ($areas0 | length) == 0 then [$gates.fallback] else $areas0 end) as $areas
          | ([$areas[] as $a | select($gates.areas[$a] == null) | $a]) as $bad_areas
          | if ($bad_areas | length) > 0 then error("未知 area: " + ($bad_areas | join(","))) else . end
          | ([$types[] as $t | select($gates.types[$t] == null) | $t]) as $bad_types
          | if ($bad_types | length) > 0 then error("未知 type: " + ($bad_types | join(","))) else . end
          | ([$types[] as $t | $gates.types[$t]] | add // []) as $type_refs
          | ([$areas[] as $a
              | (if ($types | index("perf")) != null
                 then ($gates.areas[$a].perf // $gates.areas[$a].default)
                 else $gates.areas[$a].default end)] | add // []) as $area_refs
          | ([$labels[] | select(. == "deep" or . == "suite" or . == "browser")] ) as $forced
          | ([$forced[] | $group_defs[.]] | add // []) as $forced_refs
          | ($area_refs + $type_refs + $forced_refs) | unique as $refs0
          # 完整 gate 在计划里时，area 切片被它覆盖，去掉重复构建。
          | (if ($refs0 | index("check:vuna-tests-gate")) != null
             then [$refs0[] as $r | select(($group_defs.slices | index($r)) == null) | $r]
             else $refs0 end)
          # 完整 e2e 在计划里时，smoke（全部是 e2e 子集）也被覆盖。
          | (if ($refs0 | index("check:vuna-tests-e2e")) != null
             then [$refs0[] as $r | select(($group_defs.smoke | index($r)) == null) | $r]
             else $refs0 end) | .[]
        ' "$@"
      }

      # 未分片的 suite check：PR 上 gate / e2e 由 `gates.yml` 的 shard 矩阵承担，
      # `gates / run` 只跑计划里其余的部分（`--without-suite`）。merge_group 上完整
      # gate 已由 shard 跑过，area 切片的 case 也被它覆盖，`--without-suite-covered`
      # 连切片一起去掉，避免同一批用例在同一个 run 里跑两遍。
      drop_suite_refs() {
        grep -Ev '^check:vuna-tests-(gate|e2e)$' || true
      }

      drop_covered_refs() {
        drop_suite_refs | jq -R -s -r --argjson group_defs "$group_defs_json" '
          split("\n") | map(select(length > 0)) | . - $group_defs.slices | .[]
        '
      }

      # $1 = full | without-suite | suite-covered；其余是标签。输出计划里的引用。
      select_refs() {
        mode=$1
        shift
        refs=$(plan_refs "$@")
        case "$mode" in
          without-suite) printf '%s\n' "$refs" | drop_suite_refs ;;
          suite-covered) printf '%s\n' "$refs" | drop_covered_refs ;;
          *) printf '%s\n' "$refs" ;;
        esac
      }

      # 计划切分：area 切片、smoke 与 native 窄档各占一个 matrix job，其余留在汇总 job。
      # `--without-suite-covered` 先去掉完整 gate 已覆盖的 gate/e2e 与切片。
      plan_matrix() {
        mode=$1
        shift
        refs=$(select_refs "$mode" "$@")
        printf '%s\n' "$refs" | jq -R -s -c --argjson group_defs "$group_defs_json" --argjson pr_gates "$pr_gates_json" '
          ($group_defs.slices + $group_defs.smoke + $pr_gates.nativePr) as $heavy
          | split("\n") | map(select(length > 0)) as $refs
          | {
              parallel: [$refs[] as $r | select(($heavy | index($r)) != null) | $r],
              core: [$refs[] as $r | select(($heavy | index($r)) == null) | $r]
            }
        '
      }

      build() {
        group=$1
        attrs=$2
        shift 2
        TOKENS=''${CI_TOKENS:-$(getconf _NPROCESSORS_ONLN 2>/dev/null || nproc 2>/dev/null || echo 8)}
        case "$TOKENS" in ""|*[!0-9]*) TOKENS=8 ;; esac
        JOBS=''${CI_JOBS:-2}
        case "$JOBS" in ""|*[!0-9]*) JOBS=2 ;; esac
        [ "$JOBS" -ge 1 ] || JOBS=1
        [ "$JOBS" -le "$TOKENS" ] || JOBS=$TOKENS
        CORES=''${CI_CORES:-$((TOKENS / JOBS))}
        [ "$CORES" -ge 1 ] || CORES=1
        echo "ci: group=$group jobs=$JOBS cores=$CORES"
        # out-link 让本次产物成为 GC root：save 前 GC 只回收上一代遗留，不会把本次
        # 刚构建的路径当垃圾删掉（`--no-link` 的产物不是 root）。
        mkdir -p .ci
        exec env NIX_CONFIG='eval-cache = false
      log-lines = 5000' nix build --keep-going --max-jobs "$JOBS" --cores "$CORES" --out-link .ci/result $attrs "$@"
      }

      case "''${1:-}" in
        --list|-l)
          ${lib.concatMapStringsSep "\n" listCase groupNames}
          exit 0
          ;;
        --plan|plan)
          shift
          mode=full
          case "''${1:-}" in
            --without-suite)
              mode=without-suite
              shift
              ;;
            --without-suite-covered)
              mode=suite-covered
              shift
              ;;
          esac
          echo "ci: plan mode=$mode labels=$*" >&2
          refs=$(select_refs "$mode" "$@")
          if [ -z "$refs" ]; then
            echo "(no extra checks)"
          else
            printf '%s\n' "$refs"
          fi
          exit 0
          ;;
        --plan-json|plan-json)
          shift
          mode=full
          case "''${1:-}" in
            --without-suite)
              mode=without-suite
              shift
              ;;
            --without-suite-covered)
              mode=suite-covered
              shift
              ;;
          esac
          refs=$(select_refs "$mode" "$@")
          printf '%s\n' "$refs" | jq -R -s -c 'split("\n") | map(select(length > 0)) | {refs: .}'
          exit 0
          ;;
        --plan-matrix|plan-matrix)
          shift
          mode=full
          case "''${1:-}" in
            --without-suite-covered)
              mode=suite-covered
              shift
              ;;
          esac
          plan_matrix "$mode" "$@"
          exit 0
          ;;
        --run-plan|run-plan)
          shift
          mode=full
          case "''${1:-}" in
            --without-suite)
              mode=without-suite
              shift
              ;;
            --without-suite-covered)
              mode=suite-covered
              shift
              ;;
          esac
          refs=$(select_refs "$mode" "$@")
          if [ -z "$refs" ]; then
            echo "ci: no extra checks"
            exit 0
          fi
          attrs=""
          for ref in $refs; do
            attrs="$attrs $(attr_of "$ref")"
          done
          echo "ci: selected checks:" >&2
          printf '%s\n' "$refs" | sed 's/^/  /' >&2
          build run-plan "$attrs"
          exit 0
          ;;
        "")
          usage
          exit 2
          ;;
      esac

      group=$1
      shift
      case " $groups " in
        *" $group "*) ;;
        *) echo "ci: 未知分组 $group" >&2; usage; exit 2 ;;
      esac
      case "$group" in
      ${lib.concatStringsSep "\n" (map groupCase groupNames)}
      esac
      build "$group" "$attrs" "$@"
    '')
    // {
      meta.description = "CI 门禁 runner（分组或 type/area gate 计划）";
    };

  # 跨编译器 conformance runner：在 native 自举编译器上跑 selfhost / parity / corpus。
  backend-check =
    (pkgs.writeShellScriptBin "backend-check" ''
      export PATH="${
        lib.makeBinPath (
          shellTools
          ++ e2eTools
          ++ [
            pkgs.bash
            pkgs.coreutils
          ]
        )
      }:$PATH"
      export VUNA_ALT_NATIVE="${vuna-native-compiler-with-native}/bin/vuna-compiler"
      # parity 默认三个输出目标：native 插件在编译器 `<exeDir>` 里，wasm 插件从这里补。
      export VUNA_EXEC_PATH="${vuna-target-wasm}/bin"
      exec ${pkgs.bash}/bin/bash ${../../nix/tools/backend-check.sh} "$@"
    '')
    // {
      meta.description = "跨编译器 conformance（native 自举；CI 与本地按需）";
    };

  # native 自举 conformance 的 CI 派生：构建即运行 `backend-check --scope all`。
  # 放在 packages 而不是 checks：`checks` 门禁 不跑它（整轮成本高），
  # `nix run .#ci -- native` 构建它。
  vuna-native-conformance =
    pkgs.runCommand "vuna-native-conformance"
      {
        nativeBuildInputs =
          shellTools
          ++ e2eTools
          ++ [
            pkgs.bash
            pkgs.coreutils
          ];
        VUNA_ALT_NATIVE = "${vuna-native-compiler-with-native}/bin/vuna-compiler";
        VUNA_EXEC_PATH = "${vuna-target-wasm}/bin";
        # 编译器整体坏掉时跑完几百条夹具没有额外信息，20 条失败足以给出清单。
        VUNA_BACKEND_MAX_FAILS = "20";
        # 每成员一个编译器进程（峰值 5–6 GiB），runner 16 GiB 跑 2 路。
        VUNA_BACKEND_SELFHOST_JOBS = "2";
        # checks 不进二进制缓存：同树命中会跳过实跑，掩盖抖动。
        allowSubstitutes = false;
        meta.description = "native 自举 conformance（selfhost + parity + corpus）";
      }
      ''
        cp -r ${srcRoot} repo
        cd repo
        chmod -R u+w .
        export TMPDIR="$PWD/.tmp"
        mkdir -p "$TMPDIR"
        bash nix/tools/backend-check.sh --compiler native --scope all --jobs 8
        touch "$out"
      '';

  # CI 前置 build job 的预热集合：同一棵树的工具链只建一次，其余 job 从 Cachix 取。
  # 只含跨 target / 跨 job 复用的包；native 编译器由定时 / 手动的 `native` job 单独推。
  prewarm = pkgs.runCommand "vuna-prewarm-${version}" { } ''
    mkdir -p "$out"
    ${lib.concatMapStringsSep "\n" (p: ''ln -s ${p} "$out"/${p.name}'') [
      vuna-ocaml-seed
      vuna-native-seed
      vuna-ocaml-compiler
      vuna-cli
      vuna-toolchain
      vuna-dev
      vuna-web-cli
      vuna-plugin-web
      vuna-ocaml-compiler-with-native
      vuna-target-wasm
      # `devShells.check` 用它的 store 做 suite 预热（VUNA_PKG_STATE_SEED）。
      libPkgs.compiler
      vuna
    ]}
  '';
in
{
  default = vuna;

  inherit
    vuna
    vuna-cli
    vuna-toolchain
    vuna-dev
    vuna-target-native
    vuna-target-wasm
    vuna-plugin-web
    vuna-ocaml-seed
    vuna-native-seed
    vuna-ocaml-compiler
    vuna-native-compiler
    vuna-ocaml-compiler-with-ocaml
    vuna-ocaml-compiler-with-native
    vuna-ocaml-compiler-with-wasm
    vuna-native-compiler-with-ocaml
    vuna-native-compiler-with-native
    vuna-bench
    vuna-artifacts
    vuna-perf
    vuna-run-tests
    vuna-web-cli
    vuna-wasm-browser-smoke
    backend-check
    vuna-native-conformance
    prewarm
    ci
    ;
}
// libOutputs

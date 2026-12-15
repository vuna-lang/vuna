# 自举链的构建产物与按需 / 开发用包装：
#   bootstrap.lock（发布产物）→ vunac-bootstrap（stage 0）→ vunac-native（stage 1）
#   → 每库包一个派生（接口预热）→ 每插件一个派生
#   → vunac-native-with-<backend>（编译器 + 选定后端插件）
#   → vuna（面向最终用户的完整捆绑包；nix 生态与自动化不依赖它）
#   native 后端内建在编译器里；派生只依赖自己用到的后端插件。
#   vuna-wasm-browser-smoke 按需构建；vuna-run-tests / vuna-bench /
#   vuna-perf / vuna-artifacts / backend-check / vuna-native-conformance 是开发用包装
#   （nix run .#vuna-run-tests / .#vuna-bench / .#vuna-perf / .#vuna-artifacts）。
{
  pkgs,
  shellTools,
  e2eTools,
  buildInfo,
  # flake 的 git 源（`self.outPath`）：源输入统一从这里取，未跟踪 / 被 .gitignore
  # 忽略的文件（`.vuna`、`.output`、`*.stamp`、`.git`）不进派生。
  srcRoot,
}:
let
  inherit (pkgs) lib;
  inherit (buildInfo) version;

  # 包依赖闭包由 vuna.toml 派生（`nix/build/graph.nix`）。
  graph = import ./graph.nix { };

  # 包目录的区域（`packages/<region>/<pkg>`）。
  regions = [
    "shared"
    "compiler"
    "tools"
  ];

  # 短目录名 → 仓库内路径（`packages/<region>/<pkg>`）。
  pkgPathOf = dir: "packages/${graph.regionOf.${dir}}/${dir}";

  # CI 门禁分组与 PR gate 计划。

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
  # vunac-bootstrap / vunac-* 的派生哈希。
  mkStage =
    {
      name,
      description,
      mainProgram,
      build,
      # 调试产物（`vunac-native-debug`）保留 `.symtab` / `.debug_*` 给 gdb；其余 stage 照旧 strip。
      strip ? true,
    }:
    pkgs.runCommand name {
      nativeBuildInputs = [
        pkgs.stdenv.cc
        pkgs.binutils
      ];
      meta = {
        inherit description mainProgram;
        license = lib.licenses.mit;
      };
    } (build + (if strip then stripBins else ""));

  # 包依赖闭包由 vuna.toml 派生（`nix/build/graph.nix`）；属性名保持 `<短目录名>`
  # 的旧形状，供 `srcFor` 过滤源码输入。
  pkgDeps = graph.closure;

  # 预热 store 覆盖的包：所有「插件构建会当依赖读、但不作为插件单独构建」的库包。
  # 顺序是调度选择（依赖在前）；集合必须与 manifest 派生的库包一致。
  pluginDirs = [
    "cli"
    "toolchain"
    "fmt"
    "lint"
    "cost"
    "lsp"
    "repl"
    "test"
    "dev"
    "gate"
    "target-wasm"
  ];
  # 每个包（含插件包）都有一个只构建 lib / 写包状态的派生；插件二进制派生只依赖它们，
  # 所以插件之间不再互相构建二进制。
  libDirs = graph.topo;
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
          lib.elem (lib.elemAt segs 1) regions
        else if n == 3 then
          lib.elem (lib.elemAt segs 2) deps
        else if n == 4 then
          lib.elem (lib.elemAt segs 3) [
            "lib"
            "app"
            "vuna.toml"
          ]
        else
          true;
    };

  # 单目录源码（base / wasm-host / 运行时安装的包源码）：从 git 源取子树，
  # 得到与整棵树无关的独立 store 路径。
  dirSrc =
    name: rel:
    builtins.path {
      inherit name;
      path = "${srcRootStr}/${rel}";
    };

  baseSrc = dirSrc "vuna-base-src" "packages/shared/base";
  obsSrc = dirSrc "vuna-obs-src" "packages/tools/obs";
  wasmHostSrc = dirSrc "vuna-wasm-host-src" "wasm-host";

  # 自举锚点：`bootstrap.lock` 指向最近一次发布产出的 stage 3 编译器。nix 直接消费
  # 打包好的二进制（只校验 sha256），不重编编译器；`.s` 文件集只在发布侧做审计。
  # 口径见 docs/reference/compiler/bootstrap.md。
  bootstrap = import ./bootstrap.nix { inherit lib; };

  bootstrapTarball =
    if bootstrap.local != "" then
      builtins.path {
        path = bootstrap.local;
        name = "vunac-${bootstrap.version}-x86_64-linux.tar.zst";
      }
    else
      pkgs.fetchurl {
        name = "vunac-${bootstrap.version}-x86_64-linux.tar.zst";
        url = bootstrap.url;
        hash = bootstrap.hash;
      };

  # stage 0（native）：从发布产物解包出的编译器。输出形状与 stage 1 一致
  # （`bin/vunac` + `cache-tag` + `build-id`），下游派生不区分两者。
  vunac-bootstrap =
    pkgs.runCommand "vunac-bootstrap-${bootstrap.version}"
      {
        nativeBuildInputs = [
          pkgs.zstd
          pkgs.gnutar
        ];
        meta = {
          description = "vuna native bootstrap compiler (stage 0, released binary ${bootstrap.version})";
          mainProgram = "vunac";
          license = lib.licenses.mit;
        };
      }
      ''
        mkdir -p "$out/bin" unpack
        tar --zstd -xf ${bootstrapTarball} -C unpack
        cp unpack/bin/vunac "$out/bin/vunac"
        chmod 0755 "$out/bin/vunac"
        # 发布产物带 `build-version` / `build-id`：身份来自编译器闭包摘要，
        # 缺失时 `Vunac.Loader.CompilerId` 只能退回路径兜底。
        if [ -f unpack/build-id ]; then cp unpack/build-id "$out/build-id"; fi
        if [ -f unpack/build-version ]; then cp unpack/build-version "$out/build-version"; fi
        sha256sum "$out/bin/vunac" | cut -d' ' -f1 > "$out/cache-tag"
      '';

  # 生成器自身的构建占位：`BuiltinArtifact` 静态 import 驱动，驱动又 import
  # `Vunac.Builtin.CoreState`。生成器只编译 `packages/shared/core`（`packageOwnsBuiltin` 为真），
  # 不会读 payload，所以占位模块足以打破「生成器依赖自己的产物」这个环。
  coreStateStub = pkgs.writeText "Vunac-Builtin-CoreState-stub.vuna" ''
    module Vunac.Builtin.CoreState where

    export coreStateCodec : String
    coreStateCodec = "elab-unit 1"

    export coreStateSrcDigest : String
    coreStateSrcDigest = ""

    export coreStatePayload : String
    coreStatePayload = "@core-state-stub"
  '';

  # Core 内建产物生成器：用**自举锚点**把 `packages/compiler/vunac/app/Debug/BuiltinArtifact.vuna`
  # 编成独立二进制。二进制只装在 `$out/bin/vunac`；`vuna-core-state` 与 devShell /
  # devShell / 构建派生在仓库根布局里运行它生成真实产物。
  vuna-builtin-artifact = mkStage {
    name = "vuna-builtin-artifact-${version}";
    description = "generate Vunac.Builtin.CoreState from packages/shared/core";
    mainProgram = "vunac";
    build = ''
      mkdir -p "$out/bin"
      cp -r ${srcFor "vunac" pkgDeps.vunac}/packages packages
      chmod -R u+w .
      mkdir -p packages/compiler/vunac-driver/lib/Vunac/Builtin
      cp ${coreStateStub} packages/compiler/vunac-driver/lib/Vunac/Builtin/CoreState.vuna
      chmod u+w packages/compiler/vunac-driver/lib/Vunac/Builtin/CoreState.vuna
      export VUNA_ELAB_FULL=1
      # 全新包状态：产物必须只由当前源码 + 当前编译器决定，不能吃上一次构建的接口缓存。
      export VUNA_PKG_STATE="$TMPDIR/state"
      mkdir -p "$VUNA_PKG_STATE"
      ${vunac-bootstrap}/bin/vunac pack --target native --entry packages/compiler/vunac/app/Debug/BuiltinArtifact.vuna --out "$TMPDIR/gen" packages/compiler/vunac
      cp "$TMPDIR/gen/bin/vunac" "$out/bin/vunac"
    '';
  };

  # 真正的内建 `Core` 产物：构建期从 `packages/shared/core` 生成，不入库。
  # 一份完整精化接口（编译器用），一份表面投影（导出表 + fixity，工具链用）；同一次精化、同一份真源。
  # 输入只有当前源码与自举锚点；产物路径里的逻辑名不携带构建根，可以安全放进 store。
  vuna-core-state =
    pkgs.runCommand "vuna-core-state-${version}"
      {
        meta.description = "generated Core artifacts from packages/shared/core (elab unit + tool surface)";
      }
      ''
        mkdir -p "$out"
        cp -r ${srcFor "core" pkgDeps.core}/packages packages
        chmod -R u+w packages
        export VUNA_ELAB_FULL=1
        export VUNA_PKG_STATE="$TMPDIR/state"
        mkdir -p "$VUNA_PKG_STATE"
        ${vuna-builtin-artifact}/bin/vunac --pkg packages/shared/core \
          --out "$out/CoreState.vuna" \
          --surface-out "$out/CoreSurface.vuna"
      '';

  # 构建期生成的版本模块（`VERSION` + build kind / 日期 / 源摘要）。
  # 会编译 vuna 源码的派生都通过 `installBuiltinArtifacts` 把它装进被拷贝的包源码树，
  # 覆盖仓库里提交的占位模块。
  vuna-version-module = pkgs.runCommand "vuna-version-module" { } ''
    mkdir -p "$out"
    cp ${pkgs.writeText "Version.vuna" buildInfo.module} "$out/Version.vuna"
  '';

  # 把生成的内建产物装回被拷贝的包源码树：编译 `vunac-driver` 的派生要 CoreState，
  # 编译 / 消费 `vuna-toolkit-core` 的派生要表面投影；所有编译 vuna 源码的派生都要版本模块。
  installBuiltinArtifacts = ''
    if [ -d packages/shared/compiler-base ]; then
      mkdir -p packages/shared/compiler-base/lib/Vunac/Base
      cp ${vuna-version-module}/Version.vuna packages/shared/compiler-base/lib/Vunac/Base/Version.vuna
      chmod u+w packages/shared/compiler-base/lib/Vunac/Base/Version.vuna
    fi
    if [ -d packages/compiler/vunac-driver ]; then
      mkdir -p packages/compiler/vunac-driver/lib/Vunac/Builtin
      cp ${vuna-core-state}/CoreState.vuna packages/compiler/vunac-driver/lib/Vunac/Builtin/CoreState.vuna
      chmod u+w packages/compiler/vunac-driver/lib/Vunac/Builtin/CoreState.vuna
    fi
    if [ -d packages/tools/toolkit-core ]; then
      mkdir -p packages/tools/toolkit-core/lib/Vuna/Toolkit
      cp ${vuna-core-state}/CoreSurface.vuna packages/tools/toolkit-core/lib/Vuna/Toolkit/CoreSurface.vuna
      chmod u+w packages/tools/toolkit-core/lib/Vuna/Toolkit/CoreSurface.vuna
    fi
  '';

  # native 后端的 IR 调试入口（`packages/compiler/vunac/app/Debug/NativeIr.vuna`）：只服务
  # 工具 / 排障（`vuna-dev ir dump --after native.*` 转发到这里），不发布、不进 bundle。
  # 完整构建串（`<version>+h<源摘要>`）：发布流水线在小步骤里读它，不必为此构建整个
  # `vuna` 捆绑包；`VUNA_BUILD_KIND` 与 bundle 用同一个（需要 `nix --impure`）。
  vuna-build-version = pkgs.writeText "vuna-build-version" "${buildInfo.full}\n";

  vuna-native-ir = mkStage {
    name = "vuna-native-ir-${version}";
    description = "native backend IR dump (debug entry)";
    mainProgram = "vuna-native-ir";
    build = ''
      mkdir -p "$out/bin"
      cp -r ${srcFor "vunac" pkgDeps.vunac}/packages packages
      chmod -R u+w .
      ${installBuiltinArtifacts}
      export VUNA_ELAB_FULL=1
      export VUNA_PKG_STATE="$TMPDIR/state"
      mkdir -p "$VUNA_PKG_STATE"
      ${vunac-bootstrap}/bin/vunac pack --target native --entry packages/compiler/vunac/app/Debug/NativeIr.vuna --out "$TMPDIR/ir" packages/compiler/vunac
      cp "$TMPDIR/ir/bin/vunac" "$out/bin/vuna-native-ir"
    '';
  };

  # 单个库包派生：用自举锚点先接上直接依赖的包状态，再对该包做一次 build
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
        nativeBuildInputs = [
          pkgs.stdenv.cc
          pkgs.binutils
        ];
        meta = {
          inherit description;
          license = lib.licenses.mit;
        };
      }
      ''
        mkdir -p "$out"
        cp -r ${srcFor pkg deps}/packages packages
        chmod -R u+w packages
        ${installBuiltinArtifacts}
          export VUNA_PKG_STATE="$TMPDIR/vuna-state"
        # 内建 `Core` 的身份切换后，旧接口缓存可能把 core 的类型按旧包身份复用；
        # 构建期强制全量精化，避免读到不兼容的接口。
        export VUNA_ELAB_FULL=1
        mkdir -p "$VUNA_PKG_STATE"
        ${lib.concatMapStringsSep "\n" (
          s: ''cp -a --reflink=auto --no-preserve=mode ${s}/store/. "$VUNA_PKG_STATE/"''
        ) stores}
        chmod -R u+w "$VUNA_PKG_STATE"
        ${vunac-bootstrap}/bin/vunac build "${pkgPathOf dir}"
        cp -a --reflink=auto "$VUNA_PKG_STATE" "$out/store"
        cp ${vunac-bootstrap}/cache-tag "$out/cache-tag"
        if [ -f ${vunac-bootstrap}/build-id ]; then cp ${vunac-bootstrap}/build-id "$out/build-id"; fi
      '';

  # 库包派生的对外属性名：改名后的 core / compiler / compiler-base 用新名字，
  # 其余库包保持 `vuna-lib-<dir>`。
  libAttrOf =
    d:
    if d == "core" then
      "core-lib"
    else if d == "vunac" then
      "vunac-lib"
    else if d == "compiler-base" then
      "vunac-base-lib"
    else
      "vuna-lib-${d}";

  # 库包派生图：store 输入取 manifest 的直接依赖（每个依赖派生已含自己的闭包）。
  libPkgs = builtins.listToAttrs (
    map (d: {
      name = d;
      value = mkLib {
        name = "${libAttrOf d}-${version}";
        pkg = graph.nameOf.${d};
        dir = d;
        deps = pkgDeps.${d};
        # 库 store 只需要 `[dependencies]` 的接口；app-dependencies 只服务插件的 app 构建。
        stores = map (x: libPkgs.${x}) (
          builtins.filter (x: builtins.elem x libPkgDirs) graph.directLib.${d}
        );
        description = "vuna library ${graph.nameOf.${d}} (package state for plugin builds)";
      };
    }) libPkgDirs
  );
  libOutputs = builtins.listToAttrs (
    map (d: {
      name = libAttrOf d;
      value = libPkgs.${d};
    }) libPkgDirs
  );
  # 一个包的构建只需直接依赖的库 store（每份 store 已含自己的闭包）。
  libStoresFor =
    dir: map (x: libPkgs.${x}) (builtins.filter (x: builtins.elem x libPkgDirs) graph.direct.${dir});

  # 单个插件派生：拷贝工作树 + 直接依赖的库 store，只构建一个包，安装成
  # `$out/bin/<installAs>`。`propagateStore` 把构建后的包状态留在 `$out/store`，供依赖它的
  # 插件派生复用（直接依赖的 lib store）。
  mkPlugin =
    {
      name,
      pkg,
      dir,
      deps,
      installAs ? pkg,
      description,
      propagateStore ? false,
    }:
    mkStage {
      inherit name description;
      mainProgram = installAs;
      build = ''
        mkdir -p "$out/bin"
        cp -r ${srcFor pkg deps}/packages packages
        chmod -R u+w packages
        ${installBuiltinArtifacts}
          mkdir -p "$TMPDIR/vuna-state"
        ${lib.concatMapStringsSep "\n" (
          s: ''cp -a --reflink=auto --no-preserve=mode ${s}/store/. "$TMPDIR/vuna-state/"''
        ) (libStoresFor dir)}
        chmod -R u+w "$TMPDIR/vuna-state"
        export VUNA_PKG_STATE="$TMPDIR/vuna-state"
        export VUNA_ELAB_FULL=1
        ${vunac-bootstrap}/bin/vunac pack --target native "${pkgPathOf dir}" --out "$TMPDIR/vuna-out"
        cp "$TMPDIR/vuna-out/bin/${pkg}" "$out/bin/${installAs}"
        # 产品 / 自动化工具面的编译器插件就是自举锚点（`vunac-bootstrap`），
        # 库包 store 也由它构建：插件的 `cache-tag` / `build-id` 必须与它们同源，
        # 否则编译器插件进程与工具进程各算一套 `pkgEnv`，跨进程的精化单元互相读不到。
        cp ${vunac-bootstrap}/cache-tag "$out/cache-tag"
        if [ -f ${vunac-bootstrap}/build-id ]; then cp ${vunac-bootstrap}/build-id "$out/build-id"; fi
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

  vuna-fmt = mkPlugin {
    name = "vuna-fmt-${version}";
    pkg = "vuna-fmt";
    dir = "fmt";
    deps = pkgDeps.fmt;
    description = "vuna fmt plugin";
    propagateStore = true;
  };

  vuna-lint = mkPlugin {
    name = "vuna-lint-${version}";
    pkg = "vuna-lint";
    dir = "lint";
    deps = pkgDeps.lint;
    description = "vuna lint plugin";
    propagateStore = true;
  };

  vuna-cost = mkPlugin {
    name = "vuna-cost-${version}";
    pkg = "vuna-cost";
    dir = "cost";
    deps = pkgDeps.cost;
    description = "vuna cost analysis plugin";
    propagateStore = true;
  };

  vuna-lsp = mkPlugin {
    name = "vuna-lsp-${version}";
    pkg = "vuna-lsp";
    dir = "lsp";
    deps = pkgDeps.lsp;
    description = "vuna LSP plugin";
    propagateStore = true;
  };

  vuna-repl = mkPlugin {
    name = "vuna-repl-${version}";
    pkg = "vuna-repl";
    dir = "repl";
    deps = pkgDeps.repl;
    description = "vuna REPL plugin";
  };

  vuna-test = mkPlugin {
    name = "vuna-test-${version}";
    pkg = "vuna-test";
    dir = "test";
    deps = pkgDeps.test;
    description = "vuna test plugin";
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

  vuna-gate = mkPlugin {
    name = "vuna-gate-${version}";
    pkg = "vuna-gate";
    dir = "gate";
    deps = pkgDeps.gate;
    description = "vuna CI gate runner (plan + run, raw binaries)";
  };

  vuna-dev = mkPlugin {
    name = "vuna-dev-${version}";
    pkg = "vuna-dev";
    dir = "dev";
    deps = pkgDeps.dev;
    description = "vuna repository-only dev plugin";
  };

  vuna-release = mkPlugin {
    name = "vuna-release-${version}";
    pkg = "vuna-release";
    dir = "release";
    deps = pkgDeps.release;
    description = "vuna release version + gate checker";
  };

  # 面向最终用户的完整捆绑包：入口 + 工具链 + 编译器 + 两个后端插件
  # `vuna-dev` 是独立命令，不随产品安装。
  # + base / wasm-host / 身份文件。nix 生态与自动化不依赖它（用 `automationPlugins` 组合
  # CLI + `VUNA_EXEC_PATH`），只在用户安装 / 手工跑产品时使用。
  # 必须**拷贝**而不是符号链接：入口用可执行文件自身位置（/proc/self/exe）定位
  # `<exeDir>` 做插件发现，链接会让 exeDir 指回插件派生的 bin（那里只有它自己）。
  vuna =
    pkgs.runCommand "vuna-${version}"
      {
        meta = {
          description = "vuna CLI (plugins + bootstrap compiler)";
          mainProgram = "vuna";
          license = lib.licenses.mit;
        };
      }
      ''
        mkdir -p "$out/bin" "$out/share/vuna"
        cp ${vuna-cli}/bin/vuna "$out/bin/vuna"
        cp ${vuna-toolchain}/bin/vuna-toolchain "$out/bin/vuna-toolchain"
        cp ${vuna-fmt}/bin/vuna-fmt "$out/bin/vuna-fmt"
        cp ${vuna-lint}/bin/vuna-lint "$out/bin/vuna-lint"
        cp ${vuna-cost}/bin/vuna-cost "$out/bin/vuna-cost"
        cp ${vuna-lsp}/bin/vuna-lsp "$out/bin/vuna-lsp"
        cp ${vuna-repl}/bin/vuna-repl "$out/bin/vuna-repl"
        cp ${vuna-test}/bin/vuna-test "$out/bin/vuna-test"
        cp ${vuna-target-wasm}/bin/vuna-target-wasm "$out/bin/vuna-target-wasm"
        cp ${vunac-bootstrap}/bin/vunac "$out/bin/vunac"
        cp ${vunac-bootstrap}/cache-tag "$out/cache-tag"
        cp -r ${baseSrc} "$out/base"
        # 应用面观测库是生态包：随产品安装源码，用户显式写路径依赖后使用。
        cp -r ${obsSrc} "$out/obs"
        # `vuna run --target wasm` 的执行宿主（Node/V8，`Vuna.Toolchain.Run.wasmRunner` 按此布局查找）。
        cp -r ${wasmHostSrc} "$out/share/vuna/wasm-host"
        if [ -f ${vunac-bootstrap}/build-id ]; then cp ${vunac-bootstrap}/build-id "$out/build-id"; fi
        # 完整构建串落在产物根：`vuna --version` / `vunac --version` 读它（见
        # `Vunac.Base.Version.buildVersionEff`）。
        printf '%s\n' "${buildInfo.full}" > "$out/build-version"
      '';

  # 自动化 / 工具面的默认组合：CLI + 插件目录，用 `VUNA_EXEC_PATH` 串联，不复制成产品包。
  # 编译器插件与产品一致用**自举锚点**（`vunac-bootstrap`），不用 stage 1：
  # 库包 store 由锚点构建，插件派生的 `cache-tag` / `build-id` 也是它的身份；
  # exec path 上的编译器必须同身份，否则工具进程与编译器各算一套 `pkgEnv`，跨进程的模块
  # 接口 / 依赖哈希必然失配（44p / 44l1 的 `iface-miss` 就是这条）。
  automationPlugins = [
    vuna-toolchain
    vuna-fmt
    vuna-lint
    vuna-cost
    vuna-lsp
    vuna-repl
    vuna-test
    vunac-bootstrap
    vuna-target-wasm
  ];
  automationExecPath = lib.concatMapStringsSep ":" (p: "${p}/bin") automationPlugins;

  # 手动性能基准与原生测试 runner；编译器在运行时解析，不在构建期绑定。
  vuna-bench =
    (pkgs.writeShellScriptBin "vuna-bench" ''
      export PATH="${lib.makeBinPath shellTools}:$PATH"
      export VUNA="${vunac-bootstrap}/bin/vunac"
      export VUNA_BOOTSTRAP="${vunac-bootstrap}/bin/vunac"
      export VUNA_CORE_STATE="${vuna-core-state}"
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
      export VUNA_CORE_STATE="${vuna-core-state}"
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
      export VUNA_CORE_STATE="${vuna-core-state}"
      exec ${pkgs.bash}/bin/bash ${../../bench/run.sh} "$@"
    '')
    // {
      meta.description = "生成程序与运行时性能基准（native / wasm 产物 vs 手写 C；wall / CPU / RSS 三口径）";
    };

  vuna-run-tests = import ./run-tests.nix {
    inherit
      pkgs
      vunac-bootstrap
      vuna-core-state
      ;
    vuna-cli = vuna-cli;
    vuna-test = vuna-test;
    vuna-toolchain = vuna-toolchain;
    vuna-release = vuna-release;
    vuna-dev = vuna-dev;
    vuna-native-ir = vuna-native-ir;
    vunaExecPath = automationExecPath;
    # 与 checks 的 e2e 同一份 PATH：wasm-tools/cc/node 都在。
    tools = e2eTools;
  };

  # native 宿主编译器：由自举锚点（stage 0）把当前编译器源码编到 native。
  # 它是开发 / CI 产物（不进 TCB），口径见 docs/reference/native-selfhost.md。
  #
  # 只装二进制和身份文件：native 插件在 `vunac-native-with-native` 里，
  # 需要它直接产 native 的消费者依赖那个组装产物；多个后端用 `VUNA_EXEC_PATH` 组合。
  # `build-id` 由 `pack` 写进产物目录（编译器源码闭包身份），`cache-tag` 是二进制摘要
  # （Loader.Fingerprint 分别读它们）。
  vunacNativeBuild = ''
    mkdir -p "$out/bin"
    cp -r ${srcFor "native" pkgDeps.vunac}/packages packages
    chmod -R u+w packages
    ${installBuiltinArtifacts}
    export VUNA_PKG_STATE="$TMPDIR/vuna-state"
    export VUNA_ELAB_FULL=1
    mkdir -p "$VUNA_PKG_STATE"
    # 复用 vunac-lib 的包状态：接口与目标无关（`--target native` 只影响 codegen），
    # 这里只算 compiler 自己的模块。
    cp -a --reflink=auto --no-preserve=mode ${libPkgs.vunac}/store/. "$VUNA_PKG_STATE/"
    chmod -R u+w "$VUNA_PKG_STATE"
    ${vunac-bootstrap}/bin/vunac pack packages/compiler/vunac --target native --out "$TMPDIR/native"
    cp "$TMPDIR/native/bin/vunac" "$out/bin/vunac"
    if [ -f "$TMPDIR/native/build-id" ]; then cp "$TMPDIR/native/build-id" "$out/build-id"; fi
    sha256sum "$out/bin/vunac" | cut -d' ' -f1 > "$out/cache-tag"
  '';

  # 编译派生：输入只有当前源码与自举锚点。完整构建串**不写在这里**——它带源摘要与构建
  # 日期，写进 build script 会让任何 `nix/` 改动或跨天提交都把未变的编译器重编一遍。
  vunac-native-compiled = mkStage {
    name = "vunac-native-compiled-${version}";
    description = "vuna compiler built for x86-64 native (self-host checks)";
    mainProgram = "vunac";
    build = vunacNativeBuild;
  };

  # 身份包装：只拷二进制与身份文件，再把完整构建串写到产物根（`vunac --version` 读它）。
  # 版本串变化时只有这一层重编。
  vunac-native =
    pkgs.runCommand "vunac-native-${version}"
      {
        meta = {
          description = "vuna native compiler (stage 1) with build identity";
          mainProgram = "vunac";
          license = lib.licenses.mit;
        };
      }
      ''
        mkdir -p "$out/bin"
        cp ${vunac-native-compiled}/bin/vunac "$out/bin/vunac"
        cp ${vunac-native-compiled}/cache-tag "$out/cache-tag"
        if [ -f ${vunac-native-compiled}/build-id ]; then
          cp ${vunac-native-compiled}/build-id "$out/build-id"
        fi
        printf '%s\n' "${buildInfo.full}" > "$out/build-version"
      '';

  # 未 strip 的同源编译器：只给 gdb / DWARF 级调试（不进 TCB，也不参与门禁）。
  vunac-native-debug = mkStage {
    name = "vunac-native-debug-${version}";
    description = "vuna compiler built for x86-64 native, unstripped (gdb)";
    mainProgram = "vunac";
    build = vunacNativeBuild;
    strip = false;
  };

  # 编译器 + 选定后端插件：产物目录里装哪些 `vuna-target-*` 就是它能直接编哪些目标。
  # native 已内建在 `vunac` 里；wasm 仍是独立进程插件，组装只拷贝、不重编。
  compilerHosts = {
    native = vunac-native;
  };
  pluginBins = {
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

  vunac-native-with-wasm = mkCompilerWith {
    name = "vunac-native-with-wasm-${version}";
    host = "native";
    backends = [ "wasm" ];
  };

  vunac-native-with-native = vunac-native;

  # 浏览器可跑面冒烟（e2e / 按需；**不进 `checks` 门禁**）：Playwright 驱动
  # `pkgs.playwright-driver` 的 chromium（revision 与 `pkgs.playwright` 对齐），
  # 在构建里跑默认特性 validate + headless 实跑（`chromium.launch` + `page.evaluate`）。
  vuna-wasm-browser-smoke =
    pkgs.runCommand "vuna-wasm-browser-smoke"
      {
        nativeBuildInputs = [ vuna-cli ] ++ e2eTools ++ [ pkgs.playwright-driver.browsers-chromium ];
        VUNA = "${vuna-cli}/bin/vuna";
        VUNAC = "${vunac-bootstrap}/bin/vunac";
        VUNA_EXEC_PATH = "${automationExecPath}";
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
        ${installBuiltinArtifacts}
        export VUNA_BASE="$PWD/packages/shared/base"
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

  # 跨编译器 conformance runner：在 native 自举编译器上跑 selfhost / parity / cases。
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
      export VUNA_ALT_NATIVE="${vunac-native-with-native}/bin/vunac"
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
        VUNA_ALT_NATIVE = "${vunac-native-with-native}/bin/vunac";
        VUNA_EXEC_PATH = "${vuna-target-wasm}/bin";
        # 编译器整体坏掉时跑完几百条夹具没有额外信息，20 条失败足以给出清单。
        VUNA_BACKEND_MAX_FAILS = "20";
        # 每成员一个编译器进程（峰值 5–6 GiB），runner 16 GiB 跑 2 路。
        VUNA_BACKEND_SELFHOST_JOBS = "2";
        # checks 不进二进制缓存：同树命中会跳过实跑，掩盖抖动。
        allowSubstitutes = false;
        meta.description = "native 自举 conformance（selfhost + parity + cases）";
      }
      ''
        cp -r ${srcRoot} repo
        cd repo
        chmod -R u+w .
        ${installBuiltinArtifacts}
        export TMPDIR="$PWD/.tmp"
        mkdir -p "$TMPDIR"
        bash nix/tools/backend-check.sh --compiler native --scope all --jobs 8
        touch "$out"
      '';

  # CI 前置 build job 的预热集合：同一棵树的工具链只建一次，其余 job 从 Cachix 取。
  # 只含 CI job 实际消费的包；native 编译器由定时 / 手动的 `native` job 单独推，
  # 面向用户的产品捆绑包 `vuna` 不进预热。
  #
  # compiler 组：编译器 + 跨区仓库检查（fmt / lint / doc / obs / 测试引擎）与后端；
  # tools 组再加产品入口与 cost / lsp / repl（工具面 + 产品面测试）。

  # 预热集合里的库包 store：插件构建读它、但产物不引用它，所以只有显式列出才会进
  # 二进制缓存（`cachix push` 推的是产物的引用闭包）。漏掉时聚合产物一 miss，
  # 未改动的库包也要从源码重编。`devShells.check*` 还用 `vunac-lib` 的 store 做 suite
  # 预热（`VUNA_PKG_STATE_PREWARM`）。
  prewarmLibStores = map (d: libPkgs.${d}) libDirs;
  prewarmCompilerDeps = [
    vunac-bootstrap
    vuna-gate
    vuna-fmt
    vuna-lint
    vuna-toolchain
    vuna-test
    vuna-dev
    vuna-target-wasm
    # release-gate 是 `always` 的 fast 检查，跑在 `core` job 里；`vuna-release` 不在预热集合
    # 时就由每个 check job 各自重编一次。
    vuna-release
    # `devShells.check*` 的两个调试入口：每个 check job 都要用，不预热就各自重编一次。
    vuna-builtin-artifact
    vuna-core-state
    vuna-native-ir
  ]
  ++ prewarmLibStores;
  prewarmToolsDeps = [
    vuna-cli
    vuna-cost
    vuna-lsp
    vuna-repl
  ];
  mkPrewarm =
    name: deps:
    pkgs.runCommand name { } ''
      mkdir -p "$out"
      ${lib.concatMapStringsSep "\n" (p: ''ln -s ${p} "$out"/${p.name}'') deps}
    '';

  prewarm-compiler = mkPrewarm "vuna-prewarm-compiler-${version}" prewarmCompilerDeps;
  prewarm-tools = mkPrewarm "vuna-prewarm-tools-${version}" (prewarmCompilerDeps ++ prewarmToolsDeps);
in
{
  default = vuna;

  inherit
    vuna
    vuna-cli
    vuna-toolchain
    vuna-fmt
    vuna-lint
    vuna-cost
    vuna-lsp
    vuna-repl
    vuna-test
    vuna-gate
    vuna-dev
    vuna-release
    vuna-builtin-artifact
    vuna-core-state
    vuna-version-module
    vuna-native-ir
    vuna-build-version
    vuna-target-wasm
    vunac-bootstrap
    vunac-native
    vunac-native-debug
    vunac-native-with-wasm
    vunac-native-with-native
    vuna-bench
    vuna-artifacts
    vuna-perf
    vuna-run-tests
    vuna-wasm-browser-smoke
    backend-check
    vuna-native-conformance
    prewarm-compiler
    prewarm-tools
    ;
}
// libOutputs

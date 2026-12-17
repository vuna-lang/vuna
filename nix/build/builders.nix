# 派生形状的构造函数：只描述「怎么构建」，不出现具体包与源码输入。
{ pkgs, lib }:
let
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
  # `release-vunac` / `src-vunac-*` 的派生哈希。
  mkStage =
    {
      name,
      description,
      mainProgram,
      build,
      # 调试产物（`src-vunac-debug`）保留 `.symtab` / `.debug_*` 给 gdb；其余 stage 照旧 strip。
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
in
{
  inherit stripBins;

  inherit mkStage;

  # 单个库包派生：用自举锚点先接上直接依赖的包状态，再对该包做一次 build
  # （Core 库：接口 + Core 对象），把完整包状态（接口 / 模块顺序 / 包身份）留在
  # `$out/store`。包状态按地址寻址，下游派生把它拷进自己的 `$TMPDIR` 就能直接复用；
  # 改一个库包只重建它和依赖它的派生。
  mkLib =
    {
      name,
      pkg,
      dir,
      deps,
      stores ? [ ],
      description,
      srcFor,
      pkgPathOf,
      installBuiltinArtifacts,
      compiler,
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
        ${compiler}/bin/vunac build "${pkgPathOf dir}"
        cp -a --reflink=auto "$VUNA_PKG_STATE" "$out/store"
        cp ${compiler}/cache-tag "$out/cache-tag"
        if [ -f ${compiler}/build-id ]; then cp ${compiler}/build-id "$out/build-id"; fi
      '';

  # 单个插件派生：拷贝工作树 + 直接依赖的库 store，只构建一个包，安装成
  # `$out/bin/<pkg>`（manifest 的包名）。
  mkPlugin =
    {
      name,
      pkg,
      dir,
      deps,
      stores,
      description,
      srcFor,
      pkgPathOf,
      installBuiltinArtifacts,
      compiler,
    }:
    mkStage {
      inherit name description;
      mainProgram = pkg;
      build = ''
        mkdir -p "$out/bin"
        cp -r ${srcFor pkg deps}/packages packages
        chmod -R u+w packages
        ${installBuiltinArtifacts}
          mkdir -p "$TMPDIR/vuna-state"
        ${lib.concatMapStringsSep "\n" (
          s: ''cp -a --reflink=auto --no-preserve=mode ${s}/store/. "$TMPDIR/vuna-state/"''
        ) stores}
        chmod -R u+w "$TMPDIR/vuna-state"
        export VUNA_PKG_STATE="$TMPDIR/vuna-state"
        export VUNA_ELAB_FULL=1
        ${compiler}/bin/vunac pack --target native "${pkgPathOf dir}" --out "$TMPDIR/vuna-out"
        cp "$TMPDIR/vuna-out/bin/${pkg}" "$out/bin/${pkg}"
        # 产品 / 自动化工具面的编译器插件就是自举锚点（`release-vunac`），
        # 库包 store 也由它构建：插件的 `cache-tag` / `build-id` 必须与它们同源，
        # 否则编译器插件进程与工具进程各算一套 `pkgEnv`，跨进程的精化单元互相读不到。
        cp ${compiler}/cache-tag "$out/cache-tag"
        if [ -f ${compiler}/build-id ]; then cp ${compiler}/build-id "$out/build-id"; fi

      '';
    };

  # 符号链接聚合：CI 推 Cachix 的产物引用闭包只认产物本身，聚合派生把一组派生拉进同一个
  # 闭包（`cachix push` 推聚合产物即可）。
  mkPrewarm =
    name: deps:
    pkgs.runCommand name { } ''
      mkdir -p "$out"
      ${lib.concatMapStringsSep "\n" (p: ''ln -s ${p} "$out"/${p.name}'') deps}
    '';
}

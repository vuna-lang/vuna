# 派生形状的构造函数：只描述「怎么构建」，不出现具体包与源码输入。
{
  pkgs,
  lib,
  home,
  # 项目资源预算的环境导出（`nix/lib/budgets.nix` 的 env）：库包派生里的编译器调用同样受限。
  budgetEnv ? "",
}:
let
  stripBins = ''
    for f in "$out"/bin/*; do
      if [ -f "$f" ]; then
        chmod u+w "$f"
        ${pkgs.binutils}/bin/strip "$f"
      fi
    done
  '';

  mkStage =
    {
      name,
      description,
      mainProgram,
      build,
      strip ? true,
      # 阶段构建额外的构建期依赖（自举链用它注入 GNU time 采样构建耗时）。
      nativeBuildInputs ? [ ],
    }:
    pkgs.runCommand name {
      nativeBuildInputs = [
        pkgs.stdenv.cc
        pkgs.binutils
      ]
      ++ nativeBuildInputs;
      meta = {
        inherit description mainProgram;
        license = lib.licenses.mit;
      };
    } (build + (if strip then stripBins else ""));
in
{
  inherit stripBins;
  inherit mkStage;

  # 单个库包派生：用自举锚点把某个 workspace 包 build 成包状态 store。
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
      installVersionModule,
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
        ${installVersionModule}
        ${budgetEnv}
        export VUNA_PKG_STATE="$TMPDIR/vuna-state"
        export VUNA_ELAB_FULL=1
        mkdir -p "$VUNA_PKG_STATE"
        ${lib.concatMapStringsSep "\n" (
          s: ''cp -a --reflink=auto --no-preserve=mode ${s}/store/. "$VUNA_PKG_STATE/"''
        ) stores}
        chmod -R u+w "$VUNA_PKG_STATE"
        ${compiler}/bin/vuna elab "${pkgPathOf dir}"
        cp -a --reflink=auto "$VUNA_PKG_STATE" "$out/store"
        ${home.copyIdentity "${compiler}" "cache-tag"}
        ${home.copyIdentity "${compiler}" "build-id"}
      '';
}

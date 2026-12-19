# 三方仓库的 Nix 入口：把 Vuna 包构建成派生。
#
# 只做「摆好依赖 + 调 `vuna build`」，不重新实现包解析 / 缓存（那些在编译器里）。
# 旧释放编译器仍只认 `pack`（过渡别名见 TODO）。
# `deps` 的键是 `vuna.toml` 里写的**相对路径**（相对包目录），值是对应的派生；构建时把每个
# 依赖原样摆到那个相对位置，manifest 不需要改写。`compiler` 是带 `bin/vuna` 的派生。
{ lib }:
let
  inherit (lib) concatStringsSep mapAttrsToList;
in
{
  # pkgs 显式传入：三方仓库用哪个 nixpkgs 由它决定。
  #
  # 例：
  #   inputs.vuna.lib.mkVunaPackage {
  #     pkgs = pkgs;                       # 三方仓库自己的 nixpkgs
  #     pname = "hello";                   # 与 vuna.toml 的 [package] name 一致
  #     src = ./hello;                     # 含 vuna.toml + apps/Main.vuna
  #     compiler = inputs.vuna.packages.${system}.src-vuna;
  #     deps = { "../vuna-base" = inputs.vuna.packages.${system}.src-vuna-base; };
  #   }
  mkVunaPackage =
    {
      pkgs,
      pname,
      version ? "0.0.0",
      src,
      compiler,
      deps ? { },
      target ? "native",
      env ? { },
    }:
    pkgs.runCommand "${pname}-${version}"
      {
        nativeBuildInputs = [
          pkgs.stdenv.cc
          pkgs.binutils
        ];
        meta = {
          description = "vuna package ${pname}";
          mainProgram = pname;
          license = lib.licenses.mit;
        };
      }
      ''
        mkdir -p "$TMPDIR/pkg" "$TMPDIR/state"
        cp -r ${src}/. "$TMPDIR/pkg/"
        chmod -R u+w "$TMPDIR/pkg"
        ${concatStringsSep "\n" (
          mapAttrsToList (rel: drv: ''
            dest=$(realpath -m "$TMPDIR/pkg/${rel}")
            mkdir -p "$(dirname "$dest")"
            cp -r ${drv} "$dest"
            chmod -R u+w "$dest"
          '') deps
        )}
        # 干净对象库：产物只由输入（源码 + 依赖 + 编译器）决定。
        export VUNA_PKG_STATE="$TMPDIR/state"
        export VUNA_ELAB_FULL=1
        ${concatStringsSep "\n" (mapAttrsToList (k: v: "export ${k}=${v}") env)}
        vuna=${compiler}/bin/vuna
        # 旧锚点 / 旧释放只认 pack；新编译器 pack 是 build 的过渡别名。
        if "$vuna" help 2>&1 | grep -q 'vuna elab'; then
          "$vuna" build --target ${target} "$TMPDIR/pkg" --out "$out"
        else
          "$vuna" pack --target ${target} "$TMPDIR/pkg" --out "$out"
        fi
        # `build` 按 manifest 的包名安装；pname 不同的时候按调用方给的名字落盘。
        if [ ! -f "$out/bin/${pname}" ]; then
          set -- "$out"/bin/*
          if [ "$#" -eq 1 ] && [ -f "$1" ]; then
            mv "$1" "$out/bin/${pname}"
          fi
        fi
      '';
}

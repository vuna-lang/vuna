# 三方仓库的 Nix 入口：把 Vuna 包构建成派生。
#
# 只做「摆好依赖 + 调 `vuna build`」，不重新实现包解析 / 缓存（那些在编译器里）。
# `deps` 的键是 `vuna.toml` 里写的**相对路径**（相对包目录），值是对应的派生；构建时把每个
# 依赖原样摆到那个相对位置，manifest 不需要改写。`compiler` 是带 `bin/vuna` 与 vuna home 的派生。
{ lib }:
let
  inherit (lib) concatStringsSep mapAttrsToList;
in
{
  mkVunaPackage =
    {
      pkgs,
      pname,
      version ? "0.0.0",
      src,
      compiler,
      deps ? { },
      env ? { },
    }:
    pkgs.runCommand "${pname}-${version}"
      {
        nativeBuildInputs = [
          pkgs.clang
          pkgs.binutils
        ];
        meta = {
          description = "vuna package ${pname}";
          mainProgram = pname;
          license = lib.licenses.mit;
        };
      }
      ''
        mkdir -p "$TMPDIR/pkg" "$out/bin"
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
        ${concatStringsSep "\n" (mapAttrsToList (k: v: "export ${k}=${v}") env)}
        vuna=${compiler}/bin/vuna
        entry="$TMPDIR/pkg/apps/Main.vuna"
        [ -f "$entry" ] || { echo "mkVunaPackage: missing apps/Main.vuna in ${pname}" >&2; exit 1; }
        "$vuna" build "$entry" --root "$TMPDIR/pkg" -o "$out/bin/${pname}" \
          --cc ${pkgs.clang}/bin/clang
        rm -f "$out/bin/${pname}.gen.ll" "$out/bin/${pname}.vn_rt.o" "$out/bin/${pname}.gen.o"
      '';
}

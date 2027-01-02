# 自举锚点（stage0）：`bootstrap.lock` 指向手动/发布产出的 vuna 归档。
#
# 发布产物布局：`bin/vuna` + `lib/vuna/{packages/{base,test},runtime,default-packages.toml}`。
{
  pkgs,
  lib,
  home,
}:
let
  lock = builtins.fromTOML (builtins.readFile ../bootstrap.lock);
  field = name: lock.${name} or (throw "bootstrap.lock 缺少 ${name}");
  version = field "version";

  # 本地验证用：`VUNA_ANCHOR_ARTIFACT` 指向一个发布产物同形的 tarball。
  local = builtins.getEnv "VUNA_ANCHOR_ARTIFACT";

  tarball =
    if local != "" then
      builtins.path {
        path = local;
        name = "vuna-${version}-x86_64-linux.tar.zst";
      }
    else
      pkgs.fetchurl {
        name = "vuna-${version}-x86_64-linux.tar.zst";
        url = field "url";
        hash = field "sha256";
      };
in
{
  inherit version local;

  pkg =
    pkgs.runCommand "release-vuna-${version}"
      {
        nativeBuildInputs = [
          pkgs.zstd
          pkgs.gnutar
        ];
        meta = {
          description = "vuna binary from the released artifact ${version} (bootstrap anchor, stage0)";
          mainProgram = "vuna";
          license = lib.licenses.mit;
        };
      }
      ''
        mkdir -p "$out/bin" unpack
        tar --zstd -xf ${tarball} -C unpack
        if [ -f unpack/bin/vuna ]; then
          cp unpack/bin/vuna "$out/bin/vuna"
        elif [ -f unpack/libexec/vuna/vuna ]; then
          cp unpack/libexec/vuna/vuna "$out/bin/vuna"
        else
          echo "anchor: 发布产物里没有 vuna 二进制" >&2
          exit 1
        fi
        chmod 0755 "$out/bin/vuna"
        mkdir -p "$out/lib/vuna/packages"
        printf 'layout = 1\n' > "$out/lib/vuna/layout"
        for pkg in base test; do
          if [ -d "unpack/lib/vuna/packages/$pkg" ]; then
            cp -r "unpack/lib/vuna/packages/$pkg" "$out/lib/vuna/packages/$pkg"
          fi
        done
        if [ -d unpack/lib/vuna/runtime ]; then
          cp -r unpack/lib/vuna/runtime "$out/lib/vuna/runtime"
        fi
        if [ -f unpack/lib/vuna/default-packages.toml ]; then
          cp unpack/lib/vuna/default-packages.toml "$out/lib/vuna/default-packages.toml"
        fi
        if [ -f unpack/lib/vuna/build-version ]; then
          cp unpack/lib/vuna/build-version "$out/lib/vuna/build-version"
        fi
      '';
}

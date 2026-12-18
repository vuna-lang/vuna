# 自举锚点（stage0）：`bootstrap.lock` 指向最近一次发布产出的 stage3 的 vuna 二进制。
#
# nix 只消费打包好的二进制与随附的 prelude / base 源码，不重新编译。
# 兼容旧发布产物：二进制可能在 `bin/vunac` 或 `bin/vuna`，身份文件在
# `lib/vuna/` 或产物根。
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

  # stage0（native）：从发布产物解包出的统一二进制。输出形状与 `src-vuna-*` 一致
  # （`bin/vuna` + `lib/vuna/`）。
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
        elif [ -f unpack/bin/vunac ]; then
          cp unpack/bin/vunac "$out/bin/vuna"
        elif [ -f unpack/libexec/vuna/vuna ]; then
          cp unpack/libexec/vuna/vuna "$out/bin/vuna"
        elif [ -f unpack/libexec/vuna/vunac ]; then
          cp unpack/libexec/vuna/vunac "$out/bin/vuna"
        else
          echo "anchor: 发布产物里没有 vuna 二进制" >&2
          exit 1
        fi
        chmod 0755 "$out/bin/vuna"
        ${home.copyIdentity "unpack" "build-id"}
        ${home.copyIdentity "unpack" "build-version"}
        mkdir -p "$out/lib/vuna/packages"
        printf 'layout = 1\n' > "$out/lib/vuna/layout"
        if [ -d unpack/lib/vuna/packages/prelude ]; then
          cp -r unpack/lib/vuna/packages/prelude "$out/lib/vuna/packages/prelude"
        fi
        if [ -d unpack/lib/vuna/packages/base ]; then
          cp -r unpack/lib/vuna/packages/base "$out/lib/vuna/packages/base"
        fi
        sha256sum "$out/bin/vuna" | cut -d' ' -f1 > "$out/lib/vuna/cache-tag"
        # 过渡窗口：旧锚点按产物根读身份文件，身份文件双写一份。
        cp "$out/lib/vuna/cache-tag" "$out/cache-tag"
        if [ -f "$out/lib/vuna/build-id" ]; then cp "$out/lib/vuna/build-id" "$out/build-id"; fi
        if [ -f "$out/lib/vuna/build-version" ]; then cp "$out/lib/vuna/build-version" "$out/build-version"; fi
      '';
}

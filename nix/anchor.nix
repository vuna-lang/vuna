# 自举锚点：`bootstrap.lock` 指向最近一次发布产出的 stage 3 编译器（stage 0）。
#
# nix 只消费这个**打包好的二进制**：从 GitHub Release 取
# `vunac-<version>-x86_64-linux.tar.zst` 并校验 `sha256`。`.s` 文件集只做审计，不是任何
# 构建的输入。口径见 docs/reference/compiler/bootstrap.md；lock 由
# `scripts/release/pin-bootstrap.sh` 更新。
{ pkgs }:
let
  lock = builtins.fromTOML (builtins.readFile ../bootstrap.lock);

  field = name: lock.${name} or (throw "bootstrap.lock 缺少 ${name}");

  version = field "version";

  # 本地验证用：`VUNA_BOOTSTRAP_LOCAL` 指向一个自举产物 tarball（需要 `nix --impure`），
  # 让开发者在发布之前就能用自己刚构建的 stage3 跑全图；为空时走 `bootstrap.lock`。
  # 发布流水线不设它。
  local = builtins.getEnv "VUNA_BOOTSTRAP_LOCAL";

  tarball =
    if local != "" then
      builtins.path {
        path = local;
        name = "vunac-${version}-x86_64-linux.tar.zst";
      }
    else
      pkgs.fetchurl {
        name = "vunac-${version}-x86_64-linux.tar.zst";
        url = field "url";
        hash = field "sha256";
      };
in
{
  inherit
    version
    local
    ;

  # stage 0（native）：从发布产物解包出的编译器。输出形状与 stage 1 一致
  # （`bin/vunac` + `cache-tag` + `build-id`），下游派生不区分两者。
  pkg =
    pkgs.runCommand "vunac-bootstrap-${version}"
      {
        nativeBuildInputs = [
          pkgs.zstd
          pkgs.gnutar
        ];
        meta = {
          description = "vuna native bootstrap compiler (stage 0, released binary ${version})";
          mainProgram = "vunac";
          license = pkgs.lib.licenses.mit;
        };
      }
      ''
        mkdir -p "$out/bin" unpack
        tar --zstd -xf ${tarball} -C unpack
        cp unpack/bin/vunac "$out/bin/vunac"
        chmod 0755 "$out/bin/vunac"
        # 发布产物带 `build-version` / `build-id`：身份来自编译器闭包摘要，
        # 缺失时 `Vunac.Loader.CompilerId` 只能退回路径兜底。
        if [ -f unpack/build-id ]; then cp unpack/build-id "$out/build-id"; fi
        if [ -f unpack/build-version ]; then cp unpack/build-version "$out/build-version"; fi
        sha256sum "$out/bin/vunac" | cut -d' ' -f1 > "$out/cache-tag"
      '';
}

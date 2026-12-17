# 自举锚点（stage0）：`bootstrap.lock` 指向最近一次发布产出的 stage3 编译器。
#
# nix 只消费这个**打包好的二进制**：从 GitHub Release 取
# `vunac-<version>-x86_64-linux.tar.zst` 并校验 `sha256`。`.s` 文件集只做审计，不是任何
# 构建的输入。口径见 docs/reference/compiler/bootstrap.md；lock 由
# `scripts/release/pin-bootstrap.sh` 更新。
#
# 解包结果归一成 vuna home：`bin/vunac` + `lib/vuna/{layout,cache-tag,build-id,build-version}`
# （旧发布产物只有产物根的身份文件，同样接受）。
{
  pkgs,
  lib,
  home,
}:
let
  lock = builtins.fromTOML (builtins.readFile ../bootstrap.lock);

  field = name: lock.${name} or (throw "bootstrap.lock 缺少 ${name}");

  version = field "version";

  # 本地验证用：`VUNA_ANCHOR_ARTIFACT` 指向一个发布产物同形的 tarball（需要 `nix --impure`），
  # 让开发者在发布之前就能用自己刚构建的 stage3 跑全图；为空时走 `bootstrap.lock`。
  # 发布流水线用它把锚点换成同一提交的 stage2。
  local = builtins.getEnv "VUNA_ANCHOR_ARTIFACT";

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

  # stage0（native）：从发布产物解包出的编译器。输出形状与源码构建的 `src-vunac-*` 一致
  # （`bin/vunac` + `lib/vuna/`），下游派生不区分来源。
  pkg =
    pkgs.runCommand "release-vunac-${version}"
      {
        nativeBuildInputs = [
          pkgs.zstd
          pkgs.gnutar
        ];
        meta = {
          description = "vuna compiler from the released artifact ${version} (bootstrap anchor, stage0)";
          mainProgram = "vunac";
          license = pkgs.lib.licenses.mit;
        };
      }
      ''
        mkdir -p "$out/bin" unpack
        tar --zstd -xf ${tarball} -C unpack
        if [ -f unpack/bin/vunac ]; then
          cp unpack/bin/vunac "$out/bin/vunac"
        elif [ -f unpack/libexec/vuna/vunac ]; then
          cp unpack/libexec/vuna/vunac "$out/bin/vunac"
        else
          echo "anchor: 发布产物里没有 bin/vunac" >&2
          exit 1
        fi
        chmod 0755 "$out/bin/vunac"
        # 发布产物带 `build-version` / `build-id`：身份来自编译器闭包摘要，
        # 缺失时 `Vunac.Loader.CompilerId` 只能退回路径兜底。
        ${home.copyIdentity "unpack" "build-id"}
        ${home.copyIdentity "unpack" "build-version"}
        printf 'layout = 1\n' > "$out/lib/vuna/layout"
        sha256sum "$out/bin/vunac" | cut -d' ' -f1 > "$out/lib/vuna/cache-tag"
      '';
}

# 自举锚点：`bootstrap.lock` 指向最近一次发布产出的 stage 3 编译器（stage 0）。
#
# nix 只消费这个**打包好的二进制**：从 GitHub Release 取 `vunac-<version>-x86_64-linux.tar.zst`
# 并校验 `sha256`。`.s` 文件集只做审计，不是任何构建的输入。
#
# 字段：
#   version  发布序列上的版本
#   url      产物的下载地址
#   sha256   产物的 SRI 摘要（`sha256-<base64>`）
#
# 口径见 docs/reference/compiler/bootstrap.md；lock 由 `scripts/release/pin-bootstrap.sh` 更新。
{ lib }:
let
  lines = lib.splitString "\n" (builtins.readFile ../../bootstrap.lock);

  field =
    name:
    let
      prefix = name + " = ";
      line = lib.findFirst (l: lib.hasPrefix prefix (lib.trim l)) null lines;
      found =
        if line == null then
          throw "bootstrap.lock 缺少 ${name}"
        else
          lib.trim (lib.removePrefix prefix (lib.trim line));
    in
    if lib.hasPrefix "\"" found && lib.hasSuffix "\"" found then
      lib.removeSuffix "\"" (lib.removePrefix "\"" found)
    else
      found;
in
{
  version = field "version";
  url = field "url";
  hash = field "sha256";

  # 本地验证用：`VUNA_BOOTSTRAP_LOCAL` 指向一个自举产物 tarball（需要 `nix --impure`），
  # 让开发者在发布之前就能用自己刚构建的 stage3 跑全图；为空时走 `bootstrap.lock`。
  # 发布流水线不设它。
  local = builtins.getEnv "VUNA_BOOTSTRAP_LOCAL";
}

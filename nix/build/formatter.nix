# 仓库统一的格式化入口：`treefmt` + 树内 `treefmt.toml`（nix / toml / shell / json / md / py）。
#
# `formatter.<system>` 必须是带 `bin/treefmt` 的派生（`nix fmt` 直接 exec 它）；配置文件里的
# 命令名由 `runtimeInputs` 注入 PATH，所以 devShell 内外都能跑同一份配置。
{
  pkgs,
}:
pkgs.treefmt.withConfig {
  name = "vuna-treefmt";
  configFile = ../../treefmt.toml;
  runtimeInputs = [
    pkgs.nixfmt
    pkgs.taplo
    pkgs.shfmt
    pkgs.prettier
    pkgs.ruff
  ];
}

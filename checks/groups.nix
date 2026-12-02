# 门禁分组：从 `checks/registry.toml` 的每条 `groups` 派生，唯一事实来源。
#
# 每项是一个 installable 引用：
#   check:<name>   → vuna-dev checks run <name>（组只用于计划 / 列表）
#   package:<name> → .#packages.<system>.<name>
#
# `pr` 是 push / PR 上的最小档；`deep` 是完整的便宜门禁（含 `pr`）；`suite` /
# `browser` 是长尾，在定时、手动或带对应标签的 PR 上跑。PR 的增量检查由
# `checks/registry.toml` 的 `[plan]` 按 type + pkg/area 选择；`slices` 是 PR 用的 area 切片，
# `gate` 是 main push 的完整 suite 层。`backends` / `native` 只在 CI 的定时 / 手动
# 与本地 `nix develop .#check -c vuna-dev checks run --group backends` / `nix run .#ci -- native` 跑。组成员在构建期展开进 `nix run .#ci`，
# 运行时不再枚举 flake；新增 check 必须被 `deep` / `suite` / `gate` / `slices` /
# `backends` 之一覆盖，否则 `nix/build/outputs.nix` 求值失败。
let
  registry = builtins.fromTOML (builtins.readFile ./registry.toml);
  names = builtins.attrNames registry.checks;

  addRef =
    acc: name:
    let
      groups = registry.checks.${name}.groups or [ ];
    in
    builtins.foldl' (a: g: a // { ${g} = (a.${g} or [ ]) ++ [ "check:${name}" ]; }) acc groups;
in
(builtins.foldl' addRef { } names)
// {
  # native 自举 conformance 与浏览器冒烟是 package（构建即运行，不在 flake check 里）。
  native = [ "package:vuna-native-conformance" ];
  browser = [ "package:vuna-wasm-browser-smoke" ];
}

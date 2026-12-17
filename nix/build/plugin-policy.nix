# 插件集合的唯一真源：工具区里带 `apps/Main.vuna` 的成员各占一行，只写缺省之外的策略。
#
# 插件二进制、产品 bundle 的 `libexec/vuna/`、`VUNA_EXEC_PATH`、devShell 的插件集合、CI 预热组与
# nixpkgs overlay 都从这张表派生，不再各自维护一份包清单。键集合必须与 manifest 派生的
# 插件集合一致：新增 / 删除插件而没改本文件时求值直接失败。
{ graph }:
let
  # 插件 = 工具区里有入口的包（`packages/tools/<dir>/apps/Main.vuna`）。
  pluginDirs = builtins.filter (d: graph.hasApp.${d} && graph.regionOf.${d} == "tools") graph.dirs;

  defaults = {
    # 进 `vuna` 捆绑包的 `bin/`。
    bundle = true;
    # 进 `VUNA_EXEC_PATH`（编译器与工具互相调用的那套插件目录）。
    automation = true;
    # devShell 的插件集合：always / tools（只有 tools 侧的 shell）/ false。
    checkShell = "always";
    # CI 预热组：compiler / tools（只有 tools 组的预热）/ false。
    prewarm = "compiler";
    # nixpkgs overlay 是否导出。
    overlay = true;
  };

  table = {
    toolchain = { };
    fmt = { };
    lint = { };
    test = { };
    target-wasm = { };
    cli = {
      automation = false;
      checkShell = "tools";
      prewarm = "tools";
      overlay = false;
    };
    target-wasm = {
      overlay = false;
    };
    cost = {
      checkShell = "tools";
      prewarm = "tools";
      overlay = false;
    };
    lsp = {
      checkShell = "tools";
      prewarm = "tools";
    };
    repl = {
      checkShell = "tools";
      prewarm = "tools";
    };
    dev = {
      bundle = false;
      automation = false;
      overlay = false;
    };
    release = {
      bundle = false;
      automation = false;
      overlay = false;
    };
  };

  resolved = builtins.mapAttrs (_: row: defaults // row) table;

  # 顺序取包图的拓扑序（依赖在前），保证 `VUNA_EXEC_PATH` 与预热集合的拼接稳定。
  dirs = builtins.filter (d: resolved ? ${d}) graph.topo;

  missing = builtins.filter (d: !(resolved ? ${d})) pluginDirs;
  extra = builtins.filter (d: !(builtins.elem d pluginDirs)) (builtins.attrNames resolved);

  enumFields = {
    checkShell = [
      "always"
      "tools"
      false
    ];
    prewarm = [
      "compiler"
      "tools"
      false
    ];
  };

  badEnums = builtins.concatMap (
    d:
    builtins.concatMap (
      field:
      if builtins.elem resolved.${d}.${field} enumFields.${field} then
        [ ]
      else
        [ "${d}.${field} = ${toString resolved.${d}.${field}}" ]
    ) (builtins.attrNames enumFields)
  ) dirs;

  sameSet =
    if missing == [ ] && extra == [ ] then
      true
    else
      throw ''
        nix/build/plugin-policy.nix 与 manifest 派生的插件集合不一致（工具区里带 apps/Main.vuna 的包）
          缺策略行：${builtins.concatStringsSep ", " missing}
          多余策略行：${builtins.concatStringsSep ", " extra}'';
in
assert sameSet;
assert
  badEnums == [ ]
  || throw "nix/build/plugin-policy.nix 字段取值非法：${builtins.concatStringsSep "; " badEnums}";
{
  inherit
    dirs
    resolved
    ;

  # 取某字段等于某值的插件目录（保持拓扑序）。
  select = field: value: builtins.filter (d: resolved.${d}.${field} == value) dirs;
}

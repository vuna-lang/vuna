# 库包派生：每个 workspace 成员一份包状态（接口 / 模块顺序 / 包身份），插件构建读它。
#
# 它不是可安装产物：对外只经 `legacyPackages.<sys>.internal.libStores` 暴露，避免
# `packages` 里出现「装了没用」的东西。
{
  buildInfo,
  graph,
  builders,
  source,
  artifacts,
  anchor,
}:
let
  inherit (builders) mkLib;
  inherit (buildInfo) version;
  inherit (source) srcFor pkgPathOf;
  inherit (artifacts) installBuiltinArtifacts;
  inherit (graph)
    closure
    directLib
    nameOf
    topo
    ;

  compiler = anchor.pkg;

  # 库包派生的对外属性名：改名后的 core / compiler / compiler-base 用新名字，
  # 其余库包保持 `vuna-lib-<dir>`。
  libAttrOf =
    d:
    if d == "core" then
      "core-lib"
    else if d == "vunac" then
      "vunac-lib"
    else if d == "compiler-base" then
      "vunac-base-lib"
    else
      "vuna-lib-${d}";

  # 库包派生图：store 输入取 manifest 的直接依赖（每个依赖派生已含自己的闭包）。
  libPkgs = builtins.listToAttrs (
    map (d: {
      name = d;
      value = mkLib {
        name = "${libAttrOf d}-${version}";
        pkg = nameOf.${d};
        dir = d;
        deps = closure.${d};
        # 库 store 只需要 `[dependencies]` 的接口；app-dependencies 只服务插件的 app 构建。
        stores = map (x: libPkgs.${x}) (builtins.filter (x: builtins.elem x topo) directLib.${d});
        description = "vuna library ${nameOf.${d}} (package state for plugin builds)";
        inherit
          srcFor
          pkgPathOf
          installBuiltinArtifacts
          compiler
          ;
      };
    }) topo
  );

  # 一个包的构建只需直接依赖的库 store（每份 store 已含自己的闭包）。
  libStoresFor =
    dir: map (x: libPkgs.${x}) (builtins.filter (x: builtins.elem x topo) graph.direct.${dir});
in
{
  inherit
    libPkgs
    libStoresFor
    ;

  # 按访问顺序（拓扑序，依赖在前）排好的库 store 列表，供预热聚合使用。
  list = map (d: libPkgs.${d}) topo;

  stores = builtins.listToAttrs (
    map (d: {
      name = libAttrOf d;
      value = libPkgs.${d};
    }) topo
  );
}

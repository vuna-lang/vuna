# 库包派生：每个 workspace 成员一份包状态（接口 / 模块顺序 / 包身份）。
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
  inherit (artifacts) installVersionModule;
  inherit (graph)
    closure
    directLib
    nameOf
    topo
    ;

  compiler = anchor.pkg;

  libPkgs = builtins.listToAttrs (
    map (d: {
      name = d;
      value = mkLib {
        name = "vuna-store-${d}-${version}";
        pkg = nameOf.${d};
        dir = d;
        deps = closure.${d};
        stores = map (x: libPkgs.${x}) (builtins.filter (x: builtins.elem x topo) directLib.${d});
        description = "vuna library ${nameOf.${d}} (package state)";
        inherit
          srcFor
          pkgPathOf
          installVersionModule
          compiler
          ;
      };
    }) topo
  );

  libStoresFor =
    dir: map (x: libPkgs.${x}) (builtins.filter (x: builtins.elem x topo) graph.direct.${dir});
in
{
  inherit libPkgs libStoresFor;

  list = map (d: libPkgs.${d}) topo;

  stores = builtins.listToAttrs (
    map (d: {
      name = d;
      value = libPkgs.${d};
    }) topo
  );
}

# 插件派生：集合与顺序由 `plugin-policy.nix` 决定，这里只描述「怎么编一个插件」。
#
# 每个插件一个派生、互不依赖（依赖的是库包 store），安装成 `$out/bin/<manifest 包名>`。
{
  lib,
  buildInfo,
  builders,
  source,
  artifacts,
  graph,
  libs,
  anchor,
  policy,
}:
let
  inherit (builders) mkPlugin;
  inherit (buildInfo) version;
  inherit (source)
    srcFor
    pkgPathOf
    ;
  inherit (artifacts) installBuiltinArtifacts;
  inherit (graph)
    closure
    nameOf
    ;
  inherit (libs) libStoresFor;

  compiler = anchor.pkg;

  # 派生的 description 是 `nix search` / `nix flake show` 的展示文案。
  descriptionOf = {
    cli = "vuna CLI entry (plugin discovery + routing)";
    toolchain = "vuna product toolchain plugin";
    fmt = "vuna fmt plugin";
    lint = "vuna lint plugin";
    cost = "vuna cost analysis plugin";
    lsp = "vuna LSP plugin";
    repl = "vuna REPL plugin";
    test = "vuna test plugin";
    target-wasm = "vuna wasm backend plugin";
    dev = "vuna repository-only dev plugin";
    release = "vuna release version + gate checker";
  };

  byDir = builtins.listToAttrs (
    map (dir: {
      name = dir;
      value = mkPlugin {
        name = "vuna-${dir}-${version}";
        pkg = nameOf.${dir};
        deps = closure.${dir};
        stores = libStoresFor dir;
        description = descriptionOf.${dir};
        inherit
          dir
          srcFor
          pkgPathOf
          installBuiltinArtifacts
          compiler
          ;
      };
    }) policy.dirs
  );
in
{
  inherit byDir;

  # 对外属性名 `vuna-<dir>`。
  packages = lib.mapAttrs' (dir: drv: {
    name = "vuna-${dir}";
    value = drv;
  }) byDir;
}

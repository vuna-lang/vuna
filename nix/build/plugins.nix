# 插件派生：工具区里带 `app/Main.vuna` 的成员各编一个二进制。
#
# 每个插件一个派生、互不依赖（依赖的是库包 store），安装成 `$out/bin/<manifest 包名>`。
{
  lib,
  buildInfo,
  graph,
  builders,
  source,
  artifacts,
  libs,
  anchor,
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

  plugin =
    { dir, description }:
    mkPlugin {
      name = "vuna-${dir}-${version}";
      pkg = nameOf.${dir};
      deps = closure.${dir};
      stores = libStoresFor dir;
      inherit
        dir
        description
        srcFor
        pkgPathOf
        installBuiltinArtifacts
        compiler
        ;
    };
in
{
  packages = {
    vuna-cli = plugin {
      dir = "cli";
      description = "vuna CLI entry (plugin discovery + routing)";
    };

    vuna-toolchain = plugin {
      dir = "toolchain";
      description = "vuna product toolchain plugin";
    };

    vuna-fmt = plugin {
      dir = "fmt";
      description = "vuna fmt plugin";
    };

    vuna-lint = plugin {
      dir = "lint";
      description = "vuna lint plugin";
    };

    vuna-cost = plugin {
      dir = "cost";
      description = "vuna cost analysis plugin";
    };

    vuna-lsp = plugin {
      dir = "lsp";
      description = "vuna LSP plugin";
    };

    vuna-repl = plugin {
      dir = "repl";
      description = "vuna REPL plugin";
    };

    vuna-test = plugin {
      dir = "test";
      description = "vuna test plugin";
    };

    vuna-target-wasm = plugin {
      dir = "target-wasm";
      description = "vuna wasm backend plugin";
    };

    vuna-dev = plugin {
      dir = "dev";
      description = "vuna repository-only dev plugin";
    };

    vuna-release = plugin {
      dir = "release";
      description = "vuna release version + gate checker";
    };
  };
}

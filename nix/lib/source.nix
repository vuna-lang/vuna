# 源码输入：区域、包路径与每个派生的源码过滤。
#
# `srcRoot` 是 flake 的 git 源（`self.outPath`）。每个派生只拿「本包 + 传递依赖」的
# lib / app / vuna.toml，各自得到独立的 store 路径：改一个包只失效引用它的派生
# （改 wasm 后端不再连带 stage1 与其它插件）。
{
  lib,
  srcRoot,
  graph,
}:
let
  # 包目录的区域（`packages/<region>/<pkg>`）；`graph.nix` 校验成员的路径形状。
  regions = [
    "shared"
    "compiler"
    "tools"
  ];

  # 短目录名 → 仓库内路径（`packages/<region>/<pkg>`）。
  pkgPathOf = dir: "packages/${graph.regionOf.${dir}}/${dir}";

  # 去掉 store-path 字符串的 context：`builtins.path` 会把复制出来的子树作为依赖，
  # 原树不必再单独进 closure；带 context 的 store path 也不能用 `/. +` 拼接。
  srcRootStr = builtins.unsafeDiscardStringContext (toString srcRoot);

  srcFor =
    name: deps:
    builtins.path {
      name = "vuna-source-${name}";
      path = srcRootStr;
      filter =
        p: _type:
        let
          isRoot = toString p == srcRootStr;
          rel = lib.removePrefix (srcRootStr + "/") (toString p);
          segs = if isRoot then [ ] else lib.splitString "/" rel;
          n = builtins.length segs;
        in
        if n == 0 then
          true
        else if n == 1 then
          lib.elem (lib.head segs) [ "packages" ]
        else if lib.head segs != "packages" then
          false
        else if n == 2 then
          lib.elem (lib.elemAt segs 1) regions
        else if n == 3 then
          lib.elem (lib.elemAt segs 2) deps
        else if n == 4 then
          lib.elem (lib.elemAt segs 3) [
            "lib"
            "apps"
            "vuna.toml"
          ]
        else
          true;
    };

  # 单目录源码（base / wasm-host / 运行时安装的包源码）：从 git 源取子树，
  # 得到与整棵树无关的独立 store 路径。
  dirSrc =
    name: rel:
    builtins.path {
      inherit name;
      path = "${srcRootStr}/${rel}";
    };
in
{
  inherit
    regions
    pkgPathOf
    srcFor
    dirSrc
    ;

  # 生态包源码树（对外导出为 `.#src-vuna-base` / `.#src-vuna-obs`）：构建只取子树，与整棵树解耦。
  vunaBase = dirSrc "vuna-base-src" "packages/shared/base";
  vunaObs = dirSrc "vuna-obs-src" "packages/tools/obs";
  wasmHost = dirSrc "vuna-wasm-host-src" "wasm-host";

  # 随编译器分发的内建层源码（安装到 `lib/vuna/packages/prelude`）。
  vunaPrelude = dirSrc "vuna-prelude-src" "packages/shared/prelude";
}

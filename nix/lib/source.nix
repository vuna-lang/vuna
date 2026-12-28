# 源码输入：区域、包路径与每个派生的源码过滤。
#
# `srcRoot` 是 flake 的 git 源（`self.outPath`）。每个派生只拿「本包 + 传递依赖」的
# lib / app / vuna.toml 以及根 manifest（供 workspace override / 构建入口使用），各自得到
# 独立的 store 路径：改一个包只失效引用它的派生。
{
  lib,
  srcRoot,
  graph,
}:
let
  # 目录名 → 仓库内路径（`packages/<pkg>`）。
  pkgPathOf = dir: "packages/${dir}";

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
          lib.elem (lib.head segs) [
            "packages"
            "vuna.toml"
          ]
        else if lib.head segs != "packages" then
          false
        else if n == 2 then
          lib.elem (lib.elemAt segs 1) deps
        else if n == 3 then
          lib.elem (lib.elemAt segs 2) [
            "lib"
            "apps"
            "vuna.toml"
          ]
        else
          true;
    };

  # 单目录源码（base / obs / prelude）：从 git 源取子树，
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
    pkgPathOf
    srcFor
    dirSrc
    ;

  # 默认包源码树（对外导出为 `.#src-base` / `.#src-prelude` / `.#src-test`）：
  # 构建只取子树，与整棵树解耦。
  baseSrc = dirSrc "base-src" "packages/base";
  preludeSrc = dirSrc "prelude-src" "packages/prelude";
  testSrc = dirSrc "test-src" "packages/test";
}

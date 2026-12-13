# 从 vuna.toml 派生包图：成员、直接依赖、传递闭包、拓扑序、是否有入口。
#
# 语言侧的 manifest 解析在
# `packages/shared/vunac-frontend/lib/Vunac/Frontend/Manifest.vuna`；这里只读同一份 TOML，
# 供 `srcFor` 的源码过滤与派生图使用。依赖值支持三种写法：
#
#   vuna-base = "../base"
#   vuna-base = { path = "../base"; }
#   [dependencies.vuna-base]
#   path = "../base"
{
  root ? ../..,
}:
let
  inherit (builtins)
    attrNames
    concatStringsSep
    elem
    elemAt
    filter
    foldl'
    genList
    head
    isAttrs
    isString
    length
    listToAttrs
    map
    pathExists
    readFile
    split
    tail
    ;

  unique = foldl' (acc: x: if elem x acc then acc else acc ++ [ x ]) [ ];

  init = xs: genList (i: elemAt xs i) (length xs - 1);

  splitPath = p: filter isString (split "/" p);

  normalizePath =
    p:
    let
      go =
        acc: segs:
        if segs == [ ] then
          acc
        else
          let
            seg = head segs;
            rest = tail segs;
          in
          if seg == "" || seg == "." then
            go acc rest
          else if seg == ".." then
            if acc == [ ] then throw "nix/build/graph.nix: 路径越出仓库根：${p}" else go (init acc) rest
          else
            go (acc ++ [ seg ]) rest;
    in
    concatStringsSep "/" (go [ ] (splitPath p));

  # 成员与依赖都必须是 `packages/<region>/<dir>`；region ∈ shared / compiler / tools。
  regions = [
    "shared"
    "compiler"
    "tools"
  ];

  # 路径 → `{ region, dir }`。
  entryOfPath =
    p:
    let
      parts = splitPath (normalizePath p);
    in
    if length parts == 3 && head parts == "packages" && elem (elemAt parts 1) regions then
      {
        region = elemAt parts 1;
        dir = elemAt parts 2;
      }
    else
      throw "nix/build/graph.nix: 成员 / 依赖路径必须是 packages/<shared|compiler|tools>/<dir>：${p}";

  dirOfPath = p: (entryOfPath p).dir;

  rootManifest = builtins.fromTOML (readFile (root + "/vuna.toml"));
  members = rootManifest.workspace.members;
  dirs = map dirOfPath members;

  regionOf = listToAttrs (
    map (p: {
      name = (entryOfPath p).dir;
      value = (entryOfPath p).region;
    }) members
  );

  dupCheck =
    if length (unique dirs) == length dirs then
      true
    else
      throw "nix/build/graph.nix: 包目录名在不同区域重名：${concatStringsSep ", " dirs}";

  manifests = listToAttrs (
    map (dir: {
      name = dir;
      value = builtins.fromTOML (readFile (root + "/packages/${regionOf.${dir}}/${dir}/vuna.toml"));
    }) dirs
  );

  nameOf = builtins.mapAttrs (_: m: m.package.name) manifests;

  dirOfName = listToAttrs (
    map (dir: {
      name = nameOf.${dir};
      value = dir;
    }) dirs
  );

  depPathOf =
    dir: spec:
    if isString spec then
      spec
    else if isAttrs spec && spec ? path then
      spec.path
    else
      throw "nix/build/graph.nix: ${dir} 的依赖值既不是路径字符串也没有 path 字段";

  # 某一节的依赖（`dependencies` / `app-dependencies`）。
  depsOfSection =
    section: dir:
    let
      deps = manifests.${dir}.${section} or { };
    in
    map (
      alias:
      let
        target = dirOfPath "packages/${regionOf.${dir}}/${dir}/${depPathOf dir deps.${alias}}";
      in
      if nameOf.${target} != alias then
        throw "nix/build/graph.nix: ${dir} 的依赖别名 ${alias} 指向 ${target}（包名 ${nameOf.${target}}）"
      else
        target
    ) (attrNames deps);

  depsOf = dir: (depsOfSection "dependencies" dir) ++ (depsOfSection "app-dependencies" dir);

  # 依赖优先的 DFS：`visiting` 是当前路径（环检测），`acc` 是已访问集合（保序）。
  visit =
    visiting: acc: d:
    if elem d visiting then
      throw "nix/build/graph.nix: 依赖成环：${concatStringsSep " -> " (visiting ++ [ d ])}"
    else
      let
        acc' = foldl' (acc': dep: visit (visiting ++ [ d ]) acc' dep) acc (depsOf d);
      in
      if elem d acc' then acc' else acc' ++ [ d ];

  direct = listToAttrs (
    map (dir: {
      name = dir;
      value = depsOf dir;
    }) dirs
  );

  # 只含 `[dependencies]`：库 store 的输入（lib 不会 import app-dependencies）。
  directLib = listToAttrs (
    map (dir: {
      name = dir;
      value = depsOfSection "dependencies" dir;
    }) dirs
  );

  # 传递闭包（含自身），依赖在前。
  closureOf = dir: unique (visit [ ] [ ] dir);

  closure = listToAttrs (
    map (dir: {
      name = dir;
      value = closureOf dir;
    }) dirs
  );

  topo = foldl' (acc: dir: visit [ ] acc dir) [ ] dirs;

  hasApp = listToAttrs (
    map (dir: {
      name = dir;
      value = pathExists (root + "/packages/${regionOf.${dir}}/${dir}/app/Main.vuna");
    }) dirs
  );
in
assert dupCheck;
{
  inherit
    closure
    direct
    directLib
    dirOfName
    dirs
    hasApp
    nameOf
    regionOf
    topo
    ;
}

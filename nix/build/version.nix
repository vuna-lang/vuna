# 版本口径：仓库根 `vuna.toml` 的 `[workspace] version` 是唯一真源（值为最近一次已发布的
# 版本）。
#
# 三种构建共用同一份版本号，只靠后缀区分：
#   release  <version>+h<源摘要>
#   nightly  <version>.nightly.<北京日期>+h<源摘要>
#   local    <version>.local.<北京日期>+h<源摘要>[.dirty]
#
# build kind / 日期由构建入口显式注入（`VUNA_BUILD_KIND` / `VUNA_BUILD_DATE`，需要
# `nix build --impure`）；裸 `nix build` 退回 local + 源树最后修改日期（UTC+8）。
#
# `h…` 是**影响产物的源码**的内容摘要（store 路径的 12 位 nix32 前缀，不是 commit hash）。
# 摘要只覆盖包源码（`lib/` / `app/` / 包 manifest）、构建图（`nix/build/`）与自举 TCB 断言
# （`nix/bootstrap/`）、flake 锁与 wasm 宿主；文档、测试、`CHANGELOG.md` / `TODO.md`、
# `checks/`、`scripts/` 与 `nix/` 下的其余文件（README、`tools/`）不参与——只改它们不应该
# 产生新的版本号。
{
  lib,
  srcRoot,
  lastModified ? 0,
  dirty ? false,
}:
let
  manifestLines = lib.splitString "\n" (builtins.readFile ../../vuna.toml);

  versionOfLine =
    line:
    let
      matched = builtins.match ''version *= *"([^"]+)".*'' (lib.trim line);
    in
    if matched == null then null else builtins.head matched;

  version =
    let
      found = lib.findFirst (line: versionOfLine line != null) null manifestLines;
    in
    if found == null then throw "vuna.toml 缺少 [workspace] version" else versionOfLine found;

  envOr =
    name: fallback:
    let
      value = builtins.getEnv name;
    in
    if value == "" then fallback else value;

  kind = envOr "VUNA_BUILD_KIND" "local";

  pad2 = n: if n < 10 then "0" + toString n else toString n;

  # epoch 秒 → 北京日期（UTC+8）：civil_from_days。
  dateOf =
    epoch:
    let
      days = builtins.div (epoch + 28800) 86400;
      z = days + 719468;
      era = builtins.div z 146097;
      doe = z - era * 146097;
      yoe = builtins.div (
        doe - builtins.div doe 1460 + builtins.div doe 36524 - builtins.div doe 146096
      ) 365;
      yearOfEra = yoe + era * 400;
      doy = doe - (365 * yoe + builtins.div yoe 4 - builtins.div yoe 100);
      mp = builtins.div (5 * doy + 2) 153;
      day = doy - builtins.div (153 * mp + 2) 5 + 1;
      month = mp + (if mp < 10 then 3 else -9);
      year = yearOfEra + (if month <= 2 then 1 else 0);
    in
    "${toString year}${pad2 month}${pad2 day}";

  date = envOr "VUNA_BUILD_DATE" (dateOf lastModified);

  srcRootStr = builtins.unsafeDiscardStringContext (toString srcRoot);

  # 只保留影响产物的路径（见文件头）。
  codeFilter =
    p: _type:
    let
      rel = lib.removePrefix (srcRootStr + "/") (toString p);
      segs = if rel == "" then [ ] else lib.splitString "/" rel;
      n = builtins.length segs;
      top = if n == 0 then "" else builtins.head segs;
    in
    if n == 0 then
      true
    else if n == 1 then
      lib.elem top [
        "nix"
        "wasm-host"
        "flake.nix"
        "flake.lock"
      ]
    else if top == "nix" then
      # 只算构建图与 TCB 断言；`nix/README.md`、`nix/tools/*.sh` 只服务本地开发，
      # 不影响任何产物。
      n >= 2
      && lib.elem (builtins.elemAt segs 1) [
        "build"
        "bootstrap"
      ]
    else if top == "wasm-host" then
      true
    else if top != "packages" then
      false
    else if n <= 3 then
      true
    else if n == 4 then
      lib.elem (builtins.elemAt segs 3) [
        "lib"
        "app"
        "vuna.toml"
      ]
    else
      lib.elem (builtins.elemAt segs 3) [
        "lib"
        "app"
      ];

  codeSrc = builtins.path {
    name = "vuna-code";
    path = srcRootStr;
    filter = codeFilter;
  };

  digest = builtins.substring 0 12 (builtins.head (lib.splitString "-" (baseNameOf codeSrc)));

  # 发布 / 预检工具可能在脏工作树上跑，但产物身份只该由源码内容决定；
  # `VUNA_BUILD_DIRTY=0` 只给这类工具用。release / nightly 构建不允许覆盖。
  dirtyOverride = builtins.getEnv "VUNA_BUILD_DIRTY";
  dirty' =
    if dirtyOverride == "0" then
      false
    else if dirtyOverride == "1" then
      true
    else
      dirty;
in
if
  !(builtins.elem kind [
    "release"
    "nightly"
    "local"
  ])
then
  throw "VUNA_BUILD_KIND 只能是 release / nightly / local（当前：${kind}）"
else if kind != "local" && dirty' then
  throw "${kind} 构建不接受 dirty 源树：先提交或清理工作区"
else
  let
    suffix = if kind == "release" then "" else ".${kind}.${date}";
    full = "${version}${suffix}+h${digest}" + (if dirty' then ".dirty" else "");
  in
  {
    inherit
      version
      kind
      date
      full
      ;
    dirty = dirty';
    sourceHash = "h${digest}";

    # 构建期生成的 `Vunac.Base.Version`：只带发布序列上的 `VERSION`。
    #
    # 完整版本串（`.local.<日期>+h<摘要>`）写进产物旁的 `build-version` 文件，
    # 不编译进模块：模块内容一变，所有库派生都会失效，跨 PR 的缓存会全部落空。
    module = ''
      -- | 构建期生成的版本号：仓库根 `vuna.toml` 的 `[workspace] version`。
      module Vunac.Base.Version where

      import Base

      -- | 发布序列上的版本号；完整构建串见二进制旁的 `build-version`。
      export vunaVersion : String
      vunaVersion = "${version}"
    '';
  }

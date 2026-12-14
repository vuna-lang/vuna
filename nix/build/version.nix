# 版本口径：仓库根的 `VERSION` 是唯一真源（值为最近一次已发布的版本）。
#
# 三种构建共用同一份版本号，只靠后缀区分：
#   release  <version>+h<源摘要>
#   nightly  <version>.nightly.<北京日期>+h<源摘要>
#   local    <version>.local.<北京日期>+h<源摘要>[.dirty]
#
# build kind / 日期由构建入口显式注入（`VUNA_BUILD_KIND` / `VUNA_BUILD_DATE`，需要
# `nix build --impure`）；裸 `nix build` 退回 local + 源树最后修改日期（UTC+8）。
# `h…` 是源树内容摘要（flake 源 store 路径的 12 位 nix32 前缀），不是 commit hash。
{
  lib,
  srcRoot,
  lastModified ? 0,
  dirty ? false,
}:
let
  version = lib.removeSuffix "\n" (builtins.readFile ../../VERSION);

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
  # seed rotation 从「正在改的工作树」生成产物，但 seed 记录的是源码内容身份而不是
  # 工作树状态；`VUNA_BUILD_DIRTY=0` 只给它用。release / nightly 构建不允许覆盖。
  dirtyOverride = builtins.getEnv "VUNA_BUILD_DIRTY";
  dirty' =
    if dirtyOverride == "0" then
      false
    else if dirtyOverride == "1" then
      true
    else
      dirty;
  digest = builtins.substring 0 12 (builtins.head (lib.splitString "-" (baseNameOf srcRoot)));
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

    # 构建期生成的 `Vunac.Base.Version`：构建时覆盖源码树里的同名模块，
    # 仓库里提交的那一份只是没有 nix 时的占位。
    module = ''
      -- | 构建期生成的版本信息（`VERSION` + 构建入口注入的 build kind / 日期 / 源摘要）。
      module Vunac.Base.Version where

      import Base

      -- | 完整版本号：release 无后缀，nightly / local 带 `.kind.date`，全部带 `+h<源摘要>`。
      export vunaVersion : String
      vunaVersion = "${full}"

      -- | 构建类别：`release` / `nightly` / `local`。
      export vunaBuildKind : String
      vunaBuildKind = "${kind}"

      -- | 北京日期（`YYYYMMDD`）。
      export vunaBuildDate : String
      vunaBuildDate = "${date}"

      -- | 源树内容摘要（不是 commit hash）。
      export vunaSourceHash : String
      vunaSourceHash = "h${digest}"

      -- | 源树是否有未提交改动（只有 local 构建可能为 `True`）。
      export vunaIsDirty : Bool
      vunaIsDirty = ${if dirty' then "True" else "False"}
    '';
  }

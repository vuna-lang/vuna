# 版本口径：仓库根 `vuna.toml` 的 `[workspace] version` 是唯一真源（值为最近一次已发布的
# 版本）。
#
# 两种构建共用同一份版本号，只靠后缀区分：
#   release  <version>
#   local    <version>.local.<北京日期>T<北京时间>[.dirty]
#
# build kind / 时刻由构建入口显式注入（`VUNA_BUILD_KIND` / `VUNA_BUILD_DATE`，需要
# `nix build --impure`）；裸 `nix build` 退回 local + 源树最后修改时刻（UTC+8）。时刻取源树
# （提交）的时间，不取构建时的墙钟：同一份源码必须得到同一个版本串。
#
# 版本串不带源码摘要：产物的真实身份是派生哈希、`build-id`（编译器闭包）与 git 提交；
# 跨 workflow 的「同一棵树」由 git tree sha 判定（`.github/workflows/`），不在 Nix 里重复
# 维护第二套「哪些文件影响产物」的投影。
{
  lastModified ? 0,
  dirty ? false,
}:
let
  version =
    let
      manifest = builtins.fromTOML (builtins.readFile ../../vuna.toml);
    in
    manifest.workspace.version or (throw "vuna.toml 缺少 [workspace] version");

  envOr =
    name: fallback:
    let
      value = builtins.getEnv name;
    in
    if value == "" then fallback else value;

  kind = envOr "VUNA_BUILD_KIND" "local";

  pad2 = n: if n < 10 then "0" + toString n else toString n;

  # epoch 秒 → 北京时间（UTC+8）的 `YYYYMMDDTHHMMSS`：civil_from_days + 当日秒数。
  stampOf =
    epoch:
    let
      secs = epoch + 28800;
      days = builtins.div secs 86400;
      tod = secs - days * 86400;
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
      hour = builtins.div tod 3600;
      minute = builtins.div (tod - hour * 3600) 60;
      second = tod - hour * 3600 - minute * 60;
    in
    "${toString year}${pad2 month}${pad2 day}T${pad2 hour}${pad2 minute}${pad2 second}";

  stamp = envOr "VUNA_BUILD_DATE" (stampOf lastModified);
in
if
  !(builtins.elem kind [
    "release"
    "local"
  ])
then
  throw "VUNA_BUILD_KIND 只能是 release / local（当前：${kind}）"
else if kind != "local" && dirty then
  throw "${kind} 构建不接受 dirty 源树：先提交或清理工作区"
else
  let
    suffix = if kind == "release" then "" else ".${kind}.${stamp}";
    full = "${version}${suffix}" + (if dirty then ".dirty" else "");
  in
  {
    inherit
      version
      full
      ;

    # 构建期生成的 `Vunac.Base.Version`：只带发布序列上的 `VERSION`。
    #
    # 完整版本串（`.local.<日期>T<时刻>`）写进产物旁的 `build-version` 文件，不编译进模块：
    # 模块内容一变，所有库派生都会失效，跨 PR 的缓存会全部落空。
    module = ''
      -- | 构建期生成的版本号：仓库根 `vuna.toml` 的 `[workspace] version`。
      module Vunac.Base.Version where

      import Base

      -- | 发布序列上的版本号；完整构建串见二进制旁的 `build-version`。
      export vunaVersion : String
      vunaVersion = "${version}"
    '';
  }

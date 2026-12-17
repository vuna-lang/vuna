# 面向最终用户的完整捆绑包：入口 + 工具链 + 编译器 + 后端插件 + prelude / base / obs / wasm-host。
#
# 装哪些插件由 `plugin-policy.nix` 的 `bundle` 字段决定；nix 生态与自动化不依赖它
# （用 `VUNA_EXEC_PATH` 组合 CLI 与插件目录），只在用户安装 / 手工跑产品时使用。
#
# 布局是 vuna home（`nix/lib/home.nix`）：`bin/vuna` 是唯一 PATH 入口，插件与编译器在
# `libexec/vuna/`，包源码与身份文件在 `lib/vuna/`。
{
  pkgs,
  lib,
  home,
  buildInfo,
  graph,
  plugins,
  policy,
  source,
  anchor,
}:
let
  inherit (buildInfo) version;
  inherit (source)
    vunaBase
    vunaObs
    wasmHost
    vunaPrelude
    ;
  inherit (graph) nameOf;

  bundleDirs = policy.select "bundle" true;

  # 必须**拷贝**而不是符号链接：入口用可执行文件自身位置（/proc/self/exe）定位
  # `<exeDir>` 做插件发现，链接会让 exeDir 指回插件派生的 bin（那里只有它自己）。
  installPlugin =
    dir:
    let
      name = nameOf.${dir};
      dest = if dir == "cli" then "$out/bin/${name}" else "$out/libexec/vuna/${name}";
    in
    ''
      mkdir -p "$(dirname ${dest})"
      cp ${plugins.byDir.${dir}}/bin/${name} ${dest}
    '';
in
{
  packages.vuna =
    pkgs.runCommand "vuna-${version}"
      {
        meta = {
          description = "vuna CLI (plugins + bootstrap compiler)";
          mainProgram = "vuna";
          license = lib.licenses.mit;
        };
      }
      ''
        mkdir -p "$out/bin" "$out/libexec/vuna"
        ${lib.concatMapStrings installPlugin bundleDirs}
        cp ${anchor.pkg}/bin/vunac "$out/libexec/vuna/vunac"
        ${home.copyLibVuna "${anchor.pkg}"}
        ${home.installData {
          base = vunaBase;
          prelude = vunaPrelude;
          wasmHost = wasmHost;
        }}
        ${home.copyIdentity "${anchor.pkg}" "cache-tag"}
        # 兼容窗口：上一版锚点编译器按旧布局找 base / wasm-host（相对链接，解包后仍有效）。
        # BOOTSTRAP-TODO(0.1.0-alpha.9): 锚点前进到本布局后删掉这两条链接。
        ln -s lib/vuna/packages/base "$out/base"
        ln -s lib/vuna/wasm-host "$out/wasm-host"
        # 应用面观测库是生态包：随产品安装源码，用户显式写路径依赖后使用。
        cp -r ${vunaObs} "$out/lib/vuna/obs"
        # 完整构建串落在 home 根：`vuna --version` / `vunac --version` 读它（见
        # `Vunac.Base.Version.buildVersionEff`）。
        printf '%s\n' "${buildInfo.full}" > "$out/lib/vuna/build-version"
      '';
}

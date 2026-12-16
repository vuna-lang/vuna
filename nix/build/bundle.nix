# 面向最终用户的完整捆绑包：入口 + 工具链 + 编译器 + 后端插件 + base / obs / wasm-host。
#
# 装哪些插件由 `plugin-policy.nix` 的 `bundle` 字段决定；nix 生态与自动化不依赖它
# （用 `VUNA_EXEC_PATH` 组合 CLI 与插件目录），只在用户安装 / 手工跑产品时使用。
{
  pkgs,
  lib,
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
    ;
  inherit (graph) nameOf;

  bundleDirs = policy.select "bundle" true;

  # 必须**拷贝**而不是符号链接：入口用可执行文件自身位置（/proc/self/exe）定位
  # `<exeDir>` 做插件发现，链接会让 exeDir 指回插件派生的 bin（那里只有它自己）。
  installPlugins = lib.concatMapStrings (dir: ''
    cp ${plugins.byDir.${dir}}/bin/${nameOf.${dir}} "$out/bin/${nameOf.${dir}}"
  '') bundleDirs;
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
        mkdir -p "$out/bin" "$out/share/vuna"
        ${installPlugins}
        cp ${anchor.pkg}/bin/vunac "$out/bin/vunac"
        cp ${anchor.pkg}/cache-tag "$out/cache-tag"
        cp -r ${vunaBase} "$out/base"
        # 应用面观测库是生态包：随产品安装源码，用户显式写路径依赖后使用。
        cp -r ${vunaObs} "$out/obs"
        # `vuna run --target wasm` 的执行宿主（Node/V8，`Vuna.Toolchain.Run.wasmRunner` 按此布局查找）。
        cp -r ${wasmHost} "$out/share/vuna/wasm-host"
        if [ -f ${anchor.pkg}/build-id ]; then cp ${anchor.pkg}/build-id "$out/build-id"; fi
        # 完整构建串落在产物根：`vuna --version` / `vunac --version` 读它（见
        # `Vunac.Base.Version.buildVersionEff`）。
        printf '%s\n' "${buildInfo.full}" > "$out/build-version"
      '';
}

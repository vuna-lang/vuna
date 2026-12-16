# 面向最终用户的完整捆绑包：入口 + 工具链 + 编译器 + 后端插件 + base / obs / wasm-host。
#
# nix 生态与自动化不依赖它（用 `VUNA_EXEC_PATH` 组合 CLI 与插件目录），只在用户安装 /
# 手工跑产品时使用。
{
  pkgs,
  lib,
  buildInfo,
  plugins,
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
  p = plugins.packages;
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
        cp ${p.vuna-cli}/bin/vuna "$out/bin/vuna"
        cp ${p.vuna-toolchain}/bin/vuna-toolchain "$out/bin/vuna-toolchain"
        cp ${p.vuna-fmt}/bin/vuna-fmt "$out/bin/vuna-fmt"
        cp ${p.vuna-lint}/bin/vuna-lint "$out/bin/vuna-lint"
        cp ${p.vuna-cost}/bin/vuna-cost "$out/bin/vuna-cost"
        cp ${p.vuna-lsp}/bin/vuna-lsp "$out/bin/vuna-lsp"
        cp ${p.vuna-repl}/bin/vuna-repl "$out/bin/vuna-repl"
        cp ${p.vuna-test}/bin/vuna-test "$out/bin/vuna-test"
        cp ${p.vuna-target-wasm}/bin/vuna-target-wasm "$out/bin/vuna-target-wasm"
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

# vuna home 布局：数据固定在 `lib/vuna/`，二进制在 `bin/` 或 `libexec/vuna/`。
#
# 每个输出（bundle、stage 编译器、anchor 解包）都装同一份 `lib/vuna/`：
#
#   lib/vuna/layout                       # 布局标记
#   lib/vuna/packages/{base,test}/        # 随编译器分发的默认包源码
#   lib/vuna/default-packages.toml        # 默认包角色到包目录的映射
#   lib/vuna/runtime/                     # vn_rt.c / vn_rt.h 等运行时源码
#   lib/vuna/build-version
#
{ lib }:
let
  marker = "layout = 1";
  opt = cond: text: if cond then text else "";
in
{
  layoutVersion = 1;

  copyIdentity = src: name: ''
    mkdir -p "$out/lib/vuna"
    printf 'layout = 1\n' > "$out/lib/vuna/layout"
    if [ -f "${src}/lib/vuna/${name}" ]; then
      cp "${src}/lib/vuna/${name}" "$out/lib/vuna/${name}"
    fi
  '';

  copyLibVuna = src: ''
    if [ -d "${src}/lib/vuna" ]; then
      mkdir -p "$out/lib/vuna"
      cp -r "${src}/lib/vuna/." "$out/lib/vuna/"
      chmod -R u+w "$out/lib/vuna"
    fi
  '';

  installData =
    {
      base ? null,
      test ? null,
      runtime ? null,
      buildVersion ? null,
    }:
    ''
      mkdir -p "$out/lib/vuna/packages"
      printf '%s\n' ${lib.escapeShellArg marker} > "$out/lib/vuna/layout"
      ${opt (base != null) ''
        mkdir -p "$out/lib/vuna/packages/base"
        cp -r ${base}/. "$out/lib/vuna/packages/base/"
      ''}
      ${opt (test != null) ''
        mkdir -p "$out/lib/vuna/packages/test"
        cp -r ${test}/. "$out/lib/vuna/packages/test/"
      ''}
      ${opt (runtime != null) ''
        mkdir -p "$out/lib/vuna/runtime"
        cp -r ${runtime}/. "$out/lib/vuna/runtime/"
      ''}
      ${opt (base != null && test != null) ''
        printf '%s\n' '# vuna home 默认包清单：默认包角色到安装目录内包目录的映射。' > "$out/lib/vuna/default-packages.toml"
        printf '%s\n' '[packages]' >> "$out/lib/vuna/default-packages.toml"
        printf '%s\n' 'base = "lib/vuna/packages/base"' >> "$out/lib/vuna/default-packages.toml"
        printf '%s\n' 'test = "lib/vuna/packages/test"' >> "$out/lib/vuna/default-packages.toml"
      ''}
      ${opt (buildVersion != null) ''
        printf '%s\n' ${lib.escapeShellArg buildVersion} > "$out/lib/vuna/build-version"
      ''}
    '';
}

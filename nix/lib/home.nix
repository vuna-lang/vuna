# vuna home 布局：数据固定在 `lib/vuna/`，二进制在 `bin/` 或 `libexec/vuna/`。
#
# 每个输出（bundle、stage 编译器、anchor 解包）都装同一份 `lib/vuna/`：
#
#   lib/vuna/layout                     # 布局标记与版本（编译器的 home 搜索锚点）
#   lib/vuna/packages/{prelude,base,test}/ # 随编译器分发的默认库源码
#   lib/vuna/default-packages.toml      # 三个默认包角色到包目录的映射
#   lib/vuna/{build-id,cache-tag,build-version}
#
# 这里只提供「怎么装数据」，不描述具体产物；调用方负责 `mkdir -p "$out"`。
{ lib }:
let
  marker = "layout = 1";

  opt = cond: text: if cond then text else "";

  copyIdentity = src: name: ''
    mkdir -p "$out/lib/vuna"
    printf 'layout = 1\n' > "$out/lib/vuna/layout"
    if [ -f "${src}/lib/vuna/${name}" ]; then
      cp "${src}/lib/vuna/${name}" "$out/lib/vuna/${name}"
    fi
  '';

  # 整个 `lib/vuna/`（数据 + 身份）从同源产物复制；用于包装派生与 stage 链。
  copyLibVuna = src: ''
    if [ -d "${src}/lib/vuna" ]; then
      mkdir -p "$out/lib/vuna"
      cp -r "${src}/lib/vuna/." "$out/lib/vuna/"
      chmod -R u+w "$out/lib/vuna"
    fi
  '';
in
{
  inherit
    copyIdentity
    copyLibVuna
    ;

  layoutVersion = 1;

  installData =
    {
      prelude ? null,
      base ? null,
      test ? null,
      buildId ? null,
      cacheTag ? null,
      buildVersion ? null,
    }:
    ''
      mkdir -p "$out/lib/vuna/packages"
      printf '%s\n' ${lib.escapeShellArg marker} > "$out/lib/vuna/layout"
      ${opt (prelude != null) ''
        mkdir -p "$out/lib/vuna/packages/prelude"
        cp -r ${prelude}/. "$out/lib/vuna/packages/prelude/"
      ''}
      ${opt (base != null) ''
        mkdir -p "$out/lib/vuna/packages/base"
        cp -r ${base}/. "$out/lib/vuna/packages/base/"
      ''}
      ${opt (test != null) ''
        mkdir -p "$out/lib/vuna/packages/test"
        cp -r ${test}/. "$out/lib/vuna/packages/test/"
      ''}
      ${opt (prelude != null && base != null && test != null) ''
        printf '%s\n' '# vuna home 默认包清单：三个默认角色到安装目录内包目录的映射。' > "$out/lib/vuna/default-packages.toml"
        printf '%s\n' '[packages]' >> "$out/lib/vuna/default-packages.toml"
        printf '%s\n' 'prelude = "lib/vuna/packages/prelude"' >> "$out/lib/vuna/default-packages.toml"
        printf '%s\n' 'base = "lib/vuna/packages/base"' >> "$out/lib/vuna/default-packages.toml"
        printf '%s\n' 'test = "lib/vuna/packages/test"' >> "$out/lib/vuna/default-packages.toml"
      ''}
      ${opt (buildId != null) ''cp ${buildId} "$out/lib/vuna/build-id"''}
      ${opt (cacheTag != null) ''cp ${cacheTag} "$out/lib/vuna/cache-tag"''}
      ${opt (buildVersion != null) ''
        printf '%s\n' ${lib.escapeShellArg buildVersion} > "$out/lib/vuna/build-version"
      ''}
    '';
}

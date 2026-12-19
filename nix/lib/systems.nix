# 构建图公共部分：支持的系统、按系统取 pkgs 与外部工具集。
# 这里只放纯函数 / 常量，不放任何派生。
{ nixpkgs }:
let
  # 自举锚点只有 x86_64-linux 发布产物，且构建期要执行它（编译器 / 插件派生都靠锚点编），
  # 所以这里只声明能真正构建的系统；锚点出多架构产物后再加。
  systems = [ "x86_64-linux" ];

  # native 工具链：编译器与程序的产物都只经 cc 汇编链接。
  nativeTools = pkgs: [
    pkgs.stdenv.cc
    pkgs.binutils
  ];

  # CI e2e 与本地 devShell 的 PATH：native 的 cc/as/ld、Node（vscode 脚本）加上
  # 脚本用到的 git/jq，以及 workflow / shell 脚本的静态检查工具。
  devTools =
    pkgs:
    nativeTools pkgs
    ++ [
      pkgs.util-linux
      # 105c 的进程组断言用 `ps -o pgid=` 读自己的 pgid（e2e 沙箱必须能解析到 ps）。
      pkgs.procps
      pkgs.git
      pkgs.jq
      pkgs.actionlint
      pkgs.shellcheck
      pkgs.nodejs
      # 发布物是 tar.zst：release 的打包/校验与 perf-baseline 的解包都要 zstd。
      pkgs.zstd
      # alpha.0-2 的历史基线用当时的 bench 脚本，programs 需要手写 OCaml 对照的 ocamlopt。
      pkgs.ocaml
    ];
in
{
  inherit
    systems
    nativeTools
    devTools
    ;

  pkgsFor = system: nixpkgs.legacyPackages.${system};
}

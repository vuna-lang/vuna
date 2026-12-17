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

  # wasm 目标的外部工具：`wasm-tools parse` 汇编 WAT，`wasm-opt`（binaryen）对 `.wasm`
  # 做指令级优化；`.wasm` 由 Node/V8 宿主执行（`wasm-host/run.mjs`，nodejs 在 e2eTools
  # 里）。两者都是**构建期/测试期工具**，不进编译器闭包（与 native 侧的 cc 同构）。
  wasmTools = pkgs: [
    pkgs.wasm-tools
    pkgs.binaryen
  ];

  # CI e2e / 本地 `.#check` 的 PATH：两个后端的外部工具
  # （native 的 cc/as/ld、wasm 的 wasm-tools / Node）加上脚本用到的 git/jq，
  # 以及 workflow / shell 脚本的静态检查工具（`vuna-workflow-lint`）。
  # devShell 与 checks 共用这一份，避免「本地能跑、CI 缺工具」。
  e2eTools =
    pkgs:
    nativeTools pkgs
    ++ wasmTools pkgs
    ++ [
      pkgs.util-linux
      # 105c 的进程组断言用 `ps -o pgid=` 读自己的 pgid（e2e 沙箱必须能解析到 ps）。
      pkgs.procps
      pkgs.git
      pkgs.jq
      pkgs.actionlint
      pkgs.shellcheck
      # wasm 产物的执行宿主（`wasm-host/run.mjs`）用 Node。
      pkgs.nodejs
    ];
in
{
  inherit
    systems
    nativeTools
    wasmTools
    e2eTools
    ;

  pkgsFor = system: nixpkgs.legacyPackages.${system};
}

# 派生形状的构造函数：只描述「怎么构建」，不出现具体包与源码输入。
{
  pkgs,
  lib,
  home,
  # 项目资源预算的环境导出（`nix/lib/budgets.nix` 的 env）：库包派生里的编译器调用同样受限。
  budgetEnv ? "",
}:
let
  stripBins = ''
    for f in "$out"/bin/*; do
      if [ -f "$f" ]; then
        chmod u+w "$f"
        ${pkgs.binutils}/bin/strip "$f"
      fi
    done
  '';

  mkStage =
    {
      name,
      description,
      mainProgram,
      build,
      strip ? true,
      # 阶段构建额外的构建期依赖（自举链用它注入 GNU time 采样构建耗时）。
      nativeBuildInputs ? [ ],
    }:
    pkgs.runCommand name {
      nativeBuildInputs = [
        pkgs.stdenv.cc
        pkgs.binutils
      ]
      ++ nativeBuildInputs;
      meta = {
        inherit description mainProgram;
        license = lib.licenses.mit;
      };
    } (build + (if strip then stripBins else ""));
in
{
  inherit stripBins;
  inherit mkStage;
}

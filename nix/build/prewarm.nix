# CI 前置 build job 的预热集合：同一棵树的工具链只建一次，其余 job 从 Cachix 取。
#
# 只含 CI job 实际消费的包；native 编译器由定时 / 手动的 `native` job 单独推，
# 面向用户的产品捆绑包 `vuna` 不进预热。
#
# compiler 组：编译器 + 跨区仓库检查（fmt / lint / doc / obs / 测试引擎）与后端；
# tools 组再加产品入口与 cost / lsp / repl（工具面 + 产品面测试）。分组由
# `plugin-policy.nix` 的 `prewarm` 字段决定。
{
  buildInfo,
  builders,
  plugins,
  policy,
  libs,
  artifacts,
  anchor,
}:
let
  inherit (builders) mkPrewarm;
  inherit (buildInfo) version;

  # 预热集合里的库包 store：插件构建读它、但产物不引用它，所以只有显式列出才会进
  # 二进制缓存（`cachix push` 推的是产物的引用闭包）。漏掉时聚合产物一 miss，
  # 未改动的库包也要从源码重编。
  prewarmLibStores = libs.list;

  # `src-vuna-builtin-artifact` / `src-vuna-core-state` / `src-vuna-native-ir` 是 check job 的调试入口，
  # 不预热就由每个 job 各自重编一次。
  #
  # `src-vuna-version-module` 与 core-state 占位模块同样只在 builder 脚本里被拷贝、产物不引用
  # 它们：不显式列出就不会进缓存，每个需要源码重建的 job 都要重做一次。
  prewarmCompilerDeps = [
    anchor.pkg
  ]
  ++ map (dir: plugins.byDir.${dir}) (policy.select "prewarm" "compiler")
  ++ [
    artifacts.packages.src-vuna-builtin-artifact
    artifacts.packages.src-vuna-core-state
    artifacts.packages.src-vuna-native-ir
    artifacts.packages.src-vuna-version-module
    artifacts.packages.core-state-stub
  ]
  ++ prewarmLibStores;

  prewarmToolsDeps = map (dir: plugins.byDir.${dir}) (policy.select "prewarm" "tools");
in
{
  packages = {
    prewarm-compiler = mkPrewarm "vuna-prewarm-compiler-${version}" prewarmCompilerDeps;
    prewarm-tools = mkPrewarm "vuna-prewarm-tools-${version}" (prewarmCompilerDeps ++ prewarmToolsDeps);
  };
}

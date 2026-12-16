# CI 前置 build job 的预热集合：同一棵树的工具链只建一次，其余 job 从 Cachix 取。
#
# 只含 CI job 实际消费的包；native 编译器由定时 / 手动的 `native` job 单独推，
# 面向用户的产品捆绑包 `vuna` 不进预热。
#
# compiler 组：编译器 + 跨区仓库检查（fmt / lint / doc / obs / 测试引擎）与后端；
# tools 组再加产品入口与 cost / lsp / repl（工具面 + 产品面测试）。
{
  buildInfo,
  builders,
  plugins,
  libs,
  artifacts,
  anchor,
}:
let
  inherit (builders) mkPrewarm;
  inherit (buildInfo) version;
  p = plugins.packages;

  # 预热集合里的库包 store：插件构建读它、但产物不引用它，所以只有显式列出才会进
  # 二进制缓存（`cachix push` 推的是产物的引用闭包）。漏掉时聚合产物一 miss，
  # 未改动的库包也要从源码重编。
  prewarmLibStores = libs.list;

  prewarmCompilerDeps = [
    anchor.pkg
    p.vuna-fmt
    p.vuna-lint
    p.vuna-toolchain
    p.vuna-test
    p.vuna-dev
    p.vuna-target-wasm
    # release-gate 是 `always` 的 fast 检查，跑在 `core` job 里；`vuna-release` 不在预热集合
    # 时就由每个 check job 各自重编一次。
    p.vuna-release
    # `devShells.check*` 的两个调试入口：每个 check job 都要用，不预热就各自重编一次。
    artifacts.packages.vuna-builtin-artifact
    artifacts.packages.vuna-core-state
    artifacts.packages.vuna-native-ir
  ]
  ++ prewarmLibStores;

  prewarmToolsDeps = [
    p.vuna-cli
    p.vuna-cost
    p.vuna-lsp
    p.vuna-repl
  ];
in
{
  packages = {
    prewarm-compiler = mkPrewarm "vuna-prewarm-compiler-${version}" prewarmCompilerDeps;
    prewarm-tools = mkPrewarm "vuna-prewarm-tools-${version}" (prewarmCompilerDeps ++ prewarmToolsDeps);
  };
}

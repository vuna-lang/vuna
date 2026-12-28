# 项目资源预算（仓库根 `budgets.toml`）的 Nix 视图。
#
# 派生里的编译器调用（自举链、native 构建、库包 store）从这一份数值导出
# `VUNA_NATIVE_MEM_LIMIT_BYTES` / `VUNA_NATIVE_INHERIT`，与 devShell / 门禁脚本（
# `scripts/ci/budgets.sh`）读的是同一个文件。
let
  raw = builtins.fromTOML (builtins.readFile ../../budgets.toml);
  memoryLimitMib = raw.memory."limit-mib";
in
{
  inherit memoryLimitMib;

  memoryLimitBytes = memoryLimitMib * 1024 * 1024;

  # 注入派生 build 脚本：每进程 GC 堆硬上限 + 子进程继承（并行成员 / 测试 worker）。
  env = ''
    export VUNA_NATIVE_MEM_LIMIT_BYTES=${toString (memoryLimitMib * 1024 * 1024)}
    export VUNA_NATIVE_INHERIT=1
  '';
}

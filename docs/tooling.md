# 工具链

- `vuna`：唯一入口（单二进制）。命令：
  - 编译器：`elab`（精化 / 检查，写接口缓存）/ `build`（复用精化缓存，lower + codegen +
    链接；`--emit-only` 只产后端文件与 `build.sh`）/ `version` / `help`
  - 测试：`test`
  - 命令与 flag 以 `vuna help` 与用法文本为准。
- 环境变量：编译器与 native 运行时的键只在 `Vunac.Common.EnvVar` 闭合登记，工具 / 测试协议键
  在各自工具层登记；新增变量不自动进入子进程继承面。
- 包：根 `vuna.toml` 声明 workspace；包内 manifest 声明 `[dependencies]` 与 `[layers]`。
  无 manifest 的单文件只有 ad-hoc 上下文。`Prelude` / `Base` / `Test` 是所有包的隐式内置依赖，
  只从安装目录的 `lib/vuna/packages/{prelude,base,test}` 读取并缓存到 `VUNA_PKG_STATE`；
  同名 manifest 依赖被忽略，不能覆盖。
- 开发：`nix develop` 提供上一版 `stage0-vuna`、native cc、gdb / perf 与格式化；
  `scripts/dev/dev-loop.sh` 增量重建当前 `vuna` 后执行目标命令。
- 测试：扩展回归用 `vuna test`；类型系统无法覆盖的运行时/codegen 行为用 `smoke/` 冒烟
  （`scripts/smoke.sh`）。
- 性能：`bench/` 保留为手动基准，不参与门禁；`nix build .#src-vuna` 构建当前源码的 `vuna`。

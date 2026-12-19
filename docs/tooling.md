# 工具链

- `vuna`：唯一入口（单二进制）。命令：
  - 编译器：`elab`（精化 / 检查，写接口缓存）/ `build`（复用精化缓存，lower + codegen +
    链接；`--emit-only` 只产后端文件与 `build.sh`）/ `version` / `help`
  - 测试：`test`
  - 命令与 flag 以 `vuna help` 与用法文本为准；旧锚点兼容别名见 `TODO.md`。
- 包：根 `vuna.toml` 声明 workspace；包内 manifest 声明 `[dependencies]` 与 `[layers]`。
  无 manifest 的单文件只有 base 上下文。`prelude` / `base` / `test` 是所有包的隐式内置依赖，
  只从安装目录的 `lib/vuna/packages/{prelude,base,test}` 读取并缓存到 `VUNA_PKG_STATE`；
  同名 manifest 依赖被忽略，不能覆盖。
- 开发：`nix develop` 提供上一版 `stage0-vuna`、native cc、gdb 与格式化；
  `scripts/dev/dev-loop.sh` 增量重建当前 `vuna` 后执行目标命令。
- 测试：扩展回归用 `vuna test`；类型系统无法覆盖的运行时/codegen 行为用 `smoke/` 冒烟
  （`scripts/smoke.sh`）。
- 性能：`bench/` 保留为手动基准，不参与门禁；`nix build .#src-vuna` 构建当前源码的 `vuna`。

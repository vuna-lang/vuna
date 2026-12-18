# 工具链

- `vuna`：产品 CLI，只做插件发现与路由。插件在 `<exeDir>` 或 `$VUNA_EXEC_PATH` 的 `vuna-*`
  二进制上；命令与 flag 以 `vuna help` 和插件用法文本为准。
- `vunac`：编译器（`check` / `compile` / `build` / `pack` / `run` 等）。
- `vuna-fmt` / `vuna-lint` / `vuna-lsp` / `vuna-repl` / `vuna-cost` / `vuna-test`：独立插件；
  `vuna-dev` 是仓库专用调试命令（`map` / `api` / `obs` / `ir` / `changed` 等）。
- 包：根 `vuna.toml` 声明 workspace；包内 manifest 声明 `[dependencies]` 与 `[layers]`，
  目录区域决定编译器闭包归属。无 manifest 的单文件只有 base 上下文。
- 开发循环：`nix develop .#check` 提供锚点编译器、插件与格式化工具；
  `scripts/dev/dev-loop.sh` 可直接重建单个插件后执行目标命令。
- 性能：`bench/` 保留为手动基准，不参与门禁；`nix build .#vuna` 构建产品捆绑包。

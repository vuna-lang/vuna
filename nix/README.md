# nix/

flake 构建图按职责拆分：

- `outputs.nix`：按系统组装派生集合；导出面在根 `flake.nix`。
- `lib/graph.nix`：从 `vuna.toml` 派生 workspace 包图、依赖闭包与拓扑序。
- `lib/source.nix`：按包闭包过滤源码，生成各派生的最小源码树。
- `anchor.nix`：解包并校验 `bootstrap.lock` 指向的 stage0 `vuna`（`release-vuna`）。
- `build/compilers.nix`：`src-vuna` / 自举链 `src-vuna-stage1/2/3`；默认 package 是锚点 `release-vuna`。
- `build/devshells.nix`：默认开发环境（stage0-vuna、clang、python3、gdb / perf、格式化工具）。
- 其余 `build/*.nix`：构建版本串与外部包 API。

门禁与发布脚本在 `scripts/`；文档在 `docs/`。

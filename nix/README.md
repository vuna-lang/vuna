# nix/

flake 构建图按职责拆分：

- `outputs.nix`：按系统组装派生集合；导出面在根 `flake.nix`。
- `lib/graph.nix`：从 `vuna.toml` 派生 workspace 包图、依赖闭包与拓扑序。
- `lib/source.nix`：按包闭包过滤源码，生成各派生的最小源码树。
- `anchor.nix`：解包并校验 `bootstrap.lock` 指向的 stage0 编译器（`release-vunac`）。
- `build/compilers.nix`：`src-vunac` / 自举链 `src-vunac-stage1/2/3`。
- `build/plugins.nix` / `plugin-policy.nix`：工具插件与策略表（bundle / automation / checkShell）。
- `build/devshells.nix`：`default` 与 `check` 开发环境。
- 其余 `build/*.nix`：产物、库包 store、产品 bundle、formatter 与外部包 API。

门禁与发布脚本在 `scripts/`；文档在 `docs/`。

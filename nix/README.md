# nix/

flake 构建图按职责拆分：

- `outputs.nix`：按系统组装派生集合；导出面在根 `flake.nix`。
- `lib/graph.nix`：从 `vuna.toml` 派生 workspace 包图、依赖闭包与拓扑序。
- `lib/source.nix`：按包闭包过滤源码，生成各派生的最小源码树。
- `anchor.nix`：解包并校验 `bootstrap.lock` 指向的 stage0 `vuna`（`release-vuna`）。
- `build/compilers.nix`：`src-vuna` / 自举链 `src-vuna-stage1/2/3` / 产品 `vuna`。
- `build/devshells.nix`：`default` 与 `check` 开发环境（当前 native `vuna` + `stage0-vuna`）。
- 其余 `build/*.nix`：版本模块、库包 store、formatter 与外部包 API。

门禁与发布脚本在 `scripts/`；文档在 `docs/`。

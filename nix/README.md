# nix/ —— flake 的构建图

`flake.nix` 是导出面：包 / apps / devShells 的名字逐条列在那里，读它就是读对外契约。
本目录负责「这些名字怎么构建」。

| 路径                      | 职责                                                                                                                      |
| ------------------------- | ------------------------------------------------------------------------------------------------------------------------- |
| `outputs.nix`             | 每系统组装一份派生集合（`packages` / `libStores` / `devShells` / `formatter`），并接上 `lib`（`mkVunaPackage` + overlay） |
| `lib/systems.nix`         | 支持的系统、`pkgsFor`、外部工具集（cc / binutils / wasm-tools / Node）                                                    |
| `lib/graph.nix`           | 从 `vuna.toml` 派生包图：成员、依赖闭包、拓扑序、是否有入口                                                               |
| `lib/version.nix`         | 版本串（`[workspace] version` 是唯一真源）与构建类别 / 日期                                                               |
| `lib/source.nix`          | `srcFor` / `dirSrc`：每个派生只拿自己闭包的源码                                                                           |
| `anchor.nix`              | `bootstrap.lock` → stage0（已发布二进制，不重编）                                                                         |
| `build/plugin-policy.nix` | 插件集合的唯一真源：bundle / automation / checkShell / prewarm / overlay                                                  |
| `build/builders.nix`      | `mkStage` / `mkLib` / `mkPlugin` / `mkPrewarm`                                                                            |
| `build/artifacts.nix`     | CoreState / CoreSurface / 版本模块 / native IR dump                                                                       |
| `build/libs.nix`          | 库包 store（`legacyPackages.<sys>.internal.libStores`）                                                                   |
| `build/plugins.nix`       | 插件派生（集合与顺序来自策略表）                                                                                          |
| `build/compilers.nix`     | native 编译器 / debug / 自举三跳 / `src-vunac-wasm`                                                                       |
| `build/bundle.nix`        | 产品捆绑包 `vuna`                                                                                                         |
| `build/prewarm.nix`       | `prewarm-compiler` / `prewarm-tools`                                                                                      |
| `build/devshells.nix`     | `default` / `plan` / `check*` 与 `VUNA_*`                                                                                 |
| `build/api.nix`           | `lib.mkVunaPackage` 与 `lib.overlay`                                                                                      |

仓库脚本不在这里：门禁入口在 `checks/`，开发工具在 `scripts/dev/`。本目录只描述
「从源码到 store 路径」的构建图。

## 约定

- **新增插件**：在 `packages/tools/<dir>` 加包（带 `apps/Main.vuna`），再到
  `build/plugin-policy.nix` 加一行策略。插件派生、`vuna` 捆绑包、`VUNA_EXEC_PATH`、
  devShell、预热集合与 overlay 都自动跟上；漏行或表里多出已删除的包时求值直接失败。
- **新增导出**：先判断它是不是「装了能跑」的东西。是 → 在 `flake.nix` 的 `packages` /
  `apps` 里显式写一行；不是 → 放 `legacyPackages.<sys>.internal`，或留在 `packages`
  但按 [nix.md §2.2](../../docs/reference/tooling/nix.md) 标注。
- **版本串**只含 `[workspace] version` 与（本地的）git 短 sha（dirty 树带 `-dirty`）。产物身份由派生哈希、
  `build-id` 与 git 提交给出；跨 workflow 的「同一棵树」用 git tree sha（`.github/workflows/`），
  不要在 Nix 里加第二套「哪些文件影响产物」的摘要。
- 门禁数据（黑名单 / allowlist / 基线）在 `checks/data/`，共享脚本在 `checks/lib/`。
- 改源码 / 文档后跑 `nix fmt`（全仓统一格式化，配置见根 `treefmt.toml`）；`vuna-hygiene` 在
  CI 校验格式。

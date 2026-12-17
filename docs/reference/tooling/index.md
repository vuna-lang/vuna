# 工具链 / 测试 / 观测 / 性能参考

本目录是按域组织的工具链参考：命令面、包管理、doc/fmt/lint/lsp、测试与门禁、观测与日志、
调试、性能测量。每页只写当前成立的语义与操作，同一事实只在一处完整说明，其余页一句 +
链接。命令与 flag 以 `vuna help` 为准，测试清单用 `vuna test --all --list`，基准读数是发布资产
（`readings-<version>-…`），对比只和上一版发布比。

## 页面

| 页                                   | 覆盖什么                                                                                                                                                                    |
| ------------------------------------ | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [cli.md](cli.md)                     | 命令树、flag 词汇、帮助与建议、插件发现与 describe 协议、后端插件协议、`vuna run`、REPL 全部命令、诊断码与退出码、输出约定                                                  |
| [packages.md](packages.md)           | `vuna.toml` 子集、workspace 两种根、依赖声明与作用域、`[export]` / `[layers]`、构建确定性与增量、项目内包 store（哈希命名 / 布局 / fetch / 清理 / 静态索引）                |
| [nix.md](nix.md)                     | flake 导出分类（用户面 / 开发面 / 内部）、源码构建与锚点、稳定通道、`nix profile install`、flake input 用法、三方 `lib.mkVunaPackage`                                       |
| [doc.md](doc.md)                     | docstring 语法与关联规则、`vuna doc` 单文件 HTML、`vuna-dev map search`、符号索引 v3、`vuna-dev api`                                                                        |
| [fmt.md](fmt.md)                     | `vuna fmt` 的规范形：执行与扫描、行宽与折行、注释归属、块结构括号、模式与语法糖、模板字面量                                                                                 |
| [lint.md](lint.md)                   | `vuna lint` 的规则、可修复判据、配置与源码抑制、语料                                                                                                                        |
| [lsp.md](lsp.md)                     | `vuna lsp` 的帧格式、方法表、洞 hover、符号解析与可见性、诊断通道、缓存与边界                                                                                               |
| [testing.md](testing.md)             | 测试形态怎么选、family 配置、期望文件后缀、后端矩阵、area、执行模型、构建缓存、断言口径                                                                                     |
| [tool-api.md](tool-api.md)           | 工具侧编译器投影 `Vunac.Tool.*`：allowlist 规则、覆盖的包、边界守卫、新增能力的步骤                                                                                         |
| [verify.md](verify.md)               | 验证模型（四层、三轴、profile 与预算、plan.json、本地与 CI 同计划）、check 登记与分片、各 check 语义、环境边界与不变量                                                      |
| [observability.md](observability.md) | `VUNA_OBS` 分级、事件模型与词汇表、隐藏原语与 `Obs` 库、位置信息（不注入 `#line`）、`vuna-dev obs`、外部生态换算                                                            |
| [logging.md](logging.md)             | `log!` 宏、`VUNA_LOG` 阈值与 scope 过滤、text / jsonl 输出、关闭路径成本、后端差异                                                                                          |
| [env.md](env.md)                     | `VUNA_*` 的分层、命名（布尔 / 单位 / 值枚举）、读取入口与 `vuna-dev env list`、bootstrap 窗口与边界                                                                         |
| [debugging.md](debugging.md)         | 诊断源码片段、运行期错误报告、`log!` / `dbgShow` / `assert` / `todo`、`vuna-dev ir dump` / `macro`                                                                          |
| [performance.md](performance.md)     | 测量纪律、`vuna-perf`、`bench/compiler.sh` / `native.sh` / `artifact.sh`、读数位置（Release 资产 / 本机录制）、对比方式、增长率门槛、测量陷阱                               |
| [cost.md](cost.md)                   | `vuna cost` 的 sound / class-only / differential 口径、`Bound` 与偏序、求解规则 R1–R7、表的两个类别与覆盖、`analyze` / `check` / `recompute` 与两道基线门禁、`⊤` 与已知边界 |

## 树内开发循环

改 `packages/tools/` 下的插件与编译器包 `packages/compiler/vunac*`（含内建的 native
后端）有两条循环：

- **Nix 侧**：每个插件一个派生，库包各自一个派生并接成 store 链；插件按 manifest 的直接
  依赖取库 store，所以 `nix build .#vuna` 只重建改动的插件与安装拷贝。
- **树内**：`scripts/dev/dev-loop.sh` 不经 Nix，直接用宿主对象库。它用当前工作树源码构建出的
  native 编译器（`src-vunac`）增量构建指定包，再按命令 exec 对应的插件二进制（编译器命令直接 exec
  编译器），并组装 `VUNA_BASE` / `VUNAC` / `VUNA_EXEC_PATH`（以及 `VUNA_WASM_RUNNER`）：

  ```console
  $ scripts/dev/dev-loop.sh -p fmt -- --check packages/tools/fmt
  $ scripts/dev/dev-loop.sh -p wasm -- compile bench/programs/t1/arith/arith.vuna /tmp/out --target wasm
  $ scripts/dev/dev-loop.sh -p compiler -- version      # 构建工作树编译器（不切换默认编译器）
  $ scripts/dev/dev-loop.sh --all -- version
  $ eval "$(scripts/dev/dev-loop.sh --print-env)"       # 进子 shell 手工反复跑
  ```

- `-p/--pkg` 可重复；短名 `cli` / `toolchain` / `dev` / `wasm` / `compiler`。
- 包状态与包对象都在包 / 项目内（`<pkg>/.vuna`、`<项目根>/.vuna/packages`；`VUNA_PKG_STATE`
  覆盖包状态，包目录只读时回退到 `$XDG_CACHE_HOME/vuna/pkg-state`）。依赖包按接口复用；
  `--no-build` 只组装环境。
- 构建和执行固定用同一个 native 编译器（路径缓存在 `.local/dev-loop/compiler`）；要试刚
  编出的工作树编译器，用 `--compiler packages/compiler/vunac/.output/bin/vunac`。
- 换分支 / rebase 后旧编译器可能读不懂新源码：删 `.local/dev-loop/compiler` 重新取 native 编译器。
- 稳态速度的前提是对象库已经热过；空 store 上第一次 `check .` 要付完整精化。读数自己量，
  不要跨机器比较（口径见 [performance.md](performance.md)）。

## 维护约定

- **单一真源**：命令用 `vuna help`，测试清单用 `vuna test --all --list`，模块与签名用
  `vuna-dev api` / `vuna-dev map`，基准读数用上一版发布的 Release 资产
  （`readings-<version>-…`，取法见 `scripts/release/readings.sh`）与本机录制
  （`~/.vuna/readings/local/`）——这些都不在文档里手写。
- **不写计划**：已决取舍在 [`../../decisions.md`](../../decisions.md)，未完成项开 issue。
- 新增 / 删除页面同时改本页、[`../README.md`](../README.md) 与仓库导航。

## 相关阅读

- 参考页总索引：[`../README.md`](../README.md)
- 语言 / 类型 / 效应：[`../language/index.md`](../language/index.md)
- 编译器、IR、诊断与自举：[`../compiler/index.md`](../compiler/index.md)
- 后端与运行时：[`../backends/index.md`](../backends/index.md)
- 贡献流程与 PR 门禁：[`../process/index.md`](../process/index.md)

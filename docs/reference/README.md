# 参考页索引

参考页按域组织；每个域有自己的 `index.md`。页面只写**当前成立**的语义、契约与操作，不写
设计过程、迁移阶段或未来计划。

| 域                             | 覆盖                                                                | 负责人         |
| ------------------------------ | ------------------------------------------------------------------- | -------------- |
| [language/](language/index.md) | 语法、模块、类型/QTT、效应、记录/类、运算符、原语、标准库与数据容器 | @running-grass |
| [compiler/](compiler/index.md) | 编译流水线、精化、IR、诊断、缓存、自举                              | @running-grass |
| [backends/](backends/index.md) | wasm / native 后端与运行时                                          | @running-grass |
| [tooling/](tooling/index.md)   | CLI、包管理、doc/fmt/lint/lsp、测试、观测、性能、Nix 导出与安装     | @running-grass |
| [process/](process/index.md)   | 贡献流程、GitHub 标签/门禁/队列                                     | @running-grass |

## 术语口径

| 概念                                                                  | 规范用词                                                                 | 不要用                                       |
| --------------------------------------------------------------------- | ------------------------------------------------------------------------ | -------------------------------------------- |
| `bootstrap.lock` 固定的已发布编译器与产物（= stage 0）                | 自举锚点                                                                 | seed（自举义）、引导编译器、bootstrap 编译器 |
| 锚点编当前源码、不在链上的编译器                                      | native 编译器（`src-vunac`）                                             | stage 1、宿主编译器                          |
| 自举链的每一跳                                                        | `stage1` / `stage2` / `stage3`                                           | `stage-1`、`stage 1`、`Stage 1`              |
| 自举链的自洽判据                                                      | fixed point（`stage2 == stage3`）                                        | 把 IR pass 的幂等也叫 fixed point            |
| 锚点前进前的迁移约束                                                  | 锚点窗口（标记 `BOOTSTRAP-TODO`）                                        | bootstrap 窗口                               |
| 字节来自已发布产物 / 由本仓源码构建                                   | 发布产物 / 源码构建（派生前缀 `release-` / `src-`）                      | 本地版、本地编译器、预编译版                 |
| `bootstrap` 一词                                                      | 只用于 `bootstrap.lock`、`checks.bootstrap-selfhost` 与门禁 tag/改动类别 | 正文里说 bootstrap 编译器 / bootstrap 链     |
| 锚点内含的包集合                                                      | 编译器闭包                                                               | TCB、信任锚点、信任面                        |
| 每线程 `%fs` 指向的状态区                                             | 线程块（thread block）                                                   | TCB                                          |
| 测试执行的耗时档                                                      | `cost`（`fast` / `standard` / `slow`）                                   | tier                                         |
| 负责某域的维护者                                                      | 负责人                                                                   | owner                                        |
| 大任务里的一个推进单元                                                | 阶段                                                                     | phase                                        |
| 检查器之后的发射阶段                                                  | 代码生成                                                                 | codegen                                      |
| 流程角色                                                              | 编排者 / 作者 / 子代理                                                   | orchestrator / worker / subagent             |
| 把 PR 交给自动合并                                                    | 开启自动合并                                                             | arm（`merge-queue.sh arm` 子命令除外）       |
| 合并前的审阅                                                          | 复核                                                                     | review                                       |
| `checks/specs/` 里的一条登记检查，或 `checks/lib/` 下的一个子检查脚本 | `check`                                                                  | gate（CI job 名 `verify / gate` 除外）       |

`checks.vuna-docs-lint` 对 `TCB` / 信任锚点 / 信任面与 `stage-N` 写法做清零断言；`seed`
（属性测试 / 递归代价 / IR 可达 / `--changed-scope seeds`）与 `tier` 是同形异义词，不在断言范围。

## 维护

- **单一真源**：同一事实只在一处完整说明，其他页只留一句 + 链接；
- **不手写易漂移清单**：模块用 `vuna-dev map` / `vuna-dev api`，命令用 `vuna help`，测试清单用
  `vuna-test --all --list`，读数用发布资产与本机录制（口径见
  [`../../.agents/rules/docs.md`](../../.agents/rules/docs.md)）；
- **不写计划**：已决取舍进 [`../decisions.md`](../decisions.md)，未完成项开 issue；代码改动按
  [`../OWNERS.md`](../OWNERS.md) 的触发表复核；
- 新增 / 删除页面必须同时改域 `index.md`、本页、[`README.md`](../../README.md) 与
  [`AGENTS.md`](../../AGENTS.md) 的导航入口。

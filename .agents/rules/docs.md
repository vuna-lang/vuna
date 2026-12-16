# 文档：分层、落盘与导航

## 分层（不要两份真源）

- **`README.md`**：对外定位、30 秒上手、目录结构、硬约束摘要、文档导航；
- **`AGENTS.md`**：AI 入口——项目前提、阅读顺序、硬不变量、纪律红线、高频命令、导航；
- **`.agents/`**：规则与场景技能，不承载语言/实现细节；
- **`docs/architecture.md`**：现状子系统地图、「改一处 → 跑什么」、边界（不变量与非目标）；
- **`docs/decisions.md`**：已决取舍，每条自包含；不再链设计过程页；
- **`docs/OWNERS.md`**：域 → 代码路径 → 参考页 → owner → 复核触发；
- **`docs/reference/<domain>/`**：按域组织的参考页（`language` / `compiler` / `backends` /
  `tooling` / `process`），域 `index.md` 是该域唯一导航入口；
- **GitHub issues（`label:debt`）**：只记仍未关闭的债务，每条带证据；文档引用写 `gh#N`；
- **历史**：已完成阶段、已落地决策、推翻旧决策的理由 → git 提交信息，不写进 `docs/`。

需要在两处提到同一件事时：一处写完整内容，另一处只写一句 + 链接。

## 参考页只写现状

`docs/reference/` 不写「目标态」「未实现」「迁移阶段」「第一刀」「后续」「P1/P2/P3」这类
计划性文字。仍然成立的边界（非目标、封闭子集、禁用路径）可以写；未完成的工作转成
`label:debt` issue。

## 不手写易漂移清单

以下内容用命令/源文件作为真源，不在文档里手抄：

- 模块清单与签名：`vuna-dev map` / `vuna-dev api`；
- 命令与 flag：`vuna help` / `vuna help <command>`；
- 测试清单：`vuna-test --all --list`；
- 错误码：`vuna-dev errors gen`；
- 基准读数：Release 资产 `readings-<version>-…`（`scripts/release/readings.sh`）与本机录制
  `~/.vuna/readings/local/`；
- 包成员：`vuna.toml` 的 `[workspace].members`。

可以写「怎么用 / 怎么读 / 边界是什么」，不要写会随每次提交漂移的表格。

## 探索完必须落盘

读几千行建立的理解若只留在会话里，会话一结束就没了。每完成一个主题的探查，立即写进
`docs/`（按上面的分层选落点）：

1. **数据流**：输入 → 各阶段 → 输出，每段的入口符号；
2. **不变量与陷阱**：什么必须保持、什么改动会破坏它；
3. **已知边界与缺陷**：工具/子系统**做不到**什么；
4. **导航**：某主题该看哪几个文件、哪几个函数。

**不要写**：能从源码直接看到的签名、行号（会漂移），以及 `vuna-dev api` 已覆盖的接口清单。

## 写完接进导航

新页必须在**域 `index.md`** 登记；域索引本身在
[`docs/reference/README.md`](../../docs/reference/README.md) 登记。README / AGENTS 只链接
域索引，不再逐页登记。`checks.docs-lint` 会检查：相对链接可解析、反引号里的仓库路径存在、
每页能从域索引到达、顶层 `## N.` 编号连续。

## 生成物：不读、不手改

- `bootstrap.lock`：自举锚点，只能经 `scripts/release/pin-bootstrap.sh` 生成；
- `docs/api.html`、`docs/.generated/errors.md`：由 `vuna-toolchain doc` / `vuna-dev errors gen` 生成；
- `result`、`.output`、`_scratch/`、`.local/`：本地产物，已 gitignore。

`docs/api.html` 是发布产物，不是探索工具；查接口用 `vuna-dev api <Module>`。

## 复核触发

改代码前先看 [`docs/OWNERS.md`](../../docs/OWNERS.md) 的「复核触发」表；改完在 PR 的
「文档」一节勾选。最常见的触发：

- 改包的 `[export]` / `[layers]` / 入口形态 → `architecture.md` + 对应域页；
- 改命令表 / flag / 退出码 → `reference/tooling/cli.md`；
- 改自举锚点 / 发布链 → `reference/compiler/bootstrap.md` + `process/workflow.md`；
- 改诊断码 / 门禁登记 → `reference/compiler/diagnostics.md` + `reference/tooling/testing-gates.md`。
# 文档：分层、落盘与导航

## 分层（不要两份真源）

- **`README.md`**：对外定位、上手、目录结构、硬约束摘要、导航；
- **`AGENTS.md`**：AI 入口——前提、阅读顺序、硬不变量、纪律红线、命令；
- **`.agents/`**：规则与场景技能，不承载语言 / 实现细节；
- **`docs/architecture.md`**：现状子系统地图、「改一处 → 跑什么」、边界；
- **`docs/decisions.md`**：已决取舍，每条自包含；`docs/OWNERS.md`：所有权与复核触发；
- **`docs/reference/<domain>/`**：按域组织的参考页，域 `index.md` 是该域唯一导航入口；
- **GitHub issues**：未关闭的缺陷与能力缺口，每条带证据，引用写 `gh#N`；
- **历史**：已完成阶段、推翻旧决策的理由 → git 提交信息，不写进 `docs/`。

同一件事在两处出现时：一处写完整内容，另一处只写一句 + 链接。

## 参考页只写现状

`docs/reference/` 不写「目标态」「未实现」「迁移阶段」「后续」「P1/P2/P3」这类计划性文字。
仍然成立的边界（非目标、封闭子集、禁用路径）可以写；未完成的工作开 issue。

## 不手写易漂移清单

以下内容用命令 / 源文件作真源，不在文档里手抄：模块清单与签名用 `vuna-dev map` /
`vuna-dev api`；命令与 flag 用 `vuna help`；测试清单用 `vuna-test --all --list`；错误码用
`vuna-dev errors gen`；基准读数用 Release 资产 `readings-<version>-…` 与本机录制
`~/.vuna/readings/local/`；包成员用 `vuna.toml` 的 `[workspace].members`。

可以写「怎么用 / 怎么读 / 边界是什么」，不要写会随每次提交漂移的表格。

## 探索完必须落盘

读几千行建立的理解若只留在会话里，会话一结束就没了。每完成一个主题的探查，立即写进 `docs/`
（按上面的分层选落点）：数据流（输入 → 各阶段 → 输出，每段的入口符号）、不变量与陷阱、已知
边界与缺陷、导航（该看哪几个文件与函数）。不要写能从源码直接看到的签名与行号，也不要写
`vuna-dev api` 已覆盖的接口清单。

## 写完接进导航

新页必须在**域 `index.md`** 登记；域索引本身在
[`docs/reference/README.md`](../../docs/reference/README.md) 登记，README / AGENTS 只链接域索引。
`checks.vuna-docs-lint` 检查：相对链接可解析、反引号里的仓库路径存在、每页能从域索引到达、
顶层 `## N.` 编号连续。改代码时的复核触发见 [`docs/OWNERS.md`](../../docs/OWNERS.md)。

## 生成物：不读、不手改

- `bootstrap.lock` 只能经 `scripts/release/pin-bootstrap.sh` 生成；
- `docs/api.html`、`docs/.generated/errors.md` 由 `vuna-toolchain doc` / `vuna-dev errors gen` 生成；
- `result`、`.output`、`_scratch/`、`.local/` 是本地产物，已 gitignore。

`docs/api.html` 是发布产物，不是探索工具；查接口用 `vuna-dev api <Module>`。

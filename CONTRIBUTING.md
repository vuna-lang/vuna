# 贡献流程

`main` 受保护：所有改动（源码、文档、`bootstrap.lock`）都通过 GitHub Pull Request 合入。本地
`main` 只用于读取与 `git pull --ff-only`。

**完整步骤只有一份**：[`docs/reference/process/workflow.md`](docs/reference/process/workflow.md)。
本页只给最短上手路径；issue / 标签 / 门禁 / 合并队列的参考在
[`docs/reference/process/github.md`](docs/reference/process/github.md)，agent 的操作清单在
[`.agents/skills/vuna-pr/SKILL.md`](.agents/skills/vuna-pr/SKILL.md)。

## 最短路径

```console
git fetch origin
git switch -c <type>/<slug> origin/main     # 在副 worktree 内；issue 可选
nix develop .#check -c vunac check --lib --app .
nix develop .#check -c vuna-fmt <改动的文件/目录>
nix develop .#check -c vuna-test --all --only <owner/family>
git rebase -i origin/main                   # 开 PR 前整理提交
scripts/github/pr.sh open --body-file <file> [--issue N | --no-issue]
```

- 完整 PR 门禁由 CI 在开 PR 后执行；本地只做改动面必要的验收（fmt / lint / 自检 / 目标 suite），
  不要为自测跑全量 `profile pr`。需要复现 CI 时再跑
  `nix develop .#check -c vuna-dev verify run --profile pr --changed origin/main`。

- 门禁与本地循环直接调插件二进制（`vunac` / `vuna-fmt` / `vuna-lint` / `vuna-test` /
  `vuna-toolchain` / `vuna-dev`）；产品面 `vuna` 只用于产品行为与产品面测试。
- 分支名用 `<type>/<slug>`（`feat/`、`fix/`、`docs/`、`chore/`、`refactor/`、`test/`）。
- 提交信息用 `type(scope): 中文描述`；一次提交只做一件事，PR 是完整交付单元。
- 验证按改动面选，矩阵见 [`docs/architecture.md`](docs/architecture.md) 的「改一处 → 跑什么」
  与 [`.agents/rules/verification.md`](.agents/rules/verification.md)。
- 文档改动按 [`docs/OWNERS.md`](docs/OWNERS.md) 的触发表复核，并勾选 PR 模板的「文档」一节。
- 发布 PR 由 `scripts/release/please.sh` 开，`vuna.toml` 与 `bootstrap.lock` 由 PR 的 CI 写成
  同一个提交；特性 PR 不动锚点。命令与冲突
  处理见 [workflow.md §7](docs/reference/process/workflow.md)。

## 本地环境

```console
nix develop .#check                          # 门禁环境：vunac / vuna-* 插件 / cc
git config core.hooksPath .githooks          # 一次性；default shell 不再自动设置
```

`default` devShell 是空 shell：不注入任何二进制或环境变量。`pre-commit` 只对 staged 的
`.vuna` / `.nix` 跑 fmt / lint / nixfmt——全仓口径由 CI 独占（gh#1094），本地需要时手动跑
`vuna-fmt --check .` 与 `vuna-lint --max-warnings 0 .`；`pre-push` 会拒绝 merge commit 与直推 `main`。

## 需要读的口径

| 场景 | 文档 |
| --- | --- |
| 开工 / 提交 / PR / 合并 / 自举锚点 / phase / break-glass | [process/workflow.md](docs/reference/process/workflow.md) |
| issue 状态机、标签、门禁计划器、合并队列、故障 | [process/github.md](docs/reference/process/github.md) |
| 改完跑什么 | [architecture.md](docs/architecture.md)、[verification.md](.agents/rules/verification.md) |
| 文档落点与所有权 | [docs/OWNERS.md](docs/OWNERS.md)、[.agents/rules/docs.md](.agents/rules/docs.md) |
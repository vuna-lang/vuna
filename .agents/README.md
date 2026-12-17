# `.agents/`：本仓库的 AI 规则与技能

`AGENTS.md` 是**唯一必读入口**；本目录是它的细则层，按场景取用，不要通读。

- `rules/`：**任何时候都成立**的硬规则（流程、验证、文档、注释）；
- `skills/`：**特定场景**的操作规程（遇到对应场景时才加载）。

## 规则（always-on）

| 文件                                           | 何时读                                                  |
| ---------------------------------------------- | ------------------------------------------------------- |
| [rules/workflow.md](rules/workflow.md)         | 切分支 / `rebase -i` / PR / rebase merge / 自举锚点     |
| [rules/verification.md](rules/verification.md) | 改完跑什么：本地口径 vs CI 口径、按改动面选测试、硬门禁 |
| [rules/docs.md](rules/docs.md)                 | 文档落点、导航同步、哪些是生成物不能读 / 写             |
| [rules/comments.md](rules/comments.md)         | 注释与说明文字只写当下，不写阶段编号、实现史与未来计划  |

## 技能（按场景）

| 技能                                               | 何时用                                                                            |
| -------------------------------------------------- | --------------------------------------------------------------------------------- |
| [repo-navigation](skills/repo-navigation/SKILL.md) | 动手前摸仓库：要改的模块整篇读，只引用的查 `vuna-dev map` / `vuna-dev api`        |
| [lint-rule](skills/lint-rule/SKILL.md)             | 新增 / 修改 `vuna lint` 规则（含自动修复），或把规则提升进 recommended 并迁移仓库 |
| [perf-debug](skills/perf-debug/SKILL.md)           | 命令 / 阶段变慢、超时、怀疑复杂度回退                                             |
| [vuna-issue](skills/vuna-issue/SKILL.md)           | 创建 / 精炼 / 领取 / 收尾 issue：待办池来源、查重、元信息、关系与状态             |
| [vuna-pr](skills/vuna-pr/SKILL.md)                 | 开 PR：提交整理、门禁计划、rebase merge、worktree 收尾、break-glass               |
| [vuna-phase](skills/vuna-phase/SKILL.md)           | 大任务拆阶段：串行 PR、2 个开发槽、台账、子代理交接与回滚                         |
| [vuna-commits](skills/vuna-commits/SKILL.md)       | 写或校验提交信息（Conventional Commits 的 vuna 口径）                             |
| `worktree`（全局）                                 | 副 worktree 隔离与拆除；口径在 `~/.config/opencode/skills/worktree/SKILL.md`      |

## 维护约定

- **新增技能**：`skills/<id>/SKILL.md`，frontmatter 只写 `name` + `description`，`description`
  写清「何时用」，并在上表加一行。`id` 用 kebab-case；与全局技能重名时加 `vuna-` 前缀（项目
  目录优先级低于 `~/.config/opencode/skills`）。
- **新增规则**：`rules/<topic>.md`，只写长期成立的约束；会随命令变化的细节放
  `docs/reference/`，规则只留一句 + 链接。规则与 `docs/` 冲突时以 `docs/reference/` 为准，
  改完删掉过期的一侧。

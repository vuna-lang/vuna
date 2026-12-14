# 流程与门禁

- [workflow.md](workflow.md)：唯一完整流程——开工、开发、提交整理、开 PR、门禁、合并、
  seed 轮换、phase、main 红灯、break-glass。
- [github.md](github.md)：GitHub 参考——issue 状态机、标签、门禁计划器、合并队列、
  Actions 事件策略与故障排查。
- [release.md](release.md)：版本口径——三条产物线、发布阶段与严格偏序、通道解析、
  `TODO.md` / `CHANGELOG.md` / `BOOTSTRAP-TODO` 门禁与 `vuna-release`。

人类入口是 [`CONTRIBUTING.md`](../../../CONTRIBUTING.md)；agent 的操作清单在
[`vuna-pr`](../../../.agents/skills/vuna-pr/SKILL.md)，红线在
[`workflow.md`](../../../.agents/rules/workflow.md)。三处都只保留各自角色的差异，步骤以
[workflow.md](workflow.md) 为准。
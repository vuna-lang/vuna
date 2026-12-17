## 关联

Closes #N / Refs #N（PR-only 改动写 `no issue` 并加 `no-issue` 标签）

> `.github/workflows/_verify.yml` 的策略检查（`scripts/github/pr-policy.sh`）要求这里有
> `Closes #N` / `Refs #N`，或者 PR 带 `no-issue` 标签。

## 变更

-

## 提交整理

- [ ] 已 `git rebase -i origin/main` 整理：无 WIP / `fixup!` / `squash!`，`chore(bootstrap)` 独立提交
- [ ] 已 rebase 到最新 `origin/main`，分支无 merge commit
- [ ] 提交聚焦：一个提交只做一件事（PR 本身是完整交付单元，通常多于一个提交）
- [ ] PR 边界完整：实现 + 测试 + 文档在本 PR 内自洽，不是要后续 PR 补齐的碎片

## 文档

- [ ] 受影响的 `docs/reference/**` 已按 [`docs/OWNERS.md`](../docs/OWNERS.md) 的触发表复核
- [ ] 没有新增第二份真源：同一事实只有一处完整说明，其他位置只留链接
- [ ] 新增 / 删除页面已登记到域 `index.md`、`docs/reference/README.md` 与 README/AGENTS 导航
- [ ] 未把设计过程、迁移阶段或未来计划写进 `reference/`

## 验证（跑过 / 没跑）

- [ ] `nix develop .#check -c vuna-dev verify run --profile pr --changed origin/main`（CI 自动；必需检查 `verify / gate`）
- [ ] 相关 suite：`nix develop .#check -c vuna-test --all --only <owner/family>`
- [ ] 按改动面跑过对应本地门禁（`vuna-dev verify run --profile edit|precommit|pr|bump`）
- [ ] 未跑：

> `verify / gate` 按 `--changed` 的包图加 profile 自动选择检查。`pkg:*` / `area:*` / `type:*` /
> `c:*` 与 kind 类标签都已退役，唯一例外是 `no-issue`。要强制单跑某条检查用
> `vuna-dev verify run --check <name>`。

## 自举 / 后端

- [ ] 无 `bootstrap.lock` 变更
- [ ] 含独立 `chore(bootstrap)` 提交，`checks/bootstrap-selfhost` 已验证（stage2 == stage3）
- [ ] 两端同步（Native → WASM）

## 风险与回滚

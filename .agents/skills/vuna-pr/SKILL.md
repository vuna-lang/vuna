---
name: vuna-pr
description: 在 vuna 仓库开、更新、合并 GitHub PR 时使用——agent 侧的操作清单：rebase -i、pr.sh open/wait、gates 计划、auto-merge、串行阶段、自举锚点更新、冲突归属与 worktree 收尾。完整流程与门禁规则在 docs/reference/process/，本技能只列 agent 必须执行的命令与检查点。
---

# vuna PR：agent 操作清单

完整步骤只有一份：[`docs/reference/process/workflow.md`](../../../docs/reference/process/workflow.md)；
GitHub 参考在 [`process/github.md`](../../../docs/reference/process/github.md)。本技能不重复
规则，只列 agent 每轮要跑的命令和容易漏的检查点。

## 0. 前置

```console
git rev-parse --show-toplevel          # 必须在副 worktree
git branch --show-current              # 不能是 main
git status --short                     # 应为干净；脏就先提交或放 _scratch/
gh issue list --label main-red --state open   # main 红灯先认领，别另开修复 PR
```

issue 可选：PR-only 改动加 `no-issue`；需要追踪的复杂工作按技能 `vuna-issue` 建/领并设为
In progress。

## 1. 开 PR 前：rebase + 整理

```console
git fetch origin
git rebase origin/main      # 可选：只为整理历史；不要求追上最新 main
git rebase -i origin/main
```

- 本地只跑改动面必要的验收（fmt / lint / 编译面自检 / 目标 suite）；完整 `profile pr` 门禁由
  CI 在开 PR 后执行，不要为自测先跑全量门禁。
- 不留 `fixup!` / `squash!` / `WIP`；分支线性：`git rev-list --merges origin/main..HEAD` 无输出。
- 提交聚焦，PR 完整；`chore(bootstrap): ...` 独立提交。
- 开 PR 后不要因为 `BEHIND` 反复 rebase；只有冲突才动分支。

## 2. 推送并创建 PR

```console
scripts/github/pr.sh open --body-file /tmp/opencode/pr-body.md [--issue N | --no-issue]
```

- 标题默认取主提交；正文按 `.github/pull_request_template.md`，写清「跑过 / 没跑」、自举与
  后端影响，文档改动勾「文档」一节。
- 默认守候到终态；交互时 `--no-wait`，只要结果用 `--no-wait --json`。
- 需要草稿加 `--draft`；ready 后用 `scripts/github/pr.sh wait <branch>`。

## 3. 门禁：CI 自动跑

```console
nix run .#vuna-dev -- verify plan --profile pr --changed origin/main          # 可选：预览 CI 会跑什么
gh pr checks <n>
scripts/github/pr.sh wait <n>
```

- 完整 PR 门禁由 CI 在开 PR 后执行；本地只做改动面验收，失败时再按失败项复现。
- 必需检查是 `verify / gate`；门禁选择只用 `--changed` 的包图与 profile，PR 不带类型 / kind /
  包归属标签。
- 不手工加 `main` / `bump` profile；手动 `gh workflow run verify.yml --ref <branch>` 等价于
  `bump` 全量（不能选 `main`）。
- `backend` / `native` 不进 PR 门禁；改后端时本地跑
  `nix develop .#check -c vuna-dev verify run --check vuna-tests-wasm` / `nix run .#vuna-dev -- verify run --check vuna-native-conformance`，
  并在 PR 描述里写清。

## 4. 更新 PR

```console
git commit -am "fix(scope): ..."
git fetch origin
git rebase -i origin/main
git push --force-with-lease
```

- 本机不预热工具链、不推二进制缓存；push 后由 CI 的 plan job 建一次并写入缓存。
- 冲突：作者在它的 worktree 里按语义解，跑 `fmt` + `check --lib --app .` + area suite；
  push / 重新开启自动合并 / 盯队列由编排者做。
- 只有 `CONFLICTING` / `DIRTY` 才动分支；`BEHIND` 永远不 rebase。

## 5. 合并

```console
scripts/github/merge-queue.sh status
scripts/github/pr.sh wait <n>
```

- 只允许 rebase merge；不要手动 `gh pr merge` 绕过队列。
- 暂缓用 `blocked` / `needs-info` 或 draft；解除后重新开启自动合并。
- 队列移除先看原因：冲突才 rebase，检查失败就修，超时重新开启自动合并。
- `CLEAN` 但不入队：GitHub 回归，用 `merge-queue.sh sweep` / `enqueue`；
  `BLOCKED` + Expected：`gh workflow run verify.yml --ref <branch>`。
- 合并后主仓 `git pull --ff-only`，再按技能 `worktree` **只做拆除**（提交已随 PR 合并，
  不 cherry-pick）。

## 6. 阶段流水线

- 一个阶段一个 worktree、一个 PR，一律 `--base main`；硬依赖等前一层合并，无依赖并行。
- 2 个 dev 槽；远端写只由编排者做，阶段 agent 只改代码、跑验证、commit。
- 冻结 = 提交整理完 + push + PR 打开 + 开启自动合并；之后只等合并。
- `Closes #N` 只放在真正关闭 issue 的 PR；其余用 `Refs #N` / `no-issue`。
- 不要给 PR 建 stack。排班与交接见技能 `vuna-phase`。

## 7. 发布 PR

- `scripts/release/please.sh <version>` 开 **bump PR**（`vuna.toml` 版本 + PR 正文里的发布
  说明），等 PR 的 `verify / gate`（`pr` profile）绿后显式 `merge-queue.sh enqueue`。全量门禁
  在合并队列的 `merge_group` 上跑，产出 `proof-<tree>`；脚本等队列合并，失败只把 bump 踢出来，
  不消耗版本号。`--no-merge` 保留人工合并。`release/*` 不 arm（`automerge.yml` /
  `merge-queue.sh sweep` 跳过），入队只由脚本做一次。
- 合并后 `release.yml` 在这个合并提交上构建全部产物、打 tag `v<version>`、建 Release，再把只改
  `bootstrap.lock` 的提交直推 main。
- 特性 PR 不动 `bootstrap.lock`；要用新语法 / 新 API 时等含它的版本发布、锚点直推后再改。
- 发布流程之外要修锚点用 `scripts/release/pin-bootstrap.sh [VERSION]`（读该版本 Release 的
  `SHA256SUMS`）。命令与边界见 [`bootstrap.md`](../../../docs/reference/compiler/bootstrap.md)。

## 8. break-glass

ruleset 保留 admin 角色 bypass（发布与 break-glass 用），普通改动没有 bypass。CI 自身坏了导致无法合并时：确认不是代码问题 → 临时停用 ruleset /
移除 required check → 修复后立即恢复并重跑
`scripts/github/github-branch-protection.sh` → 在 PR 描述里记录临时变更与恢复时间。
不要用 `--admin` 合并作为常规手段。

## 9. 汇报

```markdown
## PR

- 编号 / 链接：
- 分支 → main
- 提交：<sha> <subject> …
- 标签：no-issue / blocked / …（人工）
- 门禁：verify / gate 绿，或失败项与原因
- 状态：auto-merge 已开启自动合并 / 队列 position N / 已合并 <sha> / 已 hold（原因）
```

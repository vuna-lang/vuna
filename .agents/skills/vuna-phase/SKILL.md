---
name: vuna-phase
description: 大任务拆阶段、串行 PR 推进时使用——编排者协议、阶段台账、2 个 dev 槽、子代理任务模板、交接与回滚。用户说「拆阶段」「大任务怎么排」「阶段串行推进」时加载。
---

# 大任务的阶段流水线

把跨多个 PR 的大改动拆成有顺序的阶段，每阶段一个分支、一个 worktree、一个 PR，
PR 一律 `--base main`。有硬代码依赖的阶段串行——等前一个合并进 `main` 再开工；
没有依赖的阶段并行。

机制细节（auto-merge 与合并队列的行为、门禁成本）在
[github.md](../../../docs/reference/process/github.md)「合并队列」；
本文件只管**怎么排班与交接**。

## 1. 并发上限（硬约束）

| 项                         | 上限 |
| -------------------------- | ---- |
| 正在开发的 agent（dev 槽） | 2    |

- 槽满就排队，不要压缩验证步骤来提速。
- 两个槽可以给两个独立（无依赖）的阶段，或一个写代码的阶段加一个复核 / 验证；
  复核不写代码。
- 有阶段在等 CI 或等队列时不算占用写者；槽空出来就启动下一个 planned 阶段。

## 2. 阶段生命周期

| 阶段     | 谁做                    | 完成判据                                                   |
| -------- | ----------------------- | ---------------------------------------------------------- |
| 规划     | 编排者                  | 台账里有阶段、branch、worktree、文件边界、验收命令         |
| 开发     | 阶段 agent（占 dev 槽） | 改动在指定 worktree 内，验证命令跑过并记录                 |
| 代码冻结 | 编排者                  | 提交整理完、push、PR 打开（`--base main`）、已开启自动合并 |
| 队列     | GitHub                  | required checks 全绿后进合并队列，在组合 head 上重跑门禁   |
| 合并     | GitHub                  | rebase 落 `main`；有硬依赖的下一阶段这时才开工             |
| 收尾     | 编排者                  | 主仓 `pull --ff-only`，拆除该阶段的 worktree 与本地分支    |

## 3. 什么时候拆阶段、串行还是并行

- **串行**：阶段 N+1 直接改阶段 N 引入的模块、类型或接口，离开它无法编译 / 验证。
  等阶段 N 合并进 `main`，再从 `origin/main` 切分支开阶段 N+1。
- **并行**：两阶段只共享 issue 或主题，代码上互不依赖——各自从 `origin/main` 切分支，
  两个 PR 同时推进。
- 拆分粒度看一个阶段能否独立通过门禁并合进 `main`；不能就继续拆，不要靠后续阶段补齐。
- 拆阶段是「单个 PR 装不下」时的做法；能在一个 PR 内完整验收的工作不要按提交拆成串行小 PR
  （[workflow.md](../../rules/workflow.md)「提交聚焦，PR 完整」）。

## 4. 编排者协议

**远端写操作只有编排者做**：`git push`、`gh pr create` / `edit` / `merge`、label、
`merge-queue.sh arm/enqueue/dequeue`、worktree 拆除。阶段 agent 只改代码、跑验证、commit。

每个阶段一个 worktree、一个分支，分支一律从 `origin/main` 切：

```console
# 1) 每个 phase 在自己的 worktree 切分支（有硬依赖时等上一 phase 已合并）
git fetch origin
git -C <worktree-1> switch -c feat/123-phase-1 origin/main
git -C <worktree-2> switch -c feat/123-phase-2 origin/main

# 2) phase agent 返回 SHA：审 diff、git rebase -i 整理提交，确认验收命令
# 3) 代码冻结：开 PR（base 是 main）、开启自动合并、守候
git -C <worktree-1> push -u origin feat/123-phase-1
scripts/github/pr.sh open --body-file <body>        # 在 phase-1 worktree 内执行；默认守候

# 4) 合并后收尾：主仓 pull --ff-only，再 teardown 该 phase 的 worktree（不 cherry-pick）
```

- `Closes #N` 只放在真正关闭该 issue 的那个 PR，其余阶段用 `Refs #N`，PR-only 的阶段
  加 `no-issue`。一个 issue 只被关闭一次。
- 冻结后改代码：重新整理、`push --force-with-lease`、重新开启自动合并；已在队列里的先由 automerge
  显式 dequeue（只 disable auto-merge 不够），改完再开启自动合并。
- 冲突按 §9 的归属处理：作者解冲突，编排者 push 并重新开启自动合并。

## 5. 阶段台账

编排者维护一张表，会话内与每个阶段的 PR 描述里保持同一行信息：

| 阶段 | issue | branch             | worktree    | PR   | 状态    | 锚点 |
| ---- | ----- | ------------------ | ----------- | ---- | ------- | ---- |
| 1    | #123  | `feat/123-phase-1` | `…/phase-1` | #201 | frozen  | pin  |
| 2    | #123  | `feat/123-phase-2` | `…/phase-2` | —    | planned | 禁止 |

状态只用 `planned` / `dev` / `frozen` / `queued` / `merged` / `abandoned`；`frozen` 之后不再接受
代码改动。要改就回到 `dev`：已入队先 dequeue，改完重新整理、push、arm。

## 6. 2 个 dev 槽怎么排

1. 先排硬依赖链上的当前阶段——后面的阶段在等它合并。
2. 第二个槽按价值选：一个独立（无依赖）阶段，或对已冻结阶段的复核 / 验证。
3. 复核 / 验证发现问题只写评论或开 issue；修复回到写者槽，不在复核槽里改代码。
4. 槽空出来就启动下一个 planned 阶段，不要为了填满槽提前下硬依赖的阶段。

## 7. 子代理任务模板

派发时把下面整段填好；路径用绝对路径，不要让 agent 自己找主仓或别的 worktree。

```markdown
## 任务

phase <N>：<一句话目标>

## 工作区

- worktree：/absolute/path/to/worktree
- 分支：feat/<n>-phase-<N>（已存在，不要新建、不要切换）
- 基线：origin/main

## 文件边界

只改：

- <path/glob>
- <path/glob>
  不要改：bootstrap.lock、.github/workflows/、scripts/github/、nix/tools/、其他 worktree、其他 phase 的文件。

## 验收

- nix develop .#check -c vuna-fmt <改动路径>
- nix develop .#check -c vunac check --lib --app .
- nix develop .#check -c vuna-test --all --only <owner/family>
- <本 phase 特有的命令>

## 纪律

- commit 用 `type(scope): 中文描述`，一次提交只做一件事；不产生 merge commit。
- 不 push、不开/改 PR、不加 label、不跑 merge-queue.sh、不 teardown。
- 结束时返回：HEAD SHA、`git status --short`、跑过的命令与结果、没跑的项与原因。
```

## 8. 交接 checklist（代码冻结前）

- [ ] `git status --short` 只有预期改动，没有 `result*` / `.output` / `_scratch/` / 生成物。
- [ ] 无 `fixup!` / `squash!` / `WIP`，无 merge commit；提交按逻辑整理过。
- [ ] `nix develop .#check -c vuna-fmt --check <改动路径>`、`vunac check --lib --app .`、相关 suite 通过；没跑的要写明。
- [ ] 只动了台账里列出的文件边界；需要锚点前进时另开 `chore(bootstrap)`，不推到后续
      阶段。
- [ ] 分支从 `origin/main` 切出，且没有 base 到别的阶段分支。
- [ ] 报告含 SHA 与验证清单；编排者已审过 diff。
- [ ] 冻结动作完成：push、PR 打开（`--base main`）、已开启自动合并。

## 9. 失败与回滚

| 情况                                                          | 处理                                                                                                                                                                                                                                                              |
| ------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| PR 冲突（`mergeable=CONFLICTING` / `mergeStateStatus=DIRTY`） | 创建该 PR 的作者在它的 worktree 里 `git rebase origin/main` → 按语义解决（双方改动都保留）→ `git add` → `git rebase --continue` → 跑 `fmt` + `check .` + 该 area 的 suite → commit；编排者 `push --force-with-lease` 并重新开启自动合并。要整体还原用 `--abort`。 |
| 作者已结束或 worktree 已拆除                                  | 编排者或新子代理拿 PR 描述 + 冲突文件清单接手；禁止靠猜，禁止 `-X ours` / `-X theirs`。                                                                                                                                                                           |
| `bootstrap.lock` 冲突                                         | 不手选两侧：回到最新 `origin/main` 重新跑 `scripts/release/pin-bootstrap.sh` 生成后重排提交。                                                                                                                                                                     |
| 已冻结的阶段要改代码                                          | 已入队先 dequeue；改完重新整理、`push --force-with-lease`、重新开启自动合并。有硬依赖的下一阶段等它合并。                                                                                                                                                         |
| 队列把 PR 移出                                                | 看原因：冲突才动分支；检查失败就修；超时重新开启自动合并。                                                                                                                                                                                                        |
| PR 一直 `BEHIND`                                              | 正常，不动分支；队列会在最新 `main` 上重新验证。                                                                                                                                                                                                                  |
| 某阶段要撤掉                                                  | 关掉该阶段的 PR；worktree 保留到确认无未保存改动，再拆除。                                                                                                                                                                                                        |
| 整个阶段放弃                                                  | 关 PR、按需清理 worktree；不要把未完成的部分塞进别的阶段。                                                                                                                                                                                                        |

## 不要做的事

- 让阶段 agent push、开 PR 或跑 `merge-queue.sh`。
- 给 PR 建 stack / 用 `gh stack`：base 链不会被本仓库的合并队列正确处理。
- 在上一阶段没合并时，为有硬依赖的下一阶段开工写者。
- 为了「保持整齐」把无依赖的改动串成一条依赖链。
- 因为 `BEHIND` 就 rebase，或用手工 rebase 代替语义合并。

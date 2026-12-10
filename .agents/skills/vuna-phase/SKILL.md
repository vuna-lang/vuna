---
name: vuna-phase
description: 大任务拆 phase、串行 PR 推进时使用——orchestrator 协议、phase ledger、2 个 dev 槽、subagent 任务模板、交接与回滚。用户说「拆 phase」「大任务怎么排」「phase 串行推进」时加载。
---

# 大任务的 phase 流水线

把跨多个 PR 的大改动拆成有顺序的 phase，每 phase 一个分支、一个 worktree、一个 PR，
PR 一律 `--base main`。有硬代码依赖的 phase 串行——等前一个合并进 `main` 再开工；
没有依赖的 phase 并行。

机制细节（auto-merge 与合并队列的行为、门禁成本）在
[github.md](../../../docs/reference/process/github.md)「合并队列」；
本文件只管**怎么排班与交接**。

## 1. 并发上限（硬约束）

| 项 | 上限 |
| --- | --- |
| 正在开发的 agent（dev 槽） | 2 |

- 槽满就排队，不要压缩验证步骤来提速。
- 两个槽可以给两个独立（无依赖）的 phase，或一个写代码的 phase 加一个 review / 验证；
  review 不写代码。
- 有 phase 在等 CI 或等队列时不算占用写者；槽空出来就启动下一个 planned phase。

## 2. phase 生命周期

| 阶段 | 谁做 | 完成判据 |
| --- | --- | --- |
| 规划 | orchestrator | ledger 里有 phase、branch、worktree、文件边界、验收命令 |
| 开发 | phase agent（占 dev 槽） | 改动在指定 worktree 内，验证命令跑过并记录 |
| 代码冻结 | orchestrator | 提交整理完、push、PR 打开（`--base main`）、已 arm |
| 队列 | GitHub | required checks 全绿后进合并队列，在组合 head 上重跑门禁 |
| 合并 | GitHub | rebase 落 `main`；有硬依赖的下一 phase 这时才开工 |
| 收尾 | orchestrator | 主仓 `pull --ff-only`，teardown 该 phase 的 worktree 与本地分支 |

## 3. 什么时候拆 phase、串行还是并行

- **串行**：phase N+1 直接改 phase N 引入的模块、类型或接口，离开它无法编译 / 验证。
  等 phase N 合并进 `main`，再从 `origin/main` 切分支开 phase N+1。
- **并行**：两 phase 只共享 issue 或主题，代码上互不依赖——各自从 `origin/main` 切分支，
  两个 PR 同时推进。
- 拆分粒度看一个 phase 能否独立通过门禁并合进 `main`；不能就继续拆，不要靠后续 phase 补齐。
- 拆 phase 是「单个 PR 装不下」时的做法；能在一个 PR 内完整验收的工作不要按提交拆成串行小 PR
  （[workflow.md](../../rules/workflow.md)「提交聚焦，PR 完整」）。

## 4. orchestrator 协议

**远端写操作只有 orchestrator 做**：`git push`、`gh pr create` / `edit` / `merge`、label、
`merge-queue.sh arm/enqueue/dequeue`、worktree teardown。phase agent 只改代码、跑验证、commit。

每个 phase 一个 worktree、一个分支，分支一律从 `origin/main` 切：

```console
# 1) 每个 phase 在自己的 worktree 切分支（有硬依赖时等上一 phase 已合并）
git fetch origin
git -C <worktree-1> switch -c feat/123-phase-1 origin/main
git -C <worktree-2> switch -c feat/123-phase-2 origin/main

# 2) phase agent 返回 SHA：审 diff、git rebase -i 整理提交，确认验收命令
# 3) 代码冻结：开 PR（base 是 main）、arm、守候
git -C <worktree-1> push -u origin feat/123-phase-1
scripts/github/pr.sh open --body-file <body>        # 在 phase-1 worktree 内执行；默认守候

# 4) 合并后收尾：主仓 pull --ff-only，再 teardown 该 phase 的 worktree
```

- `Closes #N` 只放在真正关闭该 issue 的那个 PR，其余 phase 用 `Refs #N`，PR-only 的 phase
  加 `no-issue`。一个 issue 只被关闭一次。
- 冻结后改代码：重新整理、`push --force-with-lease`、重新 arm；已在队列里的先由 automerge
  显式 dequeue（只 disable auto-merge 不够），改完再 arm。
- 冲突按 §9 的归属处理：worker 解冲突，orchestrator push 并重新 arm。

## 5. phase ledger

orchestrator 维护一张表，会话内与每个 phase 的 PR 描述里保持同一行信息：

| phase | issue | branch | worktree | PR | 状态 | seed |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | #123 | `feat/123-phase-1` | `…/phase-1` | #201 | frozen | 轮换 |
| 2 | #123 | `feat/123-phase-2` | `…/phase-2` | — | planned | 禁止 |

状态只用 `planned` / `dev` / `frozen` / `queued` / `merged` / `abandoned`；`frozen` 之后不再接受
代码改动。要改就回到 `dev`：已入队先 dequeue，改完重新整理、push、arm。

## 6. 2 个 dev 槽怎么排

1. 先排硬依赖链上的当前 phase——后面的 phase 在等它合并。
2. 第二个槽按价值选：一个独立（无依赖）phase，或对已冻结 phase 的 review / 验证。
3. review / 验证发现问题只写评论或开 issue；修复回到写者槽，不在 review 槽里改代码。
4. 槽空出来就启动下一个 planned phase，不要为了填满槽提前下硬依赖的 phase。

## 7. subagent 任务模板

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
不要改：seed-ocaml/、.github/workflows/、scripts/github/、nix/tools/、其他 worktree、其他 phase 的文件。

## 验收
- nix run .#vuna -- fmt <改动路径>
- nix run .#vuna -- check --lib --app .
- nix run .#vuna-run-tests -- --only <owner/family>
- <本 phase 特有的命令>

## 纪律
- commit 用 `type(scope): 中文描述`，一次提交只做一件事；不产生 merge commit。
- 不 push、不开/改 PR、不加 label、不跑 merge-queue.sh、不 teardown。
- 结束时返回：HEAD SHA、`git status --short`、跑过的命令与结果、没跑的项与原因。
```

## 8. 交接 checklist（代码冻结前）

- [ ] `git status --short` 只有预期改动，没有 `result*` / `.output` / `_scratch/` / 生成物。
- [ ] 无 `fixup!` / `squash!` / `WIP`，无 merge commit；提交按逻辑整理过。
- [ ] `nix run .#vuna -- fmt --check <改动路径>`、`check .`、相关 suite 通过；没跑的要写明。
- [ ] 只动了 ledger 里列出的文件边界；改动 seed 闭包的 phase 在本 PR 内轮换两个种子，独立
      `chore(seed)`；不能把 rotation 推到后续 phase。
- [ ] 分支从 `origin/main` 切出，且没有 base 到别的 phase 分支。
- [ ] 报告含 SHA 与验证清单；orchestrator 已审过 diff。
- [ ] 冻结动作完成：push、PR 打开（`--base main`）、已 arm。

## 9. 失败与回滚

| 情况 | 处理 |
| --- | --- |
| PR 冲突（`mergeable=CONFLICTING` / `mergeStateStatus=DIRTY`） | 创建该 PR 的 worker 在它的 worktree 里 `git rebase origin/main` → 按语义解决（双方改动都保留）→ `git add` → `git rebase --continue` → 跑 `fmt` + `check .` + 该 area 的 suite → commit；orchestrator `push --force-with-lease` 并重新 arm。要整体还原用 `--abort`。 |
| worker 已结束或 worktree 已 teardown | orchestrator 或新 subagent 拿 PR 描述 + 冲突文件清单接手；禁止靠猜，禁止 `-X ours` / `-X theirs`。 |
| `seed-native/` 冲突 | 不参与语义合并：abort → 先 rebase 非 seed 提交 → `nix build .#vunac-native --out-link result-compiler && sh nix/seed/rotate-native.sh ./result-compiler/bin/vunac` → 独立 `chore(seed):` 提交。 |
| 已冻结的 phase 要改代码 | 已入队先 dequeue；改完重新整理、`push --force-with-lease`、重新 arm。有硬依赖的下一 phase 等它合并。 |
| 队列把 PR 移出 | 看原因：冲突才动分支；检查失败就修；超时重新 arm。 |
| PR 一直 `BEHIND` | 正常，不动分支；队列会在最新 `main` 上重新验证。 |
| 某 phase 要撤掉 | 关掉该 phase 的 PR；worktree 保留到确认无未保存改动，再 teardown。 |
| 整个 phase 放弃 | 关 PR、按需清理 worktree；不要把未完成的部分塞进别的 phase。 |

## 不要做的事

- 让 phase agent push、开 PR 或跑 `merge-queue.sh`。
- 给 PR 建 stack / 用 `gh stack`：base 链不会被本仓库的合并队列正确处理。
- 在上一 phase 没合并时，为有硬依赖的下一 phase 开工写者。
- 为了「保持整齐」把无依赖的改动串成一条依赖链。
- 因为 `BEHIND` 就 rebase，或用手工 rebase 代替语义合并。
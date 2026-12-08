---
name: vuna-pr
description: 在 vuna 仓库开、更新、合并 GitHub PR 时使用——开 PR 前的 rebase -i 提交整理、type/pkg/area 自动标签与 gates 计划、等待 pr/gates 门禁、auto-merge、串行 phase 的 PR 推进、冲突归属、worktree 收尾与 break-glass。用户说「开 PR」「提 PR」「走 PR 流程」「合并 PR」时加载。
---

# vuna 的 GitHub PR 流程

`main` 只读；所有改动经 PR 合入。规则背景见
[workflow.md](../../rules/workflow.md)，验证矩阵见 [verification.md](../../rules/verification.md)。

## 0. 前置检查

```console
git rev-parse --show-toplevel          # 必须在副 worktree
git branch --show-current              # 不能是 main
git status --short                     # 应为干净；脏就先提交或放 _scratch/
```

主工作区路径用 `git worktree list` 找 `[main]` 那一行。issue 可选：PR-only 改动加
`no-issue` 标签；需要追踪的复杂工作再按技能 `vuna-issue` 建/领并把状态设为 In progress。

如果 `main` 是红的（`gh issue list --label main-red --state open`），先按
[workflow.md §6](../../rules/workflow.md) 认领；已被别人认领就让出，不要另开修复 PR。
`nightly-red` 是 nightly 全量失败，不阻塞 PR；不需要为它暂停合并。

## 1. 开 PR 前：rebase + 整理提交

```console
git fetch origin
git rebase origin/main      # 可选：只为整理历史；不要求追上最新 main
git rebase -i origin/main
nix develop .#check -c vuna-dev checks run --group pr
```

- 用 `squash` / `fixup` 合并 WIP，`reword` 写清意图，按逻辑重排。
- 不允许残留 `fixup!` / `squash!` / `WIP`；**提交聚焦、PR 完整**——一个提交只做一件事，
  PR 则要能独立 review / 验证 / 回滚，通常含实现 + 测试 + 文档（+ `chore(seed)`），不要把
  一件工作切成串行碎片 PR（[workflow.md §3](../../rules/workflow.md)）。
- `chore(seed): ...` 保持独立提交，不压进特性提交。
- 整理完分支必须是线性的：`git rev-list --merges origin/main..HEAD` 无输出。
- 开 PR 后不要因为其他 PR 合入、自己变成 `BEHIND` 就反复 rebase；只有冲突才 rebase。

## 2. 推送并创建 PR

```console
scripts/github/pr.sh open --body-file /tmp/opencode/pr-body.md [--issue N | --no-issue]
```

- 标题默认取主提交的 Conventional Commits 标题，`--title` 覆盖；正文可以用全局技能
  `github-pr-create` 生成。
- `open` 校验副 worktree / 线性历史 / WIP 后执行 push、`gh pr create`、arm auto-merge；
  **默认守候到终态**（退出码见 §5）。交互时 `--no-wait`，只要结果用 `--no-wait --json`。
- push 前会预热 Cachix：`.#prewarm` 已在 `vuna-lang` 就跳过（`=== warm-cache … cached`），
  缺则本地 `nix build` + `cachix push`，让 PR 的 `build` job 直接取缓存。没有 `cachix` /
  写 token 时自动跳过，`--no-warm-cache` 可关闭。
- 描述必须包含 `.github/pull_request_template.md` 的「跑过 / 没跑」、seed 与后端影响；
  有关联 issue 时写 `Closes #N` 或 `Refs #N`，PR-only 改动加 `no-issue` 标签。
- 需要草稿时加 `--draft`；draft 不 arm 也不守候，ready 后用 `scripts/github/pr.sh wait <branch>`。

## 3. 门禁：自动计划，不手工选组

PR 的必需检查是 `pr / run` 与 `gates / run`。`pr-triage` 会根据标题与路径自动维护
`type:*`、`pkg:*`、`area:*`（`pkg` / `area` 只从改动路径派生，不复制关联 issue 的标签）；
`gates.yml` 按 tier 裁剪：PR 只跑 `fast + smoke`，合并队列再按本次 diff 加 `area` 切片。
完整 gate / e2e / growth / native 由 main push 与 nightly 承接，不需要手工加
`deep` / `suite`。

```console
nix run .#vuna-dev -- checks plan --profile pr type:bug pkg:compiler   # PR 会跑什么
nix run .#vuna-dev -- checks plan --profile merge type:bug pkg:compiler # 队列会跑什么
gh pr checks <n>                             # PR 自己的检查
scripts/github/merge-queue.sh status              # 队列位置 / 状态 / ETA
```

需要强制整组时先加标签，再手动重跑 `gates`（`gates` 不再由 `labeled` / `unlabeled`
触发，避免 triage 逐条补标签时取消最新 suite、把 required check 卡在 Expected，gh#399）：

```console
gh pr edit <n> --add-label deep
gh workflow run gates.yml --ref <branch>
```

| 标签 | 作用 |
| --- | --- |
| `deep` | 跑完整便宜门禁 |
| `suite` | 跑 tests-gate + tests-e2e |
| `browser` | 跑浏览器 smoke |
| `backend` | 提示先本地跑 `nix develop .#check -c vuna-dev checks run --group backends` / `nix run .#ci -- native`（矩阵本身只在定时 / 手动跑） |

`backend` / `native` 不进 PR 门禁，只在定时 / 手动跑；改后端时在 PR 里写清本地跑过哪些。
标签加错可以 `gh pr edit <n> --remove-label <name>`；手动重跑不会再取消正在跑的 suite。

## 4. 更新 PR

改动后重新整理，不要叠加脏提交：

```console
git commit -am "fix(scope): ..."
git fetch origin
git rebase -i origin/main
scripts/github/pr.sh warm          # 可选：先补 Cachix（docs/CI 改动通常是 cached，~1s）
git push --force-with-lease
```

force push 只对特性分支使用；`main` 受保护，永远不要对它 force push。更新 PR 不走
`pr.sh open`，所以预热要单独跑；不跑也只是让 CI 的 `build` job 冷构建一次。

- **冲突归属**：解冲突是创建该 PR 的 worker 的事——在它的 worktree 里 `git rebase origin/main`、
  按语义保留双方改动、跑 `fmt` + `check .` + 该 area 的 suite、commit；`push --force-with-lease`
  / 重新 arm / 盯队列由 orchestrator 做。worker 已结束或 worktree 已 teardown 时，orchestrator
  或新 subagent 拿 PR 描述 + 冲突文件清单接手；禁止靠猜，禁止 `-X ours` / `-X theirs`。
- 只有 `mergeable=CONFLICTING` / `mergeStateStatus=DIRTY` 才动分支；`BEHIND` 永远不 rebase。

## 5. 合并

非 draft、同仓库分支、无 `blocked` / `needs-info` / `wontfix` 的 PR 会自动打开
GitHub auto-merge；required checks 全绿后进入合并队列。队列在**最新 main + 队前 PR** 的
组合 head 上重跑 `pr / run` 与完整 `gates / run`，绿后自动 rebase 落 `main`。

```console
scripts/github/merge-queue.sh status
gh pr view <n> --json autoMergeRequest,labels,isDraft
```

- 只允许 rebase merge；不要用 squash / merge commit。
- **`BEHIND` 不是失败，不要 rebase**；队列会把 PR 排到最新 main 后面。只有冲突
  （`mergeable=CONFLICTING` / `mergeStateStatus=DIRTY`）时才动分支，归属见 §4。
- 需要 hold 时加 `blocked` / `needs-info` 或转 draft；automerge 会把已在队列里的 PR
  显式 dequeue（只 disable auto-merge 不够）。解除 hold 后会重新 arm。
- 队列把 PR 移除时先看原因：冲突才 rebase；检查失败就修；超时重新 arm。
- PR 全绿（`CLEAN`）却一直不进队列：GitHub 回归（[community#209348](https://github.com/orgs/community/discussions/209348)），
  已 arm 的 PR 在 checks 变绿后不会自动入队。`merge-queue-sweep.yml` 在每次 `ci` /
  `gates` 完成时扫描全部 open PR；手动用 `scripts/github/merge-queue.sh sweep [--dry-run]`
  或 `enqueue <n>`。`autoMergeRequest.mergeMethod` 恒为 `SQUASH`（规则集队列下 GitHub
  不接受显式方法），不是原因，不要靠 disable/enable 反复重 arm。
- PR 是 `BLOCKED` 且 `gates / run` 停在 Expected：最新 suite 被取消（gh#399）；sweep 会
  重跑最新 cancelled run。仍不恢复时 `gh workflow run gates.yml --ref <branch>`。
- 不要手动 merge 绕过 required checks；手动 `gh pr merge <n> --rebase` 只用于 break-glass
  或用户明确要求。
- 用 `scripts/github/merge-queue.sh dequeue <n>` 手动移出队列。
- 要阻塞等结果时用 `scripts/github/pr.sh wait [<pr|branch>] [timeout] [interval]`
  （省略目标 = 当前分支，`merge-queue.sh wait` 是同一个实现）：
  只读轮询（默认 10 秒），不 rebase、不改分支。它在**无法自行推进**的状态立即退出
  （冲突 2、检查失败 3、changes requested 4、被移出队列 5、draft 6、未 arm 7、
  hold 标签 8、超时 124），后台会话因此能继续；`BEHIND` / pending checks 才继续等。
  退出码 3 会带上失败的 check 名。不要在会话里临时写 `sleep` / `gh pr view` 循环，
  也不要让守候脚本替你重写分支。

## 6. 阶段流水线（串行 PR）

大改动拆 phase 时用。排班与 subagent 交接见技能 `vuna-phase`；合并队列的行为见
[github-workflow.md](../../../docs/reference/github-workflow.md)「合并队列」。

- **一个 phase 一个 worktree、一个 PR，一律 `--base main`**；分支从 `origin/main` 切。
- **拆 phase 的上限**：只针对单个 PR 装不下（review 不动、验证跑不完）的大改动；能在一个 PR 内
  完整验收的工作不要按提交拆成串行小 PR（[workflow.md §3](../../rules/workflow.md)）。
- **硬依赖串行**：phase N+1 改 phase N 引入的代码时，等 N 合并进 `main`，再从 `origin/main`
  切分支开 N+1。没有依赖的 phase 各自 `--base main` 并行，不要为了整齐造分支链。
- **并发**：2 个 dev 槽；远端写（push / PR / label / `merge-queue.sh` / teardown）只由
  orchestrator 做，phase agent 只改代码、跑验证、commit。
- **冻结** = 提交整理完 + push + PR 打开 + 已 arm，之后只等合并。冻结后要改代码：重新整理、
  `git push --force-with-lease`、重新 arm；已在队列里的先 dequeue。
- `Closes #N` 只放在真正关闭该 issue 的那个 PR；其余 phase 用 `Refs #N` 或 `no-issue`。
- **不要给 PR 建 stack**：base 链不会被本仓库的合并队列正确处理。
- 改动 seed 闭包的 phase 在该 phase 的 PR 内轮换两个种子，独立 `chore(seed): ...`；不推到后续 phase。

```console
git fetch origin
git switch -c feat/123-phase-1 origin/main     # 每个 phase 都从 origin/main 切
# …开发、整理提交…
scripts/github/pr.sh open --body-file <body>        # 在 phase worktree 内执行；默认守候到终态
```

## 7. seed 轮换 PR

- **改动 seed 闭包的 PR 必须在同一个 PR 内轮换两个种子**：先 `nix/seed/rotate.sh`（`seed-ocaml/`），
  再 `nix/seed/rotate-native.sh`（`seed-native/`）；两个轮换各自（或合并成一条）独立
  `chore(seed): ...` 提交，PR 加 `seed` 标签。seed 闭包是
  `packages/{vunac,base,compiler-base,ir,target-ocaml}/`；native 运行时的源码在
  `packages/vunac/app/Vuna/Target/Native/`，改动它时两个种子都会产生 diff。
  只改工具链 / 文档 / 夹具不轮换。
- 滞后不再是可接受的常态：合并前两个种子的 `diff` 都应为空。
- rebase 到最新 `origin/main` 时如果 `seed-ocaml/` 冲突：abort，先 rebase 非 seed 提交，再重新
  轮换两个种子（命令见 [bootstrap.md](../../../docs/reference/bootstrap.md)「种子轮换流程」）。
  **不要**手选 `seed-ocaml/` 冲突两侧。
- 合并用 rebase，保证 `chore(seed)` 独立落库；其他打开的 PR 不需要跟着 rebase，队列会在
  最新 `main` 上重新验证；只有 `seed-ocaml/` 冲突时才按上面的流程处理。

## 8. break-glass

`main` 的 ruleset 没有 bypass。CI 自身坏了导致无法合并时：

1. 先确认失败是 workflow / runner 问题，不是代码问题；
2. 用管理员权限临时把 ruleset 的 `enforcement` 设为 `disabled` 或临时移除 required check；
3. 修复后**立即**恢复 ruleset 并重跑 `scripts/github/github-branch-protection.sh`；
4. 在 PR 描述里记录临时变更与恢复时间。

不要用 `--admin` 合并绕过检查作为常规手段。

## 9. 汇报模板

```markdown
## PR
- 编号 / 链接：
- 分支 → main
- 提交：<sha> <subject> …
- 标签：type / pkg / area / 手动 gate
- 门禁：pr / run 绿；gates / run 绿或失败原因
- 状态：auto-merge 已 arm / 队列 position N / 已合并 <sha> / 已 hold（原因）
```
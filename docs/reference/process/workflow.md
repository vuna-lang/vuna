# 贡献流程：分支、提交、PR、合并

本页是仓库唯一的完整流程说明：开工、开发、提交整理、开 PR、门禁、合并、seed 轮换、
phase 推进与 break-glass。`.agents/skills/vuna-pr` 只保留 agent 的操作清单，
`.agents/rules/workflow.md` 只保留红线；两处都不再重复这里的步骤。

`main` 受保护：所有改动（源码、文档、`seed-native/` / `seed-native/` 轮换）都通过
GitHub Pull Request 合入。本地 `main` 只用于读取与 `git pull --ff-only`。

## 1. 开工

issue 可选：PR-only 的改动直接切分支，PR 加 `no-issue` 标签；需要追踪的复杂工作再按技能
`vuna-issue` 查重后创建/精炼，领取时 assign 给自己并把状态设为 In progress。

```console
gh issue edit <n> --add-assignee @me                                  # 有关联 issue 时
scripts/github/issue.sh status <n> in-progress
git fetch origin
git switch -c <type>/<slug> origin/main   # 在副 worktree 内
git config core.hooksPath .githooks       # devShell / direnv 会自动设置
```

- 分支名用 `<type>/<slug>`：`feat/`、`fix/`、`docs/`、`chore/`、`refactor/`、`test/`；
  关联 issue 时形如 `fix/123-slug`。也可以用 `gh issue develop <n> --name ... --checkout`。
- **所有改动都在副 worktree 内完成**（`~/.local/share/opencode/worktree/…` /
  `.local/worktrees/…`），主工作区只读；不要把提交 cherry-pick 回主仓。
- 分支不必追着 `main` rebase：合并队列会在最新 `main` + 队列前序 PR 的组合 head 上重新验证。
  只有 `mergeable=CONFLICTING` / `mergeStateStatus=DIRTY` 时才 `git rebase origin/main`；
  **`BEHIND` 永远不 rebase**。
- 冲突按语义合并，双方改动都保留；禁止 `-X ours` / `-X theirs`。冲突由创建该 PR 的 worker
  解决；`push --force-with-lease`、重新 arm、盯队列由 orchestrator 做。
- `seed-native/` 冲突不参与语义合并：abort → 先 rebase 非 seed 提交 → 重新轮换两个种子 →
  独立 `chore(seed):` 提交。不要手选冲突两侧。
- 历史必须**线性**：分支里不产生 merge 提交（`.githooks/pre-push` 会拒绝）。

## 2. 开发与本地验证

```console
nix develop .#check -c vunac check --lib --app .
nix develop .#check -c vuna-fmt <改动的文件/目录>
nix run .#vuna-run-tests -- --only <owner/family>
nix develop .#check -c vuna-test --profile pr --changed origin/main
```

按改动面选测试，矩阵见 [`docs/architecture.md`](../../architecture.md) 的「改一处 → 跑什么」与
[`verification.md`](../../../.agents/rules/verification.md)。不要为自测跑全量 `nix build` /
`checks` 门禁。临时探针、生成脚本、日志一律放 `_scratch/`（已 gitignore）。

## 3. 提交整理

提交信息用 `type(scope): 中文描述`；一次提交只做一件事，不把格式化、重命名、行为变更混在
一起。开 PR 前必须整理：

```console
git fetch origin
git rebase origin/main
git rebase -i origin/main
nix develop .#check -c vuna-test --profile pr --changed origin/main
```

- 用 squash / fixup 合并 WIP，reword 写清意图，按逻辑重排；分支里不允许残留
  `fixup!` / `squash!` / `WIP`。
- `seed-native/` / `seed-native/` 轮换独立成 `chore(seed): ...`，不与特性提交混在一起。
- 提交前门禁暂停：`.githooks/pre-commit` 默认不跑 fmt / lint / 自检，全仓口径由 CI 独占；
  本地需要跑一次时用 `VUNA_RUN_PRECOMMIT=1`（停用原因与恢复条件见 gh#1094）。
- 提交前 `git status --short` 不应出现 `result`、`.output`、`_scratch/`、`.local/`、
  `docs/api.html`、`docs/.generated/` 等生成物。

### 提交聚焦，PR 完整

- **提交是历史的原子单位**：一个提交只做一件事，便于单步 review、二分定位、单独 revert。
- **PR 是交付的完整单位**：实现、测试、文档与 `chore(seed)` 通常要在同一 PR 里才自洽。
- **单提交 PR 不是目标形态**：不要为「一件事」把完整改动按提交切成串行小 PR，那等于变相
  给 PR 建 stack（本仓库禁止）。
- **PR 边界**：缺了这块，`main` 上会留下半成品、不会被验证、或不能单独回滚吗？会 → 属于
  同一个 PR；不会 → 才拆。拆 phase 只针对单个 PR 装不下的改动。

## 4. 开 PR

```console
scripts/github/pr.sh open --body-file <file> [--issue N | --no-issue]
```

- `open` 校验副 worktree / 线性历史 / WIP，然后 push、建 PR、arm auto-merge。**本机不预热工具链，
  也不推二进制缓存**：缓存只由 CI 的 plan job 写入（[`_verify.yml`](../../../.github/workflows/_verify.yml)）。
- 之后默认**守候**到合并或需要人工处理的状态；交互时加
  `--no-wait`，只要结果用 `--no-wait --json`。
- 单独守候已有 PR 用 `scripts/github/pr.sh wait [<pr|branch>]`（省略 = 当前分支），不要手写
  `sleep` + `gh pr view` 循环。
- 描述按 [`.github/pull_request_template.md`](../../../.github/pull_request_template.md) 填写，
  必须写清 `Closes #N` / `Refs #N`、「跑过什么 / 没跑什么」、seed 与后端影响。文档改动还要
  勾「文档」一节。
- PR 标题与主提交一致（Conventional Commits）；正文覆盖整个 PR 的交付内容，不是最新那条提交。

## 5. 门禁

必需检查是 `verify / gate`（fmt + lint + 自检）与 `verify / gate`（PR 上按 `type` 与
`--changed` 的包图选择切片；`merge_group` 上跑完整 gate-shard + units + area）。
`pr-triage` 会自动维护 `type:*`、`kind` 与 `c:<pkg>` 标签，不需要手工加
`main` / `nightly` profile。

```console
nix develop .#check -c vuna-test --profile pr --plan --changed origin/main   # 预览本 PR 会跑哪些检查
gh pr checks <n>                                          # PR 自己的检查
scripts/github/pr.sh wait <n>                             # 守候到合并或失败
scripts/github/merge-queue.sh status                      # 队列位置 / 状态 / ETA
```

需要强制整组时再加 `main` / `nightly` profile，并用 `gh workflow run verify.yml --ref <branch>`
重跑。`backends` / `native` 不进 PR 门禁，只在定时 / 手动跑；改后端时本地先跑
`nix develop .#check -c vuna-test --profile pr --check vuna-tests-wasm --check vuna-tests-native` / `nix develop .#check-native -c vuna-test --profile pr --check vuna-native-conformance`，
并在 PR 描述里写清跑过哪些。分组与清单见
[`testing-gates.md`](../tooling/testing-gates.md)，选择规则见 [`github.md`](github.md)。

## 6. 合并与收尾

`main` 只允许 **rebase merge**（merge commit 与 squash 关闭）。非 draft、同仓库分支、无
`blocked` / `needs-info` / `wontfix` 的 PR 会自动打开 auto-merge；required checks 全绿后
进入合并队列，队列在最新 `main` + 队前 PR 的组合 head 上重跑完整 `verify / gate`，绿后自动
落 `main`：

```console
scripts/github/merge-queue.sh status
gh pr view <n> --json autoMergeRequest,labels,isDraft
git -C <MAIN_ROOT> pull --ff-only
~/.config/opencode/skills/worktree/scripts/worktree-teardown.sh --json \
  --main <MAIN_ROOT> --worktree <WORKTREE> --branch <BRANCH> --delete-branch
```

- 需要 hold 时加 `blocked` / `needs-info` 或转 draft；automerge 会把已在队列里的 PR 移出。
- **`BEHIND` 不是失败，不要为了追 `main` rebase**；只有冲突时才
  `git rebase origin/main && git push --force-with-lease`。
- 队列把 PR 移除时先看原因：冲突才 rebase；检查失败就修；超时重新 arm。
- 不要手动 merge 绕过 required checks；`gh pr merge <n> --rebase` 只用于 break-glass。
- 合并后主仓 `git pull --ff-only`，再按技能 `worktree` 的 teardown 清掉副 worktree 与本地分支。

## 7. seed 轮换

- **改动 seed 闭包的 PR 必须在同一个 PR 内轮换 `seed-native/`**
  （`nix/seed/rotate-native.sh`）。seed 闭包是 `packages/{shared,compiler}/` 的全部包（`packages/tools/` 永不进 seed），
  包含 `packages/compiler/vunac-native/lib/Vuna/Target/Native/`；只改工具链、文档或夹具不轮换。
- 轮换独立成 `chore(seed): ...` 提交，PR 加 `seed` 标签并优先合并。
- 版本发布 PR 用 `scripts/release/please.sh <version>` 生成：它同时 bump workspace 版本、
  轮换 seed、跑发布门禁并开 PR（口径见 [release.md](release.md) §7）。
- 合并前种子与当前源码的 `diff` 应为空；滞后不是可接受的常态。
- rebase 到最新 `origin/main` 时如果 `seed-native/` 冲突：abort，先 rebase 非 seed 提交，
  再重新轮换两个种子（命令见 [`bootstrap.md`](../compiler/bootstrap.md)「种子轮换流程」）。
- 合并用 rebase，保证 `chore(seed)` 独立落库；其他打开的 PR 不需要跟着 rebase。

## 8. 大任务拆 phase（串行 PR）

一个改动太大、单个 PR 装不下时，按 phase 推进：

- **并发**：同时最多 2 个开发中的 agent（或人）。
- **硬依赖串行**：后一 phase 直接改前一 phase 引入的代码时，等前一 phase 合并进 `main`，
  再从 `origin/main` 切分支。
- **无依赖并行**：各 phase 各自从 `origin/main` 切分支、开独立 PR。
- 一个 phase 一个 worktree、一个 PR，一律 `--base main`；分支之间没有 base 链。
- **冻结** = 提交整理完 + push + PR 打开 + base 是 `main` + 已 arm。冻结后只等合并；要改代码
  就重新整理、`push --force-with-lease` 并重新 arm。
- **远端写只有 orchestrator 做**：push / PR / label / `merge-queue.sh` / teardown；phase agent
  只改代码、跑验证、commit。
- `Closes #N` 只放在真正关闭该 issue 的那个 PR；其余 phase 用 `Refs #N` 或 `no-issue`。
- 改动 seed 闭包的 phase 在该 phase 的 PR 内轮换两个种子，独立成 `chore(seed): ...`，不推到
  后续 phase。

```console
git fetch origin
git -C <worktree-phase-1> switch -c feat/123-phase-1 origin/main
git -C <worktree-phase-2> switch -c feat/123-phase-2 origin/main   # 有硬依赖时等 phase 1 合并后再切
git push -u origin feat/123-phase-1
scripts/github/pr.sh open --body-file <body>          # 在 phase-1 worktree 内执行；默认守候
```

排班与 subagent 交接见技能 `vuna-phase`；不要给 PR 建 stack。

## 9. main 红灯

`main` push 的 `ci` 失败时，`main-red.yml` 会维护唯一的 `main-red` issue（失败追加、恢复绿
自动关闭）。`schedule` / 手动全量失败用独立的 `nightly-red`，只做可见性，不阻塞 PR。

- 开始修之前先 `gh issue list --label main-red --state open`。
- issue 已有 assignee 或状态 `In progress`：**不要开修复 PR**，在 issue / PR 里说明并让出。
- 没有认领：先评论 claim，再 `gh issue edit <n> --add-assignee @me` 与
  `scripts/github/issue.sh status <n> in-progress`。
- 修复 PR 写 `Closes #<n>` 并加 `main-red` 标签；`main-red-guard.yml` 会把第二个修复 PR
  加 `blocked` 并移出队列。
- `main` 还没绿时，不要给无关 PR arm auto-merge。

## 10. 分支保护与 break-glass

`main` 的 ruleset 由 `scripts/github/github-branch-protection.sh` 管理（幂等）：

```console
scripts/github/github-branch-protection.sh --dry-run   # 先看将写入的规则
scripts/github/github-branch-protection.sh
```

脚本默认启用合并队列（REBASE / HEADGREEN / min 2 / max 6 / wait 5）并关闭 strict
up-to-date；`--no-merge-queue` 回滚到 strict + 无队列。ruleset 没有 bypass。CI 自身坏了
导致无法合并时，临时停用 ruleset / 移除 required check，修复后立即恢复并重跑脚本；在 PR
描述里记录临时变更与恢复时间。不要把 `--admin` 合并当作常规手段。

## 不要做的事

- 直推 `main` / `master`，或对 `main` 执行 force push。
- 在 PR 合并前把提交 cherry-pick 回本地 `main`。
- 用主仓的编译器验证副 worktree 的源码：版本不匹配，会静默跑旧编译器。副 worktree 里用
  `nix develop .#check -c vunac` / `vuna-fmt` / `vuna-test` 这些原始二进制。
- 把「这次没超时 / CI 绿了」当成验证完成；本地能跑的检查先跑，跑不了要明说。
- 为了过 CI 手改 `seed-native/` / `seed-native/` 或其中的生成文件。
- 在提交信息 / PR 标题里写「update」「fix bug」这类无法回溯意图的描述。
- 因为 `BEHIND` 就 rebase，或手动 `gh pr merge --rebase` 绕过合并队列。
- 在 `main` 红灯时给无关 PR arm auto-merge，或无视已认领的 `main-red` issue 再开一个修复 PR。
- 让 phase agent 做远端写操作。
- 给 PR 建 stack / 用 `gh stack`。
- 把一件完整工作按提交拆成串行小 PR。
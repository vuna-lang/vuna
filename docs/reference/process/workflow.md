# 贡献流程：分支、提交、PR、合并

本页是仓库唯一的完整流程说明：开工、开发、提交整理、开 PR、门禁、合并、自举锚点更新、
phase 推进与 break-glass。`.agents/skills/vuna-pr` 只保留 agent 的操作清单，
`.agents/rules/workflow.md` 只保留红线；两处都不再重复这里的步骤。

`main` 受保护：所有改动（源码、文档、`bootstrap.lock`）都通过 GitHub Pull Request 合入。本地 `main` 只用于读取与 `git pull --ff-only`。

## 1. 开工

issue 可选：PR-only 的改动直接切分支，PR 加 `no-issue` 标签；需要追踪的复杂工作再按技能
`vuna-issue` 查重后创建/精炼，领取时 assign 给自己并把状态设为 In progress。

```console
gh issue edit <n> --add-assignee @me                                  # 有关联 issue 时
scripts/github/issue.sh status <n> in-progress
git fetch origin
git switch -c <type>/<slug> origin/main   # 在副 worktree 内
git config core.hooksPath .githooks       # 一次性；default shell 与 direnv 都不自动设置
```

- 分支名用 `<type>/<slug>`：`feat/`、`fix/`、`docs/`、`chore/`、`refactor/`、`test/`；
  关联 issue 时形如 `fix/123-slug`。也可以用 `gh issue develop <n> --name ... --checkout`。
- **所有改动都在副 worktree 内完成**（位置由运行时决定，用 `git worktree list` 识别主/副工作区），
  主工作区只读；收尾走 push 分支 → PR → 合并 → teardown，不要把提交 cherry-pick 回主仓。
- 分支不必追着 `main` rebase：合并队列会在最新 `main` + 队列前序 PR 的组合 head 上重新验证。
  只有 `mergeable=CONFLICTING` / `mergeStateStatus=DIRTY` 时才 `git rebase origin/main`；
  **`BEHIND` 永远不 rebase**。
- 冲突按语义合并，双方改动都保留；禁止 `-X ours` / `-X theirs`。冲突由创建该 PR 的 worker
  解决；`push --force-with-lease`、重新 arm、盯队列由 orchestrator 做。
- `bootstrap.lock` 由 `scripts/release/pin-bootstrap.sh` 生成，冲突时**重新生成**而不是手改
  （`bootstrap.lock` 的字段全是推导值）。
- 历史必须**线性**：分支里不产生 merge 提交（`.githooks/pre-push` 会拒绝）。

## 2. 开发与本地验证

```console
nix develop .#check -c vunac check --lib --app .
nix develop .#check -c vuna-fmt <改动的文件/目录>
nix develop .#check -c vuna-test --all --only <owner/family>
```

按改动面选测试，矩阵见 [`docs/architecture.md`](../../architecture.md) 的「改一处 → 跑什么」与
[`verification.md`](../../../.agents/rules/verification.md)。**完整 PR 门禁由 CI 在开 PR 后跑**；
本地只做改动面必要的验收，不要为自测跑全量 `nix build` / `checks` 门禁。需要复现 CI 时用
`nix develop .#check -c vuna-dev verify run --profile pr --changed origin/main`。临时探针、生成
脚本、日志一律放 `_scratch/`（已 gitignore）。

## 3. 提交整理

提交信息用 `type(scope): 中文描述`；一次提交只做一件事，不把格式化、重命名、行为变更混在
一起。开 PR 前必须整理：

```console
git fetch origin
git rebase origin/main
git rebase -i origin/main
```

- 本地只跑改动面必要的验收；完整 PR 门禁由 CI 在开 PR 后执行。
- 用 squash / fixup 合并 WIP，reword 写清意图，按逻辑重排；分支里不允许残留
  `fixup!` / `squash!` / `WIP`。
- `bootstrap.lock` 只在发布 PR 里由 CI 与 `vuna.toml` 一起写（同一个提交）；普通 PR 不动它。
- 提交前门禁：`.githooks/pre-commit` 只对 staged 的 `.vuna` / `.nix` 跑 fmt / lint / nixfmt
  （lint 只选 `packages/<region>/<pkg>/{lib,app}` 下的包源码，`tests/` 夹具是故意的反例）；
  全仓口径由 CI 的 `vuna-hygiene` 兜底。`VUNA_SKIP_HOOKS=1` 可显式跳过。
- 提交前 `git status --short` 不应出现 `result`、`.output`、`_scratch/`、`.local/`、
  `docs/api.html`、`docs/.generated/` 等生成物。

### 提交聚焦，PR 完整

- **提交是历史的原子单位**：一个提交只做一件事，便于单步 review、二分定位、单独 revert。
- **PR 是交付的完整单位**：实现、测试与文档通常要在同一 PR 里才自洽。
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
  必须写清 `Closes #N` / `Refs #N`、「跑过什么 / 没跑什么」、自举与后端影响。文档改动还要
  勾「文档」一节。
- PR 标题与主提交一致（Conventional Commits）；正文覆盖整个 PR 的交付内容，不是最新那条提交。

## 5. 门禁

必需检查是 `verify / gate`：PR 上按 `type` 与 `--changed` 的包图选择切片；合并队列
（`merge_group`）与 `main` push 各按 profile 跑对应集合。哪些切片只在 `main` / `bump` 跑，
见 [`testing-gates.md`](../tooling/testing-gates.md)。
`pr-triage` 会自动维护 `type:*`、`kind` 与 `c:<pkg>` 标签，不需要手工加
`main` / `bump` profile。

```console
nix develop .#check -c vuna-dev verify plan --profile pr --changed origin/main   # 可选：预览 CI 会跑哪些检查
gh pr checks <n>                                          # PR 自己的检查
scripts/github/pr.sh wait <n>                             # 守候到合并或失败
scripts/github/merge-queue.sh status                      # 队列位置 / 状态 / ETA
```

需要整组重跑时用 `gh workflow run verify.yml --ref <branch>`：手动 dispatch 执行 `bump` profile，
不能选 `main`。`backends` / `native` 不进 PR 门禁：wasm 矩阵在合并队列与 bump 跑，native conformance
只在 bump；改后端时本地先跑
`nix develop .#check -c vuna-dev verify run --profile pr --check vuna-tests-wasm` / `nix develop .#check-native -c vuna-dev verify run --profile pr --check vuna-native-conformance`，
并在 PR 描述里写清跑过哪些。分组与清单见
[`testing-gates.md`](../tooling/testing-gates.md)，选择规则见 [`github.md`](github.md)。

## 6. 合并与收尾

`main` 只允许 **rebase merge**（merge commit 与 squash 关闭）。非 draft、同仓库分支、无
`blocked` / `needs-info` 的 PR 会自动打开 auto-merge；required checks 全绿后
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

## 7. 自举锚点

- 仓库里没有编译器源码的生成物：stage 0 是 `bootstrap.lock` 指向的**已发布二进制**
  （`vunac-<version>-x86_64-linux.tar.zst`），nix 只校验 sha256 后解包。口径见
  [`bootstrap.md`](../compiler/bootstrap.md)。
- 锚点在**发布之后**由 `release.yml` 自动前进：发完 `v<version>` 后它把只改
  `bootstrap.lock` 的提交直推 main（管理员 PAT 过 ruleset bypass）。普通 PR 不动锚点。
- **不要手改 `bootstrap.lock`**：发布流程之外需要修复时用
  `scripts/release/pin-bootstrap.sh [VERSION]`（从该版本 Release 的 `SHA256SUMS` 取摘要）。
- 普通 PR 不必动锚点：硬要求只有「锚点能编译当前源码」。要用新语法 / 新 API 时，等含它的
  版本发布、锚点直推后再改（在那之前用 `-- BOOTSTRAP-TODO(<version>): …` 或 `TODO.md` 排期）。
- 版本发布分三段：`scripts/release/please.sh <version>` 开 **bump PR**（可审核发布说明与
  计划预览），门禁绿后直接 rebase 合并；`release.yml` 在**这个合并提交**上校验 bump proof、
  跑产物级验证，通过后才打 tag、发布，再把锚点直推 main（口径见
  [release.md](release.md) §7）。
- 合并用 rebase；锚点提交独立成一条 `chore(bootstrap): ...`。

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
- phase 需要更新锚点时，pin 独立成 `chore(bootstrap): ...` 提交，不推到后续 phase。

```console
git fetch origin
git -C <worktree-phase-1> switch -c feat/123-phase-1 origin/main
git -C <worktree-phase-2> switch -c feat/123-phase-2 origin/main   # 有硬依赖时等 phase 1 合并后再切
git push -u origin feat/123-phase-1
scripts/github/pr.sh open --body-file <body>          # 在 phase-1 worktree 内执行；默认守候
```

排班与 subagent 交接见技能 `vuna-phase`；不要给 PR 建 stack。

## 9. main 红灯

`main` push 的 `verify` 失败时，`main-red.yml` 会维护唯一的 `main-red` issue（失败追加、恢复绿
自动关闭）。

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
up-to-date；`--no-merge-queue` 回滚到 strict + 无队列。ruleset 保留 admin 角色 bypass（发布与
break-glass 用），普通改动没有 bypass。CI 自身坏了
导致无法合并时，临时停用 ruleset / 移除 required check，修复后立即恢复并重跑脚本；在 PR
描述里记录临时变更与恢复时间。不要把 `--admin` 合并当作常规手段。

## 不要做的事

- 直推 `main` / `master`，或对 `main` 执行 force push。
- 在 PR 合并前把提交 cherry-pick 回本地 `main`。
- 用主仓的编译器验证副 worktree 的源码：版本不匹配，会静默跑旧编译器。副 worktree 里用
  `nix develop .#check -c vunac` / `vuna-fmt` / `vuna-test` 这些原始二进制。
- 把「这次没超时 / CI 绿了」当成验证完成；本地能跑的检查先跑，跑不了要明说。
- 为了过 CI 手改 `bootstrap.lock`（它只有 `pin-bootstrap.sh` 一条更新路径）。
- 在提交信息 / PR 标题里写「update」「fix bug」这类无法回溯意图的描述。
- 因为 `BEHIND` 就 rebase，或手动 `gh pr merge --rebase` 绕过合并队列。
- 在 `main` 红灯时给无关 PR arm auto-merge，或无视已认领的 `main-red` issue 再开一个修复 PR。
- 让 phase agent 做远端写操作。
- 给 PR 建 stack / 用 `gh stack`。
- 把一件完整工作按提交拆成串行小 PR。
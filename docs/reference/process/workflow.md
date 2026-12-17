# 贡献流程：分支、提交、PR、合并

本页是仓库唯一的完整流程说明。`.agents/skills/vuna-pr` 只保留 agent 的操作清单，
`.agents/rules/workflow.md` 只保留红线；两处都不再重复这里的步骤。

`main` 受保护：所有改动（源码、文档、`bootstrap.lock`）都通过 PR 合入；本地 `main` 只用于读取与
`git pull --ff-only`。

## 1. 开工

issue 可选：PR-only 的改动直接切分支并加 `no-issue` 标签；需要追踪的工作按技能 `vuna-issue` 查重
后创建，领取时 assign 给自己并置 In progress。

```console
gh issue edit <n> --add-assignee @me                    # 有关联 issue 时
scripts/github/issue.sh status <n> in-progress
git fetch origin
git switch -c <type>/<slug> origin/main                 # 在副 worktree 内
git config core.hooksPath .githooks                     # 一次性
```

- 分支名 `<type>/<slug>`（`feat/` `fix/` `docs/` `chore/` `refactor/` `test/`），关联 issue 时形如
  `fix/123-slug`，也可以用 `gh issue develop <n> --name ... --checkout`。
- **改动只在副 worktree 内**（`git worktree list` 识别主 / 副工作区），主工作区只读；收尾走
  push → PR → 合并 → 拆除，不把提交 cherry-pick 回主仓。
- **`BEHIND` 永远不 rebase**：合并队列会在最新 `main` + 队前 PR 的组合 head 上重新验证；只有
  `mergeable=CONFLICTING` / `mergeStateStatus=DIRTY` 才 `git rebase origin/main`。
- 冲突按语义合并、双方改动都保留，禁止 `-X ours` / `-X theirs`。解冲突由作者在它的 worktree 里做；
  `push --force-with-lease`、重新 arm、盯队列由编排者做。`bootstrap.lock` 冲突用
  `scripts/release/pin-bootstrap.sh` 重新生成，不手选两侧。
- 历史必须线性：分支里不产生 merge 提交（`.githooks/pre-push` 拒绝）。

## 2. 开发、验证与提交

```console
nix develop .#check -c vunac check --lib --app .
nix develop .#check -c vuna-fmt <改动的文件/目录>
nix develop .#check -c vuna-test --all --only <owner/family>
```

按改动面选测试：矩阵见 [architecture.md](../../architecture.md)「改一处 → 跑什么」与
[verification.md](../../../.agents/rules/verification.md)。本地只做改动面必要的验收，完整 PR 门禁由
CI 在开 PR 后跑；需要复现时用
`nix develop .#check -c vuna-dev verify run --profile pr --changed origin/main`。临时探针、生成脚本、
日志一律放 `_scratch/`。副 worktree 里用 `nix develop .#check` 提供的原始二进制验证，不要用主仓的
编译器（版本不匹配会静默跑旧编译器）。

提交信息用 `type(scope): 中文描述`；开 PR 前 `git fetch origin && git rebase -i origin/main`：squash /
fixup 合并 WIP，reword 写清意图，按逻辑重排，不留 `fixup!` / `squash!` / `WIP`。

- **一次提交只做一件事**，便于单步复核、二分定位、单独 revert；不把格式化、重命名与行为变更混在
  一起。
- **PR 是交付的完整单位**：实现、测试与文档通常要在同一 PR 里才自洽。单提交 PR 不是目标形态——
  不要为「一件事」把完整改动按提交切成串行小 PR（那等于给 PR 建 stack，本仓库禁止）。边界问
  「缺了这块，`main` 上会留下半成品或不能单独回滚吗？」会 → 同一个 PR；不会 → 才拆。
- `bootstrap.lock` 只在发布 PR 里由 CI 与 `vuna.toml` 一起写（同一个提交）；普通 PR 不动它。
- 提交前门禁：`.githooks/pre-commit` 对 staged 文件跑统一格式化（`treefmt`，配置见根
  `treefmt.toml`）与 lint（lint 只选 `packages/<region>/<pkg>/{lib,app}`，`tests/` 夹具是故意的
  反例）；全仓口径由 CI 的 `vuna-hygiene` 兜底，`VUNA_SKIP_HOOKS=1` 可跳过。
- `git status --short` 不应出现 `result`、`.output`、`_scratch/`、`.local/`、`docs/api.html`、
  `docs/.generated/` 等生成物。

## 3. 开 PR

```console
scripts/github/pr.sh open --body-file <file> [--issue N | --no-issue]
```

- `open` 校验副 worktree / 线性历史 / WIP，然后 push、建 PR、arm auto-merge。本机不预热工具链也不
  推二进制缓存——写入者只有 CI 的 `plan` job（[`_verify.yml`](../../../.github/workflows/_verify.yml)）。
- 默认**守候**到合并或需要人工处理的状态；交互时加 `--no-wait`，只要结果用 `--no-wait --json`。
  守候已有 PR 用 `scripts/github/pr.sh wait [<pr|branch>]`（省略 = 当前分支），不要手写 `sleep` +
  `gh pr view` 循环。
- 描述按 [`.github/pull_request_template.md`](../../../.github/pull_request_template.md) 填写：
  `Closes #N` / `Refs #N`、「跑过什么 / 没跑什么」、自举与后端影响，文档改动还要勾「文档」一节。
- PR 标题与主提交一致（Conventional Commits），正文覆盖整个 PR 的交付内容，不是最新那条提交。

## 4. 门禁

必需检查是 `verify / gate`：PR 上按 profile 与 `--changed` 的包图选切片，合并队列与 main push 各按
profile 跑对应集合；PR 不带类型 / kind / 包归属标签。profile、预算与切片规则见
[verify.md](../tooling/verify.md)，事件与队列见 [github.md](github.md)。

```console
nix develop .#check -c vuna-dev verify plan --profile pr --changed origin/main   # 预览 CI 会跑什么
gh pr checks <n>                                          # PR 自己的检查
scripts/github/pr.sh wait <n>                             # 守候到合并或失败
scripts/github/merge-queue.sh status                      # 队列位置 / 状态 / ETA
```

`backends` / `native` 不进 PR 门禁：wasm 矩阵在合并队列与 bump 跑，native conformance 只在 bump；
改后端时本地先跑
`nix develop .#check -c vuna-dev verify run --profile pr --check vuna-tests-wasm` /
`nix develop .#check-native -c vuna-dev verify run --profile pr --check vuna-native-conformance`，并在
PR 描述里写清跑过哪些。整组重跑用 `gh workflow run verify.yml --ref <branch>`（手动 dispatch 执行
`bump` profile，不能选 `main`）。

## 5. 合并与收尾

`main` 只允许 **rebase merge**（merge commit 与 squash 关闭）。非 draft、同仓库分支、无 `blocked` /
`needs-info` 的 PR 自动开 auto-merge；required checks 全绿后进合并队列，绿后自动落 `main`。

```console
scripts/github/merge-queue.sh status
gh pr view <n> --json autoMergeRequest,labels,isDraft
git -C <MAIN_ROOT> pull --ff-only
~/.config/opencode/skills/worktree/scripts/worktree-teardown.sh --json \
  --main <MAIN_ROOT> --worktree <WORKTREE> --branch <BRANCH> --delete-branch
```

- 需要暂缓时加 `blocked` / `needs-info` 或转 draft（automerge 会把已在队列里的 PR 移出）。
- 队列移除 PR 时看原因：冲突才 rebase，检查失败就修，超时重新开启自动合并。
- 不要手动 merge 绕过 required checks；`gh pr merge <n> --rebase` 只用于 break-glass。
- 合并后主仓 `git pull --ff-only`，按技能 `worktree` 清掉副 worktree 与本地分支。

## 6. 自举锚点

stage0 是 `bootstrap.lock` 指向的**已发布二进制**，nix 只校验 sha256 后解包；口径见
[bootstrap.md](../compiler/bootstrap.md)。锚点在**发布之后**由 `release.yml` 把只改 `bootstrap.lock` 的
提交直推 main（管理员 PAT 过 ruleset bypass），普通 PR 不动它。

- **不要手改 `bootstrap.lock`**：发布流程之外要修时用 `scripts/release/pin-bootstrap.sh [VERSION]`。
- 硬要求只有「锚点能编译当前源码」：要用新语法 / 新 API，等含它的版本发布、锚点前进后再改；在那
  之前用 `-- BOOTSTRAP-TODO(<version>): …` 或 `TODO.md` 排期（[release.md](release.md) §5）。
- 发布分三段：`scripts/release/please.sh <version>` 开 bump PR，绿后入合并队列（`merge_group` 上跑
  全量门禁并产出 proof）；`release.yml` 在**落地提交**上校验 proof、构建产物、打 tag，然后直推锚点
  （[release.md](release.md) §7）。锚点提交独立成一条 `chore(bootstrap): ...`。

## 7. 大任务拆阶段（串行 PR）

单个 PR 装不下时按阶段推进：

- **并发**：同时最多 2 个开发中的 agent（或人）。
- **硬依赖串行**：后一阶段直接改前一阶段引入的代码时，等前一阶段合并进 `main` 后再从 `origin/main`
  切分支；无依赖则各阶段各自从 `origin/main` 切。
- 一个阶段一个 worktree、一个 PR，一律 `--base main`，分支之间没有 base 链。
- **冻结** = 提交整理完 + push + PR 打开 + base 是 `main` + 已 arm；要改代码就重新整理、
  `push --force-with-lease` 并重新 arm。
- **远端写只有编排者做**（push / PR / label / `merge-queue.sh` / 拆除）；阶段 agent 只改代码、跑
  验证、commit。
- `Closes #N` 只放在真正关闭该 issue 的 PR；其余阶段用 `Refs #N` 或 `no-issue`。阶段需要更新锚点时
  pin 独立成 `chore(bootstrap): ...` 提交。

```console
git fetch origin
git -C <worktree-phase-1> switch -c feat/123-phase-1 origin/main
git -C <worktree-phase-2> switch -c feat/123-phase-2 origin/main   # 有硬依赖时等 phase 1 合并
git push -u origin feat/123-phase-1
scripts/github/pr.sh open --body-file <body>          # 在 phase-1 worktree 内执行；默认守候
```

排班与子代理交接见技能 `vuna-phase`；不要给 PR 建 stack。

## 8. main 红灯与 break-glass

`main` push 的 `verify` 失败时，`main-red.yml` 维护唯一的 `main-red` issue（失败追加、恢复绿自动
关闭）。`main` 没绿时不要给无关 PR arm auto-merge。

1. 先 `gh issue list --label main-red --state open`。已有 assignee 或 In progress 时**不要开修复
   PR**，在 issue / PR 里说明并让出。
2. 没有认领：先评论 claim，再 `gh issue edit <n> --add-assignee @me` 与
   `scripts/github/issue.sh status <n> in-progress`。
3. 修复 PR 写 `Closes #<n>` 并加 `main-red` 标签；`main-red-guard.yml` 会把第二个修复 PR 加
   `blocked` 并移出队列。

ruleset 由 `scripts/github/github-branch-protection.sh` 幂等管理（默认合并队列 REBASE / HEADGREEN /
min 2 / max 6 / wait 5，关闭 strict up-to-date），保留 admin bypass 供发布与 break-glass 用。CI 自身
坏了导致无法合并时，临时停用 ruleset / 移除 required check，修复后立即恢复并重跑脚本，在 PR 描述里
记录临时变更与恢复时间；不要把 `--admin` 合并当常规手段。

```console
scripts/github/github-branch-protection.sh --dry-run   # 先看将写入的规则
scripts/github/github-branch-protection.sh
```

# 贡献流程

`main` 受保护：所有改动（源码、文档、`seed-ocaml/` 轮换）都通过 GitHub Pull Request 合入。
本地 `main` 只用于读取与 `git pull --ff-only`。

更细的 agent 规则在 [`.agents/rules/`](.agents/rules/)，PR 操作手册在
[`.agents/skills/vuna-pr/SKILL.md`](.agents/skills/vuna-pr/SKILL.md)，issue / 标签 /
门禁 / 合并队列的完整说明在 [docs/reference/github-workflow.md](docs/reference/github-workflow.md)。

## 1. 准备

issue 可选：PR-only 的改动直接切分支，PR 加 `no-issue` 标签；需要追踪的复杂工作再按
[`.agents/skills/vuna-issue/SKILL.md`](.agents/skills/vuna-issue/SKILL.md) 查重后创建/精炼，
领取时 assign 给自己并把状态设为 In progress（`scripts/github/issue.sh status <n> in-progress`）。

```console
gh issue edit <n> --add-assignee @me                                  # 有关联 issue 时
scripts/github/issue.sh status <n> in-progress
git fetch origin
git switch -c <type>/<slug> origin/main
git config core.hooksPath .githooks   # devShell / direnv 会自动设置
cachix use vuna-lang                  # 可选：不受信环境手动加缓存（受信环境由 flake.nix 声明）
```

`flake.nix` 的 `nixConfig` 已声明 `vuna-lang`；受信用户（`trusted-users`）或启用
`accept-flake-config` 的环境自动命中，无需执行 `cachix use`。不受信环境仍按上面的命令手动加。

缓存是公开只读的：CI 的写入者只推工具链包，`checks.*` 不推也不能被 substitute；
完整策略见 [docs/reference/github-workflow.md](docs/reference/github-workflow.md#二进制缓存)。

- 分支名用 `<type>/<slug>`：`feat/`、`fix/`、`docs/`、`chore/`、`refactor/`、`test/`；
  关联 issue 时形如 `fix/123-slug`。也可以用 `gh issue develop <n> --name ... --checkout`。
- 本地开发建议放独立 worktree：`~/.local/share/opencode/worktree/…` 或 `.local/worktrees/…`。

## 2. 开发与本地验证

```console
nix run .#vuna -- check --lib --app .
nix run .#vuna -- fmt <改动的文件/目录>
nix run .#vuna-run-tests -- --only <owner/family>
nix develop .#check -c vuna-dev checks run --group pr
```

按改动面选测试，矩阵见 [`docs/architecture.md`](docs/architecture.md) 的「改一处 → 跑什么」与
[`.agents/rules/verification.md`](.agents/rules/verification.md)。临时探针放 `_scratch/`（已 gitignore）。

## 3. 提交与整理

提交信息用 `type(scope): 中文描述`，一次提交只做一件事；`seed-ocaml/` 轮换独立成
`chore(seed): ...`。开 PR 前必须整理分支：

```console
git fetch origin
git rebase origin/main
git rebase -i origin/main
nix develop .#check -c vuna-dev checks run --group pr
```

用 squash / fixup 合并 WIP，reword 写清意图；**PR 分支里不允许 `fixup!` / `squash!` / `WIP`
提交，也不允许 merge commit**（`.githooks/pre-push` 会拒绝 merge commit 和直推 `main`）。

`.githooks/pre-commit` 会跑全仓库 `fmt --check`、`lint --max-warnings 0`、`check --lib --app .`。
`chore(seed):` 轮换这类刚重建过整链的提交用 `VUNA_SKIP_HOOKS=1`；不要用 `--no-verify`
掩盖真正失败。

## 4. 开 PR

```console
scripts/github/pr.sh open --body-file <file> [--issue N | --no-issue]
```

`open` 会校验副 worktree / 线性历史 / WIP，然后在 push 前检查 `.#prewarm` 是否已在 Cachix
`vuna-lang`：缺则本地 `nix build` + `cachix push`，已在则跳过（~1s）。这一步让 PR 的
`build` job 直接从缓存取，省掉冷构建；没有 `cachix` 或写 token 时自动跳过，`--no-warm-cache`
可关闭。之后 push、建 PR、arm auto-merge，并默认守候到合并或需要人工处理的状态；交互时加
`--no-wait`。单独守候已有 PR 用 `scripts/github/pr.sh wait [<pr|branch>]`，不要手写 `sleep` 循环。

描述按 [`.github/pull_request_template.md`](.github/pull_request_template.md) 填写，必须写清
`Closes #N` / `Refs #N`、「跑过什么 / 没跑什么」、seed 与后端影响。

PR 的粒度是**完整交付**而不是一个提交：提交聚焦（一次一件事），PR 则要能独立 review / 验证 /
回滚，通常含实现 + 测试 + 文档（+ `chore(seed)`）。不要把一件工作按提交拆成串行小 PR，
理由见 [workflow.md §3](.agents/rules/workflow.md)「提交聚焦，PR 完整」。

## 5. PR 门禁

必需检查是 `pr / run`（fmt + lint + 自检）与 `gates / run`（PR 上按 `type` + `pkg` /
`area` 选择切片；`merge_group` 上跑完整 `gate-shard-0..3 + units` + area）。`pr-triage`
会自动维护 type / pkg / area 标签，不需要手工加 `deep` / `suite`：

```console
nix run .#vuna-dev -- checks plan type:bug pkg:compiler   # 预览本 PR 会跑哪些检查
gh pr checks <n>                             # PR 自己的检查
scripts/github/pr.sh wait <n>                     # 守候到合并或失败；失败时带 check 名
scripts/github/merge-queue.sh status              # 队列位置 / 状态 / ETA
```

需要强制整组时再加 `deep` / `suite` / `browser`。`backends` / `native` 不进 PR 门禁，
只在定时 / 手动跑；改后端时本地先跑 `nix develop .#check -c vuna-dev checks run --group backends` / `nix run .#ci -- native`，并在 PR 描述里写清
跑过哪些。
分组与清单见 [`docs/reference/testing-checks.md`](docs/reference/testing-checks.md)，
选择规则见 [`docs/reference/github-workflow.md`](docs/reference/github-workflow.md)。

## 6. 合并

`main` 只允许 **rebase merge**（merge commit 与 squash 关闭）。非 draft、同仓库分支、无
`blocked` / `needs-info` / `wontfix` 的 PR 会自动打开 auto-merge；required checks 全绿后
进入合并队列，队列在最新 `main` + 队前 PR 的组合 head 上重跑完整 `gates / run`，绿后自动
落 `main`：

```console
scripts/github/merge-queue.sh status
gh pr view <n> --json autoMergeRequest,labels,isDraft
```

需要 hold 时加 `blocked` / `needs-info` 或转 draft；automerge 会把已在队列里的 PR 移出。
**`BEHIND` 不是失败，不要为了追 `main` rebase**；只有冲突时才
`git rebase origin/main && git push --force-with-lease`。不要对 `main` force push，也不要
手动 merge 绕过 required checks。合并后：

```console
git -C <MAIN_ROOT> pull --ff-only
```

## 7. seed 轮换

- **改动 seed 闭包的 PR 必须在同一个 PR 内轮换两个种子**：先 `seed-ocaml/`（`nix/seed/rotate.sh`），
  再 `seed-native/`（`nix/seed/rotate-native.sh`）。seed 闭包是
  `packages/{vunac,base,compiler-base,ir,target-ocaml}/` 的源码；native 运行时的源码在
  `packages/vunac/app/Vuna/Target/Native/`，改动它时两个种子都会产生 diff。
  只改工具链、文档或夹具不轮换。
- 两个轮换都独立成 `chore(seed): ...` 提交（可以合并成一条），PR 加 `seed` 标签并优先合并。
- 滞后报告不再是可接受的常态：合并前两个种子与当前源码的 `diff` 都应为空。
- rebase 到最新 `origin/main` 时如果 `seed-ocaml/` 冲突：abort，先 rebase 非 seed 提交，再重新轮换
  两个种子（命令见 [bootstrap.md](docs/reference/bootstrap.md)）。**不要手选 `seed-ocaml/` 冲突两侧。**
- 合并用 rebase，保证 `chore(seed)` 独立落库；其他打开的 PR 不需要跟着 rebase，队列会在
  最新 `main` 上重新验证；只有 `seed-ocaml/` 冲突时才按上面的流程处理。

## 8. 大改动拆 phase（串行 PR）

一个改动太大、要拆成多个 PR 时，按 phase 推进：

- 同时最多 2 个开发中的 agent（或人）。
- **硬依赖串行**：后一 phase 直接改前一 phase 引入的代码时，等前一 phase 合并进 `main`，
  再从 `origin/main` 切分支。
- **无依赖并行**：各 phase 各自从 `origin/main` 切分支、开独立 PR。
- 每 phase 一个 worktree、一个 PR，一律 `--base main`；分支之间没有 base 链。

```console
git fetch origin
git -C <worktree-phase-1> switch -c feat/123-phase-1 origin/main
git -C <worktree-phase-2> switch -c feat/123-phase-2 origin/main   # 有硬依赖时等 phase 1 合并后再切
# …各 phase 开发、整理提交…
git push -u origin feat/123-phase-1
scripts/github/pr.sh open --body-file <body>          # 在 phase-1 worktree 内执行；默认守候
# 合并后主仓 pull --ff-only，再 teardown 该 phase 的 worktree
```

- `Closes #N` 只放在真正关闭该 issue 的那个 PR；其余 phase 用 `Refs #N` 或 `no-issue`。
- 每个 phase 只要改动 seed 闭包，就在该 phase 的 PR 内轮换两个种子，独立 `chore(seed): ...`；
  不把 rotation 推到后续 phase。
- 不要给 PR 建 stack：base 链不会被本仓库的合并队列正确处理。

**冲突归属**：冲突由创建该 PR 的 worker 解决——在它的 worktree 里 `git rebase origin/main`，
按语义保留双方改动，跑 `fmt` + `check --lib --app .` + 该 area 的 suite，提交；`push --force-with-lease`
/ 重新 arm / 盯队列由 orchestrator 做。worker 已结束或 worktree 已 teardown 时，接手者拿
PR 描述 + 冲突文件清单处理，不要靠猜，不要 `-X ours` / `-X theirs`。`seed-ocaml/` 冲突不参与语义
合并：abort → 先 rebase 非 seed 提交 → 重新 `sh nix/seed/rotate.sh ./result-compiler/bin/vunac` → 独立
`chore(seed):` 提交。`BEHIND` 不动分支。

完整说明见 [docs/reference/github-workflow.md](docs/reference/github-workflow.md)「合并队列」，
agent 的排班与交接见技能 [`vuna-phase`](.agents/skills/vuna-phase/SKILL.md)。

## 9. 分支保护与 break-glass

`main` 的 ruleset 由 `scripts/github/github-branch-protection.sh` 管理（幂等）：

```console
scripts/github/github-branch-protection.sh --dry-run   # 先看将写入的规则
scripts/github/github-branch-protection.sh --consolidate
```

脚本默认启用合并队列（REBASE / HEADGREEN / min 2 / max 6 / wait 5）并关闭 strict
up-to-date；`--no-merge-queue` 回滚到 strict + 无队列。ruleset 没有 bypass。CI 自身坏了
导致无法合并时，临时停用 ruleset / 移除 required check，修复后立即恢复并重跑脚本；在 PR
描述里记录临时变更与恢复时间。不要把 `--admin` 合并当作常规手段。
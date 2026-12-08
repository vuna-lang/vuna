# 工作流：开工 → 开发 → 提交整理 → PR → 合并

这是 vuna 仓库的固定流程。**任何时候都成立**，与具体改哪个模块无关。
`main` 只读：所有改动（源码、文档、seed 轮换）都经 GitHub PR 合入；本地 `main`
只用于读取与 `git pull --ff-only`。

## 1. 开工：从 `origin/main` 切分支（issue 可选）

**issue 不是开工前置**：PR-only 的改动直接切分支，PR 加 `no-issue` 标签即可。
需要追踪的复杂工作（epic 子任务、多轮验收）再按技能 `vuna-issue` 查重后创建/精炼，
领取时 assign 给自己并把状态设为 In progress（`scripts/github/issue.sh status <n> in-progress`）。

```console
gh issue edit <n> --add-assignee @me                                  # 有关联 issue 时
scripts/github/issue.sh status <n> in-progress
git fetch origin
git switch -c <type>/<slug> origin/main   # 在副 worktree 内
```

- 分支名用 `<type>/<slug>`：`feat/`、`fix/`、`docs/`、`chore/`、`refactor/`、`test/`；
  关联 issue 时形如 `fix/123-slug`。能用 GitHub 关联分支时用
  `gh issue develop <n> --name <type>/<n>-<slug> --checkout`。
- **所有改动都在副 worktree 内完成**（`~/.local/share/opencode/worktree/…` /
  `.local/worktrees/…`），主工作区只读；**不要**再把提交 cherry-pick 回主仓。
- 分支不必追着 `main` rebase：合并队列会在最新 `main` + 队列前序 PR 的组合 head 上
  重新验证。只有 `mergeable=CONFLICTING` / `mergeStateStatus=DIRTY`，或需要基于新 `main`
  调试时才 `git rebase origin/main`；**`BEHIND` 永远不 rebase**。冲突**按语义合并、双方改动
  都保留**，不要 `-X ours` / `-X theirs` 整片丢对方变更。
- **冲突归属**：解冲突是创建该 PR 的 worker 的事——在它的 worktree 里 `git rebase origin/main`、
  按语义保留双方改动、跑 `fmt` + `check .` + 该 area 的 suite、commit；`push --force-with-lease`
  / 重新 arm / 盯队列由 orchestrator 做。worker 已结束或 worktree 已 teardown 时，orchestrator
  或新 subagent 拿 PR 描述 + 冲突文件清单接手；禁止靠猜、禁止 `-X ours` / `-X theirs`。
- `seed-ocaml/` 冲突不参与语义合并：abort → 先 rebase 非 seed 提交 → 重新
  `sh nix/seed/rotate.sh ./result-compiler/bin/vunac` → 独立 `chore(seed):` 提交。
- 开 PR 时可以 rebase 一次得到干净的历史；**PR 打开后不要因为其他 PR 合入就反复 rebase**，
  队列会处理顺序。
- 历史必须**线性**：分支里不产生 merge 提交（`.githooks/pre-push` 会拒绝）。
- rebase 后按需重建本地编译器（需要固定二进制时 `nix build .#vuna --out-link result`，否则
  直接用 `nix run .#vuna -- <subcommand>`），先跑 `nix run .#vuna -- check .` 与相关 suite 再继续。

## 2. 开发：小步 + 本地验证

- 改完**立即**用小范围验证（`nix run .#vuna -- <subcommand>`；矩阵见
  [verification.md](verification.md)）；不要为自测跑全量 `nix build` / `checks` 门禁。
- 代码改动后跑 `nix run .#vuna -- fmt <改动的文件/目录>`，让格式差异不混进功能 diff。
- 临时探针、生成脚本、日志一律放 `_scratch/`（已 gitignore）；`git status` 里出现探针
  文件就是违反纪律。
- 想清楚改动属于哪个包/子系统；跨包的顺带重构优先拆成独立提交。

## 3. 提交整理：开 PR 前必须 `rebase -i`

```console
git fetch origin
git rebase origin/main
git rebase -i origin/main
nix develop .#check -c vuna-dev checks run --group pr
```

- 用 squash / fixup 合并 WIP，reword 写清意图，按逻辑重排；**开 PR 前分支里不允许
  `fixup!` / `squash!` / `WIP` 提交**。
- **一次提交只做一件事**；不要把格式化、重命名、行为变更混在一起。
- **seed rotation 必须独立成 `chore(seed): ...`**，不与特性提交混在一起。
- 提交信息格式见技能 `vuna-commits`（`type(scope): 中文描述`）。
- **提交前门禁**由 `.githooks/pre-commit` 执行（全仓库 `fmt --check` / `lint --max-warnings 0` /
  `check .`）；`chore(seed):` 轮换这类刚重建过整链的提交用 `VUNA_SKIP_HOOKS=1` 跳过，
  别用 `--no-verify` 掩盖真正失败。
- 提交前检查 `git status --short`：不应出现 `result`、`.output`、`_scratch/`、`.local/`、
  `docs/api.html`、`docs/.generated/` 等生成物。
- **改动 seed 闭包的 PR 必须同 PR 轮换两个种子**：先 `seed-ocaml/`（`nix/seed/rotate.sh`），
  再 `seed-native/`（`nix/seed/rotate-native.sh`）。**禁止手改**这两个目录。
- **禁止手改 `seed-ocaml/`**：它只能由 `sh nix/seed/rotate.sh ./result-compiler/bin/vunac` 轮换（先
  `nix build .#vunac-ocaml --out-link result-compiler` 固定二进制）。

### 提交聚焦，PR 完整

- **提交是历史的原子单位**：一个提交只做一件事（格式化、重命名、行为变更不混），便于单步
  review、二分定位、单独 revert。这条是提交的**下限**，不约束 PR 的粒度。
- **PR 是交付的完整单位**：一个 PR 应能独立 review、独立验证、独立回滚。实现、测试、文档与
  `chore(seed)` 轮换通常要在同一 PR 里才自洽（两个种子必须在同一 PR 内轮换就是这个道理）。
- **单提交 PR 不是目标形态**：改动本身就完整时，单提交 PR 正常；但不要为「一件事」把完整
  改动按提交切成串行小 PR——那等于变相给 PR 建 stack（本仓库禁止）。
- **PR 边界**：缺了这块，`main` 上会留下半成品、不会被验证、或不能单独回滚吗？会 → 属于同一个
  PR；不会 → 才拆。拆 phase 只针对单个 PR 装不下的改动（技能 `vuna-phase`）。
- 成本：每个 PR 一次 `pr / run` + `gates / run` + 队列往返 + Cachix 预热 + review 上下文重建；
  碎片化把延迟乘以 PR 数。

## 4. 推送与 PR

```console
scripts/github/pr.sh open --body-file <file> [--issue N | --no-issue]
```

- `open` 校验副 worktree / 线性历史 / WIP，然后 push、建 PR、arm auto-merge，并**默认守候**
  到合并或需要人工处理的状态；交互时加 `--no-wait`，只要结果用 `--no-wait --json`。
- 单独守候已有 PR 用 `scripts/github/pr.sh wait [<pr|branch>]`（省略 = 当前分支）。退出码与诊断见
  [tooling.md §9](../../docs/reference/tooling.md)；**不要**另写 `sleep` + `gh pr view` 循环。
- PR 标题与主提交一致（Conventional Commits）；描述按
  [`.github/pull_request_template.md`](../../.github/pull_request_template.md) 写清
  「跑过 / 没跑」、seed 与后端影响。标题取主提交，正文覆盖整个 PR 的交付内容，不是最新那条提交。
  有关联 issue 时描述含 `Closes #N` 或 `Refs #N`；PR-only 改动加 `no-issue` 标签。
- PR 的必需检查是 `pr / run`（fmt + lint + 自检）与 `gates / run`（PR 上是按 `type` +
  `pkg` / `area` 自动选择的切片；在 `merge_group` 上是完整 gate-shard + units + area）。
  `pr-triage` 自动维护 type / pkg / area 标签，不再手工加 `deep` / `suite`；需要强制整组时
  再加 `deep` / `suite` / `browser`。
- PR 已经有提交后再改动：用 `git rebase -i origin/main` 整理提交（不要求追上最新 main），
  然后 `git push --force-with-lease`；**不要**对 `main` 使用 force push。
- 默认交给 auto-merge：required checks 全绿后进合并队列，队列的 `gates / run` 在组合 head
  上跑完整门禁，绿后 rebase 落 `main`。需要 hold 时加 `blocked` / `needs-info` 或转 draft
  （automerge 会把已在队列里的 PR 移出）。不要手动 merge 绕过检查；完整规程见技能 `vuna-pr`。

## 5. 合并与收尾

```console
scripts/github/pr.sh wait <pr>              # 守候到合并或失败；失败时带失败 check 名
scripts/github/merge-queue.sh status        # 队列位置 / 状态 / ETA
gh pr checks <n>                       # PR 自己的检查（不是队列状态）
git -C <MAIN_ROOT> pull --ff-only
~/.config/opencode/skills/worktree/scripts/worktree-teardown.sh --json \
  --main <MAIN_ROOT> --worktree <WORKTREE> --branch <BRANCH> --delete-branch
```

- 只允许 **rebase merge**（squash 关闭）：整理过的提交原样落到 `main`，`chore(seed)` 不会被压扁。
- 非 draft、同仓库分支、无 `blocked` / `needs-info` / `wontfix` 的 PR 由 workflow 自动打开
  auto-merge；required checks 全绿后进入 GitHub 合并队列，队列在**最新 main + 前序 PR**
  的组合 head 上重跑必需检查，绿后自动落 `main`。
- **分支落后（`BEHIND`）不是失败，不要 rebase**；队列会把它排到最新 main 后面。只有冲突
  时才在分支上 `git rebase origin/main && git push --force-with-lease`。
- 冲突处理按 §1 的归属：**worker 解冲突**（语义合并，双方改动都保留），**orchestrator
  `push --force-with-lease` 并重新 arm**；worker 已不在时由接手者按 PR 描述与冲突文件清单处理。
- 队列把 PR 移除时先看原因：冲突才 rebase；检查失败就修；超时重新 arm auto-merge。
  不要用 `gh pr merge --rebase` 手动绕过队列。
- 合并后主仓 `git pull --ff-only`，再按技能 `worktree` 的 teardown 清掉副 worktree 与本地分支。
- 分支不合并就放弃时保留 worktree 或按需删除，**不要**把提交带回 `main`。

## 6. main 红灯：先认领再修

`main` push 的 `ci` 失败时，`main-red.yml` 会维护一个 `main-red` issue（失败追加、恢复绿自动关闭）。
`schedule` / 手动全量失败用独立的 `nightly-red`，只做可见性，不阻塞 PR。

- 开始修之前先 `gh issue list --label main-red --state open`。
- issue 已有 assignee 或状态 `In progress`：**不要开修复 PR**，在 issue / PR 里说明并让出。
- 没有认领：先评论 claim，再 `gh issue edit <n> --add-assignee @me` 与
  `scripts/github/issue.sh status <n> in-progress`。
- 修复 PR 写 `Closes #<n>` 并加 `main-red` 标签；`main-red-guard.yml` 会把第二个修复 PR
  加 `blocked` 并移出队列。
- `main` 还没绿时，不要给无关 PR arm auto-merge；队列会在红灯基线上失败并反复踢出。

## 7. 大任务拆 phase（串行 PR）

跨多个 PR 的大改动按 phase 推进：完整排班与 subagent 交接见技能 `vuna-phase`，分支、门禁与
合并队列的口径见 [github-workflow.md](../../docs/reference/github-workflow.md)「合并队列」。

- **并发**：2 个 dev 槽（通用并发上限）。槽满就排队，不要压缩验证步骤来提速。
- **硬依赖串行**：phase N+1 直接改 phase N 引入的模块、类型或接口时，等 phase N 合并进
  `main`，再从 `origin/main` 切分支开 phase N+1。
- **无依赖并行**：两 phase 只共享 issue 或主题、代码上互不依赖时，各自从 `origin/main` 切分支、
  开独立 PR。
- **一个 phase 一个 worktree、一个 PR，`--base main`**；分支之间没有 base 链。
- **冻结** = 提交整理完 + push + PR 打开 + base 是 `main` + 已 arm。冻结后只等合并；要改代码
  就重新整理、`push --force-with-lease` 并重新 arm。
- **远端写只有 orchestrator 做**：push / PR / label / `merge-queue.sh` / teardown；phase agent
  只改代码、跑验证、commit。
- `Closes #N` 只放在真正关闭该 issue 的那个 PR，其余 phase 用 `Refs #N` 或 `no-issue`。
- **seed**：改动 seed 闭包的 phase 在该 phase 的 PR 内轮换两个种子，独立成 `chore(seed): ...`；
  不推到后续 phase；不改 seed 闭包的 phase 不碰 `seed-ocaml/` / `seed-native/`。

## 不要做的事

- 直推 `main` / `master`，或对 `main` 执行 force push。
- 在 PR 合并前把提交 cherry-pick 回本地 `main`。
- 用主仓的编译器（无论是 `./result/bin/vuna` 还是全局 `vuna`）验证副 worktree 的源码：
  版本不匹配，会静默跑旧编译器。副 worktree 里用 `nix run .#vuna --`，它按当前源码构建。
- 把「这次没超时 / CI 绿了」当成验证完成；本地能跑的检查先跑，跑不了要明说。
- 为了过 CI 手改 `seed-ocaml/` 或 `seed-ocaml/` 里的生成文件。
- 在提交信息 / PR 标题里写「update」「fix bug」这类无法回溯意图的描述。
- 因为 `BEHIND` 就 rebase，或手动 `gh pr merge --rebase` 绕过合并队列。
- 在 `main` 红灯时给无关 PR arm auto-merge，或无视已认领的 `main-red` issue 再开一个修复 PR。
- 让 phase agent 做远端写操作（push / PR / label / `merge-queue.sh`）。
- 给 PR 建 stack / 用 `gh stack`：base 链不会被本仓库的合并队列正确处理。
- 把一件完整工作按提交拆成串行小 PR：PR 的粒度是「可独立验收的交付」，不是「一个提交」
  （见 §3「提交聚焦，PR 完整」）。
# GitHub 参考：issue、标签、门禁与合并队列

本页是 GitHub **参考**：issue 状态机、标签、门禁选择、合并队列、Actions 事件策略与故障排查。
**怎么做**（分支、提交、开 PR、合并、锚点、阶段、break-glass）只在 [workflow.md](workflow.md)；
门禁语义见 [verify.md](../tooling/verify.md)。

## 状态机

Issue 进度用 GitHub 原生 status（`status:*` 标签已退役）：

| status      | 类别        | 含义                                 |
| ----------- | ----------- | ------------------------------------ |
| 待办池      | 待办池      | 未排期                               |
| Todo        | planned     | 已排期，未开工                       |
| In progress | started     | 开发中                               |
| In 复核     | started     | PR 已就绪，等门禁或评审              |
| Done        | completed   | 已完成（closed）                     |
| Not planned | not_planned | 不计划处理（closed）                 |
| Duplicate   | duplicate   | 重复（closed，指向 canonical issue） |

GitHub 自带推进，不需要标签：新建 → 待办池；assign 人 → Todo；关联 draft PR（`Closes #N`）→
In progress；PR 转 ready → In 复核；最后一个 ready PR 转回 draft / 关闭未合并 → In progress；
`Closes` 合并 → Done。仓库脚本补齐三处：

- `Refs #N` 的 PR 不会被原生 link：`pr-triage` 按 draft / ready 推进 In progress / In 复核，PR 关闭
  未合并时回到 Todo 并留评论。
- 子任务进入 In progress / In 复核时，父 issue（通常是 epic）只前进不回退。
- epic 新建即 Todo，关闭时随关闭原因变 Done / Not planned。

`gh` 没有 status 的 flag / JSON 字段，读写用 `scripts/github/issue.sh`：

```console
scripts/github/issue.sh status <n> in-progress
scripts/github/issue.sh show <n>
gh issue list --search 'status:todo'
```

认领 = assign + In progress；只 assign 会让 issue 留在 Todo 被其他 session 当成可领取，领取后先用
`issue.sh show <n>` 确认 `status=In progress`。`milestone` 只做分组，排期看 assignee 或 Todo。

## 待办池的两类入口

**人类一句话 idea**：用 `想法 / 方向` 模板创建（标题 + 一句话，自动带 `needs-refinement`，状态待办
池）。Agent 处理时：

1. 查重：`gh issue list --state all --search "<关键词> in:title,body" --limit 20`。
2. 补全背景、目标 / 非目标、方案、验收标准。
3. 补元信息：`gh issue edit <n> --type Bug`（或 Feature / Chore / Refactor / Perf / Docs / Test /
   Epic）、`scripts/github/issue.sh package <n> <pkg>[,<pkg>...]`（原生 `Package` 字段，多包可重复）、
   `scripts/github/issue.sh priority <n> P1`，按需加 milestone。
4. 建关系：`--parent <epic>`、`--add-blocked-by <m>`、`scripts/github/issue.sh relate <n> <m>`；来源
   链接写正文。
5. 移除 `needs-refinement`；未排期保持待办池，已排期 assign 或 `scripts/github/issue.sh status <n>
todo`。
6. 确认重复：`gh issue close <n> --reason duplicate --duplicate-of <m>`。

`needs-refinement` 表示内容或元信息没准备好，不是优先级；等用户回答时可同时加 `needs-info`。

**Agent 发现的后继任务**：创建前搜 open + closed，已有就评论补充。正文写来源（PR / issue / commit
/ `file:line`）、影响面、建议方案、验收标准；设原生类型与 `Package` 字段，默认待办池，属于方向时挂
到 epic 的 sub-issue。

## 标签

**类型**（原生 issue type）：`Bug` / `Feature` / `Chore` / `Refactor` / `Perf` / `Docs` / `Test` /
`Epic`，用 `gh issue edit <n> --type ...` 设置；`scripts/github/issue-triage.sh` 也会把 Conventional
Commits 标题前缀（`fix(...)` / `feat(...)` / `perf(...)` …）映射成对应类型。

**priority**（原生字段）：`Urgent` / `High` / `Medium` / `Low` ↔ `P0` / `P1` / `P2` / `P3`：

```console
scripts/github/issue.sh priority <n> P1              # 写入 High
gh api "repos/vuna-lang/vuna/issues?issue_field_values=priority:High" --jq '.[].number'
```

**关系**（原生）：sub-issue 用 `gh issue edit <child> --parent <epic>`（批量 `--add-sub-issue`）；
blocked by / blocking 用 `--add-blocked-by` / `--add-blocking`；relates to 用
`scripts/github/issue.sh relate`；duplicate 用 `gh issue close --reason duplicate --duplicate-of`。

**Package**（原生 org 字段，multi_select）：issue 的包归属，取值是 `vuna.toml` 的成员包名（如
`vunac`、`base`、`toolkit-core`），可多选：

```console
scripts/github/issue.sh package <n> vunac,toolkit-core
scripts/github/issue.sh show <n>                     # 类型 / 状态 / priority / Package
gh api "repos/vuna-lang/vuna/issues?issue_field_values=Package:vunac&state=open" --jq '.[].number'
```

字段定义由 `scripts/github/issue-fields.sh --sync` 声明式同步（需要 `admin:org`）。

**控制**：`needs-refinement`（等 agent 查重补全）、`needs-info`（等用户补充）、`blocked`（PR 暂缓，
automerge 会让出队列；issue 侧用原生 blocked by）、`main-red`（事故单与修复 PR）、`breaking`、
`no-issue`（PR-only）、`backend`（后端矩阵提示，本地先跑 wasm / native conformance）。

门禁选择不看标签：profile 与 `vuna-dev verify plan --changed REV` 的包图决定切片。标签定义由
`scripts/github/github-labels.sh` 同步；issue status / type / priority / Package 不在标签表里。文档
和注释引用 issue 统一写 `gh#N`。开 PR 与 issue 联动的步骤见 [workflow.md](workflow.md) §3。

## 门禁：profile + 计划器

检查登记在 `checks/specs/<name>.toml`（`cost` / `tags` / `requires` / `[[observe]]`，或 `[sidecar]` /
`[module]` 产品切片）；
没有固定分组表，选择由 `vuna-dev verify plan` 计算，本地与 CI 共用同一份计划。模型与词汇见
[verify.md](../tooling/verify.md)。事件只决定 profile：

| profile              | 内容                                                                                                                                                     | 事件                               |
| -------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------- |
| `pr`                 | `fast` + 命中改动面的 `standard`；预算 8 分钟                                                                                                            | PR                                 |
| `merge`              | `pr` + 命中改动面的其余 `standard` / `slow`；预算 15 分钟                                                                                                | merge_group                        |
| `main`               | `core` 精选集合 + 常态静态项；预算 10 分钟                                                                                                               | main push                          |
| `bump`               | 全部登记项（`deferred` 必须在 `checks/data/release-omissions.toml` 里带 issue）；被测编译器是本版 stage2（`compiler-artifact`），成功后留 `proof-<tree>` | merge_group 的 bump 批次与手动全量 |
| `edit` / `precommit` | 改动面 `fast`（precommit 加 `standard`）；本地提交前                                                                                                     | 本地                               |

预算由 planner 强制：超出时把非 fast 项写进 `deferred[]` 并标注承接 profile（`pr` → `merge`，
`merge` / `main` → `bump`），CI 的 plan 步骤会打印；`bump` 不设上限。

`verify.yml` 是 PR / merge_group / main push / 手动全量的唯一入口（`merge_group` 里的 bump 批次走
`bump`：`route` 按 `vuna.toml` 的版本变化识别，先构建自举链再把 stage2 交给门禁）；`release.yml` 不跑门禁，只校验 bump 留下的 `proof-<tree>` 后发布。
`_verify.yml` 三步：

1. `plan`：`--changed` 派生改动面（只读 git / gh，不装 Nix）+ 4 个槽并行预热
   `.#prewarm-compiler`（`warm=tools` 再补 `.#prewarm-tools`）+ `verify plan --profile ...
--max-jobs 12 --json` 写 `plan.json`；执行 matrix 从 `groups` 派生（fast 合成 `core`，组数上限
   12），统计写 step summary 并上传 `ci-scope`。
2. `run`：按 matrix 执行，每项用自己的 `refs` 与片内并发，不重新选择。
3. `gate`：不装 Nix、不跑检查，只聚合 `plan` / `run` 的结论；required check 是 **`verify / gate`**。
   bump 运行时在这里汇总读数并上传 `proof-<tree>`（tree / 锚点 / stage2 / 门禁登记指纹）。

本地预览与复现：

```console
nix develop .#check -c vuna-dev verify plan --profile pr --changed origin/main
nix develop .#check -c vuna-dev verify run --profile pr --changed origin/main
nix develop .#check -c vuna-dev verify run --check vunac-growth   # 成本 / 增长类只登记在 bump，点名跑
```

本地复现 main 的兜底面用 `--profile main`（core 精选集合），跑完整层用 `--profile bump` 或
`--check vuna-tests-gate`；手动 `gh workflow run verify.yml` 等价于 `bump` 全量，不能选 `main`。

## 分区统计

每次 verify 在 plan job 上传 `ci-scope` artifact（`profile` / `side` / `warm` / 估算 / items）。
`scripts/github/ci-scope.sh week` 按侧汇总最近一个窗口（`--json` 输出一行 JSON）；`side=both` 的占比
就是跨区 PR 比例，`side` 直接取包目录（`packages/tools/` = tools）。

## 二进制缓存

公开 Cachix 缓存 `vuna-lang`（OSS 免费档 5 GB，满额按 LRU 淘汰）。只承担本仓 CI 产物：
`.#prewarm-compiler`（编译器 + fmt / lint / doc / dev / test / release / 后端 + 各库包 store +
构建期 `src-vuna-version-module` / CoreState 占位模块）、
`warm=tools` 时的 `.#prewarm-tools`（再加产品入口与 cost / lsp / repl），以及
`src-vuna-builtin-artifact` / `src-vuna-core-state` / `src-vuna-native-ir`。写入者只有 `plan` job；面向用户的
`vuna` bundle 不预热（没有 CI job 消费）。

- 第三方工具闭包从 `cache.nixos.org` 取，不设 GHA store 缓存：实测与恢复 477 MB 存档耗时相当
  （8–14s vs 9–12s），恢复还多付解压与注册，净亏 7–10s/job。
- 工具链每个事件只建一次，`run` 的每个 job `needs: plan` 并从 substituter 取；`drvPath` 只依赖源码
  树，PR head 与同树的 `merge_group` 命中同一批 store path。
- fork PR 拿不到 secret，写不进缓存：`plan` 仍建一次，`run` 各自重编。本机不预热也不推缓存：
  push 后第一个 run 在 `plan` 里冷建该树的增量闭包，同树后续命中。
- **check 不是派生**：门禁由 `vuna-dev verify run` 实跑脚本，同树不会 substitute 出「已通过」。
- `flake.nix` 的 `nixConfig` 已声明 `vuna-lang`（公开只读）；不受信环境用 `cachix use vuna-lang`。

## 合并队列

`automerge.yml` 对非 draft、同仓库、无 `blocked` / `needs-info` 的 PR 打开 auto-merge；draft 或暂缓
标签出现时先 `dequeuePullRequest` 再关闭 auto-merge。PR 落后 main 不用处理——队列基于最新 `main` +
队前 PR 建临时组合分支并重跑 required checks。

队列只接受 ruleset 的 `merge_method`（`REBASE`）。GitHub 回归
（[community#209348](https://github.com/orgs/community/discussions/209348)）后，已 arm 的 PR 在
required checks 变绿时不再自动入队，会停在 `CLEAN`（`autoMergeRequest.mergeMethod` 恒为 `SQUASH`
不是原因）；[merge-queue-sweep.yml](../../../.github/workflows/merge-queue-sweep.yml) 在 `verify` 完成
时扫描全部 open PR，把「已 arm、无暂缓、`CLEAN`、不在队列」的补 enqueue。对 `BLOCKED` 且 required
check 停在 Expected 的 PR（最新 suite 被取消，gh#399），巡检会重跑该 head 上最新被取消的 `verify`
run（需要 `actions: write`）。`schedule` 仍在，但 GitHub 会大幅延后（实测 5–22 小时一次），不能当
主路径。

ruleset 配置（`scripts/github/github-branch-protection.sh`）：`REBASE`、`HEADGREEN`、
`min_entries_to_merge: 2`、`max_entries_to_merge: 6`、等 5 分钟、`max_entries_to_build: 2`、
`strict_required_status_checks_policy: false`。启用顺序：先合 workflow 改动，再跑脚本开队列。

因此 **`BEHIND` 不是失败信号**，不要为追 `main` 反复 rebase；只有 `CONFLICTING` / `DIRTY` 才
`git rebase origin/main && git push --force-with-lease`。被移除时看原因：冲突才 rebase，检查失败就
修，超时重新开启自动合并。冲突归属见 [workflow.md](workflow.md) §1。

```console
scripts/github/pr.sh wait [<n|branch>] [timeout] [interval]
scripts/github/merge-queue.sh status
scripts/github/merge-queue.sh dequeue <n>
scripts/github/merge-queue.sh sweep [--dry-run]
```

`wait` 只读轮询（默认 10 秒），**遇到无法自行推进的状态立即退出**：`0` 已合并、`1` 关闭未合并、
`2` 冲突、`3` 检查失败、`4` changes requested、`5` 被移出队列、`6` draft、`7` 未 arm（宽限 60 秒，
`PR_WATCH_ARM_GRACE` 可调）、`8` 带暂缓标签、`124` 超时。`BEHIND` 与 pending checks 继续等；脚本不
rebase、不改分支；被取消 / 跳过的检查视为等待重跑。后台守候用它，不要另写 `sleep` 循环。

需要暂缓时加 `blocked` / `needs-info` 或转 draft；只 `--disable-auto` 不会把已在队列的 PR 拿掉。
手动 `gh pr merge --rebase` 只用于 break-glass。`main` push 只跑 `core` 精选集合（`vuna-tests-core-sidecar` /
`vuna-tests-core-module`）与常态静态项作合并后兜底，完整层 `vuna-tests-gate` /
`vuna-tests-pkg-module` / `vuna-tests-pkg-sidecar` 只在 `bump` 跑。

`AUTOMERGE_TOKEN` 是 automerge 的入队身份（细粒度 PAT，仓库 secret）：只授权 `vuna-lang/vuna`，
权限 Contents / Pull requests / Workflows = Read and write；用
`gh secret set AUTOMERGE_TOKEN --repo vuna-lang/vuna` 交互输入。缺 `workflow` 权限时含
`.github/workflows/*` 改动的 PR 合并不了；OAuth（`gho_`）token 不适合当长期 secret。

### 开 PR 脚本的失败码

`pr.sh open` 前置校验：`10` 不在副 worktree / 在 `main` / detached、`11` 工作区脏、`12` 有 merge
commit 或 `WIP` / `fixup!` / `squash!`、`13` 相对 `origin/main` 无提交、`14` push 失败、`15` 创建
失败、`16` `main` 红灯（`--allow-main-red` 绕过）、`17` 标题 / 正文不合规；守候阶段沿用队列的
`0`–`8` / `124`。`open --dry-run` 只校验并打印计划；`pr.sh status [branch]` 看队列位置。

## Actions 事件策略

`pr-triage` / `automerge` / `main-red-guard` 用 `pull_request_target`（workflow 从默认分支读取，job
拿仓库写 token 与 secrets）。GitHub 自 2026-12-02 起对公开仓库**默认阻止**该事件，没有覆盖策略时
run 直接 `startup_failure`（0s、无日志，annotation 指向
[securely using pull_request_target](https://gh.io/securely-using-pull_request_target#default-policy-for-pull_request_target)）。
仓库用 repo 级 policy `pull-request-target-ops` 放行这三个 workflow 路径（它们不 checkout、不执行 PR
代码），用
[github-actions-policy.sh](../../../scripts/github/github-actions-policy.sh) 幂等维护：

```console
scripts/github/github-actions-policy.sh --dry-run
scripts/github/github-actions-policy.sh
gh api repos/vuna-lang/vuna/actions/policies
```

新增 `pull_request_target` workflow 时把它加进脚本的 `workflow_paths` 再重跑。策略只影响之后触发的
run；`startup_failure` 不能 retry，需要新事件（push / reopen）或新 PR。

## 常用查询

```console
gh issue list --search 'status:todo'
gh issue list --search 'status:backlog' --label needs-refinement
gh issue list --type Epic
gh issue list --label main-red --state open
gh api "repos/vuna-lang/vuna/issues?issue_field_values=Package:vunac&state=open" --jq '.[].number'
gh api "repos/vuna-lang/vuna/issues?issue_field_values=priority:High" --jq '.[].number'
```

同一包的 issue 也按正文路径搜：`gh issue list --search '"packages/tools/lsp" in:body'`。

## 故障

| 现象                          | 处理                                                                                                                  |
| ----------------------------- | --------------------------------------------------------------------------------------------------------------------- |
| `verify / gate` 一直 Expected | 确认 `verify.yml` 在当前分支已生效、`plan` / `run` 有结论；首次上线先在测试 PR 确认 check 名再写进 ruleset            |
| 切片选错检查                  | 本地跑 `verify plan --profile pr --changed origin/main`，对照 diff 看计划；切片只由 profile 与 `--changed` 的包图决定 |
| 一直 `BEHIND`                 | 正常，不要 rebase                                                                                                     |
| 全绿 `CLEAN` 但不入队         | GitHub 回归（community#209348）：等 sweep，或 `merge-queue.sh sweep` / `enqueue <n>`                                  |
| `BLOCKED` 且 gate Expected    | 最新 suite 被取消（gh#399）：巡检会重跑；不恢复时 `gh workflow run verify.yml --ref <branch>`                         |
| 队列一直等 check              | 确认 `verify.yml` 有 `merge_group`、`verify / gate` 在组合 head 有结论、`merge_group.head_ref` 能解析出 PR            |
| 被移出队列                    | 看时间线：冲突才 rebase，失败就修，超时重新 arm                                                                       |
| 冲突                          | 作者在它的 worktree 解，编排者 force push 与重新 arm；作者不在时按 PR 描述接管                                        |
| `gh pr checks` 看不到队列     | 用 `merge-queue.sh status`（队列只在 GraphQL）                                                                        |
| auto-merge 没打开             | 确认非 draft、同仓库、无暂缓标签                                                                                      |
| `main-red` issue 重复         | 确认 `main-red.yml` 已合入 main                                                                                       |
| `pr-triage` 等没跑            | 它们是 `pull_request_target`，改动要先合入 main；`startup_failure` 先补 Actions 策略                                  |
| `issue.sh status` 写不进      | issue 已关闭不能设 open 类状态；status 是 public preview，未开通时 REST 忽略该字段                                    |
| 标签同步失败                  | `github-labels.sh --sync`；未登记标签 `--prune`                                                                       |

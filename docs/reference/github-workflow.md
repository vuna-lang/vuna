# Issue / PR / 门禁协作

本页是仓库的 GitHub 工作流说明：issue 状态机、标签含义、PR 与 issue 的联动、
按 `type + area` 选择的 PR 门禁、合并队列与冲突归属，以及 main 红灯的认领流程。分支与提交整理见
[CONTRIBUTING.md](../../CONTRIBUTING.md) 与技能 `vuna-pr`；门禁语义见
[testing-checks.md](testing-checks.md)。

## 状态机

Issue 的进度是 GitHub 原生 status；`status:*` 标签已退役。关闭状态由关闭原因决定：

| status | 类别 | 含义 |
| --- | --- | --- |
| Backlog | backlog | 未排期 |
| Todo | planned | 已排期，尚未开工 |
| In progress | started | 开发中 |
| In review | started | PR 已就绪，等待门禁或评审 |
| Done | completed | 已完成（closed） |
| Not planned | not_planned | 不计划处理（closed） |
| Duplicate | duplicate | 重复（closed，指向 canonical issue） |

GitHub 自带推进，不需要标签：

| 事件 | 结果 |
| --- | --- |
| 新建 issue | Backlog |
| assign 人 | Backlog → Todo |
| 关联 draft PR（`Closes #N`） | In progress |
| PR 转 ready，或关联 ready PR | In review |
| 最后一个 ready PR 转回 draft / 关闭未合并 | In review → In progress |
| `Closes` 合并 | Done（自动关闭） |

仓库脚本补齐 GitHub 不覆盖的部分：

- `Refs #N` 的 PR 不会被 GitHub 原生 link：`pr-triage` 按 draft / ready 把 issue 推到
  In progress / In review；PR 关闭但未合并时回到 Todo，并留一条评论。
- 子任务进入 In progress / In review 时，父 issue（通常是 epic）从 Backlog / Todo 推到
  In progress（只前进，不回退）。
- epic 新建即 Todo；关闭时随关闭原因变 Done / Not planned。

`gh` 还没有 status 的 flag 和 JSON 字段，读写用 `scripts/github/issue.sh`：

```console
scripts/github/issue.sh status <n> in-progress
scripts/github/issue.sh show <n>
gh issue list --search 'status:todo'        # 按状态筛选
```

认领 = assign + In progress；只 assign 会让 issue 留在 Todo，被其他 agent session 当成
可领取。领取后先用 `issue.sh show <n>` 确认 `status=In progress` 再开工。

`milestone` 只做分组，不再表示「已排期」；排期看 assignee 或 Todo。

## backlog 的两类入口

### 人类一句话 idea

用 `想法 / 方向` 模板创建：标题 + 一句话即可，自动带 `needs-refinement`，状态是默认的
Backlog。Agent 处理时：

1. 先查重：
   ```console
   gh issue list --state all --search "<关键词> in:title,body" --limit 20
   ```
2. 在 issue 里讨论，补全背景、目标 / 非目标、方案、验收标准。
3. 补齐元信息：`gh issue edit <n> --type Bug`（或 Feature / Chore / Refactor / Perf /
   Docs / Test / Epic）、`pkg:*` / `area:*` 标签、`scripts/github/issue.sh priority <n> P1`，
   按需加 milestone。
4. 建立关系：`gh issue edit <n> --parent <epic>`、`--add-blocked-by <m>`、
   `scripts/github/issue.sh relate <n> <m>`；来源链接写在正文。
5. 移除 `needs-refinement`；未排期保持 Backlog，已排期 assign 或
   `scripts/github/issue.sh status <n> todo`。
6. 确认重复：`gh issue close <n> --reason duplicate --duplicate-of <m>`。

`needs-refinement` 表示“内容或元信息还没准备好”，不是优先级；等待用户回答时也可以同时加
`needs-info`。

### Agent 发现的后继任务

Agent 在开发、评审或门禁失败时发现问题：

1. 创建前搜索 open + closed issue；已有相同问题就评论补充，不重复建。
2. 正文写清来源（PR / issue / commit / `file:line`）、影响面、建议方案、验收标准。
3. 设原生类型（`gh issue edit <n> --type ...`）与 `pkg:*` / `area:*` 标签，默认 Backlog；
   属于方向时挂到 epic 的 sub-issue（`--parent`）。
4. 与当前改动相关时在新 issue 里链接来源 PR / issue。

## 标签

### type（PR 门禁路由）

Issue 的类型是 org 级 issue type：`Bug`、`Feature`、`Chore`、`Refactor`、`Perf`、`Docs`、
`Test`、`Epic`，不是标签。`type:*` 标签只出现在 PR 上，由 `pr-triage` 从标题前缀和关联
issue 的 issue type 派生，`gates` 用它选检查；`type:*` 与 issue type 一一对应
（`Chore` 对应 `type:chore`）。

### priority（原生字段）

`Priority` 是 org 级 issue field，选项是 `Urgent` / `High` / `Medium` / `Low`，对应
`P0` / `P1` / `P2` / `P3`：

```console
scripts/github/issue.sh priority <n> P1              # 写入 High
gh api "repos/vuna-lang/vuna/issues?issue_field_values=priority:High" --jq '.[].number'
```

### 关系（原生）

- sub-issue：`gh issue edit <child> --parent <epic>`；批量用 `--add-sub-issue`
- blocked by / blocking：`gh issue edit <n> --add-blocked-by <m>`、`--add-blocking <m>`
- relates to：`scripts/github/issue.sh relate <n> <m>`
- duplicate：`gh issue close <n> --reason duplicate --duplicate-of <m>`

### pkg（工作区包归属）

对应 `vuna.toml` 的成员包：`pkg:compiler`、`pkg:compiler-base`、`pkg:ir`、
`pkg:target-ocaml`、`pkg:target-native`、`pkg:target-wasm`、`pkg:plugin-web`、
`pkg:dev`、`pkg:base`、`pkg:plugin-kit`、`pkg:toolchain`、`pkg:cli`、`pkg:http`、
`pkg:web`、`pkg:web-cli`、`pkg:obs`。

`pkg:*` 表示“改到了哪个包”，由路径自动派生；主要用于筛选、归属和 fallback。
一个 PR 可以有多个 `pkg:*`。关联 issue 的 `pkg:*` 不会复制到 PR。

### area（门禁选择）

`area:*` 表示包内子系统或跨包面：`compiler-frontend`（Canonical / 未知前端文件的
兜底）、`compiler-frontend-syntax`（Parser / Lexer / Ast / Cst）、
`compiler-frontend-load`（Packages / manifest / TOML / 宏）、`compiler-core`、`ir`、
`codegen-ocaml`、`codegen-native`、`codegen-wasm`、`base`、`runtime`、`toolchain`、
`obs`、`editor`、`web`、`seed`、`tests`、`ci`、`docs`、`repo`。

`area:*` 优先决定 `gates` 要跑哪些检查；suite 侧映射到 `checks/registry.toml` 的
`[plan.areas]`（只跑该影响面的夹具，完整覆盖由 nightly 的 `suite` 组兜底）。没有 area 时用
`pkg:*` 映射到默认 scope，两者都没有时用 `area:repo`。area 只从改动路径派生（或手动
给 PR 加），不从关联 issue 继承。

### 控制

- `needs-refinement`：等待 agent 查重、补全内容与元信息。
- `needs-info`：等待用户补充信息。
- `blocked`：PR 的 hold 标记（automerge 会让出队列）；issue 侧阻塞用原生 blocked by。
- `main-red`：main push 门禁失败事故单与修复 PR（由 `main-red.yml` 维护）。
- `nightly-red`：nightly / 手动全量失败事故单；不阻塞 PR。
- `breaking`：破坏性改动。
- `no-issue`：PR 不关联 issue（PR-only 改动的默认做法）。
- `deep` / `suite` / `browser`：手动强制跑整组门禁。
- `backend`：后端矩阵提示；wasm / native 矩阵只在定时 / 手动跑，本地先跑
  `nix develop .#check -c vuna-dev checks run --group backends` / `nix run .#ci -- native`。
- `seed`：seed 轮换，优先合并。

### 债务

- `debt`：从旧债务清单迁移的未关闭债务；
- `debt:A` / `debt:B` / `debt:C` / `debt:D`：原分类（补丁 / 能力缺口 / 近似 / 结构妥协）；
- `debt:silent`：后果是静默错误；
- `debt:trigger`：触发条件型；
- `debt:future`：长期能力缺口，当前不排期。

文档和注释引用 issue 统一写 `gh#N`；issue 正文的 `Legacy-Debt: Dxx` 只用于迁移追溯。

标签定义在 [`.github/labels.yml`](../../.github/labels.yml)，由
`scripts/github/github-labels.sh` 同步；旧标签用 `--migrate` 迁移。issue status、issue type 与
Priority 字段不在标签表里。

## PR 与 issue 联动

issue 可选：PR-only 改动加 `no-issue` 标签即可；需要关联时在描述里写 `Closes #N` 或
`Refs #N`（`gates / run` 检查）。文档里的 issue 引用写 `gh#N`，不写裸 `#N`。

开 PR 用 `scripts/github/pr.sh open --body-file <file> [--issue N | --no-issue]`：它校验副
worktree / 线性历史 / WIP，push 后建 PR 并 arm auto-merge，默认守候到合并或需要人工
处理的状态；`--no-wait` 只开到 PR。单独守候已有 PR 用 `scripts/github/pr.sh wait [<pr|branch>]`。

`pr-triage` 在 PR 打开/更新时自动：

- 从标题的 Conventional Commits 前缀同步 `type:*`（标题缺失时用关联 issue 的 issue type）；
- 从改动路径派生 `pkg:*` / `area:*`；关联 issue 的 `pkg` / `area` 不复制到 PR——
  issue 的 area 是问题面，PR 的门禁只按本次改动面选，需要扩大范围时手动给 PR 加 `area:*`；
- 从关联 issue 继承 milestone；
- 按 PR 的 draft / ready 状态推进关联 issue 的原生 status（`Refs #N` 与 `Closes #N` 都覆盖）；
  PR 关闭但未合并时回到 Todo。

PR 标题与分支名仍按 `<type>/<slug>`、`<type>(scope): 中文描述` 的约定；
`pr-triage` 只负责把约定同步成标签。

## 门禁：type + area 计划器

固定分组仍在 [checks/groups.nix](../../checks/groups.nix)：

| group | 内容 | 何时跑 |
| --- | --- | --- |
| `pr` | fmt / lint / typecheck | 所有 PR、`merge_group`、main push（`pr / run`） |
| `gate` / `gate-shard-0..3` | tests-gate（fast+integration）+ 包内测试；CI 里拆 4 片并行 | main push、定时、手动 |
| `e2e-shard-0..7` | tests-e2e（steps / 长 case）8 片并行 | 定时、手动 |
| `pkg-tests` | 包内 typed 测试（与 suite 解耦） | main push、定时、手动 |
| `deep` | pr + 全部便宜门禁 | 定时、手动、`deep` 标签 |
| `suite` | tests-gate + pkg-tests + tests-e2e（未分片） | 本地全量；`suite` 标签 |
| `backends` | wasm / native suite 矩阵（fast+integration + 全包测试） | 定时、手动 |
| `native` | native 自举 conformance（selfhost + parity + corpus） | 定时、手动 |
| `browser` | 浏览器 smoke | 定时、手动、`browser` 标签 |

PR / 合并队列的增量检查由 `checks/registry.toml` 的 `[plan]` 计算
（`vuna-dev checks plan --profile`）。每条 check 有一个 `tier`：

| tier | 进入 |
| --- | --- |
| `fast` | 静态 / 结构 / 预算等轻量检查；秒级到 1 分钟 |
| `smoke` | 每个 area 的少量 e2e 冒烟 |
| `area` | 真实 area suite 切片；只在合并队列按本次 diff 跑 |
| `nightly` | 完整 gate / e2e、growth、native / backends / browser；只由 main push 与 nightly 跑 |

profile 规则：

- `pr` = `fast` + `smoke`
- `merge` = `fast` + `smoke` + `area`
- `nightly` = 全部（`full` 同义）

计划规则：

- `type:perf` 追加 area 的 `perf` 子集（growth 等 `nightly` 检查只在 nightly 实跑）；
- 其他 type 取 area 的 default 加 type 的附加检查；
- 多个 area 取并集，去重；
- 手动加 `deep` / `suite` / `browser` 仍强制对应分组（不受 profile 裁剪），
  再用 `gh workflow run gates.yml --ref <branch>` 重跑。

本地预览与执行：

```console
nix run .#vuna-dev -- checks plan --profile pr type:test pkg:compiler
nix run .#vuna-dev -- checks plan --profile merge type:perf area:base
nix run .#vuna-dev -- checks plan --profile merge type:docs | sed 's/^check://' | xargs nix develop .#check -c vuna-dev checks run
```

`gates.yml` 同时服务 PR 与 `merge_group`；`ci.yml` 只在 main push / 定时 / 手动跑：

1. `prepare`：labels、工具链构建与计划折叠在同一个 runner 里。
   - labels：PR 上从 diff 派生 pkg/area，从标题前缀（缺失时用关联 issue 的 issue type）
     得到 type；`merge_group` 上从 `merge_group.base_sha...head_sha` 的完整 diff 取 area，
     从 `head_ref` 里的组头 PR 取 type。两条路径产出同一形状的 labels；关联 issue 的
     pkg/area 不参与。这一步只做 git 与 gh 读操作，不装 Nix。
   - build：无条件构建本 commit 的工具链并推 Cachix（命中时约 15 s）。
   - plan：`checks plan --profile pr|merge --matrix` 把计划切成 matrix——命中的 area
     切片、smoke 与 native 窄档各占一个 `check:` job，剩下的轻量检查合成一个 `core`
     项；生成 matrix 后自校验「计划里每项都进了 matrix」，漏项直接失败。PR 上没有重件
     时 `suite` 跳过；合并队列不再固定加完整 gate / 包内测试。放在 build 之后是有意的：
     `nix run .#vuna-dev` 的 drvPath 随源码变化，新 commit 只有在工具链推完缓存后才不会
     现编整条链。
2. `pr`：fmt / lint / typecheck / ledger，与 `suite` 共用 `prepare` 的工具链并行跑；
   required check `pr / run` 在 PR / `merge_group` 上由这里产出（main push 由 `ci.yml`
   的同名 job 产出）。
3. `suite`：按 matrix 并行跑各 `check:` job，轻量检查不再串在后面。
4. `gates`：不装 Nix、不跑检查，只聚合 prepare / pr / suite 的结论；required check
   `gates / run` 的名字保持不变。

`gates / run` 是 required check：PR 上是 `fast + smoke` 的 matrix + 汇总，`merge_group` 上是
`fast + smoke + area`，不会有完整 gate / e2e / growth。`labels` / `plan` 失败或任一 matrix
job 失败都会让它失败，不会因为 job 跳过而卡在 Expected。计划完整性由 `plan` 的
「每项都进了 matrix」自校验保证：轻量检查必须逐项出现在 core 项里，重件不能漏；
`_check.yml` 再对展开后的空 refs 做一次 fail-closed（gh#503），两者任一处漂移都会红。
`pr / run` 与 `gates / run` 都绿后，PR 才能进入合并队列；完整验证由 main push 和 nightly
承接。

## 二进制缓存

公开 Cachix 缓存 `vuna-lang`（OSS 免费档 5 GB，满额按 LRU 淘汰旧代）。它只承担本仓的
工具链产物：`.#prewarm`（seed、编译器、各插件、`vuna` 捆绑包；定时构建还推 native 编译器），
写入者是 `build` job（`_build.yml`，所有事件）。

- 第三方工具闭包（ocaml / gcc / node / git …）直接从 `cache.nixos.org` 取，不另设 GHA
  store 缓存：实测从 cache.nixos.org 冷取与恢复 477 MB 的 GHA 存档总耗时相当
  （8–14s vs 9–12s），恢复还要多付解压与 store 注册，净亏约 7–10s/job。
- 工具链每个事件只建一次：PR / `merge_group` 由 `gates.yml` 的 `prepare` 建，main push /
  定时 / 手动由 `ci.yml` 的 `build` 建；同事件的 `pr` / `suite` 都 `needs` 它，从
  substituter 取，不再各自预热。
- fork PR 拿不到 secret，写不进缓存：`build` 仍会建一次，各 job 按 `prewarm: true` 兜底。
- 本地（维护者）：`scripts/github/pr.sh open` 在 push 前检查 `.#prewarm`，缺则本地构建并推缓存；
  手动更新分支用 `scripts/github/pr.sh warm`。没有 `cachix` / 写 token 时自动跳过，不影响开 PR。
- `drvPath` 只依赖源码树，所以 PR head 与 rebase 后的 `merge_group` 树相同时直接命中同一批
  store path；main push 也能复用 PR 已推的产物。
- **check 不再是派生**：门禁由 `vuna-dev checks run` 实跑脚本，缓存里只有工具链与包派生；
  同树不会 substitute 出「已通过」的 check 结果。
- 本地：`flake.nix` 的 `nixConfig` 已声明 `vuna-lang`（公开只读，无需 token）；受信用户或
  启用 `accept-flake-config` 的环境自动命中，不受信环境用 `cachix use vuna-lang` 手动加。

## 合并队列

`automerge.yml` 对非 draft、同仓库分支、没有 `blocked` / `needs-info` / `wontfix`
标签的 PR 打开 GitHub auto-merge；draft 或 hold 标签出现时先把已在队列里的 PR
`dequeuePullRequest`，再关闭 auto-merge。PR 落后于 main 不需要处理——队列会基于最新
`main` + 队前 PR 建临时组合分支并重跑 required checks。

队列只接受 ruleset 里的 `merge_method`（`REBASE`）。GitHub 回归
（[community#209348](https://github.com/orgs/community/discussions/209348)，2026-09 起）后，
已 arm 的 PR 在 required checks 变绿时不再自动进入规则集合并队列，会停在 `CLEAN`；
`autoMergeRequest.mergeMethod` 恒为 `SQUASH`，显式设 `REBASE` 也会被改回，不是原因。
[merge-queue-sweep.yml](../../.github/workflows/merge-queue-sweep.yml) 在 `ci` / `gates`
完成时**扫描全部 open PR**，把「已 arm、无 hold、`CLEAN`、不在队列」的 PR 补 enqueue；
`automerge.yml` 只负责 arm / disarm。`schedule` 仍保留，但 GitHub 会大幅延后（实测
5–22 小时一次），不能当作主路径依赖。

对 `BLOCKED` 且 required check 停在 Expected 的 PR（最新 check suite 被取消，gh#399），
sweep 会重跑该 head 上最新的 cancelled `gates` / `ci` run；重跑完成后的 `workflow_run`
再负责入队。失败重跑需要 `actions: write`。

启用顺序：先合并 workflow 改动（`ci.yml` / `gates.yml` 的 `merge_group` 支持），再跑
[scripts/github/github-branch-protection.sh](../../scripts/github/github-branch-protection.sh) 打开
队列；反过来的话 required checks 在 `merge_group` 上还没有报告者。

队列配置在 [scripts/github/github-branch-protection.sh](../../scripts/github/github-branch-protection.sh)
的 ruleset 里：

- `merge_method: REBASE`，保持线性历史与独立提交；
- `grouping_strategy: HEADGREEN`，只要求组头通过；
- `min_entries_to_merge: 2`、`max_entries_to_merge: 6`、等待 5 分钟；
- `max_entries_to_build: 2`；
- `strict_required_status_checks_policy: false`（队列已经承担 up-to-date 验证）。

因此 **`BEHIND` 不是失败信号**：不要为了追 `main` 反复 rebase。只有 GitHub 报
`mergeable=CONFLICTING` / `mergeStateStatus=DIRTY` 时才在分支上
`git rebase origin/main && git push --force-with-lease`。
PR 被队列移除时看原因：冲突才 rebase，检查失败就修，超时重新 arm。

冲突有明确归属：**解冲突由创建该 PR 的作者（worker）在它的 worktree 里做**——按语义保留
双方改动、跑 `fmt` + `check .` + 该 area 的 suite 后提交；**`push --force-with-lease`、重新
arm、盯队列由 orchestrator 做**。作者已结束或 worktree 已 teardown 时，接手者按 PR 描述与
冲突文件清单处理，不靠猜、不用 `-X ours` / `-X theirs`；`seed-ocaml/` 冲突走重新 rotation，不手选
冲突两侧。

队列状态用 helper 查看（`gh` CLI 没有队列子命令，底层是 GraphQL）：

```console
scripts/github/pr.sh wait [<n|branch>] [timeout] [interval]
scripts/github/merge-queue.sh status
scripts/github/merge-queue.sh dequeue <n>
scripts/github/merge-queue.sh sweep [--dry-run]
```

`wait`（`pr.sh wait` 与 `merge-queue.sh wait` 是同一个实现，省略目标 = 当前分支）只读轮询
（默认 10 秒），**遇到无法自行推进的状态立即退出**，后台会话才不会
永久挂住：`0` 已合并、`1` 关闭未合并、`2` 冲突、`3` 检查失败、`4` changes requested、
`5` 被移出合并队列、`6` draft、`7` 未 arm（宽限期 60 秒，`PR_WATCH_ARM_GRACE` 可调）、
`8` 带 `blocked`/`needs-info`/`wontfix` 标签、`124` 超时。`BEHIND` 与 pending checks
继续等；脚本不 rebase、不改分支，退出码 `3` 会带上失败的 check 名，`2` 给出解冲突命令；
被取消 / 跳过的检查视为等待重跑。后台守候 PR 用它，不要另写 `sleep` 循环。

需要 hold 时加 `blocked` / `needs-info` 或转 draft；只 `--disable-auto` 不会把已经在队列里的
PR 拿掉。手动 `gh pr merge --rebase` 只用于 break-glass。

main push 仍跑完整 `gate-shards` + `pkg-tests` 作为合并后兜底。合并由 GitHub 队列执行；
`AUTOMERGE_TOKEN` 仍用于 automerge 的入队身份（细粒度 PAT，仓库 secret，不是 org
secret）：

1. <https://github.com/settings/personal-access-tokens/new> → 只授权 `vuna-lang/vuna`；
2. 权限：Contents = Read and write、Pull requests = Read and write、Workflows = Read and write
   （Metadata 自动只读）；
3. `gh secret set AUTOMERGE_TOKEN --repo vuna-lang/vuna`（交互输入，不进 shell history）。

缺 `workflow` 权限时，包含 `.github/workflows/*` 改动的 PR 会合并不了；OAuth（`gho_`）会话
token 不适合当长期 secret。

`main` 的 ruleset 由 [scripts/github/github-branch-protection.sh](../../scripts/github/github-branch-protection.sh)
管理，required checks 是 `pr / run` 与 `gates / run`。没有 bypass；break-glass 流程见
CONTRIBUTING.md。

## Actions 事件策略

`pr-triage` / `automerge` / `main-red-guard` 用 `pull_request_target`：workflow 从默认分支读取，
job 拿仓库写 token 与 secrets。GitHub 自 2026-12-02 起对公开仓库**默认阻止**该事件；没有覆盖
策略时 run 直接 `startup_failure`（0s、无日志），页面 annotation 指向
[securely using pull_request_target](https://gh.io/securely-using-pull_request_target#default-policy-for-pull_request_target)。

仓库用一条 repo 级 Actions policy `pull-request-target-ops` 放行，只匹配这三个 workflow 路径
（它们不 checkout、不执行 PR 代码，只读 PR 元数据并走 `gh api`）。用
[scripts/github/github-actions-policy.sh](../../scripts/github/github-actions-policy.sh) 幂等创建 / 更新：

```console
scripts/github/github-actions-policy.sh --dry-run
scripts/github/github-actions-policy.sh
gh api repos/vuna-lang/vuna/actions/policies
```

新增使用 `pull_request_target` 的 workflow 时，把它加进脚本的 `workflow_paths` 再重跑，否则
仍是 `startup_failure`。策略只影响之后触发的 run；`startup_failure` 的 run 不能 retry，需要
新事件（push / reopen）或新 PR 才会重新验证。

## main 红灯

`main` push 的 `ci` 失败时，[main-red.yml](../../.github/workflows/main-red.yml) 维护唯一的
`main-red` issue：失败创建/追加失败 job 与相关 PR，恢复绿自动关闭。

`ci` 的 `schedule`（nightly）与手动 `workflow_dispatch` 全量失败时用独立的
`nightly-red` issue：同样自动创建/关闭，但**不阻塞 PR**（`pr.sh open` 只检查
`main-red`）。nightly 失败不要求暂停合并，只作为全量兜底的可见性。

- 修复前先 `gh issue list --label main-red --state open`；
- issue 已有 assignee 或状态 `In progress` 时让出，不要开第二个修复 PR；
- 没有认领时评论 claim，再
  `gh issue edit <n> --add-assignee @me` 与 `scripts/github/issue.sh status <n> in-progress`；
- 修复 PR 写 `Closes #<n>` 并加 `main-red` 标签；
- [main-red-guard.yml](../../.github/workflows/main-red-guard.yml) 会把第二个引用同一
  issue 的 PR 加 `blocked` 并移出队列；换人时先在 issue 上 unassign；
- `main` 未恢复绿时不要给无关 PR arm auto-merge。

## 常用查询

```console
gh issue list --search 'status:todo'
gh issue list --search 'status:backlog' --label needs-refinement
gh issue list --type Epic
gh issue list --label main-red --state open
gh issue list --milestone "native 自举"
gh issue list --label pkg:compiler --state all --search "elab in:title,body"
gh api "repos/vuna-lang/vuna/issues?issue_field_values=priority:High" --jq '.[].number'
scripts/github/issue.sh show <n>
gh pr view <n> --json autoMergeRequest,labels,isDraft
gh pr checks <n>
scripts/github/pr.sh wait <n>
scripts/github/merge-queue.sh status
```

## 故障

- `gates / run` 或 `pr / run` 一直 Expected：确认 `gates.yml` 在当前分支已生效，且
  `prepare` job 有结论；首次上线时先在测试 PR 上确认实际 check 名，再写进 ruleset。
- `gates` 选错检查：先在本地跑 `nix run .#vuna-dev -- checks plan <labels>`，再检查 PR 的 `type:*` /
  `pkg:*` / `area:*` 是否完整。
- PR 一直 `BEHIND`：正常；合并队列会在最新 main 上重新验证，不要 rebase。
- PR 全绿（`CLEAN`）但一直不进队列：GitHub 回归（community#209348），armed PR
  不再自动入队。`merge-queue-sweep.yml` 在每次 `ci` / `gates` 完成时扫描全部 open PR；
  手动用 `scripts/github/merge-queue.sh sweep [--dry-run]` 或 `enqueue <n>`。`mergeMethod`
  恒为 `SQUASH` 是已知表现，不是原因。
- PR 是 `BLOCKED` 且 `gates / run` 显示 Expected：通常是 triage 标签事件导致最新
  suite 被取消（gh#399）。`gates` 不再由 `labeled` / `unlabeled` 触发；sweep 会重跑最新
  被取消的 run。仍不恢复时用 `gh workflow run gates.yml --ref <branch>` 手动重跑。
- 队列一直等 check：确认 `gates.yml` 有 `merge_group` 触发器，且 `pr / run` / `gates / run`
  在组合 head 上有结论；检查 `merge_group.head_ref` 是否能解析出 PR 号。
- PR 被移出队列：看 PR 时间线的原因；冲突才 rebase，检查失败就修，超时重新 arm。
- PR 冲突：解冲突由创建该 PR 的作者在它的 worktree 里做，`push --force-with-lease` 与重新
  arm 由 orchestrator 做（见「合并队列」段）；作者不在时按 PR 描述与冲突文件清单接管。
- `gh pr checks` 看不到队列：用 `scripts/github/merge-queue.sh status`；队列状态只在 GraphQL。
- auto-merge 没打开：确认 PR 非 draft、同仓库、没有 hold 标签；队列启用后不再需要
  `strict up-to-date`。
- `main-red` issue 重复：确认 `main-red.yml` 已合入 main；guard 依赖同一个 issue 的
  assignee 与状态。
- `pr-triage` / `automerge` / `main-red-guard` 没跑：它们用 `pull_request_target`，workflow
  从默认分支读取；修改必须先合入 main 才会对该 PR 生效。若是 `startup_failure`（0s、无日志），
  先看「Actions 事件策略」——默认策略会阻止该事件，跑
  `scripts/github/github-actions-policy.sh` 补策略。
- `issue.sh status` 写不进去：确认 issue 未关闭（关闭的 issue 不能设 open 类状态）；
  status 是 public preview，仓库未开通时 REST 会忽略该字段。
- 标签迁移失败：先跑 `scripts/github/github-labels.sh --sync`，再跑 `--migrate`；脚本只加新标签、
  删旧标签，不直接重命名。
- 没有 `pkg:*` / `area:*`：`scripts/github/pr-labels.sh` 对路径做映射；新增目录时同步补映射与
  `checks/registry.toml` 的 `[plan]`。

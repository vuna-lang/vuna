# GitHub 参考：issue、标签、门禁与合并队列

本页是仓库的 GitHub **参考**：issue 状态机、标签含义、按改动面与包图选择的 PR 门禁、
合并队列机制、Actions 事件策略与故障排查。**怎么做**（分支、提交整理、开 PR、合并、自举锚点
更新、phase、break-glass）只在 [workflow.md](workflow.md)；门禁语义见
[`../tooling/testing-gates.md`](../tooling/testing-gates.md)。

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
   Docs / Test / Epic）、`c:<pkg>` 标签（涉及多个包时加多个）、
   `scripts/github/issue.sh priority <n> P1`，按需加 milestone。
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
3. 设原生类型（`gh issue edit <n> --type ...`）与 `c:<pkg>` 标签，默认 Backlog；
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

### kind（改动类别）

`code` / `test` / `ci` / `docs` / `meta` / `bootstrap` 是改动类别，由 `pr-triage` 从改动路径
自动派生到 PR：

- `code`：包内 `lib/`、`app/` 或包 manifest（`vuna.toml`）；
- `test`：`tests/`、根 `test/` / `bench/` 与测试执行面；
- `ci`：GitHub Actions、`.githooks/`、`nix/`、`checks/`、`scripts/` 与 flake；
- `docs`：`docs/`、`.agents/` 与 `.md`（包括只改注释的 `.vuna`）；
- `meta`：仓库根未分类文件；
- `bootstrap`：`bootstrap.lock` 自举锚点；带这个标签的 PR 优先合并。

只改注释 / 空白的 `.vuna` 在门禁分类里算 `docs`，但 PR 标签只按路径派生；权威判定以
`vuna-dev verify plan --changed REV` / `vuna-test --changed` 的 lexer 结果为准。

### c:<pkg>（工作区包归属）

`c:<pkg>` 对应 `vuna.toml` 的成员包：`c:vunac`、`c:compiler-base`、`c:ir`、
`c:target-wasm`、`c:dev`、`c:base`、`c:core`、`c:plugin-kit`、`c:toolchain`、
`c:cli`、`c:obs`、`c:test`、`c:toolkit`、`c:json`、`c:fmt`、`c:lint`、`c:lsp`、
`c:repl`。

PR 上表示“这次实际改到了哪个包”，由路径自动派生；一个 PR 可以有多个 `c:*`。
关联 issue 的 `c:*` 不复制到 PR：issue 的包归属描述问题面，PR 只看本次改动面。

`kind + c:<pkg>` 只用于筛选与归属，不决定门禁。依赖传播（`lib/` 改动沿包图反向闭包、
`app/` 与 `tests/` 只影响本包）由 `Vuna.Toolkit.Changed` 在门禁侧计算，不编码进标签。
`area:*` 与 `pkg:*` 已退役；未登记标签由 `github-labels.sh --prune` 清理。

### 控制

- `needs-refinement`：等待 agent 查重、补全内容与元信息。
- `needs-info`：等待用户补充信息。
- `blocked`：PR 的 hold 标记（automerge 会让出队列）；issue 侧阻塞用原生 blocked by。
- `main-red`：main push 门禁失败事故单与修复 PR（由 `main-red.yml` 维护）。
- `nightly-red`：nightly / 手动全量失败事故单；不阻塞 PR。
- `breaking`：破坏性改动。
- `no-issue`：PR 不关联 issue（PR-only 改动的默认做法）。
- `backend`：后端矩阵提示；wasm / native 矩阵只在定时 / 手动跑，本地先跑
  `nix develop .#check -c vuna-dev verify run --profile pr --check vuna-tests-wasm` / `nix develop .#check-native -c vuna-dev verify run --profile pr --check vuna-native-conformance`。

### 债务

- `debt`：从旧债务清单迁移的未关闭债务；
- `debt:A` / `debt:B` / `debt:C` / `debt:D`：原分类（补丁 / 能力缺口 / 近似 / 结构妥协）；
- `debt:silent`：后果是静默错误；
- `debt:trigger`：触发条件型；
- `debt:future`：长期能力缺口，当前不排期。

文档和注释引用 issue 统一写 `gh#N`；issue 正文的 `Legacy-Debt: Dxx` 只用于迁移追溯。

标签定义在 [`.github/labels.yml`](../../../.github/labels.yml)，由
`scripts/github/github-labels.sh` 同步；未登记标签用 `--prune` 清理。issue status、issue type 与
Priority 字段不在标签表里。

`pr-triage` 在 PR 打开/更新时自动从标题前缀同步 `type:*`、从改动路径派生
`code` / `test` / `ci` / `docs` / `meta` / `bootstrap` 与 `c:<pkg>`、从关联 issue 继承
milestone，并按 draft / ready 推进关联 issue 的原生 status。关联 issue 的 `c:<pkg>`
不复制到 PR；门禁只按本次改动面用包图选择。
开 PR 与 issue 联动的步骤见 [workflow.md](workflow.md) §4。

## 门禁：profile + 计划器

检查登记在 `checks/specs/<name>.toml`：`cost` / `tags` / `requires` / `[[observe]]`
或 `[suite]`。没有固定分组表，也没有手写分片条目；选择由 `vuna-dev verify plan` 计算，本地与 CI
共用同一份计划。模型与词汇见 [verify.md](../tooling/verify.md)。

事件只决定 profile：

| profile | 内容 | 事件 |
| --- | --- | --- |
| `pr` | `fast` + 命中改动面的 `standard` + 命中的 slow 样本；预算 8 分钟 | PR |
| `merge` | `pr` + 命中改动面的其余 `standard` / `slow`；预算 18 分钟 | merge_group |
| `main` | 全部 `fast` + `standard`（含完整 gate / 包内测试） | main push |
| `nightly` | 全部 cost（含 e2e / verify / 自举 / 后端 / 浏览器） | `nightly.yml` 定时 / 手动 |
| `release` | 全部登记项（不受 `only:*` 限制；`deferred` 必须在 `checks/data/release-omissions.toml` 里带 issue 登记）；被测编译器是本版 stage2（`compiler-artifact`） | `release.yml`（tag 之前） |
| `edit` | 改动面 `fast`；本地提交前 | 本地 |
| `precommit` | 改动面 `fast` + `standard`；本地可选 | 本地 |

预算由 planner 强制：超出时把非 fast 项写进 `deferred[]` 并标注承接 profile（`pr` → `merge`，
`merge` → `main`），CI 的 plan 步骤会打印。`nightly` / `main` 不设预算上限，`nightly` 的
`deferred` 必须为空。

`verify.yml` 是 PR / merge_group / main push 的门禁入口；`nightly.yml` 与 `release.yml`
用同一个可复用 workflow（`_verify.yml`）跑各自的 profile。`_verify.yml` 只做三件事：

1. `plan`：labels、工具链构建与计划折叠在同一个 runner 里。
   - labels：PR 上从标题前缀（缺失时用关联 issue 的 issue type）得到 `type:*`，并从 diff
     判 `bootstrap`；`merge_group` 上从 `head_ref` 里的组头 PR 取 type。路径维度不在这里算：
     plan 的 `--changed` 用包图派生 area 与受影响包。这一步只做 git 与 gh 读操作，不装 Nix。
   - build：先按编译器组用 4 个 build 槽并行预热 `.#prewarm-compiler`（`nix develop` 默认
     `max-jobs=1`，串行建同一批派生会把槽空出来），冷树上的 plan 步骤随后基本只查询缓存。
   - plan：`verify plan --profile pr|merge|main|nightly|release --json` 写出 `plan.json`，CI 从
     `plan.json` 派生执行 matrix；fast 项合成一个 `core` job，其余每项一个 job。`plan.json`
     写进 step summary。这一步只读 git、`checks/` 登记表与 case 清单，用最小化的
     `.#plan` devShell（`vuna-dev` + `vuna-test`）跑，不进 `.#check` 那个会拉
     gdb / node 等工具闭包的 shell。
   - 工具面增量：计划里 `warm=tools` 时再补 `.#prewarm-tools`（只多 cli / cost / lsp / repl）。
   - push：推 `.#prewarm-<warm>` 到 Cachix。
   - 统计：`side` / `warm` / 估算写进 step summary，并上传 `ci-scope` artifact。
2. `run`：按 matrix 执行，每项用自己的 `refs` 与片内并发；不重新选择。
3. `gate`：不装 Nix、不跑检查，只聚合 `plan` / `run` 的结论。required check 是
   **`verify / gate`**；plan 失败、任一 run 失败都会让它失败，空计划允许 `run` skipped。

本地预览与执行（完整 PR 门禁由 CI 在开 PR 后跑；下面是预览 / 复现）：

```console
nix develop .#check -c vuna-dev verify plan --profile pr --changed origin/main
nix develop .#check -c vuna-dev verify run --profile pr --changed origin/main
nix develop .#check -c vuna-dev verify run --profile merge --changed origin/main --label type:perf
```

需要强制完整层时用 `--profile main` / `--profile nightly`，或 `gh workflow run verify.yml --ref <branch>`；
不再有人工 `main` / `nightly` profile 标签。

## 分区统计

每次 verify 运行在 plan job 里上传 `ci-scope` artifact（`profile` / `side` / `warm` / 估算 /
items）。按侧汇总最近一个窗口：

```console
scripts/github/ci-scope.sh week            # 文本表：side / runs / warm / 中位估算 / 墙钟 / 排队
scripts/github/ci-scope.sh week --json     # 一行 JSON，贴进 issue / 决策记录
```

`side=both` 的运行占比就是跨区 PR 比例；`side` 直接取包目录（`packages/tools/` = tools），
区域分层已落成（DEC-regions），不再以拆仓为目标。

## 二进制缓存

公开 Cachix 缓存 `vuna-lang`（OSS 免费档 5 GB，满额按 LRU 淘汰旧代）。它只承担本仓的
CI 产物：`.#prewarm-compiler`（编译器 + fmt / lint / doc / dev / test / release / 后端
+ 每个库包的 store）或 `.#prewarm-tools`（再加产品入口与 cost / lsp / repl）、
`vuna-builtin-artifact` / `vuna-core-state` / `vuna-native-ir` 三个构建期入口（定时构建还推
native 编译器），写入者是 `plan` job（`_verify.yml`，所有事件）。
面向用户的产品捆绑包 `vuna` 不预热：没有 CI job 消费它，本地 `nix build .#vuna` 直接构建。

- 第三方工具闭包（gcc / node / git …）直接从 `cache.nixos.org` 取，不另设 GHA
  store 缓存：实测从 cache.nixos.org 冷取与恢复 477 MB 的 GHA 存档总耗时相当
  （8–14s vs 9–12s），恢复还要多付解压与 store 注册，净亏约 7–10s/job。
- 工具链每个事件只建一次：`plan` job 先用 4 个 build 槽并行建 `.#prewarm-compiler`，
  `warm=tools` 时再补 `.#prewarm-tools`，两者推 Cachix（PR / `merge_group` / main push /
  定时 / 手动都在这里）；`run` 的每个 matrix job 都 `needs: plan`，用 `.#prewarm-<warm>`
  从 substituter 取，不再各自预热。
- fork PR 拿不到 secret，写不进缓存：`plan` 仍会建一次，`run` 的每个 job 也各自重编。
- 本机不预热、不推缓存：写入者只有 CI 的 `plan` job。代价是每次 push 后第一个 run 在 `plan`
  job 里冷建该树的增量闭包——改到的插件与其库包 store 要重编，未变的部分从缓存取；
  同树后续 run 直接命中。
- `drvPath` 只依赖源码树，所以 PR head 与 rebase 后的 `merge_group` 树相同时直接命中同一批
  store path；main push 也能复用 PR 已推的产物。
- **check 不再是派生**：门禁由 `vuna-dev verify run` 实跑脚本，缓存里只有工具链与包派生；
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
[merge-queue-sweep.yml](../../../.github/workflows/merge-queue-sweep.yml) 在 `ci` / `gates`
完成时**扫描全部 open PR**，把「已 arm、无 hold、`CLEAN`、不在队列」的 PR 补 enqueue；
`automerge.yml` 只负责 arm / disarm。`schedule` 仍保留，但 GitHub 会大幅延后（实测
5–22 小时一次），不能当作主路径依赖。

对 `BLOCKED` 且 required check 停在 Expected 的 PR（最新 check suite 被取消，gh#399），
sweep 会重跑该 head 上最新的 cancelled `gates` / `ci` run；重跑完成后的 `workflow_run`
再负责入队。失败重跑需要 `actions: write`。

启用顺序：先合并 workflow 改动（`verify.yml` / `verify.yml` 的 `merge_group` 支持），再跑
[scripts/github/github-branch-protection.sh](../../../scripts/github/github-branch-protection.sh) 打开
队列；反过来的话 required checks 在 `merge_group` 上还没有报告者。

队列配置在 [scripts/github/github-branch-protection.sh](../../../scripts/github/github-branch-protection.sh)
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
冲突文件清单处理，不靠猜、不用 `-X ours` / `-X theirs`；`bootstrap.lock` 冲突走重跑
`scripts/release/pin-bootstrap.sh <VERSION>`，不手选冲突两侧。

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

`main` 的 ruleset 由 [scripts/github/github-branch-protection.sh](../../../scripts/github/github-branch-protection.sh)
管理，required checks 是 `verify / gate`。没有 bypass；break-glass 流程见
[workflow.md](workflow.md) §10。

### 开 PR 脚本的失败码

`scripts/github/pr.sh open` 的前置校验失败码：`10` 不在副 worktree / 在 `main` / detached、
`11` 工作区脏、`12` 有 merge commit 或 `WIP` / `fixup!` / `squash!`、`13` 相对 `origin/main`
无提交、`14` push 失败、`15` 创建失败、`16` `main` 红灯（`--allow-main-red` 绕过）、
`17` 标题 / 正文不符合规范；进入守候阶段后沿用队列的 `0`–`8` / `124`。
`open --dry-run` 只校验并打印计划，不触网；`pr.sh status [branch]` 看队列位置 / 状态 / ETA。

## Actions 事件策略

`pr-triage` / `automerge` / `main-red-guard` 用 `pull_request_target`：workflow 从默认分支读取，
job 拿仓库写 token 与 secrets。GitHub 自 2026-12-02 起对公开仓库**默认阻止**该事件；没有覆盖
策略时 run 直接 `startup_failure`（0s、无日志），页面 annotation 指向
[securely using pull_request_target](https://gh.io/securely-using-pull_request_target#default-policy-for-pull_request_target)。

仓库用一条 repo 级 Actions policy `pull-request-target-ops` 放行，只匹配这三个 workflow 路径
（它们不 checkout、不执行 PR 代码，只读 PR 元数据并走 `gh api`）。用
[scripts/github/github-actions-policy.sh](../../../scripts/github/github-actions-policy.sh) 幂等创建 / 更新：

```console
scripts/github/github-actions-policy.sh --dry-run
scripts/github/github-actions-policy.sh
gh api repos/vuna-lang/vuna/actions/policies
```

新增使用 `pull_request_target` 的 workflow 时，把它加进脚本的 `workflow_paths` 再重跑，否则
仍是 `startup_failure`。策略只影响之后触发的 run；`startup_failure` 的 run 不能 retry，需要
新事件（push / reopen）或新 PR 才会重新验证。

## 常用查询

```console
gh issue list --search 'status:todo'
gh issue list --search 'status:backlog' --label needs-refinement
gh issue list --type Epic
gh issue list --label main-red --state open
gh issue list --milestone "native 自举"
gh issue list --label c:vunac --state all --search "elab in:title,body"
gh api "repos/vuna-lang/vuna/issues?issue_field_values=priority:High" --jq '.[].number'
scripts/github/issue.sh show <n>
gh pr view <n> --json autoMergeRequest,labels,isDraft
gh pr checks <n>
scripts/github/pr.sh wait <n>
scripts/github/merge-queue.sh status
```

## 故障

- `verify / gate` 一直 Expected：确认 `verify.yml` 在当前分支已生效，且
  `plan` / `run` job 有结论；首次上线时先在测试 PR 上确认实际 check 名，再写进 ruleset。
- `gates` 选错检查：先在本地跑 `nix develop .#check -c vuna-dev verify plan --profile pr --changed origin/main`，
  再看 `type:*` 与 diff 是否符合作者意图；`code` / `c:<pkg>` 等展示标签不参与选择。
- PR 一直 `BEHIND`：正常；合并队列会在最新 main 上重新验证，不要 rebase。
- PR 全绿（`CLEAN`）但一直不进队列：GitHub 回归（community#209348），armed PR
  不再自动入队。`merge-queue-sweep.yml` 在每次 `ci` / `gates` 完成时扫描全部 open PR；
  手动用 `scripts/github/merge-queue.sh sweep [--dry-run]` 或 `enqueue <n>`。`mergeMethod`
  恒为 `SQUASH` 是已知表现，不是原因。
- PR 是 `BLOCKED` 且 `verify / gate` 显示 Expected：通常是 triage 标签事件导致最新
  suite 被取消（gh#399）。`gates` 不再由 `labeled` / `unlabeled` 触发；sweep 会重跑最新
  被取消的 run。仍不恢复时用 `gh workflow run verify.yml --ref <branch>` 手动重跑。
- 队列一直等 check：确认 `verify.yml` 有 `merge_group` 触发器，且 `verify / gate` / `verify / gate`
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
- 标签同步失败：先跑 `scripts/github/github-labels.sh --sync`；未登记标签用 `--prune` 清理。
- PR 没有 `kind` / `c:<pkg>`：`scripts/github/pr-labels.sh` 对路径做映射；新增成员包时同步补
  `.github/labels.yml` 的 `c:*` 条目（`c:*` 只对 `vuna.toml` 的 workspace 成员产生）。

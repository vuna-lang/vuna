# 发布与版本

本页是版本口径、发布阶段、通道、待办与发布门禁的唯一说明；流水线的命令入口见
[workflow.md](workflow.md) §6，本页只管「版本是什么、什么能发、发之前必须满足什么」。

## 1. 两条产物线

| 产物    | 版本串                             | 触发                 | dirty  |
| ------- | ---------------------------------- | -------------------- | ------ |
| release | `<version>`                        | 发布 PR 合并后打 tag | 不允许 |
| local   | `<version>.local.<短 sha>[-dirty]` | 本地 `nix build`     | 允许   |

- `<version>` 是 `vuna.toml` 的 `[workspace] version`，值为**最近一次已发布的版本**。
- 版本串不带源码摘要：本地串的身份就是 git 提交（干净树短 sha，dirty 树 `<短 sha>-dirty`），跨
  workflow 的「同一棵树」用 git tree sha（§7.1）。
- 不读构建墙钟（纯求值里没有 `currentTime`，同一份源码必须同一个串）；不是 git 源时退回源树时刻
  `<北京日期>T<北京时间>`，要额外墙钟标识用 `--impure VUNA_BUILD_DATE=…`。`.local` 在预发布段
  （参与排序），版本串没有 build metadata 段。
- 两种口径由 `nix/lib/version.nix` 生成（`VUNA_BUILD_KIND` / `VUNA_BUILD_DATE` 注入，需要
  `--impure`）；裸 `nix build` 退回 local + 源树最后修改日期（UTC+8），release 在 dirty 树上直接
  失败。
- 完整串写在产物根的 `build-version`，不编译进二进制（否则每次源码变化都会让全部库派生的哈希改变、
  跨 PR 缓存落空）；`vuna --version` / `vunac --version` 读它，缺失时回退编译期版本号。

## 2. 版本真源

`vuna.toml` 的 `[workspace] version` 是唯一真源，只在发布 PR 里前进。`Vunac.Base.Version` 是构建期
生成的模块（`vunaVersion` / `vunaBuildKind` / `vunaBuildDate` / `vunaSourceHash` / `vunaIsDirty`），
提交的那份只是没有 nix 时的占位。`vuna --version`、`vuna version` 与 LSP `serverInfo.version` 用同
一个值。

## 3. 发布阶段

| 阶段   | 版本串          | 允许的改动                   |
| ------ | --------------- | ---------------------------- |
| alpha  | `X.Y.Z-alpha.N` | 功能与大改动                 |
| beta   | `X.Y.Z-beta.N`  | 功能冻结，只做稳定化         |
| rc     | `X.Y.Z-rc.N`    | 发布冻结，只修阻断发布的问题 |
| stable | `X.Y.Z`         | 正式版                       |

- 同一 base 版本内阶段只能前进（alpha → beta → rc → stable）；允许向前跳阶段（alpha 直接到 rc /
  正式版），也允许 hotfix 直接发正式版。
- **全局只有一条严格递增的发布序列**：候选版本必须严格大于所有已发布版本。所以 `0.2.0-alpha.1`
  之后不能再给 `0.1.x` 打 hotfix；`vuna-release check` 用已发布 tag 集合（`--tag`）校验这一条。

## 4. 通道

通道是**已发布版本的投影**，没有文件：

| 通道       | 指向                       | 别名     |
| ---------- | -------------------------- | -------- |
| `unstable` | 任何阶段的最近一次发布     | `alpha`  |
| `beta`     | 阶段 ≥ beta 的最近一次发布 |          |
| `rc`       | 阶段 ≥ rc 的最近一次发布   |          |
| `stable`   | 最近一次正式版             | `latest` |

因此 `unstable = alpha ≥ beta ≥ rc ≥ stable = latest` 是解析结果的天然性质：更宽的通道不会指向更旧
的版本。解析由 `vuna-release channel <name> <tag>...` 完成。`nightly` 通道只解析历史的
`nightly-<日期>` 预发布 tag（不再产生新构建）。

## 5. 待办与 `BOOTSTRAP-TODO`

`TODO.md` 按允许版本分组，条目的允许版本 = **在该版本发布之后才可以开始做**。预览版只校验结构；
正式版 R 发布时，允许版本严格小于 R 的条目必须全部完成并删除（等于 R 的要等 R 发布后才放开）；
被跳过的中间版本不改变这条比较。`##` 标题只能是合法版本，没有「未排期」分区——还不知道要等哪个
版本的工作留在 issue 待办池（`status:todo` + `needs-refinement`）。跨版本 issue 打 `need-release`
标签，并在条目里用 `(#N)` 带上 issue 号。

源码里「等某版本发布后才能做」写成 `-- BOOTSTRAP-TODO(0.1.2-alpha.12): 用新语法重写入口`，语义与
`TODO.md` 相同：只有正式版按 `允许版本 < 发布版本` 清零。典型场景：新语法在该版只加了**解析与
检查**，源码还不能用——自举锚点（上一版编译器）不认识它，等锚点前进后才能用。

## 6. CHANGELOG

`CHANGELOG.md` 只记录正式版，分类是 Added / Changed / Deprecated / Removed / Fixed / Security，标题按
版本倒序；正式版门禁要求存在对应段落且至少一条变更。预览版不进 changelog，发布说明由
`git log v<上一个发布>..HEAD` 现生成。正式版的变更集从**上一个正式版**算起（一整轮 alpha / beta /
rc 的聚合），预览版从**上一个发布**算起。

## 7. 流水线

发布分四段（bump 入队与队列门禁 → 校验 → 构建与发布 → 锚点前进），`release.yml` 内部拆成 `preflight` /
`proof` / `chain` / `bundle` / `release` / `anchor` 六个 job。配置与前提先于构建判死：`preflight`
断言必需 secret，`proof` 按 tree 校验 bump 门禁的结论并读出 stage0 / stage2 摘要，拿不到或不一致
在两分钟内结束，不会起 40 分钟的链。自举链在 `chain` 里一次跑完（stage0 → stage3）并断言 fixed
point 与「链产物 == proof 认证的产物」，同一份输出给出发布资产（stage3）与**这一版自己的编译器**
（stage2，与 stage3 逐字节相同）；`bundle` 用 stage2 重建产品包。

| 阶段             | 触发                                  | 做什么                                                                                                                                                                                                                                                                                                   |
| ---------------- | ------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 1. bump PR       | `scripts/release/please.sh <version>` | 只改 `vuna.toml` 的 workspace 版本；PR 正文带发布说明（正式版取 `CHANGELOG.md`，预览版取 `git log`）；PR 上只跑 `pr` 门禁，绿后 `please.sh` 显式 `merge-queue.sh enqueue`。合并队列把批次 rebase 到最新 base，在 `merge_group` 上跑 `bump` 全量门禁并留下 `proof-<merge group tree>`（就是落地的那棵树） |
| 2. preflight     | `release.yml`                         | 断言必需 secret（`CACHIX_AUTH_TOKEN`、`AUTOMERGE_TOKEN` 非空且是用户 token，否则不进构建）、读版本、钉住发布提交、读构建版本串；已发布的版本直接跳过                                                                                                                                                     |
| 3. proof         | `release.yml`                         | 在构建之前按 tree 校验 bump 的 `proof-<tree>`，取出 stage0 / stage2 摘要；取回 bump 门禁的读数；不重跑门禁                                                                                                                                                                                               |
| 4. chain         | `release.yml`                         | 自举链 stage0（`bootstrap.lock`）→ stage3（与 bump 共享缓存），断言 stage2 == stage3 与 `stage-hashes.txt` 的 stage0 / stage2 等于 proof 的摘要；打包 `vunac-<version>` + `.s` 审计 + meta                                                                                                               |
| 5. bundle        | `release.yml`                         | 用本版编译器作锚点（`VUNA_ANCHOR_ARTIFACT`）重建 `.#vuna`：编译器 / 插件 / 库包 store 三处同源                                                                                                                                                                                                           |
| 6. tag / Release | `release.yml`                         | 组装 `SHA256SUMS` → 产物级验证（解包 bundle、编译器与 `stage3_binary_sha256` 对齐、native + wasm hello）→ 打 tag `v<version>` → 建 Release → 下载校验 `SHA256SUMS`                                                                                                                                       |
| 7. 锚点直推      | `release.yml`                         | 只改 `bootstrap.lock` 指向 `v<version>`，用 `AUTOMERGE_TOKEN`（管理员 PAT）直推 main；推不上去留下 `release-anchor` issue（版本、HEAD、运行链接），之后推成功时自动关闭                                                                                                                                  |

- **门禁在合并队列里**：bump PR 绿后由 `please.sh` 入队；`verify.yml` 的 `route` 对比 `vuna.toml`
  的 workspace 版本与批次 base 认出 bump 批次，构建本版 stage2 并跑全部登记项，失败发生在落地之前，
  不消耗版本号；版本门禁（`release-gate`：发布序列 / `TODO.md` / `CHANGELOG.md` / `BOOTSTRAP-TODO`）
  也在其中，bump 下用严格口径（`VUNA_RELEASE_STRICT=1`，「bump 到已发布 / 更低的版本」当场失败）。
  base 在队列校验期间由队列冻结，不再依赖抢 main 的空窗。chain / proof / 产物级验证任何一步失败都
  不会建 tag。门禁守候按名字等 `verify / gate`（repository ruleset 的 required check；
  `gh pr checks --required` 只读分支保护，读不到 ruleset）。
- **`release/*` 仍不进 automerge / sweep**：自动入队发生在门禁绿时，失败后会被反复重试；入队只由
  `please.sh` 显式做一次。`arm` 与 sweep 继续跳过 `release/*`，任何 PR 事件都不会把它踢出队列。
- **被测对象是本版编译器**：bump 的 `_verify.yml` 用 `compiler-artifact: stage2` 把 `VUNA_BOOTSTRAP` /
  `VUNA_ALT_NATIVE` / `VUNA_EXEC_PATH` 指向它，`anchor` 与 `stage1` 两档都跑在**要发货的那个二进制**
  上；产物级验证因此只断言身份对齐 + hello，不重复全仓自检。
- **tag 打在本次构建的提交**（`$GITHUB_SHA`），构建期间合并其它 PR 不影响这次发布；失败用同一运行
  的 re-run 重试，Release 已存在时整个发布跳过。锚点提交在 Release 之后，不参与这次 proof（proof 认
  merge_group 落地的 tree）；直推后 `main` profile 的 verify 仍会跑一遍作事后验证（`main-red` 兜底）。
- **手动恢复入口**：`release.yml` 允许在 `main` 上 `workflow_dispatch`。用于 bump 已经落地、但那时
  没有留下 proof（例如 bump 绕过了队列）的版本：先在 `main` 同一提交上 dispatch `verify.yml`
  （`release/<version>` 分支）拿到 `proof-<tree>`，再 dispatch 发布。proof 校验不跳过，已发布版本由
  `preflight` 跳过，重跑安全。
- 产物只提供 `x86_64-linux`（单平台）；要加平台时同时定命名与校验口径。

Release 每次上传的资产：

| 资产                                     | 内容                                                                                     |
| ---------------------------------------- | ---------------------------------------------------------------------------------------- |
| `vuna-<version>-x86_64-linux.tar.zst`    | 产品 bundle（安装布局，含 `kind=release` 的 `build-version`）                            |
| `vunac-<version>-x86_64-linux.tar.zst`   | 自举产物：`bin/vunac`（stage3，`--opt 3`）+ `lib/vuna/`（身份文件与包源码）+ `meta.json` |
| `vunac-<version>-x86_64-linux.s.tar.zst` | 与自举编译器同一次 pack 产出的 `.s` 文件集（只做审计）                                   |
| `vunac-<version>-x86_64-linux.meta.json` | 自举链身份：版本、opt 级别、stage0 与各跳摘要                                            |
| `readings-<version>-<check>-<file>`      | 带读数的 check 产出的原始报告；下一版回归对比的参照                                      |
| `SHA256SUMS`                             | 三个 tarball + 全部 `readings-*` 的 sha256                                               |

带读数的 check（`$OUT` 就是资产里的 `<check>/<file>`）：

| check                  | 文件                  | 内容                                                 |
| ---------------------- | --------------------- | ---------------------------------------------------- |
| `vuna-perf-programs`   | `programs.json`       | 运行时读数（ratio / 绝对耗时 / 产物字节）            |
| `vuna-artifacts`       | `artifacts.json`      | 产物尺寸、文件数、行数与分段构建时间                 |
| `vuna-cost-regression` | `cost-baseline.jsonl` | 本版定义代价基线（`cost analyze --format jsonl`）    |
| `vuna-cost-regression` | `cost-check.json`     | 与上一版对比的判定明细（`cost check --format json`） |

读数是**不可变资产**：必须在 `gh release create` 之前备齐，发布后不追加、不覆盖；仓库不存读数，
门禁的参照是「最近一个带该读数的发布」（`scripts/release/readings.sh`）。

自举链由 `scripts/release/bootstrap.sh` 执行，发布消费 stage3 二进制，`.s` 只做审计（二进制不一致
时用差异定位）。stage2 与 stage3 逐字节相同，所以 bump 门禁与 bundle 都用链里的 stage2。发布不写
仓库状态：`channels` 由 tag 现算，重复触发现有 tag 时直接跳过。

### 7.1 bump proof

bump 门禁通过后上传 `proof-<tree>`：`{tree, stage0Sha256, stage2Sha256, registryDigest, runId}`。
`release.yml` 的 `proof` job 在构建之前按 `tree`（队列落地的 tree 就是 merge_group 校验的 tree）
查找最近一份未过期的 proof：tree 与重新计算的 `registryDigest` 必须相等，stage0 / stage2 摘要
作为 `chain` 的期望值输出。`chain` 建完链后拿 `stage-hashes.txt` 的 `stage0_binary_sha256` /
`stage2_binary_sha256` 与它们比对，不一致就打印两边值——「bump 之后源码变了」与「链换了输入」都
落在这里，且都在建 tag 之前。`proof` 先于 `chain` 跑，缺失或不一致在两分钟内结束。
`registryDigest` 覆盖 `checks/`、`Vuna.Dev.Verify` 与两个 workflow，门禁登记变了也不会复用旧绿。
`bump` 不看 `only:*`，挂起清单在 `checks/data/release-omissions.toml`（每条带 issue），
`vuna-dev verify validate` 会拒绝未登记的 `deferred` 与修好后仍留在清单里的条目。读数由 bump 门禁
产出（`release-readings`），release 按 proof 的 `runId` 取回；接受回归时把仓库变量
`VUNA_RELEASE_ACCEPT` 设为 `<version>:<globs>` 再入队（`route` 只对当前版本生效，发布后删除）。

性能门禁比较**上一版发布的读数**：bump 起跑前用 `scripts/release/readings.sh fetch` 把最近一个带这
些读数的发布取到 `.ci/readings`，各 check 的 `--check` 从 `$VUNA_READINGS_DIR` 取基线；取不到时降级
为只报告（`PERF-CHECK-NO-BASELINE`），但本版读数必须产出——缺任何一个都让发布失败。

- **硬门（FAIL 阻止发布）**：产物尺寸 / 行数 / 二进制大小（`vuna-artifacts`，20%）、`vs_c` 的 RSS
  ratio 与产物字节（`vuna-perf-programs`，50%）、CPU ratio 的灾难级回退（2×；CPU 时间随频率 / 负载
  漂移，<2ms 的小项只报告）、cost 差分里未接受的界变差（含 `concrete → ⊤` / fuel 耗尽；定义集合
  漂移只报告）、以及 bump 集合里的增长率。
- **只报告**：绝对墙钟、`ns/op`、构建耗时与 RSS 的绝对毫秒（共享 runner 上不可比）。

`verify.yml` 的 `accept` 输入把指定项降级为 `accepted`，接受记录体现在当版 cost 读数里，仓库不留
「已接受」文件，也不靠改阈值或改基线过关。

### 7.2 在 tag 上重建

tag 指向的提交里 `bootstrap.lock` 还是**上一版**（锚点直推在 tag 之后），所以在 tag 上 `nix build`
仍用上一版编译器做 stage0：代码与版本串相同，**二进制字节不同**（发布资产由本版 stage3 构建）。
需要逐字节复现时，以 Release 里的 `vunac-<version>` 作 stage0（`VUNA_ANCHOR_ARTIFACT`）。

## 8. `vuna-release`

| 命令                                                                                                                 | 作用                                                      |
| -------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------- |
| `vuna-release version [--tag]`                                                                                       | 打印 `vuna.toml` 的 workspace 版本（`--tag` 带 `v` 前缀） |
| `vuna-release channel <name> <tag>...`                                                                               | 由已发布 tag 解析通道指向                                 |
| `vuna-release check --release <version> [--tag T]... [--todo P] [--changelog P] [--source D]... [--allow-published]` | 发布门禁                                                  |

`check` 一次跑完四类门禁：发布序列（严格递增）、`TODO.md`（结构 + 正式版允许版本）、`CHANGELOG.md`
（正式版必须成段）、源码 `BOOTSTRAP-TODO`（正式版按 `允许版本 < 发布版本` 清零）。它不碰网络、不跑
git：已发布 tag 由调用方传入，源码目录缺省是 `packages`。`--allow-published` 是常驻检查的口径：
`--release` 等于最近一次发布时不算错，只有更低的版本才是序列错误；日常 PR 的 `checks.release-gate`
用它，bump 门禁（`VUNA_RELEASE_STRICT=1`）不带这个开关，要求真正的未发布版本。

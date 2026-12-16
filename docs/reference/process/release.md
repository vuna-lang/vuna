# 发布与版本

本页是版本口径、发布阶段、通道、待办与发布门禁的唯一说明。发布流水线（打 tag、上传
产物）的命令入口见 [workflow.md](workflow.md)；本页只管「版本是什么、
什么能发、发之前必须满足什么」。

## 1. 两条产物线

| 产物 | 版本串 | 触发 | dirty |
| --- | --- | --- | --- |
| release | `<version>+h<源摘要>` | 发布 PR 合并后打 tag | 不允许 |
| local | `<version>.local.<北京日期>+h<源摘要>[.dirty]` | 本地 `nix build` | 允许 |

- `<version>` 是仓库根 `vuna.toml` 的 `[workspace] version`，值为**最近一次已发布的版本**。
- `h<源摘要>` 是**影响产物的源码**的内容摘要（store 路径的 12 位 nix32 前缀），**不是
  commit hash**：只覆盖包源码（`lib/` / `app/` / 包 manifest）、构建图（`nix/build/`）与
  自举编译器闭包断言（`nix/bootstrap/`）、flake 锁与 wasm 宿主；文档、测试、
  `CHANGELOG.md` / `TODO.md`、`checks/` / `scripts/` 与 `nix/` 下的其余文件（README、
  `tools/`）不参与，只改它们不会产生新版本号。
- `.local` 放在预发布段（参与排序），`+…` 是 build metadata（不参与排序）。
- 两种口径由 `nix/build/version.nix` 生成，构建入口用 `VUNA_BUILD_KIND` /
  `VUNA_BUILD_DATE` 注入（需要 `nix build --impure`）；裸 `nix build` 退回 local +
  源树最后修改日期（UTC+8）。release 在 dirty 树上直接失败。
- 完整串写在产物根的 `build-version` 文件里，不编译进二进制：编译期模块只带版本号，
  否则每次源码变化都会让全部库派生的哈希改变，跨 PR 缓存全部落空。`vuna --version` /
  `vunac --version` 读 `build-version`，缺失时回退编译期版本号。

## 2. 版本真源

`vuna.toml` 的 `[workspace] version` 是唯一真源，只在发布 PR 里前进。Nix 读取它得到包名与版本串；
`Vunac.Base.Version` 是构建期生成的模块（`vunaVersion` / `vunaBuildKind` /
`vunaBuildDate` / `vunaSourceHash` / `vunaIsDirty`），仓库里提交的那份只是没有 nix 时的
占位。`vuna --version`、`vuna version` 与 LSP `serverInfo.version` 都用同一个值。

## 3. 发布阶段

| 阶段 | 版本串 | 允许的改动 |
| --- | --- | --- |
| alpha | `X.Y.Z-alpha.N` | 功能与大改动 |
| beta | `X.Y.Z-beta.N` | 功能冻结，只做稳定化 |
| rc | `X.Y.Z-rc.N` | 发布冻结，只修阻断发布的问题 |
| stable | `X.Y.Z` | 正式版 |

- 同一 base 版本内阶段只能前进（alpha → beta → rc → stable），不能回头。
- 允许**向前跳阶段**（alpha 直接到 rc、alpha 直接正式版），也允许 hotfix 直接发正式版。
- **全局只有一条严格递增的发布序列**：候选版本必须严格大于所有已发布版本。这就是
  「不允许穿插」的可检查形式；后果是 `0.2.0-alpha.1` 之后不能再给 `0.1.x` 打 hotfix，
  旧线的问题要在当前线上修。

`vuna-release check` 用已发布 tag 集合校验这一条（`--tag`，来自 `git tag -l 'v*'`）。

## 4. 通道

通道不是独立状态，而是**已发布版本的投影**，没有文件：

| 通道 | 指向 | 别名 |
| --- | --- | --- |
| `unstable` | 任何阶段的最近一次发布 | `alpha` |
| `beta` | 阶段 ≥ beta 的最近一次发布 | |
| `rc` | 阶段 ≥ rc 的最近一次发布 | |
| `stable` | 最近一次正式版 | `latest` |

因此 `unstable = alpha ≥ beta ≥ rc ≥ stable = latest` 是解析结果的天然性质：
更宽的通道不会指向更旧的版本。解析由 `vuna-release channel <name> <tag>...` 完成。
`nightly` 通道只解析历史的 `nightly-<日期>` 预发布 tag（不再产生新构建）。

## 5. 待办与 `BOOTSTRAP-TODO`

`TODO.md` 按允许版本分组，条目的允许版本 = **在该版本发布之后才可以开始做**。预览版
（alpha / beta / rc）发布只校验结构；正式版 R 发布时，允许版本严格小于 R 的条目必须全部
完成并从文件删除（允许版本等于 R 的条目要等 R 发布后才放开）。被跳过的中间版本不改变
这条比较。

**每个条目都必须有允许版本**：`##` 标题只能是合法版本，没有「未排期」这种分区——还不知道
要等哪个版本的工作留在 issue backlog（`status:todo` + `needs-refinement`），不写进 `TODO.md`。

跨多个版本的 issue 打 `need-release` 标签，并在条目里用 `(#N)` 带上 issue 号。

源码里「等某个版本发布之后才能做」的改动写成：

```text
-- BOOTSTRAP-TODO(0.1.2-alpha.12): 用新语法重写入口
```

它的允许版本语义与 `TODO.md` 相同：只有正式版按 `允许版本 < 发布版本` 清零，预览版不拦截。
出现这种标记的典型场景：某个新语法在 `0.1.2-alpha.12` 里只加了**解析与检查**，但源码自己
还不能用——自举锚点（上一版发布的编译器）不认识它；等含解析器的 `0.1.2-alpha.12` 发布、
锚点前进之后，才能在后续 PR 里使用。

## 6. CHANGELOG

`CHANGELOG.md` 只记录正式版；分类是 Added / Changed / Deprecated / Removed / Fixed /
Security，标题按版本倒序。正式版发布门禁要求存在对应段落且至少一条变更。预览版不进
changelog：它们的发布说明由 `git log v<上一个发布>..HEAD` 现生成。

正式版的变更集从**上一个正式版**算起（一整轮 alpha / beta / rc 的聚合）；预览版从
**上一个发布**算起。

## 7. 流水线

发布分三段（bump 门禁 → 校验与构建 → 锚点前进）；`release.yml` 内部拆成
`preflight` / `chain` / `proof` / `bundle` / `release` / `anchor` 六个 job。自举链在 `chain`
里一次跑完（stage0 → stage3）并断言 fixed point，同一份输出里给出发布资产（stage3）与
**这一版自己的编译器**（stage2，与 stage3 逐字节相同）；`proof` 校验 bump 门禁的结论，
`bundle` 用 stage2 重建产品包，两者并行。**bump 先合，产物在 bump 的合并提交上构建，tag
打在这个提交上，锚点随后自动前进**：

| 阶段 | 触发 | 做什么 |
| --- | --- | --- |
| 1. bump PR | `scripts/release/please.sh <version>` | 只改 `vuna.toml` 的 workspace 版本；PR 正文带这一版的发布说明（正式版取 `CHANGELOG.md` 段落，预览版取 `git log`）与计划预览（条目数 / 挂起清单）；门禁在 PR 上走 `bump` profile（本版 stage2 + 全部登记项），通过后留下 `proof-<digest>`；`please.sh` 等绿后直接 rebase 合并（绕过队列） |
| 2. preflight | `release.yml` | 读版本、钉住发布提交、读构建版本串、跑 `vuna-release check`（序列 / 正式版 TODO / CHANGELOG / BOOTSTRAP-TODO）；已发布的版本直接跳过 |
| 3. chain | `release.yml` | 自举链 stage0（`bootstrap.lock`）→ stage1 → stage2 → stage3 的派生（与 bump 共享缓存），断言 stage2 == stage3；打包发布资产（`vunac-<version>` + `.s` 审计 + meta） |
| 4. proof | `release.yml` | 校验 bump 的 `proof-<digest>`（digest / 锚点 / stage2 / 门禁登记指纹），并取回 bump 门禁的读数；不再重跑门禁 |
| 5. bundle | `release.yml` | 用本版编译器作锚点（`VUNA_BOOTSTRAP_LOCAL`）重建 `.#vuna`：编译器 / 插件 / 库包 store 三处同源 |
| 6. tag / Release | `release.yml` | 组装 `SHA256SUMS` → **产物级验证**（解包 bundle、包里的编译器与 `stage3_binary_sha256` 身份对齐、native + wasm hello）→ 打 tag `v<version>`（指向该提交）→ 建 Release（含 bundle / 自举编译器 / `.s` / meta / 读数）→ 下载回来校验 `SHA256SUMS` |
| 7. 锚点直推 | `release.yml` | 只改 `bootstrap.lock` 指向 `v<version>`，用 `AUTOMERGE_TOKEN`（管理员 PAT）直推 main |

- **门禁在 bump PR 上**：`bump` profile 用这一版的 stage2（与 stage3 逐字节相同）跑全部登记项，
  失败发生在**合并之前**，不会消耗版本号。`please.sh` 只在序列错误（版本号未前进 / 已发布）时
  中止；其它门禁失败只提示，需要人确认后重新整理 PR。`release.yml` 只校验 proof、组装产物；chain / proof /
  产物级验证任何一步失败都不会建 tag。
- **发布门禁的被测对象是本版编译器**：bump 的 `_verify.yml` 用 `compiler-artifact: stage2` 把
  `VUNA_BOOTSTRAP` / `VUNA_ALT_NATIVE` / `VUNA_EXEC_PATH` 指向这一版自己的编译器，所以
  `anchor` 与 `stage1` 两档都跑在**要发货的那个二进制**上。
- **产物级验证不重复全仓自检**：bump 门禁已经在与 tarball 里的 `bin/vunac` 逐字节相同的二进制上
  跑过 `vuna-typecheck-all`，所以这一步改为断言身份对齐（`stage3_binary_sha256`），再跑
  native / wasm hello 与安装布局 / 版本串断言。
- **tag 打在本次构建的提交**（`$GITHUB_SHA`），不是构建期间可能前进后的 main HEAD：构建期间合并
  其它 PR 不影响这次发布。发布由 `vuna.toml` 或 `release.yml` 自身落到 main 触发；失败用同一个
  运行的 re-run 重试（不会换提交），Release 已存在时整个发布跳过。
- 锚点提交只影响开发环境的下一次构建：`bootstrap.lock` 不参与产物 `+h` 摘要，所以它可以在发布
  之后单独前进；稳定后 main 上的锚点始终等于当前版本。
- 锚点提交**直推 main**（不经过 PR/队列）：`AUTOMERGE_TOKEN` 是仓库管理员 PAT，
  `scripts/github/github-branch-protection.sh` 为 `RepositoryRole: admin` 开了 ruleset bypass。
  发布 job 里的门禁只有 `bump` profile 留下的 proof 与自举链，`release.yml` 不重跑门禁；锚点文件又不参与产物
  摘要；直推之后 `main` profile 的 verify 仍会作为事后验证跑一遍（失败由 `main-red` 兜底）。
- 产物只提供 `x86_64-linux`（单平台，不做多平台矩阵）；要加平台时同时定命名与校验口径。
- Release 每次上传的资产：

  | 资产 | 内容 |
  | --- | --- |
  | `vuna-<version>-x86_64-linux.tar.zst` | 产品 bundle（安装布局，含 `kind=release` 的 `build-version`） |
  | `vunac-<version>-x86_64-linux.tar.zst` | 自举编译器：`bin/vunac`（stage 3，`--opt 3`）+ `build-id` + `build-version` + `meta.json` |
  | `vunac-<version>-x86_64-linux.s.tar.zst` | 与自举编译器同一次 pack 产出的 `.s` 文件集（只做审计） |
  | `vunac-<version>-x86_64-linux.meta.json` | 自举链身份：版本、opt 级别、stage0 与各跳摘要 |
  | `readings-<version>-<check>-<file>` | 带读数的 check 产出的原始报告（见下表）；下一版回归对比的参照 |
  | `SHA256SUMS` | 三个 tarball + 全部 `readings-*` 的 sha256 |

  带读数的 check（`$OUT` 就是资产里的 `<check>/<file>`）：

  | check | 文件 | 内容 |
  | --- | --- | --- |
  | `vuna-perf-programs` | `programs.json` | 运行时读数（ratio / 绝对耗时 / 产物字节） |
  | `vuna-artifacts` | `artifacts.json` | 产物尺寸、文件数、行数与分段构建时间 |
  | `vuna-cost-regression` | `cost-baseline.jsonl` | 本版定义代价基线（`cost analyze --format jsonl`） |
  | `vuna-cost-regression` | `cost-check.json` | 与上一版对比的判定明细（`cost check --format json`） |

  读数是**不可变资产**：必须在 `gh release create` 之前备齐，发布后不追加、不覆盖。仓库不存
  读数；门禁的参照是「最近一个带该读数的发布」（`scripts/release/readings.sh`）。

- 自举链由 `scripts/release/bootstrap.sh` 执行：stage0（`bootstrap.lock` 指向的上一版产物）→
  stage1 → stage2 → stage3，要求 `sha256(stage2) == sha256(stage3)`。发布消费的是 stage3
  二进制；`.s` 只做审计，二进制不一致时用它的差异定位。stage2 与 stage3 逐字节相同，所以
  bump 门禁与 bundle 构建都用链里的 stage2，与发布资产的打包并行。
- 产品 bundle 用**这一版自己的编译器**作 stage 0 重建（`VUNA_BOOTSTRAP_LOCAL` 指向链里的
  stage2）：编译器、插件与库包 store 三处 `cache-tag` / `build-id` 同源，且 bundle 里的编译器
  与 tag 同源（与 stage3 逐字节相同，产物级验证会断言这一点）。
- 发布不写仓库状态：`channels` 由 tag 现算；重复触发现有 tag 时直接跳过。

### 7.1 发布前提：bump proof

bump 门禁（`bump` profile，本版 stage2）通过后上传 `proof-<digest>`：
`{digest, stage0Sha256, stage2Sha256, registryDigest, runId}`。`release.yml` 在 chain 之后按
`digest`（`+h` 的 12 位）查找最近一份未过期的 proof，四项全部相等才继续；否则失败并指出是
哪一项不一致——「bump 之后源码变了」就落在这里。`registryDigest` 覆盖 `checks/`、
`Vuna.Dev.Verify` 与两个 workflow，门禁登记变了也不会复用旧绿。

`bump` 仍然是**不看 `only:*`** 的 profile（所有登记项都跑），挂起清单在
`checks/data/release-omissions.toml`，每条带 issue；`vuna-dev verify validate` 会拒绝未登记的
`deferred` 与修好后仍留在清单里的条目。`verify plan --profile bump --json` 的 `omitted[]` 就是
这次发布实际跳过的检查。`release` profile 保留给本地复现全量。

读数由 bump 门禁产出（`release-readings`），release 按 proof 的 `runId` 取回；接受回归用
`gh workflow run verify.yml --ref release/<version> -f accept=...` 重跑 bump 门禁（会重新产出
proof，digest 不变）。

性能门禁的比较对象是**上一版发布的读数**（`readings-<version>-…`）：bump 门禁起跑前用
`scripts/release/readings.sh fetch` 把最近一个带这些读数的发布取到 `.ci/readings`，各 check 的
`--check` 从 `$VUNA_READINGS_DIR` 取基线。取不到时降级为只报告（打印 `PERF-CHECK-NO-BASELINE`），
但本版读数必须产出——收集步骤缺任何一个都让发布失败。

按「跨机器可比」分两档：

- **硬门（FAIL 阻止发布）**：产物尺寸 / 行数 / 二进制大小（`vuna-artifacts`，20% FAIL）、
  `vs_c` 的 RSS ratio 与产物字节（`vuna-perf-programs`，50% FAIL）、CPU ratio 的灾难级回退
  （2×；CPU 时间随频率 / 宿主负载整体漂移，<2ms 的小项只报告）、cost 差分里未接受的界变差
  （含 `concrete → ⊤` / fuel 耗尽；定义集合漂移只报告）、以及 bump 集合里的增长率。
- **只报告**：绝对墙钟、`ns/op`、构建耗时与 RSS 的绝对毫秒（共享 runner 上不可比）。

`verify.yml` 的 `accept` 输入（逗号分隔 glob，在 bump 分支上重跑门禁时用）把指定项降级为
`accepted`；接受记录体现在当版 cost 读数里，**仓库不留「已接受」文件**，也不靠改阈值或改基线
过关。


### 7.2 在 tag 上重建

tag 指向的提交里 `bootstrap.lock` 还是**上一版**（锚点直推在 tag 之后），所以在 tag 上
`nix build` 会用上一版编译器做 stage 0：代码与版本串与发布资产相同，**二进制字节不同**（发布
资产由本版 stage3 构建）。这是「tag 只对应代码与版本、锚点随后前进」的取舍；需要逐字节复现
发布产物时以 Release 里的 `vunac-<version>` 作为 stage 0（`VUNA_BOOTSTRAP_LOCAL`）。

## 8. `vuna-release`

| 命令 | 作用 |
| --- | --- |
| `vuna-release version [--tag]` | 打印 `vuna.toml` 的 workspace 版本（`--tag` 带 `v` 前缀） |
| `vuna-release channel <name> <tag>...` | 由已发布 tag 解析通道指向 |
| `vuna-release check --release <version> [--tag T]... [--todo P] [--changelog P] [--source D]... [--allow-published]` | 发布门禁 |

`check` 一次跑完四类门禁：发布序列（严格递增）、`TODO.md`（结构 + 正式版允许版本）、
`CHANGELOG.md`（正式版必须成段）、源码 `BOOTSTRAP-TODO`（正式版按 `允许版本 < 发布版本`
清零）。它不碰网络、不跑 git：已发布 tag 由调用方传入，源码目录缺省是 `packages`。

`--allow-published` 是常驻检查的口径：`--release` 等于最近一次发布时不算错（发布之间的
常态），只有更低的版本才是序列错误。`checks.release-gate` 在每次门禁里用它；发布 job 与
`scripts/release/please.sh` 不带这个开关，要求真正的未发布版本。

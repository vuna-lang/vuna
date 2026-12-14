# 发布与版本

本页是版本口径、发布阶段、通道、待办与发布门禁的唯一说明。发布流水线（打 tag、上传
产物、nightly 构建）的命令入口见 [workflow.md](workflow.md)；本页只管「版本是什么、
什么能发、发之前必须满足什么」。

## 1. 三条产物线

| 产物 | 版本串 | 触发 | dirty |
| --- | --- | --- | --- |
| release | `<version>+h<源摘要>` | 发布 PR 合并后打 tag | 不允许 |
| nightly | `<version>.nightly.<北京日期>+h<源摘要>` | 每日定时 | 不允许 |
| local | `<version>.local.<北京日期>+h<源摘要>[.dirty]` | 本地 `nix build` | 允许 |

- `<version>` 是仓库根 `vuna.toml` 的 `[workspace] version`，值为**最近一次已发布的版本**。
- `h<源摘要>` 是**影响产物的源码**的内容摘要（store 路径的 12 位 nix32 前缀），**不是
  commit hash**：只覆盖包源码（`lib/` / `app/` / 包 manifest）、构建图、flake 锁与 wasm
  宿主；文档、测试、`CHANGELOG.md` / `TODO.md`、`checks/` / `scripts/` 不参与，只改它们
  不会产生新版本号。
- `.local` / `.nightly` 放在预发布段（参与排序），`+…` 是 build metadata（不参与排序）。
- 三种口径由 `nix/build/version.nix` 生成，构建入口用 `VUNA_BUILD_KIND` /
  `VUNA_BUILD_DATE` 注入（需要 `nix build --impure`）；裸 `nix build` 退回 local +
  源树最后修改日期（UTC+8）。release / nightly 在 dirty 树上直接失败。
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
| `nightly` | 每日构建（不来自发布 tag） | |
| `unstable` | 任何阶段的最近一次发布 | `alpha` |
| `beta` | 阶段 ≥ beta 的最近一次发布 | |
| `rc` | 阶段 ≥ rc 的最近一次发布 | |
| `stable` | 最近一次正式版 | `latest` |

因此 `nightly ≥ unstable = alpha ≥ beta ≥ rc ≥ stable = latest` 是解析结果的天然性质：
更宽的通道不会指向更旧的版本。解析由 `vuna-release channel <name> <tag>...` 完成。

## 5. 待办与 `BOOTSTRAP-TODO`

`TODO.md` 按目标版本分组，条目的目标版本 = **必须在这次发布完成**（比较用 `≤`，中文
「以下」含边界）；发布门禁要求目标版本 ≤ 本次发布版本的条目全部完成并从文件删除。
跳过中间版本发布时（例如 `alpha.13` 跳到 `beta.1`），被跳过版本的目标同样生效。

**每个条目都必须有目标版本**：`##` 标题只能是合法版本，没有「未排期」这种分区——排不上
版本的工作留在 issue backlog（`status:todo` + `needs-refinement`），不写进 `TODO.md`。

跨多个版本的 issue 打 `need-release` 标签，并在条目里用 `(#N)` 带上 issue 号。

源码里「等下一次发布才能做」的改动写成：

```text
-- BOOTSTRAP-TODO(0.1.2-alpha.13): 用新语法重写入口（alpha.12 已支持解析）
```

它的目标版本语义与 `TODO.md` 相同。出现这种标记的典型场景：某个新语法在本次发布里只
加了**解析与检查**，但源码自己还不能用——自举锚点（上一版发布的编译器）不认识它；等含解析器
的版本发布、锚点前进之后，才能在后续 PR 里使用。

## 6. CHANGELOG

`CHANGELOG.md` 只记录正式版；分类是 Added / Changed / Deprecated / Removed / Fixed /
Security，标题按版本倒序。正式版发布门禁要求存在对应段落且至少一条变更。预览版不进
changelog：它们的发布说明由 `git log v<上一个发布>..HEAD` 现生成。

正式版的变更集从**上一个正式版**算起（一整轮 alpha / beta / rc 的聚合）；预览版从
**上一个发布**算起。

## 7. 流水线

发布分两步，**产物在发布 PR 里构建，合并后只转正**：

| workflow | 触发 | 做什么 |
| --- | --- | --- |
| `release-prep.yml` | `release/<version>` 分支上的 PR / 手动 | 发布门禁 → 构建 bundle、自举链与 `vunac-<version>` → 上传到 `bootstrap` 产物库 → 把 `vuna.toml` 与 `bootstrap.lock` 写成同一个版本提交回 PR 分支 → 补跑一次全量 `verify` |
| `release.yml` | `vuna.toml` 变更落到 main / 手动 | 校验 `bootstrap.lock` 的版本 == workspace 版本 → 校验主分支的树与预构建产物的 `+h` 摘要一致 → 取回同一批字节 → 打 tag `v<version>` 并建 Release（不重建） |
| `nightly.yml` | 每日 `0 19 * * *`（北京 03:00）/ 手动 | `nightly` profile 全量门禁 → 构建 `kind=nightly`（版本日期取北京日期）→ 与上一夜摘要相同则跳过 → 更新滚动 `nightly` release |

**为什么这样分**：`bootstrap.lock` 必须指向「当前版本」（= 最近一次发布），而这一版在合并前
还没有产物；所以产物在 PR 阶段构建并放到公开的固定 URL（`bootstrap` 预发布，见 §7.2），PR
自己的 CI 才能拿它当 stage 0 验证。产物是源码树的纯函数（`+h` 摘要不含根目录的 `vuna.toml` /
`bootstrap.lock`），所以「PR 里构建」与「合并后同树重建」等价——`release.yml` 只需比对主分支
的 `.#vuna-build-version` 与产物 `meta.json` 的 `buildVersion`，不一致就拒绝发布（构建期间
main 前进了，重跑 `release-prep`）。

### 7.1 一次发布的顺序

1. `scripts/release/please.sh <version>`：切 `release/<version>`、放一个空提交占位、推开 PR
   （本地先跑一遍发布门禁；`CHANGELOG.md` / `TODO.md` / `BOOTSTRAP-TODO` 该补的在普通 PR 里补）。
2. PR 的 `release-prep`：门禁 → `.#vuna-build-version` → 自举链（stage0 = 当前 `bootstrap.lock`）
   → 打包 `vunac-<version>` → 用这一版的 stage3 重建 bundle → `SHA256SUMS` → 上传
   `bootstrap` 产物库 → 把 `vuna.toml` / `bootstrap.lock` 指向 `<version>` 并 amend 进占位提交
   → 补跑全量 `verify`（新 head 的 required check）。
3. 合并（rebase merge）。main 上那一刻就是：`vuna.toml` = `<version>`、`bootstrap.lock` = `<version>`。
4. `release.yml`：比对摘要 → 取回同一批字节 → 打 tag `v<version>`（指向合并提交）→ 建 Release。
   正式版发布说明取 `CHANGELOG.md` 段落，预览版取上一个发布 tag 起的 `git log`；末尾附
   `meta.json`（自举链身份）。

### 7.2 自举产物库

`bootstrap`（预发布）是自举锚点的**产物库**：`vunac-<version>-x86_64-linux.tar.zst` 等资产按
版本命名上传一次，`bootstrap.lock` 的 `url` 就指向这里。资产被 hash 钉住，**不要删除**。
两个 URL 指向同一批字节：产物库里的是 `bootstrap.lock` 用的固定地址，`v<version>` Release 里的
是面向用户的副本。

### 7.3 资产

产物只提供 `x86_64-linux`（单平台，不做多平台矩阵）；要加平台时同时定命名与校验口径。
每个 Release 上传：

| 资产 | 内容 |
| --- | --- |
| `vuna-<version>-x86_64-linux.tar.zst` | 产品 bundle（安装布局，含 `kind=release` 的 `build-version`） |
| `vunac-<version>-x86_64-linux.tar.zst` | 自举编译器：`bin/vunac`（stage 3，`--opt 3`）+ `build-id` + `build-version` + `meta.json` |
| `vunac-<version>-x86_64-linux.s.tar.zst` | 与自举编译器同一次 pack 产出的 `.s` 文件集（只做审计） |
| `vunac-<version>-x86_64-linux.meta.json` | 自举链身份：版本、opt 级别、stage0 与各跳摘要 |
| `SHA256SUMS` | 三个 tarball 的 sha256 |

- 自举链由 `scripts/release/bootstrap.sh` 执行：stage0（`bootstrap.lock` 指向的当前版本产物）→
  stage1 → stage2 → stage3，要求 `sha256(stage2) == sha256(stage3)` 且 stage2 / stage3 的
  `.s` 文件集逐字节一致。发布消费的是 stage3 二进制；`.s` 只做审计，不是任何构建的输入。
- 产品 bundle 用**这一版自己的 stage3** 作 stage 0 重建（`VUNA_BOOTSTRAP_LOCAL` 指向刚打包的
  `vunac-<version>-x86_64-linux.tar.zst`）：编译器、插件与库包 store 三处 `cache-tag` /
  `build-id` 同源，且 bundle 里的编译器与 tag 同源。
- 开发 / CI 的普通构建用 `bootstrap.lock`：它**就是当前版本**，与 `vuna.toml` 同一个提交前进，
  不存在「代码说 N、锚点还是 N-1」的窗口。
- 发布不写仓库状态：`channels` 由 tag 现算；重复触发现有 tag 时直接跳过。

## 8. `vuna-release`

| 命令 | 作用 |
| --- | --- |
| `vuna-release version [--tag]` | 打印 `vuna.toml` 的 workspace 版本（`--tag` 带 `v` 前缀） |
| `vuna-release channel <name> <tag>...` | 由已发布 tag 解析通道指向 |
| `vuna-release check --release <version> [--tag T]... [--todo P] [--changelog P] [--source D]... [--allow-published]` | 发布门禁 |

`check` 一次跑完四类门禁：发布序列（严格递增）、`TODO.md`（结构 + 目标版本）、
`CHANGELOG.md`（正式版必须成段）、源码 `BOOTSTRAP-TODO`（目标版本清零）。它不碰网络、
不跑 git：已发布 tag 由调用方传入，源码目录缺省是 `packages`。

`--allow-published` 是常驻检查的口径：`--release` 等于最近一次发布时不算错（发布之间的
常态），只有更低的版本才是序列错误。`checks.release-gate` 在每次门禁里用它；发布 job 与
`scripts/release/please.sh` 不带这个开关，要求真正的未发布版本。

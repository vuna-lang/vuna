# 包存储与获取（package store / fetch）

本文记录**依赖如何被固定、包对象存在哪里、check/build 如何离线复用**。包格式与命令
一览见 [packages.md](packages.md)；终态方向与决策（D12–D15）见
[architecture-target.md](../architecture-target.md)。

## 1. 哈希命名（定稿）与输入面

全仓库统一用这套名字（`surface/code` 这类说法已退役）；完整角色表见
[cache.md](cache.md) 的「哈希命名」。

| 名称 | 输入 | 用途 | 何时变 |
| --- | --- | --- | --- |
| **内容摘要** `contentHash` | `vuna.toml` + `lib/**/*.vuna` + `app/**/*.vuna` + `test/**/*.vuna` 的 `(相对路径, 字节)`，按路径升序 | 不可变源的完整性校验（manifest 的 `hash`）、包对象地址 | 任何文件字节变化（含注释、测试） |
| **语义身份** `identityHash` | 包名 + `[export]` + 各依赖的 `(别名, 摘要)` + 每个文件的 `(路径, 内容摘要)` | 分发/pin 身份：manifest `identity`、registry 条目、`vuna deps pin` 写回、fetch/check 校验；**不参与缓存失效**（D5 身份模型） | 声明面或任何源码语义变化 |

规范编码在 `Vuna.Compiler.Frontend.Canonical.Pkg`（codec `pkg-source 1`，原子文法同
`Base.Encoding`：`#tag;` / `i<n>;` / `s<len>:<bytes>` / `b0|b1` / `[<n>:…]`）。
roundtrip 自检：`examples/infra` 的 `pkg-canon-rt` / `pkg-identity-rt`。

**为什么 `path` 依赖不写摘要**（D12）：`path` 是工作树共变的可变输入，正确性由
「源内容哈希 → 模块接口哈希 → 依赖接口哈希链」保证；把摘要写进 manifest 会让每次改
依赖源码都要改上游 manifest，把「完整性」错配到「日常开发」。`git` / `url` 是不可变源，
必须带 `hash`。依赖身份由依赖根的**源码闭包 + manifest** 现场算
（`manifest:<toml 摘要>:<根源闭包摘要>`，见 [cache.md](cache.md)），不读独立身份对象；
依赖源码变化（含注释）会让依赖方多一次 miss，但不会假命中。

## 2. 项目内布局

```text
<项目根>/.vuna/packages/        # 项目根 = 最近带 [workspace] 的目录；没有则包目录自身
  objects/pkg/<64hex>           # 包对象：`pkg-source 1` 载荷 + Store framing，地址 = 内容摘要
  pkgs/<64hex>/                 # 物化视图（可删可重建）：文件树 + .origin + .complete（提交点）
  tmp/                          # 取包中转（git clone 等）
```

- **项目内物化**：git / url 依赖只落在发起项目自己的 `.vuna/packages`，不再有跨项目共享根，
  也没有 `roots/` 与跨项目 GC。
- **对象是唯一真源**：内容摘要即对象地址；写用 `Base.Effect.Fs` 的 `fsWriteFileAtomic`
  （`WriteFileAtomic`；handler 内部是 `@vuna@host@tryWriteFileAtomic` + 状态槽）。
- **`.origin` = 出处记录**：物化视图里每行一个 `depSourceText`（`git:<url>@<rev>` /
  `url:<u>`），由 fetch / pin 在写 `.complete` **之前**追加。`.complete` 是提交点，
  因此「视图完整 ⇒ 出处已记录」。
- **物化视图可丢弃**：读前校验 `.complete`，缺失/不符就重建；并发重复物化幂等。
- framing 复用 `Vuna.Compiler.Base.Store`，但 tag **不含编译器指纹**（`pkg-source/1`）：
  包对象只是源码字节，跨编译器版本复用。
- `.vuna/packages` 与编译器包状态 `.vuna/modules` 同级但互不影响：`deps clean` 只清
  `packages/`，从不碰模块状态。

## 3. 获取（`vuna deps fetch`）

```console
vuna deps fetch [--locked] [DIR]
```

| 源 | 行为 |
| --- | --- |
| `path` | 不复制、不物化；声明了 `hash` 就校验（不符报 `PKG_HashMismatch`），声明了 `identity` 就校验语义身份（不符报 `PKG_IdentityMismatch`）；没写则打印当前摘要 |
| `git` + `rev` + `hash` | 已物化且声明来源在 `.origin` 里 ⇒ `cached`（缓存命中也会复验 `identity`）；来源没登记 ⇒ 重新克隆并校验（摘要一致就登记出处）；否则克隆到 `tmp/` → checkout `rev` → 收集内容 → 校验摘要/身份 → 写对象 + 物化 + 登记出处 |
| `url` + `hash` | URL 直指 **`pkg-source 1` 对象文件**（不是 tar/压缩包；vuna 没有解压原语），下载后按 framing + 内容地址校验；声明 `identity` 时物化后复验；缓存命中的出处规则同上 |

- **只有 fetch 联网**：`check` / `build` / `test` 只读项目内物化视图，缺对象报
  `PKG_NotMaterialized`（消息里带 `vuna deps fetch` 提示），绝不隐式取包。
- `--locked`：不联网，只检查项目内视图是否已物化；缺失即失败。
- 传输外置给宿主：`git`（clone/checkout）与 `curl`（URL 下载）。语言内只有裸 TCP 原语，
  **不实现 TLS**；HTTPS 由宿主工具的证书栈承担。
- 摘要不符时**不写对象、不物化**：说明源被改写或声明过期，需人工确认后用正确摘要重写。
- **出处也是身份**：`hash` 只固定内容，没证明这份内容来自 manifest 写的那条来源。声明的
  `git:<url>@<rev>` / `url:<u>` 必须出现在 `.origin` 里，否则报 `PKG_ProvenanceMismatch`
  （`--locked` 不联网，所以直接失败；不带 `--locked` 的 fetch 会从声明的源重取，
  摘要一致就把来源登记进 `.origin`）。
- `vuna deps pin` 对 git 依赖同时写 `hash`（完整性）与 `identity`（语义身份）；缓存命中路径
  也复验 `identity`，所以改错身份不会因项目内已物化而被放过。

## 4. 解析与失败模式

`Vuna.Compiler.Frontend.Packages.Pkg` 的依赖定位：

```text
DepPath rel      → <包目录>/<rel>
DepGit/DepUrl    → <项目根>/.vuna/packages/pkgs/<normalizeHash hash>   （校验 .complete）
```

项目根取「最近的 `[workspace]` 目录」，没有则取包目录自身；同一 workspace 的成员共享一份
`.vuna/packages`。路径依赖如果指向 workspace 外，仍以入口项目的根为准。

- 缺失/损坏 ⇒ `PKG_NotMaterialized`；hash 不符（path 显式锁定时）⇒ `PKG_HashMismatch`；
  声明的来源不在 `.origin` 里 ⇒ `PKG_ProvenanceMismatch`（`vuna deps fetch` 可修复：
  它从声明的源取一次，内容摘要一致就登记出处）。
- **包名唯一性不变**：一个依赖图内同名包只能出现一次（无版本号，D13）；需要多版本
  只能改名/分叉。
- 只读源码树（Nix 沙箱）：fetch 失败，已物化的 `.vuna/packages` 可直接 build；Nix 构建应把
  预物化目录作为源码输入的一部分，而不是在构建里联网。手工预物化的视图也要写 `.origin`
  （每行一个 `depSourceText`，见 §2），否则 check 报 `PKG_ProvenanceMismatch`。

## 5. 清理

```console
vuna deps clean [--dry-run] [DIR]        # 清当前项目的包对象族（objects/pkg + pkgs + tmp）
vuna deps prune [--dry-run] [DIR]        # 只删当前 workspace 依赖声明之外的包对象
```

`DIR` 默认 `.`，须是包根（有 `vuna.toml`）或 workspace 根；项目根按 §4 的规则确定。
`prune` 从项目根（含成员）收集引用集，manifest 缺失或解析失败直接报错退出，不把空
引用集当成「没有依赖」；没有跨项目 roots。删掉对象只造成一次重新取包，不影响正确性。
编译器包状态（`.vuna/modules`）不在清理范围内。

## 6. 静态索引与 `vuna deps add`

索引是**可选**的便利层（D14）：`name [@version] → (源, hash, identity?)`。`identity` 可选，
写回 manifest 后由 fetch/check 校验语义身份（内容完整性仍只由 `hash` 负责）。

```toml
# index/<name>.toml（[releases."<version>"] 用引号段名）
[package]
name = "greet"

[releases."1.2.0"]
git = "https://..."        # 或 url = "..."（pkg-source 对象文件）
rev = "<commit>"
hash = "sha256:<64hex>"
identity = "sha256:<64hex>"   # 可选；写回依赖声明并在 fetch/check 校验
```

包 manifest 里声明索引位置：

```toml
[registry]
index = "../registry"      # 目录 / file:// / http(s)://（后者由宿主 curl 取一次）
```

```console
vuna deps add greet@1.2.0 [DIR] [--dry-run] [--no-fetch]
```

- 无版本时取索引里的**最后一个**发布；版本精确匹配；版本不存在报可读错误（退出码 2）。
- 写回 `[dependencies]` 段的内联表行：同名行替换，否则段末追加；子表形式不猜、报错让
 用户手改。
- 默认随后 `vuna deps fetch`（命中 `cached` 不重复取）；`--no-fetch` 只改 manifest，
  `--dry-run` 只打印。
- **索引不可信**：写回的永远是摘要（+ 可选身份），之后 fetch/check 只认摘要；索引里的
  `identity` 与取到的包不符时 fetch 失败（`PKG_IdentityMismatch`），不会静默写回。

## 8. 已知边界

- **无版本号 / 无 lockfile**：manifest 即锁文件；`path` 依赖不锁定。
- **无跨项目共享**：同一 git 依赖在不同项目各存一份；删掉项目 `.vuna/packages` 即回到未物化。
- **无 registry 服务器（D14）**：静态索引（`name → version → (源, hash, identity?)`）是可选便利层，
  不是真源；包名只是本地别名，不需要全局唯一命名。
- **分发真实性是显式非目标（D14）**：不提供签名、撤销、透明日志或账户；`hash` 只保证内容
  完整，来源可信性由用户选择的 URL 决定。
- **`url` 只接受 `pkg-source 1` 对象文件**：解压/归档原语属 primitives 轨道，当前不引入
  tar/zip；GitHub release 归档需先由宿主解包并重新发布为对象文件。
- **静态索引单根（D14 便利层）**：只有 `[registry].index` 一个入口；多源/优先级/镜像/
  撤销列表不做，需要时单独立项。
- **git/curl 由宿主提供**：缺失时是宿主错误（与 `vuna pack` 依赖 `ocamlopt` 同级）。
- **导出面**：新模块 `Frontend.Canonical.Pkg` / `Frontend.Packages.Content` 在 `packages/compiler/vuna.toml` 的
  `[export]` 列表里，跨包（如 `examples/infra`）可直接 import。

## 9. 测试标签

- `90/steps_native/67_pkg_deps`：依赖声明三路写法、摘要规则、结构错误码、改依赖源码
  不动 manifest 的回归。
- `90/steps_native/68_pkg_fetch`：本地 git 仓库取包、摘要/身份不符、`--locked`、离线 check、
  `deps clean`、`pin`（写 hash + identity；缓存命中复验身份）、出处（同 hash 换仓库 /
  缺 `.origin` / rev 前进但 hash 没更新都不得复用缓存）、项目内物化位置。
- `90/steps_native/69_pkg_registry`：本地静态索引、`add` 的 dry-run/写回/自动 fetch/幂等、
  版本不存在、`--no-fetch`、`[registry]` 未知 key、索引 `identity` 写回。
- `90/steps_native/70_pkg_gc`：项目内 `deps prune` 保留当前 workspace 声明的对象、
  删除游离对象，不跨项目共享；在成员/源码子目录下裁剪不误删兄弟成员对象，
  manifest 读不出来时 fail-closed。
- `90/steps_native/81_pkg_errors`：`PKG_FetchFailed` / `PKG_HashMismatch` /
  `PKG_IdentityMismatch` / `PKG_IdentityMalformed` / `PKG_IndexMalformed` /
  `PKG_ProvenanceMismatch` 的结构化覆盖
  （侧车 `81_pkg_errors.diagcodes` 供 diag-coverage 读取）。
- `90/steps_native/64_infra`：`pkg-canon-rt` / `pkg-identity-*`（规范编码与两种摘要的输入面）。

## 相关阅读

- 包格式与命令：[packages.md](packages.md)
- 终态决策（D12–D15）：[architecture-target.md](../architecture-target.md)
- 缓存：[cache.md](cache.md)（输入寻址对象库）
- 存储层 framing：[cache.md](cache.md) 的「存储与 key」
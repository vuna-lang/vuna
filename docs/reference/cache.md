# 输入寻址对象库

本文记录 vuna 的缓存形态。取包对象仍是「按输入摘要寻址、存在即命中」；编译产生的模块状态
改为**固定路径 + 帧头输入摘要**：路径由包身份与模块名决定，帧头 codec 里的输入摘要不匹配
即 miss。进程内另有 `Driver.Graph` 的查询图，只决定「读什么、按什么层、是否复用」；没有会话
索引、没有依赖快照比较、没有写锁，节点也不单独落盘（见「查询图的边界」）。

输入寻址对象库只剩取包域：

| 域 | 内容 | 生命周期 |
| --- | --- | --- |
| `pkg-source` | 取来的包源码（tag `pkg-source/1`，见 [package-store.md](package-store.md)） | 显式 fetch；`deps clean` / `deps prune` 管理 |

编译产生的模块状态不再进对象库，按包落在 `<pkg>/.vuna/modules/<pkgKey>/<模块名路径>.state`
（见下）。

## 域与准入

**域 = `Base.Store` framing 的 tag 族**：`storeObjectTag "<kind>"` 的 kind，或独立 tag
常量去掉版本段（`packageTag = "pkg-source/1"` ⇒ `pkg-source`）。`checks/lib/store-domains.sh`
（`vuna-static` 的一部分）扫这三处来源（另含直接以字面量传给 Store 读写 / 编解码函数的
第一实参作兜底），与 `checks/data/store-domains.txt` 白名单比对；白名单外的域、白名单里
扫不到的域、以及一条都扫不到（`Store` API 改名导致门禁空跑）都失败。

当前域：

| 域 | 落盘位置 | 类型 |
| --- | --- | --- |
| `module-state` | `<pkg>/.vuna/modules/<pkgKey>/<模块名路径>.state` | `Driver.Iface.ModuleState` |
| `pkg-source` | `<项目根>/.vuna/packages/objects/pkg/<64hex>` | `Frontend.Packages.Pkg.PackageFile` 列表 |

准入要求：生产耗时 > 读取耗时、高频路径净省 ≥ 1 s、域名有对应阶段模型类型。
**中间表示**（`Cst` / `Ast` / `Rast` / `Core` / `Ir` / 效应机器）不建域。
`addrOf [kind, …]` 的**地址分段**是寻址规则，不是 Store tag 族，不进域名白名单。

`views/`、`check-outcome`、`tool-context`、`target-out`、`module-header`、`units`、`blobs`、
`splitptr` 都已删除。默认 `vuna pack` 直接写 `<pkg>/.output`；effect 测试与 REPL 动作在
私有临时目录编译运行；LSP/REPL 的 `ToolContext` 只在内存保留。

## 存储布局

```
<项目根>/.vuna/packages/            # 项目根 = 最近 [workspace]，否则包目录自身
  objects/pkg/<64hex>               # 取包对象族（`pkg-source 1`，见 package-store.md）
  pkgs/<64hex>/                     # 包物化视图（可删可重建）
  tmp/                              # 取包中转（可删）
```

取包对象地址 = `addrOf [kind, ...输入摘要]`（`Vunac.Loader.ContentAddress`，SHA-256）。

包目录里还有两类按包存放的状态：

- `<pkg>/.output/`：构建产物（见 [packages.md](packages.md)）；
- `<pkg>/.vuna/`：包状态。模块状态只有一个域：
  - `modules/<pkgKey>/<模块名路径>.state`：一个模块一个文件（覆盖写），帧头是
    tag `vuna-object 1/module-state/<编译器身份摘要>` + codec `module-state 2@<输入摘要>`。
    输入摘要 = `ClosureMod.cmAddr`（包身份 / 模块名 / 源摘要 / 包环境 / 直接依赖源摘要），
    与旧的对象地址同一套口径；编译器身份（`cache-tag`）只进 tag，不进输入摘要 / 载荷，
    因此同一份源码换二进制时输入摘要不变、tag 变 ⇒ miss。
    同一输入 + 同一身份的重复写是幂等的；输入或身份变化时帧头不匹配 ⇒ 按 miss 重算并覆盖
    同一路径。
    文件内部仍是标准 `Store` framing（magic / tag / codec / len / 载荷内容地址），
    读侧只读一个有界前缀（512 字节）就能拿到头，脏模块不必读载荷。
    升级前的 `.vuna/iface/` 与 `.vuna/core/` 不再被读取，可一次性删除（或 `rm -rf <pkg>/.vuna` 重建）。
    模块删除 / 改名会在 `modules/` 下留下孤儿文件；它们不会被读取，可直接删除或整体
    `rm -rf <pkg>/.vuna/modules`（只影响命中率，删了重算）。

  `VUNA_PKG_STATE=<dir>` 仍作为测试 / 只读沙箱的状态重定向（所有包写同一个目录，靠
  `<pkgKey>` 子目录隔离）；**不再把跨 worktree 共享同一状态目录当作设计目标**——
  固定路径下同名包会互相覆盖，正确性由帧头输入摘要保证，但命中率不保证。
  只读源码树（Nix store / 共享只读快照）拿不到可写目录时显式报错，不回退共享 store。
  该目录已进包内容 / 工具遍历的跳过名单，不进入 `contentHash` 与包摘要。

## 命中判定

| 场景 | 判据 | 未命中的代价 |
| --- | --- | --- |
| 包级 `check` | 读 `<包状态>/modules/<pkgKey>/<模块>.state` 的帧头：tag 里的编译器身份 == 当前 `cache-tag`，且 codec 里的输入摘要 == 当前 `cmAddr`（本包与依赖各自的状态目录） | 精化脏模块；依赖导出面缺件 ⇒ 递归构建依赖，仍缺才回退全量；依赖闭包里两个包导出同名模块 ⇒ 直接回退全量（歧义由 loader 报 `RN_AmbiguousModule`） |
| 包级 `build` | 没有产物缓存：每次都精化脏模块 → codegen → 链接 | 冷构建的完整成本 |
| 同树重复 `build` | `<pkg>/.output/build-meta.json` 与当前输入一致（含二进制身份 `cache-tag`） | 重跑 codegen + `ocamlopt` |
| 依赖身份 | 不读缓存：`manifest:<toml 摘要>:<根源闭包摘要>`（源码 + manifest 现场算） | —（依赖源码变化即换输入摘要） |
| 依赖 / 干净模块载荷 | 读同一 `.state` 文件的载荷（帧头已命中才读）；缺失 / 损坏 ⇒ 按 miss 重算 | 重算该模块（依赖面缺件则整包回退） |
| 依赖模块顺序 | 不读缓存：按（内容键, 模块名）确定性排序 | —（同一输入恒得同一顺序） |

`buildViewKey` / `checkIn` 已随 `views` / `check-outcome` 删除；包的构建输入由
`buildMetaText` 直接写进 `.output/build-meta.json`。

## 编译器身份

缓存 key 里的「编译器」段不是二进制指纹，而是**内容身份**：

- 编译器包（本包模块含 `Vunac.Loader.CompilerId`）的身份 = 本包源闭包（模块名 → 内容哈希，
  按名排序）+ 依赖身份摘要（源码闭包 + manifest）+ `vunac-id 2`（`Fingerprint.compilerIdOf`）；
- 其他包的身份 = 构建它的编译器的身份（继承）。

源闭包摘要不是多项式滚动：`(模块名, 内容键)` 经 `Bytes` 自定界编码后取 `Hash.contentKey`
（SHA-256 的 63-bit 派生键），与输入摘要 / 接口哈希同一口径。

`vuna pack` / `vuna compile` 把身份写进产物目录的 `build-id`（与 `build.sh` 同级）；
`build-meta.json` 的 `compiler` 段记录的是**二进制身份** `cache-tag`（不是 `vunaVersion`），
所以同版本不同二进制不会命中旧产物。
`nix/build/packages.nix` 装到 `$out/build-id`；`seed-ocaml/build-id` 由 rotation 一起生成、随信任锚点
入库。运行时读取顺序：`VUNAC_TAG`（排障/测试）→ `$out/build-id`（回退
`$out/bin/build-id`；构建布局读 `DIR/build-id`）→ 路径 + 大小 + mtime 兜底（未安装的临时产物）。

为什么不用二进制内容哈希：OCaml 后端的 DWARF 写构建目录（`DW_AT_comp_dir`），同源两次构建的
字节必然不同，内容哈希无法表达「同源同身份」。

### 缓存命名空间（`cache-tag`）

`build-id` 只由**源码闭包**决定：同一份源码由不同 seed 构建出的二进制仍共享 `build-id`
（旋转窗口内两者并不保证行为一致）。接口摘要、包摘要等缓存对象如果只按 `build-id` 寻址，
就可能把旧二进制写的结果当成本二进制的。

因此缓存键另有一层**二进制身份** `cache-tag`：`nix/build/packages.nix` 在构建
`vunac-seed` / `vunac-ocaml` / `vunac-native` 后写入 `$out/cache-tag`（= 产物二进制的 sha256），
产品安装时复制同一个文件。每个插件派生装到自己 `$out/` 的 `cache-tag` / `build-id` 都来自
**构建它的 seed**：产品与自动化工具面的编译器插件也是 seed 二进制，库包 store 同样由 seed
构建，三处的编译器身份必须同源，否则编译器插件进程与 LSP / REPL 进程各算一套 `pkgEnv`，
模块状态地址随进程分叉（check 写的 LSP 读不到）。运行时读取顺序：
`VUNA_CACHE_TAG`（排障/测试）→ `$out/cache-tag` → 回退 `build-id`（开发构建与旧安装）。

它只参与缓存 key，不写进产物、不参与 rotation 的 fixed point（`seed-ocaml/build-id` 仍是源码身份）。
代价是同一源码的两次字节不同构建会各自冷一次缓存；这是正确性优先的取舍。

### 模块状态命中键（`cache-tag` 进帧 tag）

模块状态（`.state`）同样按 `cache-tag` 换代：帧 tag 是
`vuna-object 1/module-state/<身份摘要>`，读侧同时比对 tag（编译器身份）与 codec
（输入摘要）。身份摘要 = `SHA-256(cache-tag)`，只含十六进制，且不写进载荷。

这说明 `stateObjectCodec`（`module-state 2`）与 `Iface.ifaceHashVersion` 这两个手写版本串
**不再是唯一防线**：它们只表达「载荷布局 / 摘要算法」的换代，靠人肉 bump；编译器行为变化
（同源码换二进制）由运行时身份自动兜住，不需要记得改版本串。改 codec 结构时仍要 bump
`stateObjectCodec`（读侧按它拒绝旧布局），但「换编译器」不再依赖它。

身份放在帧 tag 而不是输入摘要（codec）的原因：
- `cmAddr` 同时作为依赖方记录的 `msDepHashes` 落进载荷，掺身份会让「编译器身份」进入
  `.state` 载荷；放 tag 则载荷仍只含源码级输入，满足「身份只进命中键」；
- 输入摘要只由源码级输入决定（同一源码不同二进制得到同一摘要），
  `compiler/steps_native/78_determinism` 的「摘要只跟源码身份」不变量继续成立；
- tag 是 `Base.Store` 规定的「schema / 编译器指纹」槽，`--explain` 直接读它就能区分
  `stale:compiler-identity` 与 `stale:input-changed`。

## 包状态与项目内包对象

两类缓存各有明确归属：

- **模块状态 / 包状态**：`<pkg>/.vuna/modules/`
  （`VUNA_PKG_STATE=<dir>` 整体重定向）。固定路径 + 帧头输入摘要；不再以跨 worktree
  共享同一状态目录为目标，覆盖只用于测试 / 沙箱隔离。
- **取包对象**：项目根 `.vuna/packages/`（见 [package-store.md](package-store.md)）。不跨项目
  共享，删掉只是重新取包。

必须隔离的几类（理由都不是权限，而是判据/口径）：

| 场景 | 状态目录 | 为什么 |
| --- | --- | --- |
| seed rotation 两遍 | 各自全新的 `VUNA_PKG_STATE` | 共享缓存会让 runtime 位置表路径归一不同、fixed point 假失败 |
| growth / bench 探针 | 每档空 `VUNA_PKG_STATE` | 预热状态会把读数磨平 |
| suite（`vuna-run-tests`） | `~/.vuna/test-state` | `52_cache_framing` 会故意截断模块状态；共用会打回所有开发缓存 |
| nix 沙箱（checks / packages） | `$TMPDIR/vuna-state` | 只读源码树不能写包内 `.vuna` |

## 哈希命名（定稿）

| 名称 | 输入面 | 角色 |
| --- | --- | --- |
| `contentHash` | 文件 `(相对路径, 字节)` | 完整性、包对象地址、manifest `hash` |
| `ifaceHash` / `msIfaceHash` / `hashOfIface` | 下游可见语义面（span/path、`opaque`/`abstract` 体排除） | 逻辑指纹：依赖失效 |
| `identityHash` | 包名 + `[export]` + 依赖摘要 + 文件内容摘要 | 分发/pin 身份（manifest `identity` / registry / `vuna deps pin`；不参与缓存失效） |

`implHash` / `pkgImplHash` 已随产物缓存删除。

## 正确性

- **输入摘要含全部输入**：任何输入变化 ⇒ `cmAddr` 变化 ⇒ 帧头不匹配 ⇒ miss。
  模块状态输入摘要 = 包身份 + 模块名 + 自身源摘要 + 包环境 + **每个直接 import 的源摘要**
  （`Compile.stateKeyOf`），所以依赖变了依赖方的摘要就变。编译器身份（`cache-tag`）不进
  输入摘要，而进帧 tag：换编译器 ⇒ tag 不匹配 ⇒ miss，但同一源码不同二进制的摘要保持一致。
- **同包干净模块复用**（`cache-own-clean`）：帧头命中、载荷可读的模块默认复用；读取按查询图
  依赖层（`Driver.Graph.planLayers`）推进，缺失的节点只是 `NodeRecompute`，不影响其余节点；
  读不到的先算脏，脏性再沿**重导出链**传播（导出条目的定义处模块是脏模块 ⇒ 本模块也脏，
  A→B→Z 逐轮）。普通 import 不传播（只影响已缓存的实现体），所以叶子模块改动不会把全体
  传递依赖拖进重精化。写侧只对脏模块重算 `cachedOfProgram` + 7 张表哈希并覆盖同一路径。
  依赖链判据是定点：每轮只收「依赖哈希在依赖表或已收干净表里」的模块；一轮没有进展
  ⇒ 剩余模块的依赖不在闭包内，**整批判脏**（不会因为「判不出来」而当成可复用状态）。
- **删除任何对象都只影响命中率**：固定路径下「缺了就是未命中、重算」。所以 GC 是性能问题，
  不是正确性问题——这是整套设计的核心性质（包对象族是例外：删了要重新 fetch）。
- **坏字节进不了解码器**：`Base.Store` 的 framing（magic / tag / codec / 长度 / 内容地址）先校验，
  不符即 `Nothing`；调用方按 miss 处理。模块状态的 codec 还带输入摘要，头不匹配同样按 miss。
- **产物是输入摘要的纯函数**：依赖模块的 `msDefLocs` 并入位置表（§41 回归）；同一输入重复
  build 的 `.output` 由 `build-meta.json` 判新鲜。
- **模块顺序不落盘**：依赖模块状态的串接顺序由编译器按（内容键, 模块名）确定性排序，
  与缓存状态无关；同一输入恒得同一顺序。
- **依赖模块状态按固定路径探测**：读依赖时逐模块读
  `<包状态>/modules/<pkgKey>/<模块>.state` 的帧头，不匹配的内部模块跳过；该包对外承诺的
  `[export]` 模块面缺件时，先**递归 check 该依赖**（深度预算 64，依赖图是 DAG），
  重探仍缺才整包回退全量（`iface-reject=dep-iface-missing`）。没有单独的覆盖集对象。
- **依赖身份由源码 + manifest 现场算**：`manifest:<toml 摘要>:<根源闭包摘要>`，不读身份快照。
  依赖源码（含注释）变化 ⇒ 依赖方输入摘要变化 ⇒ 一次未命中；换根目录 / 换缓存状态不影响结果。

## 查询图的边界

`Driver.Graph` 只拥有**调度形状**，不拥有执行：

- 节点 key = 输入摘要（`cmAddr`）；kind = 源摘要 / 模块状态 / pass；边 = 直接依赖。
  `planLayers` 按依赖层给出 `NodeHit` / `NodeRecompute`，`isHit` 由调用方提供，图本身不做 I/O。
- 生产路径只接了**模块状态**节点：读状态按层推进，缺失节点是 `NodeRecompute`，不影响
  其余节点。源摘要与 pass 节点只有形状（`sourceNodesOf` / `passNodesOf`），服务计划、
  观测与测试，**不落盘、不被执行**；IR pass 链仍由 `Ir.PassTable.passSpan` 直接跑。
- 节点级持久化只有模块状态（`<pkg>/.vuna/modules/<pkgKey>/<模块>.state`）；没有统一会话
  索引，也不做 pass 结果快照。跨进程不共享调度状态；`VUNA_PKG_STATE` 只用于测试 / 沙箱隔离。
- 闭包枚举只有 `Loader/ClosureGraph` 一处；文件枚举（`Packages.Content.packageFilesEff`）与
  loader 展开（`Flatten.loadAll`）是它的输入，不另起一套闭包扫描。
- 干净判定只有 `Driver.Compile.cleanSelfOk` + `cleanFixpoint` 一套；LSP 复用同一
  `sourceFresh` / `payloadSelfOk` / `dcClean`。成员包按 `topoLayers` 分层，成环显式报
  `workspace member dependency cycle`，没有「燃料耗尽就一次全起」的静默兜底。
- 擦除位未解元变量的共享不靠读侧重编号：写模块状态时 `Driver.Cache.freezeCachedProgram`
  按「模块名 + 首次出现顺序」冻结成负编号（fresh 编号从 0 起，二者天然不相交）；冻结 id
  只由模块自身内容决定，与接口 / worker 顺序无关（`compiler/test/steps/66_meta_shift.steps` 锁定）。

## 观测

| 标签 | 含义 |
| --- | --- |
| `cache-path=full` / `cache-path=summary` | 本次 check 走全量还是接口摘要路径 |
| `cache-own-clean=N` | 本包可复用的干净模块数 |
| `iface-write=N/M` | 本次真的写盘的接口对象数（内容未变的写入不计） |
| `iface-skip partial` | 非测试上下文：这次 check 没覆盖 `[export].modules` 的全部模块（日志带 `closure=`/`required=`/`covered=`/`missing=`）；包级入口加载已自动并入导出面，正常不出现。测试上下文允许按入口闭包部分写入，不触发本跳过 |
| `check-lib-skip covered=N` | 入口闭包已写全 N 个导出模块（写覆盖）⇒ 不再补跑第二遍 lib check |
| `iface-reject=dep-iface-missing` | 依赖包的导出面接口没读全 ⇒ 回退全量 |
| `dep-identity=<pkg> verdict=manifest` | 依赖身份由源码 + manifest 现场算 |
| `dep-build=<pkg>` | 依赖导出面缺件 ⇒ 递归 check 该依赖 |
| `store-gc candidates=… delete=… total=…` | GC 决策 |

`VUNA_LOG=debug` 打开。

结构化观测里递归构建发 `vuna.iface.dep-build` 标记。`vuna check --explain` /
`vuna pack --explain` 逐模块打印 `explain <包> <模块> hit|stale:<原因>`
（`no-iface` / `input-changed` / `compiler-identity` / `corrupt-payload` / `reexport-dirty`）。
`compiler-identity` 表示输入摘要没变、但帧 tag 里的编译器身份不是当前二进制。

**结构化观测**（`VUNA_OBS>=1`）走另一条通道：`Driver/Compile` 与 `Driver/Dt` 的阶段跨度
（`vuna.load` / `vuna.elab` / `vuna.iface.compute` / `vuna.codegen.split` …）。模块状态的读/写
在调用点包 `ph:"X"` 跨度（`IfaceStore` 的 `vuna.cache.lookup` / `vuna.cache.write`），另有
两个**纯跨度**给出热路径的两块真实成本：`vuna.cache.digest`（`Base.Store` 的载荷内容地址
重算）与 `vuna.cache.decode`（载荷规范编码 → `ModuleState`）。`obsSpanEff` 的 `dur` 不覆盖
被包住的 `Eff` 动作耗时，读侧 I/O 只能看 `vuna.cache.digest` / `vuna.cache.decode` 与
`VUNA_LOG` 时间戳（见 [observability.md](observability.md) §10）。

## 已知边界

- **warning 可能不完整**：`-W` / `--deny-warnings` 强制本包模块重新精化（依赖包仍复用接口），
  普通 `vuna check` 不显示 warning。
- **依赖源码变化（含注释）会让依赖方多一次未命中**：依赖身份是
  `manifest:<toml 摘要>:<根源闭包摘要>`，没有 `ifaceHash` 快照来吸收注释 / opaque 体变化。
  这是删除身份对象后的取舍；依赖方先跑也不会复用旧判定。
- **无 manifest 的单文件不写接口**：没有可判定的「本包」边界。有 manifest 的包（包括
  入口-only 包）写 `Main` 与 app 模块的接口；`-W` / `--deny-warnings` / `--fix` 会强制
  本包重算，因此 warning 不会因为后续命中缓存而静默消失。
- **没有 check 结果重放**：失败的 `check` 每次都重新精化（干净模块仍复用），不再落盘 Pass/Fail。
- **没有构建产物缓存**：默认 build 只在 `.output` 的 `meta` 与输入一致时跳过；显式
  `--no-compile --out` 每次重跑 codegen。
- **没有工具会话持久化**：`vuna-dev map` / `api` 每次重建索引（约 3 s）；LSP/REPL 只在进程内
  复用 `ToolContext`。
- `VUNA_ELAB_FULL=1` 强制全量精化（排障 / A-B 对拍）；`VUNA_IFACE_AUDIT=1` 在同一进程跑
  摘要与全量两条路径并逐字节比较诊断与产物；`VUNAC_TAG=<tag>` 覆盖编译器身份。
- `VUNA_IFACE_WRITE=0` 跳过接口影子写（计算 + 落盘），同时跳过包状态目录的创建：只在
  「这个 store 写完就丢」的一次性构建里用（自举 / CI 的每级全新对象库，脚本已默认设置）；
  常驻 store 上关掉会让下一次构建失去接口复用，只能回退全量。
- `VUNA_PKG_STATE=<dir>` 把包状态目录整体重定向到可写位置（只读源码树的显式降级）；
  不设置且默认 `<pkg>/.vuna` 建不出来时报错，不静默回退。
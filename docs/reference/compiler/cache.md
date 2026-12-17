# 缓存与精化单元

本页覆盖 vuna 的持久状态：取包对象库（`<项目根>/.vuna/packages/`）、编译产生的
**精化单元**（`<包状态根>/<core>/elab/<pkgKey>/<模块>.elab`）与模块 **IR 单元**
（`<包状态根>/<core>/ir/<pkgKey>/<模块>.ir`，opt-in），以及命中判定、编译器身份、
查询图的边界与相关门禁。`<core>` 是当前编译器的内建 `Core` 源摘要（见下文「编译器代际」）；
`<包状态根>` 默认是 `<pkg>/.vuna`，包目录不可写时回退到用户缓存（见「包状态与项目内包对象」）。
包构建产物与 build meta 见 [../tooling/packages.md](../tooling/packages.md)；
接口摘要精化路径的用法见 [pipeline.md](pipeline.md)。

## 形态

- 取包对象仍是「按输入摘要寻址、存在即命中」。
- 编译产生的精化单元 / IR 单元是**固定路径 + 帧头输入摘要**：路径由包身份与模块名决定，
  帧头 codec 里的输入摘要不匹配即 miss。
- 进程内另有 `Driver.Graph` 的查询图：只拥有节点 / 边 / 分层与**生命周期元数据**（依赖方计数），
  不拥有 I/O 与失效判定；没有跨进程调度状态、没有写锁，节点也不单独落盘。
- 同一进程内的精化单元值放在会话级 `Driver.Compile.UnitMemo`：按输入摘要的 62-bit 派生键复用，
  有字节预算与淘汰（见「查询图的边界」）；值不落盘，进程结束即释放。

## 域与准入

**域 = `Base.Store` framing 的 tag 族**。域名的闭合集合是 `Vunac.Base.Store.StoreDomain`
（`compiler-base` 的 enum）：新增域必须加构造子，消费点按构造子取名字，漏接是编译错误。
tag 只能由 `Vunac.Base.Store` 的 `storeObjectTag`（`vuna-object 1/<域>`）与
`storeVersionedTag`（`<域>/<版本>`，`pkg-source` 这类不带前缀的族）构造，域名字符串只作为
磁盘 ABI 留在那个模块里。`checks/lib/store-domains.sh`（`vuna-static` 的一部分）守一条结构
断言：`packages/` 的 `*.vuna` 里出现裸字面量 `"vuna-object 1/` 或 `"pkg-source/`，且不在
`Vunac.Base.Store` 模块里，即失败。

当前域：

| 域            | 落盘位置                                             | 类型                                           |
| ------------- | ---------------------------------------------------- | ---------------------------------------------- |
| `elab-unit`   | `<pkg>/.vuna/<core>/elab/<pkgKey>/<模块名路径>.elab` | `Driver.Iface.ElabUnit`                        |
| `ir-unit`     | `<pkg>/.vuna/<core>/ir/<pkgKey>/<模块名路径>.ir`     | `Vuna.Ir.Model.IrUnit`                         |
| `native-unit` | `<pkg>/.vuna/<core>/native/<pkgKey>/<模块名路径>.s`  | `Vuna.Target.Native.UnitCache.NativeUnitCache` |
| `pkg-source`  | `<项目根>/.vuna/packages/objects/pkg/<64hex>`        | `Frontend.Packages.Pkg.PackageFile` 列表       |

准入要求：生产耗时 > 读取耗时、高频路径净省 ≥ 1 s、域名有对应阶段模型类型。
**中间表示**（`Cst` / `Ast` / `Rast` / `Core` / `Ir` / 效应机器）默认不建域；唯一例外是
模块级 `ir-unit`：它是代码生成的稳定单元产物（已规范化 binder、与单元顺序无关），不是
pass 快照。`ir-unit` 目前是 opt-in（`VUNA_IR_CACHE=1`），pack 的默认路径不读也不写它：
lowering 在 native 产码总耗时里占比很小，实测净收益为负；保留它是为了验证跨进程复用，
并给后续 native 侧单元复用提供稳定输入。`native-unit` 是默认开启的模块产码缓存：
键覆盖模块自身的 post-pipeline IR、可达定义闭包、形参事实、类型声明与影响代码生成的
全局旗标；入口 `Apps.Main` 或调用方变化不会使被调模块失效。定义摘要与类型声明摘要都在进入产码前
按程序算一次，逐单元只组合定长摘要，键成本随单元数增长而不重复编码闭包体。
默认开启，`VUNA_NATIVE_UNIT_CACHE_OFF=1` 可关闭（对拍 / 排障）。`addrOf [kind, …]` 的**地址分段**是寻址规则，
不是 Store tag 族，不进 `StoreDomain`。

## 存储布局

```text
<项目根>/.vuna/packages/            # 项目根 = 最近 [workspace]，否则包目录自身
  objects/pkg/<64hex>               # 取包对象族（`pkg-source 1`，见 package-store.md）
  pkgs/<64hex>/                     # 包物化视图（可删可重建）
  tmp/                              # 取包中转（可删）
```

取包对象地址 = `addrOf [kind, ...输入摘要]`（`Vunac.Loader.ContentAddress`，SHA-256）。

包目录里还有两类按包存放的状态：

- `<pkg>/.output/`：构建产物（见 [../tooling/packages.md](../tooling/packages.md)）；
- `<pkg>/.vuna/`：包状态（包目录不可写时根改到用户缓存，见下）。两个模块产物域（`<core>` =
  当前编译器的内建 `Core` 源摘要，见「编译器代际」）：
  - `<core>/elab/<pkgKey>/<模块名路径>.elab`：一个模块一个文件（覆盖写），帧头是
    tag `vuna-object 1/elab-unit/<编译器身份摘要>` + codec `elab-unit 3@<输入摘要>`。
    输入摘要 = `ClosureMod.cmAddr`（包身份 / 模块名 / 源摘要 / 包环境 / 直接依赖源摘要）；
    编译器身份（`cache-tag`）只进 tag，不进输入摘要 / 载荷，因此同一份源码换二进制时输入
    摘要不变、tag 变 ⇒ miss。同一输入 + 同一身份的重复写是幂等的；输入或身份变化时帧头
    不匹配 ⇒ 按 miss 重算并覆盖同一路径。
    文件内部仍是标准 `Store` framing（magic / tag / codec / len / 载荷内容地址），读侧只读
    一个有界前缀（512 字节）就能拿到头，脏模块不必读载荷。
    模块删除 / 改名会在 `<core>/elab/` 下留下孤儿文件；它们不会被读取，可直接删除或整体
    `rm -rf <pkg>/.vuna`（只影响命中率，删了重算）。
  - `<core>/ir/<pkgKey>/<模块名路径>.ir`：模块级 `IrUnit`（opt-in）。帧头是
    tag `vuna-object 1/ir-unit/<编译器身份摘要>` + codec `ir-unit 1@<输入摘要>`；
    输入摘要 = `irUnitKeyOf`（`ir-unit` 域 + `ClosureMod.cmAddr`）。载荷是
    `Vuna.Ir.Codec.encodeUnit`，单元已按定义规范化 binder，装配时再重算程序级 SCC
    并串编号。`VUNA_IR_CACHE=1` 时读写；默认不启用，孤儿文件同样可直接删除。
  - `<core>/native/<pkgKey>/<模块名路径>.s`：模块级 native 产物。帧头 tag 带编译器身份；
    载荷是模块 `.s` 原文 + 静态闭包 + 运行时引用 + runtime 片段。模块键覆盖
    post-pipeline IR / 可达闭包 / 形参事实 / 类型声明 / 全局旗标；命中时跳过该模块的
    `genDefs`，直接把 `.s` 与 runtime 片段拼回产物。默认开启，`VUNA_NATIVE_UNIT_CACHE_OFF=1` 关闭。

  包状态根按「包目录是否可写」解析，读写用同一个判定：

  1. `VUNA_PKG_STATE=<dir>` 非空 ⇒ 整体重定向（测试 / 沙箱；所有包写同一个目录，靠
     `<pkgKey>` 子目录隔离；固定路径下同名包会互相覆盖，正确性由帧头输入摘要保证、命中率
     不保证；显式覆盖不做可写探测，也不回退）。
  2. 否则包目录可写 ⇒ `<pkg>/.vuna`；
  3. 否则（Nix store / 共享只读快照 / 解包后的安装布局）⇒ 用户缓存
     `<XDG_CACHE_HOME>/vuna/pkg-state/<包目录摘要>`（未设 XDG 时是 `$HOME/.cache` 下同路径）。

  可写性由「建目录 + 写删探针」现场判断（探针文件在候选状态根里，写完即删），所以不会
  出现「写到缓存、下一次从包内读」的漂移。回退根按包目录摘要分目录：同名包的不同版本
  （不同 store 路径）各写各的，不会在同一个 `pkgKey` 文件上互相覆盖；回退根跨项目共享，
  正确性同样由帧头身份保证，删掉只影响命中率。HOME / XDG 都不可用时仍以 fs 错误失败
  （写进包内 `<pkg>/.vuna` 的那条路径）。该目录已进包内容 / 工具遍历的跳过名单，不进入
  `contentHash` 与包摘要。

## 命中判定

| 场景                | 判据                                                                                                                                                              | 未命中的代价                                                                                                                                    |
| ------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------- |
| 包级 `check`        | 读 `<包状态>/<core>/elab/<pkgKey>/<模块>.elab` 的帧头：tag 里的编译器身份 == 当前 `cache-tag`，且 codec 里的输入摘要 == 当前 `cmAddr`（本包与依赖各自的状态目录） | 精化脏模块；依赖导出面缺件 ⇒ 递归构建依赖，仍缺才回退全量；依赖闭包里两个包导出同名模块 ⇒ 直接回退全量（歧义由 loader 报 `RN_AmbiguousModule`） |
| 包级 `build`        | 先精化脏模块 → 代码生成 → 链接，成功后写 `build-meta.json`                                                                                                        | 冷构建的完整成本                                                                                                                                |
| 同树重复 `build`    | `<pkg>/.output/build-meta.json` 与当前输入一致（含二进制身份 `cache-tag`）                                                                                        | 重跑代码生成 + `cc`                                                                                                                             |
| 依赖身份            | 不读缓存：`manifest:<归一后 toml 摘要>:<根源闭包摘要>`（源码 + manifest 现场算；依赖路径归一为 `<dep>`，与目录位置无关）                                          | —（依赖源码变化即换输入摘要）                                                                                                                   |
| 依赖 / 干净模块载荷 | 读同一 `.elab` 文件的载荷（帧头已命中才读）；缺失 / 损坏 ⇒ 按 miss 重算                                                                                           | 重算该模块（依赖面缺件则整包回退）                                                                                                              |
| 依赖模块顺序        | 不读缓存：按（内容键, 模块名）确定性排序                                                                                                                          | —（同一输入恒得同一顺序）                                                                                                                       |

## 编译器身份

缓存 key 里的「编译器」段不是二进制指纹，而是**内容身份**：

- 编译器包（本包模块含 `Vunac.Loader.CompilerId`）的身份 = 本包源闭包（模块名 → 内容哈希，
  按名排序）+ 依赖身份摘要（源码闭包 + 归一后的 manifest）+ `vunac-id 2`（`Fingerprint.compilerIdOf`）；
  依赖路径只是位置：同源换目录不换身份，也不需要为纯搬目录重新 pin 自举锚点；
- 其他包的身份 = 构建它的编译器的身份（继承）。

源闭包摘要不是多项式滚动：`(模块名, 内容键)` 经 `Bytes` 自定界编码后取 `Hash.contentKey`
（SHA-256 的 62-bit 派生键），与输入摘要 / 接口哈希同一口径；掩码固定为 `2^62-1`，与宿主 Int 宽度无关。

`vuna pack` / `vuna compile` 把身份写进产物目录的 `build-id`（与 `build.sh` 同级）；
`build-meta.json` 的 `compiler` 段记录的是**二进制身份** `cache-tag`（不是 `vunaVersion`），
所以同版本不同二进制不会命中旧产物。`nix/build/compilers.nix` / `nix/anchor.nix` 装到 `$out/lib/vuna/build-id`（旧布局回退 `$out/build-id`）；
自举锚点的 `build-id` 随发布产物（`vunac-<version>-x86_64-linux.tar.zst`）分发，`release-vunac`
解包后装到 `$out/lib/vuna/build-id`。运行时读取顺序：`VUNA_COMPILER_SRC_TAG`
（排障 / 测试）→ home 的 `lib/vuna/build-id`（旧布局回退 `$out/build-id` / `$out/bin/build-id`）→
路径 + 大小 + mtime 兜底（未安装的临时产物）。

为什么不用二进制内容哈希：native 产物嵌入构建路径相关的调试表，同源两次构建的字节可能不同，
内容哈希无法表达「同源同身份」。

### 缓存命名空间（`cache-tag`）

`build-id` 只由**源码闭包**决定：同一份源码由不同自举锚点构建出的二进制仍共享 `build-id`
（两者的行为并不保证一致）。因此缓存键另有一层**二进制身份** `cache-tag`：
`nix/build/builders.nix` 与 `nix/build/compilers.nix` 在构建 `release-vunac` / `src-vunac` 等派生后写入
`$out/lib/vuna/cache-tag`（`release-vunac` 的取值是解包二进制的 sha256），产品安装时复制同一个文件。
每个插件派生装到自己 `$out/lib/vuna/` 的 `cache-tag` / `build-id` 都来自**构建它的编译器**：产品与
自动化工具面的编译器插件就是自举锚点（`release-vunac`），三处的编译器身份必须同源，否则
编译器插件进程与 LSP / REPL 进程各算一套 `pkgEnv`，精化单元地址随进程分叉。运行时读取顺序：
`VUNA_COMPILER_BIN_TAG` → home 的 `lib/vuna/cache-tag`（旧布局回退 `$out/cache-tag`）→ 回退 `build-id`（开发构建与旧安装）。

它只参与缓存 key，不写进产物、不参与自举链的 fixed point（`build-id` 仍是源码身份）。
代价是同一源码的两次字节不同构建会各自冷一次缓存。

精化单元（`.elab`）同样按 `cache-tag` 换代：帧 tag 是
`vuna-object 1/elab-unit/<身份摘要>`，身份摘要 = `SHA-256(cache-tag)`，只含十六进制，
不写进载荷。`elabUnitObjectCodec`（`elab-unit 3`）与 `Iface.ifaceHashVersion` 因此只表达
「载荷布局 / 摘要算法」的换代；「换编译器」由运行时身份自动兜住。改 codec 结构时仍要 bump
`elabUnitObjectCodec`（读侧按它拒绝旧布局）。

身份放在帧 tag 而不是输入摘要（codec）的原因：`cmAddr` 同时作为依赖方记录的 `euDepHashes`
落进载荷，掺身份会让「编译器身份」进入 `.elab` 载荷；放 tag 则载荷仍只含源码级输入。
同一源码不同二进制得到同一输入摘要（`vunac/steps_native/78_determinism` 的不变量），
tag 则让 `--explain` 能直接区分 `stale:compiler-identity` 与 `stale:input-changed`。

### 编译器代际（内建 `Core` 命名空间）

`cache-tag` 标识二进制，但**内建 `Core` 的语义也属于编译器**：由自举锚点构建的 stage / 插件
会内嵌当前源码生成的 `CoreState`，而锚点自己内嵌发布时的版本；两者的 `cache-tag` 相同，
内建 `Core` 却可能不同（`Core.vuna` 在两次发布之间变化）。若共用同一路径，就会出现
「tag 命中、codec 不命中」的互相覆盖。

因此 `elab` / `ir` / `native` 产物统一落在 `<包状态>/<core>/…`：`<core>` 是当前编译器的内建
`Core` 源摘要（`Vunac.Driver.StoreNs`）。不同代际各写各的命名空间，既不互相覆盖，也不会被
对方误读；同一代际内部仍由帧 tag（`cache-tag`）区分二进制。

## 包状态与项目内包对象

- **精化单元 / 包状态**：`<pkg>/.vuna/<core>/elab/`；包目录只读时根换成
  `$XDG_CACHE_HOME/vuna/pkg-state/<包目录摘要>/<core>/elab/`（`VUNA_PKG_STATE=<dir>` 整体重定向）。
- **取包对象**：项目根 `.vuna/packages/`（见 [../tooling/packages.md](../tooling/packages.md)）。
  不跨项目共享，删掉只是重新取包。

必须隔离的几类（理由都不是权限，而是判据 / 口径）：

| 场景                                              | 状态目录                                       | 为什么                                                        |
| ------------------------------------------------- | ---------------------------------------------- | ------------------------------------------------------------- |
| 自举链各跳（stage1 → stage2 → stage3）            | 各自全新的 `VUNA_PKG_STATE`                    | 共享缓存会让 runtime 位置表路径归一不同、fixed point 假失败   |
| growth / bench 探针                               | 每档空 `VUNA_PKG_STATE`                        | 预热状态会把读数磨平                                          |
| suite（`vuna-test --all`）                        | `~/.vuna/test-state`                           | `52_cache_framing` 会故意截断精化单元；共用会打回所有开发缓存 |
| nix 沙箱（checks / packages）                     | `$TMPDIR/vuna-state`                           | 沙箱里 HOME / XDG 不可用；显式固定状态根，构建不落进用户缓存  |
| 安装布局里的只读包（store / 解包 bundle 的 base） | `<XDG_CACHE_HOME>/vuna/pkg-state/<包目录摘要>` | 包目录不可写；回退根跨项目共享，正确性由帧头身份保证          |

## 哈希命名

| 名称                                        | 输入面                                                      | 角色                                                                                |
| ------------------------------------------- | ----------------------------------------------------------- | ----------------------------------------------------------------------------------- |
| `contentHash`                               | 文件 `(相对路径, 字节)`                                     | 完整性、包对象地址、manifest `hash`                                                 |
| `ifaceHash` / `euIfaceHash` / `hashOfIface` | 下游可见语义面（span / path、`opaque` / `abstract` 体排除） | 逻辑指纹：依赖失效                                                                  |
| `identityHash`                              | 包名 + `[export]` + 依赖摘要 + 文件内容摘要                 | 分发 / pin 身份（manifest `identity` / registry / `vuna deps pin`；不参与缓存失效） |

## 正确性

- **输入摘要含全部输入**：任何输入变化 ⇒ `cmAddr` 变化 ⇒ 帧头不匹配 ⇒ miss。精化单元输入
  摘要 = 包身份 + 模块名 + 自身源摘要 + 包环境 + **每个直接 import 的源摘要**
  （`Compile.elabUnitKeyOf`）。编译器身份（`cache-tag`）不进输入摘要、而进帧 tag：换编译器 ⇒
  tag 不匹配 ⇒ miss，但同一源码不同二进制的摘要保持一致。
- **同包干净模块复用**（`cache-own-clean`）：帧头命中、载荷可读的模块默认复用；读取仍由
  `Compile` 的摘要路径逐模块探测（`planLayers` 目前只服务形状 / 观测 / 测试，不驱动读取），
  缺失模块不影响其余模块；同一会话内相同输入摘要的载荷只解码一次（见「查询图的边界」）。
  读不到的先算脏，脏性再沿**重导出链**传播（导出条目的定义处模块是脏模块 ⇒ 本模块也脏）。
  普通 import 不传播（只影响已缓存的实现体），所以叶子模块改动不会把全体传递依赖拖进重
  精化。写侧只对脏模块重算 `cachedOfProgram` + 7 张表哈希并覆盖同一路径。依赖链判据是
  定点：每轮只收「依赖哈希在依赖表或已收干净表里」的模块；一轮没有进展 ⇒ 剩余模块的依赖
  不在闭包内，**整批判脏**。
- **删除任何对象都只影响命中率**：固定路径下「缺了就是未命中、重算」。包对象族是例外：
  删了要重新 fetch。
- **坏字节进不了解码器**：`Base.Store` 的 framing 先校验，不符即 `Nothing`；调用方按 miss
  处理。精化单元的 codec 还带输入摘要，头不匹配同样按 miss。
- **产物是输入摘要的纯函数**：依赖模块的 `euDefLocs` 并入位置表；同一输入重复 build 的
  `.output` 由 `build-meta.json` 判新鲜。
- **模块顺序不落盘**：依赖精化单元的串接顺序由编译器按（内容键, 模块名）确定性排序。
- **依赖精化单元按固定路径探测**：读依赖时逐模块读帧头，不匹配的内部模块跳过；该包对外承诺
  的 `[export]` 模块面缺件时，先**递归 check 该依赖**（深度预算 64，依赖图是 DAG），重探仍
  缺才整包回退全量（`iface-reject=dep-iface-missing`）。没有单独的覆盖集对象。
- **依赖身份由源码 + manifest 现场算**：不读身份快照；依赖源码（含注释）变化 ⇒ 依赖方输入
  摘要变化 ⇒ 一次未命中。

## 查询图的边界

`Driver.Graph` 拥有**调度形状 + 生命周期元数据**，不拥有 I/O 与失效判定：

- 节点 key = 输入摘要（`cmAddr`）；kind = 源摘要 / 精化单元 / pass；边 = 直接依赖。
  `graphLayers` / `planLayers` 给出分层与 `NodeHit` / `NodeRecompute` 形状，`isHit` 由调用方
  提供；`ifaceDependentsOf` 给出「谁依赖我」，是 memo 淘汰的唯一拓扑输入。
- 生产读取仍由 `Compile` 的摘要路径逐模块探测（app / lib / 依赖递归）。`planLayers` 的
  `NodeHit` / `NodeRecompute` 目前只有形状消费者（观测与测试），**不驱动读取**、不要求计划
  集合等于触达集合。源摘要与 pass 节点只有形状，**不落盘、不被执行**；IR pass 链仍由
  `Ir.PassTable.passSpan` 直接跑。
- 节点级持久化只有精化单元；跨进程不共享调度状态，`VUNA_PKG_STATE` 只用于测试 / 沙箱隔离
  与只读安装布局的显式覆盖。
- 闭包枚举只有 `Loader/ClosureGraph` 一处；文件枚举与 loader 展开是它的输入。
- 干净判定只有 `Driver.Compile.cleanSelfOk` + `cleanFixpoint` 一套；LSP 复用同一 `sourceFresh`
  / `payloadSelfOk` / `dcClean`。成员包按 `topoLayers` 分层，成环显式报
  `workspace member dependency cycle`，没有静默兜底。
- 擦除位未解元变量的共享不靠读侧重编号：写精化单元时 `Driver.Cache.freezeCachedProgram`
  按「模块名 + 首次出现顺序」冻结成负编号（fresh 编号从 0 起，二者天然不相交）；冻结 id
  只由模块自身内容决定，与接口 / worker 顺序无关（`packages/compiler/vunac/tests/cases/66_meta_shift/case.toml`
  锁定）。

### 会话级 UnitMemo

`UnitMemo` 是会话级优化：key 是 `Hash.digestIntOf cmAddr`，命中顺序 memo → 帧头 → 重算，
丢失只意味着多解码一次；在 `checkPackage` / `checkPackageCode` 的会话边界内创建，第一次写回
时激活，按依赖计数 + 顶层 scope 换代 + LRU 淘汰（取值期间 pin 的条目不删）。预算
`VUNA_MEMO_MIB`（缺省 64，`0` 关闭）与 `VUNA_MEMO_OFF=1` 总开关；memo 不判断输入变化，`cmAddr`
变化就是新 key。

## 观测

| 标签                                                               | 含义                                                                                                                       |
| ------------------------------------------------------------------ | -------------------------------------------------------------------------------------------------------------------------- |
| `cache-path=full` / `cache-path=summary`                           | 本次 check 走全量还是接口摘要路径                                                                                          |
| `cache-own-clean=N`                                                | 本包可复用的干净模块数                                                                                                     |
| `iface-write=N/M`                                                  | 本次真的写盘的接口对象数（内容未变的写入不计）                                                                             |
| `iface-skip partial`                                               | 非测试上下文：这次 check 没覆盖 `[export].modules` 的全部模块（日志带 `closure=` / `required=` / `covered=` / `missing=`） |
| `check-lib-skip covered=N`                                         | 入口闭包已写全 N 个导出模块 ⇒ 不再补跑第二遍 lib check                                                                     |
| `iface-reject=dep-iface-missing`                                   | 依赖包的导出面接口没读全 ⇒ 回退全量                                                                                        |
| `dep-identity=<pkg> verdict=manifest`                              | 依赖身份由源码 + manifest 现场算                                                                                           |
| `dep-build=<pkg>`                                                  | 依赖导出面缺件 ⇒ 递归 check 该依赖                                                                                         |
| `store-gc candidates=… delete=… total=…`                           | GC 决策                                                                                                                    |
| `iface-memo enabled=… entries=… bytes=…`                           | 会话 memo 收尾读数（条目数 / 估算字节）                                                                                    |
| `vuna.counter.cache.memo.{hit,miss}`                               | 省掉 / 付出一次载荷解码（miss 隐含实际解码）                                                                               |
| `vuna.counter.cache.memo.evict.{last_dependent,budget,generation}` | 淘汰原因计数                                                                                                               |
| `vuna.counter.cache.memo.bytes`                                    | 当前估算占用（gauge，看 `last`）                                                                                           |

`VUNA_LOG=debug` 打开。结构化观测里递归构建发 `vuna.iface.dep-build` 标记。
`vuna check --explain` / `vuna pack --explain` 逐模块打印
`explain <包> <模块> hit|stale:<原因>`（`no-iface` / `input-changed` / `compiler-identity` /
`corrupt-payload` / `reexport-dirty`）。

- **模块级精化对拍**：`vuna audit-elab <包目录>` 对每个本包模块用「只带导入接口」精化一次，
  与整程序精化的同一模块比较 datas / defs / globals / insts / classes（defs 先按模块名
  规范化冻结残余 meta）。全部一致打印 `ok`，否则打印差异段与首个差异 def 的类型/体规模。
  `checks.elab-module-audit` 对 `packages/shared/base` 守这条不变量。
- **模块级 IR 对拍**：`vuna audit-ir <包目录>` 对每个本包模块用整程序的 `LwEnv` /
  `IrShared` 单独 lowering，与整程序 `IrUnit` 的同一模块切片比较定义元数据（名字 / arity /
  deps / recOk / initGuard / 签名）、SCC 分区、类型声明与规范化后的定义体（`Ir.Canonical` 按
  定义遍历顺序重编号 binder，消除 per-unit 编号差异）。`IrShared` 与入口是程序级，不按
  模块切分。跨模块 SCC 单独报告（这些模块不能独立成单元）。
  `checks.ir-module-audit` 对 `packages/shared/base` 守「无跨模块 SCC + 每模块一致」，并额外
  用同一份程序分别走模块装配与整程序路径生成 native 文本，要求逐字节一致。
  代码生成默认走模块装配（`lowerModulesProgramOf`）：单元先规范化，装配时重算全局
  SCC、串好 binder 编号并摊平；`VUNA_IR_ASSEMBLY=0` 退回整程序单单元路径。

`VUNA_OBS>=1` 时 `Driver/Compile` 与 `Driver/Dt` 的阶段跨度（`vuna.load` / `vuna.elab` /
`vuna.iface.compute` / `vuna.codegen.split` …）与缓存读写跨度（`vuna.cache.lookup` /
`vuna.cache.write`）走观测通道；另有 `vuna.cache.digest`（载荷内容地址重算）与
`vuna.cache.decode`（载荷解码）两块纯跨度。`obsSpanEff` 的 `dur` 不覆盖被包住的 `Eff` 动作
耗时，读侧 I/O 只能看这两个跨度与 `VUNA_LOG` 时间戳（见
[../tooling/observability.md](../tooling/observability.md)）。

## 已知边界

- **精化单元不是代码生成的等价输入**：`.elab` 里的闭合产物是**接口视图**
  （`cachedOfProgramWithRigs` 做闭包化与实参 rig 归一）。同一程序「全量精化」与
  「依赖摘要 + 干净模块 + 本次精化」两条装配得到的 `DtProgram`，其 datas / insts /
  classes 一致，但 `dtProgDefs` 的规范编码仍有约 130 个定义不同（rig / 元变量解法的
  表示差异）。因此 `build` / `compile` / `pack` 的输入仍走 `dtCheckTargetParts` 全量
  精化，模块装配只发生在 lowering / IR 边界；增量装配继续只服务诊断与接口写回。
  让代码生成直接消费模块级 `ElabUnit` 仍是 gh#974 的后续步骤；`IrUnit` 落盘已经可用
  （opt-in），但 native 侧还没有按单元复用产码，pack 默认不经过它。
- **warning 可能不完整**：`-W` / `--deny-warnings` 强制本包模块重新精化（依赖包仍复用接口），
  普通 `vuna check` 不显示 warning。
- **依赖源码变化（含注释）会让依赖方多一次未命中**：依赖身份是
  `manifest:<归一后 toml 摘要>:<根源闭包摘要>`，没有 `ifaceHash` 快照来吸收注释 / opaque 体变化。
- **无 manifest 的单文件不写自己的接口**：没有可判定的「本包」边界；但会按入口 import 闭包
  复用并写回依赖包（base）的接口——只写这次精化用到的模块，第一次付它们的精化，之后
  同一状态根直接命中。有 manifest 的包（包括入口-only 包）写 `Apps.Main` 与 app 模块的接口；
  `-W` / `--deny-warnings` / `--fix` 会强制本包重算，因此 warning 不会因为后续命中缓存而静默消失。
- **没有 check 结果重放**：失败的 `check` 每次都重新精化（干净模块仍复用），不落盘 Pass / Fail。
- **没有构建产物缓存**：默认 build 只在 `.output` 的 meta 与输入一致时跳过；显式
  `--no-compile --out` 每次重跑代码生成。
- **没有工具会话持久化**：`vuna-dev map` / `api` 每次重建索引；LSP / REPL 只在进程内复用
  `ToolContext`。
- 排障开关：`VUNA_MEMO_OFF=1` 关闭会话 memo，`VUNA_MEMO_MIB=<N>` 设预算（MiB，`0` 关闭）；
  `VUNA_ELAB_FULL=1` 强制全量精化；`VUNA_IFACE_MODE=audit` 在同一进程跑摘要与全量两条
  路径并逐字节比较诊断与产物；`VUNA_COMPILER_SRC_TAG=<tag>` 覆盖编译器身份；`VUNA_IFACE_WRITE_OFF=1` 跳过
  接口影子写与包状态目录创建（一次性构建 / 自举每级新对象库用）。

## 相关阅读

- 编译链与接口摘要路径：[pipeline.md](pipeline.md)
- 包构建产物与 build meta：[../tooling/packages.md](../tooling/packages.md)
- 取包对象库：[../tooling/packages.md](../tooling/packages.md)
- 观测规范：[../tooling/observability.md](../tooling/observability.md)

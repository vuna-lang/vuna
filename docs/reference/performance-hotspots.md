# 性能热点（查找表与仍存在的开销）

本页是 [performance.md](performance.md) 的另一半：那里讲**怎么量**（探针设施、测量规程）、
**当前读数**与**增长率 / 阶段构成**，这里讲**开销落在哪**——容器与索引的形状（§1），以及冷
`check` / `build` 各阶段仍然存在的开销与处置（§2）。口径、机器条件与冷 / 热分档同
[performance.md](performance.md) §1。

## 1. 查找表：泛型 `Base.Container.HashMap k v`

容器在标准库（`packages/base/lib/Base/Container/HashMap.vuna`）：键与值都泛型的 32 叉 HAMT，bitmap + 紧凑子节点数组，满 63-bit 哈希每层取 5 bit（深度 ≤13）；同哈希的键进桶内链表，同键新值优先。键需 `Eq` + `Hashable`：String 走满位宽 `strHash` + avalanche，Int 走恒等哈希。String/Int 共用这一个 `HashMap k v`，编译器没有私有 `HashTbl`、也没有 `IntMap`。

```text
HashMap.fromList / insert / insertAll / lookup / member / toList / size / ofNames
```

单次查找 = 深度次 `fragment` + `popcount32` + `Array.get`，最后在桶内做 `Eq`（正常分布下 1–2 次比较）；泛型容器的键比较与哈希经 `Eq` / `Hashable` 字典（具体 String/Int 类型下是静态派发）。`HashMap` 的绝对读数随生成程序与机器变化，统一用 `vuna-perf --only hashmap --only hashmap_remove --only hashmap_collide` 量，基线在 `bench/baselines/programs.json`。

小表快路径：≤16 条走扁平桶，超过展开成 HAMT，删到 ≤8 条再收回（滞回）。探针（OCaml 后端，String 键，逐项重复取中位）显示扁平桶与 HAMT 的 `lookup` 交叉约在 n≈12–16、`build` 交叉约在 n≈20–24；取 16/8 让切换时 `lookup` 不掉速，滞回避免阈值附近反复转换。路径复制侧：`arrayInsertAt`/`arrayRemoveAt` 原语去掉插/删槽位的 `toList`/`fromList` 桥接，32 槽全满的分支改用 `HamtFull`（不再 bitmap/popcount）。5k String 键的 `hashmap` 与旧 1024 桶实现持平（5.88 ms vs 5.86 ms），`hashmap_collide` 约 2.1× 更快（14.1 ms vs 29.5 ms）；`hashmap_remove` 的删除路径加入单桶分支收缩并避免无变化复制；9 次运行中位 12.4 ms（旧 15.2 ms），多次运行受宿主负载影响在 12–17 ms 波动。

**与 Haskell `unordered-containers` 的对照**（GHC 9.12.4 / unordered-containers 0.2.21，`-O2`；同一探针：String 键 `0..n-1`，逐条 `insert` 后逐条 `lookup`，CPU 时间）：

| n | 实现 | build ns/op | lookup ns/op |
| ---: | --- | ---: | ---: |
| 5000 | Vuna（OCaml 后端） | 110 | 72 |
| 5000 | Haskell | 99 | 53 |
| 100000 | Vuna（OCaml 后端） | 514 | 439 |
| 100000 | Haskell | 514 | 343 |

5k 规模 build 约 1.1×、lookup 约 1.4×；100k 规模 build 约 1.0×、lookup 约 1.3×。Haskell 仍有 `Full`/`ptrEq`/`unsafeInsert`/GHC 特化等优势；Vuna 的 `arrayInsertAt`/`arrayRemoveAt` 已去掉路径复制里的列表桥接，并补了 `Full` 节点。探针与机器条件见 `bench/README.md`；这是同机 CPU 读数，不是墙钟。

`Sols` 里有两张表：解表（`solsTbl`）与元变量创建深度表（`solsDepth`），键都是元变量
编号，均用 `HashMap Int`；`metaLookup` 查 `ecSolTbl`（O(1)），`metaLookupList` 只保留给
「只有解表 list、没有索引」的少量纯 list 场景。

索引点（都在 `Ec` 里，作为可重建的缓存；**真相永远是列表**）：

| 字段 | 容器 / 索引什么 | 维护方式 |
| --- | --- | --- |
| `ecDefTbl` | `HashMap`：定义体（`force` 的 delta 展开） | `ecAddDef` 增量插入 |
| `ecGlobalsTbl` | `HashMap`：全局签名（含构造子 / 族名） | `elabBodies` 前用当时 `globals` 建一次；每精化一个定义插入其提升后的类型 |
| `ecSolTbl` | `HashMap Int`：解表（元变量编号 → 值） | `ecPutSols` 只插入本次新增的解（`solsDelta`） |
| `ecDepthRuns` | `List (Int, Int)`：元变量创建深度段表（起始编号 → 深度，降序） | `newMeta` 只在深度变化时追加一段 |
| `ecCtorTbl` / `ecClausesTbl` / `ecDefVals` | `HashMap`：构造子、clause 表、定义体值缓存 | `ctorTblOfDatas` / `elabBodies` 增量插入 |

不变量：索引与列表可能短暂不同步（例如建表前的数据族 / class / 签名阶段），因此热路径入口
`globalsLookup` **先查索引、未命中回落线性扫列表**；语义永远以列表为准。

## 2. 仍然存在的热点

冷 `check packages/vunac` ~10 s（修后）的阶段构成（`VUNA_LOG=debug` 时间戳相减，单次采样）：
load/parse 前缀 + iface 摘要 **~2.6 s** → 逐定义精化（`collectSigs-done` → `bodies-done`）
**~4.6 s** → 实例体/终止性 **~0.4 s** → codegen 检查 + iface 影子写 **~3.2 s**
（其中 compute 1.09 s + write 0.48 s，单遍 `iface-write=118/118`）。

1. **iface 影子写（缓存开启的增量构建）**：`ownSourceInfos`（逐源文件内容哈希，闭包扫描已
   给出）+ `stateOfPackage`（逐模块 `cachedOfProgram` zonk 与 7 张表的规范化哈希）+ 写回。
   同包干净模块（`cmAddr` 上已有接口）现在记录原样复用、只编码脏模块：单模块增量
   `compute` 410 → 53 ms、`write` 366 → 26 ms（68 个模块里 67 个干净）。自举 / CI 的每级
   一次性对象库里接口写完之后不会再被读，`VUNA_IFACE_WRITE=0` 直接跳过：冷
   `pack --no-compile packages/vunac` user 4.49–4.54 s → 3.70–3.74 s。接口哈希的
   「排序规范化」已改为混合归并（O(d log d)），单模块数千项时不再二次退化
   （[performance.md](performance.md) §5.2 的 8000 档 3116 → 1067 ms）。

   `cpOfModule` 过去每模块重建一次整程序实参 rig 表（`argRigsOfProgram`：整包 globals
   `HashMap.fromList`），O(#模块 × #globals)。现在由 `stateOfPackage` 整包建一次传入：
   冷 `check packages/vunac` 的 `cpOfModule` 分配 **216.0M → 15.9M words**（581 → 69 ms），
   整轮分配 **11.36 GB → 9.79 GB（−13.8%）**、minor GC **1507 → 1316**。同一轮里
   iface 哈希编码 37.4M words、模块载荷编码 35.0M words——编码不是这条路径的大头。
2. **load/parse 前缀 ~4.0 s（冷 store，含 iface 摘要读取）**：`check packages/vunac` 的闭包要
   加载 301 个模块（base + compiler）；冷 TMPDIR 还含 lex 载荷写。前端本身（lex + 语法分析）
   在 `VUNA_OBS=1` 下可单独归因：冷 `check packages/vunac` = `vuna.parse.lex` 301 次 /
   ~**0.54 s** + `vuna.parse.syntax` 301 次 / ~**0.86 s**；闭包扫描的 217 个模块只走
   `vuna.parse.header`（~**25 ms**，见 [performance.md](performance.md) §6.1）。剩下的前缀耗时
   在 iface 摘要、地址计算与 flatten，不在词法/语法。
3. **冷 build 的 elab bodies**：`pack --package vuna .` 的 6159 def 约 3.1 s
   （`VUNA_LOG=debug` 口径），集中在 `conv`/`force`/`infer` 的项重算与分配
   （`Term/Impl`、`Core/Eval|Conv`）。每 def 的定义值记忆化已否决（安全前置检查比命中收益
   更贵，A/B -2~3%）；更深的共享需要参数相关记忆化，未做。
4. **冷 build 的 load/parse ~2.6 s + codegen split ~0.6 s**（`VUNA_LOG=debug` 单次采样）：
   `cg-splitmeta` 61 ms、位置表 23 ms、逐单元 lowering ~0.5 s、`validateUnit` ~70 ms、
   类型声明 2 ms、正文文本 ~0.17 s，余下是程序级擦除 / 归属检查与首单元。逐单元的定义与
   数据来自**归属桶**（一次 `O(def)` 分桶），不在每个单元重扫全程序；类型渲染与注解的
   数据族判定走 `LwEnv.lwDataTbl`（按名 O(1)），不再对全部运行时族线性扫（采样为
   ~52 万次判定：`renderTyGlobal` 37 万、`annotHeadTy` 5.6 万、`annotCalleeTy` 4.6 万、
   `annotGlobalTy` 2 万、字段渲染 2.1 万；lowering 588 → 514 ms）。   同机 A/B（空 store、同窗口交替，取最小，基线 = 本轮改动前的主干二进制）：
   冷 `pack --no-compile packages/vunac` user **4.49–4.54 s → 3.70–3.74 s**（含
   `VUNA_IFACE_WRITE=0`）；接口缓存开启的单模块增量构建 user **4.27–4.36 s → 3.88–3.93 s**
   （接口 compute/write 见第 1 条）。`groupRuntimeDefs` 已表化，`dtDefLocTable` 的右嵌套
   `++` 已改 `strConcatMany`。
5. **终止性 ~0.3 s（冷 build）**：`anyOwn` 的 O(n²) 已修；剩余是逐组 measure/SCT 与
   usage/callGraph 的真实工作。冷 `check packages/vunac` 的 `VUNA_OBS=1` 读数：
   `vuna.term`（两处调用）共 ~0.92 s，其中 `vuna.term.sct` 52 次共 ~15 ms、单次最大
   1.6 ms；SCT 规模上界：SCC ≤ 8 个函数、站点 ≤ 37、初始图 ≤ 19、闭包后图 ≤ 196/对、
   闭包轮数 ≤ 3。512 图 / 240 轮的上限离触发很远，表结构重写的上限收益 ~15 ms，不做；
   这条线的收益在判据精度（别名 / HOF / 投影），不在吞吐。
6. **`genGroups`**：OCaml 文本生成，没有一眼可去的 O(n²)；codegen 并行的**逐单元可并
   部分只有 ~7–8%**，fork+序列化 DtProgram 的净收益 ~6–7%（不划算，不做；
   `build.sh` 的层内并行已覆盖链接侧）。
7. **分配（累计量，不是内存占用）**：冷 `check packages/vunac` 单进程 `minor_words`
   **1.17e9 words（×8 B ≈ 9.3 GB 累计分配）**、`major_words`（晋升）74M words（590 MB）、
   `top_heap_words`（堆高水位）37M words（294 MB）、maxRSS 437 MB；同一次 check 精化
   7157 个定义 ⇒ **每定义 163k words ≈ 1.3 MB**（其中 `vuna.def.elab` span 自身均值
   325 KB / 中位 189 KB），分配速率 ~160M words/s（≈1.3 GB/s）。
   **阶段份额**（同一份冷跑，互不重叠的四段）：精化 `vuna.elab` 3.5 GB（37%）、
   codegen 检查 1.15 GB（12%）、`vuna.parse.lex` 0.89 GB（9%）、`vuna.parse.syntax`
   0.43 GB（4.6%）；余下 ~37% 落在没有 span 的 load/resolve/iface 编码落盘上。精化内部
   最大单项是 `vuna.elab.term.body`（逐表达式正文检查）1.5 GB——term 重写（`conv`/
   `force`/`quote`/`applySpine`）是分配的大头之一，但**不是九成**；分配份额 ≠ 墙钟份额
   （词法分配多但快，term 重写在判等逻辑本身）。
   计数（level 3、冷 `check packages/vunac`）：`eval` 1.59e6、`conv` 1.8e5（失配 3.2e4，
   18%）、`meta.zonk` 7.5e3、**delta 展开 1.4e4（≈`eval` 的 1%）**。⇒ 按定义缓存 delta
   求值的上限就是这 1%，与既有 A/B 的 −2~3% 一致。
   **三个 1.x e9 不同口径**：本节 1.1–1.2e9 是单包单进程；第 11 条的 1.63e9 是 `check .`
   全树；cli 成员的 1.55e9 是子进程合计。复现：
   `VN_PERF_STATS=1 VUNA_PKG_STATE=$(mktemp -d) ./result/bin/vuna check packages/vunac`
   （结束在 stderr 打 `VN_PERF minor_words=… major_words=… minor_collections=… top_heap_words=…
   allocated_words=…`）。**分辨率**：`minor_words` 只在 minor GC 边界推进，分辨率为
   minor heap（16M words ≈ 整跑的 1.4%），小于它的改动在这行上看不出来；跨轮比较小改动
   用同一行的 `allocated_words`（`Gc.allocated_bytes ()`，精确到 words）。
   hash-consing 需要全局 intern 表、改变 Marshal 布局、与纯精化/元变量/摘要三处不变量
   冲突；预计收益 2–4%，不做。
   注：span 的 `args.allocWords` 是 `Gc.allocated_bytes ()` 的差值（精确到 words）；
   不要用 `minor_words + major_words` 求差——`minor_words` 只在 minor GC 边界推进，
   minor heap 16M words 下会量化到 134 MB/格（见 [observability.md](observability.md)）。
8. 已修热点（不要重复排查，读数见 [performance.md](performance.md) §1）：**`Dt.dedup*` 的 O(n²)、`Termination.anyOwn` 的
   O(n²)、写接口的包接口双读、build 的重复闭包扫描**；`Elab.Usage` 全程序扫描（实测
   10–13 ms）、实例体/方法子句查找（13.5 ms）、`refsOfDef`（12–16 ms）、签名 banned 集、
   ctor/解表索引、`unsolvedFrom` 全解表扫描、iface 子哈希共享
   （`defs` / `decls` 不再各编码一遍：冷 `check packages/vunac` 分配
   **1.187e9 → 1.131e9 words（−4.7%）**、CPU **4.76 s → 4.52 s（−5.2%）**）。

   build 的重复闭包扫描已合并：`Driver.Compile.SplitInputs`（`splitInputsOf`）把闭包 /
   依赖接口 / 输入摘要一次算好，由 `compileToDirGiven` 复用；`check` 路径本来就只扫一遍。
   冷读数见 [performance.md](performance.md) §1。

   闭包扫描只解析模块头 + import 区：`parseHeaderSource` 把词法停在预算边界（4096 字节起，
   不够翻倍），不再为每个模块整文件 `lex + parse` 拿 import 边（gh#87）。头是源字节的纯函数，
   但单独建对象只省下这 ~90 ms，低于 store 的准入判据，所以不为模块头设对象域。

   **`sort_lib` 的 3.9× 不是排序算法**：`Base.Data.Sort.sortBy` 的 20k 排序在同进程
   循环里约 3.9 ms（与手写 OCaml 同量级），bench 的 wall 里主要是分配与 minor heap
   （单次排序分配 ~3.3M words ≈ 27 MB）。生成程序现在**用 `caml_gc_get` / `caml_gc_set` 显式设 GC 参数**（8 MB minor heap +
   `space_overhead = 200`），不走 `Gc` 模块——`Gc` 会把 Printexc / Printf / Buffer 拖进每个
   产物。这个旋钮是「分配密集短程序 vs 深栈程序」的取舍（同一夹具，深栈 = 400k 层 handler，
   见 `checks.vuna-effect-machine-growth`；短程序 = `micro_concat`）：
   2 MB → 3.2–3.4x 增长 / 14 ms；4 MB → 2.8–3.0x / 15 ms；6 MB → 2.7x / 16 ms；
   **8 MB → 2.6x / 17 ms**；16 MB → 2.2x / 20 ms。门禁是 ≤3.0x，所以取 8 MB
   （深栈留 20% 余量，短程序付 ~3 ms）。历史读数：16M words =
   128 MB → 2M words = 16 MB 时
   RSS `gc_retain` −69% / `gc_array_churn` −50% / `sort_lib` −30%，CPU `gc_retain` −47% /
   `gc_array_churn` −19% / `sort_lib` −16%；16 MB → 2 MB 后分配密集的短程序继续变快
   （同窗口 CPU：`micro_concat` 20.1 → 13.4 ms、`sort_lib` 13.5 → 9.0 ms、
   `hashmap` 6.0 → 4.7 ms、`gc_retain` 41.2 → 33.0 ms）。**不要**为此把
   `sortBy` 改成 `MutArray` 双缓冲归并：每次 `get`/`set` 是 Eff 步，分配不比 cons 少，
   同进程测量里不占优。

   口径：模块状态载荷里的**依赖表值是模块对象地址 `cmAddr`（含编译器标签）**，不是 iface
   哈希——跨编译器比较 payload 会看到依赖项整体变化，那不代表哈希漂移；判定哈希是否变了
   要比 `msIfaceHash` 本身，或用 `checks.vuna-iface-selftest`。
   **列表构造走 TMC**：`Base.Data.List` / `Vec` / `Sort` 里的 cons 构造过去是「非尾递归
   cons」或「accumulator + reverse」，前者把栈压到与列表同阶（每次 minor GC 都要扫整条
   栈：`caml_scan_stack` + `caml_find_frame_descr`），后者多分配一整份列表并把它推进
   major heap（`do_some_marking` / `pool_sweep`）。OCaml 后端的 `Ir.TailMark.tmcCandidate`
   对「自引用只在结果位置或构造子**末字段**」的单递归定义加 `[@tail_mod_cons]`（stdlib
   的 `List.map` / `List.init` 同一机制），单遍原地构造、浅栈。`closures`（20 万元素
   `range` + fold）**10.1 → 5.8 ms**（手写对照 6.0 ms，指令数本来就与对照相同，
   差的全是 GC）；`append` / `map` / `filter` / `zip` / `take` / `rangeFrom` / `mapMaybe`
   / `nubNames` 都命中。判定必须保守：自引用出现在非末字段或实参里就**不能**加
   （否则 ocamlopt 报 `may be TMC-transformed in several different ways`）。

9. **导出面落在入口闭包外（已修，同一类的第二个实例）**：`Driver.IrDump` / `Ir.Render` 被列进
   compiler 的 `[export]`，但入口 `app/Main.vuna` 没 import ⇒ `iface-skip partial`（covered=118/120）
   ⇒ 每轮补一遍 lib check、包接口写不出去（依赖方只能回退全量）。冷 `check packages/vunac`
   **19.8 s → 10.8 s（-45%）**、`collectSigs-done` 2 → 1、`iface-write=118/118`；冷 `check .`
   CPU **55.3 s → 39.3 s**（wall 22.8 s → 16.5 s）。处置：dump 入口在 cli 包
   （`Vuna.Dev.Ir.Dump`），IR 文本渲染器是 `Vuna.Ir.Render`（`vuna-ir`，调试入口与
   `vuna-dev` 共用），门禁 `checks.vuna-single-pass`；
   入口加载现在自动并入本包 `[export].modules`，漏写入口 import 不再产生 `iface-skip`。
   注：`build` 不走这条 lib 补做路径，读数不变（`pack . --no-compile` 仍 ~41 s）。
10. **workspace 成员一次全起 ⇒ 依赖包被重复精化（已修）**：`check .` 的成员子进程过去同时
    spawn，`cli` 成员的 `depIfacesOf` 缺兄弟包（`vuna-json` 等）接口 ⇒ `cache-path=full`，
    把 compiler 闭包又精化一遍（`bodies-done defs=10744` = compiler 7157 + cli 3587）。
    改为**按依赖分层**（同层并行、跨层等接口）：同一份源码 `check .` 冷跑 A/B
    （同窗口交替、空 store）**CPU 40.1–42.4 s → 20.1–20.7 s（-51%）**，冷 wall **16.6–17.6 s →
    19.8–20.9 s（+22%）**；4 核（`taskset -c 0-3`）冷 wall **16.8 s → 20.2 s（+20%）**。
    代价是 wall 走依赖关键路径（base → compiler → cli），换来的是不重复精化；同一 store
    的第二遍也因此从 6.1 s 降到 0.23 s（**两段收敛**，见 [performance.md](performance.md) §1）。成员依赖来自
    `Package.packageDependencies`（`checkMembersByLevel`）。
11. **字符串当字符表 + 名字重复解析（已修两轮）**：冷 `check packages/vunac` 用工具链自采样
    （`VUNA_OBS=3 VUNA_OBS_SAMPLE=cpu VUNA_OBS_INTERVAL=2000`，取 `args.stack[1]`）归因，
    当时 5383 个样本里 **string↔`List Int` 20.9% + 容器/List 15.6%**：`strUnpack` 把整串摊成
    cons cell，`splitOnDot`/`lastSeg`/`startsWith` 每次调用各摊一遍；`openModuleNames` 逐层
    `nubNames` 是 O(n²) 叠加（实际 O(n³)）；`resolveModuleName` 同一名字切/拼两遍。
    两轮处置（都不改语义、诊断与编码逐字节不变）：
    - `splitOnDot`/`splitOnChar`/`containsDot`/`lastSeg`/`startsWith`/`endsWith` 改成
      `strAt`/`strSubstring` 的索引扫描，只分配结果；`openModuleNames` 收集完再 `nubNames` 一次；
      `resolveModuleName`/`resolvePathModule` 各自只算一次 `splitOnDot` / `joinDots`；
    - `Base.Encoding` 的 `encTag`/`encInt`/`encStr`/`encList` 不再对每个原子做一次插值拼接，
      改成分片直接 cons 进 difference list（顶层仍是一次 `strConcatMany`）。
    - `Base.Encoding` 的**解码侧**不再逐字节装箱：十进制扫描（`decNumStop`、
      `Canonical.Ast.decListDigits`、`Diagnostic.Codec.readCount`）改用 `(String, Int)` 偏移，只在
      终点构造一次 `Cur`；`curChar` 返回 `Int`（越界 -1）而不是 `Maybe Int`，去掉每个原子的
      `Just`。暖 store `check packages/vunac`：累计分配 **2.63 → 2.27 GB（-14%）**、
      `minor_words` **269M → 224M words（-17%）**、minor GC **420 → 379**；冷 store
      **12.34 → 12.16 GB（-1.5%）**（冷路径的大头在精化，解码占比小）。墙钟受同机其它负载
      影响，本轮未取到可判定的差值。
    - `Base.Hash` 的 SHA-256 压缩去掉每块 64 字消息表与 `(w, k)` pair 列表：4 组 16 轮
      直接吃 `expand16` 的三组结果与 `shaK0..shaK3`，`chunkWords` 顺扫 4 字节、
      `zipAdd` 显式解构 8 字。暖 store `check packages/vunac`：累计分配
      **2.89 → 2.61 GB（-10%）**、`minor_words` **301M → 265M words（-12%）**、
      minor GC **435 → 406**；摘要逐位不变（`compiler/typed` 的 Hash golden）。
    - `Driver.Dt.Warn` 的未使用定义扫描不再用 `concatMap` + 嵌套 `append`：引用名走
      尾递归累加器，全局名与记录投影在 `foldTermPlain` 的同一次遍历里 cons 到累加器；
      `foldTermPlain` 改成直接结构递归，不再为每个节点建子项列表。
      暖 store `check packages/vunac`：累计分配 **2.62 → 2.51 GB（-4.1%）**、
      `minor_words` **266M → 253M words（-5.0%）**、minor GC **406 → 394**。
    - SHA-256 的轮函数改用**固定旋转量**的 `rotrC x n (32-n)`：`rotr32` 每次调用都要
      做 `n / 32` 取模与动态 `1 << m`，在每次哈希的 64 轮 / 48 次扩展里被放大。
      暖 store `check packages/vunac`：累计分配 **2.51 → 2.13 GB（-15%）**、
      `minor_words` **253M → 206M words（-19%）**、minor GC **394 → 377**；摘要 golden 不变。
    读数（同机、空 store、3 轮、user）：**10.0 s → 7.1 s（-29%）**；冷 `check .` **20.5 s →
    15.1 s（-26%）**；`minor_words` **6.42e9 → 1.63e9（-75%，51 GB → 13 GB）**
    （`check .` 全树口径，含成员子进程；与 §2 第 7 条的单包 1.1e9 不可直接比）。
    本轮的测试面：`compiler` 全章 + `cli/steps_native` 通过（另修了 `depIfacesForToolSourceDetailed`
    缺 `tool-closure` 探针导致的两条既有失败）。
    下一轮剩下的顶部（同一份采样）：`Iface`/`Canonical` 的 `String.concat` 6.3%、`dtp_strHash` 6.2%、
    `exportIndexOfModule`+`resolveModuleName` 7.7%（每次查导出现在都重解析模块名，没有按名字的
    解析缓存）、`Lowering.TypeRender.renderTyGlobal` 3.0%、`Core.Eval.quote` 2.6%。
    后续那次把编码原子、`joinDots`、`mangle`/`ctorCanonical` 的名字比较都改成零分配形式，
    冷 `check packages/vunac` **7.10 s → 7.02 s（噪声级）**：剩下的 `String.concat` 已经不是
    逐节点拼接，而是**每个哈希输入那一次** `strConcatMany`（整包载荷 ~MB 级），要再降必须把
    `contentAddress`/`sha256` 改成对分片流增量计算（`sha256OfParts`，纯 vuna、摘要不变可对拍），
    名字解析则仍需要一张按名字的表。

12. **实例一致性与 unused-import 名字集（gh#719，已修）**：两处重复扫描。
    - `findInstanceClash` 过去每加一个实例就扫全部已见实例，并对跨类头做
      `anyInstanceExact`/`anyInstanceOverlap`；`headsOverlap` 每对具体头还会建 meta。
      `dtInstKey` 是 `class#digest`，不同类的 head 不可能重叠 → 先按类前缀过滤，
      `hasInstKey`/`hasInstSym` 仍扫全量保留符号冲突语义。`vuna.elab.instheads`
      **35.44M → 7.30M words（−79.4%）**。
    - `unusedImportWarnings` 先建 `sourceRefs`/`names0` 列表再 `HashMap.ofNames`；
      `declGlobalNames` 还重复跑 `declRefNames`。改为直接折叠进 `HashMap String Bool`，
      import 使用判定不再 `map exportTargetOf` 建中间列表。`vuna.resolve.warn.names`
      **43.80M → 35.56M words（−18.8%）**。
    冷 `check packages/vunac`（stage1，空 store）合计 **allocated_words 7.828 →
    7.539 GB（−3.7%）**、minor GC **1117 → 1083**；同窗口墙钟 ~4.0 → ~3.8 s。
    `91_duplicate_instance` / `95_overlapping_instance` 诊断逐字不变。

13. **终止性事实表复用与名字拆分（gh#722，已修）**：
    - `checkStrictGroup` 过去每个递归 SCC 都 `posTblOf facts` 整表重建一次；
      `computePosFactsWorkTbl` 每轮还把 facts / neg 表各建两遍。改为事实表在
      `checkSccsWith` 入口建一次、不动点每轮各建一次复用。`vuna.term`
      **94.54M → 73.92M words（−21.8%）**。
    - `Frontend.Name.splitGlobalKey` 从 `strUnpack` + `take/drop/strPack` 改成
      `strAt` 反向扫 + `strSubstring`；`holeNamed` / `isLowerName` 只看首字符，
      不再摊整串。`vuna.elab.term.body` **208.09M → 203.51M words（−2.2%）**。
    冷 `check packages/vunac`（stage1，空 store）合计 **allocated_words 7.537 →
    7.265 GB（−3.6%）**、minor GC **1083 → 1048**。

14. **构造子族查找不再走 `Maybe` 等式字典（gh#727，已修）**：`ctorFamily` /
    `familyOfShortCtors` 过去 `filter (entryMatches cname) table`，`entryMatches` 用
    `lookupEntry ... /= Nothing`。热路径上每扫一个族都会调用 `Eq (Maybe Int)` 字典并
    分配方法闭包；干净采样（`VUNA_OBS=1` + `VUNA_OBS_SAMPLE=mem`）里
    `ctorFamily`/`entryMatches` 占 **6.5% 分配事件**，叶子全是 `Maybe.Eq`。
    改成 Bool 扫描 `hasCtorName` + 单匹配直接扫（0 / 1 / ≥2 语义不变），不再分配
    中间列表。冷 `check packages/vunac`：**allocated_words 7.280 → 6.813 GB
    （−6.4%）**、minor GC **1050 → 994**。

15. **元变量深度段表与运行时分区复用（P1.5，已修）**：两处逐项建表。
    - `newMeta` 过去每个元变量都插一次 `ecDepthTbl`（HAMT 路径复制）并 cons 一条
      `ecDepthOfMeta`。元变量编号单调递增，同一深度连续创建共享一段：改为
      `ecDepthRuns`（起始编号 → 深度，降序），只在深度变化时追加；
      `solsDepthAt` 从新到旧找第一个 `start <= id`，`DtProgram.dtProgDepths` 同步
      改存段表。
    - `eraseDefs` 在擦除前已经逐项 force 类型做过运行时分区；`prepareProgram`、
      `checkProgramCodegenOf`、`SplitGen` 随后又各自 `partitionDefs` /
      `partitionRuntimeDefs` 一次。运行时名字集随 `LwEnv.lwRuntimeTbl` 保存，后续按
      名字过滤；`checkRecursiveValueGuard` 直接用 `env.lwDefTbl`，不再
      `defTblOf runtime`。
    冷 `check packages/vunac`（seed 构建 stage1，同机两次取中位）：
    **allocated_words 8.795 → 8.609 GB（−2.14%）**、`minor_words`
    **1033.7M → 1010.0M**、minor GC **1180 → 1159**、`top_heap_words`
    **38.07M → 33.91M words（−10.9%）**。其中段表一刀 −1.76%，分区复用一刀
    −0.38%。

16. **AstWalk 子节点直挂与 lexer 游标（已修）**：两处按节点/字符累积的中间列表。
    - `exprChildren` / `patChildren` / `exprPats` 增加 `*Onto` 形式，直接 cons 到
      调用方给的 tail；`foldExpr` / `foldPat` / `foldExprPatWork` 用
      `exprChildrenOnto e rest` / `patChildrenOnto p rest`，不再
      `append (children e) rest` 复制整份子节点列表。`let` / `do` / 模板插值的
      `bindingExprs` 内部也不再先建列表再被外层复制。
    - `Chars` 的 `line` / `col` 合成一个 `charsLineCol`（`line << 32 | col`），
      每个字符少分配一个字；标识符 / `@vuna@` 内部名 / 整数 / 浮点 / 运算符 /
      行注释的扫描只推进 `offset`，不再逐字符构造 `Chars`，结束时一次补列
      （token 体不含换行，行号不变）。`LexerBudget` 新增
      `positions-match-offsets`，用独立的 offset 回算校验每个 token 的 line/col。
    冷 `check packages/vunac`（seed 构建 stage1，同机两次取中位）：

    | 版本 | allocated_words | minor_words | minor GC | top_heap_words |
    | --- | ---: | ---: | ---: | ---: |
    | 基线 | 8.854 GB | 1040.3M | 1190 | 37.64M |
    | + AstWalk | 8.845 GB（−0.10%） | 1039.2M | 1185 | 37.32M |
    | + lexer 游标 | **8.732 GB（−1.38%）** | **1025.1M** | **1181** | **34.32M（−8.8%）** |

17. **名字前缀/路径拆分改索引扫描（已修）**：`Base.Loc` 的 `split*` 逐次建段表。
    - `prefixOfName` 从 `splitOnDot` + `splitLastDot` + `joinDots` 改成反向扫最后一个
      `.`，只分配前缀本身；`prefixOfName` 在 `Owner`、`Sig.modulePrefixOf`、
      `Warn.packageDefsOf`、`Lowering` 的逐定义路径上被反复调用。
    - `splitPath` 从 `strUnpack` + 两次 `reverse` + `strPack` 改成索引扫第一个 `/`；
      `joinSlashes` 改 `strConcatMany` 差列表，去掉逐层 `${x}/${...}` 拷贝。
    - 调用点把 `secondOf (splitLastDot (splitOnDot x))` 换成 `lastSeg x`，把
      `modulePrefixOf` / `ctorRelFamily` / `classMethodGlobal` 换成 `prefixOfName`；
      导出/记录目标用 `containsDot` + `prefixOfName` + `lastSeg`，`Flatten` / `Resolve`
      里同一表达式内的重复 `splitOnDot` 提成一次；`isEntryModulePath` 用 `endsWith`。
    冷 `check packages/vunac`（seed 构建 stage1，同机两次取中位）：

    | 版本 | allocated_words | minor_words | minor GC | top_heap_words |
    | --- | ---: | ---: | ---: | ---: |
    | 基线 | 8.728 GB | 1024.6M | 1179 | 37.33M |
    | + Source 索引扫描 | 8.549 GB（−2.05%） | 1002.3M | 1165 | 37.35M |
    | + 调用点 | **8.323 GB（−4.64%）** | **974.0M** | **1141** | **33.78M（−9.5%）** |

18. **终止性引用名收集改尾传累加器（已修）**：`Elab.Termination` 的 `exprRefsB` 一族
    按层 `append (左子结果) …` 收集引用名，重排后的左结合链是左嵌套（`((a+b)+c)+…`），
    每层把整段左子结果复制一遍 ⇒ O(n²)（时间与分配都是）。改成把 `tail` 传下去的
    `*Onto` 形式，每个节点只 cons 一次，顺序与逐层 append 一致（`dedup` / 调用图边的
    顺序不变）。合成 `g = 1 + 1 + …` 单文件探针（冷 store、独立进程、`VN_PERF_STATS=1`）：

    | n | 前 minor_words | 后 minor_words | 前墙钟 | 后墙钟 |
    | ---: | ---: | ---: | ---: | ---: |
    | 4000 | 81.79M | **9.96M（−87.8%）** | 78 ms | **45 ms** |
    | 8000 | 306.2M | **18.35M（−94.0%）** | 243 ms | **75 ms** |
    | 16000 | 1187.0M | **35.13M（−97.0%）** | 1009 ms | **148 ms** |
    | 24000 | 2643.5M | **51.38M（−98.1%）** | 2606 ms | **224 ms** |

    真实源码受 100 列格式化约束、链很短，整包上这一项只有毫秒级；收益在长链与生成代码
    （判据与诊断逐字不变）。门禁 `checks.vuna-resolve-chain-growth` 断言这个 span 的
    **分配量**比值（墙钟在同一档会跨 minor heap 台阶，见 [testing-checks.md](testing-checks.md)
    的门禁清单）。

### 2.1 elab 内部的结构性开销（当前处置与读数）

精化器本身的耗时集中在 `conv`/`force`/`infer`，但有几处「与规模相乘的结构开销」不在这条
热路径上，单独处置（都不改语义，诊断逐字节不变）：

| 位置 | 原状 | 处置 |
| --- | --- | --- |
| `Sols.defVals` / `Ec.ecDefVals` / `DtProgram.dtProgDefVals` | 字段恒空（无写入点），`force` 每次 delta 展开多付一次 HashMap miss | 删除字段与查表 |
| `Ctx.ctxDepth` | `length ctxItems`，每次变量引用/分支/隐式实参都读 | 绑定点维护 `ctxDepthF` |
| `Elab.Data.elabCtor` | 每个构造子两次从索引表重建 globals 列表 | 每个构造子算一次（`gl` 复用于两次检查）；后续再提升到每个族算一次（见下） |
| `Elab.Data.checkViaDataDecls` | 每条声明重算去装箱候选集（含环检测） | 每趟算一次 |
| `Ctx` 求值环境 | `evalCtx`/`varTypeValue` 每次用 `ctxEnvAt` 重建整份环境 | 绑定点前插维护（level 绝对编号 ⇒ 已有 binder 的 level 不变） |
| `Impl.vuna` 的 `ctorIdentitySpine` | 无字段构造子（`Nothing` / `Nil`）的等长恒等脊被排除，每个实例先建元变量再整树 conv | `length args <= k`，族参数直接取自期望类型（构造子密集探针 750 → 710 ms） |

读数（16 核、空 store、与「处置前源码」构建的编译器同窗口交替、各 8 次最小）：

| | 冷 `check packages/vunac` 墙钟 | user | 热 `check packages/vunac` |
| --- | --- | --- | --- |
| 处置前 | 14.31 s | 14.03 s | 49 ms |
| 处置后 | 14.24 s | 13.96 s | 49 ms |

**净效果 ≈0.5%，在噪声内**（同窗口抖动 ±0.3 s）。热路径与处置前一致；早期用更旧的
编译器做基线时看到的「热路径 +4 ms」来自 main 自己的提交，不是这些改动。

`elabCtor` 的 `gl`（globals + 索引表）与 `famKind` 再提升到**每个族算一次**：两者只依赖
本族开始时的 `globals` / `ec`，而 `elabCtor` 不改写 `ecGlobalsTbl`，所以同族构造子可以共用。
冷 `check packages/vunac`：累计分配 **12.16 → 11.65 GB（-4.2%）**、`minor_words`
**1.434e9 → 1.370e9（-4.5%）**、minor GC **1576 → 1515**；墙钟 4 对交替里 3 对更快
（中位 -2%），负载噪声下不单独判定。

结论要写清：分配的最大单项是 `vuna.elab.term.body`（1.5 GB / 全跑 16%，见 §2 第 7 条），
`Ctx` 记账、零向量、族名判定这类结构开销只有千分之几，**不值得继续投入**。
试过又撤掉 / 不能去的改动（连同原因）：
- 用量零向量按 depth 共享：`HashMap.insert` 要路径复制分支（bitmap + 紧凑子节点），
  比建 5–10 条 cons 贵一个量级，而收益只是省几条 cons，撤（**不是**「查」慢：查是
  hash + 深度次 `popcount32` / `Array.get` + 桶内 `Eq`，Int 键在浅层桶里比建 cons 便宜）；
- `isDictFamily` 加 `Dict_` 前缀预筛：`startsWith` 会把**两个串都** `strUnpack` 成
  `List Int`（按整串长度分配），与原「扫 17 个类名」同量级，撤；
- 把 binder 类型在绑定点求值成 Value 直接复用（省 `shift`+`eval`）：会改变不透明/擦除
  决策（`isOpaqueRuntimeTyIn` 按**当前**精化重算类型），属语义改动，撤，并把该不变式
  写进 [core.md](core.md) §5。`Ctx` 只保留「求值环境前插维护」这一处结构简化。
- **判定器用静默 `conv`**（失败不构造诊断，供 `ctxDictDomEqual` / `domainsEqual` 这类
  「试一下相等吗」的调用点用）：把 `mismatchAt` 换成常量文案的上界 A/B 是 **0.32% 分配**
  （3.98M words/check），时间在噪声内（±1%）；代价是给 13 个互递归函数各穿一个 `quiet`
  参数，撤。
- **写接口前 `termHasAnyMeta` 早退**：上界 **0.41% 分配**（5.1M words/check；20,740 次
  `fixTerm` 里 20,711 次无元变量）。但要跳过 `substSolvedMetasAt*` 的整树重建，就得依赖
  「`TLam` slot 不会出现 `Just (Pair Nothing Nothing)`」这条未成文不变量（重建时 `lamTyOf`
  会把它归一化成 `Nothing`），换算成时间不足 0.1%，撤。
- **去掉最终组装前的第 4 遍 `rezonkDefs`**：它用的是实例体之后的新解表（`ec4`），不是
  重复遍历；能省的只有已被 `ec4` rezonk 过的 `instDefs`，收益是一次扫描的量级，撤。
- **codegen 的类型求值缓存**（按定义 / 构造子名缓存 `eval [] (dtCtorType / dtDefType)`）：
  `vuna.codegen.unit` 里的 57.6 万次 `eval` 有 **73% 来自类型渲染的 `applyClosure`**
  （`peelPiArgsTy` 16.3 万次调用、`annotTyOf` 5.1 万、`ctorTypeArgsOf` 3.3 万），
  按定义 / 构造子重复求值的只有 ~2 万次（`ctorOpaqueFlagsOf` 18.5k、`ctorArityNeed` 0.8k、
  `dataUsedLevels` 0.9k）——上限 ~0.3% 分配，撤。类型渲染本身是逐应用的真实工作。

### 2.2 逐定义精化与 codegen 检查的分段（span 口径）

`VUNA_OBS=1`、空 `VUNA_PKG_STATE`、单进程冷跑 `check packages/vunac`（整跑 5.9 s；绝对数随
机器负载浮动，看份额即可）。`vuna.elab` 的账已闭合到毫秒级残差：下表各段之和等于
`vuna.elab`（2193 ms 对 2200 ms），`vuna.codegen.check` 是它的**兄弟**跨度，不再被算进精化：

| span | 耗时 | 占 `vuna.elab` | 说明 |
| --- | --- | --- | --- |
| `vuna.elab` | 2.20 s | 100% | 整段精化 |
| `vuna.elab.bodies` | 1.49 s | 68% | 逐定义精化（`vuna.def.elab` 6326 次；其子跨度 `vuna.elab.term` 正文检查 ~1.3 s） |
| `vuna.elab.tail` | 0.32 s | 15% | 收尾：`vuna.term` 0.24 s、`usage` 0.049 s、`rezonk` 0.008 s、`extra`/`main.show` ~0.004 s |
| `vuna.elab.sigs` | 0.099 s | 4.5% | 签名精化 |
| `vuna.elab.collectsigs` | 0.037 s | 1.7% | 签名收集 |
| `vuna.elab.instbodies` | 0.037 s | 1.7% | 实例体 |
| `vuna.elab.datas` | 0.030 s | 1.3% | data 精化 |
| `vuna.elab.instheads` | 0.010 s | 0.4% | 实例头 |
| `vuna.elab.rezonk` | 0.008 s | 0.4% | 收尾 zonk（3 处） |
| `vuna.elab.prepare` | 0.008 s | 0.3% | record 降级（`deriving` 展开 <1 ms） |
| `vuna.elab.defined` | 0.007 s | 0.3% | 定义齐备性检查 |
| `vuna.elab.dictfix` | ~0 | — | `resolveDictGoalsFix`：收尾时 pending 已空 |
| `vuna.codegen.check` | ~0.4 s | — | 只有 `.env` + `.prepare`（不 lowering / 不装配）；数值为另一轮冷跑（6 个包） |
| `vuna.parse.lex` / `.syntax` | 0.26 / 0.17 s | — | 512 / 512 次 |

build 的整程序 lowering 分段（`lowerProgramOf`；整跑、互不重叠的独占值）：逐定义 lowering
`lowerDefs` **351 ms**（其中 `lowerDefBodyTerm` 307 ms / 412 MB）、`validateProgram` **210 ms**
（`checkBinderTys` 160 ms）、SCC 分组 **151 ms** / 229 MB、`prepareProgram` 88 ms / 177 MB、
`makeLwEnv` 48 ms、`tyDeclsOf` <10 ms。check 路径不装配 IR（gh#80），只跑 `prepareProgram`
一次；`validateProgram` 只在非 OCaml 后端路径（`lowerProgramCheckedOf`）与单单元 build
（`lowerUnitCheckedFrom`）执行。

同一口径的计数（`VUNA_OBS=2` 出 10^5 级、`VUNA_OBS=3` 出 `eval`）：

| 计数 | 次数 | 读法 |
| --- | --- | --- |
| `vuna.counter.meta.solve` | ~3.6×10^3 | 元变量求解 |
| `vuna.counter.meta.zonk` | ~7.5×10^3 | `zonkTerm` 调用 |
| `vuna.counter.core.conv` | ~1.8×10^5 | conv 调用（level 3） |
| `vuna.counter.conv.mismatch` | ~3.2×10^4（18%） | conv 失配（level 3）；每次失配要付两次 `showValueAt`，这是「被丢弃的诊断」成本上界 |
| `vuna.counter.core.reduce` | ~1.59×10^6 | `eval` 调用（level 3） |
| `vuna.counter.core.delta` | ~1.4×10^4 | delta 展开次数（`eval` 的 1%） |

pending 队列规模分桶（`elab.dict.pending.b*`，走 `VUNA_LOG=debug` 的 `counters=` 行）：
0 规模 10,878 轮、1–4 1,953 轮、5–16 1,244 轮、17–64 263 轮、65+ 2 轮。即「一趟 worklist
要处理 >16 个目标」只有 265 轮，旋转语义的二次代价不在关键路径上。

按表达式形态看 `vuna.elab.term.core` 的事件**次数**（level 2 逐节点 span）：`EVar` ~8.0×10^4、
`EApp` ~5.5×10^4、`ECase` ~8.2×10^3、`ELam` ~7.3×10^3、`EIf` ~3.4×10^3、`ELet` ~1.8×10^3——
约 21 个节点/定义。所以剩余成本是**每个表达式节点的推断/统一**，不是可以整段跳过的阶段。

用工具链自采样（`observability.md` §6.1）看函数级热点，冷 `check packages/vunac` 的顶部是
**解析期的名字解析**（`Loader.Modules.isDataOrRecordCtorTarget` 与 `mangle` 的字符串拼接、
`lookupExport` 的线性扫描）、`Elab.Types.ecTriedAt` 的约束尝试记录、以及
`Elab.Meta.dtCtorLookup`；`Core.Eval.quote` 与 `List` 的 `unpack` 次之。

据此落地的改动：
- 局部 binder 的引用不再走运算符特化链（`+` / `==` / `Core.Num.*` 只可能是全局名）：
  `EVar` 自用时间 4.6 s → 3.6 s；
- check 路径只跑程序级检查 + 名字级分组护栏 / List 桥接判据
  （`Lowering.Program.checkProgramCodegenOf`），不 lowering、不装配 unit / entry（gh#80）；
  当前冷 `check packages/vunac` 的 `vuna.codegen.check` 约 0.42 s（`.env` + `.prepare`）。
- `isDataOrRecordCtorTarget` 先按 canonical 的「数据前缀」筛族、再比构造子短名（不再为每个
  构造子拼一次 `${mname}.${dname}.${cname}`）；重试表从关联表改成
  `HashMap Int Int`（否则尝试记录变长后每次 `ecTriedAt` 线性扫描）。
  冷 `check packages/vunac` 与上一版同一窗口交替对比快 17–20%（负载波动大，只作同机参考）。
- `Module` 增加 `moduleExportIndexOf`（公开名 → 导出条目，构造时建一次）：解析期按名字查
  导出不再线性扫整张导出表；`modulesExporting{Value,Ctor,Type}` 走索引。
  同窗口交替对比冷 `check packages/vunac` 再快 5–10%。

- 字典求解：解表条目数直接取索引计数（`ecSolsCountOf`），上一轮结束时把 `(下一 id, 解表数)`
  记进 `PassMarker`；没有新约束、解表也没增长的轮次整体跳过。epoch 比较改用 O(1)
  计数（原来每步 `length (ecSols ec)`，解表 2.8 万条时是 O(解表) × 约束步数）。冷
  `check packages/vunac` 的 `elab.dict.round` 55863 → 22359，同机 CPU 时间 −33%
  （`ru_utime+ru_stime`，负载波动大时只看这一项）。

- `dtp_unpack` / `dtp_pack` 改成直接循环（原来 `List.init` + `fold_right` 两趟、`dtp_pack`
  还经 `Array.of_list` + `String.init`）：每读一个文件少一趟中间列表，采样里
  `List.init` 与 unpack 闭包从 ~17% 降到 ~6%。
- 构造子查表命中失败时不再盲目线性扫族表：`ecCtorTbl` 随 `ecAddData` 同步维护，
  覆盖全部已加载 data，因此「查不到 = 不是构造子」直接返回。
  冷 `check packages/vunac` 实测 96k 次回落全部是「不是构造子」，现在不再各扫 285 个族；
  `ctorRefTerm` / `ctorAppTerm` 也改用 Ec 版本（查 `ecCtorTbl`）。

- lexer 的字符游标从 `List Int` 改成「原串 + 偏移」（`Chars { source, offset, pos }`），
  扫描器按 `charsPeek` / `charsStep` 推进，不再整串 `strUnpack`。实测 `vuna.parse.lex`
  冷 `check packages/vunac` 194 ms → 174 ms（~10%），占整条冷检查不到 0.3%——**采样里剩下的
  `dtp_unpack` 主要来自 Canonical/Store/Hash 的字节编码，不是 lexer**。

- 精化的三处「按次浪费」：`eval` / `zonkTerm` 的燃料改固定上限（原来每次调用按 `termSize`
  派生一遍，`eval` 1.6×10^6 次/检查）；`isMemberDomain` 直接看值头部，不再 `quote` 整个字典域；
  `Ctx` 在精化/绑定点缓存「已代入精化的求值环境」（`refineValue` 8.3×10^6 次/检查 → 分支内
  每次类型求值不再重建整个环境），并给 `refineValue []` 加恒等快路径。
  同一窗口 3 轮交替：冷 `check packages/vunac` 5.60 → 5.46 s（user 5.30 → 5.19，**−2.5%**）。

此时自采样的剩余热点：`dtp_unpack`（Canonical/Store 的字节处理）、`String.concat`
（Canonical/地址编码）、`dtp_strHash`、`nubNames`/`reverseOnto`、`Core.Eval.quote`；
求解器里还剩 `append pending [c]` 的 O(长度) 追加（旋转语义，改动要连语义一起重写）。

### 2.3 名字解析（`vuna.resolve` 窗口）的分段读数

冷 `check packages/vunac`（空 store、单进程、wall 5.1–5.3 s）的 `vuna.resolve` 标记到
`vuna.elab` 起点之间是 **0.76–0.80 s（≈15%）**，此前只有标记没有子跨度。按模块聚合的
子跨度（157 个模块，`VUNA_OBS=1`，处置前读数）：

| span | 耗时 | 说明 |
| --- | --- | --- |
| `vuna.resolve.module` | 663–680 ms | `resolveProgram`（逐模块名字解析本身） |
| `vuna.resolve.warn` | 141 → **68 ms** | 未用 import 判定；处置后见下 |
| `vuna.resolve.reorder` | 9–11 ms | fixity 重排（`reorderProgram`） |
| `vuna.resolve.expand` | 5–9 ms | 宏展开（`expandDecls`） |
| `vuna.resolve.ns` | 2–5 ms | 命名空间 / 模块表建表（`namespacesOfWith`） |
| `vuna.resolve.entry` | 0.8 ms | 入口声明解析 |

`vuna.resolve.warn` 内部（处置前）：`.names` 93 ms（`declGlobalNames` 走一遍**已解析** AST
+ `interpReferencedInSource` 走一遍源码 + `HashMap.ofNames` 全量引用名）、`.sources` 43 ms
（第二次走源码建全量引用名集合）、`.imports` 4 ms。同一棵源码 AST 被走两遍，且
`sourceNames` 只被 `anyNameIn sourceNames (fixityOpsOf …)` 使用——它只需要「源码里出现过的、
某个 import 提供的运算符」。处置：源码只走一遍，`sourceNames` 只保留可见 fixity 运算符
（全包 10^5 量级 → 个位数），`.warn` **141 → 68 ms**。

`.module` 的固定成本里最大一项是**按 import 名查模块的线性扫描**：`modulesExporting*` 对每个
import 调 `exportIndexOfModule` → `resolvedName` → `resolveModuleName` → `findModule`（扫整张
模块表，命中时还会重建 `Module` 记录）。采样（`VUNA_OBS=3` + `VUNA_OBS_SAMPLE=cpu`，
`args.stack`）里 `Loader.Modules.resolveModuleName` / `exportIndexOfModule` 是编译器侧出现
最多的两个叶帧。处置：`Namespaces` 增加 `nsModuleTbl`（`Modules.moduleTblOf` 一次建
「模块名 → 模块」表），解析期走 `exportIndexOfModuleIn` / `modulesExporting*In`；命名空间
路径的罕见回退按需把表展回列表。同一窗口 3 轮读数：

| | 处置前 | 处置后 |
| --- | --- | --- |
| `vuna.resolve` 窗口（标记 → `vuna.elab`） | 0.76–0.80 s | **0.52 s** |
| `vuna.resolve.module` | 663–680 ms | **426–447 ms** |
| `vuna.resolve.warn` | 141 ms | **68 ms** |
| 冷 `check packages/vunac` CPU（4 轮交替最小值） | 5.12 s | **4.87 s（−4.9%）** |

剩余 `.module` 仍是**逐节点成本**（合成探针：1 个引用/定义 ≈3.2 µs；4000 引用单表达式
≈1.2 µs/节点）：每个 `EVar` 付 `mangle` 拼接 + 3 个命名空间哈希查表 +
`modulesExporting*` 的 O(imports) 哈希查表 + `Check` 的 bind 闭包。再往下需要函数级采样
（`VUNA_OBS=3` + `VUNA_OBS_SAMPLE=cpu`，见 [observability.md](observability.md) §3.3）或把热
形态改写成直接风格；合成探针试过的两个方向读数：`scopeNamesOf` 的隐式作用域表在 2000 定义/
2000 表项时只多 3.5 ms，模块表长度在改成 O(1) 查表后已不是成本项，都不值得单独动。

**长链的二次行为在名字收集，不在 fixity**：parser 把中缀链收成**右嵌套**（`a + (b + c)`），
`Fixity.collectChain` 沿右脊展平、每层只 reorder 一个左操作数——实测 `vuna.resolve.reorder`
对 2000/4000/8000 项纯字面量链是 0.4/0.6/1.1 ms（线性）。二次项在 `unusedImportWarnings`
的名字收集：重排后的左结合链是**左嵌套** `((a+b)+c)+…`，`exprRefNames` 每一层
`append (左子结果) …` 会复制整段左子结果。`g = 1 + 1 + …` 的 `vuna.resolve.warn`
2000/4000/8000 项 = 30/105/433 ms；改成累加器（每个节点只 cons 一次，顺序未定义、
调用方都按集合消费）后 **1.7/2.1/3.1 ms**，门禁 `checks.vuna-resolve-chain-growth`。
真实源码受 100 列格式化约束、链很短，这一项在整包里只占 ~60–70 ms，因此本轮的收益是
复杂度（长链/生成代码），不是常数。
12. **工具侧全量扫描**（读数见 [performance.md](performance.md) §1；12 核，load ~30）：
    - `gen-errors`：277 个码 × 2 遍（md / json）× 递归扫 4 个 corpus（2582 文件 / 380 个
      `.diag.json` 逐个读全文匹配）。改成单遍遍历建 `code → path` 表（`Vuna.Toolkit.SourceScan.exampleIndex`）
      后实测 **9.1 s → 0.09 s**，产物逐字节一致。
    - `doc` / `Index` 的逐文件解析串行：改成按包分块（128 文件/单元）LPT 装箱、父线程解析包
      上下文、worker 只读文件（`runFsResult`），`FixityEnv` 在单元内串接。整仓 `doc --check`
      **3.5–3.9 s → 1.6–1.8 s**；`search parMap`（整仓建索引）
      **5.1–5.3 s → 2.9–3.2 s**。用户时间 +40–60%，是并行 GC 的代价（每 Domain 独立 2 MB
      minor heap，见 [primitives.md](primitives.md) §6.2）。同一批源码的索引记录逐字节一致。
    - `Doc.Html` 的 `htmlEscape` / `renderInline` / `scriptSafe` 曾按字符 `acc ++ piece` 累加
      （输出长度平方级；`scriptSafe` 作用在整段内嵌 JSON 上），`linkMap` 还按模块重算一次。
      改单遍拼接后 `doc packages/toolchain`（74 模块 / 2.2 MB）**60.6 s → 0.9 s**（user），
      整仓 `doc .`（349 模块 / 10 MB）从 15 分钟级降到 **~4 s**；book 不变时产物逐字节一致。
    - 试过又撤掉：**Obs 逐行解析的并行**。17 MB / 12 万行 trace 的 `dev obs summarize --json`
      墙钟不变而 user 上升（1.08–1.15 s → 1.08–1.15 s；user 0.82–0.91 → 2.64–2.93，每 Domain
      2 MB minor heap 的并行 GC 代价）。要降得先降单线程成本（换 JSON 解析），不是并行。

### 2.4 native 后端与 OCaml 后端的阶段对照

同一份编译器源码、同一个输入（`check packages/vunac`，空 store），两个后端各建一遍。
（读数取自 gh#80 之前；当前 check 的 codegen 段只有 `.env` + `.prepare`，`.lower` / `.unit`
只出现在 build / `vuna-dev ir` 路径。）
native 侧的读数靠一条**临时**的时间线拿到：native 的 obs 原语按 [observability.md](observability.md)
O12 是 no-op 桩，本地把它接成「span 开始/结束各读一次时钟、把 `name dur` 打到 stderr」，
跑 `VUNA_OBS=1` 之后按名字聚合；OCaml 侧直接用它内建的 trace（`VUNA_OBS_FILE`）。探针本身
每 span 约 15 µs，只影响绝对值、不影响同一后端内部的分布。

span 总和 native **61.5 s** / OCaml **18.4 s** ⇒ **3.35×**（wall 36.2 s / 13.3 s ≈ 2.7×）：

| span | native | OCaml | 比值 |
| --- | --- | --- | --- |
| `vuna.elab.tail` | 9624 ms | 2662 ms | 3.62 |
| `vuna.elab.bodies` | 8081 ms | 2477 ms | 3.26 |
| `vuna.elab.term`（14594 次） | 6110 ms | 1955 ms | 3.12 |
| `vuna.term` | 5538 ms | 1673 ms | 3.31 |
| `vuna.term.sct`（80 次） | 4088 ms | 1137 ms | 3.60 |
| `vuna.codegen.lower` | 3764 ms | 1397 ms | 2.69 |
| `vuna.parse.syntax`（1176 次） | 2729 ms | 523 ms | **5.22** |
| `vuna.codegen.unit` | 2328 ms | 962 ms | 2.42 |
| `vuna.resolve.module`（298 次） | 2297 ms | 847 ms | 2.71 |
| `vuna.parse.lex`（1176 次） | 2055 ms | 466 ms | **4.41** |
| `vuna.resolve.warn`（304 次） | 1765 → **793 ms** | 452 ms | 3.91 |

读数结论：

1. **差距是均匀的**（2.4–3.7×；表里两行 parse 是旧读数，见下面第 3 条），说明大头是 native
   lowering 的普遍常数，不是某一段算法坏掉。阶段表里直接显形的算法问题都已处置
   （`resolve.warn` 的 fixity 闭包、SCT 闭包查表、词法游标分配）。
2. **`elab.term` 没有「少数巨型定义」**：把逐定义 span 的 label（定义名）打出来聚合，
   `check packages/vunac` 是 14450 个定义、7.1 s；Top-1 1.7%、Top-10 7.9%、
   Top-100 22.4%。少数 30–130 ms 的「巨型定义」全部是 **GC 暂停落在当时打开的 span 上**：
   同一个二进制把 `VUNA_NATIVE_GC_MIN` 改成 64 MiB 后，这批名字整批换掉
   （`mapEdges` / `findCtorByShort` → `decTerm` / `lowerTermsFuel`），总和不变；OCaml trace
   里同名定义只有 0.1–2 ms。逐定义精化因此没有可定点优化的热点，只能压 lowering 常数。
3. **表里 parse 的比值（4.41× / 5.22×）被重复扫描抬高了**：空 store 的 `check <pkg>` 会为
   每个依赖包各做一次闭包扫描，而扫描为了拿 import 边对**每个模块**做完整 lex + parse。
   1176 次 lex 里 662 次是这种重复扫描（唯一文件只有 216 个）。

**试过又撤掉**：调大内联器预算（`Inline.vuna` 的 `inlineSize` 16→32 / `inlineBudget`
400→4000）。二进制 +16~23%，`check packages/vunac` 的墙钟 -1~3%（在负载噪声内），
代码量换来的收益不成比例，不做。要动内联得先解决「实参必须可重复求值」这条限制
（否则只能内联 `advanceChar` 这类纯小函数的一小部分），属于 lowering 结构改动。

**已处置**：游标不再每字符分配 `Pos` —— `line` / `col` 并进 `Chars`，`Pos` 只在产 token /
诊断时用 `charsPos` 构造，一个字符从「两次分配 + 一次 `advanceChar` 调用」降到一次分配。
`check packages/vunac`（native，同机交替三轮）：累计分配 **35.36 → 34.64 GB**（-2%；
词法只占其中一小块，省下来的是一次分配和一次调用逐字符累计的部分）、CPU
**53.9–54.3 s → 52.3–52.8 s**、墙钟 **36.2–36.4 s → 34.6–35.1 s**、编译器二进制
5067 → 5030 KB。

**已处置（SCT 闭包）**：`vuna.term.sct` 的 80 个 SCC 里**一个**吃掉 5.5 s（其余 79 个合计
80 ms）——那个 SCC 有 54 个函数、79 个 site、4 轮闭包、最终 3088 张参数级 size-change 图。
开销不在合成，在**查表**：pair 表原本是 `List ((String, String), …)`，闭包一轮里每合成一张图
就要 `tableLookup` 一次，每次线性扫过全部 pair（按函数名比较），54 个函数的 SCC 上是 10^6
量级的查表。改成两层 `HashMap String (HashMap String …)`（caller → callee → 图集合）后：

`check packages/vunac`（native，同机交替三轮，宿主 loadavg ≈ 8）：

| 量 | 改动前 | 改动后 |
| --- | --- | --- |
| 墙钟 | 35.66–35.81 s | **32.54–32.74 s（约 -8.7%）** |
| CPU（user + sys） | 53.4–53.6 s | **50.8–51.0 s** |
| GC 累计 | 5.51–5.56 s | 5.69–5.72 s |

收敛判据必须保持「pair 数不再长 && a ⊆ b」这条扁平版的口径：换成「图总数不变」会多跑几轮、
把幂等但没有严格边的图也并进闭包，`Ignore.matchSegments` 这种程序会被误判为不终止。

**已处置（闭包扫描复用）**：`checkPackage` 现在只做一次「整根原始扫描」，把结果
（未补自动导入边、未分配地址的 `ClosureMod` 列表）传给依赖包的递归检查；每个上下文按自己的
roots 过滤再做纯投影（自动导入边 + 接口地址）。依赖闭包的 roots 是根包 roots 的子集，
per-root 的 `pkgKey` / `pkgEnv` 与上下文无关，所以过滤结果与逐上下文重扫等价。

读数（同一输入空 store）：

- OCaml trace 的 `vuna.parse.lex` 事件 **1176 → 514** 次；`p/core` 对象内容与改动前逐字节一致
  （编译器 tag 变了只改输入摘要，不改精化结果）。
- `check packages/vunac`（native，同机交替四轮，取负载稳定后的两轮）：墙钟
  **33.1–33.2 s → 31.0–31.1 s（约 -6.4%）**、CPU **51.3–51.4 s → 47.8–47.9 s（-6.9%）**、
  GC 累计 5.52–5.57 s → 5.16–5.20 s、maxrss 1007 → 929 MB。

**已处置（终止性输入的表查找）**：`vuna.elab.tail` 里此前没有 span 的一大块是
`elabTermInput`（构造 SCT 输入）。它把「投影表 / def 形状 / 字典符号 / 类 / 字段」都存成
`List`，而 `convExpr` 对**每个全局调用**做一次签名形状线性查找、对每个定义做一次投影名
线性扫描（还先 `map peNameOf` 现算一份名字表）。14k 定义的整包上这是平方级：

- `vuna.elab.tail` 由 6.5–6.8 s 降到 4.0 s，其中 `elabTermInput` 自身 **2.85 s → 0.29 s**
  （同窗口两次交替读数，稳定）；
- 端到端（4 轮交替中位数，同一负载窗口）：CPU 63.5 → 59.5 s、墙钟 44.0 → 41.0 s。机器
  负载 6–12 时单轮 wall/CPU 抖动可达 ±5 s，端到端只作量级参考；阶段内 A/B 才稳定。

**已处置（检查 pass 里的逐定义重复工作）**：给 `vuna.term` 补子 span 后，检查 pass 里还剩
三处「每个定义 / 每轮重复做一遍 O(#定义) 的工作」：

- `computePosFactsWork` 的不动点循环里每轮重建 `HashMap.ofNames names`（14k 定义）→ 提到循环外；
- `checkProgramUsage` 对每个定义把 `dtDefType` 求值两次（类型级判定 + 线性判定）→ 求值一次共享；
- `checkAllErasure` 的 `memName name typeNames` 是「每个 `TGlobal` × 全部类型名」的线性扫描 →
  一次建 `HashMap.ofNames`，逐点查表。

读数（同一 tracer 的两版二进制，负载 2.7，交替 3 轮）：

| 量 | 改动前 | 改动后 |
| --- | --- | --- |
| 墙钟 | 32.2–33.4 s | **31.8–32.2 s（约 -2.8%）** |
| CPU（user + sys） | 50.3–52.0 s | **49.5–50.0 s** |
| `vuna.term` | 2.32–2.40 s | 2.20–2.24 s |
| ├ `term.facts` | 0.54–0.56 s | 0.48–0.49 s |
| `vuna.elab.usage` | 0.54–0.56 s | 0.51 s |
| `codegen.prepare.erasure` | 约 0.33 s | 0.23 s |

`vuna.term` 的分段（同一轮）：`term.check` 1.3 s（其中 SCT 0.9 s）、`term.facts` 0.5 s、
`term.callgraph` 0.2 s；其余项都在 0.1 s 以下。

**已处置（直线函数的标量槽提升）**：`Native.Regs` 原来只提升**有回边**函数里循环携带的
标量槽，直线函数保持「每次读写都过帧槽」。现在直线函数也做两类提升：

- **来参恒等提升**：标量来参槽直接住进它自己的来参寄存器（`rdi`/`rsi`…），不占
  callee-saved、不改帧，函数里没有再写该寄存器时成立；
- **按访问次数提升**：其余标量槽访问次数达到 `straightPromoteMin`（4 = 1 写 + 3 读）才付
  一次 push/pop，放进 `rbx` / `r12`–`r15`；槽评分改成一次遍历建表（原来是每个候选各扫
  一遍指令流，全部直线函数都开之后会把 codegen 时间推过 3× 预算）。

读数（`check packages/vunac`，空 store，负载 1.3–2.0，交替 4 轮）：

| 量 | 改动前 | 改动后 |
| --- | --- | --- |
| 墙钟 | 27.87–28.13 s | **27.75–27.85 s（约 -0.6%）** |
| CPU（user + sys） | 44.43–44.68 s | **43.80–43.96 s（约 -1.4%）** |
| GC 累计 | 5.12–5.17 s | 4.91–4.95 s |
| maxrss | 997 MB | **940 MB** |

墙钟收益小于 CPU 是因为 GC 标记并行（CPU 降多数落在 GC 线程上）；maxrss 下降来自标量不再
占帧槽——保守扫根不再把 Int 值当成可能的堆指针。产物代价：编译器 `.text` +8.3 KB；
`vuna-native-codegen-budget`（native/ocaml ≤3×）、`vuna-native-codegen-growth`、
`bench/artifact.sh --check`（尺寸 fail=0）都通过。

**已处置（直线段内的槽值复用）**：槽提升只覆盖了「热到值得占一个寄存器」的槽，剩下绝大多数
binder 每次读仍是一条 `mov r, [rbp-N]`。`Native.Regs.cacheSlotLoads` 在**同一个基本段内**
记住「哪个寄存器还持有哪个槽的值」：槽写 `mov [slot], r` 建立条目，之后的
`mov d, [slot]` 直接改成 `mov d, r`（`d == r` 时整条删掉），同一槽可以同时记多个持有者。

- 只在直线段内成立：标签 / 跳转 / 返回清空（条件跳转本身不改状态，顺序执行的那一路继续
  用缓存，目标块从自己的标签重新开始）；调用只失效 caller-saved（callee-saved 由被调方保存）；
- 只动读、不动写：指针槽的槽写仍在，保守扫根照样能看到它（GC 非移动，寄存器里的副本不会
  失效）；给槽取过地址（`lea r, [rbp-…]`）的函数整段跳过——被调方可能经那个指针改槽；
- 位置在 `foldSlotRoundTrips` 之后：两访问的纯中转槽仍由后者折成一次寄存器搬运，
  本 pass 只吃「读写次数 ≥3」的剩余部分。

确定性读数（同一份编译器源码，改动前后各编一遍 `compile packages/vunac --target native`）：

| 量（生成的 `.s` 全集） | 改动前 | 改动后 |
| --- | --- | --- |
| 编译器的 `.text` | 4,996,068 B | **4,802,086 B（-3.9%）** |
| 静态指令行 | 929,078 | **922,821（-0.7%）** |
| `mov r, [rbp-N]` 帧槽读 | 269,197 | **203,494（-24.4%，-65,703 条）** |
| `mov qword ptr [rbp-N], …` 槽写 | 255,732 | 255,732（不变） |
| `mov r, r` 寄存器搬运 | 44,036 | 103,482 |

耗时读数落在负载 7–20 的窗口里（单轮 wall/CPU 仍有 ±10–30% 抖动），用交替多轮的最小值 /
中位数看方向：

| 量 | 改动前 | 改动后 |
| --- | --- | --- |
| `check packages/vunac` CPU（6 轮） | 最小 56.08 s / 中位 58.07 s | **最小 55.00 s（-1.9%）/ 中位 58.14 s（±0）** |
| 同上墙钟 | 最小 37.64 s / 中位 39.35 s | 最小 37.41 s / 中位 40.20 s |
| `check packages/compiler-base` CPU（8 轮） | 最小 4.26 s / 中位 4.33 s | **最小 4.18 s（-1.9%）/ 中位 4.38 s** |

端到端变化落在测量噪声内（最小值 -2% 左右、中位持平）：热循环里的帧槽读仍占多数——循环头
标签清空缓存，循环携带的标量槽又已经被槽提升覆盖，剩下的多是「调用后从槽重载」。
本轮确定性的收益是帧槽读 -24.4% 与 `.text` -3.9%（i-cache / 二进制尺寸）。

`vuna-native-codegen-budget` 仍在 3× 内，`vuna-native-codegen-growth`、
`vuna-native-ir-stability`、`vuna-tests-native`（441 cases）、`bench/artifact.sh --check`
（尺寸 fail=0）都通过。

**已处置（内联预算按指令数标定）**：内联的判据与「实参可重复求值」检查本来就在 codegen 里
（`Native.Inline`），先用 counter 定位真正的限制：编译 `packages/vunac`（`VUNA_OBS=3`）时
全局调用点 155,816（含内联后的重遍历）、命中 800（两遍 × 每遍 400）、被**实参检查**拒绝 777
（0.5%）、arity 27——预算是唯一实质限制，放开实参检查不会多出多少调用点。

墙钟在高负载窗口抖动 ±10–30%，改用 `perf_event_open` 自计数（`exclude_kernel=1`、
`inherit=1`）统计子进程退休指令数：同一二进制两次差 <0.02%，可以直接做确定性 A/B。按
「定义顺序取前 N 个调用点」扫预算（管线跑两遍）：

| 每遍预算 | 编译器 `.text` | `check packages/vunac` 指令数 |
| --- | --- | --- |
| 0（只 β 归约） | 4,753,242 B | 289.33 G |
| 400（改动前） | 4,805,282 B | 280.71 G（相对 0：-2.98%） |
| **600（改动后）** | **4,849,418 B** | **278.66 G（相对 400：-0.73%）** |
| 800 | 4,889,303 B | 279.03 G |
| 1000 | 4,927,892 B | 278.94 G |

400–1000 之间是平台（差 <0.15%），600 的指令数与 `.text` 都最低。另外两个方向都更差：
按体大小从小到大 + 节点预算（`check packages/compiler-base`：27.71 G vs 当前 27.44 G），
以及单纯把预算放到 100000（11,144 次命中、`.text` +22%、指令数不降）。

**已处置（SHA-256 消息表的滑动窗口）**：用 `obs --sample mem` 归因分配（OCaml 编译器、
冷 `check packages/vunac`、8192 个分配样本）时，top 1 不在精化器里，而是
`Base/Data/List.vuna:129 take`（1024 样本 = 12.5%），其中 1012 次的调用者是
`Hash.scheduleGo`：SHA-256 每生成一个消息字就 `take 15` 重建「最近 16 字」窗口，一个
64 字节块约 720 个 cons。CPU 采样（8192 样本）里 `take` 3.9%、`scheduleGo` 2.6%、
`blocksGo` 1.3%、`contentAddress` 1.5%。

处置：窗口改成「一次解构 16 字、组内 16 个 `let` 局部量」的 `expand16`，每块展开 3 组
（48 字），`schedule = w16 ++ g1 ++ g2 ++ g3`；不再维护滑动窗口，也不再 `reverse`。

读数（同一份源码、空 store）：

| 量 | 改动前 | 改动后 |
| --- | --- | --- |
| `allocated_words`（OCaml，`VN_PERF_STATS`） | 20.90 GB | **18.23 GB（-12.8%）** |
| `minor_words` | 2.533 G | **2.198 G（-13.2%）** |
| native 退休指令数（`check packages/vunac`） | 279.39 G | **250.01 G（-10.5%）** |
| 分配样本 `take` / `Base.Hash` 相关 | 1024 / 1363 | **14 / 376（-72%）** |

指令数用 `perf_event_open` 自计数（同一二进制两次差 <0.02%），墙钟在负载窗口不可靠；
改动后 `take` 的调用者只剩 `Name.splitGlobalKey` / `Measure.hofSpecOf` 等 14 次样本。
摘要逐字节不变：新增 `packages/vunac/test/Typed/Hash.vuna` 锁 FIPS 向量（空串 / `abc` /
56 字节 / 64 字节 / UTF-8）与「字符串直读 = 字节列表」，并用新旧编译器对同一组输入的
`digestHex` / `contentAddress` 对拍（含 native 产物）。剩下与 Hash 有关的 376 个分配样本
主要是 `schedule` 组间 `append`（96 个 cons/块）与 `roundsGo` 的 `zip` 参数对，CPU 侧是
`contentAddress` 2.0%、`expand16` 1.8%（48 字的算术本身）、`blocksGo` 1.3%。

**已处置（`strHash` 的逐字节循环）**：CPU 采样把 `dtp_strHash`（含 `hash` 实例的闭包）
记为 ~13%，但栈全部经过 `Hashable.v_hash` → `HashMap`：它是每次 `lookup` / `insert` /
`member` 的键扫描。native 口径用 `icount` 拆分：改前 `str_hash` 约占整轮指令的 3%
（微基准 600k 次、平均 65 字节，旧循环约 12 指令/字节）。

当前实现：`strHash` 是满 63-bit 多项式 `h = h*131 + byte`（63-bit 回绕，不再取 1024 桶）；
native 按 4 字节一组推进（`h*131^4 + b0*131^3 + b1*131^2 + b2*131 + b3`，尾字节单循环），
OCaml / wasm 走单循环；`Base.Class.Hashable.hashStr` 在结果上再做一次 avalanche。
`compiler/test/corpus/pure_cross/100_str_hash` 锁短串、长串与 UTF-8 的满位宽值，
ocaml / wasm / native 共用同一 golden。

**已处置（open import 的模块名解析）**：`namespacesOfWith` 已经缓存模块表与 open
import 名，但每个裸名解析仍对**每个 open 模块**走 `exportIndexOfModuleIn`：先
`resolveModuleNameIn` 查一次模块表（真实模块名命中后）再查第二次取导出索引，然后
`entriesByName` 再哈希一次名字——一次名字引用是 3 × #open 次字符串哈希。

处置：

- `exportIndexOfModuleIn` 对真实模块名只查一次表，命名空间路径才走回退解析；
- `Namespaces.nsOpenIdx : List (String, Maybe idx)` 在命名空间创建时把 open import 的
  导出索引解析一次；`modulesExporting*FromIdx` 直接扫索引，不再逐模块查表；
- 未加载模块仍按 `missingModule` 报错，歧义收集顺序不变。

读数（native，空 store 冷 `check packages/vunac`）：退休指令 **148.12 G → 145.17 G
（-2.0%）**，native GC 分配 **16.24 GB → 15.93 GB（-1.9%）**，同窗口 6 组交替 CPU
中位 **25.24 s → 24.21 s（-4.1%）**、墙钟中位 **17.19 s → 16.33 s（-5.0%）**。OCaml
口径：指令 **62.56 G → 60.53 G（-3.2%）**、`allocated_words` **11.47 GB → 11.06 GB
（-3.6%）**。CPU 采样里 `dtp_strHash` 的份额 **8.8% → 6.9%**，其中 `Loader.Modules`
相关样本 **96 → 18（-81%）**。

**已处置（构造子 / 族表的字符串线性扫）**：构造子应用在 `checkAppCtorFuel` /
`inferArgs` 的热路径上走 `ctorAppTerm (ecDatas ec)` → `dtCtorLookup`，对每份 data
逐族扫构造子名；`ctorFamilyTable` 每次 case / 多 clause 分析都把全部 data 重新
`map` 一遍；未使用定义告警的豁免判据对每个定义线性扫导出名 / 实例符号 / 契约名 /
selector。

处置：

- `ctorAppTerm` / `ctorRefTerm` 的热调用点切到已有的 `*Ec` 版本（`ecCtorTbl`；
  索引未建完时仍回落到族表线性扫，语义不变）；
- `ecCtorFamily` 随 `ecAddData` 增量维护，`ctorFamilyTable` 直接读缓存（真相仍是
  `ecDatas`）；`dtEvalExprInInfoCore` 构造 Ec 时用 `ctorFamilyOfDatas` 一次填好；
- `packageDefsOf` 的包模块表、`unusedWarns` 的豁免面改成一次 `HashMap.ofNames`，
  判定变 O(1)；
- `spineOfType` / `resultSpine` 下沉到 `Core.Term`（族表判定在 Types 里复用）。

读数（native，空 store 冷 `check packages/vunac`）：退休指令 **146.06 G → 136.95 G
（-6.2%）**，native GC 分配 **16.19 GB → 15.39 GB（-5.0%）**，6 组交替 CPU 中位
**26.21 s → 24.71 s（-5.7%）**、墙钟中位 **18.51 s → 17.62 s（-4.8%）**。OCaml 口径：
指令 **60.45 G → 57.02 G（-5.7%）**、`allocated_words` **11.06 GB → 10.64 GB（-3.9%）**。

**试过又撤掉（IR SCC 组内排序）**：`Analysis.groupOf` 用「成员集合 + 过滤全程序名字」
生成组内顺序；改成 rank 表 + 按 rank 排序后，端到端指令只 **-0.4%**（建表与排序抵消了
filter），cycle 在噪声内，撤。

**已处置（数据族名的线性查表）**：`dtDataLookup` 在类型命名空间判定
（`isDataFamilyName` / `isTypeName` / `typeNameOfDualCtor`）与线性性检查
（`dataLinearName`）里对 `ecDatas` 线性扫；每个类型位置的名字解析都付一次。

处置：`ecDataTbl`（族名 → DtData）随 `ecAddData` 增量维护，`dtDataLookupEc` 先 O(1)
查表、未命中回落线性扫（覆盖旁路构造的 Ec）；热调用点切到 Ec 版本，
`dtEvalExprInInfoCore` 用 `dataTblOfDatas` 一次填好。

读数（空 store 冷 `check packages/vunac`）：native 退休指令 **136.97 G → 134.67 G
（-1.7%）**；OCaml 指令 **56.80 G → 55.78 G（-1.8%）**，`allocated_words` 约 +0.3%
（索引本身）。

**试过又撤掉（HashMap 批量建表）**：让 `fromList` / `insertAll` 在超过阈值时按桶排序
（或 32×32 两趟过滤）后一次构造数组，想省掉每条 `insert` 的两层 copy-on-write。
14k 条的微基准与整轮 A/B 都变慢（native +6~8%、OCaml +8%）：Vuna 里排序 / 64 趟过滤
的每元素成本高于 `Array.set` 的两层复制。撤。

剩下的候选（按「比值 × 绝对值」排）：

1. **lowering 的普遍常数**（2.4–3.7× 的来源）：中间值仍逐条落栈；内联预算已按指令数标定到
   600（每遍）附近，但 400–1000 之间只是平台，说明「按定义顺序取前 N 个」的选点质量还有
   空间——下一步是按收益排序（体大小 × 调用点位置），而不是继续加预算；
2. **字符串键容器的剩余热点**：`Core.Term.defLookup` / `Eval.force`（delta 展开每步查
   全局名）、`Base.Intrinsics.findIntrinsic`、`Loader.Modules.entriesByName`。批量建表
   已试过不划算；要继续降 `HashMap.insert` 的 COW 得改容器表示（可变/线性数组），
   或把名字换成 Int 键，影响面比解析缓存大；
3. **逐定义精化的分配**（`elab.term.body` 自身 2.9 GB / 整轮 35 GB）：按 `--sample mem`
   拆开是**分散**的（`List` / `HashMap` / `Bytes` 单项都 <8%），没有单一可定点；要再压
   只能动 `Check` 组合的每步闭包与 `quote` 的整树重建；
4. **`vuna.term` 的度量构造**（`checkStrictGroup` 里 SCT 之外的约 0.4 s）：逐 SCC 的
   `tryMeasure` / `tryFuelThread`，以及每 SCC 重建的 `posTblOf facts`。

## 3. region v1（P1 切片）

作用域字节缓冲 `Base.Container.Region` 的 v1 读数（stage1，OCaml 后端，逐字节构造
200000 字节）：

| 实现 | `minor_words` | `major_words` | `minor_collections` | `top_heap_words` |
| --- | ---: | ---: | ---: | ---: |
| `List Int` + `reverse` + `strPack`（改动前的词法写法） | 1048785 | 206 | 2 | 638976 |
| `Region`（`appendByte` 链 + `finish`） | **199** | 0 | 1 | 36864 |

写链只剩初始 16 字节缓冲与倍增拷贝；payload 与最终串都不进年轻代扫描。OCaml 的
`@vuna@MBuffer` 同时从 `(bytes * int) ref` 改为「`ref` 指向可变记录」，`MutBuffer` 的每次
追加也不再分配 pair。

同一个机制落在词法上（P1.1，gh#689）：单段文本 / 注释改成源串切片，多段模板文本用
分段切片 + 一次 join，Store 头行解析去掉 `strUnpack`。冷 store 的 `check packages/vunac`
（230 个模块）`vuna.parse.lex` 分配 **56.26M → 41.72M words（−25.8%）**、
`vuna.parse.header` **10.17M → 7.96M（−21.7%）**，`vuna.parse.syntax` 不变。多段文本
最终没用 region（线性令牌过不了多分支递归扫描器的用量 join），设计与取舍见
[regions.md](regions.md) §5。

Native 的 region payload 在 P2.2（gh#709）移出 GC 堆：`data` 是 `mmap` 匿名页，句柄是
`alloc_leaf` 的 3 字块；增长时 mmap 新块 + 复制 + munmap 旧块，`finish` / `release` 立即
归还。64 MiB region + `release` 在 16 MiB `VUNA_NATIVE_MEM_LIMIT` 下退出码 0、GC 诊断
无回收行，`strace` 显示 `munmap(..., 67108864)`；`finish` 的 64 MiB 输出串仍按普通 GC
分配计数。读数见 [regions.md](regions.md) §4.2。

Wasm 侧 P2.3 评估（gh#716）：256 MiB region + `release` 在 V8 13.6 上约 5.4 s，GC
1255 次 / 118.5 ms（最大 6.1 ms），累计分配约 60.9 GB；region 倍增垃圾约 512 MB
（<1%）。payload 不是 wasm GC 的主项，结论是保持 WasmGC、暂缓 linear memory；读数与
重新评估条件见 [regions.md](regions.md) §4.3。

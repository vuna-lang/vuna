# 可观测性（observability）

本页是 **vuna 全语言层**的性能/资源观测规范：编译器与 vuna 应用共用同一套事件
模型、同一套开关、同一套格式。落地范围：编译器自身的内建探针、`vuna-obs` 生态库
（模块 `Obs`）、隐藏原语与生成运行时、`vuna-dev obs` 工具链、DWARF 行号、以及与外部
生态的换算。标准库不内置观测 API。

读数方法学（怎么量、量什么、否决过的优化）在 [performance.md](performance.md)；本页只管
**观测装置本身**：事件长什么样、开关怎么开、代价是多少、怎么接进外部工具。

## 0. 一句话

生成代码里带一个**零成本默认**的观测运行时：打开 `VUNA_OBS=1..3` 或 `--obs` 后，它把
span / 计数 / 采样栈写成 **Chrome Trace Event JSONL**；关闭时每个探针只付一次整数比较 +
一个布尔分支（级别在模块初始化时读入）。文本日志是另一条通道（`log!` + `VUNA_LOG`，见
[logging.md](logging.md)），不进 trace。

## 1. 设计决策（推翻时改这里，不静默改实现）

| # | 决策 | 理由 / 代价 |
| --- | --- | --- |
| O1 | **规范格式 = Chrome Trace Event JSONL**（schema `vuna-obs 1`）；`.cpuprofile` / speedscope / folded / HTML 都是它的**换算** | Perfetto / `chrome://tracing` 原生可开；每行一事件，崩溃可截断容忍 |
| O2 | 观测是**运行时契约的一部分**（隐藏原语 `@vuna@obs@*`），不是工具链私有 hack | 与文本日志 `log!` 同策略：纯函数可调用（深部纯核心探针不需要把签名 effect 化，见 gh#140）、核心求值归约 no-op；编译器自带包装，应用经生态库使用 |
| O3 | **默认关闭**，显式打开（`VUNA_OBS=1..3` / `--obs` / `--obs-level N`） | 绝对性能读数必须来自关闭口径；关闭路径 = 一次整数比较 |
| O4 | 分级：`0` 关；`1` 阶段 span + 计数；`2` 逐定义 span；`3` 采样（CPU/内存） | 每级成本有上界，见 §6 |
| O5 | trace 是**普通文件**，绝不进对象库 / 缓存载荷 / 包产物 | 时间戳使产物非确定性；进缓存会污染命中 |
| O6 | 生成单元默认注入 `# <line> "<包相对路径>"`（定义级；可能失败的调用点再发一条表达式级），**唯一默认开启的产物变化** | 让 `gdb` / `perf` / 异常回栈原生产生 `.vuna` 位置；代价是产物文本变化（基线/快照/seed rotation） |
| O7 | `#line` 路径一律**包相对**且规范化 | 跨机器、跨目录逐字节可复现（绝对路径会破坏 determinism 与快照） |
| O8 | 文本日志走 `log!` + `VUNA_LOG`（`dbg!` 已删除），不再产出结构化日志事件 | 单一文本通道：级别阈值 + scope 过滤 + text/jsonl 两种输出；规范见 [logging.md](logging.md) |
| O9 | 采样覆盖**所有 domain**：每个 domain 一条样本环（按 `Domain.self_index` 注册到全局表，信号处理器不碰 `Domain.DLS`），`ITIMER_PROF` + `SIGPROF` 由内核投递到正在消耗 CPU 的 domain，`args.domain` 记录来源，停止时合并所有环 | 信号投递由内核调度，短窗口内不保证每个 domain 都命中；阻塞 I/O 的归因靠 span 墙钟，不靠采样 |
| O10 | 内存观测 = `Gc` 计数器差（便宜、确定）+ 可选的 `Gc.Memprof` 分配栈（level 3）+ 进程 RSS / 峰值 RSS（Linux `/proc/self/status` 的 `VmRSS` / `VmHWM`） | OCaml 5.5 的 `Unix` 没有 `getrusage`；非 Linux / procfs 读不到时写 `vuna.mark.mem.rss.unavailable`，不伪造读数 |
| O11 | CDP 只做 **Profiler 子集**，但传输就是 CDP 客户端要的那一套：HTTP/1.1 发现端点 + WebSocket（`vuna-http` + `Http.WebSocket`），vuna 侧自持 SHA-1/base64 | 为浏览器协议补的是通用库（中立包 + base 的纯算法），不是框架特判 |
| O12 | wasm / native 后端只提供**叶子原语**的 no-op 桩；`obsSpan` 应用 thunk 并返回结果，但不写计时事件 | 两个后端都不支持 trace 写入；thunk 语义与 OCaml 关闭路径一致，不能吞掉用户计算 |
| O13 | `--obs` 系旗标由**运行时读原始 argv**；跨进程只认 env（`VUNA_OBS`）；文本日志只认 `VUNA_LOG*` env，没有 argv 开关 | ambient 配置是既定取舍（DEC-log-ambient）；子进程由 `vuna-dev obs run` 负责设 env |
| O14 | 应用面库层放在生态包 `vuna-obs`（模块 `Obs`），**标准库不内置观测 API** | 标准库只留语言/运行时；运行时原语仍是契约，编译器用 `Vuna.Compiler.Base.CompilerObs` 自带包装，不依赖生态包 |

## 2. 开关与级别

| 开关 | 作用域 | 语义 |
| --- | --- | --- |
| `--obs` | 运行时 argv | 等同 `--obs-level 2` |
| `--obs-level N` / `--obs-level=N` | 运行时 argv | 显式级别 0..3（0 = 关，覆盖 env） |
| `VUNA_OBS=N` | env | 默认级别（缺省 0） |
| `VUNA_OBS_FILE` | env | 精确输出文件；**只适合单进程**（整棵进程树共用同一路径会互相截断），多进程用 `VUNA_OBS_DIR` |
| `VUNA_OBS_DIR` | env | 目录；缺省 `${TMPDIR:-/tmp}/vuna-obs`；文件名 `vuna-<pid>.jsonl` |
| `VUNA_OBS_INTERVAL` | env | 采样间隔 µs（缺省 1000） |
| `VUNA_OBS_SAMPLE` | env | 采样种类 `cpu` / `mem` / `both`（缺省 `cpu`）：运行时在 `sampleStart` 的 `mode` 为空串时读它；`vuna-dev obs run --sample` 把它写进子进程 env |
| `VUNA_OBS_PROC` | env | procfs 根（缺省 `/proc`）：RSS / 峰值的读取路径是 `${VUNA_OBS_PROC}/self/status`；指向不可读目录时按「不可用」降级 |

文本日志（`log!`）的开关是 `VUNA_LOG` / `VUNA_LOG_SCOPE` / `VUNA_LOG_FORMAT` /
`VUNA_LOG_FILE`，与上表**完全独立**，规范见 [logging.md](logging.md)。

级别含义与成本（关闭 = 一次整数比较 + 分支）：

| level | 打开什么 | 主要成本 |
| --- | --- | --- |
| 0 | 无 | 每次探针一次整数比较（无分配、无 I/O） |
| 1 | 阶段 span + 计数器 | 每 span 两次时钟读 + 一行 JSON |
| 2 | + 逐定义 span（文本日志独立，见 [logging.md](logging.md)） | 每定义两次时钟读（compiler 实测 12773 条 `vuna.def.elab`） |
| 3 | + 逐表达式节点 span（`vuna.elab.term.core`）+ 高频计数器 + CPU/内存采样 | 每表达式节点一次时钟读（compiler 实测 3.4×10^5 条）；采样 1%/默认 1 ms、每个 domain 一条固定 8192 槽 reservoir（全程均匀抽样） |

级差是**探针侧**的（`VUNA_OBS` 只被运行时读一次）：level 1 不发逐定义事件、level 1/2 不
启采样。步数计数（`vuna.counter.steps`）**尚未实现**，见 §10。
## 3. 事件模型（规范）

每行一个 JSON 对象（JSONL），第一个事件是元数据。字段契约由 `vuna-dev obs validate` 检查。

### 3.1 元数据事件（必为文件首行）

```json
{"ph":"M","name":"vuna.obs.schema","pid":123,"tid":0,"args":{"schema":"vuna-obs 1","version":"0.1.0","level":2,"exec":"/abs/bin/vuna","argv":["check","compiler"],"t0":1794624080641857}}
```

### 3.2 事件字段

| 字段 | 必填 | 约束 |
| --- | --- | --- |
| `ph` | 是 | `M` / `X` / `C` / `i` |
| `ts` | `X`/`C`/`i` | epoch 微秒（整数）；**同一 `pid`/`tid` 内单调不减**，唯一例外是**嵌套 span**（见下） |
| `dur` | `X` | 微秒；`ts + dur` 不得倒挂同一 `tid` 的后续 `ts`（允许重叠嵌套） |
| `pid` / `tid` | 是 | `pid` = `Unix.getpid`；`tid` = fiber id（无调度器时 0） |
| `name` | 是 | `vuna.*`，小写点分；见 §3.3 词汇表 |
| `cat` | 否 | `vuna.phase` / `vuna.def` / `vuna.cache` / `vuna.io` / `vuna.user` / `vuna.sample` |
| `args` | 否 | 扁平对象：`value`（计数器）、`stack`（采样，叶在前）、`domain`（采样来源 domain 下标）、`error`（span 异常）、`def`/`module`/`file`/`line`（逐定义定位） |

**嵌套 span 的写序**：`dtp_obs_span` 在**完成时**写出事件（内层 span 先落盘），因此
内层 `ts` 可以早于前一条事件。`validate` 的时序检查据此放行「落在上一条 span 的
`[ts, ts+dur]` 区间内」的事件，其余倒挂仍是 error。

`ph:"X"`（完整跨度）是唯一 span 形态：`dtp_obs_span` 用 `Fun.protect` 语义保证异常路径也写出
（带 `args.error`），异常原样重抛。**不用** `B`/`E` 配对——少一类不闭合故障。

### 3.3 事件名（固定词汇表）

**已插桩**（本仓库代码真的会产出这些名字）：

- `ph:"X"` 跨度：`vuna.elab`（整段精化的汇总跨度，不含 `vuna.codegen.check`）、
  `vuna.elab.collectsigs`（签名收集）、
  `vuna.elab.prepare` / `vuna.elab.deriving`
  （record 降级与 `deriving` 展开）、`vuna.elab.datas` / `vuna.elab.classes` /
  `vuna.elab.instheads` / `vuna.elab.sigs`（data / class / 实例头 / 签名四段）、
  `vuna.elab.defined`（定义齐备性检查）、`vuna.elab.bodies`
  （逐定义精化段，`vuna.elab` 的子区间）、`vuna.elab.instbodies`（实例体）、`vuna.elab.dictfix`
  （`resolveDictGoalsFix` 收敛）、`vuna.elab.rezonk` / `vuna.elab.extra`（收尾 zonk 与生成定义的
  纯变换）、`vuna.elab.tail`（`finishCore` 整段，含 `main.show` / `usage` / `vuna.term` 子跨度）、
  `vuna.elab.main.show`（`main` 展示函数合成）、`vuna.elab.usage`（用量检查）、
  `vuna.codegen.check`（程序级 codegen 检查：擦除 / axiom / 作用域 / OCaml 名字 /
  运行时契约 + 分组护栏与 List 桥接判据，不装配 IR；整包检查、接口复用路径与增量收尾
  `dtCheckScoped` 各一处）、`vuna.codegen.lower` / `.env` / `.prepare` / `.unit` /
  `.entry`（build 的整程序 lowering 子段）、`vuna.parse.lex`（一次全文词法）、`vuna.parse.syntax`（token 流
  → AST 的语法分析）、`vuna.parse.header`（模块头 + import 区的 header-only 解析；词法按
  预算早停、含翻倍重试）、`vuna.parse.cst`（无损 CST 组装，工具侧调用）、`vuna.cache.lookup` / `vuna.cache.write`
  （对象库读写；`obsSpanEff` 的 begin/end token 对）、`vuna.term`（终止性整段）、
  `vuna.term.sct`（每个走 SCT 兜底的 SCC 一次）；
  `vuna.resolve.macros` / `.reorder` / `.expand` / `.entry` / `.ns` / `.module` / `.warn`
  （名字解析：宏定义期处理 / fixity 重排 / 宏展开 / 入口声明 / 命名空间建表 / 逐模块名字解析 /
  未用 import 判定；逐模块四段同名按次聚合）与 `vuna.resolve.warn.names` / `.sources` /
  `.imports`（未用 import 判定内部的两次名字收集与逐 import 检查）；
- `ph:"X"` 后端优化链：`vuna.pass.ir.*` / `native.*` / `wasm.*`（IR 5 步、native 16 次
  执行与 wasm 5 步逐步计时；同名多轮用 `native.inline` / `native.inline.again` 区分）。名字与顺序的唯一
  真源是 `Vuna.Ir.PassTable.allPassNames`；`Vuna.Dev.Obs.Types.vunaEventVocabulary` 把
  `passEventName` 并进词汇表，表外 `vuna.pass.*` 会被 `vuna-dev obs validate` 拒绝；
- `ph:"X"` + `args.def`（level ≥ 2）：`vuna.def.elab`（逐定义）；
- `ph:"X"` + `args.def`（level ≥ 3）：`vuna.elab.term.core`（逐表达式节点，`args.def` 是
  形态名 `EVar` / `EApp` / …）；一次 check 是 3.4×10^5 级，放 level 2 会把 trace 撑大一个量级；
- `ph:"i"` 阶段标记（`Eff` 边界，零宽度）：`vuna.load`、`vuna.resolve`、`vuna.iface.compute`、
  `vuna.iface.dep-build`、`vuna.iface.write`、`vuna.codegen.split`；
- `ph:"C"` 计数：`vuna.counter.cache.hit`（接口对象 / 地址表 / check 结果命中）、
  `vuna.counter.cache.miss`（未命中）、`vuna.counter.cache.write`（check 结果落盘）；
  精化规模：`vuna.counter.meta.solve`（元变量求解）、`vuna.counter.meta.zonk`（`zonkTerm`）；
  高频三项 `vuna.counter.core.conv`（conv 调用）、`vuna.counter.conv.mismatch`（conv 失配）、
  `vuna.counter.core.reduce`（`eval` 调用）**只在 level ≥ 3 发**：一次 check 是
  1.6×10^6（`eval`）/ 2×10^5（`conv`）级，放 level 2 会把 trace 撑大一个量级；
  同一档位还有 `vuna.counter.core.delta`（delta 展开次数），用于把分配归因到
  「重算次数」而不是「表示重复」；
  终止性 / SCT 规模：`vuna.counter.term.scc_size`、`vuna.counter.term.sites`、
  `vuna.counter.term.graphs`、`vuna.counter.term.graphs_final`、
  `vuna.counter.term.closure_rounds`；
  增量装配 / 干净模块判定：`vuna.elab.incr.{clean,dirty,decls}`、
  `vuna.tool.clean.{cands,read,kept}` 与 `vuna.tool.clean.reject.{self,fresh,cached,missingdep,deps}`
  （每请求「预置了几个干净模块、要精化几个模块/多少条 decl、哪些模块为什么被拒」）；
  LSP 会话：`vuna.lsp.session.{clean,ownNeeded}`；
- `ph:"i"` 工具路径标记：`vuna.tool.ifaces.{lookup,ready,missing,disabled}` 与
  `vuna.tool.iface.miss.<模块名>`（前缀放行，带模块名的接口失配归因）、
  `vuna.lsp.goals.{incremental,local,full,fallback}`、`vuna.lsp.session.{unavailable,skipped}`；
- `vuna.mark.*` / `vuna.sample.cpu` / `vuna.sample.mem` / `vuna.obs.schema`。

**保留名**（在词汇表里、`vuna-dev obs validate` 认，但**尚无插桩点**）：`vuna.parse`（伞名：
前端整体阶段，实际耗时由三个子跨度承担）、`vuna.codegen.unit`、
`vuna.check`、`vuna.build`、`vuna.link`、`vuna.def.lower`、`vuna.def.text`、
`vuna.counter.core.force` / `vuna.counter.alloc.words` /
`vuna.counter.heap.words` / `vuna.counter.steps`。加插桩时**不要**改名（工具/看板按名字聚合）。

- 档次读数（在 `ph:"X"` 的 `args` 上，**不是**独立 count 事件）：`args.allocWords`
  （整数，span 期间的分配字数增量）；`validate` 只校验它是整数，
  不对 `vuna.counter.alloc.words` 做存在性断言（该名字已从词汇表移除）；
  该值是 `Gc.allocated_bytes ()` 的差值（精确到 words）；不要改用
  `minor_words + major_words` 求差——`minor_words` 只在 minor GC 边界推进
  （minor heap 16M words ⇒ 量化到 134 MB/格，短 span 恒为 0）；
  峰值内存不用 span 字段表达（进程高水位不是区间增量）：它作为进程级计数
  `vuna.counter.mem.peak_rss_bytes` 在 `sampleStop` / 退出时写出；
- 采样（`ph:"i"`，`args.stack` + `args.domain`）：`vuna.sample.cpu`、`vuna.sample.mem`；每个 domain 一条样本环，
  停止时合并为同一份 trace，`args.domain` 是 `Domain.self_index`（终止后下标可被复用）；停止时各发一条
  `ph:"C"` `vuna.counter.sample.cpu` / `.mem`，`args.value` 是**所有 domain 合计**的 reservoir 之前样本数
  （每个 domain 各自保留 8192 槽的均匀抽样）；
- 进程内存（`ph:"C"`）：`vuna.counter.mem.rss_bytes` / `vuna.counter.mem.peak_rss_bytes`，`args.value`
  是字节数；在 `sampleStop` 读一次；若进程已有事件（trace 已启动）但没走过 `sampleStop`，退出时再读一次。
  读不到（非 Linux / `VUNA_OBS_PROC` 指向的路径没有 `self/status`）时发 `ph:"i"` `vuna.mark.mem.rss.unavailable`，
  不写零值；
- 标记（`ph:"i"`）：用户/编译器自定义名字（`vuna.mark.*` 前缀可选）。

用户程序的事件名不加 `vuna.` 前缀限制：写 `app.render` 之类即可（`validate` 只查 `vuna.*`
事件的词汇表）。

## 4. 语言层 API

### 4.1 隐藏原语（`Base.Intrinsics` / `Ir.RuntimeContract` / `Target.Ocaml.RuntimeSym` 三处对齐）

| 名字 | 签名 | 语义（OCaml 运行时） |
| --- | --- | --- |
| `@vuna@log@on` | `Int -> String -> Bool` | 文本日志门控：级别 ≤ `VUNA_LOG` 阈值且 scope 通过 `VUNA_LOG_SCOPE` |
| `@vuna@log@emit` | `Int -> String -> String -> Int` | `(level, scope, text)`：写一行 text/jsonl，返回 `0` |
| `@vuna@obs@level` | `Int -> Int` | 当前级别 0..3（哑 `Int` 实参，避免「纯值读进程配置」形态） |
| `@vuna@obs@span` | `String -> String -> (Int -> a) -> a` | 名字 + 分类的高阶跨度；关闭时直接 `f 0` |
| `@vuna@obs@spanBegin` | `String -> String -> Int` | 开始一个 `Eff` 跨度，返回 token（关闭时 0） |
| `@vuna@obs@spanEnd` | `Int -> Int` | 按 token 结束 `Eff` 跨度并写事件 |
| `@vuna@obs@counter` | `String -> Int -> Int` | 计数器事件（`args.value`） |
| `@vuna@obs@mark` | `String -> Int` | 瞬时标记（`ph:"i"`） |
| `@vuna@obs@sampleStart` | `String -> Int -> Int` | `"cpu"`/`"mem"`/`"both"` + 间隔 µs；每个 domain 一条样本环 |
| `@vuna@obs@sampleStop` | `Int -> Int` | 停止采样、合并所有 domain 的样本、读 RSS/峰值并 flush |

核心求值（`Core.Eval`）把 `level`/`counter`/`mark`/`sampleStart`/`sampleStop` 归约成
`VInt 0`，`span` 归约成「把 thunk 应用到 0」，`log@on` 归约成 `VBool False`、`log@emit`
归约成 `VInt 0`——核心求值永远静默（文本日志同样不输出）。wasm/native 后端：叶子原语为
no-op（`log@on` 恒 `False`、`log@emit` 恒 `0`），`span` / `spanLab` 应用 thunk 后返回结果，
不写事件（O12）。隐藏原语的源码级放行按包归属（第一方包清单），不看模块名前缀。

### 4.2 库层 `Obs`（生态包 `vuna-obs`）

应用包在 `[dependencies]` 显式加入 `vuna-obs` 后使用：

```text
obsLevel      : Int -> Int
obsOn         : Int -> Bool
obsSpan       : String -> String -> (Int -> a) -> a
obsSpanP      : String -> (Int -> a) -> a          -- cat = "vuna.user"
obsCounter    : String -> Int -> Int
obsMark       : String -> Int
obsSpanBegin  : String -> String -> Int
obsSpanEnd    : Int -> Int
obsSpanEff    : String -> String -> Eff r a -> Eff r a
obsSampleStart : String -> Int -> Int
obsSampleStop  : Int -> Int
obsSample     : String -> Int -> (Int -> a) -> a
```

叶子原语是无 `Eff` 的薄包装；`obsSpanEff` 只组合已有 `Eff` 动作（begin/end token +
`finally`），没有 `runPure`，满足隐藏效果守卫。`Base.Log` 的 `dbgShow` 走
`log! "debug"`（文本日志，见 [logging.md](logging.md)）。

### 4.3 内置宏（无需 import）

| 宏 | 展开 | 用途 |
| --- | --- | --- |
| `log! "level" msg` | `if @vuna@log@on level scope then @vuna@log@emit level scope msg else 0` | 文本日志（关闭时 `msg` 不求值）；规范见 [logging.md](logging.md) |
| `mark! name` | `@vuna@obs@mark name` | 一个瞬时标记事件（`ph:"i"`） |

## 5. `#line` 注入与 DWARF

- `Target.Ocaml.Term.genGroup` 在每个 `let` / `let rec` 绑定、每个 `and` 绑定、每个单定义 `let`
  前写一行 `# <起始行> "<包相对路径>"`（定义级回退位置）。
- **可能失败的调用点**再发一条表达式级 `#line`：Lowering 把内建（`/`、`mod`、数组
  get/set/insert/remove、`fail`/`assert`/`todo`、`prim_marrGet/Set`）
  的应用包成透明的 `IrRtApp @ir@at [文件, 行, 列, 表达式]`，OCaml 后端渲染成
  `(\n# <表达式行> "<包相对路径>"\n try <表达式> with dt_at_exn -> dt_at_reraise "<路径>:<行>:<列>" dt_at_exn)`。
  `#line` 负责 DWARF / 回栈的行，`dt_at_reraise` 的字符串载荷负责精确行列。除法按实参细化：
  除数是非零整数字面量时不会失败，调用点不包（`Ir.RuntimeContract.irRtAppMayRaise`）。
- 路径由 `Driver.SplitGen.splitLocPath roots contextDir` 归一（与 `dt_def_locs` 位置表同一函数），
  因此产物**只含包相对路径**（O7）。整程序 dump（`noQual`、单单元）归一为恒等。
- 效果：`ocamlopt -g` 的 `.debug_line` 指向 `.vuna`（`gdb` / `perf` 原生可用）；
  `dt_report_exn` 先打印 `dt_at_reraise` 的精确位置，再按回栈帧打印 `dt_def_locs` / slot 位置。
  `dt_def_locs` 位置表**保留**（无 DWARF 的裁剪产物仍需可读上报）。
- 边界（写进 [debugging.md](debugging.md)）：`#line` 仍是「文件 + 行」粒度（列只在
  `dt_at_reraise` 载荷里）；只覆盖上面列出的可能失败内建，用户函数**调用点**没有标注
  （调用帧仍是定义级 / 调用的 slot 行）。`ocamlopt` 内联仍可能把帧归到调用者（gh#82）。
  非 OCaml 后端在入口用 `Ir.Synthetic.stripRtLocsProgram` 剥掉标注，产物与语义不变。
- `OUTDIR/vuna-symbols.json`：由 **`vuna-dev obs symbols [--out FILE] [OUTDIR]`** 从 split 产物
  的 `.ml` **纯文本抽取**生成（不需要 DWARF、不需要编译）：
  `{schema:"vuna-symbols 1","defs":[{"ocaml","unit","file","line"}]}`，给无 DWARF 场景做
  符号映射（`perf script` 后处理 / 外部采样器）。`compile` / `pack` 本身**不写**这个文件
  （产物目录里的 `.ml` 是唯一输入；抽取规则见 §7 `symbols`）。

## 6. 成本纪律

- 关闭路径：`dtp_obs_level` 在模块初始化时读入（多 domain 下不并发 `Lazy.force`——OCaml 的
  lazy 不是线程安全的）；`dtp_obs_span` 关闭时只 `f 0`；`counter/mark` 关闭时直接 `0`。
  都不分配、不读时钟、不碰文件。文本日志的关闭路径另算（一次整数比较，阈值在模块初始化时
  读入，见 [logging.md](logging.md) §5），不进 trace。
- 打开时事件走 `Buffer`（256 事件或 `sampleStop` / `at_exit` flush），写失败只警告一次并降级
  丢事件（**不中止程序**、不改退出码）。
- 采样：`SIGPROF` handler 只 `Printexc.get_callstack 32`，memprof 分配回调只存
  `callstack`；两边按 domain 各用一个固定的 8192 槽 reservoir（Algorithm R：前 8192 个直接落槽，
  之后按 `seen` 均匀替换），随机状态也在 domain 内，停止时批量序列化。handler 里不做 I/O、
  不做格式化，回调里不分配。trace 体积因此有上限，且样本覆盖整段运行而不是只有开头；抽样前
  总数（所有 domain 合计）见 `vuna.counter.sample.{cpu,mem}`。
- 进程内存：只在 `sampleStop` / `at_exit`（trace 已启动时）读一次 `${VUNA_OBS_PROC:-/proc}/self/status`，
  不进探针热路径；读不到时不写读数、只写一条 `vuna.mark.mem.rss.unavailable`。
- **关闭路径的实测口径**是 `checks/vuna-obs-overhead.sh`：`VUNA_OBS=0` 与不设观测的产物
  逐字节一致 + 关闭时不写 trace + 生成运行时的入口都以关闭快速路径开头。**不设墙钟阈值**
  （绝对性能不可跨机器比）。
- level 2 的真实成本：`check packages/compiler` 10933 条 `vuna.def.elab`、trace 约 2.1 MB
  （`docs/reference/performance.md` §2 的读数纪律：绝对读数用两者都关的口径）。
- **绝对读数只用 `VUNA_OBS=0`**（文本日志用 `VUNA_LOG=off`）；obs 只用于归因与相对比较
  （同 [performance.md](performance.md) §2 纪律）。

## 6.1 工具链自采样

`vuna` 自己就是被观测程序：结构化 span 走 `VUNA_OBS`，CPU/内存采样由各入口（`packages/cli`、
`toolchain`、`dev`、`compiler`、`target-native`、`target-wasm` 的 `app/Main.vuna`）在
`VUNA_OBS_SAMPLE` 非空时调用 `obsSampleStart` / `obsSampleStop`（普通 `VUNA_OBS=1`
不启动定时器）。所以可以直接 profile 工具链，包括 `vuna check/build` 拆出去的
`vuna-compiler` 与后端插件子进程。`dev obs run --out` 会把整棵进程树的
`vuna-<pid>.jsonl` 合并成一份，不会只剩最后一个 flush 的进程。

下面的命令固定用 `./result/bin/vuna`（同一个二进制反复采样，避免 `nix run` 的每次求值
开销影响读数）；先 `nix build .#vuna --out-link result`——`result` 是共享 out-link，可能指向
旧二进制或别的产物（例如 `vuna-wasm-browser`）：

```console
d=$(mktemp -d); VUNA_PKG_STATE="$d/store" nix run .#vuna-dev -- obs run --level 1 --sample cpu \
  --interval 500 --out "$d/tool.jsonl" -- ./result/bin/vuna check packages/compiler
nix run .#vuna-dev -- obs convert --to cpuprofile --out "$d/tool.cpuprofile" "$d/tool.jsonl"
```

采样事件的 `args.stack` 以信号处理帧 `dtp_obs_cpu_tick` 开头，取第二帧起才是用户栈；
`args.domain` 是样本所属 domain。每个 domain 最多保留 8192 条采样，但它是**全程均匀抽样**
（reservoir），不是只覆盖开头一段；抽样前的总数（所有 domain 合计）看同一进程的
`vuna.counter.sample.{cpu,mem}`，热点计数是保留样本的计数（相对排名有效，绝对规模按总数/8192 外推）。

## 7. 工具链 `vuna-dev obs`

```console
vuna-dev obs run [--level N] [--sample cpu|mem|both] [--interval US] [--out FILE] [--] <cmd...>
vuna-dev obs summarize [--json] [--baseline FILE] [--threshold PCT] [TRACE...]
vuna-dev obs convert --to cpuprofile|speedscope|folded|jsonl [--out PATH] TRACE
vuna-dev obs render --out FILE TRACE
vuna-dev obs merge [--out FILE] TRACE...
vuna-dev obs validate TRACE
vuna-dev obs symbols [--out FILE] [OUTDIR]
vuna-dev obs serve --cdp ADDR [--allow-slow] [TRACE...]
```

- `run`：经 `processRunIn`（`Base.Effect.Process.RunIn`，handler 内部是 `@vuna@prim_eff_runIn`）
  跑子命令，退出码原样返回；结束后打印 trace 路径。
  **env 注入用「`env` 前置命令」**（`["env", "VUNA_OBS=…", …]` ++ 用户 argv，与
  `Test.Run.withEnv` 同一范式）：本仓库没有设置环境变量的原语（`@vuna@host@*` 只有
  `getenv`），所以 `run` 不改自己的进程环境，只让子进程继承 `env` 设的那一组。规则：
  - `--level N`（缺省 **2**，`run` 的默认语义就是 level 2；`--level 0` 是关闭口径对照）
    → `VUNA_OBS`；`--sample cpu|mem|both` → `VUNA_OBS_SAMPLE`；`--interval US` →
    `VUNA_OBS_INTERVAL`；
  - `--out FILE` → 本次运行的**最终** trace（相对路径按调用方 cwd 绝对化，父目录先建）：
    子进程统一拿到本次运行专属的 `VUNA_OBS_DIR`，跑完后把其中的 `vuna-*.jsonl` 合并成
    一份写到 FILE（只有一份时逐字节拷贝；合并失败打印 `error:` 与分文件路径，退出码仍是
    子命令的）。没有 `--out` 时保留该目录并逐行列出 `vuna-*.jsonl`；
  - 用户命令在 `--` 之后原样透传（不注入 argv、不拼 shell 片段）；`--obs` / `--obs-level`
    是运行时 argv，由子命令自己读，`run` 不代设。
  - **本批限制**：子进程没产出 trace（level 0、或它不读 `VUNA_OBS*`）不算错误——打印
    `no trace file produced` 并仍返回子命令退出码；除 `--out` 的合并外，`run` 不做 trace
    后处理（不自动 validate / summarize），需要时组合子命令。
- `summarize`：span 树折叠 → 自用/总用时、计数表、采样热点；`--json` 机器可读；`--baseline`
  与旧 trace 做差值（回归判定）；`--threshold` 超差退出 1。**折叠简化规则**（规范未规定树
  算法，这里定死一条，实现在 `Vuna.Dev.Obs.Summarize`）：
  - 只折叠 `ph:"X"`；按 `pid`/`tid` 分组、组内按 `ts` 稳定排序；新 span 完全落在栈顶
    `[ts, ts+dur]` 内 = 子 span，否则逐层弹出到包含它的那层；
  - `args.parent`（可选）优先于时间包含：先按名字在栈里找父；
  - `self = dur − 直接子 dur 之和`；按 `name` 聚合 `count` / `total` / `self`；
  - 数字**一律整数微秒**（不引入 Float，跨机器逐字节可比）；`wallUs` = 最晚结束 − 最早开始；
  - 采样热点按叶子帧 `name@file:line` 聚合，每个种类 top 20（count 降序、帧名升序）；
  count 是保留样本数（全程均匀抽样），规模看同一进程的 `vuna.counter.sample.*`；
  - `%self` 整数百分比；`--threshold` 只比较阶段 `total`（含子）的差值百分比。
- `validate`：schema 版本、元数据首行、`ts` 同一 `pid`/`tid` 单调不减、`X` 的 `dur` 非负、
  `C` 的 `args.value` 是整数、采样有 `args.stack`（字符串数组）、
  `vuna.*` 名字在词汇表内（`vuna.mark.*` 前缀放行，非 `vuna.` 前缀一律放行）。
  截断容错：**中间行** JSON 坏 = error（文件被外部改坏不静默跳过）；**末行**半个 JSON 行 =
  先按括号平衡补全闭括号（补全成功仍 warning），失败则丢弃该行 + warning，绝不升级为 error。
- `convert`：`--to` 必填，缺/未知格式 = 退出码 2；`--out PATH` 省略时内容打到 **stdout**
  （可 `>` 重定向），给了 `--out` 则静默（只打印 `wrote <path>`）。**转换产物确定性**：
  固定键序、无时间戳、无绝对路径（元数据 `exec` 不进产物）⇒ 同一输入两次转换逐字节一致。
  采样来源只有 `vuna.sample.cpu`（`vuna.sample.mem` 是分配栈，语义与 CPU 时间轴不同，
  **不进任何换算产物**；`jsonl` 是自反格式，保留全部事件）。CPU 采样为空 = **退出码 1 +
  `no cpu samples` 消息**（不产出「成功但空」的文件）。帧字符串统一是运行时写的
  `Name@file:line`（第一个 `@` 前是函数名，其后按**最后一个** `:` 拆文件与行号；拆不出 =
  `url:""`、行号 −1）。四种格式（实现：`Vuna.Dev.Obs.Convert` + `Vuna.Dev.Obs.Flame`）：
  - `cpuprofile`（CDP/V8 `.cpuprofile`）：`nodes` + `startTime`/`endTime`（首/末采样 `ts`，
    整数微秒）+ `samples`（每条采样的**叶**节点 id）+ `timeDeltas`（相邻采样差、首个相对
    `startTime`，故 `timeDeltas[0] = 0`）。节点 1 = `(root)`，其余按去重帧
    `{functionName, scriptId:"0", url, lineNumber, columnNumber:-1}` 首次出现顺序编号，
    `children` 是**父链**（每条采样栈叶在前，按 root-first 插入）；`lineNumber` 是 CDP 的
    0-based（`.vuna` 行号 − 1）；
  - `speedscope`：`$schema` = speedscope 官方 schema URL，`shared.frames` 按首次出现去重，
    `profiles[0]` 是 `evented`（`unit:"microseconds"`、`startValue`/`endValue` = 首/末采样
    `ts`），`events` 是 O(采样数)：每个采样一条「进入叶帧」的 `O` 事件（不补 `C`，
    speedscope 对 evented profile 末尾自动收尾）；
  - `folded`（火焰图）：`frameA;frameB;leaf<TAB>count`，栈**根在前**（与采样事件的叶在前相反），
    同名栈合并计数、按栈名字典序排序；只含 CPU 采样；
  - `jsonl`：按文件顺序用 `Types.renderEventLine` 重写全部事件（键序固定），给 merge / 裁剪用。
- `render`：单文件 HTML。**`--out` 强制**（HTML 体积大，省略时退出码 2 + 用法），写完打印
  `wrote <path>`。约定（沿 `Vuna.Toolchain.Doc.Html`）：
  - 数据只内嵌一次：`<script type="application/json" id="vuna-obs-data">`，内容是
    `renderJson` 的单行 JSON，`<` 经 `scriptSafe` 转成 `\u003c`（不会提前闭合 script）；
    页面其余文本先 HTML 转义；
  - **无外链**（产物里不出现任何 URL；`grep -c 'https\?://'` = 0）、**无时间戳/随机数** ⇒
    同一输入两次渲染逐字节一致；
  - 三个视图（纯内联 CSS/JS、无依赖）：① 瀑布（`spans` 按 `pid`/`tid` 分组、组内 `ts` 升序，
    `depth` 是嵌套深度，按 `ts/dur` 画横条）；② 火焰图（`flame` 是 folded 等价的根在前
    折叠栈，宽度 = 命中次数）；③ 计数器与采样热点表（`counters` 的 count/sum/last，
    `samples.cpu` / `samples.mem` 按叶子帧计数）；
  - 内嵌数据**不放** `exec`（主机绝对路径）与 `t0`（epoch 值）：页面是视图，保留绝对路径
    会把可复现产物变成绑定某台机器的产物；`argv` / `level` 保留。
- `merge`：多 trace（workspace 成员 / 每进程一份）合并成一份**能通过 `validate` 的 JSONL**。
  实现：`Vuna.Dev.Obs.Merge`。规则（本批定死）：
  - 输入按每份 trace 的 **`t0`** 稳定升序（元数据 `args.t0`；缺失取首个带 `ts` 的事件；
    再缺 = 0；`t0` 相同保持命令行顺序）；
  - 输出首行 = t0 最小的那份的元数据（**逐字保留**，schema 不变）；紧随其后是每份 trace 一条
    **成员行**：`ph:"i"`、`ts:0`、`name:"vuna.mark.merge-member"`、
    `args:{member, t0, pid, level, argv}`。成员行**不能是 `M`**（`validate` 只允许元数据出现在
    首行），`vuna.mark.*` 前缀是词汇表显式放行的；`ts:0` 让它们不干扰时序检查；
  - 事件按 **trace 分组**输出（组内保持文件顺序），组间按 t0 升序：跨机器/跨进程的 `ts`
    基准不可比，逐事件混排会造出假时间轴，分组保留「哪段属于哪个进程」；
  - `pid` **保留原值**（不重编号）；`member` = 元数据 `exec` 的 basename（缺 `exec` 用 pid），
    非首份 trace 的每个事件加 `args.member`（同一值），pid 撞车（不同机器同 pid）也能区分；
  - `--out` 省略 → stdout；输出无时间戳、键序固定 ⇒ 同一组输入两次 merge 逐字节一致。
- `symbols`：从 `OUTDIR`（缺省 `.output`，即 `vuna pack` 默认产物目录；或 `--out DIR` 给的
  目录）的 split 产物 `.ml` **纯文本抽取**符号表，不依赖 DWARF、不需要编译。实现：
  `Vuna.Dev.Obs.Symbols`。抽取规则：
  - 只认**行首**的 `# <line> "<file>"` 指令，且只认**紧接其后**的第一条绑定行（中间隔了
    别的行就作废）；`type t_*` 数据声明组没有指令，不进符号表；
  - 绑定行取首个标识符：`let v_x =` / `let rec v_x =` / `and v_x =` / `external v_x :`；
  - `unit` 取自产物 `build.sh` 的单元表（源路径 → 单元名；例如 `Base/Data/List.ml` →
    `B_dData_dList`），缺失时回退到文件名去扩展名（`Main.ml` → `Main`）；`ocaml` 是产物里的
    原始（mangling）绑定名（正是 `perf`/`gdb` 看到的名字），`file`/`line` 直接来自指令
    （包相对路径 + 1-based）；
  - 输出 `{"schema":"vuna-symbols 1","defs":[...]}`，按 `ocaml` 升序（同名再按
    `unit`/`file`/`line`）⇒ 两次运行逐字节一致；`--out` 省略 → stdout。
- `serve --cdp`：**CDP Profiler 子集的离线 server**。实现：`Vuna.Dev.Obs.Serve`。
  - **传输就是 CDP 客户端要的那一套**：HTTP/1.1 上先应答发现端点 `/json/version` /
    `/json/list`，再用 **WebSocket**（`Http.WebSocket` 的握手与帧）承载 JSON-RPC；
    编解码与连接循环来自中立库 `vuna-http`（[http.md](http.md)）。`ADDR` 只接受
    `tcp:127.0.0.1:PORT`（loopback，`PORT=0` 用临时端口 + 就绪行回填实际端口）或
    `unix:PATH`（关闭监听句柄时按 inode 删掉自己绑的 socket 文件）；规则与 `vuna repl serve --listen` 同一套
    （能连上端点 = 能驱动这个进程）。串行 accept（最多 8 个连接，连接间空闲 250ms 即退出）；
    发现端点应答后关闭连接，客户端为新请求重连。
  - **离线性（必须诚实）**：数据源是命令行给的 `TRACE...`（`vuna-obs 1` JSONL，启动时一次
    读入），**不是**附加到运行中的进程做 live sampling（那需要 ptrace / 共享内存，本仓库没有）。
    `Profiler.start` 只记一个 `startTimestamp`（进程内记账，不进响应体）；`Profiler.stop`
    把整份 trace 的 `vuna.sample.cpu` 换算成 CDP Profile 回给客户端——与
    `vuna-dev obs convert --to cpuprofile` 是**同一个构造点**（`Vuna.Dev.Obs.Convert.cpuProfileOf`），
    因此两者产物逐字节等价（确定性见下）。多份 trace 的采样按命令行顺序拼接；跨机器的
    `ts` 基准不可比（先 `merge` 再 serve，或分别起 serve）。
  - **方法表**（其余一律 JSON-RPC `-32601`；`Runtime.evaluate` / `Debugger` 等不在本期范围）：

    | 方法 | 响应 |
    | --- | --- |
    | `Profiler.enable` / `Profiler.disable` | `{}`（无状态；`disable` 顺带清 start 标记） |
    | `Profiler.start` | `{}`（记 `startTimestamp`；只记账） |
    | `Profiler.stop` | `{"profile": <cpuprofile 对象>}`（`nodes` / `startTime` / `endTime` / `samples` / `timeDeltas`，schema 同 §7 `convert`） |
    | `Profiler.setSamplingInterval` | `{}`（接受 `params.interval` 并**忽略**：离线换算用 trace 里已有的采样间隔，服务端不重采样） |
    | `Runtime.getIsolateId` | `{"id":"vuna-<pid>"}`，`<pid>` = trace 元数据的 `pid`（被剖析的进程；无 trace = 0） |

  - **错误分层**：未知方法 = `-32601`；坏帧 = `-32700`（stderr 一行诊断，客户端不会空等）；
    内容性失败（没 start 就 stop、trace 里没有 CPU 采样）= **`-32000`**（JSON-RPC 保留的
    server-error 区间）+ stderr 诊断。
  - **单连接、串行**（同 REPL server）：listen → stdout 一行 `listening <ADDR>` → accept **一个**
    连接 → 逐帧分发到客户端断开 / 传输层致命错误 → 关连接、关监听、清 unix socket → 退出。
    **不做并发连接**（要并发就起多个进程；桥按「每个 WS 连接一个 serve」组织）。
  - **退出码规则**（与 §7 其它子命令同一套分层，`serve` 的具体化）：

    | 退出码 | 含义 | 例子 |
    | --- | --- | --- |
    | 0 | 正常结束 | 客户端断开，且会话内没有内容性失败 |
    | 1 | **内容性失败**（与 `convert` 的「无 cpu 采样 = 1」同一口径） | 会话里 `Profiler.stop` 回过 `-32000`（trace 没有 CPU 采样 / 没 start 就 stop） |
    | 2 | 用法、参数、输入前提 | 未知/重复/缺值 flag；`--cdp` 缺失或 ADDR 格式错；TRACE 不存在 / 是目录 / 读不了 / 结构坏 / 空 trace；传输层致命错误（超大帧、fuel 耗尽） |

  - `--allow-slow` **接受但无效果**（当前没有墙钟阈值；离线换算一份 trace 的耗时由输入大小
    决定）。保留它只为固定命令行形状，文档明说它目前什么都不做。
  - **确定性**：同一 trace 两次 `Profiler.stop` 的 `profile` JSON **逐字节一致**（与
    `convert --to cpuprofile` 同一构造点；`startTime`/`endTime` 来自 trace 采样，不含墙钟）。
    与 `--out` 无关（serve 不写文件，profile 只出现在 JSON-RPC 响应里）。
  - **怎么从 Chrome 用**（可复现步骤，需要 Node 只用于 `ws-client.mjs` 这一层的验证；
    真浏览器不需要 Node）。下面的 `./result/bin/vuna` 需先
    `nix build .#vuna --out-link result`（`result` 是共享 out-link，可能指向旧二进制或别的产物）：

    ```sh
    # 1) 先产一份带 CPU 采样的 trace（level 3 + cpu 采样）；`obs run` 会打印 trace 路径
    nix run .#vuna-dev -- obs run --level 3 --sample cpu -- out/bin/myprog
    #    （或者自己跑程序：VUNA_OBS=3 VUNA_OBS_DIR=/tmp/vt out/bin/myprog → /tmp/vt/vuna-<pid>.jsonl）
    # 2) 起 serve（自身就是 CDP HTTP + WS 端点；trace 是数据源，可给多份）
    nix run .#vuna-dev -- obs serve --cdp tcp:127.0.0.1:9229 /tmp/vt/vuna-<pid>.jsonl
    # 3) 查询端点 / 接 DevTools
    curl -s http://127.0.0.1:9229/json/version
    curl -s http://127.0.0.1:9229/json/list
    #    把 webSocketDebuggerUrl 喂给 devtools frontend，或在 chrome://inspect 里
    #    Configure → 127.0.0.1:9229；Profiler 面板的 Start/Stop 即 start/stop。
    ```

    e2e 客户端 `packages/cli/test/corpus/obs-cdp/ws-client.mjs` 独立算 `Sec-WebSocket-Accept` 并校验。
    该脚本**不进** `checks` 门禁（需要 Node + 端口，沙箱不保证）。

## 8. 外部生态

| 生态 | 接入 | 状态 |
| --- | --- | --- |
| Chrome / Perfetto | `vuna-dev obs run` 产出的 JSONL 直接拖入 | 规范格式 |
| Chrome DevTools | 直接连 `vuna-dev obs serve --cdp tcp:127.0.0.1:<PORT>`：serve 自己答 `/json/version`、`/json/list` 与 `/devtools/page/<id>` 的 WS 握手/帧（`vuna-http` 的 HTTP 编解码 + `Http.WebSocket`，SHA-1/base64 在 `Base.Data.*`） | 已实现（CDP Profiler 子集：`enable/start/stop/setSamplingInterval` + `Runtime.getIsolateId`；**离线**，profile 来自已有 trace） |
| `.cpuprofile` | `vuna-dev obs convert --to cpuprofile` → 拖进 Chrome DevTools / Perfetto 的 CPU Profile 视图 | 已实现（`nodes` 父链 + `samples`/`timeDeltas`，只吃 `vuna.sample.cpu`） |
| speedscope | `vuna-dev obs convert --to speedscope` → <https://www.speedscope.app> 打开 | 已实现（evented profile，`unit:microseconds`） |
| 火焰图 | `--to folded` + `flamegraph.pl`（nixpkgs `FlameGraph`） | 已实现（根在前、同名栈合并、按栈名排序） |
| 单文件 HTML 报告 | `vuna-dev obs render --out report.html` | 已实现（内嵌 JSON + 内联 CSS/JS，无外链、可复现） |
| 多进程 / workspace 合并 | `vuna-dev obs merge [--out FILE] TRACE...` | 已实现（按 `t0` 分组 + `vuna.mark.merge-member` 成员行） |
| Linux perf | `#line` → `.debug_line` 直接指向 `.vuna`；`vuna-symbols.json`（由 `vuna-dev obs symbols` 生成）兜底 | 手动，见 `nix/tools/obs.sh` |
| gdb | `#line` + `-g`：`list` / `bt` 给出 `.vuna` 行 | 手动 |
| OCaml `Runtime_events` | **不接**：GC/调度器事件与 vuna span 时间基准不同，先只做 `Gc` 计数器 | 非目标 |

格式边界（本批实现定死的取舍，改实现时同步改这里）：

- **只换算 CPU 采样**：`vuna.sample.mem` 是 `Gc.Memprof` 的分配栈，语义上不是时间轴，
  混进 `.cpuprofile` / speedscope / folded 会把「分配量」与「CPU 时间」加在一起；要看内存
  分配用 `summarize` 的 `samples.mem` 热点表（`render` 的采样表也列它）。
- **`Name@file:line` 的拆法**：`Printexc.Slot.name` 与 `.location` 由运行时拼成
  `<name>@<file>:<line>`；CDP 的 `url` 是文件、`lineNumber` 是 **0-based**（vuna 侧 1-based，
  减 1）。拆不出来（无 `@` / 无 `:` / 行号非数字）⇒ `url:""`、`lineNumber:-1`。
- **`folded` 的行序**是栈名字典序（不是计数序），这是确定性要求；火焰图渲染器自己会按宽度
  排布，不依赖输入行序。
- **`merge` 不做逐事件混排**（上面 §7 已说明）：不同机器的 `ts` 基准不可比；合并产物是
  「合法 trace + 分组边界」，跨机器比较请分别 `summarize --json` 再比。
- **`symbols` 不读 DWARF、不跑 `pack --no-compile` 的编译步骤**：直接扫产物目录里的 `.ml`
  （跳过构建 scratch `.vuna-build/`），因此对任何能产出 split `.ml` 的目录都适用（含未知的旧产物）。
- **`serve --cdp` 的 profile 与 `convert --to cpuprofile` 逐字节等价**：两者都走
  `Vuna.Dev.Obs.Convert.cpuProfileOf`（一个构造点，不写第二套）。`startTime`/`endTime` 来自
  trace 采样的 `ts`（不含墙钟），因此同一 trace 两次 stop 的响应体逐字节一致。
- **`serve` 不做 live sampling**：CDP 客户端发 `Profiler.start` 后若期望「接下来这段时间
  的 CPU 采样」，本实现给的是**整份 trace 的**采样——时间轴是 trace 录制时的，不是客户端
  操作时的。要看新的时间段就重新录一份 trace 再起 serve（§10 也记了这条）。
- **`serve` 的多 trace 拼接不做 `merge` 的成员分组**：命令行的多份 trace 按顺序拼采样，
  `pid` 保留各事件原值；跨机器合并请先 `vuna-dev obs merge` 再 serve（否则时间轴不可比）。

`perf` / `gdb` / `valgrind` **不在**默认 devShell（避免构建图变重）；`nix/tools/obs.sh` 在缺工具时
给出可操作提示，`perf record` 需要 `perf_event_open` 权限，Nix 沙箱常拒 ⇒ **perf 路径不进
`checks` 门禁**，只做手动验证。

## 9. 门禁与测试

| 位置 | 断言 |
| --- | --- |
| `checks/vuna-obs-schema.sh` | `VUNA_OBS=0` 不产任何 trace；`VUNA_OBS=2` 的 `check packages/compiler` 与 `check packages/base` 各产出一份 trace：`vuna-dev obs validate` 通过、首行是 `ph:"M"` + `schema:"vuna-obs 1"`、`summarize --json` 单行且含 `spans`/`wallUs`；编译器 trace 必须含 `vuna.elab` / `vuna.codegen.check` 两个阶段跨度（插桩被搬掉会失败） |
| `checks/vuna-obs-dwarf.sh` | split 产物每个绑定前有 `# <行> "<包相对>.vuna"` 指令（不含绝对/`../` 路径）；`pack` 出的可执行文件在 `readelf --debug-dump=decodedline` 里有 `.vuna` 文件且行号 > 0。**不依赖** gdb/perf（CI 里不保证有） |
| `checks/vuna-obs-overhead.sh` | `VUNA_OBS=0` 与不设观测的产物**逐字节一致**（关闭路径不得改变任何输出）；关闭时不写 trace 文件；打开时必须产出（反证）；生成运行时的 `dtp_obs_counter/mark/span` 都以关闭快速路径开头（不在关闭路径读时钟/分配）。**不设墙钟门槛**——绝对性能不可跨机器比，那属于 benchmark |
| `checks.eff-boundary` | 新增探针全部走隐藏原语（`runPure` 基线仍为空） |
| 手动（`obs serve --cdp` 原生 WS） | 起 `vuna-dev obs serve --cdp tcp:127.0.0.1:0 TRACE`，用 WS 客户端连：`Runtime.getIsolateId` / `Profiler.enable` / `Profiler.start` / `Profiler.stop` 都有合法响应、`profile.samples` 数 == trace 的 `vuna.sample.cpu` 数、未知方法回 `-32601`、同一 trace 两次 stop 的 profile JSON 逐字节一致、无 cpu 采样的 trace 在 stop 上回 `-32000` 且进程退出码 1、参数错误退出码 2；`node packages/cli/test/corpus/obs-cdp/ws-client.mjs` 独立算 `Sec-WebSocket-Accept` 并断言 `/json/version`、`/json/list`、握手、`Profiler.*`、ping/pong。**不进 `checks` 门禁**（需要 Node + 端口，沙箱不保证） |
| 手动（本批，`obs convert/render/merge/symbols`） | 同一 trace 两次 `convert --to cpuprofile\|speedscope\|folded\|jsonl` 的 md5 相同；`--to jsonl` 产物过 `validate`；两次 `render --out` 的 HTML md5 相同且 `grep -c 'https?://'` = 0；`merge` 两份 trace 的产物过 `validate`；`symbols` 对 `pack --no-compile --out` 的 compiler 产物抽出的 def 数 > 1000、两次运行 md5 相同。**不进 `checks` 门禁**（需要 split 产物，成本高）；suite 覆盖见下一行 |
| `checks.vuna-metrics` + `checks/data/codegen.baseline` | `#line` 后按实测重标定（`bytes`/`lines`/`maxline`/`letrec` 精确基线） |
| suite `107_observability.steps` | 关闭零输出、`log!` 文本行（`VUNA_LOG=debug`，带 scope）与 `mark!` 结构化事件各自独立、`validate` 拒绝倒挂、`#line` 包相对 + 产物可跑、DWARF 指向 `.vuna`、回栈落到 `.vuna` 行、`VUNA_OBS=3` 的 cpu/mem 采样、每个采样事件带 `args.domain` 且多 domain 运行能看到 ≥2 个 domain、RSS / 峰值 RSS 正例（>0 且峰值 ≥ 当前）与 `VUNA_OBS_PROC` 指向不可读路径时的 `vuna.mark.mem.rss.unavailable` 降级、`summarize --json` 单行、非 OCaml 后端的桩与 thunk 透传、`convert`/`render` 的确定性 |
| suite `108_obs_cdp.steps` | `vuna-dev obs serve --cdp`：就绪行、六条 CDP 请求（WS 文本帧）、`getIsolateId`=trace pid、`profile.samples`==cpu 采样数、未知方法 `-32601`、跨进程 profile 逐字节一致、与 `convert --to cpuprofile` 逐字节等价、`-32000`+退出码 1、参数错误退出码 2、unix socket 清理；有 Node 时再验原生 WS 端点（独立算 `Sec-WebSocket-Accept`）+ `/json/version` `/json/list` + `Profiler.*` + ping/pong（无 Node 打印 SKIP） |

回归面（每次改动后）：`vuna fmt <改动>`、`vuna check .`、`sh checks/lib/eff-boundary.sh`、
`sh checks/lib/ir-boundary.sh`、`vuna test packages/cli --only cli/steps_native/107_observability --only cli/steps_native/108_obs_cdp`、
`checks.vuna-metrics`；`#line` 定稿后**一次** seed rotation（先 `nix build .#vuna-ocaml-compiler
--out-link result-compiler`，再 `sh nix/seed/rotate.sh ./result-compiler/bin/vuna-compiler`——轮换要
固定的二进制，而 out-link 可能指向旧产物）。

## 10. 已知边界（开放项）

- 表达式级 / 分支级 span：`TApp` 现在带 span，并只对**可能失败的运行时内建调用点**
  进入 IR（`@ir@at`），观测与运行时报告因此能到表达式级（gh#84 的第一层）。仍未覆盖：
  `TCase` 分支 / `TIf` / `TProj` 等节点自身的 span、局部变量值、断点（gh#82 的剩余项）；
  用户函数调用点不标注。
- **`Eff` 边界大多仍是零宽度标记**：`vuna.load` / `vuna.resolve` / `vuna.iface.*` /
  `vuna.codegen.split` 走 `obsMarkEff`（瞬时 `ph:"i"`）。对象库读写已经用 `obsSpanEff`
  （`spanBegin` / `spanEnd` token 对）发真正的 `ph:"X"` 跨度：`vuna.cache.lookup` /
  `vuna.cache.write`。其余阶段迁移到 `obsSpanEff` 需要逐个确认 `Eff` 动作的 abort 路径，
  耗时仍由 `VUNA_LOG=debug` 的文本行承担（见 [logging.md](logging.md)）。
- **core 热路径的计数仍未接**：`vuna.counter.core.*` / `vuna.counter.meta.*` /
  `vuna.counter.steps` 需要给 `Core.Eval.force` / `primReduce` 加探针，会显著改热路径，
  待做且要先量代价；已接的计数只覆盖缓存三件套（hit / miss / write）。
- **采样的 per-domain 覆盖是内核调度的**：`ITIMER_PROF` 是进程级定时器，`SIGPROF` 由内核
  投递给正在消耗 CPU 的线程；每 domain 的样本环保证不共享可变状态、`args.domain` 可归属，
  但短窗口内不保证每个 domain 都被采样到。需要「每个 domain 必有一条」时不能用采样，改用
  每 domain 自己的 span / 计数。
- wasm/native 的 span 只透传 thunk，不产生事件；采样同样不生效（O12）。
- `serve --cdp` 是**离线**的：数据源是已有的 trace 文件，不是附加到运行中进程做 live 采样
  （实现 `Vuna.Dev.Obs.Serve`；HTTP 发现端点 + WebSocket 都由 serve 自己做，经中立库 `vuna-http`）。
  因此它不是 DAP/调试器，也没有 `Runtime.evaluate` / `Debugger.*`；CDP 只覆盖 Profiler 子集。
- trace 与缓存：trace 永不进对象库（O5），因此「同一输入两次构建的 trace 不可比较字节」是设计
  而不是缺陷——比较用 `summarize --baseline`。

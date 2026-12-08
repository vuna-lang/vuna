# 可观测性（`VUNA_OBS` / Chrome Trace / `vuna-obs`）

本页是结构化观测的唯一规范：事件模型、开关与级别、隐藏原语与 `Obs` 库、`#line`→DWARF、
成本纪律、`vuna-dev obs` 工具链与外部生态换算。编译器与 vuna 应用共用同一套装置。
文本日志是另一条通道（[logging.md](logging.md)）；量什么、怎么量见 [performance.md](performance.md)；
调试回路与 IR 视图见 [debugging.md](debugging.md)。

## 一句话

生成代码里带一个**零成本默认**的观测运行时：打开 `VUNA_OBS=1..3` 或 `--obs` 后，它把
span / 计数 / 采样栈写成 **Chrome Trace Event JSONL**；关闭时每个探针只付一次整数比较 +
一个布尔分支（级别在模块初始化时读入）。文本日志（`log!` + `VUNA_LOG`）不进 trace。

## 设计决策

| # | 决策 | 理由 / 代价 |
| --- | --- | --- |
| O1 | **规范格式 = Chrome Trace Event JSONL**（schema `vuna-obs 1`）；`.cpuprofile` / speedscope / folded 都是它的**换算** | Perfetto / `chrome://tracing` 原生可开；每行一事件，崩溃可截断容忍 |
| O2 | 观测是**运行时契约的一部分**（隐藏原语 `@vuna@obs@*`），不是工具链私有 hack | 与文本日志 `log!` 同策略：纯函数可调用（深部纯核心探针不需要把签名 effect 化，见 gh#140）、核心求值归约 no-op；编译器自带包装，应用经生态库使用 |
| O3 | **默认关闭**，显式打开（`VUNA_OBS=1..3` / `--obs` / `--obs-level N`） | 绝对性能读数必须来自关闭口径；关闭路径 = 一次整数比较 |
| O4 | 分级：`0` 关；`1` 阶段 span + 计数；`2` 逐定义 span；`3` 采样（CPU/内存） | 每级成本有上界，见「成本纪律」 |
| O5 | trace 是**普通文件**，绝不进对象库 / 缓存载荷 / 包产物 | 时间戳使产物非确定性；进缓存会污染命中 |
| O6 | 生成单元默认注入 `# <line> "<包相对路径>"`（定义级；可能失败的调用点再发一条表达式级），**唯一默认开启的产物变化** | 让 `gdb` / `perf` / 异常回栈原生产生 `.vuna` 位置；代价是产物文本变化（基线/快照/seed rotation） |
| O7 | `#line` 路径一律**包相对**且规范化 | 跨机器、跨目录逐字节可复现（绝对路径会破坏 determinism 与快照） |
| O8 | 文本日志走 `log!` + `VUNA_LOG`，不产出结构化日志事件 | 单一文本通道：级别阈值 + scope 过滤 + text/jsonl 两种输出；规范见 [logging.md](logging.md) |
| O9 | 采样覆盖**所有 domain**：每个 domain 一条样本环（按 `Domain.self_index` 注册到全局表，信号处理器不碰 `Domain.DLS`），`ITIMER_PROF` + `SIGPROF` 由内核投递到正在消耗 CPU 的 domain，`args.domain` 记录来源，停止时合并所有环 | 信号投递由内核调度，短窗口内不保证每个 domain 都命中；阻塞 I/O 的归因靠 span 墙钟，不靠采样 |
| O10 | 内存观测 = `Gc` 计数器差（便宜、确定）+ 可选的 `Gc.Memprof` 分配栈（level 3）+ 进程 RSS / 峰值 RSS（`${VUNA_OBS_PROC}/self/status` 的 `VmRSS` / `VmHWM`） | 宿主 `Unix` 没有 `getrusage`；非 Linux / procfs 读不到时写 `vuna.mark.mem.rss.unavailable`，不伪造读数 |
| O11 | **不提供 live 调试服务**：trace 只经离线工具消费——`summarize` / `validate` / `convert`（含 `--to cpuprofile`，供 Chrome DevTools 之类的外部工具打开） | 观测面只维护一条离线 trace 通道，不引入第二套调试协议 |
| O12 | **native 后端实现 level 1–2 的叶子事件**（mark / counter / span，含 label 与嵌套；`obsSpan` 应用 thunk 并包住事件）、**CPU / 内存采样**（样本带沿 `rbp` 链展开的栈）与 **GC / RSS 读数**：CPU 走 `ITIMER_PROF` + SIGPROF，内存走分配钩子按字节数抽样，`sampleStop` 写 `heap.words` / `alloc.words` / `rss_bytes` / `peak_rss_bytes`；所有事件受 `VUNA_OBS_MAX_BYTES` 硬上限保护；wasm 仍是全 no-op 桩 | native 的 trace 走与 OCaml 同一 schema；每事件一次 `write`、关闭路径一次整数比较。栈帧是 PC 字符串（叶在前，返回地址已 `-1` 指回 `call`），用 `addr2line -e <bin> <pc>` 归因（静态产物保留符号）。wasm 的 span 只透传 thunk，不写事件 |
| O13 | `--obs` 系旗标由**运行时读原始 argv**；跨进程只认 env（`VUNA_OBS`）；文本日志只认 `VUNA_LOG*` env，没有 argv 开关 | ambient 配置是既定取舍（DEC-log-ambient）；子进程由 `vuna-dev obs run` 负责设 env |
| O14 | 应用面库层放在生态包 `vuna-obs`（模块 `Obs`），**标准库不内置观测 API** | 标准库只留语言/运行时；运行时原语仍是契约，编译器用 `Vunac.Base.CompilerObs` 自带包装，不依赖生态包 |

## 开关与级别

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
| `VUNA_OBS_MAX_BYTES` | env | trace 文件字节上限（缺省 **64 MiB**，`0` = 不再写事件）；超过后只写一条 `vuna.mark.obs.trace.truncated`，防止采样 / 高频事件把磁盘写爆 |

文本日志（`log!`）的开关是 `VUNA_LOG` / `VUNA_LOG_SCOPE` / `VUNA_LOG_FORMAT` /
`VUNA_LOG_FILE`，与上表**完全独立**，见 [logging.md](logging.md)。

级别含义与成本（关闭 = 一次整数比较 + 分支）：

| level | 打开什么 | 主要成本 |
| --- | --- | --- |
| 0 | 无 | 每次探针一次整数比较（无分配、无 I/O） |
| 1 | 阶段 span + 计数器 | 每 span 两次时钟读 + 一行 JSON |
| 2 | + 逐定义 span | 每定义两次时钟读 |
| 3 | + 逐表达式节点 span（`vuna.elab.term.core`）+ 高频计数器 + CPU/内存采样 | 每表达式节点一次时钟读；采样 1%/默认 1 ms、每个 domain 一条固定 8192 槽 reservoir（全程均匀抽样） |

级差是**探针侧**的（`VUNA_OBS` 只被运行时读一次）：level 1 不发逐定义事件、level 1/2 不
启采样。逐表达式节点与高频计数放 level 3 是因为量级比逐定义再大一个数量级，放 level 2
会把 trace 撑爆。

## 事件模型

每行一个 JSON 对象（JSONL），第一个事件是元数据。字段契约由 `vuna-dev obs validate` 检查。

### 元数据事件（必为文件首行）

```json
{"ph":"M","name":"vuna.obs.schema","pid":123,"tid":0,"args":{"schema":"vuna-obs 1","version":"0.1.0","level":2,"exec":"/abs/bin/vuna","argv":["check","compiler"],"t0":1794624080641857}}
```

### 事件字段

| 字段 | 必填 | 约束 |
| --- | --- | --- |
| `ph` | 是 | `M` / `X` / `C` / `i` |
| `ts` | `X`/`C`/`i` | epoch 微秒（整数）；**同一 `pid`/`tid` 内单调不减**，唯一例外是**嵌套 span**（见下） |
| `dur` | `X` | 微秒；`ts + dur` 不得倒挂同一 `tid` 的后续 `ts`（允许重叠嵌套） |
| `pid` / `tid` | 是 | `pid` = `Unix.getpid`；`tid` = fiber id（无调度器时 0） |
| `name` | 是 | `vuna.*`，小写点分；见下面的词汇表 |
| `cat` | 否 | `vuna.phase` / `vuna.def` / `vuna.cache` / `vuna.io` / `vuna.user` / `vuna.sample` |
| `args` | 否 | 扁平对象：`value`（计数器）、`stack`（采样，叶在前）、`domain`（采样来源 domain 下标）、`error`（span 异常）、`def`/`module`/`file`/`line`（逐定义定位） |

**嵌套 span 的写序**：`dtp_obs_span` 在**完成时**写出事件（内层 span 先落盘），因此
内层 `ts` 可以早于前一条事件。`validate` 的时序检查据此放行「落在上一条 span 的
`[ts, ts+dur]` 区间内」的事件，其余倒挂仍是 error。

`ph:"X"`（完整跨度）是唯一 span 形态：`dtp_obs_span` 用 `Fun.protect` 语义保证异常路径也写出
（带 `args.error`），异常原样重抛。**不用** `B`/`E` 配对——少一类不闭合故障。

### 事件名（固定词汇表）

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
  （对象库读写；`obsSpanEff` 的 begin/end token 对）、`vuna.cache.digest`（载荷内容地址重算，
  热 check 的主要固定成本之一）、`vuna.cache.decode`（模块状态载荷的规范编码 → 内存结构：
  热 check 里按「模块数 × 载荷大小」付出，是两个纯跨度）、`vuna.term`（终止性整段）、
  `vuna.term.sct`（每个走 SCT 兜底的 SCC 一次）；
  `vuna.resolve.macros` / `.reorder` / `.expand` / `.entry` / `.ns` / `.module` / `.warn`
  （名字解析：宏定义期处理 / fixity 重排 / 宏展开 / 入口声明 / 命名空间建表 / 逐模块名字解析 /
  未用 import 判定；逐模块四段同名按次聚合）与 `vuna.resolve.warn.names` / `.sources` /
  `.imports`（未用 import 判定内部的两次名字收集与逐 import 检查）；
- `ph:"X"` 后端优化链：`vuna.pass.ir.*` / `native.*` / `wasm.*`（IR 5 步、native 18 次
  执行与 wasm 5 步逐步计时；同名多轮用 `native.inline` / `native.inline.again` 区分）。名字与顺序的唯一
  真源是 `Vuna.Ir.PassTable.allPassNames`；`Vuna.Dev.Obs.Types.vunaEventVocabulary` 把
  `passEventName` 并进词汇表，表外 `vuna.pass.*` 会被 `vuna-dev obs validate` 拒绝；
- `ph:"X"` + `args.def`（level ≥ 2）：`vuna.def.elab`（逐定义）；
- `ph:"X"` + `args.def`（level ≥ 3）：`vuna.elab.term.core`（逐表达式节点，`args.def` 是
  形态名 `EVar` / `EApp` / …）；
- `ph:"i"` 阶段标记（`Eff` 边界，零宽度）：`vuna.load`、`vuna.resolve`、`vuna.iface.compute`、
  `vuna.iface.dep-build`、`vuna.iface.write`、`vuna.codegen.split`；
- `ph:"C"` 计数：`vuna.counter.cache.hit`（接口对象 / 地址表 / check 结果命中）、
  `vuna.counter.cache.miss`（未命中）、`vuna.counter.cache.write`（check 结果落盘）；
  精化规模：`vuna.counter.meta.solve`（元变量求解）、`vuna.counter.meta.zonk`（`zonkTerm`）；
  高频三项 `vuna.counter.core.conv`（conv 调用）、`vuna.counter.conv.mismatch`（conv 失配）、
  `vuna.counter.core.reduce`（`eval` 调用）**只在 level ≥ 3 发**；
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

## 语言层 API

### 隐藏原语（`Base.Intrinsics` / `Ir.RuntimeContract` / `Target.Ocaml.RuntimeSym` 三处对齐）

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
归约成 `VInt 0`——核心求值永远静默（文本日志同样不输出）。

后端差异（O12）：

- **OCaml 后端**是参考实现：level 0–3 全量、采样可用。
- **native 后端**（`Vuna.Target.Native.ObsRuntime`）实现 level 1–2：level 首次读 `VUNA_OBS`
  并缓存；事件写进 `VUNA_OBS_FILE`，否则 `${VUNA_OBS_DIR}/vuna-<pid>.jsonl`
  （`O_APPEND|O_CLOEXEC`，打开时先写 `M` 头行）。`mark` / `counter` / `span`（含
  `spanLab` 的 `args.def`）与 name/cat/label 的 JSON 转义都在运行时内完成；每个事件**一次**
  `write`，关闭时只做一次整数比较。native 只认 env（不解析 `--obs*` argv，O13 的跨进程口径），
  打开中的 span 用固定 256 槽（并发线程竞争时最多丢一条 span，不破坏内存）。
  `sampleStart/Stop` 实现 CPU 与内存采样。CPU：`ITIMER_PROF` 每 interval 一次 SIGPROF，
  handler 原子自增后从 `ucontext` 取 `REG_RIP` / `REG_RBP` / `REG_RSP`，沿 `rbp` 链把
  被中断点与至多 15 个调用者的 PC 写进 4096 槽样本环（返回地址 `-1` 指回 `call`）。
  内存：`alloc` 入口检查一个全局标志，开启时按分配字节数原子累加，每 64 KiB 记一条样本
  （同样带栈）。`sampleStop` 停表后写出 `vuna.sample.cpu` / `vuna.sample.mem`
  （`args.stack` 叶在前、`args.domain` = tid）与 `vuna.counter.sample.{cpu,mem}`。
  `mode = "cpu"` / `"mem"` / `"both"`（缺省 cpu，`mode` 空串时读 `VUNA_OBS_SAMPLE`）。
  `sampleStop` 还写进程读数：`vuna.counter.heap.words`（live 字节 / 8）、
  `vuna.counter.alloc.words`（启动以来累计分配字节 / 8）、
  `vuna.counter.mem.rss_bytes` / `.peak_rss_bytes`（读 `${VUNA_OBS_PROC}/self/status` 的
  `VmRSS` / `VmHWM`，读不到写 `vuna.mark.mem.rss.unavailable`）。
  所有事件都受 `VUNA_OBS_MAX_BYTES`（缺省 64 MiB）硬上限保护：超过后写一条
  `vuna.mark.obs.trace.truncated` 并停止继续写，采样槽数与单条栈深（16 帧）另有固定上限。
- **wasm** 仍是全 no-op：`log@on` 恒 `False`、`log@emit` 恒 `0`，`span` / `spanLab` 应用
  thunk 后返回结果，不写事件。

隐藏原语的源码级放行按包归属（第一方包清单），不看模块名前缀。

### 库层 `Obs`（生态包 `vuna-obs`）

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

### 内置宏（无需 import）

| 宏 | 展开 | 用途 |
| --- | --- | --- |
| `log! "level" msg` | `if @vuna@log@on level scope then @vuna@log@emit level scope msg else 0` | 文本日志（关闭时 `msg` 不求值）；规范见 [logging.md](logging.md) |
| `mark! name` | `@vuna@obs@mark name` | 一个瞬时标记事件（`ph:"i"`） |

## `#line` 注入与 DWARF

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

## 成本纪律

- 关闭路径：`dtp_obs_level` 在模块初始化时读入（多 domain 下不并发 `Lazy.force`——OCaml 的
  lazy 不是线程安全的）；`dtp_obs_span` 关闭时只 `f 0`；`counter/mark` 关闭时直接 `0`。
  都不分配、不读时钟、不碰文件。文本日志的关闭路径另算（一次整数比较，阈值在模块初始化时
  读入，见 [logging.md](logging.md)），不进 trace。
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
- **绝对读数只用 `VUNA_OBS=0`**（文本日志用 `VUNA_LOG=off`）；obs 只用于归因与相对比较
  （同 [performance.md](performance.md) 的测量纪律）。

### 工具链自采样

`vuna` 自己就是被观测程序：结构化 span 走 `VUNA_OBS`，CPU/内存采样由各入口（`packages/cli`、
`toolchain`、`dev`、`compiler`、`target-wasm` 的 `app/Main.vuna`）在
`VUNA_OBS_SAMPLE` 非空时调用 `obsSampleStart` / `obsSampleStop`（普通 `VUNA_OBS=1`
不启动定时器）。所以可以直接 profile 工具链，包括 `vuna check/build` 拆出去的
`vunac` 与后端插件子进程。`dev obs run --out` 会把整棵进程树的
`vuna-<pid>.jsonl` 合并成一份，不会只剩最后一个 flush 的进程。

下面的命令固定用 `./result/bin/vuna`（同一个二进制反复采样，避免 `nix run` 的每次求值
开销影响读数）；先 `nix build .#vuna --out-link result`——`result` 是共享 out-link，可能指向
旧二进制或别的产物（例如 `vuna-wasm-browser`）：

```console
d=$(mktemp -d); VUNA_PKG_STATE="$d/store" nix run .#vuna-dev -- obs run --level 1 --sample cpu \
  --interval 500 --out "$d/tool.jsonl" -- ./result/bin/vuna check packages/vunac
nix run .#vuna-dev -- obs convert --to cpuprofile --out "$d/tool.cpuprofile" "$d/tool.jsonl"
```

采样事件的 `args.stack` 以信号处理帧 `dtp_obs_cpu_tick` 开头，取第二帧起才是用户栈；
`args.domain` 是样本所属 domain。每个 domain 最多保留 8192 条采样，但它是**全程均匀抽样**
（reservoir），不是只覆盖开头一段；抽样前的总数（所有 domain 合计）看同一进程的
`vuna.counter.sample.{cpu,mem}`，热点计数是保留样本的计数（相对排名有效，绝对规模按总数/8192 外推）。

## 工具链 `vuna-dev obs`

```console
vuna-dev obs run [--level N] [--sample cpu|mem|both] [--interval US] [--out FILE] [--] <cmd...>
vuna-dev obs summarize [--json] [--baseline FILE] [--threshold PCT] [TRACE...]
vuna-dev obs convert --to cpuprofile|speedscope|folded|jsonl [--out PATH] TRACE
vuna-dev obs validate TRACE
```

- `run`：经 `childRunIn`（`Base.Effect.Process.RunIn`，handler 内部是 `@vuna@prim_eff_runIn`）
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
  - 子进程没产出 trace（level 0、或它不读 `VUNA_OBS*`）不算错误——打印
    `no trace file produced` 并仍返回子命令退出码；除 `--out` 的合并外，`run` 不做 trace
    后处理（不自动 validate / summarize），需要时组合子命令。
- `summarize`：span 树折叠 → 自用/总用时、计数表、采样热点；`--json` 机器可读；`--baseline`
  与旧 trace 做差值（回归判定）；`--threshold` 超差退出 1。**折叠简化规则**（实现在
  `Vuna.Dev.Obs.Summarize`）：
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
  - `jsonl`：按文件顺序用 `Types.renderEventLine` 重写全部事件（键序固定），给合并与裁剪输入用。

## 外部生态

| 生态 | 接入 | 状态 |
| --- | --- | --- |
| Chrome / Perfetto | `vuna-dev obs run` 产出的 JSONL 直接拖入 | 规范格式 |
| `.cpuprofile` | `vuna-dev obs convert --to cpuprofile` → 拖进 Chrome DevTools / Perfetto 的 CPU Profile 视图 | 已实现（`nodes` 父链 + `samples`/`timeDeltas`，只吃 `vuna.sample.cpu`） |
| speedscope | `vuna-dev obs convert --to speedscope` → <https://www.speedscope.app> 打开 | 已实现（evented profile，`unit:microseconds`） |
| 火焰图 | `--to folded` + `flamegraph.pl`（nixpkgs `FlameGraph`） | 已实现（根在前、同名栈合并、按栈名排序） |
| Linux perf | `#line` → `.debug_line` 直接指向 `.vuna` | 手动，见 `nix/tools/obs.sh` |
| gdb | `#line` + `-g`：`list` / `bt` 给出 `.vuna` 行 | 手动 |
| OCaml `Runtime_events` | **不接**：GC/调度器事件与 vuna span 时间基准不同，先只做 `Gc` 计数器 | 非目标 |

格式边界（改实现时同步改这里）：

- **只换算 CPU 采样**：`vuna.sample.mem` 是 `Gc.Memprof` 的分配栈，语义上不是时间轴，
  混进 `.cpuprofile` / speedscope / folded 会把「分配量」与「CPU 时间」加在一起；要看内存
  分配用 `summarize` 的 `samples.mem` 热点表。
- **`Name@file:line` 的拆法**：`Printexc.Slot.name` 与 `.location` 由运行时拼成
  `<name>@<file>:<line>`；CDP 的 `url` 是文件、`lineNumber` 是 **0-based**（vuna 侧 1-based，
  减 1）。拆不出来（无 `@` / 无 `:` / 行号非数字）⇒ `url:""`、`lineNumber:-1`。
- **`folded` 的行序**是栈名字典序（不是计数序），这是确定性要求；火焰图渲染器自己会按宽度
  排布，不依赖输入行序。

`perf` / `gdb` / `valgrind` **不在**默认 devShell（避免构建图变重）；`nix/tools/obs.sh` 在缺工具时
给出可操作提示，`perf record` 需要 `perf_event_open` 权限，Nix 沙箱常拒 ⇒ **perf 路径不进
`checks` 门禁**，只做手动验证。

## 门禁与测试

| 位置 | 断言 |
| --- | --- |
| `checks/vuna-obs-schema.sh` | `VUNA_OBS=0` 不产任何 trace；`VUNA_OBS=2` 的 `check packages/vunac` 与 `check packages/base` 各产出一份 trace：`vuna-dev obs validate` 通过、首行是 `ph:"M"` + `schema:"vuna-obs 1"`、`summarize --json` 单行且含 `spans`/`wallUs`；编译器 trace 必须含 `vuna.elab` / `vuna.codegen.check` 两个阶段跨度（插桩被搬掉会失败） |
| `checks/vuna-obs-dwarf.sh` | split 产物每个绑定前有 `# <行> "<包相对>.vuna"` 指令（不含绝对/`../` 路径）；`pack` 出的可执行文件在 `readelf --debug-dump=decodedline` 里有 `.vuna` 文件且行号 > 0。**不依赖** gdb/perf（CI 里不保证有） |
| `checks/vuna-obs-overhead.sh` | `VUNA_OBS=0` 与不设观测的产物**逐字节一致**（关闭路径不得改变任何输出）；关闭时不写 trace 文件；打开时必须产出（反证）；生成运行时的 `dtp_obs_counter/mark/span` 都以关闭快速路径开头（不在关闭路径读时钟/分配）。**不设墙钟门槛**——绝对性能不可跨机器比，那属于 benchmark |
| `checks.eff-boundary` | 新增探针全部走隐藏原语（`runPure` 基线仍为空） |
| `checks.vuna-metrics` + `checks/data/codegen.baseline` | `#line` 后按实测重标定（`bytes`/`lines`/`maxline`/`letrec` 精确基线） |
| case `packages/cli/test/cases/107_observability` | 关闭零输出、`log!` 文本行（`VUNA_LOG=debug`，带 scope）与 `mark!` 结构化事件各自独立、`validate` 拒绝倒挂、`#line` 包相对 + 产物可跑、DWARF 指向 `.vuna`、回栈落到 `.vuna` 行、`VUNA_OBS=3` 的 cpu/mem 采样、每个采样事件带 `args.domain` 且多 domain 运行能看到 ≥2 个 domain、RSS / 峰值 RSS 正例（>0 且峰值 ≥ 当前）与 `VUNA_OBS_PROC` 指向不可读路径时的 `vuna.mark.mem.rss.unavailable` 降级、`summarize --json` 单行、非 OCaml 后端的桩与 thunk 透传、`convert` 的确定性 |

回归面（每次改动后）：`vuna fmt <改动>`、`vuna check .`、`sh checks/lib/eff-boundary.sh`、
`sh checks/lib/ir-boundary.sh`、`vuna test packages/cli --only cli/steps_native/107_observability`、
`checks.vuna-metrics`；`#line` 定稿后**一次** seed rotation（先 `nix build .#vunac-ocaml
--out-link result-compiler`，再 `sh nix/seed/rotate.sh ./result-compiler/bin/vunac`——轮换要
固定的二进制，而 out-link 可能指向旧产物）。

## 已知边界

- 表达式级 / 分支级 span：`TApp` 带 span，并只对**可能失败的运行时内建调用点**
  进入 IR（`@ir@at`），观测与运行时报告因此能到表达式级（gh#84 的第一层）。仍未覆盖：
  `TCase` 分支 / `TIf` / `TProj` 等节点自身的 span、局部变量值、断点（gh#82 的剩余项）；
  用户函数调用点不标注。
- **`Eff` 边界的零宽度标记与 `obsSpanEff` 的耗时**：`vuna.load` / `vuna.resolve` /
  `vuna.iface.compute` / `vuna.iface.dep-build` / `vuna.iface.write` / `vuna.codegen.split`
  走 `obsMarkEff`（瞬时 `ph:"i"`）。对象库读写用 `obsSpanEff`（`spanBegin` / `spanEnd` token 对）
  发 `ph:"X"` 跨度（`vuna.cache.lookup` / `vuna.cache.write`），但**这些跨度的 `dur` 不反映
  被包住的 `Eff` 动作的真实耗时**：I/O 阶段归因用**纯跨度**（`vuna.cache.digest` /
  `vuna.cache.decode`）与 `VUNA_LOG` 时间戳，不要把 `obsSpanEff` 的 `dur` 当 I/O 读数。
  其余阶段迁移到 `obsSpanEff` 需要逐个确认 `Eff` 动作的 abort 路径。
- **core 热路径的计数未接**：`vuna.counter.core.*` / `vuna.counter.meta.*` /
  `vuna.counter.steps` 需要给 `Core.Eval.force` / `primReduce` 加探针，会显著改热路径；
  已接的计数只覆盖缓存三件套（hit / miss / write）。需要规模读数时用 `vuna-dev ir dump`
  或纯跨度。
- **采样的 per-domain 覆盖是内核调度的**：`ITIMER_PROF` 是进程级定时器，`SIGPROF` 由内核
  投递给正在消耗 CPU 的线程；每 domain 的样本环保证不共享可变状态、`args.domain` 可归属，
  但短窗口内不保证每个 domain 都被采样到。需要「每个 domain 必有一条」时不能用采样，改用
  每 domain 自己的 span / 计数。
- wasm 的 span 只透传 thunk，不产生事件；native 已有 level 1–2 的事件与 level 3 的 CPU
  采样（PC-only，用 `addr2line` 归因），内存采样不可用（O12）。
- trace 与缓存：trace 永不进对象库（O5），因此「同一输入两次构建的 trace 不可比较字节」是设计
  而不是缺陷——比较用 `summarize --baseline`。

## 相关阅读

- 文本日志通道：[logging.md](logging.md)
- 测量纪律、基准与基线：[performance.md](performance.md)
- 调试回路、运行时报告与 IR 视图：[debugging.md](debugging.md)
- 隐藏原语与运行时契约：[primitives.md](../language/primitives.md)、[ir.md](../compiler/ir.md)
- 后端运行时（wasm / native 的桩与符号表）：[backends](../backends/index.md)
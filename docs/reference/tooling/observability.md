# 可观测性（`VUNA_OBS` / Chrome Trace / `vuna-obs`）

本页是结构化观测的唯一规范：事件模型、开关与级别、隐藏原语与 `Obs` 库、
成本纪律、`vuna-dev obs` 工具链与外部生态换算。编译器与 vuna 应用共用同一套装置。
文本日志是另一条通道（[logging.md](logging.md)）；量什么、怎么量见 [performance.md](performance.md)；
调试回路与 IR 视图见 [debugging.md](debugging.md)。

## 一句话

生成代码里带一个**零成本默认**的观测运行时：打开 `VUNA_OBS=1..3` 后，它把
span / 计数 / 采样栈写成 **Chrome Trace Event JSONL**；关闭时每个探针只付一次整数比较 +
一个布尔分支（级别在模块初始化时读入）。文本日志（`log!` + `VUNA_LOG`）不进 trace。

## 设计决策

| #   | 决策                                                                                                                                               | 理由 / 代价                                                                                                                              |
| --- | -------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| O1  | **规范格式 = Chrome Trace Event JSONL**（schema `vuna-obs 1`）；`.cpuprofile` / speedscope / folded 都是它的**换算**                               | Perfetto / `chrome://tracing` 原生可开；每行一事件，崩溃可截断容忍                                                                       |
| O2  | 观测是**运行时契约的一部分**（隐藏原语 `@vuna@obs@*`），纯函数可调用、核心求值归约 no-op                                                           | 深部纯核心探针不必把签名 effect 化（gh#140）；编译器用 `Vunac.Base.CompilerObs` 包装，应用经生态包 `vuna-obs` 使用；标准库不内置观测 API |
| O3  | **默认关闭**（`VUNA_OBS=0`）；级别 `1` 阶段 span + 计数、`2` 逐定义 span、`3` 采样                                                                 | 绝对性能读数必须来自关闭口径；关闭路径 = 一次整数比较                                                                                    |
| O4  | 生成产物**不注入** `#line` / DWARF，路径一律包相对且规范化（当前 `.s` 不写源路径）                                                                 | 产物逐字节确定、不依赖绝对路径；代价是 `gdb` / `perf` 拿不到 `.vuna` 行                                                                  |
| O5  | 采样覆盖每个 domain（样例环 + `ITIMER_PROF` / `SIGPROF`）；内存 = 堆计数器 + 可选分配栈 + 进程 RSS / 峰值（`${VUNA_OBS_PROC:-/proc}/self/status`） | 一次 procfs 读同时给当前与峰值；非 Linux 写 `mem.rss.unavailable`，不伪造读数                                                            |
| O6  | **不提供 live 调试服务**：trace 只经 `summarize` / `validate` / `convert` 离线消费；开关只认 env（`VUNA_OBS*` / `VUNA_LOG*`），没有 argv 开关      | 一条离线通道，不引入第二套协议；子进程的环境由 `vuna-dev obs run` 设（DEC-log-ambient）                                                  |
| O7  | native 实现 level 1–2 叶子事件、CPU / 内存采样与 GC / RSS 读数；wasm 的 obs 是全 no-op 桩（文本日志不受影响）                                      | native 的 trace 走 `vuna-obs 1`，每事件一次 `write`；栈帧是 PC 字符串，用 `addr2line` 归因                                               |

## 开关与级别

| 开关                   | 作用域 | 语义                                                                                                                                              |
| ---------------------- | ------ | ------------------------------------------------------------------------------------------------------------------------------------------------- |
| `VUNA_OBS=N`           | env    | 默认级别（缺省 0）                                                                                                                                |
| `VUNA_OBS_FILE`        | env    | 精确输出文件；**只适合单进程**（整棵进程树共用同一路径会互相截断），多进程用 `VUNA_OBS_DIR`                                                       |
| `VUNA_OBS_DIR`         | env    | 目录；文件名 `vuna-<pid>.jsonl`。运行时没有缺省目录：`VUNA_OBS_DIR` 与 `VUNA_OBS_FILE` 都没设时观测不落盘（缺省目录只由 `vuna-dev obs run` 提供） |
| `VUNA_OBS_INTERVAL_US` | env    | 采样间隔 µs（缺省 1000）                                                                                                                          |
| `VUNA_OBS_SAMPLE`      | env    | 采样种类 `cpu` / `mem` / `both`（缺省 `cpu`）：运行时在 `sampleStart` 的 `mode` 为空串时读它；`vuna-dev obs run --sample` 把它写进子进程 env      |
| `VUNA_OBS_PROC`        | env    | procfs 根（缺省 `/proc`）：RSS / 峰值的读取路径是 `${VUNA_OBS_PROC}/self/status`；指向不可读目录时按「不可用」降级                                |
| `VUNA_OBS_MAX_BYTES`   | env    | trace 文件字节上限（缺省 **64 MiB**，`0` = 不再写事件）；超过后只写一条 `vuna.mark.obs.trace.truncated`，防止采样 / 高频事件把磁盘写爆            |

文本日志（`log!`）的开关是 `VUNA_LOG` / `VUNA_LOG_SCOPE` / `VUNA_LOG_FORMAT` /
`VUNA_LOG_FILE`，与上表**完全独立**，见 [logging.md](logging.md)。

级别含义与成本（关闭 = 一次整数比较 + 分支）：

| level | 打开什么                                                                | 主要成本                                                                                                            |
| ----- | ----------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------- |
| 0     | 无                                                                      | 每次探针一次整数比较（无分配、无 I/O）                                                                              |
| 1     | 阶段 span + 计数器                                                      | 每 span 两次时钟读 + 一行 JSON                                                                                      |
| 2     | + 逐定义 span                                                           | 每定义两次时钟读                                                                                                    |
| 3     | + 逐表达式节点 span（`vuna.elab.term.core`）+ 高频计数器 + CPU/内存采样 | 每表达式节点一次时钟读；采样 1%/默认 1 ms、每个 domain 一条固定 4096 槽环（只保留最后 4096 条样本，样本带捕获时刻） |

级差是**探针侧**的（`VUNA_OBS` 只被运行时读一次）：level 1 不发逐定义事件、level 1/2 不
启采样。逐表达式节点与高频计数放 level 3 是因为量级比逐定义再大一个数量级，放 level 2
会把 trace 撑爆。

## 事件模型

每行一个 JSON 对象（JSONL），第一个事件是元数据。字段契约由 `vuna-dev obs validate` 检查。

### 元数据事件（必为文件首行）

```json
{
  "ph": "M",
  "name": "vuna.obs.schema",
  "pid": 123,
  "tid": 0,
  "args": {
    "schema": "vuna-obs 1",
    "version": "0.1.0",
    "level": 2,
    "exec": "/abs/bin/vuna",
    "argv": ["check", "compiler"],
    "t0": 1794624080641857
  }
}
```

### 事件字段

| 字段          | 必填        | 约束                                                                                                                                                         |
| ------------- | ----------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `ph`          | 是          | `M` / `X` / `C` / `i`                                                                                                                                        |
| `ts`          | `X`/`C`/`i` | epoch 微秒（整数）；**同一 `pid`/`tid` 内单调不减**，例外是**嵌套 span**（见下）与 `sampleStop` 批量写出的采样事件（`ts` 是各自捕获时刻）                    |
| `dur`         | `X`         | 微秒；`ts + dur` 不得倒挂同一 `tid` 的后续 `ts`（允许重叠嵌套）                                                                                              |
| `pid` / `tid` | 是          | `pid` = 进程 id；`tid` = fiber id（无调度器时 0）                                                                                                            |
| `name`        | 是          | `vuna.*`，小写点分；见下面的词汇表                                                                                                                           |
| `cat`         | 否          | `vuna.phase` / `vuna.def` / `vuna.cache` / `vuna.io` / `vuna.user` / `vuna.sample`                                                                           |
| `args`        | 否          | 扁平对象：`value`（计数器）、`stack`（采样，叶在前）、`domain`（采样来源 domain 下标）、`error`（span 失败原因）、`def`/`module`/`file`/`line`（逐定义定位） |

**嵌套 span 的写序**：跨度原语在**完成时**写出事件（内层 span 先落盘），因此
内层 `ts` 可以早于前一条事件。`validate` 的时序检查据此放行「落在上一条 span 的
`[ts, ts+dur]` 区间内」的事件，其余倒挂仍是 error。

`ph:"X"`（完整跨度）是唯一 span 形态：跨度用 `finally` 语义包住被观测的动作，正常与失败
路径都写出结束事件（失败时带 `args.error`），失败照原样继续向上。**不用** `B`/`E` 配对——
少一类不闭合故障。

### 事件名

`vuna.*` 事件名是固定词汇表，真源是 `Vuna.Dev.Obs.Types.vunaEventVocabulary`，用
`vuna-dev obs validate` 校验；本文不抄清单。分类只有五种：

- **跨度**（`ph:"X"`）：`vuna.elab.*` / `vuna.codegen.*` / `vuna.pass.*` / `vuna.pkg.*` 等，
  每段对应一个工作单元，带 `args.def` 之类归因字段；
- **计数**（`ph:"C"`）：`vuna.counter.*`，如 `mem.rss_bytes` / `mem.peak_rss_bytes`（单位字节，
  `sampleStop` 读一次；读不到时发 `vuna.mark.mem.rss.unavailable`，不写零）；
- **标记**（`ph:"i"`）：`vuna.mark.*` 与用户自定义名字；
- **元数据**（`ph:"M"`，文件首行）与 **采样**（`ph:"S"` / `ph:"T"` 等，见「开关与级别」）。

用户程序的事件名不受 `vuna.` 词汇表限制（写 `app.render` 即可）；`validate` 只校验 `vuna.*`。

## 语言层 API

### 隐藏原语（`Vunac.Base.Intrinsics` / `Ir.RuntimeContract` / `Vunac.Base.RuntimeSym` 三处对齐）

| 名字                    | 签名                                  | 语义（各后端 runtime 一致；核心求值静默）                          |
| ----------------------- | ------------------------------------- | ------------------------------------------------------------------ |
| `@vuna@log@on`          | `Int -> String -> Bool`               | 文本日志门控：级别 ≤ `VUNA_LOG` 阈值且 scope 通过 `VUNA_LOG_SCOPE` |
| `@vuna@log@emit`        | `Int -> String -> String -> Int`      | `(level, scope, text)`：写一行 text/jsonl，返回 `0`                |
| `@vuna@obs@level`       | `Int -> Int`                          | 当前级别 0..3（哑 `Int` 实参，避免「纯值读进程配置」形态）         |
| `@vuna@obs@span`        | `String -> String -> (Int -> a) -> a` | 名字 + 分类的高阶跨度；关闭时直接 `f 0`                            |
| `@vuna@obs@spanBegin`   | `String -> String -> Int`             | 开始一个 `Eff` 跨度，返回 token（关闭时 0）                        |
| `@vuna@obs@spanEnd`     | `Int -> Int`                          | 按 token 结束 `Eff` 跨度并写事件                                   |
| `@vuna@obs@counter`     | `String -> Int -> Int`                | 计数器事件（`args.value`）                                         |
| `@vuna@obs@mark`        | `String -> Int`                       | 瞬时标记（`ph:"i"`）                                               |
| `@vuna@obs@sampleStart` | `String -> Int -> Int`                | `"cpu"`/`"mem"`/`"both"` + 间隔 µs；每个 domain 一条样本环         |
| `@vuna@obs@sampleStop`  | `Int -> Int`                          | 停止采样、合并所有 domain 的样本、读 RSS/峰值并 flush              |

核心求值（`Core.Eval`）把 `level`/`counter`/`mark`/`sampleStart`/`sampleStop` 归约成
`VInt 0`，`span` 归约成「把 thunk 应用到 0」，`log@on` 归约成 `VBool False`、`log@emit`
归约成 `VInt 0`——核心求值永远静默（文本日志同样不输出）。

后端差异（O12）：

- **native 后端**（`Vuna.Target.Native.ObsRuntime`）实现 level 1–2：level 首次读 `VUNA_OBS`
  并缓存；事件写进 `VUNA_OBS_FILE`，否则 `${VUNA_OBS_DIR}/vuna-<pid>.jsonl`
  （`O_APPEND|O_CLOEXEC`，打开时先写 `M` 头行）。`mark` / `counter` / `span`（含
  `spanLab` 的 `args.def`）与 name/cat/label 的 JSON 转义都在运行时内完成；每个事件**一次**
  `write`，关闭时只做一次整数比较。native 只认 env（不解析 `--obs*` argv，O13 的跨进程口径），
  打开中的 span 用固定 256 槽（并发线程竞争时最多丢一条 span，不破坏内存）。
  `sampleStart/Stop` 实现 CPU 与内存采样。CPU：`ITIMER_PROF` 每 interval 一次 SIGPROF，
  handler 原子自增后从 `ucontext` 取 `REG_RIP` / `REG_RBP` / `REG_RSP`，沿 `rbp` 链把
  被中断点与至多 15 个调用者的 PC 写进 4096 槽样本环（返回地址 `-1` 指回 `call`），
  槽里同时记录捕获时刻 `ts`；写满后覆盖最早的一条，停止时按 `ts` 归并写出。
  内存：`alloc` 入口检查一个全局标志，开启时按分配字节数原子累加，每 64 KiB 记一条样本
  （同样带栈）。`sampleStop` 停表后写出 `vuna.sample.cpu` / `vuna.sample.mem`
  （`args.stack` 叶在前、`args.domain` = tid）与 `vuna.counter.sample.{cpu,mem}`。
  `mode = "cpu"` / `"mem"` / `"both"`（缺省 cpu，`mode` 空串时读 `VUNA_OBS_SAMPLE`）。
  `sampleStop` 还写进程读数：`vuna.counter.heap.words`（live 字节 / 8）、
  `vuna.counter.alloc.words`（启动以来累计分配字节 / 8）、
  `vuna.counter.mem.rss_bytes` / `.peak_rss_bytes`（读 `${VUNA_OBS_PROC}/self/status` 的
  `VmRSS` / `VmHWM`，读不到写 `vuna.mark.mem.rss.unavailable`）。
  入口离开宿主层的两条路径（`selfExit` / 正常返回）在结束前调一次 `obs_exit_flush`：
  采样仍在跑就调同一个 `sampleStop` 停表并写出；没开采样时只有两次 load + 一个分支
  （不读 env、不建 trace 文件）。所以应用不需要在每条退出路径上自己补 `sampleStop`。
  所有事件都受 `VUNA_OBS_MAX_BYTES`（缺省 64 MiB）硬上限保护：超过后写一条
  `vuna.mark.obs.trace.truncated` 并停止继续写，采样槽数与单条栈深（16 帧）另有固定上限。
- **wasm** 的 obs 仍是全 no-op：`span` / `spanLab` 应用 thunk 后返回结果，不写事件；
  `sampleStart` / `sampleStop` 是返回 0 的桩（没有样本可 flush），退出 flush 因此也没有
  可写的东西；文本日志 `log@on` / `log@emit` 已按 `VUNA_LOG*` 实现（见 [logging.md](logging.md)）。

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

| 宏                 | 展开                                                                     | 用途                                                             |
| ------------------ | ------------------------------------------------------------------------ | ---------------------------------------------------------------- |
| `log! "level" msg` | `if @vuna@log@on level scope then @vuna@log@emit level scope msg else 0` | 文本日志（关闭时 `msg` 不求值）；规范见 [logging.md](logging.md) |
| `mark! name`       | `@vuna@obs@mark name`                                                    | 一个瞬时标记事件（`ph:"i"`）                                     |

## 位置信息

- native 产物不注入 `#line`，也不产 DWARF：代码生成前用 `Vuna.Ir.Synthetic.stripRtLocsProgram` 剥掉位置标注。
- 运行时 trap 只向 stderr 写 `vuna: runtime error: <原因>`（除零 / 堆耗尽 / 数组越界等）并 `exit(2)`，
  不带 `.vuna` 文件 / 行。
- 采样栈只有 PC 字符串（静态产物保留符号）；需要函数名时用 `addr2line -e <bin> <pc>`，
  `#line` 的行表不在覆盖范围内。

## 成本纪律

- 关闭路径：`obs_level` 首次读 env 并缓存（native 是一次 `.bss` 读取 + 整数比较）；
  高阶 `obs_span_run` 关闭时只调 thunk；`counter/mark` 关闭时直接 `0`。
  都不分配、不读时钟、不碰文件。文本日志的关闭路径另算（一次整数比较，阈值在首次门控时
  读入，见 [logging.md](logging.md)），不进 trace。
- 打开时每个事件一次 `write`（不经内存缓冲）；采样环与聚合计数在 `sampleStop` 与入口退出
  flush 时归并写出。trace 写不出去时静默丢弃事件（**不中止程序**、不改退出码）。
- 采样：native 的 `SIGPROF` handler 只取栈帧与一个 `clock_gettime` 时间戳，内存分配钩子只存
  `callstack`；两边按 domain 各用一个固定的 4096 槽环（写满覆盖最早的一条，只保留最后 4096 条
  样本），停止时按捕获 `ts` 归并序列化。handler 里不做 I/O、不做格式化，回调里不分配。trace
  体积因此有上限，但覆盖范围是**最后 N 条**而不是全程均匀；抽样前后的总数（所有 domain 合计）见
  `vuna.counter.sample.{cpu,mem}`，实际覆盖窗口见 `vuna.mark.obs.sample.window.{cpu,mem}`。
- 进程内存：只在 `sampleStop`（含入口退出时的采样收尾）读一次 `${VUNA_OBS_PROC:-/proc}/self/status`，
  不进探针热路径；读不到时不写读数、只写一条 `vuna.mark.mem.rss.unavailable`。
- **关闭路径的实测口径**是 `checks/vuna-obs-overhead.sh`：`VUNA_OBS=0` 与不设观测的产物
  逐字节一致 + 关闭时不写 trace + 生成运行时的入口都以关闭快速路径开头。**不设墙钟阈值**
  （绝对性能不可跨机器比）。
- **绝对读数只用 `VUNA_OBS=0`**（文本日志用 `VUNA_LOG=off`）；obs 只用于归因与相对比较
  （同 [performance.md](performance.md) 的测量纪律）。

### 工具链自采样

`vuna` 自己就是被观测程序：结构化 span 走 `VUNA_OBS`，CPU/内存采样由各入口（`packages/tools/cli`、
`toolchain`、`dev`、`compiler`、`target-wasm` 的 `apps/Main.vuna`）在
`VUNA_OBS_SAMPLE` 非空时调用 `obsSampleStart` / `obsSampleStop`（普通 `VUNA_OBS=1`
不启动定时器）。所以可以直接 profile 工具链，包括 `vuna check/build` 拆出去的
`vunac` 与后端插件子进程。`dev obs run --out` 会把整棵进程树的
`vuna-<pid>.jsonl` 合并成一份，不会只剩最后一个 flush 的进程。

下面的命令固定用 `./result/bin/vuna`（同一个二进制反复采样，避免 `nix run` 的每次求值
开销影响读数）；先 `nix build .#vuna --out-link result`——`result` 是共享 out-link，可能指向
旧二进制或别的产物（例如上一次 `nix build .#src-vunac`）：

```console
d=$(mktemp -d); VUNA_PKG_STATE="$d/store" nix run .#vuna-dev -- obs run --level 1 --sample cpu \
  --interval 500 --out "$d/tool.jsonl" -- ./result/bin/vuna check packages/compiler/vunac-driver
nix run .#vuna-dev -- obs convert --to cpuprofile --out "$d/tool.cpuprofile" "$d/tool.jsonl"
```

采样事件的 `args.stack` 叶帧是信号命中点（handler 从 `ucontext` 取的 `REG_RIP`），往后是沿
`rbp` 链的返回地址；`args.domain` 是样本所属 domain。每个 domain 的样本环只保留**最后 4096
条**（写满覆盖最早），
事件的 `ts` 是捕获时刻；覆盖窗口看 `vuna.mark.obs.sample.window.<kind>` 的
`seen` / `kept` / `first` / `last`，或 `summarize` 的
`samples:<kind> kept=… / seen=… window=…`。热点计数是保留样本的计数（相对排名有效，
绝对规模按 `seen / kept` 外推）。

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
    `VUNA_OBS_INTERVAL_US`；
  - `--out FILE` → 本次运行的**最终** trace（相对路径按调用方 cwd 绝对化，父目录先建）：
    子进程统一拿到本次运行专属的 `VUNA_OBS_DIR`，跑完后把其中的 `vuna-*.jsonl` 合并成
    一份写到 FILE（只有一份时逐字节拷贝；合并失败打印 `error:` 与分文件路径，退出码仍是
    子命令的）。没有 `--out` 时保留该目录并逐行列出 `vuna-*.jsonl`；
  - 用户命令在 `--` 之后原样透传（不注入 argv、不拼 shell 片段）；观测没有运行时 argv
    开关，只认 `VUNA_OBS*` env，`run` 不代设子命令之外的级别。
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
  - 采样热点按叶子帧（native 是 PC 串，见下）聚合，每个种类 top 20（count 降序、帧名升序）；
    count 是保留样本数（环里最后 N 条），规模看同一进程的 `vuna.counter.sample.*` 的 `seen`；
  - `%self` 整数百分比；`--threshold` 只比较阶段 `total`（含子）的差值百分比。
- `validate`：schema 版本、元数据首行、`ts` 同一 `pid`/`tid` 单调不减（嵌套 span 与采样事件除外）、`X` 的 `dur` 非负、
  `C` 的 `args.value` 是整数、采样有 `args.stack`（字符串数组）、
  `vuna.*` 名字在词汇表内（`vuna.mark.*` 前缀放行，非 `vuna.` 前缀一律放行）。
  截断容错：**中间行** JSON 坏 = error（文件被外部改坏不静默跳过）；**末行**半个 JSON 行 =
  先按括号平衡补全闭括号（补全成功仍 warning），失败则丢弃该行 + warning，绝不升级为 error。
- `convert`：`--to` 必填，缺/未知格式 = 退出码 2；`--out PATH` 省略时内容打到 **stdout**
  （可 `>` 重定向），给了 `--out` 则静默（只打印 `wrote <path>`）。**转换产物确定性**：
  固定键序、无时间戳、无绝对路径（元数据 `exec` 不进产物）⇒ 同一输入两次转换逐字节一致。
  采样来源只有 `vuna.sample.cpu`（`vuna.sample.mem` 是分配栈，语义与 CPU 时间轴不同，
  **不进任何换算产物**；`jsonl` 是自反格式，保留全部事件）。CPU 采样为空 = **退出码 1 +
  `no cpu samples` 消息（不产出「成功但空」的文件）。帧字符串由运行时写出：native 写的是
  PC（`0x` + 12 位十六进制，捕获点的返回地址）；转换器按 `Name@file:line` 约定拆位置
  （第一个 `@` 前是函数名，其后按**最后一个** `:` 拆文件与行号），纯 PC 串拆不出 ⇒
  `url:""`、行号 −1，要函数名 / 行号先用 `addr2line -e <bin> <pc>` 归因（见
  [../backends/native-runtime.md](../backends/native-runtime.md)）。四种格式（实现：
  `Vuna.Dev.Obs.Convert` + `Vuna.Dev.Obs.Flame`）：
  - `cpuprofile`（CDP/V8 `.cpuprofile`）：`nodes` + `startTime`/`endTime`（首/末采样 `ts`，
    整数微秒）+ `samples`（每条采样的**叶**节点 id）+ `timeDeltas`（相邻采样差、首个相对
    `startTime`，故 `timeDeltas[0] = 0`）。节点 1 = `(root)`，其余按去重帧
    `{functionName, scriptId:"0", url, lineNumber, columnNumber:-1}` 首次出现顺序编号，
    `children` 是**父链**（每条采样栈叶在前，按 root-first 插入）；`lineNumber` 是 CDP 的
    0-based（只有 `Name@file:line` 形态的帧才有行号，取 `.vuna` 行号 − 1；PC 帧为 −1）；
  - `speedscope`：`$schema` = speedscope 官方 schema URL，`shared.frames` 按首次出现去重，
    `profiles[0]` 是 `evented`（`unit:"microseconds"`、`startValue`/`endValue` = 首/末采样
    `ts`），`events` 是 O(采样数)：每个采样一条「进入叶帧」的 `O` 事件（不补 `C`，
    speedscope 对 evented profile 末尾自动收尾）；
  - `folded`（火焰图）：`frameA;frameB;leaf<TAB>count`，栈**根在前**（与采样事件的叶在前相反），
    同名栈合并计数、按栈名字典序排序；只含 CPU 采样；
  - `jsonl`：按文件顺序用 `Types.renderEventLine` 重写全部事件（键序固定），给合并与裁剪输入用。

## 外部生态

| 生态              | 接入                                                                                         | 状态                                                                    |
| ----------------- | -------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------- |
| Chrome / Perfetto | `vuna-dev obs run` 产出的 JSONL 直接拖入                                                     | 规范格式                                                                |
| `.cpuprofile`     | `vuna-dev obs convert --to cpuprofile` → 拖进 Chrome DevTools / Perfetto 的 CPU Profile 视图 | 已实现（`nodes` 父链 + `samples`/`timeDeltas`，只吃 `vuna.sample.cpu`） |
| speedscope        | `vuna-dev obs convert --to speedscope` → <https://www.speedscope.app> 打开                   | 已实现（evented profile，`unit:microseconds`）                          |
| 火焰图            | `--to folded` + `flamegraph.pl`（nixpkgs `FlameGraph`）                                      | 已实现（根在前、同名栈合并、按栈名排序）                                |
| Linux perf        | `perf record -g`（调用图）+ 符号归因；产物没有 `.debug_line` / `.vuna` 行表                  | 手动，见 `scripts/dev/obs.sh`                                           |
| gdb               | 未 strip 的产物保留符号：`bt` 给出 mangled 值名，没有 `.vuna` 行                             | 手动                                                                    |

格式边界（改实现时同步改这里）：

- **只换算 CPU 采样**：`vuna.sample.mem` 是分配钩子抽出的分配栈，语义上不是时间轴，
  混进 `.cpuprofile` / speedscope / folded 会把「分配量」与「CPU 时间」加在一起；要看内存
  分配用 `summarize` 的 `samples.mem` 热点表。
- **`Name@file:line` 的拆法**：帧串里第一个 `@` 之前是函数名，之后按**最后一个** `:` 拆
  文件与行号；CDP 的 `url` 是文件、`lineNumber` 是 **0-based**（vuna 侧 1-based，减 1）。
  拆不出来（无 `@` / 无 `:` / 行号非数字，native 的纯 PC 帧就是这样）⇒ `url:""`、
  `lineNumber:-1`。
- **`folded` 的行序**是栈名字典序（不是计数序），这是确定性要求；火焰图渲染器自己会按宽度
  排布，不依赖输入行序。

`perf` / `gdb` / `valgrind` **不在**默认 devShell（避免构建图变重）；`scripts/dev/obs.sh` 在缺工具时
给出可操作提示，`perf record` 需要 `perf_event_open` 权限，Nix 沙箱常拒 ⇒ **perf 路径不进
`checks` 门禁**，只做手动验证。

## 门禁与测试

| 位置                        | 断言                                                                                                                                                                                                                                                                                                                                               |
| --------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `checks/vuna-obs-schema.sh` | `VUNA_OBS=0` 不产任何 trace；`VUNA_OBS=2` 的 `check packages/compiler/vunac-driver` 与 `check packages/shared/base` 各产出一份 trace：`vuna-dev obs validate` 通过、首行是 `ph:"M"` + `schema:"vuna-obs 1"`、`summarize --json` 单行且含 `spans`/`wallUs`；编译器 trace 必须含 `vuna.elab` / `vuna.codegen.check` 两个阶段跨度（插桩被搬掉会失败） |

| `checks/vuna-obs-overhead.sh` | `VUNA_OBS=0` 与不设观测的产物**逐字节一致**（关闭路径不得改变任何输出）；关闭时不写 trace 文件；打开时必须产出（反证）；生成运行时的 `rt_obs_level` / `rt_obs_counter` / `rt_obs_mark` / `rt_obs_span_run` 都以关闭快速路径开头（不在关闭路径读时钟/分配）。**不设墙钟门槛**——绝对性能不可跨机器比，那属于 benchmark |
| `checks.eff-boundary` | 新增探针全部走隐藏原语（零容忍：扫描面内没有 `runPure` 调用点） |
| case 组 `packages/tools/cli/tests/cases/107_obs_*` | 关闭零输出、`mark!` 结构化事件、`validate` 拒绝倒挂、`VUNA_OBS=3` 的 cpu/mem 采样、采样在 `selfExit` / 正常返回两条入口退出路径上都 flush（`107_obs_exit_flush`）、每个采样事件带 `args.domain` 且多 domain 运行能看到 ≥2 个 domain、RSS / 峰值 RSS 正例（>0 且峰值 ≥ 当前）与 `VUNA_OBS_PROC` 指向不可读路径时的 `vuna.mark.mem.rss.unavailable` 降级、`summarize --json` 单行、`convert` 的确定性、产物不含绝对路径且两次编译逐字节一致、warm 状态与冷编译产物一致、wasm 的桩与 thunk 透传 |

回归面（每次改动后）：`vuna fmt <改动>`、`vuna check .`、`sh checks/lib/eff-boundary.sh`、
`sh checks/lib/ir-boundary.sh`、`vuna test packages/tools/cli --filter 107_`；
改到生成产物（`.s` / 运行时）后需要一次自举锚点前进，它随下一次发布完成（`scripts/release/pin-bootstrap.sh`
把 `bootstrap.lock` 指到新产物；锚点只认发布产物，不认从工作树临时构建的二进制）。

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

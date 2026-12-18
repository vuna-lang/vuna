# native 运行时、平台层与 GC

本页覆盖 native 产物**跑起来**依赖的那一层：运行时符号与资源限制、两代 GC、模块布局与
确定性、对象表示与 List 桥接、验证，以及平台层（syscall / 内核布局）的边界。产物形态、
ABI、栈帧与优化 pass 见 [native.md](native.md)；IR 契约见 [../compiler/ir.md](../compiler/ir.md)。

## 运行时符号

`Native.Runtime` 按 `Ir.RuntimeContract` 契约的**符号名**实现子集；符号名（`bi_*` 等）是
跨后端共享的 ABI 名，语义按契约（与 wasm 同一组语义），不在契约之外另立一套：

- `Int`：`add/sub/mul/div`（按 2^64 回绕；除零 trap、`min_int / -1` 回绕）；`bit_and/bit_or/
bit_xor/bit_not/bit_shl/bit_shr`（64-bit 语义；移位计数 `n < 0 || n >= 64` → 0，`bit_shr`
  是逻辑右移）；
  比较返回 0/1。
- `Nat`：饱和加法 / 乘法、下溢到 0 的减法、除零 trap、`natToInt` / `natFromInt` / `natSucc`。
- `String`：`str_alloc`（bump 分配，含长度头）、`str_concat`、`str_eq` / `str_neq`（先比长度，
  再走 `bytes_eq`：8 字节字比较 + 字节尾部）、`str_compare`（公共前缀按 `min(len)` 走
  `bytes_cmp`，相同再比长度）、`str_length`、`str_at`（越界 -1）、`str_substring`（`start` /
  `len` 夹取到 `[0, n]`）、`str_hash`（`h*131+c` 的 64-bit 多项式）、`str_from_int`（含负
  号）、`show_str`（引号 + `\"` `\\` `\n` `\t` `\r` 转义）。
- 调试 / 失败：`debug_on`（恒 0）、`debug_line`（1 参返回 0）、`assert`（成功返回 value，失败
  走 `trap_assert`）、`prim_fail` / `todo`、`trap_msg` / `trap_assert` / `trap_todo`。失败路径
  **不分配**：前缀是 `.rodata` 裸文本，msg 是带长度头的字符串，逐段 `write` 到 stderr 后
  exit 2。
- 入口打印：`print_int` / `print_bool` / `print_str`（栈上 itoa / 原样字节 + 换行）。
- 对象与分配：`alloc`（`rdi` = payload 字节数 → `rax` = 对象地址；尺寸类空闲链 → bump →
  新段，越界 trap OOM）；`alloc_fast` 是同一语义的叶子快入口；16 / 32 字节尺寸类由 `alloc16`
  / `alloc32` 两个**共享叶子**服务（检查 / 空闲链 / bump 只发射一次，分配点只留一条 `call`）；
  `alloc_leaf`（字符串 / Float）在块头上打 `leaf` 标志。分配后代码生成会把尺寸类末尾那几个
  不属于本对象的槽位清 0（见下文 GC）。所有 native 运行时失败都走同一个 `trap_report`：
  `kind`（闭合 `TrapKind`）+ `site`（定义名 / 子系统）+ 至多三个字段；报告首行是 kind 对应的
  错误文本，随后是 `site`、字段、`thread / pc / rsp / rbp`、GC 快照、`gc.bad` 与最多 8 帧
  trace，最后 `exit_group(2)`。新增一种 trap 必须补 `TrapKind`、head/fields 分支与 golden；
  case 无匹配臂（`TrapImpossible`）报定义名、tag、scrutinee 指针与块头（指针在堆内时）；
  OOM / 内存预算报 live / limit / requested；除零报 lhs / rhs；数组越界报 index / length / array；
  未处理 perform 报 effect_key / effect_name；线程 trap 报 limit / live 或 thread / state；
  路径 / 递归报 len / cap 或 path / stack_left；GC 等待超时报未确认工作线程的 wid / gen / ack
  或未停车线程的槽位 / tid / rsp。
- 效应叶子：`@vuna@prim_mrefNew` / `_mrefRead` / `_mrefWrite`（`@vuna@Cell`，单槽对象）、
  `@vuna@prim_eff_print` / `_eprint`（写 fd 后返回字节数）、`@vuna@prim_eff_exit`；预装宿主
  handler 用到的 `@vuna@host@*` / `@vuna@prim_eff_*_host` 名字映射到同一批叶子。
- 进程入参与环境：`_start` 从初始栈拷 `argc` / `argv` / `envp` 到 `.bss`；`getArgs` 走 List
  桥接（不含 `argv[0]`）、`@vuna@host@getenv` 扫 `envp` 的 `KEY=`、`@vuna@host@getcwd`
  （syscall 79）、`@vuna@host@execPath`（`readlink /proc/self/exe`，syscall 89）失败时返回空串
  / `"."`。`@vuna@host@realPath` 逐段拼候选路径用 `readlink` 探测；链接深度上限 40，其它错误
  原样返回入参。
- 时钟与 tty：`effTimeUs`（vDSO `clock_gettime`；找不到退回 syscall 228）、
  `@vuna@prim_eff_sleep`（`nanosleep`）、`@vuna@host@isTty`（`ioctl(1, TCGETS)`，stdout）、
  `@vuna@prim_eff_hostStatus`（读线程块的宿主状态槽）。
- 文件系统：15 个 `@vuna@host@*` 叶子（`tryReadFile` / `tryReadFileRange` / `tryWriteFile` /
  `tryWriteFileAtomic` / `tryReadDir` / `tryIsDirectory` / `tryMakeDir` / `tryMakeDirExclusive` /
  `tryRemoveFile` / `tryRemoveTree` / `tryRename` / `trySymlink` / `fileExists` / `fileMtime` /
  `fileSize`）走 `openat` / `read` / `write` / `lseek` / `fstat` / `getdents64` / `mkdirat` /
  `unlinkat` / `rmdir` / `rename` / `symlinkat`；失败写线程块的宿主状态槽（errno → 码表与
  base 的 `FsError` 一致：ENOENT=1、EACCES/EPERM=2、ENOSPC=3、ENOTDIR=4、EISDIR=5、EEXIST=6、
  其它=9）。`tryReadDir` 返回**字典序** `List String`；`tryRemoveTree` 每层用 8 KiB
  `getdents64` 缓冲，并在分配帧后按**当前线程的**线程块的栈顶检查余量（线程栈与主栈不在同一
  段）——越界 trap `directory tree too deep` 而不是 SIGSEGV；路径拷贝按容量上界检查，超出 trap `path too long`；`tryWriteFileAtomic` 写
  `<path>.<pid>.tmp` 再 `rename`。
- **失败面只有 try 家族**：契约里没有 strict 非 try 叶子。`try_*` 叶子失败时把 errno 直接映射
  成状态码写进线程块的宿主状态槽并返回默认值（原始 errno 不保留，失败文本由状态码决定）；
  库层 `Base.Effect.Fs` 读 `@vuna@prim_eff_hostStatus`，把失败收成 typed `FsError`，
  entry 打印 `vuna: fs: <op> …` 并以退出码 1 结束。
- 进程：`@vuna@prim_eff_runIn` / `@vuna@host@tryRunIn`（父进程**不动 cwd**：子进程在 `execve`
  前自己 `chdir(dir)`，失败经 `pipe2(O_CLOEXEC)` 把负 errno 回传；`fork` +
  `execve("/bin/sh", ["-c", cmd])` + `wait4`；实参按 shell 单引号转义）、
  `@vuna@prim_eff_spawn`（`fork` + `execve("/proc/self/exe", argv)`）、`@vuna@prim_eff_wait`
  （`wait4` 取退出码，被信号杀死按 1）、`@vuna@host@exitOp`。在跑的子进程进 pid 槽表
  （`rt_child_pids`），父进程被 TERM / HUP / QUIT / INT 时由运行时转发、宽限、KILL 后按原
  信号退出（见「资源限制」）。
- spawn 的 argv：先数实参个数与字符串字节总数，再分配一块 leaf arena（指针数组 + NUL 结尾
  字符串池）；`spawn` / `spawnPiped` / `spawnPty` 共用这条路径，不再受线程 scratch 固定容量
  限制，容量不足也不会退化成静默的 127。
- 交互式会话：`spawnPiped` 用两对 `pipe2` 把 stdin / stdout 接给子进程（stderr 继承），
  `spawnPty` 用 `/dev/ptmx` + `TIOCSPTLCK` / `TIOCGPTN` 分配 pty，子进程 `setsid` +
  `TIOCSCTTY` 后把 slave 接到 0/1/2；`execve` 前按 `PATH` 逐段试（`argv[0]` 没有 `/` 时）。
  会话表按 pid 索引（64 槽，独立于运行中的子进程表），`childRead` 用 `poll` + `read`
  （状态槽 0 = 数据、1 = EOF、2 = 超时，pty 的 `EIO` 归 EOF），`childWrite` 循环写满，
  `childClose` 关父进程端 fd，`childResize` 是 `ioctl(TIOCSWINSZ)`。`wait` 之后未读完的
  管道缓冲仍可继续读。
- 未实现的宿主面：net。stdin 的 `@vuna@host@readLine` / `readBytes` 走 `read(0, ...)`。
- 浮点：`float_from_int` / `int_from_float`（截断）/ `float_abs` / `float_sqrt`、
  `float_add/sub/mul/div`、`float_eq/neq/lt/le/gt/ge`；展示走 `Base.Data.Float.floatRender`
  （Vuna 实现，两个后端共用）。
- 数组：`array_length` / `array_get` / `array_set`（COW）/ `array_make`，以及
  `array_from_list` / `array_to_list`。
- 只读数据：`True` / `False` / 换行 / 除零信息 / OOM 信息 / 错误报告前缀，由
  `Native.Runtime.nativeRodata` 提供。字符串 / 浮点字面量由 `Native.Module` 按模块收集成
  `NativeStrLit` / `NativeFloatLit`。
- 契约一致性：`irInlineArity` 声明的 arity 与未实现符号清理由
  `packages/compiler/vunac/tests/RuntimeTable.vuna` 冻结；关闭缺口时同步删掉登记项，否则测试报
  「listed as a gap but implemented」。

- 观测：`@vuna@obs@*` 实现 level 1–2 的叶子事件（mark / counter / span，含 `spanLab`
  的 `args.def`），trace 是 `vuna-obs 1` JSONL，写进 `VUNA_OBS_FILE` 或
  `${VUNA_OBS_DIR}/vuna-<pid>.jsonl`（目录不存在就 `mkdirat`；`O_APPEND|O_CLOEXEC`，
  打开时先写 `M` 头行）。level 首次读 `VUNA_OBS` 缓存，关闭路径是一次整数比较；每个事件
  在进程级行缓冲里拼好后**一次** `write`，写入用 `block_begin_if_parallel` 包住。文本日志
  （`log@on` / `log@emit`）同样只认 `VUNA_LOG*` env：阈值 / scope 首次门控时读入，
  `text` / `jsonl` 行在 `rt_log_state_line` 里拼好后一次 `write`；`VUNA_LOG_FILE`
  首次真正写时打开，失败回退 stderr。native 不解析 `--obs*` / `--log*` argv。打开中的
  span 用 256 个固定槽（token = 槽下标），并发线程竞争时最多丢一条 span，不会写坏内存。
  CPU 采样（`sampleStart/Stop`，`ITIMER_PROF` + SIGPROF）的 handler 原子自增后从
  `ucontext` 取 `REG_RIP` / `REG_RBP` / `REG_RSP`，沿 `rbp` 链把最多 16 帧（叶在前，
  返回地址 `-1`）写进 4096 槽环，并记一次 `clock_gettime(CLOCK_REALTIME)` 作为捕获时刻；
  除这一次 syscall 外不调用、不分配。环写满后覆盖最早的一条（只保留最后 4096 条）。内存采样
  在 `alloc` 入口挂一个全局标志检查，开启时按分配字节数原子累加，每 64 KiB 记一条带捕获
  时刻的带栈样本。`sampleStop` 停表后按捕获 `ts` 归并写出 `vuna.sample.cpu` /
  `vuna.sample.mem`（`args.stack` 是 PC 数组，用 `addr2line -e <bin> <pc>` 归因）与
  `vuna.counter.sample.{cpu,mem}`，再写 `vuna.mark.obs.sample.window.{cpu,mem}`
  （`seen` / `kept` / `first` / `last`）。`mode` 支持 `cpu` / `mem` / `both`。`sampleStop` 还写进程读数：`vuna.counter.heap.words`、
  `vuna.counter.alloc.words`、`vuna.counter.mem.rss_bytes` / `.peak_rss_bytes`
  （读 `${VUNA_OBS_PROC:-/proc}/self/status` 的 `VmRSS` / `VmHWM`；读不到写
  `vuna.mark.mem.rss.unavailable`）。trace 有 `VUNA_OBS_MAX_BYTES`（缺省 64 MiB）硬上限：
  超过后写一条 `vuna.mark.obs.trace.truncated` 并停止写。实现见
  `Vuna.Target.Native.ObsRuntime`，规范见 [observability.md](../tooling/observability.md) O12 / §4.1。

## 资源限制

`_start` 在 `vuna_main` 之前按程序用到的子系统发初始化调用；配置全部来自 env，**不进
代码生成**（同一 IR 的产物逐字节确定）。判定只看已发射的指令：

| 初始化                                            | 何时发                                                                                                                                                                                          |
| ------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `init_stack`（自带栈）                            | 可达函数图里有**真递归**（`call` 边上的环）或间接调用 / 跳转（闭包调用、续延恢复）。尾调用是 `jmp`，不涨栈，不触发                                                                              |
| 堆起点 + `init_mem` + `init_gc`                   | 可达代码引用 `alloc` / `alloc_leaf`，或读写堆指针                                                                                                                                               |
| `init_cpus`                                       | 可达代码引用子进程原语（`spawn` / `runIn` / `wait`）；子进程继承亲和性                                                                                                                          |
| `init_thread_block` / `init_thread_block_scratch` | `init_thread_block` 总是发（`%fs` 基址 + 线程块：宿主状态槽 / cleanup 链 / 线程 id）；可达代码出现 `%fs` 的 scratch 访问时改发 `init_thread_block_scratch`，多一次 8.4 MiB `MAP_NORESERVE` mmap |
| `init_vdso`                                       | 可达代码引用 `rt_now_us`（Clock 族）：扫 auxv 的 `AT_SYSINFO_EHDR`，解析 vDSO 找 `clock_gettime`；找不到保留 syscall 路径                                                                       |
| `init_timeout`                                    | 总是发：`VUNA_NATIVE_TIMEOUT_MS` 对任何程序都成立                                                                                                                                               |

未用到的运行时函数同样不进产物（从 `_start` 做标签可达性裁剪）：纯算术程序的 `runtime.s`
只剩入口用到的打印 / 退出叶子。因此 `VUNA_NATIVE_STACK_MIB` 与 `VUNA_NATIVE_CPUS` 只在对应
初始化发出时生效。宿主 scratch 是**整程序**属性：纯算术 / print-only 程序既不做主线程的
一次 mmap，子线程也不做。

| env                           | 缺省                                                                     | 语义                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
| ----------------------------- | ------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `VUNA_NATIVE_STACK_MIB`       | `512`（线程栈 `64`）                                                     | 自带栈容量（MiB）：启动时 mmap 的私有匿名区，与 `RLIMIT_STACK` 无关；`MAP_NORESERVE`，RSS 只随实际递归深度增长。`0` = 不切换、沿用进程栈；mmap 失败也回落进程栈。子线程栈同一口径，下限 1 MiB                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |
| `VUNA_NATIVE_MEM_LIMIT_BYTES` | 自动：`max(1 GiB, 2 × live(full) + 256 MiB)`，每次整堆回收后按 live 抬高 | **live 堆**上限：分配的预留超过它时先做一次整堆回收，GC 后仍超限才 `memory limit exceeded` + exit 2。显式设置时是硬上限，`0` = 不限                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
| `VUNA_NATIVE_GC_MIN_BYTES`    | `4194304`（4 MiB）                                                       | 回收阈值的下限：回收后阈值 = `max(GC_MIN, live, 上次扫到的栈字节数)`。清扫按 `mapped` 走，下限太小会让每个分配字节被扫多次；4 MiB 下小存活集程序的回收 CPU 时间降 30–40%，RSS 不变                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| `VUNA_NATIVE_GC_PAR`          | `0`                                                                      | 并行标记：`1` 时 full 回收的整堆标记按 worker 分片；缺省串行                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
| `VUNA_NATIVE_GC_PACE`         | `1`（`mapped / 2`）                                                      | 年轻代回收节奏：回收后阈值 = `max(live, mapped >> n, GC_MIN, 栈字节数)`，`mapped >> n` 封顶 256 MiB；`0` = 关                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |
| `VUNA_NATIVE_GC_LOG`          | 关                                                                       | `1` 时向 stderr 打诊断行 `<epoch-us> gc n=… live=… alloc=… cards=… gen=… span=… segs=… mapped=… objs=… gcus=… workers=… sweep=… mark=…`：时间戳与 `VUNA_LOG` 的阶段行同一时钟；`sweep` / `mark` 是本轮的分片方式（`par` 或 `serial_stress` / `serial_workers` / `serial_segs` / `serial_minor` / `serial_paroff`），`workers` 是 worker 数；打开 `VUNA_NATIVE_GC_QUARANTINE` 时行尾另带 `quarantine=<当前隔离块数>`；程序入口（CAF 求值之后、`vuna_main` 之前）与退出各再打一行 `<epoch-us> gcstart total=… n=… gcus=…` / `<epoch-us> gcend total=… n=… gcus=…`，字段是进程累计分配字节 / 回收次数 / 累计回收微秒，两行之差即入口期间的稳态读数（`selfExit` / 退出原语也会写 `gcend`）。`bench/compiler-phases.sh` 按 `VUNA_LOG=info` 的阶段边界给这些读数分桶。用 `--obs-sample` 编译的归因产物另在退出时打印 `alloc <定义>=<次数>`（按分配发生时的当前定义计数） |
| `VUNA_NATIVE_GC_STRESS`       | 关                                                                       | 采样回收探针：`1` = 每次分配前都回收；`N > 1` = 每 ~N 次分配抽样一次、间隔按固定种子 LCG 抖动；`0` = 关。采样模式停用阈值触发。抓漏根 / 漏屏障的调试开关，不是运行模式                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
| `VUNA_NATIVE_GC_NOFREE`       | 关                                                                       | 清扫**不回收**任何块（只标记 / 晋升），区分「过早回收」与「漏标记」                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
| `VUNA_NATIVE_GC_NOPROMOTE`    | 关                                                                       | 年轻代回收不晋升，判定缺陷是否依赖「老代 + 卡片覆盖」                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| `VUNA_NATIVE_GC_CARDS_ALL`    | 关                                                                       | 年轻代回收把每段所有卡片区间都当根扫（minor 变 O(mapped)），判定卡片覆盖是否漏区间                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| `VUNA_NATIVE_GC_WORKERS`      | `auto`                                                                   | 清扫 / 标记的 worker 数（上限 64）。`auto` = `min(sched_getaffinity 核数, 4)`；`0` / `1` = 串行。worker 常驻，主线程是 0 号分片；段数 < max(2×worker, 32) 或 `GC_STRESS` 打开时自动走串行                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
| `VUNA_NATIVE_GC_WAIT_MS`      | `30000`                                                                  | worker ack / STW 停车等待的上限（毫秒）；超时按 `TrapGcWorkerWait` / `TrapGcPark` 报告并 exit 2。`0` = 不限（只用于确知不会挂起的场景）                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
| `VUNA_NATIVE_GC_CHECK`        | 关                                                                       | 清扫后线性审计全局自由链（O(free blocks)）：对齐 / 段边界 / `free` 标志 / 尺寸类 / 2 的幂 / 环；清扫遇到非法块头立即报告。默认关，只用于诊断；合并点的 head/tail 一致性检查不受它控制                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| `VUNA_NATIVE_GC_QUARANTINE`   | `0`（关）                                                                | 死块的**复用延迟**：清扫放出的块先进隔离表，延后 `N`（向上取到 2 的幂，上限 4096）轮回收才挂回尺寸类链。默认关时清扫只多一条标志判断。用来把「块已被复用」型的悬空引用退化成「仍带 `free` 位的块」，让 `GC_CHECK` / trap 报告的 header / flags / 自由链审计命中；块在隔离期间第二个字是回收代数（`rt_gc_count`）。内存上界是 `N` 个死块（`N × 块字节`，大块场景把 `N` 调小），日志 `quarantine=` 报当前隔离块数。只做诊断，不是运行模式                                                                                                                                                                                                                                                                                                                                                                                                                            |
| `VUNA_NATIVE_NO_VDSO`         | 关                                                                       | 跳过 vDSO 查找，`now_us` 走 `clock_gettime` syscall                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
| `VUNA_NATIVE_CPUS`            | `auto`                                                                   | `auto` = min(`sched_getaffinity` 计数, cgroup v2 `cpu.max` 的 `ceil(quota/period)`)，下限 1；`N` = 取前 N 个可用核；`0` = 不动亲和性；只缩小不放大                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| `VUNA_NATIVE_FIBER_SELFTEST`  | 关                                                                       | 堆存在时在线程块初始化后跑栈切换自检（切换次数、堆增量、GC 扫挂起栈、槽复用、perform / resume、嵌套 handler 帧）；失败按阶段 exit 1/7/8。不参与用户程序语义                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| `VUNA_NATIVE_TIMEOUT_MS`      | 不限                                                                     | wall-clock 总超时；`setitimer(ITIMER_REAL)` + SIGALRM；到点先收掉在跑的子进程组，再写 `vuna: runtime error: timeout exceeded` + exit 2；`0` = 不限                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |

- 预算检查在 `alloc` 里分配之前（`live + 已分配 + 本次 > limit` → 先强制整堆回收；GC 后仍超
  才 trap）；`live` 由清扫阶段累计。
- 亲和性是进程级：`fork` / `execve` 后子进程继承；`spawn` / `runIn` 的 env 默认**剔除**
  `VUNA_NATIVE_*`（`VUNA_NATIVE_INHERIT=1` 时原样传），避免子进程继承父进程的预算。
- 超时生效时，`runIn` / `spawn` 的子进程在 `execve` 前 `setpgid(0, 0)` 自成一组，父进程把它
  的 pid 记进 pid 槽表（64 槽、一把 futex 锁）。到点 SIGALRM handler 只在
  `getpgid(child)` 等于该 pid 时 `kill(-child, SIGKILL)` 收整组，否则只 `kill(child,
SIGKILL)`；handler 只用 async-signal-safe 的 `getpgid` / `kill` / `write` / `exit_group`，
  不分配。fork 到子进程进表之间的窗口用 `rt_sigprocmask` 屏蔽 `rt_fork_block` 关掉。
- 未装定时器时子进程留在父进程组，Ctrl-C / 终端作业控制语义不变。
- 第一次起子进程时装上**终止信号转发**（幂等；没有子进程的程序行为不变）：HUP / INT / QUIT /
  TERM 的 handler 先把信号转给 pid 槽表里在跑的子进程（INT 转发 INT，其余转发 TERM），宽限
  0.5 s（25 × 20 ms，每片用 `wait4(WNOHANG)` 收掉已退出的）后仍在的一律 SIGKILL，最后恢复
  该信号的默认处置并重发 —— 进程按原信号结束（`128+sig`），不会留下还在监听的路由层 /
  插件。转发信号与 SIGALRM 共用 `rt_fork_block`：fork 前后屏蔽、子进程 `execve` 前解掉；
  子进程**不**进新进程组，交互插件的终端归属与 Ctrl-C（raw 模式下是字节而非信号）不变。
  handler 只用 async-signal-safe 的 `kill` / `wait4` / `nanosleep` / `rt_sigaction` /
  `getpid`，不分配、不拿锁。
- 口径边界：核数限制**不是 CPU 配额**（要限速用超时）；cgroup 只读 v2 挂载根的 `cpu.max`；
  超时是启动快照。

## GC（两代、逐帧保守扫根，非移动）

实现在 `Native.Gc`，由 `Native.Runtime.alloc` 在预算或阈值处调用 `rt_gc_collect`。

- **块头**：8 字节 `[size | flags]` 放在 payload 之前；`size` 16 对齐，低 4 位是 `mark` /
  `free` / `leaf` / `old`。对象指针 = 块头 + 8。新分配（含复用空闲块）的块不带 `old`，晋升
  或整堆回收存活时置位。
- **段**：段头 48 字节 `[next][end][bump][kind][cards]`，块区从段头之后开始；`rt_segs` 串起
  全部段，`rt_cur_seg` 是当前 bump 段。`cards` 是本段的卡片表（每 512 字节堆区一格，字节置 1
  = 脏）：初始段用 `.bss` 里的静态表，新段在 `alloc` 里随段一起 `mmap`。清扫按段线性走块头。
- **非 GC region 负载**：`Region` 的 `data` 是 `mmap` 的匿名页，不属于任何堆段，GC 的候选判据
  天然忽略；句柄是 `alloc_leaf` 的 3 字块（不扫描、不写屏障）。增长时 mmap 新块 + 复制 +
  munmap 旧块；`finish` 复制出字符串后 munmap，`release` 直接 munmap。
- **尺寸类**：块大小向上取整到 2 的幂（16 B … 64 MiB），清扫把死块挂回对应类的链表，分配先
  弹表再 bump。大于 64 MiB 的块单独占一个段，死块进 `rt_huge_free` 首次适配链。小对象的专用
  叶子（`alloc16` / `alloc32`）同样先弹同尺寸类链表，表空才 bump。
- **隔离（`VUNA_NATIVE_GC_QUARANTINE=N`，只做诊断）**：清扫放出的死块不直接挂回尺寸类链，
  而是按插入序号 `& (N - 1)` 记进 `rt_gc_quarantine_tab`（`N` 向上取到 2 的幂、封顶 4096），
  第二个字写当前回收代数；环满时 `xchg` 挤出的最早条目就地放回（worker 私有链 / 全局表）。
  每轮 `gc_collect` 在清扫之后把「代数 + `N` ≤ `rt_gc_count`」的块挂回全局尺寸类链——块在
  之后 `N - 1` 次回收内不会被复用。所以悬空引用读到的是**带 `free` 位的真块**（而不是
  「已被别的对象复用」的块），`trap_report` 的 `header` / `size` / `flags free`、`GC_CHECK`
  的自由链审计都能定位；块头 + 8 处的第二个字是它被回收时的 `rt_gc_count`（回收代数）——
  块仍在隔离表里时可读，复用后随分配被改写。默认关时清扫只多一条 `rt_gc_quarantine` 判断。
- **尺寸类尾部清零**：对象自己的槽位到块尾还留着几个槽（16 B 类 1 个、32 B 类 3 个、64 B 类
  7 个）。复用空闲块时它们带着上一任租户的机器字，保守扫描会把这些字当指针。所以**分配点**
  （`genAlloc`）在拿到对象后立刻把这些槽清 0；bump 出来的内存是 `mmap` 零页，不必清。
- **根集**：
  1. **栈帧**：沿 `rbp` 链逐帧扫 `[上一帧 rbp + 16, rbp + 16)`，帧内每个机器字都按候选指针
     保守判断；入口 `rbp = 0` 终止。GC 自己的帧也按整帧扫，入口先把通用寄存器（含 `r15`）
     溢进自己的帧。链走完后补扫当前 fiber 的 `[最外层 rbp + 16, fiberCur.hi)`（fiber 入口
     trampoline 帧与 `fiber_switch` 保存的寄存器）；STW 路径已经扫过整段，不重复扫。
  2. `.bss`：cleanup 链头 `rt_cleanups` 与 CAF 求值区 `[rt_caf_begin, rt_caf_end)`。
  3. **线程模式**（`rt_live_threads > 1`）：根集改为 STW——置 `rt_gc_requested`，等全部 live
     线程在 safepoint / `block_begin` 停车，扫本线程 `[rsp, stack_top)`，再按线程表逐个扫
     未结束线程的 `[saved_rsp, stack_top)`。停车 / 恢复的握手顺序固定为 **发布 `state` →
     推进 `rt_thread_event` → 复查 `rt_gc_requested`**；`block_begin` 先写 `saved_rsp` 再写
     `state = 1`。停车等待与 worker ack 等待都有上限（`VUNA_NATIVE_GC_WAIT_MS`，缺省
     30 s）：超时按 `TrapGcPark` / `TrapGcWorkerWait` 报告仍未停车的线程或仍未确认的
     工作线程，不无限挂起。
  4. **fiber 栈段与 handler 帧**：`rt_fiber_tab` 每槽 64 字节（4096 槽），只扫 `state = 1`
     （挂起）的 `[sp, hi)`，并扫槽里的 `handlers` / `cleanups` 两个堆链头；每个槽（含主
     fiber 的 `rt_fiber_main` 静态槽）都作为根扫。每个 handler 的子 fiber 栈固定 512 KiB +
     低页护栏；`fiber_free` 只把槽标成 free，映射留在槽里复用。handler 帧是普通堆对象
     （`ret` / `opH` / `comp` 是 Vuna 闭包，随帧字段扫）。`prim_cleanupPush/Pop` 维护当前
     fiber 的 LIFO；`d_handle` 在弹帧后用 `cleanups_unwind` 执行 abort / 正常收尾留下的
     release。单线程模式下当前栈跨度用 `rt_fiber_cur.hi - rsp`。
     寄存器不是根：跨调用的活值都在调用方的栈槽里（`alloc` 也不保存调用方的 caller-saved 寄存器）。
- **候选判据**：字必须指向某个已注册堆段内、块头 16 对齐且合法、非空闲的 payload 起点
  （块头 + 8）。`Int` / 字节型偶然形似指针只会多留对象（非移动，不会失效）；`.rodata` 字面量
  不进堆，天然忽略。帧内**已死**的槽本来也会被当成根；`Native.Live` 在槽的最后一次读之后写 0
  （只对递归 / 带回边的函数）。扫描跨度是**从 `rsp` 到最外层 `rbp`**：已经返回的帧内存仍可能
  在跨度内，所以「这个函数后面没有 call 了」不能作为省略清零的理由。从不写的槽（帧洞）同样
  会被扫到。`rt_apply` 慢路径的实参是例外：那批实参的根就是调用方槽，含这类调用的基本块整块
  不清。
- **段索引**：段按块区起点排成有序数组 `rt_seg_idx`（每项 `{start, seg}` 16 字节），
  `rt_seg_find` 二分查找 O(log n)。`alloc` 每次建段（bump 扩容 / 超大块）调用
  `rt_seg_index_add` 插入；`_start` 建好初始段后调 `rt_seg_index_init` 重建。写屏障定位段走
  同一个函数。
- **不扫的块**：`leaf`（String / Float，payload 是字节或位型）。
- **候选字的预筛**：`gc_scan_words` 先把机器的地址包络 `[rt_heap_lo, rt_heap_hi)` 读进 `r14` /
  `r15`，每个机器字两次比较就落在外面的直接跳过 `gc_try`。
- **两代**：年轻代回收（minor）只沿根集标记不带 `old` 的年轻代对象，`gc_sweep` 跳过老代块，
  把带 mark 的年轻代块晋升（置 `old`、保留 `leaf`、清 mark）；整堆回收（full）标记全部、
  清扫全部、存活的也晋升。默认每 `gcMinorRunsLimit`（8）次年轻代回收做一次整堆；分配预算
  压线、或年轻代晋升量超过阈值一半时，下一次直接整堆。
- **阈值**：回收后取 `max(GC_MIN, live(full), 栈跨度)`；年轻代另按 `mapped >> pace`（封顶
  256 MiB）。`live(full)` 是**上一次整堆回收**的可达字节，不是本次回收刚算出的 `live`：年轻代
  回收的 `live` 还会把老代里尚未整堆回收的不可达块算进去，拿它定阈值等于把「这次没清掉的垃圾」
  变成下一轮允许累积的垃圾量——阈值随堆高水位自我抬高，涨到 GB 级后每轮都多留一份垃圾，RSS
  再也不回落。自动预算（`2 × live + 256 MiB`）同理用 `live(full)`。清扫成本是 O(已映射段)
  而不是 O(live)，所以阈值不能小于 live。非移动、不压缩。
- **写屏障与卡片**：`rt_write_barrier`（`rdi` = 被写对象）在老代对象被写时，找到它所在的段、
  把 `[对象 - 块区起点] >> 9` 那一格卡片置脏。年轻代回收在扫完普通根之后逐段遍历卡片表：
  脏卡片清 0，并把该卡片覆盖的 512 字节当额外根保守扫一遍。卡片按段分配、容量随段走，所以
  没有固定容量上限。可变点只有 `@vuna@prim_mrefWrite` 与 `insert_sorted` / `sort_list` 的原地
  改接；**构造器 / record / rec upd 的字段写入也走屏障**（构造中途晋升时把块跨越的所有卡片
  置脏），闭包字段在分配后立刻写入、之间没有分配点时不发屏障；数组是 COW、record 不可变，
  都不需要屏障。
- **动态实参**：`rt_apply` 慢路径把实参压成调用栈数组；同一批值在调用方的实参槽里各有一份，
  整帧保守扫会把它们留住。
- **标记栈**：首次 GC 时 `mmap` 1 MiB，溢出翻倍并拷贝；GC 内部只用 `mmap`，不走 `alloc`。
- **结构性损坏的可见性**：清扫遇到 `< min` 的块头不再静默跳过整段，而是把
  `kind / wid / header / blk / seg / class` 记进 `rt_gc_bad_head`；`GC_CHECK` 打开时立即
  报 `gc bad block header` 并 exit 2。并行清扫合并前检查每个非空私有链的 head / tail：
  指针在堆包络内、8 对齐、tail 的 next 为 0、头块带 `free`。`GC_CHECK` 再审计全局自由链，
  失败报 `gc free list corrupt`。`trap_report` 在同一次运行里会带上已记录的
  `gc.bad: kind=… count=… class=… wid=… header=0x… blk=0x…`。

**可观测性**（规范见 [../tooling/observability.md](../tooling/observability.md)）：
`@vuna@obs@*` 的叶子和高阶 span 都由 `Vuna.Target.Native.ObsRuntime` 实现，见上节
「观测」；native 产物上 `VUNA_OBS` 生效。

## 线程并行的堆结构

线程（`Base.Thread`）与共享堆 + 全停回收的交界：**work 按线程切，而堆和回收器是进程级单例且
全停**，所以线程数只增加协调与并发存活集，不增加回收吞吐；进程分片能立即提速，是因为它把堆 /
回收器 / 锁都变成每进程一份。同一份负载（lint 本仓 755 文件、热状态、12 核）实测：1 进程 1 线程
18.1 s、4 线程 26.7 s、8 线程 34.7 s，4 进程 11.0 s；累计分配 15.3→20.9→25.2 GB，单轮回收
13.0→26.0→44.9 ms。

多线程存在时（`rt_thread_count != 0`）分配走线程本地缓冲区：线程块持有 nursery 段
`[cur, end)`（偏移 160 / 168 / 176）；尺寸类链空时 `tlab_refill` 从本线程段切块，段用完用
`tls_seg_take` 取 1 MiB 新段并登记到 `rt_segs`；>4 KiB 走共享尺寸类链，>64 MiB 走 huge 链；
线程退出时 `thread_cache_flush` 把缓存倒回共享链、段留在 `rt_segs` 复用。单线程与 GC 期间
（`rt_alloc_gate`）仍走全局 bump。

回收仍是共享的两代 mark-sweep（见上）：任何线程触发都停掉所有线程，一轮成本是「所有线程栈 +
全部存活对象」，没有「只收本线程段」的路径。跨线程边界只有 `spawn`（借用父线程只读图，父线程
`join` 阻塞）、`join`（结果经线程对象返回，不搬段）、`detach`（退出走 cache flush）；工作线程
不得把 nursery 指针写进共享可变对象（`MutRef` / 可变容器本来就不是线程安全的）。

运行期机器码由**编译该程序的那个编译器**发射：插件与产品二进制用锚点的运行期，这层分配结构只在
用本源码构建的编译器（`src-vunac` / `stage1`）编出的程序里；原生夹具（`105d_native_gc_threads_many`、
`94_eff_par_map`）直接覆盖它。被观测对象是编译器自己的实验（反汇编编译器二进制）要用 stage2，
见「验证」。读数：`VUNA_LINT_WORKERS=N VUNA_NATIVE_GC_LOG=1 vuna-lint lint .`，
进程分片对照按目录切四份、各 `VUNA_LINT_WORKERS=1`。

## 模块布局与确定性

- `Native.Model`：寄存器 / 操作数 / 指令 / 函数 / 程序 + `NativeErr`。
- `Native.Abi`：参数寄存器、栈槽偏移、frame 对齐、字符串头大小、堆大小与标签、prologue /
  epilogue、稳定命名（函数 / 运行时 / 字面量 / 内部 label / 数据标签）。
- `Native.Pal`：**平台面**——syscall 号、syscall 参数常量、内核结构布局、errno 码表。与
  `Abi` 的分界：Abi 是架构（换架构要改），Pal 是内核接口（换内核 ABI 只改这里）。
- `Native.Frame`：一个函数的栈帧布局（槽数、槽类、来参区间、保存寄存器、xmm 常驻槽）与
  入口事实（槽由哪个 ABI 参数寄存器绑定、帧是否会被再次进入）。发射器往这个值里追加槽；
  封帧之后 `nfFrame`、后段 pass（`Live` / `Regs`）与栈图都从它读，布局不再是发射顺序的
  隐式产物，`Regs` 的恒等提升与 `Live` 的死槽清零也不再回头扫描产出的指令。
- 帧槽是**句柄**（`Native.Frame.Slot`）：构造子不导出，只有 `allocSlot` 发句柄，所以发射器
  写不出「指向本帧之外的槽」（`SlotRef 99` 不再是表达式）。句柄在构造点擦除成偏移
  （`nativeSlotOff`），指令面仍是 `Native.Model.Instr`——后段 pass、渲染与 `Verify` 看到的是
  擦除后的码。为什么不按 `slots` 参数化：`Fin slots` 要求槽数先于 body 存在（槽数是发射的
  产物），`Slot s` 式的 phantom 也带不进来（`record` 不能带类型参数，而 `FGen` 必须带走句柄表）。
- `Native.Module`：`IrProgram` → `NativeProgram`（可达性、入口、栈槽、按模块切分的字面量池、
  模块内 `.L` label 编号、fuel）。
- `Native.Render`：`NativeProgram` → `.s` 文件集（`runtime.s` + 每模块一个文件；固定段顺序、
  缩进、一条指令一行、八进制转义字节）。
- `Native.Plugin`：入口能力告警（`entryCapabilityWarnings`）；`--target native` 的代码生成由
  `Native.Module` / `Native.Render` 在编译器进程内完成；不 import Core / Elab / Intrinsics。

每个文件固定布局：`.intel_syntax noprefix` → `.rodata` → `.bss`（只在 runtime）→ `.text` →
`.note.GNU-stack`。名字由 Vuna 全限定名派生（`vuna_<escaped>`、`rt_<name>`、
`vuna_<owner>_lam<n>`），不按位置编号；`.L<n>` 与 `.Llit_<n>` 是**文件局部**符号，编号在模块
内累加——模块文件之间可以重号，改动一个模块不会让其它模块的标签重编号。跨文件引用的函数 /
数据标签一律 `.globl`。

依赖方向：`Target.Native.*` 不得 import `Core` / `Elab` / `Intrinsics` / `Target.Wasm`。
`checks.ir-boundary` 保留形状与正向断言（`Native.Module` 必须 import `Ir`）。

平台面的守卫：`checks.vuna-native-surface` 把 `Runtime` 的 syscall 站点、`.bss` 宿主缓冲尺寸
与内核路径摊平成 `checks/data/native-surface.baseline`，平台知识的变化在 diff 里显形；
确认改动后用 `sh checks/native-surface.sh --record` 重录基线（不手改）。

## 验证

- **运行期生成器**：`Native.Gc` / `Native.Runtime` 发射的是「编译该程序的那个编译器」的运行期：
  `src-vunac`（含 `-debug`）与 `stage1` 编出的程序已带新运行期，但它们自己二进制里的例程仍由
  stage0（锚点）发射。观测对象是编译器本身时（反汇编、编译器自己编大仓的 GC 行为）只用 stage2：

  ```console
  nix build .#src-vunac-stage1 --out-link result-stage1
  nix build .#src-vunac-stage2 --out-link result-stage2
  diff result-stage1/runtime.s result-stage2/runtime.s   # 运行期生成器的差异
  objdump -d result-stage2/bin/vunac --disassemble=rt_gc_collect
  ```

  `result-stage1` 是同源对照（运行期来自锚点）；`result-stage2` 里没命中，说明产物不是打了补丁
  的源码构建，不能据此判断补丁无效。

- `packages/compiler/vunac/tests/cases/105*_native_*/case.toml`（e2e）：按主题拆成六个 case
  ——`105a_native_shape`（产物形状 / label / 确定性 / trap 文本 / arena / 栈传参）、
  `105b_native_effects`（动作入口 / 宿主 handler / 续延 / abort / `--no-compile`）、
  `105c1a`–`105c3b_native_host`（宿主效应 / 进程边界 / 资源限制）、`105d_native_gc`（GC /
  大块 / 卡片表）、`105e_native_tco`（尾调用 / 闭包 / 标量 / 浮点）、`105f1a`–`105f3b_native_artifacts`
  （文件集 / 增量 / 失败面）。
- GC：9y 高 churn 低存活集在 1 MiB live 预算下跑完、9z `GC_STRESS` 下续延 + List + 字符串输出
  不变、9aa GC 的 env 开关不影响产物；9t 锁「live 超限才 trap」；
  `105d_native_gc_quarantine` 锁隔离开关（`quarantine=` 字段 / 容量上界 / 并行清扫分片 /
  采样回收下行为不变），`checks.vuna-obs-schema` 在 PR 口径下用当前源码的编译器跑同一组断言。
- 尾调用：9ab 互递归 400 万层、9ac 9 参自递归 100 万层、9ad 三种尾位置各 30 万层，都在默认
  8 MiB 栈上跑完；9ae 断言「来参区不够」时是 `call` 而不是 `jmp`；9ag 带尾调用的产物两次
  编译逐字节一致。
- 宿主层（fs 写读 / 原子写 / 目录排序 / stat / rename / symlink / 递归删除、argv / env / cwd /
  execPath、clock / tty、bracket、runIn / spawn / wait）由 105 的 9o–9s 覆盖；超时收尾由
  9u–9u4 覆盖；spawn 的多实参 argv 由 9u5 覆盖；部分应用的实参根由 9u6 覆盖。
- 浮点字面量：9ao 断言产物里有 `.double` 常量且两后端读数一致（长字面量 + `-0.0`）；9ao2 断言
  超出 double 范围的整数部分改写成 `.double inf` 并打印 `inf`。
- 死槽清零（`packages/compiler/vunac/tests/Live.vuna`）：锁「最后一次读之后写 0」、回边上的读让槽
  保持活跃、非递归无回边的函数不付成本、含 `rt_apply` 的块整块不清、死存储被删。
- 共享语义（算术 / 字符串 / data / record / List 桥接 / 闭包 / 高阶 API）由 suite 的
  `pure-cross` 分类对拍两个后端（native 与 wasm 同夹具交叉跑）。
- 指令选择与窥孔：`packages/compiler/vunac/tests/Select.vuna` 锁序列形状与边界；
  `RuntimeTable` 锁内联计划与 `nativeRtTarget` 的标签一致。
- 工具链：`cc` 缺失时 case 的第一条观测明确失败；e2e 的工具集
  （`nix/lib/systems.nix` 的 `nativeTools`）提供 `cc` 与 binutils。

## 对象表示与 List 桥接

List / record / 用户 `data` 共用同一套对象布局（`[tag]` + 8 字节字段；变体按构造子自身 arity
分配）；桥接的四个符号没有专用表示，它们只是这套对象上的生产 / 消费函数：

- 四个符号在 IR 里是 `IrApp (IrRt sym) args`（`irInlineArity = 0`），arity 由
  `Native.Runtime.nativeRtValueArity`（按 `IrRtSym` 穷尽）给出、标签由 `nativeRtTarget` 映射。
- `strUnpack` 每个字符一个 cons cell，`split` / `lines` 反复调用会快速消耗堆；因此堆是
  可增长 arena（越界 `mmap` 新段，旧段不回收）。
- 门禁在 Lowering（`CG_ListBridgeRequired`）：没有 canonical `List` 族的程序根本走不到桥接
  符号，后端不需要再判一次。

**不要用索引扫描（`strAt` + fuel）自写 native 文本函数绕过桥接**：那会与
`Base.Data.String` 语义分叉。

## 平台层

native 不依赖 libc：平台面（`Native.Pal`）的 syscall 号、站点、内核结构与 errno 码表摊平在
`checks/data/native-surface.baseline`，可直接读。

- **内核面**：进程与入口（`exit` `fork` `execve` `wait4` `kill` `setpgid`…）、文件系统
  （`openat` `read` `write` `newfstatat` `getdents64` `mkdirat` `unlinkat` `rename`…）、环境
  （`getcwd` `chdir`）、内存与时钟（`mmap`、vDSO `clock_gettime`、`nanosleep`）、终端与信号
  （`ioctl` `rt_sigaction` `setitimer` `sched_getaffinity`…）。布局知识：`struct stat`（144 B）、
  `dirent64`、`PATH_MAX` 4096、`cpu_set_t` 128 B、`timespec` / `termios` / `itimer` 与 errno 表。
- **nolibc 级垫片**，不是重写 libc：没有 `malloc` / stdio / `printf` 格式引擎，`memcpy` 用
  `rep movsb`，`abort()` 换分类 trap；`errno` + 返回值换成线程块状态槽 + `try*` 默认值。
- **买到的**：表示权归编译器（Int 宽度、字符串长度头、闭包布局、GC 死槽清零），静态零依赖单
  文件 ELF，`.s` 逐字节确定。**代价**：平台矩阵自己承担（只有 x86-64 Linux），错误契约与安全
  边界手写，入口 `_start` 自己搬 `argc` / `argv` / `envp`。静态 glibc 会把最小程序拉到约
  780 KB；性能差距在噪声级（只在内例程上可测，`bytes_eq` / `bytes_cmp` 已用 8 字节字比较）。
- **不变量**：平台知识只出现在 `Native.Pal`，`Native.Runtime` 只按名字消费；`try*` 可静默返回
  默认值 + 状态码，**其余宿主符号失败必须显式可见**（native trap + exit 2，wasm trap）。
  `checks.vuna-native-surface` 守这两条。

## 相关阅读

- 产物、ABI、栈帧、优化 pass 与 IR 支持面：[native.md](native.md)
- `src-vunac` 构建与 conformance：[native-selfhost.md](native-selfhost.md)
- IR 契约与效应机器：[../compiler/ir.md](../compiler/ir.md)
- 原语语义：[../language/primitives.md](../language/primitives.md)
- 观测规范：[../tooling/observability.md](../tooling/observability.md)

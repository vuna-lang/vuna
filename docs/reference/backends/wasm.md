# wasm 后端

本页覆盖 wasm 后端：产物与外部工具链、WasmGC 值表示、IR 支持面、运行时符号、能力矩阵、
引擎 / 宿主分层与插件形态。IR 契约见 [../compiler/ir.md](../compiler/ir.md)，效应机器的
IR 侧事实见 [../compiler/ir.md](../compiler/ir.md) 的「效应机器」一节。

## 形态与能力面

- 端到端工作；浏览器 / 边缘受限后端，**不承担自举**（没有 wasm 版编译器产物、也没有 wasm
  侧的自举链，也不跑 `backend-check`）。`--target wasm` 只作为产品产物与跨后端语义对拍的目标。
- 能力面：Int / Nat / String / Bool / Float；`let` / `if` / 用户 `data` / record / 通用
  `case`；饱和顶层调用、eta 展开与多参柯里化闭包（`$clo` + `(elem declare func ...)`，
  应用逐实参 `call $rt_apply`）；内建饱和应用；结构化比较 `bi_lt/le/gt/ge_str` /
  `bi_lt/le/gt/ge_bool`（`$rt_compare`）；`main : Eff r a` 与 handler（走显式效应机器
  `@ir@m@*`：续延只返回 `Control`）；WASI preview1 宿主层（fs / env / args / clock）。
- 后端没有实现的运行时符号在 IR 校验阶段拒绝（`CG_RuntimeSymbolUnsupported`）；其余未实现
  的宿主操作在运行期显式失败（不伪造结果）；符号表外的原语在引用点拒绝。
- 实现入口：`Vuna.Target.Wasm.{Model,Instr,Types,Runtime,Module,Render}`，插件入口
  `Vuna.Target.Wasm.Plugin.runPlugin`；编译器侧驱动是 `Vunac.Driver.Target`。

## 产物与工具链

- **canonical 产物是 WAT 文本**（`main.wat`）；`.wasm` 不手写、不进 Git，由两段外部工具生成：
  `wasm-tools parse main.wat -o main.wasm` 汇编，再由 `wasm-opt`（binaryen）优化（两个工具的
  版本都由 Nix 固定）。
- `vuna compile <ENTRY|PKG-DIR> <OUT> --target wasm` → `<OUT>/main.wat`。
- `vuna pack <PKG-DIR> --target wasm --out <OUT>`：写 `<OUT>/main.wat` + `<OUT>/build.sh`，
  并跑 `build.sh`（汇编 → 优化）产出 `<OUT>/main.wasm`（工具缺失 / 失败即 exit 1，不静默留
  半成品）；`--no-compile` 只写 WAT + `build.sh`（脚本本身仍包含汇编与优化两步）。
- `--wasm-opt N` 选 binaryen 优化级别（`N` 取 0..3，默认 3；`0` = 只汇编、不优化）。
- `--target` 取值校验在 CLI 解析层（`native|wasm`），未知目标是用法错误（exit 2），
  不回落到其它后端。
- 执行宿主是仓库自带的 Node/V8 宿主（`wasm-host/run.mjs`，宿主层 `wasm-host/host.mjs`，
  浏览器复用同一份 `host.mjs`）：产物不含 wasm stack-switching 类型与指令，默认配置的引擎
  即可直接运行。handler 运行时由显式效应机器的一个循环派发续延；尾位置 resume 不压
  `msCtx`。
- 工具链是**构建期 / 测试期外部工具**，不在编译器闭包内（与 native 侧 `cc` 同构）：
  `nix/lib/systems.nix` 的 `wasmTools`（`wasm-tools` + `binaryen`）；执行用的 Node 在
  `e2eTools` 里。

### wasm-opt 阶段

`build.sh` 的两段固定顺序：先 `wasm-tools parse main.wat -o main.wasm`，再
`wasm-opt <flags> -g -O<N> main.wasm -o main.wasm.tmp && mv main.wasm.tmp main.wasm`。
**只作用于 `.wasm`**：`main.wat` 仍是 canonical 产物，也是 artifact 树统计的唯一文本产物；
`.wasm` 字节随优化级别变化。

- 特性开关固定为 `--enable-gc --enable-bulk-memory --enable-tail-call --enable-reference-types`。
  **`--enable-bulk-memory` 必需**：模块用被动数据段（`array.new_data`），缺它时 binaryen
  校验直接失败。
- `-g` 保留 name section，`node --cpu-prof` 仍能解析 `$f_*` 符号；去掉 `-g` 会让 binaryen
  剥掉所有 custom section。
- 优化在**驱动层**执行，不在插件内：`vuna-target-wasm` 只写出 WAT，`wasm-tools parse` /
  `wasm-opt` 都由驱动层调 `build.sh` 跑。
- 默认集合就是 `-O3`；额外 pass（`--gufa`、`--closed-world`、`--type-ssa`）没有可测收益。
  `-O3` 对定义数大的模块很慢（单个巨型 `_start` + 上千个零参 CAF 的用例），需要绕开时用
  `--wasm-opt 2`。读数见 [../tooling/performance.md](../tooling/performance.md)。
- `-O3` 会重写控制流（尾调用折叠），断言产物形状时不能假设固定的 `return_call` 计数；
  默认内联会改变栈深（`hashmap` 是栈敏感性回归用例）。**量后端自身的优化（表示相关工作）
  要用 `--wasm-opt 0` 或关内联的变体作对照**，否则 binaryen 会掩盖效果。

## 数据表示（WasmGC）

**局部与表达式**统一是 `anyref`（装箱形态）；**自递归的标量函数**在 ABI 层特化，函数体内部
仍按装箱生成。取值类型：

| Vuna          | wasm                                                                                                                    |
| ------------- | ----------------------------------------------------------------------------------------------------------------------- |
| Int / Nat     | `(struct (field i64))`，64 位语义（按 2^64 回绕 / 逻辑移位 / 除零 trap）                                                |
| Bool          | `i31`（`ref.i31`）                                                                                                      |
| String        | `(array (mut i8))`；字面量 `array.new_data $str $d0`                                                                    |
| 数组          | `(array (mut anyref))`；不可变（`arraySet` 复制整块再写），越界 trap                                                    |
| 变体 / record | `(struct (field i32 tag) (field anyref ...))` / 纯字段 struct                                                           |
| 闭包          | `(struct (field (ref $ft)) (field anyref env))`，`$ft = (func anyref anyref (result anyref))`；多参 lambda 创建时柯里化 |

零参 `IrLam []` 不构造闭包：直接在该引用点内联求值。捕获是创建时把当前作用域里的 binder
全量拷进 `$env` 数组（与 native 同策略），闭包应用经 `$rt_apply` 逐个实参进行。

**标量函数 ABI**：`defIntAbiArity` 判定——**自递归**、且运行时签名是「arity 个 `IrTyInt`
参数 + `IrTyInt` 结果」的定义，用 `(param i64 ...) (result i64)` 发函数。参数在入口装箱成
anyref 局部，结果位置按未装箱整数生成、直接落在 `i64` 上；装箱 / 拆箱都发生在**本帧内**，
调用边界上只有 `i64`。判据来自 `Ir.Kinds` 的类型 → kind 映射（`irTyFunSplit` + `irKindOfTy`）。
非自递归的叶子函数**不**特化。装箱调用方调标量函数时，调用点逐实参拆箱、返回值装箱，
**不发** `return_call`（两边结果类型不同），跨 ABI 的尾调用退化成普通 `call`；同一 ABI 内的
自递归仍是 `return_call`。

## 模块布局（稳定 diff）

- 名字稳定：`$t_<watName family>`、`$f_<watName>`、`$g_<watName>`、`$d_<N>`，由 Vuna 全限定名
  派生，**不按位置编号**；`$d_` 只用于数据段；运行时函数 `$rt_*`；闭包函数 `$lam<n>`
  （模块内单调递增）。
- 固定顺序：types（基础类型 → 按声明序的族）→ tags（泛型 `$eff`）→ imports（WASI preview1）
  → memory（4 页 = 256 KiB，导出 `memory`）→ globals（`$g_cleanups` / `$g_hostStatus` → 零参
  定义）→ functions（Runtime → `$rt_compare` 与字符串 / 数组比较 → List 桥接 → 用户函数 →
  `$lam<n>` → `_start`）→ elements → data → exports。
- elements 是 `(elem declare func ...)`：闭包函数按创建顺序，末尾固定追加 `$rt_effThunk` /
  `$rt_effResumeClo`。
- 缩进固定 2 空格、一条指令一行；行宽上限 100 列，超长字符串按 24 字节分块为相邻字面量。
- 同一 IR 的 WAT 字节确定；`.wasm` 只保证行为（字节依赖 `wasm-tools` 与 `wasm-opt` 版本）。
- 局部变量编号只在**函数内**递增（`$l<n>`）；每个函数生成前局部表清零（`beginFuncScope`）。
  参数是 `$p<n>`，`case` 的 scrutinee 槽是 `$sc0`。

## IR 支持面

从 `IrEntry.irEntryMain` 沿 `irDefDeps` 收集**可达**定义，只生成可达函数与可达全局；
不可达定义即使含不支持构造也不拒绝（与 native 同策略）。

| IR 节点                                           | 当前                     | 说明                                                                                                                                                                                                             |
| ------------------------------------------------- | ------------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `IrVar` / `IrInt` / `IrBool` / `IrCast` / `IrStr` | 支持                     | 字符串字面量进 `$d0` 池，空串走 `array.new_default`                                                                                                                                                              |
| `IrGlobal`                                        | 支持                     | arity 0 读全局；arity > 0 作值引用时 eta 展开成柯里化闭包                                                                                                                                                        |
| `IrLet`                                           | 支持（≤1 运行时 binder） | 多运行时 binder（boxed case 降级）拒绝                                                                                                                                                                           |
| `IrIf`                                            | 支持                     | 条件 `ref.cast i31` + `i31.get_u`；两臂**顺序**生成，合并局部表 / 闭包函数 / elem 表                                                                                                                             |
| `IrApp`                                           | 支持                     | 饱和顶层调用；部分应用、高阶与函数值走闭包（逐实参 `call $rt_apply`）；立即单参 lambda 应用走直接 `local.set` 快路径                                                                                             |
| `IrLam`                                           | 支持                     | 作为值 → `$clo`（code + 捕获 env）；多参 lambda 创建时柯里化为嵌套单参闭包；零参 lambda 直接内联                                                                                                                 |
| `IrNatCase`                                       | 支持                     | `sc == 0` 二选一；succ binder = `sc - 1`（重新装箱），catch binder = `sc`                                                                                                                                        |
| `IrRtApp`                                         | 支持白名单               | 参数左→右；`&&` / `\|\|` 短路在 Lowering 已降成 `IrIf`                                                                                                                                                           |
| `IrConcatMany`                                    | 支持                     | 左折叠到 `$rt_strConcat`                                                                                                                                                                                         |
| `IrRt`                                            | 支持                     | `RtValue` 直接内联；`RtFunc` 作值 eta 展开成闭包；符号表外的符号在引用点拒绝                                                                                                                                     |
| `IrCtor` / `IrProj` / `IrRecUpd` / `IrCase`       | 支持                     | WasmGC struct：变体 `(field i32 tag) (field anyref...)`；record 纯字段（构造走 `IrCtor`）。空 `case`（无分支）报 `non-exhaustive case in <定义>: tag=<tag>`（`$rt_failStr` + `unreachable`），不裸 `unreachable` |
| Float                                             | 支持                     | `$float` struct + f64 指令；比较按 IEEE 语义；展示走 `Base.Data.Float.floatRender`                                                                                                                               |
| Eff thunk / 可变单元                              | 支持                     | `Eff` 就是 thunk（`MkEff` 与 `case` 恒等展开，不分配）；`@vuna@Cell` 是长度 1 的 `$arr`                                                                                                                          |
| Effect handlers                                   | 支持                     | 泛型 tag + `resume` / `suspend`；key/name 不匹配时转发外层                                                                                                                                                       |

- 入口：`main` 必须是零参值；`main : Eff r a` 支持——入口按 `irEntryHandlersOf` 预装 base
  内建效应的 `run*Host`（清单见 `Vunac.Base.Intrinsics.builtinEffects`），再用 `runMain`
  执行后展示。入口 show 接受 `@ir@showInt` / `@ir@showNat` / `@ir@showBool` / `@ir@showStr` /
  `@ir@showFloat` 与 `IrGlobal @vuna@main_show`（非内建结果类型的 `Show` 入口，普通函数调用，
  返回值按 String 打印）；其它形态在生成期拒绝。`--no-print` 不打印，仍求值。
- **零参定义**在 `_start` 里按依赖序初始化进全局；**饱和函数**（arity > 0）生成 `$f_<name>`
  并被 `call`。
- **尾调用**：函数体统一按尾位置生成（效应机器合成的 lambda 依赖这一点）；结果位置直调发
  `return_call $f_<name>`，闭包的最后一次应用发 `return_call $rt_apply`。零参定义在 `_start`
  内联求值，`genDefInit` 用 `stripTail` 去掉该上下文的标记。

## 运行时符号

`Wasm.Runtime` 按 `Ir.RuntimeContract` 契约的**符号名**实现子集；`bi_*` 这类符号名是
跨后端共享的 ABI 名，语义按契约（与 native 同一组语义），不在契约之外另立一套：

| 组                           | 已实现                                                                                                                                                                                                                                                                                                                                                      |
| ---------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Int                          | `+ - * /`（按 2^64 回绕；除零 → `$rt_failStr` + `unreachable`）、`bitAnd/Or/Xor/Not/Shl/Shr`、`bi_eq_int` / `bi_neq_int` / `bi_lt_int` / `bi_le_int` / `bi_gt_int` / `bi_ge_int`、`&&` / `\|\|`                                                                                                                                                             |
| Nat                          | `@ir@natSucc`（饱和）、`natAdd` / `natSub` / `natMul` / `natDiv`（饱和与截断语义）、`natToInt`（恒等）/ `natFromInt`（负数钳 0）                                                                                                                                                                                                                            |
| String                       | `++`（`array.copy`）、`strFromInt`、`strShow`（引号 + 转义，两遍扫描先定长度）、`strLength`、`strAt`（越界 `-1`）、`strSubstring(start, len, s)`（钳位后复制）、`strHash`（`h*131+byte` 的 64-bit 多项式）、`bi_eq_str` / `bi_neq_str`、List 桥接 `strUnpack` / `strPack` / `strConcatMany` / `strSubstTemplate` / `arrayFromList` / `arrayToList`          |
| 结构化比较                   | `$rt_compare` 给三向 i32（`-1` / `0` / `1`），`bi_lt/le/gt/ge_str` / `bi_lt/le/gt/ge_bool` 包装成 Bool。分派按运行时类型；`null` 参与排序；分派末端与不可比的值对走 `$rt_cmpTrap`（exit 2）                                                                                                                                                                 |
| 入口 / 诊断                  | `@ir@showInt` / `showNat` / `showBool` / `showStr`、`prim_erase`、`assert`、`prim_fail`、`todo`                                                                                                                                                                                                                                                             |
| 宿主（WASI preview1 import） | `fd_write`（经 `$rt_writeChunked`，每次 ≤64 KiB）、`fd_read`、`fd_close`、`path_open`、`path_filestat_get`、`path_create_directory`、`path_remove_directory`、`path_unlink_file`、`path_rename`、`fd_readdir`、`environ_get` / `environ_sizes_get`、`args_get` / `args_sizes_get`、`clock_time_get`、`proc_exit`                                            |
| 宿主叶子（`@vuna@host@*`）   | `tryReadFile` / `tryWriteFile` / `tryWriteFileAtomic` / `tryReadDir` / `tryIsDirectory` / `tryMakeDir` / `tryMakeDirExclusive` / `tryRemoveFile` / `tryRemoveTree` / `tryRename`、`fileExists` / `fileSize`、`getenv` / `getcwd` / `execPath` / `realPath`（恒等）/ `getArgs`、`print` / `exitOp`、`newRef` / `readRef` / `writeRef`、`isTty`（恒 `False`） |
| 运行期降级（trap）           | `trySymlink`、`tryReadFileRange`、`sleep`、`readLine` / `readBytes`、`runIn` / `spawn` / `wait`；`fileMtime` 状态置不可用（`FsOp.FileMtime` 得 `Nothing`）                                                                                                                                                                                                  |
| 硬拒绝（IR 校验）            | Mutex / Condvar / Atomic / Sched 家族：`CG_RuntimeSymbolUnsupported`，不生成产物                                                                                                                                                                                                                                                                            |
| 其它                         | `arrayEmpty`；`@vuna@log@on` / `@vuna@log@emit`（文本日志，按 `VUNA_LOG*` 写 stderr / `VUNA_LOG_FILE`）；obs 叶子桩                                                                                                                                                                                                                                         |

契约 ↔ 表的一致性（`irInlineArity` 的 arity、未实现符号清单）由
`packages/tools/target-wasm/tests/RuntimeTable.vuna` 冻结。

- **运行时错误报告**统一为 `vuna: runtime error: <msg>\n`（stderr，exit 2），与 native 报告器
  同形；`assert` / `todo` 分别加 `assertion failed: ` / `TODO: ` 前缀。
  `rt_failStr` 是唯一的失败出口。
- 位运算是 `IrRtApp`（`irInlineArity` 用内建名 `bitAnd`…）：`bitShr` 是逻辑右移。
- 浮点展示不是运行时符号，走 `Base.Data.Float.floatRender`（两个后端共用）；Lowering 把
  `strFromFloat` 改写成该定义，入口 `@ir@showFloat` 也直接调到它。
- **浮点字面量**直接发 `f64.const <源码文本>`：十进制 → double 的舍入由汇编器按 IEEE 完成，
  `-0.0` 直接得到负零。超出 double 范围时改发 `f64.const inf` / `-inf`；这条改写判据在
  `Ir.FloatLiteral`（native 的 `.rodata` `.double` 常量池共用同一份）。
- 数组：`$rt_arrayLength` / `$rt_arrayGet` / `$rt_arraySet` / `$rt_arrayMake`；越界走
  `$rt_arrayOob`（`Invalid_argument("index out of bounds")` + exit 2）。
- Console 的 `@vuna@prim_eff_*` 变体（`_print` / `_eprint` / `_exit`）直连同一组实现；
  可变单元的 `@vuna@prim_mref*` 用 `$rt_cell*`（长度 1 的 `$arr`）。

**宿主层**：直接实现 WASI preview1，不引入自定义 host import。线性内存只有固定 scratch
（iov、两条路径区、64 KiB 读写缓冲、`filestat`、4 KiB `readdir` 缓冲），GC 堆在引擎侧；
预打开目录的 **fd 3** 是唯一的根，路径统一去掉开头的 `/`；`path_open` 与 `path_filestat_get`
都关掉 symlink follow。写走 `$rt_writeChunked`；读按 `filestat` 的 size 分块；`fd_readdir`
用 cookie 续读。WASI errno 映射成与 base 的 `FsError` 一致的 1..6 / 9，写进 `$g_hostStatus`
供 `@vuna@prim_eff_hostStatus` 读取。

- `getenv` 一次 `environ_get` 进 scratch 后按 `KEY=` 前缀匹配；`getcwd` 返回固定 `"/"`（虚拟
  preopen 根，不读 `PWD`）；`execPath` 返回空串；`realPath` **恒等返回入参**；`clockNow`
  读 monotonic clock；`sleep` 是运行期 trap（浏览器不能用同步忙等阻塞事件循环）；`isTty`
  恒 `False`。
- **未实现的宿主操作**走 `$rt_hostTrap<n>`：运行期失败 + exit 2，不返回伪造结果。
  文件系统其余 `@vuna@host@try*` 叶子直连真实实现，是 base `FsOp` handler 走的可用路径。

**明确拒绝**（`RtUnsupported` → 引用点 `WasmUnsupported`，带符号名）：未列入符号表的契约
符号，例如线程同步原语（`mutex*` / `condvar*` / `atomic*`，文案点明是 target 能力而非待补
缺口）。线程调度子集（`spawn` / `join` / `detach` / `yield` / `id` / `parallelism`）在 wasm 上
按单线程顺序退化：`spawn` 立即执行任务体并把结果装进 cell，`join` 读回，`detach` 丢弃句柄，
`parallelism` 恒 1。

**可观测性**（规范见 [../tooling/observability.md](../tooling/observability.md)）：
`@vuna@obs@level` / `log` / `counter` / `mark` / `spanBegin` / `spanEnd` / `sampleStart` /
`sampleStop` 是 **no-op 桩**（返回盒装 `Int 0`）；`@vuna@obs@span` / `spanLab` 把最后一个
thunk 应用到 unit 后返回，不产生计时数据。wasm 产物上 `VUNA_OBS` 不生效。

**文本日志**（[logging.md](../tooling/logging.md)）：`@vuna@log@on` / `@vuna@log@emit` 按
`VUNA_LOG*` 计算并写 stderr 或 `VUNA_LOG_FILE`，语义与 native 一致；WASI 没有 `getpid`，
jsonl 的 `pid` 固定 `0`，文件路径相对 `--dir` 的 preopen 根，退出时由
`wasm-host/run.mjs` flush。`vuna run --target wasm` 会转发 `VUNA_LOG*` / `VUNA_OBS*`。

## 实现约束

- `Wasm` 子模块只 import `Base.*`、`Vuna.Ir.*`、`Wasm.*`；驱动只经
  `Driver.Dt.Check.dtCheckTargetParts` + `Lowering.Program.lowerProgramOf`，不 import
  Core / Elab / Intrinsics。
- `Module.build` 是纯函数；写文件与命令行解析在 `Target.Wasm.Plugin`（插件进程内），编译器只
  经 `Driver.Target` 编码 IR 并起进程，不 import 任何后端实现。
- 生成器带 fuel（`genExpr` 等），越界返回 `wasm codegen fuel exhausted`（内部错），不 panic。
- 错误分类：`wasm target:` 前缀 = 能力限制（`WasmUnsupported`）；其余 = 生成器内部错
  （`WasmInternal`，前缀 `internal wasm backend error`）。
- 任何新表都必须按定义序 / 固定顺序构造（禁止 HashMap 迭代），否则 WAT 不确定。
- **`IrIf` 的两臂必须顺序生成**：else 臂从 then 臂生成后的 `GenState` 续跑（`resumeArm` 只把
  作用域回到条件后的基线）。`gsNextLam` 与函数表单调累加，`mergeArmState` 按名字取并集。
  若两臂都从条件后的状态起步，两臂各自的 lambda 会拿到同一个 `$lamN`，后一臂的闭包函数在
  按名去重时被丢掉，else 臂的 `ref.func` 便指向 then 臂的函数体。回归夹具：
  `packages/compiler/vunac/tests/cases/pure_cross/family/49_if_branch_closures/49_if_branch_closures.vuna`（期望 `11110`），由
  suite 的 `pure-cross` 分类对拍两个后端。
- 闭包函数先插到 `gsFuncs` 头部、装配时 reverse；elem 名字同样 reverse 后追加固定的
  `$rt_effThunk` / `$rt_effResumeClo`。`$lam<n>` 只由生成顺序决定且不复用。

## 验证

- `packages/compiler/vunac/tests/cases/106_wasm_*/case.toml`（e2e，按场景拆分）：WAT 产物形状、
  顶层函数 `$f_<name>`、闭包函数进 `(elem declare func ...)`、WAT 确定性 + 每行 ≤100 列、
  除零 / 数组越界 / `assert` / `prim_fail` / `todo` 的错误文本、`--no-compile`、拒绝面、
  `--target` 取值校验；另有 2000 次 perform（引擎默认栈）与重复 resume 的 one-shot trap
  （`continuation already resumed`）。同一文件还锁 `--wasm-opt 0` 与默认 `-O3` 两种产物的
  尺寸关系，以及浏览器能力裁剪（symlink 不进 import、symlink / sleep 运行期 trap、mtime 得
  `Nothing`、cwd 恒 `/`、stdin 能力告警）。
- 共享语义（含 handler / 续延 / abort / 嵌套 / 宿主 console / 高阶 API）由 suite 的
  `pure-cross` 分类对拍两个后端（同一夹具在 native 与 wasm 上都要通过）；新增共享能力先加
  `packages/compiler/vunac/tests/cases/pure_cross/` 夹具，再实现两个后端。
- 引擎支持矩阵由 `packages/compiler/vunac/tests/WasmEngineProbe.vuna` 锁住：纯程序、内建宿主效应、用户 handler 与
  作用域 handler 的产物都在默认配置下可编译运行。
- 宿主（`wasm-host/`）由 `packages/compiler/vunac/tests/WasmJsHost.vuna` 冒烟：同一份 `.wasm` 在 Node（V8）上的
  stdout / exit / 失败文本按宿主契约断言。
- CI 门禁：`checks.vuna-tests-wasm`（整份 wasm matrix 在 V8 上跑，没有允许失败清单）；
  浏览器实跑走
  `checks.vuna-wasm-browser-smoke`（`checks/wasm-browser-smoke.sh`，Playwright +
  chromium，只在 bump 跑，见 [../tooling/verify.md](../tooling/verify.md)）。

## 后端契约与边界

wasm 的契约上限是**浏览器能提供的能力子集**：纯计算、WasmGC 值、wasm 内 handler、经显式
preopen 的文件读写、stdout / stderr、monotonic clock、args / env。进程派生 / stdin / raw
网络 / 信号 / 线程同步原语 / 符号链接 / 阻塞 sleep 不在契约内；其中后端没有实现的符号
（网络 / Mutex / Condvar / Atomic / Sched）在 IR 校验阶段拒绝，其余按运行期 trap 降级。

宿主面固定为 WASI preview1，由本仓手写实现（`wasm-host/host.mjs`，Node 与浏览器共用）。
不引入 preview2-shim / `jco`：它们是 Component Model 的运行链路，而产物是核心模块，且测试
宿主需要确定性（固定时钟、临时目录、严格 trap 文本）。

**执行边界**：V8 默认的 wasm 栈约 1 MB；Node 下 `--stack-size` 会按比例放大这个上限（浏览器
没有对应开关），所以非尾深递归的生成程序在浏览器路径上按默认值以
`Maximum call stack size exceeded` 收口；尾调用（`return_call`）的形状不受影响。这个上限
**不受 `wasm-opt` 影响**：非尾深程序在优化后仍然 trap——那是栈深问题，不是性能问题。
生成程序在浏览器路径上的读数与判定见 [../tooling/performance.md](../tooling/performance.md)。

### 浏览器能力矩阵

能力口径参考 `@bytecodealliance/preview2-shim` 的 Browser support matrix，但**不使用该
shim**：它描述的是浏览器平台能提供什么，不是实现路径。产物 import WASI preview1，宿主侧
逐函数实现。

| WASI 面                  | preview2-shim 浏览器                   | Vuna 效应 / 原语                                                                                                                                      | 当前 wasm 后端                                                  |
| ------------------------ | -------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------- |
| stdout / stderr          | console-backed，保留 UTF-8 分片        | `ConsoleOp` / `@vuna@prim_eff_print`                                                                                                                  | 支持                                                            |
| stdin                    | adapter-backed，默认 closed            | `StdinOp`                                                                                                                                             | 不支持（trap）                                                  |
| args / env / initial cwd | 可配置；默认空快照                     | `ProcessOp.SelfArgs` / `EnvOp`                                                                                                                        | 支持；cwd 固定 `/`，env 可空                                    |
| exit                     | cli/exit                               | `ProcessOp.SelfExit`                                                                                                                                  | 支持                                                            |
| clocks                   | wall + monotonic + timer               | `ClockOp.Now` / `SleepMicros`                                                                                                                         | `Now` 支持；`Sleep` trap                                        |
| random                   | `crypto.getRandomValues`               | 无                                                                                                                                                    | 未实现                                                          |
| filesystem               | adapter + 显式 preopen；默认 ephemeral | `FsOp` / `@vuna@host@try*`                                                                                                                            | 核心支持                                                        |
| 持久 filesystem          | 宿主注入 OPFS / IndexedDB 等           | 无                                                                                                                                                    | 宿主侧能力                                                      |
| io streams / poll        | 浏览器资源；非阻塞                     | 无                                                                                                                                                    | 未实现（无异步 / 流效应）                                       |
| outbound HTTP            | `fetch`                                | 无（没有网络效应）                                                                                                                                    | 未实现                                                          |
| incoming HTTP            | adapter / service worker               | 无                                                                                                                                                    | 非目标                                                          |
| TCP / UDP                | 无 raw socket                          | 无                                                                                                                                                    | 非目标                                                          |
| DNS                      | 需宿主 adapter                         | 无                                                                                                                                                    | 非目标                                                          |
| terminal                 | adapter-backed；默认无资源             | `isTty`                                                                                                                                               | 恒 `False`                                                      |
| process spawn / exec     | 无                                     | `ProcessOp.ChildSpawn` / `ChildWait` / `ChildRunIn` / `ChildSpawnPiped` / `ChildSpawnPty` / `ChildWrite` / `ChildRead` / `ChildClose` / `ChildResize` | 不支持（trap）                                                  |
| threads / signals        | 无                                     | `Base.Thread`                                                                                                                                         | 调度子集顺序退化；Mutex / Condvar / Atomic 与信号在 IR 校验拒绝 |

已砍 / 降级（能力矩阵的补充细节）：

- **符号链接**：`path_symlink` import 移除，`trySymlink` 运行期 trap，`path_open` /
  `path_filestat_get` 不跟随链接；**mtime** 置不可用，`FileMtime` 得 `Nothing`；**阻塞 sleep**
  与所有 `*_sleep*` 符号 trap（`clockNow` 保留）。
- **线程**：`spawn` 立即执行、`join` 读回、`detach` 丢弃句柄、`yield` / `id` 恒 0、
  `parallelism` 恒 1；Mutex / Condvar / Atomic 按引用点拒绝。
- **环境**：`getcwd` 恒 `/`（不读 `PWD`），`execPath` 空串，`realPath` 恒等；fd 3 只是 preview1
  的 preopen 约定，不是主机 `/`，不支持多 preopen。
- **fs 失败面**：`FsOp` 走 `@vuna@host@try*`（可用路径）；`tryReadFileRange` / `trySymlink` 与
  `ReadFileRange` trap。`WriteFileAtomic` 是 best-effort（浏览器不承诺 rename 原子性）；
  `RemoveTree` 在 guest 侧用 `fd_readdir` 递归（深度上限 512）。
- **进程 / stdin / 网络**：`SelfArgs` / `SelfExit` 可用，`Child*`（含管道 / pty）trap；stdin
  trap；raw 网络在 IR 校验拒绝。浏览器允许但未实现的还有 `wasi:random`、wall clock、outbound
  HTTP、持久文件系统与可注入 stdin / terminal。

能力约束有两个出口：`Vunac.Base.Capabilities` 是家族粒度的唯一表；构建期由
`vuna pack --target wasm -W` 报 `UN_TargetEffectUnavailable`（`--deny-warnings` 提升为失败），
声明了不可用效应但从不执行的程序仍可跑，执行到对应叶子才 exit 2。宿主 scratch 按目标区容量
检查，超长 trap；原子写临时名是 `<path>.tmp<µs><seq>`。

## 引擎支持矩阵

| 特性                      | 产物里的用法                                                            | 浏览器状态                                  |
| ------------------------- | ----------------------------------------------------------------------- | ------------------------------------------- |
| WasmGC                    | `struct` / `array` / `i31` / `ref.cast` / `ref.test` / `array.new_data` | Chrome 119、Firefox 120、Safari 18.2 起默认 |
| typed function references | `ref.func` + 直接调用（`$ft` 闭包）                                     | 随 WasmGC 进入 Baseline（Safari 18.0 起）   |
| tail calls                | `return_call` / `return_call_ref`（handler 运行时）                     | Chrome 112、Firefox 121、Safari 18.2 起默认 |
| exception handling        | `tag $abort` / `throw` / `try_table`（CPS abort）                       | Chrome 137、Firefox 147、Safari 26.2 起     |
| stack switching           | 不发射                                                                  | 与本产物无关；需求由显式效应机器覆盖        |

产物不依赖任何 wasm 提案特性。三条降低路径：

- **宿主效应直连**（`Wasm.Module` 的 `sendCore` 改写）：入口行里的内建宿主效应在「可达代码
  没有用户 handler」时被降成 `\_ => runMain (opH op pureK)`；入口也不再预装这些家族。
- **显式效应机器**（`Ir.Cps` + `Base.Effect.Core.Control`）：其余程序整片走 `@ir@m@*`——续延
  只返回 `Control`，机器循环单层派发；handler 帧在链上，answer 是 `Eff` 时 resume 会把帧装
  回去。answer 是函数时按四参协议调用、答案函数逃逸后由 `runDetached` + `MkSeed` 快照重驱
  续延（见 [../compiler/ir.md](../compiler/ir.md)）。
- **清理钩子**：`bracket` / `finally` 经 `prim_cleanupPush/Pop` 维护 LIFO，机器在弹帧前按帧
  深度跑（`Base.Effect.Core.dropCleanups`）。

## engine / host / loader 分层

"运行时"在这里分四层，只有第一层由平台提供：

| 层         | 提供者                  | 内容                                                                       |
| ---------- | ----------------------- | -------------------------------------------------------------------------- |
| engine     | 浏览器 / Node           | 校验、编译、GC、尾调用、执行；入口是 `WebAssembly.instantiate`             |
| host       | 本仓                    | 16 个 `wasi_snapshot_preview1` 函数的实现、capability 表、errno / 退出映射 |
| loader     | 本仓                    | 取 `.wasm`、喂 args / env / preopen、接 stdout / stderr、拿退出码          |
| 语言运行时 | 编进 `.wasm`（`$rt_*`） | GC 对象、字符串、数组、闭包、handler 运行时                                |

宿主实现策略：**不内嵌 wasm 运行时**，也**不引 preview2-shim / jco**；宿主层是手写的 JS
对象，同一份实现服务 Node（V8，与 Chrome 同引擎）与浏览器。

加载 / 执行契约（宿主与 loader 共同遵守）：

- `WebAssembly.compile(bytes)` 或 `compileStreaming(fetch(...))`（MIME `application/wasm`）；
- `new WebAssembly.Instance(module, imports)`，`_start()` 调用一次；
- `proc_exit(n)` → 抛 `ExitError(n)`，由 loader 转成退出码；
- 引擎级 trap 的文本因引擎而异，**不跨引擎比对**；guest 自己经 `fd_write` 写的
  `vuna: runtime error: …` 仍逐字节比对；
- stdout / stderr 走**单一 sink、按到达顺序追加**（guest 单线程，顺序确定）；
- 线性内存只有固定的 4 页 scratch（导出 `memory`），宿主只读写它，不分配；GC 堆归引擎；
- 宿主 import 的**签名保持同步**。异步能力只在宿主实现内部异步，guest 契约不变；
- 未实现的操作走 `vuna: runtime error: wasm host operation is not implemented`（exit 2）。

宿主效应直连的判据与边界（`Wasm.Module`）：

- 分类与 key / opH 全在 `Base.Intrinsics.builtinEffects` 的 `HostClass`：`HostDirect key opH`
  可直连，`HostAbort key text` 是可直连的失败收口，`HostHandled` 只能走库机器。entry 预装的
  每个 handler 都要在表里且不是 `HostHandled`，缺一个就整体走显式效应机器。
- **改写要同步裁 deps**：`rwDef` 把 `sendCore(Id)` 换成 `runMain (opH op pureK)` 时，必须把
  静态 `irDefDeps` 里那条 send 引用一起删（body 里仍引用时保留）。留着旧 dep 会让「可达集里
  还有 send / perform」永远为真，直连判据恒假、静默退回整台机器。
- 改写按 `sendCore` 的应用脊椎匹配（`isSendCoreName` 同时认派发前的 `sendCore` 与派发后的
  `sendCoreId`）：实参末尾三元组是 (key 字面量, keyId, op)，key 命中即改写。
- 改写后按**体引用**重算可达集（静态依赖表会漏掉字典实例等隐式引用）；`genStartBody` 的
  初始化列表用同一份集合。
- 若改写后仍有可达到的 `prim_effectPerformId` / `prim_effectHandleId` / `prim_effectSelf`，
  说明存在用户 handler 或未覆盖的族，整体走显式效应机器（不静默改语义）。

当前落地：宿主与 loaders 在 `wasm-host/`（`host.mjs` + `fs-node.mjs` + `run.mjs`，
`vuna run --target wasm`、suite 的 wasm matrix、bench 与浏览器冒烟共用；不在编译器闭包内）。

代价（按引擎管理，不按后端分叉）：无 `-W max-wasm-stack`（栈上限、递归深度、GC 阈值都是
引擎参数）；观测面为零（`VUNA_OBS` 在 wasm 上是 no-op 桩），文本日志按 `VUNA_LOG*` 可用；
能力矩阵按宿主取值。

## 插件形态

wasm 后端在独立包 `packages/tools/target-wasm`（二进制 `vuna-target-wasm`），不在编译器闭包
内。编译器完成 DT 检查 + Lowering 后，把 `IrProgram` 用 `Vuna.Ir.Codec` 编码，以子进程调用：

```console
vuna-target-wasm --ir FILE --out DIR [--print] [--diag FILE] [--files FILE]
```

`--diag` 同时承载 `WasmErr` 与入口行能力告警，编译器解码后走原有诊断 / 告警通道。

## 相关阅读

- IR 节点、运行时契约、效应机器的 IR 侧：[../compiler/ir.md](../compiler/ir.md)
- 另两个后端：[native.md](native.md)
- 读数的判定口径：[../tooling/performance.md](../tooling/performance.md)
- 子系统地图：[../../architecture.md](../../architecture.md)

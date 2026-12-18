# native 后端

本页覆盖 native 后端：产物与工具链、x86-64 的 ABI / 栈帧 / 值表示、内联与特化等优化 pass、
IR 支持面、直接风格效应与库机器回退，以及表示层与 GC 的既定决策。运行时符号、资源限制与
GC 细节在 [native-runtime.md](native-runtime.md)；自举操作见 [native-selfhost.md](native-selfhost.md)；
IR 契约见 [../compiler/ir.md](../compiler/ir.md)。

## 形态

- 目标：x86-64 Linux（SysV AMD64），静态、无 libc；入口 `_start` 走 Linux syscall
  (`write` / `exit`)。不支持 aarch64 / macOS / Windows。平台知识（syscall 号、`stat` /
  `dirent` 布局、errno 码表、`PATH_MAX`）全在 `Native.Pal` 一张表里；架构约定（寄存器、
  栈槽、对象头）在 `Native.Abi`。
- 后端内建在编译器里：模块 `Vuna.Target.Native.*` 位于 `packages/compiler/vunac-native/lib/Vuna/Target/Native/`，
  **随编译器进入编译器闭包**。`--target native` 在编译器进程内跑
  `Module.buildWith` → `Render.renderFiles`，不编码 IR、不起后端子进程。
- 实现入口：`Vuna.Target.Native.{Model,Abi,Pal,Gc,Runtime,Module,Render}`，优化 pass 见
  `{Specialize,Inline,Regs,Range,Affine,Live,Select,Params,Repr,DirectEffect,Audit,Plugin}`。
- 支持面见下文「IR 支持面」表；入口展示走运行时打印函数（内建类型）或精化合成的
  `@vuna@main_show`，未实现的宿主操作明确拒绝（`NativeUnsupported`）。

## 产物与工具链

- **canonical 产物是按模块切分的 Intel 语法汇编文件集**：`runtime.s`（运行时常量 / `.bss` /
  `rt_*` 函数）加每模块一个 `<Module/Path>.s`（`Apps/Main.s` 是入口模块，含 `_start`）。文本可
  审查、可 diff，不嵌入时间戳 / 绝对路径；同一 IR 的文件集逐字节确定。
- 渲染按模块一次分组：模块键只对每个函数 / 字面量算一次，写文件时直接取该模块的列表，
  不按模块重扫整份函数表。
- **模块产码缓存**：`Module.buildWithLevelCache` 在整程序 pass 链之后按模块计算代码生成
  键（post-pipeline IR / 可达闭包 / 形参事实 / 类型声明 / 全局旗标），命中时直接复用该模块
  的 `.s`、静态闭包与 runtime 片段，跳过 `genDefs`；入口 / 调用方变化不会使被调模块失效。
  产物落在 `<包状态>/<内建 Core 摘要>/native/<pkgKey>/`，默认开启；
  `VUNA_NATIVE_UNIT_CACHE_OFF=1` 关闭。`checks.ir-module-audit`
  守「缓存冷 / 暖 / 关闭三种路径逐字节一致」。
  缓存文本是 codegen 终态（含发射后步骤的结果），所以**缓存边界就是函数级 pass 边界**：
  命中单元不进 `npFuncs`，`Native.Passes` 只跑本次发射的函数；`Verify.verifyCacheShape`
  断言两者不相交。
- 可达根 = 入口 `main` + 入口展示函数（`float` 的 `floatRender` / 非内建类型的
  `@vuna@main_show`）+ 入口预装的 handler。`Base.Effect.Core.machineRun` 只在程序里出现
  handler 组合子 / `runThunk` 跳板时才进根集（`Ir.Cps.usesMachineLoop`），纯程序不带机器。
- `vuna compile <ENTRY|PKG> <OUT> --target native` → 写出上述 `.s` 文件集 + `build.sh`（只落盘，不调用 `cc`）。
- `vuna pack <PKG> --target native [--out OUT] [--no-compile] [--entry FILE]`：入口默认
  `apps/Main.vuna`（`--entry` 指向包内其它入口）；默认 `OUT = <pkg>/.output`；显式 `--out`
  且在 workspace 时按 `<OUT>/<pkg>`；写 `.s` 文件集 + `build.sh` 并调用它（系统 `cc`）产出
  `<OUT>/bin/<pkg>`；`--no-compile` 只写文件集 + 脚本。
- `build.sh` 逐文件 `cc -c` 到 `build/`，再链接（对象顺序由生成的文件列表固定）；按内容哈希
  （`cksum`）判增量，内容没变的 `.s` 不重编。依赖 `cc` / `as` / `ld`；它们是**构建期外部
  工具，不在编译器闭包内**，与 wasm 侧的 `wasm-tools` / `wasm-opt` 同构。
- ELF 字节依赖链接工具版本，只保证**行为**；`.s` 文件集保证字节确定。不接对象库：每次重新
  生成 `.s` 文件集，只有 `cc` 层按内容哈希增量。
- 产物落盘后由 CLI 调 `cc` 链接；`VUNA_KEEP_PLUGIN_IR=1` 时仍写出 `.vuna-ir-native` 载荷，
  供调试重放与 `checks.vuna-native-ir-stability` 的稳定性探针使用。
- **生成码结构校验**（`Native.Verify`）：每次代码生成之后对产物做一次线性检查，违反即
  `IC_InvariantViolated`（ICE），不写带病的 `.s`。检查项：帧 16 对齐与槽边界、`ArgRef` 序号、
  callee-saved 先存后写（标签处回到 prologue 的保存集；豁免按函数栈约定 `FnKind` 取，
  分类只在 `Abi.funcKindOf` 一处做：`FnLeaf` = 无帧入口 / 陷阱 / 换栈，`FnSyscall` = 有帧但
  直接发 syscall 的手写运行时）、栈约定与帧一致（叶子必 0 帧、有帧函数必声明帧、`FnSyscall`
  体里必有 syscall）、局部标签唯一与跳转目标存在、`FnFramed` 不得提前 `ret`、函数 / `bss` /
  数据标签唯一、跨函数引用有定义、线程块字段在 `nativeThreadBlockBytes` 内。`tests/Verify.vuna`
  锁定每一类拒绝形态。

## 值表示

- `Int` / `Nat`：64 位二进制补码机器字，`+ - *` 按 2^64 回绕，`/` 向零截断、除零
  trap；`natAdd/natSub/natMul` 饱和，`natSucc` 饱和到 `max_int`。`Int` 值就是完整的 64 位
  字，算术与位运算都不需要归一化；`int_from_float` 直接使用转换结果。
- `Bool`：0/1（不是变体）。
- `String`：**指向长度头的指针**。堆对象布局 = `[0..7]` 字节数（i64）+ `[8..]` 字节；字符串
  不可变，任何构造（`++` / `strFromInt` / `strSubstring` / `strShow`）都分配新对象。字符是
  字节（UTF-8 字面量按字节存放，`strLength` 返回**字节数**）。
- **堆**：段链表（`.bss` 里的 1 MiB 起始段 + 按需 `mmap` 的新段，段按 2 的幂增长）。每个块前
  有 8 字节块头 `[size | flags]`，对象指针指向块头之后。空闲块按 2 的幂尺寸类复用；
  **两代标记-清扫 GC**（非移动），见 [native-runtime.md](native-runtime.md)。
- **零字段构造子**：tag 0、无字段的构造子（`MkUnit` / `Nil` / `Nothing` …）结构完全相同且
  不可变，共用一个 `.bss` 静态零对象（`rt_zero_ctor`），构造点只发 `lea`，不分配；tag 非 0
  的零字段构造子仍按普通变体分配。
- **变体按自身 arity 分配**：`[0]`=tag、`[8]` 起是该构造子自己的运行时字段，不按族最大值
  补齐；record 对象 `[0]` 起就是字段。分配点会把尺寸类末尾那几个不属于本对象的槽位清 0
  （见 [native-runtime.md](native-runtime.md) 的 GC 一节）。
- `Float`：IEEE-754 double，堆对象 `[f64]`；运算在 `xmm` 上做，比较按 IEEE-754（NaN 参与
  时有序比较为 false、`!=` 为 true）。**字面量不进运行期运算**：每个模块一份 `.rodata` 的
  `.double <源码文本>` 常量池（`.Lflt_<n>`），使用点只发一条 `lea`；十进制 → double 的舍入
  由汇编器按 IEEE 完成，超出 double 范围的整数字面量由 `Ir.FloatLiteral` 改写成 `inf`。
  **函数形参里的 Float 拆箱**：形参槽存 raw `f64` 位，来参落位时就地 `movsd` 解引用；每个
  浮点形参常驻一个 xmm（`xmm8` 起，最多 8 个），帧槽仍是权威副本，`call` 前溢出、之后重载。
  逃逸点（返回值、实参、字段、运行时调用）先 `alloc_leaf` 装盒再当指针用。
- `Array`：**不可变数组**，布局 = `[0]` 长度（i64）+ `[8]` 起元素，元素一个机器字。
  `arraySet` copy-on-write；越界（读 / 写）trap `Invalid_argument("index out of bounds")` +
  exit 2。
- 运行时 trap（除零 / 堆耗尽 / 数组越界）：向 stderr 写 `vuna: runtime error: ...\n`，
  `exit(2)`。无位置表 / backtrace。
- 入口打印：`Int` / `Nat` 十进制 + `\n`，`Bool` 为 `True`/`False`，`String` 走 `strShow`
  （带引号 + 转义）再打印。

## ABI 与栈帧

- 参数寄存器按序：`rdi, rsi, rdx, rcx, r8, r9`；返回值 `rax`。**第 7 个起走栈**（被调用方在
  `[rbp+16]`、`[rbp+24]`… 读；调用方按逆序压栈）。
- 指令模型的内存基址是闭合的 `MemRef`（帧槽 / 帧头 / 走栈实参 / 普通指针），`fs` 访问用
  `ThreadBlockField` 枚举；字节偏移只由 `Native.Abi` 的命名函数与字段表给出，发射代码不手写偏移。
- 每个函数固定形态（零槽、体内无 `call` / `syscall` 的叶子函数不建帧）：

  ```text
  push rbp
  mov rbp, rsp
  sub rsp, <frame>      ; frame = align16(8 * (slots + 1))
  mov qword ptr [rbp-8], 0   ; 帧头保留槽
  <body>                ; 结果在 rax
  mov rsp, rbp
  pop rbp
  ret
  ```

- **入口栈**：`_start` 先从初始栈取 `argc` / `argv` / `envp`；程序含真递归（或间接调用）时
  才调 `init_stack` mmap 一块 512 MiB 的私有匿名栈（`MAP_NORESERVE`，按需提交；底部一页
  `PROT_NONE` 作溢出护栏）并切换 `rsp`。深非尾递归因此不依赖 `RLIMIT_STACK`；
  `VUNA_NATIVE_STACK_MIB` 覆盖容量，`0` = 沿用进程栈。初始栈保留：argv / envp 字符串仍在那里，
  `getArgs` / `env_lookup` 继续读。
- **帧槽**：binder 和中间值默认都分配 `[rbp - 8*(slot+2)]` 栈槽；临时槽不回收，frame 取该
  函数的最大使用量。有回边的函数里最热的标量槽提到 callee-saved 寄存器，指针槽留在帧里给
  保守扫根。槽是**句柄**（`Native.Frame.Slot`）：构造子不导出，只有 `allocSlot` 发句柄，所以
  发射器写不出「指向本帧之外的槽」；句柄在构造点擦除成偏移，指令面仍是 `Native.Model.Instr`。
  布局是 `Native.Frame` 的值：封帧后 `nfFrame`、死槽 / 帧洞判定与 prologue 都读同一个
  `Frame`，不再各自回看发射器状态。
- **死槽清零**（`Native.Live`）：帧会被再次进入的函数（递归 SCC，或函数内有回边）在槽的
  **最后一次读**之后写 0，让已死对象当轮可回收；「写了但整函数不读」的槽直接删掉。清哪些槽
  由按基本块的后向活跃性不动点给出，只会高估活跃性——不动点没收敛时整函数退回不清。
  清零只可能落在读指针槽的指令之后，所以不读指针槽的函数 / 基本块直接原样返回，不跑
  活跃性、也不合并后继集合。
- **帧洞清零**（`unwrittenSlots`）：死存储删掉后整函数从不写的槽在 prologue 也清 0；只对
  **传递闭包里可能分配**（`allocatingDefNames`）且**帧会再次进入**（`frameReused`）的函数发。
- **栈帧与根**：GC 沿 `rbp` 链逐帧保守扫 `[上一帧 rbp + 16, rbp + 16)`，帧内每个机器字都按
  候选指针判断。不生成逐 call 的栈图，也不按活跃性或运行时 kind 过滤槽：漏一个根会收掉仍在
  用的对象，多扫一个字只多留一点垃圾。
- 调用点：按 CBV 从左到右把实参求值到槽；前 6 个装参数寄存器，其余逆序压栈；栈参数个数为
  奇数时先 `sub rsp, 8` 补空洞，保证 `call` 时 `rsp` 16 字节对齐；返回后一次性回收。
- **闭包**：布局 `[0]`=code、`[8]`=arity（运行时 binder 数）、`[16..]`=捕获值。调用时 `rdi`
  = 闭包自身，实参从 `rsi` 起。闭包函数入口先把捕获值拷进本帧槽，再按常规绑定形参。捕获只
  包含 body 真正引用到的 binder，按作用域顺序排列；**没有捕获时闭包是只读常量**
  `vuna_static_<lam>_<arity>`（`.rodata` 的 `[code][arity]`），创建点是 `lea`，不进堆、不参与
  GC。
- **动态应用**：生成代码不直接 `call [rdi]`，统一走运行时 `rt_apply(闭包, n, 实参数组)`：
  饱和 → `rt_apply_exact` 按闭包 ABI 装寄存器 / 压栈后调用；不足 → 分配部分应用闭包；
  过多 → 先吃掉前 arity 个实参，再把返回值当闭包继续应用。顶层函数 / 运行时符号**当值**时
  生成静态 wrapper（闭包 ABI → 标准 ABI），arity 取定义参数个数 / `nativeRtValueArity` /
  `irInlineArity`。
- **部分应用静态化**：已知顶层函数收到少于 arity 的实参、且被捕获的实参**全是 Int / Bool
  编译期常量**时，生成只读静态 shim 闭包（`vuna_static_partial_*`），创建点只 `lea`；捕获值
  不是常量、或目标 arity > 6 时保留通用 `rt_apply` 路径。
- **调用点去虚拟化**：head 的被调用者能从构造点静态确定时（经 `IrGlobal` / `IrRt` / 立即
  lambda / 部分应用解析，含 let 绑定与跨闭包捕获的传递），饱和调用不再发 `rt_apply`：已知
  标准 ABI 目标直接 `call` / 尾 `jmp`，已知 arity 的闭包直接走闭包 ABI。解析不出的 head
  仍走统一动态应用。arity 不能从静态类型的箭头数推（η-收缩定义当值时 arity 可以更小）。
- 普通值位置只用 caller-saved 寄存器与 `rbp`；热点循环的标量槽由 `Native.Regs` 提升到
  callee-saved `rbx/r12-r15`（函数自己的 prologue / epilogue 保存），运行时不用这些寄存器。
- **单出口**：带栈帧的运行时函数体内出现的 `IRet` 由 `Native.Runtime.rtFunc` 统一改写成跳到
  函数尾标签；只有无栈帧的入口 / 陷阱（`rtRawFunc`）直接写 `ret`。`Native.Module` 的桥接
  函数体内有 `IRet` 的必须走 `bridgeFnExits`。手写分支因此不会「提前 ret 把 rsp 留在 frame
  里」。
- 入口 `_start`：初始化堆指针 → `and rsp, -16` → `call vuna_main` → 按入口 show 打印 →
  `exit(0)`；不解析 argv，无栈溢出检查。
- **尾调用**（结果位置由 `Ir.TailMark` 标记，`cpsDefsMachine` 之后）：
  1. **自递归**：饱和自调用写回形参槽后 `jmp` 到函数内的 loop header，不拆帧 / 不重建帧；
  2. **直调**：饱和 `IrGlobal` 把实参写回调用者的来参区 `[rbp+16...]`，装参数寄存器后
     `mov rsp, rbp; pop rbp; jmp 目标`；空间判据 `8 × 栈实参个数 <= nativeTailRoomBytes`，
     不满足回退普通 `call`（窄调宽）；
  3. **饱和闭包**：快路径 `jmp [clo]`（闭包 ABI），慢路径（部分 / 过度应用）仍走
     `call rt_apply`；
  4. **函数值 wrapper**：wrapper 把闭包实参搬进本帧槽后直接 `jmp` 目标；
  5. **runtime 符号**：饱和 `IrRtApp` / `IrRt` / `genRtValueCall` / `nat_succ` 发 `jmp rt_*`。

  源级 `let` 的立即 lambda 在代码生成内联成 `IrLet` 形态，值位置的无捕获 lambda 直接静态化；
  仍不回退为尾调用的情况：未被尾位置内联消掉的窄调宽、`rt_apply` 慢路径、非尾递归。

- **尾位置内联**：`Native.Inline.inlineTailDefs` 把互递归 SCC 沿定义序单向展开——只在尾位置、
  只把体代进 SCC 的入口成员。`even -> odd` / `narrow -> wide` 被代进来后，回边变成自调用，
  走上面的自递归 loop 与槽提升。
- **无归一化**：64 位算术没有「未规范化值」这一状态，自递归循环的标量形参直接按当前值
  跨迭代；比较 / 除法 / 返回都读完整的 64 位字。
- **有栈实参的槽提升**：prologue 的 callee-saved push 会把来参区整体上移；提升后把所有正
  偏移统一加 `saveBytes`，arity > 6 的循环也能把最热的标量槽放进寄存器。
- **稠密 Int 分派**：同一 scrutinee 上连续 4 个以上的 `bi_eq_int` 链改发跳转表，兜底臂处理
  越界与缺失 tag；产物固定 no-pie 链接，表项直接用绝对地址。

## 优化 pass

这些 pass 只改 IR 定义表或指令序列，不改 ABI / 运行时 / 栈帧布局；不触发时产物逐字节不变。
pass 内按名找定义统一走一次性建好的索引（发射 / 特化 / 仿射折叠 / 尾内联），不对整张定义表
逐次线性扫描。顺序由 `NativePass` 枚举管线（`Module.nativePipeline`）声明，阈值 / 预算来自
`Vuna.Ir.PassTable` 的 `OptConfig`；`--opt 0..3` 只选集合与预算（`O2` = 默认，与引入级别
前逐字节一致）：

- **高阶参数特化**（`Native.Specialize`）：调用点 `IrApp (IrGlobal g) args` 上，若 `g` 的某个
  形参是函数类型、对应实参是静态已知的闭合值，就克隆 `g` 并把该形参的引用替换成这个值。
  类型类字典是顶层 CAF（`IrGlobal`），数据形参接**顶层全局实参**时也代入（共享引用，不复制
  求值）；带多个字典形参的函数按轮特化（最多 4 轮），每轮消掉一个形参。
  克隆名 `<原定义>$s<n>`；按（被调名、形参序号、实参**结构指纹**）去重，每个定义最多 8 个
  克隆、整程序最多 64 个。指纹是整棵 IR 的结构编码（`Specialize.irKey`），保证「键相等 ⇒
  值相同」。开放的函数值（带自由变量的 lambda / 引用调用方 binder 的部分应用）不搬到克隆里。
- **静态字典去虚化**（`Native.Devirt`，`native.devirt`，两遍内联后各跑一次）：`(IrGlobal caf).field` 与
  `case (IrGlobal caf) of MkDict …` 直接取 CAF 定义体里构造子的对应实参；只认「零参定义 +
  体（剥掉 cast / 空 λ）是构造子」的形状。落在字典引用环上的 CAF（含自引用，例如递归类型的
  `Show (T a)` 字典引用自己）不折：折一次就把方法体复制到命中点，副本里又出现同一字典的投影，
  规模跨遍相乘而不收敛。`prim_erase f a…` 同步折成 `f a…`，让下一遍内联
  把实例实现（`fmap` / `Eq` 方法等）变直调，字典投影与间接分派离开热路径。
- **小函数内联**（`Native.Inline`）：被调是非递归顶层定义、体是 lambda、体节点数 ≤16（纯标量
  体放宽到 64），实参都可安全代入时，把体按 binder 身份代进调用点，并丢掉体的结果位置标记。
  整程序上限 600 次（`OptConfig.ocInlineBudget`），跑两遍。会复制多次的非平凡实参先绑成一条 `IrLet`；小标量 lambda 例外
  （随实参换入后立即 β 归约）。被调**体里**带 lambda 的定义仍不内联。内联后按「体里真正出现
  的 `IrGlobal`」重算可达性。
- **标量槽提升**（`Native.Regs`）：有回边的函数里把访问次数最多的标量槽（`Int` / `Bool`）
  提到 `rbx` / `r12`–`r15`（最多 5 个），循环体不写 `r10` / `r11` 时再放两个槽进去；入口来自
  参数寄存器的标量槽优先留在原寄存器。指针槽必须留在帧里（GC 只扫栈帧）。随后做直线段内的
  寄存器合并、纯拷贝折叠、`lea` 强度削减与冗余 `test` 清理。只提升**循环携带**的槽；
  有栈实参的函数（arity > 6）不提升。
- **范围信息**（`Native.Range`）：在 Int 域内做区间上近似，用来给非负性 / 常量除法选快路径。
  事实来自 `IrIf` 的标量比较、`IrNatCase` 的 0 / 后继分支、单运行时 binder 的 `let`，以及
  `Native.Params` 推出的形参区间（整程序不动点）。「不知道」就是全域，只会少优化。
- **循环代数化**（`Native.Affine`）：仿射累加折叠、常量项移位、饱和求和拆分。
- **尾位置 if 合并与 0/1 分派**（`Native.Inline.mergeTailIfs` / `Native.Module.BoolSelect`）：
  `if c then f (x+a) … else f (x+b) …` 合成一次调用并把差异实参绑成变量；
  `if b then a else a+1` 落成 `xor` + `add`。
- **回边直连与守卫复用**（`Native.Regs.optimizeDispatch`）：稠密分派回边直连、常量守卫、
  两级守卫旋转、自递归循环的守卫标志复用、冗余 `test` 清理。

## 效应：直接风格与库机器

`Ir.Cps` 之后的整程序按「可证明性」分两条路：

- **direct（inline / 栈切换 fiber）**：`Vuna.Target.Native.DirectEffect` 按**每条执行路径**上最多一次
  resume 的判据接受 handler clause——尾位置 resume 改成 `@ir@d@resume`，非尾位置改成
  `@ir@d@resumeNt`（返回 `ret(comp 的答案)`），完全不 resume 的路径是纯 abort。
  `@ir@d@*` 原语（`perform` / `handle` / `handleInline` / `handleA` / `resume` / `resumeNt` /
  `self`）返回**普通值**。
  - **栈内 inline**：每条路径恰好一次、尾位置 resume、clause 内不重装同一层 handler 的
    clause 走 `@ir@d@handleInline`。它不建 fiber：`comp` 在调用方栈上跑，`d_perform` 直接
    调用 `opH`，`d_resume` 直接返回 resume 值；handler 帧的 `kind` 区分 inline / fiber。
    嵌套 handler 不再每层付 `mmap`/冷栈/O(n²) 槽扫描。
  - **fiber**：其余 direct clause 走 `@ir@d@handle`，在当前 fiber 上压 handler 帧并在
    **子 fiber** 上运行 `comp`；`perform` 把 op 交给 handler fiber（切栈，不拷贝栈段），
    续延就是子 fiber 的栈；`resume` 切回执行 perform 的 fiber。handler 帧与 fiber 槽都是
    普通堆对象，`ret` / `opH` / `comp` 是 Vuna 闭包。one-shot 由 `used` 位保证；answer row
    由 `@ir@d@handleA` 在弹帧前把 `Eff` 求值成普通值。`bracket` / `finally` 的 cleanup 在
    弹帧后由 `cleanups_unwind` 执行。
    `handleConsole` 这类只做转发的包装层会先原地内联，库 handler 也能走 direct。
- **库机器（回退）**：分支互斥、但同一路径 resume 两次（multi-shot）、续延从 lambda / thunk
  逃逸、函数答案等形态证明不了，整程序回退 `Ir.Cps` + `Base.Effect.Core.Control`
  （`machineRun` 单层循环，`step` 返回 `Pair MSt Control`）。延迟 answer（`opH` 返回函数）由
  `runDetached` + `MkSeed` 快照重驱续延。协调语义（handler 帧 / 续延 / one-shot / cleanup）
  见 [../compiler/ir.md](../compiler/ir.md) 的「效应机器」一节。
- **无真实效应的程序不进 CPS**：可达闭包里没有 `perform` / `handle` / `self` thunk 时，整程序
  走 `Ir.Direct` 的 bind 融合与 `__direct` twin，然后直接进 native pass 链；`MkEff` 在这里
  就是 thunk 本身，`runPure` 直接应用它。判据是程序级：只要可达闭包里出现一个真实 perform，
  整程序仍走上面的机器路径（CPS ABI 与 direct bind 融合不能混用）。
- **fiber 运行时**：fiber 槽表 4096 槽（`rt_fiber_tab`），每槽记录 `sp / lo / hi / state /
mapBase / mapBytes / handlers / cleanups`；`rt_fiber_main` 是主 fiber 的静态槽。handler 的 fiber 路径才创建子
  fiber（栈固定 512 KiB + 低页护栏）；inline 路径不建 fiber；`fiber_free` 只把槽标成 free，映射留在槽里给下一次
  `fiber_new` 复用。GC 只扫挂起 fiber 的 `[sp, hi)` 与槽里的 handler / cleanup 链头
  （见 [native-runtime.md](native-runtime.md)）。
- **const/known 限制**：栈段固定容量（16 MiB）+ 低页护栏，分段增长未接；fiber 表是全局单表；
  每线程池、跨线程 resume 未做。

## IR 支持面

从 `IrEntry.irEntryMain` 沿 `irDefDeps` 收集**可达**定义，只生成可达函数；不可达的 base 定义
即使含不支持构造也不拒绝（与 wasm 同策略）。生成失败时，诊断后面附一次静态审计
（`Native.Audit`）：把可达定义里**全部**不支持的构造按种类计数（缺失符号、运行时符号当值、
runtime app arity、多 binder `let`、effect bind），每类给计数与最多三个例子。
生成失败按分类给稳定码：生成器不变量破坏走 `IC_InvariantViolated` / `IC_FuelExhausted`
（ICE，exit 2），失败点属于某个定义时带该定义的源 span 与 `in \`<name>\``上下文；目标/后端
拒绝走`CG_BackendRejected`。诊断不再出现空 code。

| IR 节点                                     | 当前                     | 说明                                                                                                                                                                      |
| ------------------------------------------- | ------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `IrVar` / `IrInt` / `IrBool` / `IrCast`     | 支持                     | `IrInt` 是完整的 64 位值，发 `mov reg, imm`                                                                                                                               |
| `IrStr`                                     | 支持                     | `.rodata` 里 `{.quad len; .ascii bytes}`，求值成 `lea`（内容去重，首现顺序编号）                                                                                          |
| `IrGlobal`                                  | 支持                     | 零参定义是 **CAF**：`_start` 求值一次写进 `.bss` 缓存槽（`rt_caf_<name>`），引用只读槽；作为函数值传递时生成闭包（wrapper）                                               |
| `IrLet`                                     | 支持（≤1 运行时 binder） | 多运行时 binder（boxed case 降级）拒绝；body 按结果位置生成                                                                                                               |
| `IrApp`                                     | 支持                     | 饱和顶层直调；结果位置且来参区够用时走尾调用；零参别名沿 `IrRt` / `IrGlobal` 链解析到目标后直调；构造点已知的 head 饱和时直调或走已知 arity 的闭包调用；其余走 `rt_apply` |
| `IrIf`                                      | 支持                     | 条件按 0/1 判                                                                                                                                                             |
| `IrRtApp`                                   | 支持白名单               | 参数左→右；`&&` / `                                                                                                                                                       |     | ` 短路 |
| `IrConcatMany`                              | 支持                     | 左→右两两 `++`                                                                                                                                                            |
| `IrNatCase`                                 | 支持                     | `if sc == 0 then zero else succ`；succ binder = `sc-1`，catch binder = `sc`                                                                                               |
| `IrLam`                                     | 支持                     | 作为值 → 闭包对象 `[code][arity][自由变量...]`（无自由变量时静态化，不分配）；立即应用的 lambda 内联成体；其余应用按调用点已知 arity 直调或走 `rt_apply`                  |
| `IrCtor` / `IrProj` / `IrRecUpd` / `IrCase` | 支持                     | 对象头 + 字段（record 构造走 `IrCtor`）；case 只按 tag 做一次线性分派                                                                                                     |
| `IrEffThunk`                                | 支持                     | 生成 `fun _ => prim args`（`Eff` 就是 thunk，`MkEff` 不分配）                                                                                                             |
| `IrRt`                                      | 支持白名单值形态         | `@ir@natSucc` 与入口 show 由 Module 特化；作为值同样生成 wrapper 闭包                                                                                                     |
| Float                                       | 支持                     | 堆对象 `[f64]`；字面量是 `.rodata` 的 `.double` 常量（`lea`）；比较按 IEEE-754；展示走 `Base.Data.Float.floatRender`                                                      |
| Effect handler                              | 支持                     | direct 路径或库机器；见上文「效应」                                                                                                                                       |
| stdin（`readLine` / `readBytes`）           | 支持                     | `read(0, ...)`：`readLine` 去掉行尾 `\n`；EOF 写宿主状态槽（`Nothing`），部分行 + EOF 返回已有部分                                                                        |
| `strFromFloat`                              | 拒绝                     | IR 校验阶段 `CG_RuntimeSymbolUnsupported`                                                                                                                                 |
| 多线程原语                                  | 支持                     | `thread_*` / `mutex*` / `condvar*` / `atomic*`（`clone` + futex；并行区 STW 回收，宿主态按线程隔离，见 [native-runtime.md](native-runtime.md)）                           |

- 目标能力在 IR 校验阶段先判一次（`Ir.Validate.validateTarget`，按 `irRtSupports "native"`）：
  可达定义引用了 native 不可用的契约符号就直接拒绝；不可达定义不检查。
- 入口行的家族能力另有一层告警（与 wasm 共用 `Vunac.Base.Capabilities` 的 `capabilityOf` +
  `rowCapabilityWarnings`）：`main` 的效应行里出现 native 不可用的家族时，后端的成功路径写回
  `UN_TargetEffectUnavailable`（`vuna pack --target native -W` 显示，`--deny-warnings` 提升为
  失败）。这条只是行级后备；符号级校验会先拒绝入口预装的不可用 handler。
- 白名单由 `Native.Runtime.nativeRtTarget` 给出（按 `IrRtSym` 穷尽匹配，不支持写显式
  `Nothing`）；逐符号语义见 [native-runtime.md](native-runtime.md)「运行时符号」。
- **两种调用形态**都要覆盖：内建饱和应用走 `IrRtApp sym args`（`irInlineArity`）；
  `strAt` / `strSubstring` / `assert` / `todo` / `prim_fail` 这类**多参函数值**在 IR 里是
  `IrApp (IrRt sym) args`（`irInlineArity = 0`），由 `Native.Runtime.nativeRtValueArity` 给出
  arity；饱和直调，部分 / 过度应用与作为值都生成 wrapper 闭包。
- 位运算是 `IrRtApp`（`irInlineArity` 用内建名 `bitAnd`…）；64-bit 语义
  （`bitShr` 是逻辑右移，计数 `n < 0 || n >= 64` 返回 0）。
- List 桥接符号（`strUnpack` / `strPack` / `strConcatMany` / `strSubstTemplate`）支持：函数体
  在 `Native.Module` 按 List 族的 tag 生成，复用对象表示（`head` 是未装箱 Int；两遍扫描：
  先算长度，再分配填充）。

### 指令选择

`Native.Select` 把白名单里无分配、无 GC 的标量叶子在调用点展开成寄存器序列，不走
`call rt_*`：算术、位运算、Int / Bool 比较、`natAdd` / `natSub` / `natFromInt` / `natToInt`、
`arrayGet` / `prim_vecGet` / `prim_marrGet`（上界从长度头读，元素按 `[base + index*8]` 装载，
越界仍走 `trap_array_oob`）。日志 / 观测原语都走真实调用（scope 解析、行拼接与写不在内联
计划里）。符号词表只有一份
（`scalarPlanOf : IrRtSym -> Maybe ...`，按符号穷尽），`RuntimeTable` 单测校验它与
`nativeRtTarget` 指向同一实现。

- 算术直接发 64 位指令；Nat 饱和 / 夹取用 `cmov` 或一个异常分支（饱和常量从每个文件
  `.rodata` 的 `.Lnat_max` 装载）；比较结果固定在 `rax`。除零、移位计数越界与 `natDiv` 仍走运行时。
- **除以编译期常量**（`Select.divPlanOf`）在调用点展开：2 的幂用符号修正移位；其余常量走
  magic 乘法。`d < 5`、负常量与 `d = 0` / `-1` 仍走 `idiv` / `rt_div`。
- **零参运行时别名**（`Module.aliasRtTargetOf` + `Module.resolveDefAliases`，链判据与
  `Ir.Alias` 同义）：
  `Nat.plus = natAdd` 这类定义在应用位置改写成 `IrRtApp`；标量树因此能看到运行时叶子。
- **条件直发分支**（`Select.branchInverse`）：`IrIf` 的条件是标量比较时直接发 `cmp` + 反向
  `jcc`；**Bool 槽选择**：`if b then 1 else 0` 就是 `b`，`if b then 0 else 1` 只发一条
  `xor 1`；**浮点比较**用 `ucomisd` + `setnp` / `setcc`，NaN 语义与运行时模板一致。
- **浮点表达式树**（`Module.floatTree`）：一棵只由槽里的 Float / 浮点字面量 / `floatFromInt`
  的整数原子 / `sqrt` / `abs` / `bi_*_float` / 浮点条件选择组成的树整棵在 `xmm0..3` 上算完，
  **只有根装盒一次**；两支都是字面量时用掩码选择，一般原子用 `cmov` 选分支指针。
- 实参只接受**无副作用原子**（字面量、槽变量、标量 cast、CAF 单元）；数组读的数组指针与
  下标也走这个口径。任何带调用 / 分配的子树整体回退 `call rt_*`，不重排求值；序列内没有
  `call`，因此不产生新的 GC 点。
- 生成的函数体在 annotation 之前跑 `Native.Select.peephole`（写槽后立刻读回、`jmp` 到下一条
  标签、scratch 立即数只被下一条二元 / 比较消费时合并）；窥孔不改槽编号与帧大小。

## 表示层与 GC 决策

这些是表示层与回收器的既定取舍（实现在 `Native.Gc` / `Native.Runtime`，细节与 env 开关见
[native-runtime.md](native-runtime.md)）：

1. **非移动、不压缩**：保守根下移动不可能；非移动让漏标的字只多留垃圾。槽 kind 只用于代码
   生成，不参与扫根（剩余 unknown 来自擦除多态与依赖符号）。
2. **保守根**：逐帧扫 `rbp` 链，不生成栈图；寄存器不是根。**两代**：年轻代只沿根集标不带
   `old` 的块，晋升置 `old`；**写屏障 + 卡片**：老代写入置脏 512 字节卡片，构造 / record 字段
   写入同样走屏障。
3. **尺寸类 + 分配点清尾**（槽位之后到块尾的 1 / 3 / 7 个槽位清 0）；变体按自身 arity 分配。
   阈值取 `max(GC_MIN, live, 栈跨度)`，年轻代按 `mapped >> pace`（封顶 256 MiB）；零存活段
   `madvise(DONTNEED)` 但留在段表（只降 RSS，不减清扫线性项）。
4. **并行清扫 / 标记**按段分片：`VUNA_NATIVE_GC_WORKERS` 缺省 `min(核数, 4)`、段数 ≥ 32 才
   启动，`VUNA_NATIVE_GC_PAR=1` 打开并行标记，`VUNA_NATIVE_GC_STRESS` 强制串行。
5. **非 GC region**：`Region.data` 是匿名 `mmap` 页，句柄是 `alloc_leaf` 的 3 字块（不扫描、
   不写屏障）。
6. **根来源是闭合清单**：`Gc.GcRootSource` 逐项列出一次回收喂给 mark 的每一处（当前线程栈、
   其它线程的保存栈、保存帧链、帧链到纤维 hi 的补扫、挂起纤维的栈、纤维槽的 handler /
   cleanup 头、主纤维、CAF 区、当前线程 cleanup 链、线程表 cleanup 链、卡片表），
   `gcRootScanOf` 按构造子穷尽给出该段发射代码；每段自带模式门槛（STW / 单线程 / minor），
   所以顺序不影响正确性。片段类型是 `Code (Succ n)`（索引 = 调用数，只由 `CCall` 增加），
   返回 `ScannedCode`：新增来源漏接分支、或片段里漏掉扫描调用，都是编译错误；
   `tests/GcRoots.vuna` 另外断言每段的调用确实是 `gc_scan_words` / `gc_try`。

## 已知边界

- 变体分支的**嵌套深匹配**：case 只按 tag 做一次线性分派，不做多模式矩阵。tag 在链外读一次进
  标量槽，链上每个分支只发 `cmp`（臂体改写 caller-saved 寄存器，不能把 tag 留在寄存器里）。
- 续延是**一次性**（one-shot）：resume 两次被 epoch 表 / fiber `used` 位拒绝；multi-shot 不做。
  顺序 effect 的栈深是常量（direct 的 fiber 切换或库机器的 trampoline）。延迟 answer 的
  handler 走 `runDetached` + `MkSeed` 快照。
- net 不在支持面。
- **多线程**：`clone` + futex 已实现，并行区用 **STW + safepoint** 回收（线程块在 `%fs`、线程
  表、`saved_rsp` / park 协议、循环头 `rt_safepoint`）。宿主态按线程隔离。线程体仍是
  `Eff []`，宿主效应族要在 worker 体内显式装 handler（`runFsHost`）。**detach 与 join 二选
  一**；线程表 4096 槽，槽满 trap `too many threads`。
- **GC 的边界**：栈帧与卡片都按机器字保守判断；帧内偶然形似指针的字会多留对象；槽 kind
  再完整也不会被用来过滤扫根（见 §表示层与 GC 决策）；老代引用
  靠写屏障，绕过屏障的写入路径（宿主缓冲、`prim_*`）漏登记的引用会在年轻代回收里被当成
  死块；分配点上只在寄存器里的活值依赖字段写入屏障与晋升置脏关闭窗口。非移动，没有压缩；
  空闲块不合并相邻空块，内部碎片最多约 2×；超过 64 MiB 的块单独占段。
- **宿主缓冲与算术边界**（失败一律显式）：`fsReadFile` 没有固定缓冲上界（`stat` 大小起步、
  读满翻倍）；`tryReadFileRange` 的单次 `length` 截到 8 MiB；`tryReadDir` 名字数组上限 4032
  项；路径缓冲 4096 字节，超长 trap；`Int` 除法 `min_int / -1` 返回 `min_int`。
- 核数限制是**亲和性**，不是 CPU 配额；单核跑多久不管，长时间占用用 `VUNA_NATIVE_TIMEOUT_MS`。
- aarch64 及非 Linux 平台；栈溢出检查；位置表 / backtrace。

### 与 wasm 的语义差异

逐项细节见上文；这里只列**有意保留**的差异（suite 的 `pure-cross` 对拍不覆盖它们）：

| 语义         | Native                      | WASM                       |
| ------------ | --------------------------- | -------------------------- |
| `isTty`      | stdout 的 `ioctl(TCGETS)`   | 恒 False（WASI 无 isatty） |
| 零参顶层定义 | `_start` 求值一次（CAF 槽） | `_start` 一次              |
| 原子写临时名 | `<path>.<pid>.tmp`          | `<path>.tmp<µs><seq>`      |

## 相关阅读

- 运行时符号、资源限制、两代 GC、对象表示、平台层：[native-runtime.md](native-runtime.md)
- `src-vunac` 的构建、conformance 与读数位置：[native-selfhost.md](native-selfhost.md)
- IR 契约与效应机器：[../compiler/ir.md](../compiler/ir.md)
- 另一个后端：[wasm.md](wasm.md)

# 编译器实现、运行时与自举

语言语义见 [language.md](language.md)，所有权契约见 [ownership.md](ownership.md)，CLI 与开发
使用见 [tooling.md](tooling.md)，门禁与发布流程见 [process.md](process.md)。

## 编译链

`elab` / `build` 与语言夹具共用同一条 DT 链，没有第二套检查器或后端；`elab` 只跑精化与代码
生成检查并写接口缓存，`build` 复用同一套精化结果再做 lower / codegen，`build --emit-only`
只产后端文件集（命令与文件选择规则见 [tooling.md](tooling.md)）。`Prelude.Internal.*` 是
Prelude 门面的内部实现片段：不自动注入 `Prelude`，由门面 import 并重导出；编译器识别的库级
契约项按用途分为 Core / Class / Protocol / Backend / Effect 五个闭集合，按公开模块导出表
解析到 canonical target，不硬编码库内路径；解析结果在加载期生成并随解析结果缓存。

运行时元素布局与普通值表示的单一真源是 `Compiler.Ir.Layout`：闭合积 / 闭合 sum 的字段与元素
偏移、大小/对齐、stride、指针槽与 leaf、显式回退原因以及内联物化/投影融合契约都在这里判定；
`Ir.Kinds` 由同一份类型解析投影运行时 kind，native 后端只消费偏移与盒化对象几何，不按类型
形状重建布局。`Float` 是 raw IEEE-754 binary64 机器字（非 GC 根、不参与整数提升、算术与比较
不分配）；闭合 flat product/sum（含 record/data）的值表示为指向 flat 布局字节块的指针，
binder / 参数 / 返回 / 闭包捕获等持久存储把字节复制进帧内 pinned 块、调用方隐藏 sret 缓冲或
闭包 env payload；多态 / 开行 / 递归 / 闭包字段 / 擦除包装 / 预算耗尽（单值 flat payload 上限
256 B、构造子 / 字段上限 64）等不能静态确定布局的形态显式回退到既有单字箱化路径，进入箱化
回退容器、泛型 / 内联边界时把 flat 聚合递归转换为规范箱化树（record 字段数组 / variant
tag+字段，嵌套聚合字段递归装箱）；无 sret 的动态返回边界保留堆上 flat payload 装箱。
Lowering 在 `IrApp` 类型槽保留实例化后的结果类型，优化 pass（DirectEffect / Specialize /
Inline / Alias）重建应用链时必须保留该注记；内联跨多态边界按实参与结果类型插入表示转换。
闭包对象仍是无捕获静态常量或带 env payload 的指针。不可变 `Array`
头部为 `[len][stride][elem_desc]`（24 B），元素按同一 flat 布局内联，描述符由 `irElemDescBytes`
从元素布局派生并由 header 自描述，未知 / 多态回退到通用单字数组（`desc = 0` 映射默认描述符）。
对任意实例化都恒为 word 根的静态布局（含描述符恒缺失、落默认 word 的递归 / 透明回退）的
`Array.get` 与平坦 `Vec.get` 内联为 stride-8 单字装载；其余 `Array.get` 在元素边界物化 inline
元素，运行时对 word 布局走直接装载快路径；`Array.make` / `set` / `insertAt` 对 word 布局内联
填充或直写，不逐元素走通用 materialize。native `NpArrayLayout` 把 word 记录字段投影融合为
`@vuna@prim_arrayGetFieldLayout` 直读，聚合字段 / 嵌套投影暂回退物化。`Array.set` /
`insertAt` / `removeAt` 按源数组描述符 copy-on-write，空数组由调用点类型提示升级布局，
`dynToArray` 复用 `MutDynArray` 描述符直接复制 inline 字节。native 链接使用
`-z noseparate-code` 并固定 `.text` 默认地址 `0x401000`：保持函数地址与对齐不变，同时避免
`.text` 轻微增长跨 4KiB 页边界时产物多出整页对齐填充。

`Float` 字面量在 `Expr`/诊断保留源码文本；`Elab` 用单一精确解析转成 IEEE-754 binary64 bits，
Core/IR 只携带该规范 bits，native 以 `.quad` 常量落盘，不再由汇编器解析十进制文本。

`data` / `record` / `newtype` 共用统一族声明与 `DtDataShape`；构造子应用只有饱和 `TCon`，
记录类型应用是普通 `TGlobal`/`TApp` 脊，记录操作只保留 `TProj` / `TRecUpd` / `TProjAt`；
字段元数据只从统一族声明派生一次（接口不再单独保存 `RecordMeta`）。行式记录中 `Struct` 是
唯一积表示（字段按 label 规范排序、行擦除），名义记录用 `record` 包装 `Struct`，运行时即
`Struct` 值；闭形字段访问静态定位，开行投影由调用点计算 offset 证据，不再有 `HasField`。

## IR 与表示

- 零参效应箭头 `() ->{r} a` 与多参箭头共享 `TPi Unit` 表示，没有独立 `Action` 数据壳；
  Base/Test 表面只写箭头行。
- Core λ 槽（`LamSlot`）携带必选角色 `LamOrigin` 与可选类型注记；值层与 quote 保留该槽及
  应用脊的 multiplicity，λ 角色在构造点决定，下游不从类型形状反推。
- IR 只有单一带行函数箭头 `IrTyArrow`，显式携带从 Core 规范化下来的效应行（条目集合 +
  开放尾 / 不透明标记），随后续 IR pass 与 codec 透传，供 direct lowering / 优化判断，运行时
  仍擦除。`A ->{r} B` 与 `A -> (() ->{r} B)` 结构不同、不得折叠；零参动作值就是普通 `Unit`
  域箭头 λ，没有独立动作 thunk 角色。
- IR λ 不携带语义角色，定义运行时 arity 由 `Ir.Arity` 从根部连续运行时 λ 统一派生（Unit
  binder 也是普通参数）；无参数定义 `f = body` 是值定义，不合成 Unit λ。动作入口由 lowering
  合成唯一零参入口壳（handler 链包裹后应用 Unit），native 入口只调用零参目标，
  `IrEntry.isAction` 不参与调用约定。
- IR 的 binder 与节点类型槽必须显式存在（未知写 `IrTyOpaque`，不用空槽表示）。IR 节点不
  携带尾位置标记：函数结果位置只由 pass / codegen 的遍历上下文决定（定义体与 `IrLam` 体进入
  结果位置，实参、scrutinee、字段按值位置），跨边界搬运 lambda 体不再需要清理旧标记；native
  代码生成使用同一上下文，并在栈分配等禁止尾调用的场景按上下文关闭尾位置。
- 入口 `main` 的形状、语义行分类与内建展示类型由 `Core.MainEntry` 单一真源判定，Elab 收尾与
  Lowering/解释器共用。
- native 指令面是闭合类型：助记符、条件码、浮点运算、XMM 编号、scale 与立即数宽度由闭合枚举
  或有界类型表示，操作数按寄存器 / 立即数 / 内存索引区分；内存目标与源的合法形状由构造子类型
  约束（mem→mem 等不可构造）。`Render`、读写集合与操作数枚举对指令和枚举穷尽匹配，新增或删除
  分支必须在编译期同步。
- native 构造期索引状态 builder：`Native.Builder` 是构造期层而非第二套 IR——`Plan e0 e1 a`
  只累积现有 `Model.Instr` 的差 list，`erase` 立即擦除为 `List Instr`，`Render` / `Verify` /
  `Regs` / `Live` 仍只消费 `List Instr`。索引状态 `Env` 跟踪寄存器/槽值种类（`Uninit` / `Int` /
  `Bool` / `Ptr layout` / `F64Bits` / `Clobbered`）、flags 有效位、栈对齐与深度和 call clobber；
  顺序组合子（`seq` / `mov*` / `loadSlot` / `storeSlot` / `cmpRegs` / `testRegs` / `jcc` / `setcc` /
  `cmov` / `pushReg` / `popReg` / `call` / `emitUnchecked` 等）在构造期用 `So` 谓词拒绝读未初始化/
  已 clobber 值、flags 失效后使用、未对齐 call 等非法组合，`emitUnchecked` 是单条指令显式逃逸口并
  保守 havoc 状态，产物仍由 `Verify` 检查。默认 call clobber 集合直接取
  `Model.nativeCallerSavedRegs`，callee 元数据只保留 mayAlloc / maySlow / 结果 / clobber，不推导 GC
  根集合；callee-saved 保存/恢复与作用域配对仍由 `Native.Obligation` 检查
  （不造第二套义务机制）。运行时调用签名表是 `Native.Builder` 的闭合 `RtFn` 枚举 + `CallSig`
  （参数值种类、返回种类、clobber、mayAlloc / maySlow、noreturn），`rtFnSym` / `rtFnName` /
  `rtFnSig` 把符号与签名集中对齐；`callSigned` 构造期要求签名已登记、非 noreturn、栈 16 对齐且
  参数寄存器种类匹配，再经同一 `applyCall` 转移状态；`callNoReturn` / `callNoReturnJoin` / `retJoin`
  把不返回调用 / `ret` 后的冷路径与汇合标签显式建模并保持调用前状态，`callSignedRaw` /
  `callNoReturnRaw` / `jmpFn` / `jccFn` / `jccNoReturnFn` / `tailJumpSigned` / `leaCodeRt` 覆盖
  原始入口模板调用与带签名的尾跳转 / 条件 trap 分支 / 运行时函数地址加载；caller-saved 的 call clobber
  用独立 `ClobberState` 标记。模板使用的机器字内存、RIP 数据字、槽字、指针算术/字段读写/下标内存、
  栈调整（`subRsp` / `addRsp`，守卫 16 对齐栈）、`syscall`、保存上下文栈指针恢复、`lea`（数据 / 代码 /
  局部 / 基址偏移）、`JoinPoint` 多标签汇合与 `refreshState` 长模板检查点都进入构造期 `Env` 索引
  状态守卫，未建模的原始指令才经 `emitUnchecked` 逃逸。显式 `call`（手写 `CalleeMeta`）只保留给
  未迁移路径 / 外部目标。运行时模板迁移按函数族分批进行：已完成整数 / 位运算族（`add` / `sub` /
  `mul` / `bit_and` / `bit_or` / `bit_xor` / `bit_not` / `bit_shl` / `bit_shr` / `eq_int` /
  `neq_int` / `lt_int` / `le_int` / `gt_int` / `ge_int` / `nat_to_int`）、Nat / 除法族（`div` /
  `nat_add` / `nat_sub` / `nat_mul` / `nat_div` / `nat_from_int` / `nat_succ`，`trap_divzero`
  noreturn 冷路径）、字符串与字节拷贝族（`str_alloc` / `str_length` / `str_concat` / `str_copy_data` /
  `bytes_eq` / `str_eq` / `str_neq` / `bytes_cmp` / `str_compare` / `str_lt` / `str_le` / `str_gt` /
  `str_ge` / `str_from_int` / `str_at` / `str_substring` / `str_hash` / `effect_id` / `show_str` /
  `str_from_bytes` / `str_from_c` / `str_one_char` / `str_empty`；`copyBytesInstrs` 保留导出 API）、
  浮点 / Select 序列族（`float_from_int` / `int_from_float` / 4 个浮点算术 / 6 个浮点比较 /
  `float_abs` / `float_sqrt`，共享比较物化由 `Native.Select` 与运行时共用一个 Builder 组合子）、
  分配与慢路径族（`alloc` / `alloc_any` / `alloc_fast` / `alloc16` / `alloc32` / `alloc64` /
  `alloc_leaf` / `alloc_scoped` / `pow2_ceil` / `trap_oom` 及共享 `allocClassInstrs` /
  `allocFastSetupInstrs`）、fiber / 续延族（`shadow_stack_init` / `shadow_overflow` / `fiber_new` /
  `fiber_free` / `fiber_switch` / `fiber_switch_tail` / `fiber_entry` / `fiber_perform` /
  `restore_handler_loop` / `switch_to_handler` / `d_child_entry` / `d_handle_impl` / `d_handle` /
  `d_handle_a` / `d_handle_inline` / `d_perform` / `d_resume` / `d_resume_nt` / `d_selftest_*` /
  `op_double` / `op_add100` / `cleanups_unwind` / `cleanups_unwind_to`，旧裸 `List Instr` 与
  `stackSwitchContextInstrs` 已删除）以及 GC / 段索引 / 写屏障 / 诊断 / trap 报告与 trap / assert
  失败路径族（`init_gc` / `gc_collect` / `gc_try` / `write_barrier` / `gc_scan_words` /
  `gc_scan_mut_blocks` / `seg_find` / `seg_index_add` / `seg_index_init` / `gc_grow_mark` /
  `gc_now_us` / `gc_now_real_us` / `gc_log` / `gc_probe_start` / `gc_probe_end` / `gc_sweep` /
  `gc_sweep_slow` / `gc_free_push` / `gc_quarantine_push` / `gc_quarantine_release` / `gc_append` /
  `gc_trap_line` / `gc_hex` / `gc_trap_bad` / `gc_free_audit` / `gc_trap_report` 及 `trap_*` /
  `assert` / `prim_fail` / `todo`）。`CallSig` 覆盖参数 / 结果 / clobber / mayAlloc / maySlow /
  noreturn 事实；GC 模板片段边界经 `Builder.reindexPlan` / `refreshState` 做状态收口（不发射指令）。
  手写运行时模板的固定局部标签、固定帧槽与固定字段分别由 `Symbol` 的域标签工厂、
  `Model.slotRefAt` 与 `Native.Layout` 的域字段工厂构造；`Verify` 对所有 `SlotRef` 覆盖帧界并
  拒绝无帧函数引用帧槽。
- native 构造器结构化控制流与作用域句柄：`withBlockScope` 绑定全新词法 `Region` 作用域
  `Scope s n`，作用域内发放 `LabelHandle s`（`freshLabel` / `bindLabel`）与带类型级槽序号的
  `SlotHandle s n`（`allocSlot`）；标签/槽组合子（`labelHereScoped` / `jumpScoped` /
  `jccScoped` / `loadScopedSlot` / `storeScopedSlot`）要求句柄与当前 `Scope` 同 `s`，离开作用域
  或跨作用域引用在构造期被类型拒绝。`ifThenElse` / `ifThen` 分支前要求 flags 有效，两支必须从
  同一状态出发并在同一 `Env` 索引汇合（值种类 / flags / 栈对齐深度 / 槽种类均不可伪造）；
  `whileLoop` 要求循环头 flags 未定义、条件体结束时 flags 有效，回边状态与循环头在寄存器 / 槽 /
  栈上一致（flags 由条件体先建立，回边不比较 flags 是显式保守收敛规则）；`block` 在全新作用域内
  组合一段计划。所有控制流组合子只单向下降为既有 `LocalLabel` + `ILabel` / `IJmp` / `IJcc`，
  不改持久 IR；底层 `labelAt` / `jcc` 保留给未迁移路径作逃逸口，`Verify` 仍对所有 `List Instr`
  （含 `emitUnchecked` 与底层路径）兜底检查局部标签唯一/存在与槽界。
- native 运行时构造层的义务与 token：`Native.Obligation` 只读 `NativeFunc` / `List Instr`
  与 `Model` 的闭合事实，对 `FnFramed` 做基本块前向检查——prologue 保存集合与所有出口
  （`IRet` / 尾跳转 / 单出口 epilogue）的帧与 callee-saved 恢复配对（漏恢复、重复恢复、错序、
  恢复后再写、无保存却恢复、提前 `ret`），并对 `st_region_enter/leave`、
  `owned_scope_enter/leave`、`cleanup_push/pop` 调用做作用域配对检查；诊断是闭合枚举
  `ObligationKind`（稳定标签由 `obligationKindTag` 派生）。检查已接入
  `Native.Verify.verifyFunc` / `verifyProgram`，每次 native 构建经 `Module.verifyOutcome`
  执行，违反映射为 `NativeInternal`；生成码的 `st` 作用域按 region 外 / owned 内进入并
  逆序无条件退出，保证作用域标记在每条路径上配对。`FnLeaf` / `FnSyscall` 作为显式逃逸口在
  `ObligationReport.orEscapes` 单独列出（不静默豁免）；运行时模板归还调用方拥有的作用域链
  经独立释放工厂 `owned_scope_release_chain`（无帧叶子尾跳到 `owned_scope_leave`），不是
  本地作用域配对关闭；非返回尾转移（trap / `restore_handler_loop`）先关闭当前帧或改为
  无帧叶子，再按普通出口义务检查，不设按函数 + 目标登记的豁免。
- native 封帧前按指令实际引用的槽（含 pinned 栈块，保序保持相邻槽位移）做帧槽压缩，
  消除寄存器提升 / 死存储留下的未写槽洞；prologue 只清未写洞，复用帧（递归 / 回边）与大帧
  清全部帧槽（含对齐 padding），避免保守 GC 把栈上遗留的旧指针当根；栈实参与保存寄存器
  的 8 字节对齐空洞也立即清零。互递归堆降级组共享统一填充帧，保留原槽布局不做压缩。
  GC 段索引使用 16 项直接映射命中缓存加速保守根扫描的段定位。
- native 符号按作用域与类别分开：`LocalLabel` 仅作函数内控制流标签，`CodeSym` 表示函数 /
  运行时 / wrapper / 外部代码符号，`DataSym` 表示只读常量、字符串 / 浮点字面量、`.bss` 与闭包等
  数据符号；构造子不导出，只由 `Abi` / `Native.Symbol` 命名工厂或 `newLabel` 发出。`ICall`、
  `OpRip`、`ILeaData` / `ILeaCode` / `ILeaLocal`、`IJmpFn` / `IJccFn` 等指令携带类型化符号，
  `Render` 与 `Verify` 按类别检查未定义引用和跨类引用。
- `PtrRef` 的偏移只来自 `Native.Layout.FieldRef`：内置布局常量（字符串、块头、闭包、列表、数组、
  浮点、fiber、handler、segment、GC 诊断、观测槽、scratch、mut / owned header 等）与 `Ir.Layout`
  的 boxed record / variant / elem 查询集中定义，未知字段返回 `Nothing`，不回退到手写偏移；
  手写运行时模板 / 桥接固定偏移经 `Native.Layout` 的域字段工厂（`runtimeTemplateField` /
  `gcRootField` / `logField` / `obsField` / `bridgeField` / `stackProbeField` 等）构造，固定槽经
  `Model.slotRefAt` 表达为带 `Fin` 界的 `SlotRef`，固定标签经 `Symbol` 的域标签工厂发出，
  不再保留 `EscapeSite` 逃逸口；`Verify` 统一检查 `SlotRef` 帧界并拒绝无帧函数引用帧槽。
- native 语义测试在 `packages/compiler/tests/Native/`：`Builder` / `RuntimeSignatures` 校验构造期
  状态谓词、签名 / noreturn / tailJump 守卫与 GC / trap 族旧模板渲染对拍；`RuntimeTable` /
  `CompareSemantics` 校验
  共享比较表与整数 / 浮点比较序列的单源语义，`AllocPlan` 校验分配运行时标签、尺寸类空闲偏移、
  慢路径尾跳与 `str_alloc` 分档 / 叶标记，`StackLayout` 校验帧与栈实参对齐、prologue / epilogue
  保存恢复、`rt_stack_grow` 增长 / 上限与 `fiber_switch` 上下文切换结构。测试只作测试 oracle，
  不进入生产或运行时；GC 相关断言为过渡项，随 #1716 / #1810 移除 GC 时同步清理。可信基边界：
  不形式证明完整 x86-64、汇编器、链接器与内核语义，不覆盖全部指令集；运行时行为由这些结构契约
  与自举链 / 普通测试与 bench 指标共同保障。

## 效应 lowering

- effect 声明以结构化元数据（参数、闭合分类、flow、每个 op 的名字 / kind / 参数类型 / 结果类型）
  贯穿 Loader、模块导出、接口与精化环境；元数据显式区分可 handler 的 `EffectHandled` 与只占
  行标签的 `EffectLabelOnly`（`io` 与 `st`，无 sender / handler / evidence），行标签直接由
  effect 身份加参数构成。flow（`EffectUnrestricted` / `EffectLinear`）与闭合分类正交：`linear
effect` 精化期只允许 `fun` / `linear ctl`，缓存摘要复检同一约束；`io` / `st` 与
  `linear effect` 标为线性，普通 `effect` 恒为普通 flow。Core 行条目 `EffLabel <effect> params`
  自带 effect 身份，行线性统一查 `DtEffect.dtEffectFlow`（不按名字文本或 op kind 反推）；IR
  `IrRow.irRowLinear` 透传该事实并进入 codec、`irRowKey`、布局比较与模块 lowering 摘要。
- handler 降级按 effect 的 op kinds 选择组合子：无普通 `ctl` / `final ctl` 的 effect 使用线性
  continuation binder（`Rig1`），否则使用仿射 continuation binder（`RigAtMost1`）；`fun` 子句
  仍由合成续延包装隐式恰好恢复一次。QTT 收尾的线性流检查遍历 Core direct-style 求值顺序：若
  某次 effect / handler 调用之后仍有 `Rig1` binder 待使用，则要求调用行（以及 handler 的被处理
  effect 与 residual row）线性；调用前已消费的线性值不受限制。
- 编译器用闭合标准效应集合识别这些标签，在入口对 `main` 行里剩余的标准效应安装内部默认实现
  （转成 `{io}`），处理后只允许空行或 `{io}`；入口执行由 lowering 的隐藏边界完成，源码没有
  通用的行擦除函数。内部默认实现与 io 原语由编译器注入的内部运行时提供，源码不暴露默认
  handler 或 io 原语。用户 handler 先行消去自己的标签：纯子句得到 `() ->{} a`，真实子句留下
  `{io}`。
- native 后端只保留一套 direct 效应 lowering：`Ir.Evidence` 先做静态 handler / evidence
  绑定，`DirectEffect` 再把可证明的 tail-resumptive / abort handler 降成 direct 原语（含
  answer-row、栈内 abort 与 cleanup）；无法在编译期证明为 one-shot direct 形状的 handler
  直接报编译期错误，不存在其他执行路径。效应续延是一次性的：二次 resume 是错误，
  当前不支持多射续延。
- 运行时 drop / 释放协议把 handler abort / done、一次性续延消费 / 废弃、fiber 切换与释放
  写成显式 hook：`fiber_free` 在清槽前排空 cleanup、释放 owned scope 链并复位 region；
  inline handler 在 handler 帧保存 owned scope 边界，abort 分支回退 cleanup 到边界并释放该层
  owned scope（done / answer 路径不重复释放）；后台 handler 的 comp fiber 由 `fiber_free`
  回收。`Native.DropProtocol` 按 site 静态检查 hook 的存在、唯一与目标，并经
  `Verify.verifyProgram` 在每次 native 构建时对当前程序包含的运行时函数生产校验；handler
  abort 分支不能把 owned `Mut` 句柄或借用视图作为 answer 带出（`DirectEffect` 编译期拒绝，
  资源只能被消费或合法 drop）。运行时 `.bss` 计数在 `gcstart` / `gcend` 行尾追加
  `dropclean=` / `dropowned=` / `droprelease=` 供观测。

## 作用域、分配规划与运行时

- **st 作用域与 owned block**：Core → IR 保留显式 `@ir@st@scope` 作用域标记；native 在优化后
  可证明不逃逸且分配作用域不跨同一递归 SCC 调用的分配改走当前帧栈槽（递归的 heap 降级体
  回退堆原语；同层 `st` 作用域之间复用栈槽号；同函数内只做直接读写的 `STRef` 标量替换为
  元素值槽），其余路径保持 GC 堆原语。活跃 region `[regionBase, regionTop)` 与活跃栈/影子栈
  一样作为保守 GC 的根扫描，栈缓冲区 / 局部 region 不产生 GC 分配，其写路径按句柄标记跳过
  堆写屏障；栈槽与 region 随作用域 / 帧释放。内联容器与 typed arena 的句柄/缓冲区走独立
  owned block：元素按 `Ir.Layout` flat 布局内联存放（记录 stride、布局描述符树与扁平
  pointer map），GC 沿活跃 owned block 链表显式扫根；动态扩容分配新缓冲区、按 stride 搬移
  并释放旧块，逻辑下标与 `NodeId` 保持稳定；作用域退出由 `@ir@st@scope` 边界统一释放该层
  登记的句柄与缓冲区。`Mut` 的具体布局调用点在 Lowering 生成布局描述符树并降级为独立 owned
  inline block（非 GC 分配区 + 显式 pointer map 根扫描），嵌套 record / sum 按 flat 布局递归
  转换；`Mut.update` 原地写字段 / tag，`Mut.read` 在非逃逸 record 投影上与字段读取融合、
  word 根只读字后释放块，逃逸 record / sum 在边界物化一次。`Borrow.read` 复用同一份布局
  事实降级：根描述符是 word 时只读复制一个字、不分配；仅被 word 字段投影（含嵌套 record
  投影）消费的聚合读取直接按 owned inline 偏移 `mut_peek_word`、不构造 boxed 中间值；
  其余用途（整值交出、别名、非投影消费、带 payload sum / 回退布局）仍走 `mut_read_copy`
  物化——借用回调是纯的、没有可放置的活跃 region——并在分配报告里登记为
  `borrow-materialize` 类别，不静默走 GC。
  `MutArray` / `MutDynArray` / `Arena` 的分配点在 Lowering 按
  元素 flat 布局生成数组数据块描述符（`block_kind=1`，带 stride 与元素 pointer map）并分配
  owned 缓冲区；缓冲区的扩容搬移、元素读写/物化与作用域释放由 native 运行时实现。
  `Borrow` / 容器元素借用 / record 字段投影借用契约的单一元数据表（规范身份、展示名、运行时
  arity、直接调用策略、回调 / selector 形态与 lowering 策略）在 `Common.Intrinsics`，Elab 与
  Lowering 共同读取；非直接使用报 `TC_BorrowNonDirect`，非法回调 / selector 形态报
  `TC_BorrowCallbackShape`，Lowering 只处理直接契约调用，不保留 `@vuna@Cell` 回退路径。
  `withBorrowField` / `inoutField` 的 selector 直接 projection lambda 解析为 `Ir.Mut` 字段路径，
  偏移与字段描述符复用 `Ir.Layout`；运行时经 `mut_field_load` / `mut_field_store_free`
  （只读路径的 `mut_discard` 由 owned 规划释放事实发射）复用临时 owned block 的既有借用原语。
  `Borrow` / `BorrowMut` 视图底层使用专用内部标记 `_BorrowView`
  （`Common.Intrinsics` / IR 的 `IrTyBorrowView`），与 `STRef` / `Ref` 的 Cell 引用分开；布局、
  校验、codec 与缓存 key 同步覆盖该表示，运行期 ABI 仍是 owner block 指针。
  Lowering 在程序级环境里用 `Ref` 缓存一次构建的 `Ir.Layout` 声明表，供每个 `Mut` / 借用 /
  容器布局调用复用。
- **owned 释放规划**：共享 IR pass `Compiler.Ir.Owned` 在分配规划之后、代码生成之前识别
  `IrTyMut`（含去装箱 newtype），跟踪 owned 句柄的移动 / 消费（函数实参按被调签名区分移动与
  只读借用视图、`Mut.update` 别名链、借用契约返回的 `Borrowed` owner 模式）与字段 / 容器借用
  的临时 owner block（加载原语产出 owned、store-free 消费第三参且首参非消费借用，视图别名含
  `Borrow.update` 传递别名折算到 owner），并插入显式
  `@ir@owned@drop [kind, placement, binder, inner]` 事实；闭合枚举 `IrOwnedDropKind` /
  `IrOwnedDropPlacement` 区分未使用 / 模式未用 / 最后使用与前后位置，分支逐路径释放。native
  代码生成只消费事实发射 `mut_discard`，不重新推断释放点；运行时把块挂回尺寸类空闲链供后续
  分配复用，`gcend` 行尾额外给出 `oalloc=` / `ofree=` / `oreuse=` 观测计数。`Ir.Validate` 的
  分配规划校验同时验证 owned 事实目标、路径上的恰好一次消费 / 释放 / 返回与无释放后使用；
  捕获 owned 的 lambda 显式拒绝。`IrTyMut` codec tag 追加在末尾，接口哈希与 native 代码生成
  表示版本随释放表示升级。
- **分配规划**：闭合 flat record / data 构造与更新直接写 pinned flat 块 / 调用方 sret，不产生
  堆或 region 分配点；回退到箱化路径的构造与更新、list / 容器构造子在 native 优化之后、代码
  生成之前由共享 IR 分配规划显式标注放置事实：栈、带作用域身份的迭代 region、模块内目的地分配，或带原因
  （无作用域 / 逃逸 / 未知被调 / 暂不支持形状）的 GC 回退；只有作用域内生命周期可证明不逃逸
  的构造点进入 region，native 代码生成只消费事实而不重新推断。返回新构结果的模块内定义若
  所有引用都是作用域内饱和直接调用且结果不逃出该作用域，其返回构造标为目的地分配，直接写入
  调用方当前活跃的迭代 region（零复制）；未知 / 高阶 / 递归 / 无作用域或逃逸路径保持显式 GC
  回退。字符串运行时构造（`++`、`strFromInt`、`strSubstring`、`strShow`、`strPack`、
  `strConcatMany`、模板展开与多段拼接）同样由分配规划标注放置事实：作用域内被消费的临时字符串
  走迭代 region（调用点设置字符串分配目的地，运行时 `str_alloc` 选择 region 分配），逃逸 /
  无作用域路径保持显式 `GcFallback`。数组运行时构造（`arrayEmpty`、`arraySet`、
  `arrayInsertAt`、`arrayRemoveAt`、`arrayMake`、`arrayFromList`、`arrayToList` 与
  `dynToArray`）同样由分配规划标注放置事实：作用域内被消费的临时数组与桥接列表走迭代 region
  （调用点设置共享的运行时分配目的地，运行时经 `alloc_scoped` 选择 region / GC），逃逸 /
  无作用域路径保持显式 `GcFallback`；数组运行时按元素描述符的 pointer map 区分 leaf 与可扫描
  对象，`Array` 的 COW 布局创建同样经共享分配目的地选择 region / GC。带捕获的闭包环境（有参数且自由变量非空的 `IrLam`
  作为值）同样由分配规划标注放置事实：作用域内被立即消费且不逃逸的闭包环境走迭代 region，
  无捕获静态闭包与饱和立即应用的 lambda 不分配环境，逃逸 / 无作用域路径保持显式
  `GcFallback`。年轻 `st` 作用域内直接逃逸到直接外层本地作用域的叶无指针不可变构造
  （运行时字段 kind 均为立即数标量 / 纯枚举）标为 `IrAllocPromoteCopy`：值仍在内层 region
  构造，边界处经 `st_region_promote` 前向重叠安全复制进外层 region 并更新当前作用域检查点，
  作用域退出时保留副本；没有外层本地作用域、含指针 / 不确定字段、线性 / owned / 可变句柄 /
  借用视图或其它逃逸形态保持显式 `GcFallback(escapes-scope)`，不静默复制（过渡项见
  `TODO.md`）。回退形态的 record 更新同样作为构造类分配点规划；其他实际在运行时落到 GC 堆的原语
  （可变 / 借用边界物化、字符串拆包桥接、数组 / `Vec` 内联元素物化、宿主结果包装与 direct
  handler 分配等）由共享 IR 的闭合清单识别，统一写出 `GcFallback(runtime-primitive)`，未接入
  作用域放置协议前保持显式原因，不在 runtime 里静默分配；`st` 的栈分配标记在报告中按栈放置
  列出，owned 非 GC 堆分配族（`prim_mutNewOwned` / `prim_mutAlloc` / `prim_dynNewLayout*` /
  `dyn_elem_load`）单独按 `owned` 类别与 `owned` 放置显式列出，不混入 GC 回退也不从报告消失。
  规划后校验器要求每个已识别分配点（构造子 / record 更新 / 运行时字符串与数组 / 其他运行时原语 / 捕获闭包）
  恰有一个事实、runtime-primitive 事实只能使用显式回退、region 事实引用包围它的作用域、
  提升复制事实只能指向直接外层本地作用域且只包叶无指针不可变构造子、目的地分配只出现在定义体
  且调用点在作用域内；未分类的分配操作直接校验失败。native 代码生成
  只消费放置事实（构造子、record 更新、闭包环境与运行时构造；runtime-primitive 回退保持原
  生成路径），不在 codegen 重新决定分配。`vuna build --alloc-report` 复用同一规划 / 校验结果
  输出确定性分配报告（按定义逐点列出类别、放置、回退原因与派生 `boundary=`，头部给出总点数、
  GC 回退数、不同边界数与 `copy-sites`），不另建 profile / ledger 文件。`boundary=` 只从放置
  事实派生：`scope:N` / `caller`（调用方活跃 region，原目的地分配）/
  `escape:escapes-scope`（未覆盖逃逸的登记回退边界）/ `promote:scope:N`（提升复制目标外层作用域）/ `fallback:<reason>` / `none`；
  `copy-sites` 按 `IrAllocPromoteCopy` 放置事实计数。region 生命周期读数走 native 运行时诊断（`gcstart` / `gcend`
  行尾 `rlive=` 当前 fiber 保留、`ralloc=` 累计 region 分配、`rpeak=` 单 fiber 高水位（跨
  fiber 取最大）、`rfreed=` 复位累计释放、`renter=` 进入作用域次数、`rcopy=` / `rcopyb=`
  提升复制累计次数 / 负载字节；同一行尾还有 owned 分配器 `oalloc=` / `ofree=` / `oreuse=`
  与 drop 观测 `dropclean=` / `dropowned=` / `droprelease=`），由 `bench/run.sh --obs`
  分别汇总成 `native.region` / `native.owned` / `native.drops`；统计只在
  运行时 `.bss` 计数器上累加，不参与分配决策、不进 codegen，也不计入 GC `live` 或内存预算。
  零 GC / region / owned 夹具（如 `scoped_*` / `scoped_escape` / `owned_reuse_loop` /
  `service_loop`）不设
  独立断言门禁：行为由普通 `vuna test` 覆盖，`gc` / `zero_gc` / `region` / `owned` / `drops`
  读数作为 `bench/run.sh --obs` 的普通确定性指标与其它指标同阈值对比（默认库顶层 CAF 等
  其他未覆盖路径仍保留显式回退原因）。长期服务循环的有界性验收口径（迭代临时归零、跨迭代
  保留集可控与编译器自举同口径）以 [ownership.md](ownership.md)「服务循环有界性验收口径」
  为单一真源。分配事实中的 region 目标使用闭合的结构化表示：
  `IrAllocTargetLocal`（词法局部作用域，必须是最内层活动 scope）与 `IrAllocTargetCaller`
  （调用方活跃 region，原目的地分配；只允许出现在无局部作用域的分配点）；函数 region 参数
  下标仍由签名派生的 `IrDefRegionSig` / 摘要记录（`IrRegionParam i`），但不再作为分配目标
  表示（运行时 region 索引擦除，当前不承接按参数 region 的分配）。函数级 region / 分配摘要是一个结构化签名：
  region 参数个数、结果分配目的地与结果 home region、参数值共享（`paramSharing`）与参数 region
  关系分开记录、签名可推出的 outlives 方向、闭包捕获携带的 region（含借用作用域
  `IrRegionBorrow`）、借用作用域约束（不得逃逸 + 契约种类）、分配类别（含 promote-copy）
  以及参数 / 结果的规范值布局摘要（`iafsValueLayout`，由 `Ir.Layout` 派生）；其中 region
  参数 / 结果 / 参数 region / outlives 由 Lowering 从 Core 定义类型派生的
  `IrDefBody.defRegionSig` 唯一提供（族 region 参数位置来自族 kind 的 Pi 链），定义体内的
  借用作用域事实（作用域序号、契约种类、借用视图 binder）由 Lowering 的借用契约 lowering
  写入同一签名的 `drsBorrowScopes`，捕获 region 由闭包捕获的运行时形参或借用视图经该签名
  派生，跨包摘要只保留纯约束、不携带 binder 编号。摘要作为编译期元数据随模块接口保存，参与接口哈希、接口
  codec 与 native 分配摘要版本（版本段同步换代）；跨包
  已知直接调用凭摘要参与目的地分配，摘要缺失或不匹配时写显式 `GcFallback` 原因，不静默退回
  GC。摘要不进入用户类型或定义性相等。region 检查点重置复用现有作用域退出与 handler abort /
  fiber 快照路径。
- **region outlives 检查**：Elab 维护活跃词法 region 作用域、函数 region 参数与参数类型推出的
  outlives 假设；表达式检查与推断在期望 / 结果类型上校验嵌套 region 方向（内层值必须 outlive
  容器 region），违反给稳定诊断 `TC_RegionOutlives`；方向规则与跨函数摘要真源见
  [architecture.md](architecture.md) 与 [language.md](language.md)。
- **栈、fiber 与 GC**：native 运行时带单线程 fiber 调度器与 GC。主线程与 fiber 各有一块独立
  可增长栈：启动只映射较小初始容量（主线程默认 1 MiB，fiber 256 KiB，均为 `MAP_NORESERVE` +
  一页 `PROT_NONE` 护栏；`VUNA_NATIVE_STACK_MIB` 只设置主线程初始容量）。函数序言拿
  `rsp - frame` 与当前 fiber 的低水位阈值比较，触底时由运行时搬迁到更大的映射（容量翻倍到
  满足活跃帧 + 当前帧 + 余量，上限 512 MiB），同步把活跃栈内指向旧栈的指针字整体加偏移
  （同保守 GC 的扫描口径）、修复 fiber 槽（`sp/lo/hi/mapBase/mapBytes`）、`rt_stack_limit` /
  `rt_stack_top` 与 handler 快照里的结构性栈指针，旧映射 `munmap`。增长超限写确定性
  `stack overflow`（exit 2），`mmap` 失败报 `oom`；漏检或进程栈护栏页仍由 SIGSEGV handler
  （altstack）转成同样的确定性错误，大栈帧按页探测。单递归且自引用全在结果位置 / 构造子末字段
  的函数做 TMC 原地构造降级（带写屏障）；其余自递归与互递归 SCC 中全是饱和直接调用且存在
  非尾调用的组做显式堆栈降级：组内共享按最大槽数填充的活动帧，非尾调用只把续点活跃槽存进
  当前 fiber 私有的影子栈（`MAP_NORESERVE` `mmap`，不在 GC 堆上，GC 扫
  `[shadowBase, shadowTop)` 活跃区作为根；帧头只存续点与先前帧指针，不写屏障、不分配 GC
  对象），尾调用安全并行拷贝后直接跳转；小的递归定义带原生栈快路径，当前 fiber 原生栈用量
  超过 1 MiB 才切到影子栈体（大定义只留影子栈体），浅层递归不为影子帧付固定开销。这些局部
  降级仍不依赖运行时栈检查，高阶递归与间接深调用链由统一的可增长栈兜底。
- **资源限制**：native 产物启动时从 env 读预算，不进 codegen（同一 IR 的产物逐字节确定）：
  `VUNA_NATIVE_MEM_LIMIT_BYTES` 是每进程 GC 堆（live set + 单次分配）上限，缺省 1 GiB 且按
  live 自动抬高，显式设置即固定上限，放不下先常规回收（回收后仍超出预算则强制整堆回收）、仍然超出就原地报
  `vuna: runtime error: memory limit exceeded`（exit 2）；`VUNA_NATIVE_TIMEOUT_MS` 是总超时；
  `VUNA_NATIVE_STACK_MIB` 只设主线程初始栈容量。`VUNA_NATIVE_INHERIT=1` 让并行成员 / 测试
  worker 子进程继承同一组预算。仓库自己的工具链（devShell、门禁、自举链派生）统一从根
  `budgets.toml` 导出内存预算，口径与放宽方式见 [process.md](process.md)。

## 自举与缓存

`bootstrap.lock` 固定上一版发布的 `vuna` 产物（stage0，不重新编译）。Nix 派生
`release-vuna` 解包并校验 sha256，随附 `lib/vuna/packages/{prelude,base,test}` 源码与
`lib/vuna/default-packages.toml` 默认包清单（分别提供 `Prelude` / `Base` / `Test`）。链为：

```text
stage0（release-vuna） → stage1（.#src-vuna-stage1）
  → stage2（.#src-vuna-stage2） → stage3（.#src-vuna-stage3）
```

- stage0：锚点，检查当前源码全仓（本地快速验证与 PR 的 `stage0-elab`）。
- stage1：stage0 编译当前源码得到的 `vuna`；PR 门禁复用 stage0 状态缓存构建 stage1，再用
  stage1 检查当前源码全仓、跑包内测试语料并与旧锚点做全量 obs 性能对比。
- stage2 / stage3：stage1 / stage2 依次编译同一份源码；发布判据 `stage2 == stage3`，发布时
  用 stage2 检查当前源码、跑 `test --all` 并通过旧锚点 vs stage2 的全量 obs 性能门禁。

自举时每一跳的编译器都用当前仓库的编译器源码与三个默认库源码（构建目录携带根 manifest，
按 workspace override 解析默认包）重新编译，产物再装入当前仓库的三个库源码。锚点必须能编译
当前源码（含当前默认库）；判据是 `stage2 == stage3`，发布时 stage2 还必须通过 elab / test /
性能门禁。发布产物只包含 `vuna` 二进制与 vuna home 数据（Prelude/Base/Test 源码与身份文件），
不含 `.s`。
锚点只由 `scripts/release/pin-bootstrap.sh` 更新。构建派生在 `nix/build/compilers.nix`；链与
产物校验在 `scripts/release/bootstrap.sh`。默认 devShell 提供上一版钉住的 `stage0-vuna` 与
工具链；当前源码的 `vuna` 由 `scripts/dev/dev-loop.sh` / `nix build .#src-vuna` 按需构建。

编译器按源文件语义内容与包环境做增量检查与代码生成；精化产物（`CheckedModule` / 持久化
`ElabUnit`）默认保存在包目录 `.vuna/`，`VUNA_PKG_STATE` 非空时整体重定向，只读包目录
回退到用户缓存根；落盘布局为
`<状态>/prelude/artifacts/checked-module/<pkgKey>/<模块路径>/<槽地址>.elab`，位置/文档
sidecar 为 `<状态>/prelude/artifacts/location-table/<pkgKey>/<模块路径>/<原始源摘要>.loc`。
编译器身份分两层：`build-id` 是编译器包源闭包 + 依赖身份的源码身份（不含 CLI / test-runner，
跨目录 / 阶段稳定）；`cache-tag = hash(build-id, 构建它的编译器源码身份)` 是缓存行为身份，
用于帧 tag、native 变体路径、`build-meta.compiler`、test bundle 指纹与 CI stage1 缓存键，
不再使用整份二进制哈希。打包脚本在 stage1 产出后通过 `vuna build --identity-only` 用新二进制
自身计算并回写身份文件。
槽地址只由格式版本、包身份、模块名、语义源摘要与包环境（manifest 语义投影 + 依赖 manifest
语义投影 + 编译器源码身份 + release/debug）决定。语义源摘要只编码 token 语义流，不含
注释 / 空白 / span / docs / 路径；位置 sidecar 帧头记录语义摘要与语义锚点，载荷保留定义的
文件 / 行 / 列，精化载荷不再携带 `euDefLocs` / `euDocs`（语义锚点只在精化时瞬态携带，不落
载荷）。注释或行移动只更新
sidecar 并重定位运行时位置行，槽位命中不触发精化重算。直接依赖不再进路径或包环境，而是把上游 `euIfaceHash` 写进载荷
`euDepHashes`，读侧按当前接口摘要表逐条校验、上游先接受下游再引用（定点）。因此依赖模块
的注释 / 位置变化不改接口摘要、不失效依赖方；依赖接口变化时按 miss 重算并覆盖槽位。`build`
与 `elab` 共用同一份精化 / 接口产物。`Prelude` 模块由随安装分发的 prelude 包源码在运行时
加载并缓存，二进制不内嵌精化产物。检查/精化/码生成始终只有 DT 一条路径。位置路径按路径
所属包的包目录归一（跨包读取同一模块得到同一相对路径）。
模块级 lowering 产物 `ModuleIR`（规范化 `IrUnit`）落
`<状态>/prelude/artifacts/module-ir/<pkgKey>/<模块路径>/<地址>.ir`，只持久化 pre-assembly
单元，不持久化整程序 `IrProgram`。`CheckedModule` 与 `ModuleIR` 的地址入口中立：不含
入口名、入口文件或入口闭包；入口只属于最上层 Product / 装配根。`ModuleIR` 地址由格式
版本、模块的 CheckedModule 槽地址与模块级 lowering 消费事实摘要决定：消费事实只包含本模块
data / def 以及被引用闭包里的外部 data 布局、外部 def 类型签名（不含普通运行时定义体）、
外部 global 签名、契约名与字典族元数据；模块 lowering 用这份事实重建局部 `LwEnv`，不依赖
整程序 `LwEnv` 或 import 闭包。无关模块、无关包、注释、行移动、更换 app 入口或上游普通
运行时函数内部体变化不改变地址；被消费的布局 / 类型签名 / 类型级体 / 契约变化才 miss。
入口收尾合成定义（`@vuna@main_entry` / `@vuna@main_show`）与入口壳不进入任何模块 `IrUnit`，
由装配层按当前入口作为独立 Product 根单元 lowering；`initGuard` 也在装配阶段施加到根入口
定义，入口模块自身保持可缓存。native 整程序 direct 降级 / prune 与代码生成仍在整程序
装配后的临时程序 IR 上执行一次，从入口种子可达闭包裁剪，不把 whole-program pass 结果或
模块 ASM 写回模块缓存；所有 `.s` 文件按当前入口每次重新渲染写出。载荷写入前剥掉定义 span，
装配前按当前 `DtDef` 贴回，因此注释/行移动命中 `ModuleIR` 后仍能生成当前源位置。装配层从
命中/重算的单元重新做程序级 SCC、binder 编号、入口壳与 `validateProgram`；缺失、版本不符
或损坏按 miss 重算。
`VUNA_IFACE_WRITE_OFF=1`（发布冷自举链的一次性派生）同时跳过 `ModuleIR` 读写与地址闭包
计算，不把不会再被读取的整模块 IR 落盘或解码。PR 的 stage1 缓存构建不设 `VUNA_ELAB_FULL` /
`VUNA_IFACE_WRITE_OFF`，复用 `VUNA_PKG_STATE` 中 stage0 稳定身份产出的 ElabUnit / ModuleIR；
CI 按锚点、平台、产物种类分段缓存，恢复旧状态只会产生可定位但失配的旧槽位。
lowering 输入（datas / defs / globals）按名
规范排序，保证全量与增量接口装配在冷 / 暖构建下得到逐字节一致的定义顺序与 `.s`。
`build --debug` 与普通构建各自重新生成行表。

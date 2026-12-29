# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。
与版本或锚点绑定的兼容语料也在此登记（目的、后续去向、移除或改写条件）。

## v0.1.1-alpha.16

- `#1634` 数组元素布局落地后保留旧运行时符号 `arrayEmpty` / `arrayMake` / `arraySet` /
  `arrayInsertAt` 作为兼容包装：它们转发到布局感知的 `*_layout` 符号并传入默认单字描述符，
  供旧锚点生成的 IR / 既有产物继续运行；源码 lowering 与 native 内联已定向到布局感知符号。
  移除条件：锚点钉住包含数组元素布局的版本（`v0.1.1-alpha.16`）且旧产物 / 缓存无需兼容后，
  删除旧符号包装及其 `nativeRtTarget` / arity / 运行时表条目，并同步 `ifaceHashVersion` /
  `native-unit-codegen` 与运行时表测试。（允许版本：`v0.1.1-alpha.16`；验收：
  `stage0-vuna test packages/compiler`、`scripts/ci/check-alloc.sh` 与 `scripts/gate.sh local`）。
- 行缩写 `Base.Effect.cli` 的跨模块解析需要编译器在签名阶段预登记行缩写占位；旧锚点
  （`v0.1.1-alpha.15`）在同一项目源编译时按依赖者在前顺序看不到尚未精化的跨模块行缩写。
  入口 `apps/Main.vuna` 与生成的测试 wrapper 暂用本地转发别名（`cli : Row` + `cli = Base.Effect.cli`）
  兼容旧锚点。移除条件：锚点钉住包含 `Elab.Driver.rowAliasEntries` 预登记的版本后，删除本地转发别名，
  直接使用 `{cli}`（并把 `Test.Case` / `Test.Engine` 等统一回调行也切到 `cli`）。（允许版本：
  `v0.1.1-alpha.16`；验收：`scripts/gate.sh local`、`stage0-vuna test packages/compiler` 与自举固定点通过）。
- `#1780` owned 最后使用规划首版覆盖直接 `Mut` 句柄（`IrTyMut` / 去装箱 newtype）、`Borrowed`
  立即匹配的 owner 字段与分支逐路径释放；捕获 owned 的 lambda 由 IR 校验显式拒绝。经普通
  record / data 聚合构造器跨函数传递 owned 句柄、以及其他非直接聚合所有权流动尚未规划（内联
  容器 / arena 继续由作用域链释放，借用临时块继续显式释放），当前不将其静默降级到 GC 路径。
  移除条件：`#1776` / `#1807` / `#1809` 收口前补齐聚合 owned 所有权规划，或对构造器携带 owned
  且未被立即解构的 IR 形状显式拒绝并删除本过渡说明。（允许版本：`v0.1.1-alpha.16`；验收：
  `stage0-vuna test packages/compiler`、`scripts/ci/check-alloc.sh` 与 `scripts/gate.sh local`）。
- 跨 region 提升复制首版只覆盖“当前 `st` 作用域体直接为叶无指针不可变构造子（字段运行时 kind
  是立即数标量 / 纯枚举）且存在直接外层本地作用域”的形状；无外层本地作用域、作用域体经
  let / cast 间接返回、字段含指针 / 句柄 / 借用视图、运行时字符串 / 数组 / 闭包以及线性 /
  owned / 可变句柄仍保持显式 `GcFallback(escapes-scope)` 或按原语义拒绝，不做隐式复制。移除
  条件：`#1807` / `#1810` 收口前扩展覆盖或改为稳定编译期拒绝并删除过渡回退（允许版本：
  `v0.1.1-alpha.16`；验收：`stage0-vuna test packages/compiler`、`scripts/ci/check-alloc.sh`
  与 `scripts/gate.sh local`）。
- native 侧显式布局逃逸口仍保留：`Native.Symbol.EscapeSite` / `escapeLabel` 与
  `Native.Layout.escapeField` / `Native.Model.escapeSlot` 用于手写运行时模板、ABI 页探测、
  prologue 清洞、GC 根扫描、日志 / 观测模板、Module 桥接与 `Select` / `Regs` / `Live` 派生标签；
  这些位置尚未全部改为结构化布局或命名工厂。`LocalLabel` 保留逃逸站点，`RawSlotRef` 保留
  站点；`Native.Verify` 覆盖逃逸槽帧界并拒绝无帧函数引用帧槽。`#1817` 已把整数 / 位运算函数族
  迁到 `Native.Builder` 的 `RtFn` / `CallSig` 签名表（`add` / `sub` / `mul` / `bit_and` / `bit_or`
  / `bit_xor` / `bit_not` / `bit_shl` / `bit_shr` / 6 个整数比较 / `nat_to_int`），删除该族旧裸
  `List Instr` 构造入口；`#1844` 已迁移 Nat 算术与除法族（`div` / `nat_add` / `nat_sub` /
  `nat_mul` / `nat_div` / `nat_from_int` / `nat_succ`），`CallSig` 增加 `noreturn` 事实与
  `callNoReturn` / `callNoReturnJoin` / `retJoin` 冷路径汇合组合子，`trap_divzero` 登记为 noreturn
  签名并由 `callNoReturnJoin` 覆盖（模板本体仍是裸 trap 入口）。`#1844` 已完成全部剩余批次：
  字符串与字节拷贝族（`str_alloc` / `str_length` / `str_concat` / `str_copy_data` / `bytes_eq` /
  `str_eq` / `str_neq` / `bytes_cmp` / `str_compare` / `str_lt` / `str_le` / `str_gt` / `str_ge` /
  `str_from_int` / `str_at` / `str_substring` / `str_hash` / `effect_id` / `show_str` /
  `str_from_bytes` / `str_from_c` / `str_one_char` / `str_empty`；`copyBytesInstrs` 保留导出 API）、
  浮点 / Select 序列族（`float_from_int` / `int_from_float` / 4 个浮点算术 / 6 个浮点比较 /
  `float_abs` / `float_sqrt`）、分配与慢路径族（`alloc` / `alloc_any` / `alloc_fast` / `alloc16` /
  `alloc32` / `alloc64` / `alloc_leaf` / `alloc_scoped` / `pow2_ceil` / `trap_oom` 及共享
  `allocClassInstrs` / `allocFastSetupInstrs`）、fiber / 续延族（`shadow_stack_init` /
  `shadow_overflow` / `fiber_new` / `fiber_free` / `fiber_switch` / `fiber_switch_tail` /
  `fiber_entry` / `fiber_perform` / `restore_handler_loop` / `switch_to_handler` / `d_child_entry` /
  `d_handle_impl` / `d_handle` / `d_handle_a` / `d_handle_inline` / `d_perform` / `d_resume` /
  `d_resume_nt` / `d_selftest_*` / `op_double` / `op_add100` / `cleanups_unwind` /
  `cleanups_unwind_to`；旧裸 `List Instr` 与 `stackSwitchContextInstrs` 已删除）以及 GC / 段索引 /
  写屏障 / 诊断 / trap 报告与 trap / assert 失败路径族（`init_gc` / `gc_collect` / `gc_try` /
  `write_barrier` / `gc_scan_words` / `gc_scan_mut_blocks` / `seg_find` / `seg_index_add` /
  `seg_index_init` / `gc_grow_mark` / `gc_now_us` / `gc_now_real_us` / `gc_log` / `gc_probe_start` /
  `gc_probe_end` / `gc_sweep` / `gc_sweep_slow` / `gc_free_push` / `gc_quarantine_push` /
  `gc_quarantine_release` / `gc_append` / `gc_trap_line` / `gc_hex` / `gc_trap_bad` /
  `gc_free_audit` / `gc_trap_report` 及 `trap_*` / `assert` / `prim_fail` / `todo`）。`CallSig`
  覆盖参数 / 结果 / clobber / mayAlloc / maySlow / noreturn 事实，`ClobberState` 紧凑标记 caller-saved
  整体破坏；Builder 补齐 `callSignedRaw` / `callNoReturnRaw` / `jmpFn` / `jccFn` / `jccNoReturnFn` /
  `tailJumpSigned` / `leaCodeRt` / `JoinPoint` / `refreshState`、机器字内存与宽度 / RIP 数据字 /
  指针算术与字段 / 下标内存 / 栈调整 / `syscall` / `rep movsb` / `bsr` / 无符号除法 / `lea*` 等组合子。
  GC 模板片段边界仍用显式审计的 `assumeTemplateRegs`（`gcKeep`）与 `assumeTemplateState`
  （`gcResetAll` / `gcStart`）归一化状态（不发射指令，仅手写模板迁移用）；未迁移的宿主系统调用包装
  与模板中的手写固定局部标签（如 `Sym.escapeLabel EscapeGcRoot` / `EscapeRuntimeTemplate`）、裸帧槽
  与固定字段偏移继续保留显式 `emitUnchecked` / `EscapeSite` 逃逸并由 `Verify` 覆盖。移除条件：为运行时
  模板 / 桥接固定偏移与派生标签补齐结构化字段 / 符号工厂并清零 `EscapeSite` 使用，删除
  `assumeTemplateRegs` / `assumeTemplateState`（由结构化控制流 / 作用域句柄完全覆盖），且全部运行时
  函数族完成签名表
  迁移；验收：`stage0-vuna test packages/compiler`、`scripts/gate.sh local` 与 `bench/programs`
  的 `--emit-only` 产物对比保持行为不变。（允许版本：`v0.1.1-alpha.16`）
- `IrRegionParam` 分配事实与摘要 `IrAllocRegionParam` 保留表示但分配侧仍没有生产者：region 索引
  在运行时擦除，代码生成只分配到当前活跃 region，尚不能按参数 region 分配。当前只做
  `defRegionSig.drsArity` 范围校验与 `IrRegionCaller` 形态统一（摘要的 region 参数 / 结果 home
  region / outlives / 捕获 region 已从 Core 类型派生）；等运行时 region 身份穿参或调用点实例化
  规则落地后接上分配侧生产者（若决定放弃该方向则删除表示）。（允许版本：`v0.1.1-alpha.16`；
  验收：`stage0-vuna test packages/compiler` 与 `scripts/gate.sh local`）。
- `Base.Effect.St` 保留显式 `export effect st (s : Region)` 与 `Loader.Effects.markBaseStDecls`
  兼容壳：当前锚点（`v0.1.1-alpha.15`）的内建 `st` 注入仍是裸 `s : Type`（二进制已固定，
  不随源码更新），需要源码显式声明供旧锚点跳过注入；新编译器把该声明归为 `EffectLabelOnly`。
  移除条件：锚点钉住包含本改动的版本（`v0.1.1-alpha.16`）后，从 `Base.Effect.St`
  删除显式 `effect st (s : Region)` 声明并删除 `markBaseStDecls` 转换（保留编译器注入的
  Region 参数 label-only st）。（允许版本：`v0.1.1-alpha.16`；验收：`scripts/gate.sh local`、
  `stage0-vuna test packages/compiler` 与自举固定点通过）。
- `Native.Obligation.runtimeScopeReleaseEscapes` 把运行时模板里的整链释放调用（`fiber_free`
  的 `owned_scope_leave`、`d_handle_inline` abort 的 `owned_scope_leave`）登记为显式 scope
  逃逸口，由 `ObligationReport.orScopeEscapes` 单列；这些 helper 释放调用方拥有的链，不在
  本地打开作用域，因此不参与本地 enter/leave 配对。移除条件：`#1816` 词法 scope 句柄或
  运行时模板结构化释放工厂接管这些整链释放后删除逃逸口与登记（允许版本：
  `v0.1.1-alpha.16`；验收：`stage0-vuna test packages/compiler` 与 `scripts/gate.sh local`）。
- `Native.Obligation` / `Native.ScopeToken` 已接入 `Native.Verify.verifyFunc` /
  `verifyProgram`（`Module.verifyOutcome` 每次 native 构建调用），义务违反以稳定
  `ObligationKind` 标签映射为 `NativeInternal`；`FnLeaf` / `FnSyscall` 作为显式逃逸口由
  `ObligationReport.orEscapes` 列出，运行时整链释放调用由 `ScopeEscape` 列出。运行时模板的
  4 条非返回尾转移（`rt_assert` / `rt_prim_fail` / `rt_todo` / `rt_d_perform` 在拆帧前跳到
  trap / `restore_handler_loop`）由 `TailEscape`（`TailEscapeTrap` /
  `TailEscapeHandlerRestore`）按「函数 + 目标」登记在 `runtimeTailTransfers`，由
  `orTailEscapes` 单列；未登记尾转移仍按出口义务拒绝。`ScopeToken` 只用线性 token 保证
  帧/保存恢复/作用域构造句柄恰好消费一次；保存恢复顺序与作用域标记语义配对由 `Obligation`
  检查产出指令，尚无类型索引状态。移除条件：锚点钉住包含本改动的版本后，运行时模板补齐上述
  非返回尾转移的关闭路径或改为无帧叶子并删除 `runtimeTailTransfers` 登记与测试断言，
  `#1816` 词法 scope 句柄取代最小 token 并删除旧语料。（允许版本：`v0.1.1-alpha.16`；
  验收：`stage0-vuna test packages/compiler`、`scripts/gate.sh local` 与自举固定点通过）。

## v0.1.1-alpha.13

- `Base.Container.Borrow` / `MutArray` / `MutDynArray` / `Arena` 的 Borrow 契约定义仍保留
  `prim_effectPerformId` 同签名体壳：当前锚点（`v0.1.1-alpha.12`）尚无契约声明语法，需要有体
  定义；当前编译器按 `Common.Intrinsics` 元数据把这些定义识别为契约并排除出运行时定义。
  移除条件：锚点钉住支持无体契约声明语法的版本后删除体壳（允许版本：`v0.1.1-alpha.13`；
  验收：`scripts/gate.sh local`、`vuna test packages/compiler` 与自举固定点通过）。

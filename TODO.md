# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。
与版本或锚点绑定的兼容语料也在此登记（目的、后续去向、移除或改写条件）。

## v0.1.1-alpha.16

- 旧锚点测试 runner 仍通过单文件 `VUNA_CASE_RESULTS` 读取 inner case 结果；`Test.Harness` 在
  路径不以 `/` 结尾时保留整文件重写协议，新 runner 改为结果目录逐 case 文件。移除条件：锚点
  钉住包含结果目录协议的版本（`v0.1.1-alpha.16`）后，删除 `Test.Harness` 的单文件分支与
  `Runner.reportInnerResults` 之外的旧兼容路径。（允许版本：`v0.1.1-alpha.16`；验收：
  `scripts/gate.sh local`、`stage0-vuna test packages/compiler` 与自举固定点通过）。
- 旧锚点生成的 module wrapper 仍以 `Case "<name>" (Meta [tags] "fast" [...] InProc Shared <timeout> 0) Ready body`
  构造 `Test.Case`；`Test.Case` 暂保留 `Meta` / `Lane` / `Isolation` ABI 壳字段（引擎不再消费，
  只读 `metaTimeoutSecs`），wrapper 生成侧已改用 `Test.Case.mkCase`。移除条件：锚点钉住包含
  `mkCase` wrapper 的版本（`v0.1.1-alpha.16`）后，删除 `Test.Case` 的 `Meta` 旧字段 /
  `Lane` / `Isolation` 与 `defaultMeta`，把 `mkCase` 收成最小 `Case` 字段实现。（允许版本：
  `v0.1.1-alpha.16`；验收：`scripts/gate.sh local`、`stage0-vuna test packages/compiler` 与自举
  固定点通过）。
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
- `ModuleIR` 的首版失效键使用模块传递 import 依赖闭包的 CheckedModule 槽地址摘要，
  lowering 仍经整程序 `LwEnv`（程序级共享表参与构造）消费模块数据；无关模块与入口已不进
  摘要，但同一 import 闭包内上游内部体改动会使整个闭包 miss（未细到逐模块实际消费事实）。
  移除条件：把模块 lowering 输入显式化为模块级消费事实（本模块 + 被消费的类型布局 /
  契约 / 跨包摘要）并改用实际消费事实摘要后，删除 import 闭包近似与整程序 `LwEnv` 依赖
  （允许版本：`v0.1.1-alpha.16`；验收：改动无关模块 / 依赖内部体时 `ModuleIR` 重算数
  符合声明输入，冷 / 暖 `--emit-only` 产物逐字节一致，`scripts/gate.sh local` 与
  `stage0-vuna test packages/compiler` 通过）。
- `NativeUnitCache` / `ModuleASM` 的模块 key 已去掉整程序 `ugFamDigest` / `ugSummaryDigest`，
  改为可达定义闭包实际消费的类型声明 / 分配摘要与归一化定义位置；不同 app 入口共享模块的
  `ModuleASM` 已保持一致。仍保留同进程 whole-program native passes 先对整程序优化再按模块
  缓存，入口根单元（`Main`）不写模块缓存；后续把 native pass 输入显式化到模块依赖闭包 /
  Product 根时移除该近似（允许版本：`v0.1.1-alpha.16`；验收：切换 app 入口 / 入口模块与库
  模块检查时共享模块 `ModuleASM` 重算数为 0、产物字节一致，`scripts/gate.sh local` 与
  `stage0-vuna test packages/compiler` 通过）。

## v0.1.1-alpha.13

- `Base.Container.Borrow` / `MutArray` / `MutDynArray` / `Arena` 的 Borrow 契约定义仍保留
  `prim_effectPerformId` 同签名体壳：当前锚点（`v0.1.1-alpha.12`）尚无契约声明语法，需要有体
  定义；当前编译器按 `Common.Intrinsics` 元数据把这些定义识别为契约并排除出运行时定义。
  移除条件：锚点钉住支持无体契约声明语法的版本后删除体壳（允许版本：`v0.1.1-alpha.13`；
  验收：`scripts/gate.sh local`、`vuna test packages/compiler` 与自举固定点通过）。

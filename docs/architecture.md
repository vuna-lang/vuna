# 架构

vuna 是单一依赖类型路径（DT）的编译器与工具链。检查、精化、代码生成只有一套实现。

## 编译链

```text
源文件
 → Frontend.Lexer / Parser
 → Frontend.Packages.Pkg（manifest / workspace / 依赖闭包）
 → Loader.Load / Resolve（import 图、fixity、名字解析、层约束）
 → Elab.Driver（Records/Derive 展开 → 双向精化、定义性相等、终止与覆盖率检查）
 → Lowering.Program（擦除视图 → Core → IR、表示与入口分类）
 → Native.Module（IR → 汇编 → cc）
```

运行时元素布局的单一真源是 `Compiler.Ir.Layout`：闭合积的字段/元素偏移、大小/对齐、stride、指针槽与 leaf、显式回退原因以及内联物化/投影融合契约都在这里判定；`Ir.Kinds` 由同一份类型解析投影运行时 kind，native 后端只消费偏移与盒化对象几何，不按类型形状重建布局。本阶段不改变普通 record/data/闭包的全局单字值 ABI，也不落地数组 packed 表示。

`Float` 字面量在 `Expr`/诊断保留源码文本；`Elab` 用单一精确解析转成 IEEE-754
binary64 bits，Core/IR 只携带该规范 bits，native 以 `.quad` 常量落盘，不再由汇编器解析
十进制文本。

唯一装配：`elab` / `build` 与语言夹具共用这条链；`elab` 只跑精化与代码生成检查并写接口
缓存，`build` 复用同一套精化结果再做 lower / codegen；`build --emit-only` 只产后端文件集。
`elab` 以文件为选择单位：`<file>` 查该文件，目录递归扫描全部 `.vuna`，每个文件按位置选择
包上下文、依赖与模块/入口规则；`[export].modules` 只约束跨包 import 可见性，不裁剪检查面，
且不得列出路径含精确 `Internal` 段的内部模块。`Prelude.Internal.*` 是 Prelude 门面的内部
实现片段：不自动注入 `Prelude`，由门面 import 并重导出；编译器识别的库级契约项按用途
分为 Core / Class / Protocol / Backend / Effect 五个闭集合，按公开模块导出表解析到
canonical target，不硬编码库内路径；解析结果在加载期生成并随解析结果缓存。

## 容器分层

容器按三层收敛：`Base.Container` 的 `Sequence` / `Array` / `Stack` / `Queue` / `Set` / `Map` /
`MutArray` / `MutDynArray` / `Arena` 是语义容器，构造子与布局不公开；`Base.Container.Internal.*`
（以及显式结构存储 `Base.Data.List`）只作存储实现；编译器与工具中的 `NameSet` / `NameIndex` /
`IntIndex` / `IntSet` / `BindingEnv` 等是业务结构层，封装领域语义、顺序与复杂度。跨层传递使用
语义操作或折叠，不跨包泄漏内部表示；`List` 只用于结构递归数据、AST / IR / 诊断列表与显式
输出边界，不用作通用集合、索引、去重表或工作队列。

## 包

仓库只有五个包：

- `packages/prelude/`：语言隐式内建模块 `Prelude`，随编译器安装分发并作为隐式内建层加载。
- `packages/base/`：标准库 `Base.*`，随编译器安装分发并作为显式 import 的标准库。
- `packages/compiler/`：前端、加载器、精化、降级、native 后端、编译器 API 与驱动。
- `packages/test/`：测试夹具库 `Test.*`，随编译器安装分发并隐式注入。
- `packages/vuna/`：唯一入口应用，无 `lib/`；编译器命令与 `test` 命令的实现都在
  `apps/` 下，通过 `[app-dependencies]` 组合 compiler。

`Prelude`、`Base`、`Test` 是三个默认包角色（`prelude` / `base` / `test`）：默认提供者由 vuna home
的 `lib/vuna/default-packages.toml` 映射到 `lib/vuna/packages/{prelude,base,test}`，依赖拓扑固定为
`base → prelude`、`test → prelude + base`、普通包 → 三者。根 manifest（workspace 根或单包根）
可用 `[override.dependencies]` 整套覆盖三个角色；override 对整棵依赖闭包生效，成员与依赖包
自己的 override 不生效，普通 `[dependencies]` 中的角色别名不参与解析。没有 vuna home 且没有
完整 override 时，普通包加载报缺少默认包清单。

## 统一入口

只有一个可执行文件 `vuna`：编译器命令（`elab` / `build` / `help` / `version`）与 `test`
同进程分发，由 `Apps.Main` 直接路由到各自实现。
`Prelude` / `Base` / `Test` 源码分别随安装分发到 vuna home 的
`lib/vuna/packages/{prelude,base,test}`；编译器与工具运行时从源码加载它们，不再内嵌精化产物。

## 运行时与效应

效应函数类型统一写作箭头行 `A ->{r} B`（含零参 `() ->{r} a`）；省略行与空行 `{}` 都是
纯函数。`io` 是编译器内部的原语效应标记：对外部世界操作建模，不能被 handler 处理，
只在程序入口执行；`() ->{} a` 不包含 `io`，普通源码不可命名 `io` 原语。内部可变状态用编译器注入的
`st s` 空效应：`s` 是类型级作用域参数，`withST` / `withSTPure`（`Base.Effect.St`）通过
编译器内部 helper 绑定全新 `s` 并只关闭精确匹配的 `st s`；`STRef s a`（`Base.Effect.St`）与
`MutArray s a` / `MutDynArray s a` / `Arena s a` 句柄携带 `s`，结果类型不能提到 `s`，因此句柄与
捕获句柄的闭包不能逃逸，嵌套作用域互不干扰。
Core → IR 保留显式 `@ir@st@scope` 作用域标记；native 在优化后可证明不逃逸且分配作用域
不跨同一递归 SCC 调用的分配改走当前帧栈槽（递归的 heap 降级体回退堆原语；同层 `st` 作用域
之间复用栈槽号；同函数内只做直接读写的 `STRef` 标量替换为元素值槽），其余路径保持 GC
堆原语。活跃 region `[regionBase, regionTop)` 与活跃栈/影子栈一样作为保守 GC 的根扫描，
栈缓冲区 / 局部 region 不产生 GC 分配，其写路径按句柄标记跳过堆写屏障；栈槽与 region
随作用域 / 帧释放。内联容器与 typed arena 的句柄/缓冲区走独立 owned block：元素按
`Ir.Layout` flat 布局内联存放（记录 stride、布局描述符树与扁平 pointer map），GC 沿活跃
owned block 链表显式扫根；动态扩容分配新缓冲区、按 stride 搬移并释放旧块，逻辑下标与
`NodeId` 保持稳定；作用域退出由 `@ir@st@scope` 边界统一释放该层登记的句柄与缓冲区。
普通 record / data / list 构造子分配在 native 优化之后、代码生成之前由共享 IR 分配规划显式标注
放置事实：栈、带作用域身份的迭代 region、模块内目的地分配，或带原因（无作用域 / 逃逸 / 未知被调 /
暂不支持形状）的 GC 回退；只有作用域内生命周期可证明不逃逸的构造点进入 region，native 代码生成只
消费事实而不重新推断。返回新构结果的模块内定义若所有引用都是作用域内饱和直接调用且结果不逃出该
作用域，其返回构造标为目的地分配，直接写入调用方当前活跃的迭代 region（零复制）；未知 / 高阶 /
递归 / 无作用域或逃逸路径保持显式 GC 回退。字符串运行时构造（`++`、`strFromInt`、`strSubstring`、
`strShow`、`strPack`、`strConcatMany`、模板展开与多段拼接）同样由分配规划标注放置事实：作用域内
被消费的临时字符串走迭代 region（调用点设置字符串分配目的地，运行时 `str_alloc` 选择 region 分配），
逃逸 / 无作用域路径保持显式 `GcFallback`。数组运行时构造（`arrayEmpty`、`arraySet`、`arrayInsertAt`、
`arrayRemoveAt`、`arrayMake`、`arrayFromList`、`arrayToList` 与 `dynToArray`）同样由分配规划标注放置
事实：作用域内被消费的临时数组与桥接列表走迭代 region（调用点设置共享的运行时分配目的地，运行时经
`alloc_scoped` 选择 region / GC），逃逸 / 无作用域路径保持显式 `GcFallback`。带捕获的闭包环境（有参数
且自由变量非空的 `IrLam` 作为值）同样由分配规划标注放置事实：作用域内被立即消费且不逃逸的闭包环境
走迭代 region，无捕获静态闭包与饱和立即应用的 lambda 不分配环境，逃逸 / 无作用域路径保持显式
`GcFallback`。规划后校验器要求每个普通分配点、运行时字符串 / 数组构造操作与带捕获闭包恰有一个事实、
region 事实引用包围它的作用域、目的地分配只出现在定义体且调用点在作用域内。native 代码生成只消费
放置事实（构造子、闭包环境与运行时构造），不在 codegen 重新决定分配。函数级 region / 分配摘要（结果目的地、参数共享、
region 约束与分配类别）作为编译期元数据随模块接口保存，参与接口哈希、接口 codec 与 native 模块缓存 key
（版本段同步换代）；跨包已知直接调用凭摘要参与目的地分配，摘要缺失或不匹配时写显式 `GcFallback` 原因，
不静默退回 GC。摘要不进入用户类型或定义性相等。region 检查点重置复用现有作用域退出与 handler abort /
fiber 快照路径。
`console` / `clock` / `env` / `fs` 声明在隐式 Prelude，`process` / `stdin` / `tty` 声明在 Base；`effect name(params)`
声明操作与 sender，效应行直接写 effect 名（`{console}` / `{state Int}`），零参操作声明写作
`ctl op : () -> R`。effect 声明以结构化元数据（参数、闭合分类、每个 op 的名字 / kind /
参数类型 / 结果类型）贯穿 Loader、模块导出、接口与精化环境；元数据显式区分可 handler 的
`EffectHandled` 与只占行标签的 `EffectLabelOnly`（`io` 与 `st`，无 sender / handler /
evidence），行标签直接由 effect 身份加参数构成。编译器用闭合标准效应集合识别这些标签，在
入口对 `main` 行里剩余的标准效应安装内部默认实现（转成 `{io}`），处理后只允许空行或 `{io}`；
入口执行由 lowering 的隐藏边界完成，源码没有通用的行擦除函数。内部默认实现与 io 原语由
编译器注入的内部运行时提供，源码不暴露默认 handler 或 io 原语。用户 handler 先行消去自己的
标签：纯子句得到 `() ->{} a`，真实子句留下 `{io}`。handler `handle` / `handler` 统一接受
`fun` / `ctl` / `final ctl`，声明 op kind 与子句 kind 交叉校验；效应续延是一次性的，native
只保留 direct lowering。实例 tag 与 `mask @tag` 机制已删除。行删除与行拼接以编译器内部
身份表示；用户面只有标准效应声明与 handler。
native 运行时带单线程 fiber 调度器与 GC。
零参效应箭头 `() ->{r} a` 与多参箭头共享 `TPi Unit` 表示，不再有独立 `Action` 数据壳；
Base/Test 表面只写箭头行。Core λ 槽（`LamSlot`）携带必选角色 `LamOrigin` 与可选类型注记；
值层与 quote 保留该槽及应用脊的 multiplicity，λ 角色在构造点决定，下游不从类型形状反推。
IR 只有单一带行函数箭头 `IrTyArrow`，显式携带从 Core 规范化下来的效应行（条目集合 +
开放尾 / 不透明标记），随后续 IR pass 与 codec 透传，供 direct lowering / 优化判断，运行时
仍擦除。`A ->{r} B` 与 `A -> (() ->{r} B)` 结构不同、不得折叠；零参动作值就是普通 `Unit`
域箭头 λ，没有独立动作 thunk 角色。IR λ 不携带语义角色，定义运行时 arity 由 `Ir.Arity`
从根部连续运行时 λ 统一派生（Unit binder 也是普通参数）；无参数定义 `f = body` 是值定义，
不合成 Unit λ。动作入口由 lowering 合成唯一零参入口壳（handler 链包裹后应用 Unit），
native 入口只调用零参目标，`IrEntry.isAction` 不参与调用约定。IR 的 binder 与节点类型槽
必须显式存在（未知写 `IrTyOpaque`，不用空槽表示）。IR 节点不携带尾位置标记：函数结果
位置只由 pass / codegen 的遍历上下文决定（定义体与 `IrLam` 体进入结果位置，实参、
scrutinee、字段按值位置），跨边界搬运 lambda 体不再需要清理旧标记；native 代码生成
使用同一上下文，并在栈分配等禁止尾调用的场景按上下文关闭尾位置。入口 `main` 的形状、
语义行分类与内建展示类型由 `Core.MainEntry` 单一真源判定，Elab 收尾与 Lowering/解释器共用。
native 后端只保留一套 direct 效应 lowering：`Ir.Evidence` 先做静态 handler / evidence
绑定，`DirectEffect` 再把可证明的 tail-resumptive / abort handler 降成 direct 原语（含
answer-row、栈内 abort 与 cleanup）；无法在编译期证明为 one-shot direct 形状的 handler
直接报编译期错误，不再回退到其他执行机器。效应续延是一次性的：二次 resume 是错误，
当前不支持多射续延。
native 主线程与 fiber 各有一块独立可增长栈：启动只映射较小初始容量（主线程默认 1 MiB，
fiber 256 KiB，均为 `MAP_NORESERVE` + 一页 `PROT_NONE` 护栏；`VUNA_NATIVE_STACK_MIB`
只设置主线程初始容量）。函数序言拿 `rsp - frame` 与当前 fiber 的低水位阈值比较，触底时
由运行时搬迁到更大的映射（容量翻倍到满足活跃帧 + 当前帧 + 余量，上限 128 MiB），同步
把活跃栈内指向旧栈的指针字整体加偏移（同保守 GC 的扫描口径）、修复 fiber 槽
（`sp/lo/hi/mapBase/mapBytes`）、`rt_stack_limit` / `rt_stack_top` 与 handler 快照里的
结构性栈指针，旧映射 `munmap`。增长超限写确定性 `stack overflow`
（exit 2），`mmap` 失败报 `oom`；漏检或进程栈护栏页仍由 SIGSEGV handler（altstack）转成
同样的确定性错误，大栈帧按页探测。单递归且自引用全在结果位置 / 构造子末字段的函数做
TMC 原地构造降级（带写屏障）；其余自递归与互递归 SCC 中全是饱和直接调用且存在非尾调用
的组做显式堆栈降级：组内共享按最大槽数填充的活动帧，非尾调用只把续点活跃槽存进当前
fiber 私有的影子栈（`MAP_NORESERVE` `mmap`，不在 GC 堆上，GC 扫
`[shadowBase, shadowTop)` 活跃区作为根；帧头只存续点与先前帧指针，不写屏障、不分配
GC 对象），尾调用安全并行拷贝后直接跳转；小的递归定义带原生栈快路径，当前 fiber 原生栈
用量超过 1 MiB 才切到影子栈体（大定义只留影子栈体），浅层递归不为影子帧付固定开销。
这些局部降级仍不依赖运行时栈检查，高阶递归与间接深调用链由统一的可增长栈兜底。

## 自举

`bootstrap.lock` 指向已发布产物（stage0）。链为：

```text
stage0（release-vuna） → stage1（.#src-vuna-stage1）
  → stage2（.#src-vuna-stage2） → stage3（.#src-vuna-stage3）
```

自举时每一跳的编译器用上一跳随包携带的默认包清单提供的三个库编译当前编译器源码，产物再装入当前仓库的
三个库源码。判据是 `stage2 == stage3`。发布时 stage2 还必须 `elab .` 通过。发布产物只包含
`vuna` 二进制与 vuna home 数据（Prelude/Base/Test 源码与身份文件），不含 `.s`。锚点只由
`scripts/release/pin-bootstrap.sh` 更新。

默认 devShell 提供上一版钉住的 `stage0-vuna` 与工具链；当前源码的 `vuna` 由
`scripts/dev/dev-loop.sh` / `nix build .#src-vuna` 按需构建。

所有权、借用、内联可变存储与非 GC 生命周期的设计契约见 `docs/ownership.md`。`Ir.Layout` 同时
提供旧 boxed 路径与 flat 内联查询（含 tag + 最大 payload 的 sum 布局与构造子指针图）；普通
record/data/闭包的全局单字值 ABI 不变，内联容器/arena 通过布局描述符与 pointer map 消费同一份
flat 布局。`Mut` 的具体布局调用点在 Lowering 生成布局描述符树并降级为独立 owned inline block
（非 GC 分配区 + 显式 pointer map 根扫描），嵌套 record / sum 按 flat 布局递归转换；
`Mut.update` 原地写字段 / tag，`Mut.read` 在非逃逸 record 投影上与字段读取融合，逃逸
record / sum 在边界物化一次。`MutArray` / `MutDynArray` / `Arena` 的分配点在 Lowering 按元素
flat 布局生成数组数据块描述符（`block_kind=1`，带 stride 与元素 pointer map）并分配 owned
缓冲区；缓冲区的扩容搬移、元素读写/物化与作用域释放由 native 运行时实现。

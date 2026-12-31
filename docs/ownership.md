# 所有权与内联可变存储

本页约定所有权、借用、内联可变存储与非 GC 生命周期的语义边界。纯不可变值仍自由共享/复制并由
GC/region 管理；所有权只作用于可变存储、独占资源与显式间接引用。语言面（`st s` 效应、句柄携带
作用域参数）见 [language.md](language.md)，native 实现细节见 [compiler.md](compiler.md)。

## 正交轴

- **使用次数**：现有 `Rig0` / `Rig1` / `RigAtMost1` / `RigOmega`；现有 `linear` 保持
  exact-once，普通 owned 句柄使用 affine（可丢弃）。
- **所有权**：owned / borrowed / managed shared。
- **访问权限**：只读 / 独占可变；共享可变单元仍属于显式作用域效应层，不混入纯所有权核心。
- **存储位置**：内联 / 显式间接（`Ref`）。
- **布局**：静态有限 flat 布局（`Flat`）或显式回退到箱化/间接路径。

## 核心类型与操作

- `Mut a`（`Base.Mut`）：owned、unique、affine 的内联可变值。`a` 必须满足 flat 布局；多构造子
  按 tag + 最大 payload 的 sum 布局存放；`Mut` 构造子不暴露。`update` 消费并返回 token，
  回调拿只读借用视图并返回编译期擦除的修改意图；`read` 消费 token 并 freeze 成不可变 `a`；
  可显式 discard；未显式消费的仿射 owner 由编译器在最后使用后插入释放事实并复用 owned 块。
  顶层全局 `Mut` 禁止。
- `STRef s a`（`Base.Effect.St`）：作用域内可变单元，句柄携带 `st s` 作用域参数 `s : Region`；
  `withSTRef` / `withSTRefPure` 绑定新鲜作用域，句柄不能逃逸。它与 owned `Mut a` 属于不同的
  语义轴：共享可变状态由 `st` 作用域约束，纯所有权核心只保留独占 `Mut`。
- `Ref a`：显式共享不可变间接，指向普通箱化 `a`；可复制、非空（可空用 `Option`），目标不可变。
  目标生命周期由 GC/region 管理。公开入口 `Base.Container.Ref`（`new` / `get`，构造子不导出）。
- `Borrow` / `BorrowMut s a`（`s : Region`）：作用域内只读/独占借用视图。`Base.Container.Borrow` 的
  `withBorrow` / `inout` 消费一次 `Mut a` owner 并绑定新鲜作用域 `s`，回调返回 `Borrowed a b`
  归还 owner；`Borrow.read` 读出只读副本而不消费 owner（word 根只读字、不分配；仅被
  word 字段投影消费的聚合读取按 inline 偏移直读，不构造中间值），
  `BorrowMut.update` 擦除更新意图为
  原地写入并返回同一视图。视图底层是专用内部标记 `_BorrowView a`（IR 为 `IrTyBorrowView a`），
  指向 owner block 指针，与 `STRef` / `Ref` 使用的 `@vuna@Cell a` 单槽单元表示分开（不分配
  临时 Cell）。独占借用 `BorrowMut` 是仿射类型，不可复制；借用视图带 `s`，不能逃逸；
  其作用域事实在 Lowering 写入定义 region 签名并进入函数 / 跨包摘要（捕获与不逃逸约束）；
  借用视图被回调内嵌套 lambda / handler 子句 / 返回动作闭包捕获时在精化期报
  `TC_BorrowCaptureEscape`；handler abort 分支不能把 owned `Mut` 或借用视图作为 answer 带出，
  运行时 abort / 一次性续延 / fiber 切换路径的 drop hook 由 `Native.DropProtocol` 在构建期
  校验；借用期间原 owner 不能 move/freeze/覆盖/扩容（词法检查拒绝回调内直接引用 owner、`let`
  别名与字段投影，效果行与仿射用量同时阻止可变访问）。不先引入完整 Rust lifetime/NLL。
- record 字段投影借用：`Borrow.withBorrowField` / `inoutField` 接受 owner、直接 record 投影
  selector lambda（如 `\r => r.field` / 嵌套 `\r => r.inner.field`）与借用回调，回调内只可经
  该字段视图读写，原 owner 使用、非投影 / 不兼容 selector 与同一 owner 的独占重入在编译期拒绝；
  字段偏移与临时 owned block 描述符来自 `Ir.Layout` / `Ir.Mut` 同一布局事实。
- 容器元素借用：`MutArray` / `MutDynArray` / `Arena` 提供 `withBorrowAt`（只读 `Borrow`）与
  `inoutAt`（独占 `BorrowMut`），借用回调与原容器使用同一作用域约束；动态容器扩容 / 清空 / 释放 /
  冻结是 `st` 效应操作，不能在纯借用回调内存活，旧借用到作用域边界失效，不引入运行期版本跟踪。
- `Focus` / `Path`：record 字段、位置语法 sum 构造子位置、零字段构造子等 place 投影；
  sum 通过只读视图上的 `match` refine 构造子。修改意图只能作为 `update` 回调内临时描述，
  线性/仿射、不可保存/返回，编译期 lower 成 tag 检查与偏移写入。
- 内联容器：`Array`（不可变 dense 语义容器）/ `MutArray` / `MutDynArray` 对 flat 元素内联存储；
  需要共享/稳定地址/递归边界时显式使用 `Ref`。`Array` 头部记录长度、stride 与元素布局描述符，
  元素按 word 根或 flat product/sum 内联；`get` 在边界物化，COW 复制保留同一描述符，未知元素
  布局回退通用单字数组，越界按宿主 `Invalid_argument` 处理。动态数组扩容搬移内联元素，元素借用失效；
  逻辑下标稳定。`MutArray s a` / `MutDynArray s a` 用 region 索引 `s : Region` 绑定生命周期，缓冲区是独立 owned
  block，按元素布局描述符（含扁平 pointer map）由 GC 显式扫根；`MutDynArray` 扩容分配新 owned
  缓冲区、按 stride 搬移并释放旧块，旧元素借用失效而逻辑下标不变。
- 递归结构：非 GC 路径使用 typed arena + 稳定 `NodeId`（节点内联在槽中，递归引用存索引）；
  `Arena s a` 以 flat 槽内联存储节点，`NodeId a` 用节点类型约束异类 id 混用，扩容移动
  槽内容但索引保持稳定；`Ref` 只承担受管共享不可变间接，不用于深改目标。

## 释放与复用

- 直接 `Mut a` owner 句柄由共享 IR 的 owned 规划在最后使用 / 路径结束时插入显式
  `@ir@owned@drop` 事实：未使用或分支路径不再使用的 owner 在入口前释放，最后一次非消费使用
  之后立即释放；显式 `Mut.read` / `Mut.discard` 已消费的句柄不重复释放。分支按路径分别规划，
  native 只按事实发射 `mut_discard`，把块还回尺寸类空闲链供后续分配复用。
- 内联容器 / arena 的句柄与缓冲区仍由 `@ir@st@scope` 作用域链表在退出时统一释放；字段 /
  容器借用产生的临时 owner block 同样是 `IrTyMut`，进入同一最后使用计划：只读路径
  （`withBorrowField` / `*withBorrowAt`）删除 Lowering 的硬编码 `mut_discard`，未使用视图时在
  回调体前以 `unused/before` 释放，使用过视图时在最后一次视图使用后以 `last-use/after` 释放，
  由 native 按事实发射 `mut_discard`；`inoutField` / `*inoutAt` 的
  `mut_field_store_free` / `dyn_elem_store_free` 消费临时块并释放，首参父 owner / handle 是
  非消费借用，不再额外生成释放事实。
- 借用视图别名（含 `Borrow.update` 返回同一视图的传递别名）在 owned 规划中折算到 owner /
  临时块的非消费使用，使最后使用释放点、`Borrow.read` / `BorrowMut.update` / helper 传视图的
  所有权判定与校验使用同一份别名事实。
- 校验器保证每个被跟踪的 owned 句柄在各路径上恰有一次消费 / 释放 / 返回，释放事实目标与
  位置合法，拒绝缺释放、重复释放与释放后使用（含释放后继续经视图使用 owner、inout 写回晚于
  释放）；捕获 owned 句柄或借用视图的 lambda 直接拒绝；经普通 record / data 聚合构造器携带
  owned 句柄且未立即模式解构的 IR 形状也由校验器显式拒绝。

## 非 GC 边界

- 不走 GC 回收：`Mut` 外壳、内联数组缓冲区、arena、借用视图、修改意图、flat 无指针值；
  由栈/region/owned heap 与 drop/free 管理。新编译器把 `withBorrow` / `inout` 的 owner block
  原地借给回调（不分配临时单元），`Borrow.read` 按 owner block 的根描述符降级：word 根
  （标量 / 指针 / 纯枚举）只读复制一个字、不分配，仅被 word 字段投影消费的 record 聚合
  按 inline 偏移直读、不物化；其余整值/非投影/带 payload sum 布局仍物化成 boxed 值
  （不释放 owner，借用回调是纯的、没有可放置的活跃 region），并由分配审计登记为
  `borrow-materialize` 类别；
  `BorrowMut.update` 复用原地写入降级；容器元素借用用
  `dyn_elem_load` 载入临时 owned block、`inoutAt` 以 `dyn_elem_store_free` 写回并释放、只读借用
  由 owned 规划在最后使用后（未使用则回调前）插入释放事实并发射 `mut_discard`。字段投影借用用
  `mut_field_load` 把 owner inline 字段平拷贝到带字段布局描述符的临时 owned block，`inoutField`
  结束经 `mut_field_store_free` 写回并释放，只读借用由同一 owned 规划发射 `mut_discard` 释放；
  不支持 flat owned 布局的 owner / 字段在编译期拒绝。借用契约只允许
  饱和直接调用，非直接使用报 `TC_BorrowNonDirect`；契约名称、运行时 arity、回调形态与 lowering
  策略只在 `Compiler.Common.Intrinsics` 的闭合元数据表维护（Elab 与 Lowering 共用），回调形态
  不满足契约约束报 `TC_BorrowCallbackShape`。库级定义体仅为旧锚点保留同签名壳，当前编译器按契约
  声明忽略其体、不生成运行时借出路径，也不保留 `@vuna@Cell` 作用域回退实现；视图字段与 lowering
  回调 binder 统一使用专用视图表示。
- GC/region 管理：`Ref` 目标及共享不可变纯值。`Mut`/内联容器中的 `Ref` 指针字段外壳仍可不走
  GC，但必须提供显式 root map/扫描与写屏障；不能依赖保守 GC 偶然覆盖。owned block 的描述符、
  根扫描与非逃逸读写融合等 native 实现见 [compiler.md](compiler.md)。
- 指针字段只能替换，不能透过 `Ref` 深改目标；覆盖 `Ref` 字段按写屏障处理旧引用。
- freeze 首版允许在边界做一次布局物化以遵循当前 `Ir.Layout` 值 ABI（flat 聚合按布局字节复制 /
  装箱）；每次 `update` / 字段修改零分配。

## 服务循环有界性验收口径

长期服务循环的“内存有界”按三项分别验收，不混为一个总量：

1. **单次迭代临时值归零**：稳态迭代中临时构造、字符串 / 数组、闭包环境与临时借用 owner block
   不产生 GC 分配（`zero_gc` 稳态分配为 0、GC 次数为 0），静态审计已识别分配点无长期
   `GcFallback`。
2. **跨迭代保留集可控**：请求级 / 迭代级 region 重置后 region `rpeak` / `rlive` 不随迭代
   增长；owned 块在最后使用 / 未使用时归还尺寸类空闲链并被后续分配复用（`ofree` / `oreuse`
   与分配量匹配、无单调增长）；动态容器 `clear` 保留的容量必须由峰值工作量决定且在重复同规模
   循环中保持稳定，允许工作量相关的容量保留，不允许随固定工作量迭代无界增长。
3. **编译器自身长期运行 / 自举**：自举构建与长期运行遵循同一口径，内存预算
   （`budgets.toml`）只作硬兜底，不作为有界性证明；`scripts/gate.sh local` 与自举固定点仍须通过。

读数和回归统一复用 `bench/run.sh --obs` 的确定性指标（`native.zero_gc` / `native.region` /
`native.owned` / `native.drops`）与普通 `vuna test` 行为用例；代表性服务循环夹具
`bench/programs/t5/service_loop` 覆盖请求级 region 重置、动态容器清空复用、字符串 / 数组构造
与 owned 块复用。提升复制只允许发生在登记逃逸边界，`rcopy` / `rcopyb` 不随迭代累积。不新增
独立 profile / ledger / spec 体系。

## 非目标

完整 Rust lifetime/NLL、返回借用与结构体多生命周期引用、共享可变对象/`Rc`/GC 环、深改 `Ref`
目标、通用线性容器、跨 effect handler/fiber 的长寿命借用（首版限制在同步作用域内）。

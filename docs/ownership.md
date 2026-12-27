# 所有权与内联可变存储

本页约定所有权、借用、内联可变存储与非 GC 生命周期的语义边界。纯不可变值仍自由共享/复制并由
GC/region 管理；所有权只作用于可变存储、独占资源与显式间接引用。

## 正交轴

- **使用次数**：现有 `Rig0` / `Rig1` / `RigAtMost1` / `RigOmega`；现有 `linear` 保持
  exact-once，普通 owned 句柄使用 affine（可丢弃）。
- **所有权**：owned / borrowed / managed shared。
- **访问权限**：只读 / 独占可变；共享可变单元仍属于显式作用域效应层，不混入纯所有权核心。
- **存储位置**：内联 / 显式间接（`Ref`）。
- **布局**：静态有限 flat 布局（`Flat`）或显式回退到箱化/间接路径。

## 核心类型与操作

- `Mut a`（`Base.Mut`）：owned、unique、affine 的内联可变值。`a` 必须满足 flat 布局；多构造子按 tag +
  最大 payload 的 sum 布局存放；`Mut` 构造子不暴露。`update` 消费并返回 token，回调拿只读
  借用视图并返回编译期擦除的修改意图；`read` 消费 token 并 freeze 成不可变 `a`；可显式
  discard。顶层全局 `Mut` 禁止。
- `STRef s a`（`Base.Effect.St`）：作用域内可变单元，句柄携带 `st s` 作用域参数 `s`；
  `withSTRef` / `withSTRefPure` 绑定新鲜作用域，句柄不能逃逸。它与 owned `Mut a` 属于不同的
  语义轴：共享可变状态由 `st` 作用域约束，纯所有权核心只保留独占 `Mut`。
- `Ref a`：显式共享不可变间接，指向普通箱化 `a`；可复制、非空（可空用 `Option`），目标不可变。
  目标生命周期由 GC/region 管理。
- `Borrow` / `BorrowMut s a`：作用域内只读/独占借用视图。由 `withBorrow` / `inout` 绑定新鲜
  作用域 `s`，不能逃逸；独占借用不可复制，借用期间原 owner 不能 move/freeze/覆盖/扩容。
  不先引入完整 Rust lifetime/NLL。
- `Focus` / `Path`：record 字段、位置语法 sum 构造子位置、零字段构造子等 place 投影；
  sum 通过只读视图上的 `match` refine 构造子。修改意图只能作为 `update` 回调内临时描述，
  线性/仿射、不可保存/返回，编译期 lower 成 tag 检查与偏移写入。
- 内联容器：`Array`（不可变 dense 语义容器）/ `MutArray` / `MutDynArray` 对 flat 元素内联存储；需要共享/稳定地址/
  递归边界时显式使用 `Ref`。动态数组扩容搬移内联元素，元素借用失效；逻辑下标稳定。
  `MutArray s a` / `MutDynArray s a` 用作用域 `s` 绑定生命周期，缓冲区是独立 owned block，
  按元素布局描述符（含扁平 pointer map）由 GC 显式扫根；`MutDynArray` 扩容分配新 owned
  缓冲区、按 stride 搬移并释放旧块，旧元素借用失效而逻辑下标不变。
- 递归结构：非 GC 路径使用 typed arena + 稳定 `NodeId`（节点内联在槽中，递归引用存索引）；
  `Arena s a` 以 flat 槽内联存储节点，`NodeId a` 用节点类型约束异类 id 混用，扩容移动
  槽内容但索引保持稳定；`Ref` 只承担受管共享不可变间接，不用于深改目标。

## 非 GC 边界

- 不走 GC 回收：`Mut` 外壳、内联数组缓冲区、arena、借用视图、修改意图、flat 无指针值；
  由栈/region/owned heap 与 drop/free 管理。
- GC/region 管理：`Ref` 目标及共享不可变纯值。`Mut`/内联容器中的 `Ref` 指针字段外壳仍可不走
  GC，但必须提供显式 root map/扫描与写屏障；不能依赖保守 GC 偶然覆盖。当前 native 实现把
  嵌套 flat record / sum、标量 / 指针字与纯枚举的 `Mut` 放进独立 owned block 分配区，布局
  描述符树驱动 boxed ⇄ inline 转换；内联 `MutArray` / `MutDynArray` 与 `Arena` 的句柄和
  数据缓冲区同样走 owned block，数组数据块的 `block_kind=1` 描述符带元素 stride 与 pointer
  map，活跃 block 链表按布局树显式扫描 GC 根。非逃逸 `Mut.read` record 投影融合为字段读取，
  泛型函数值或递归/fallback 布局仍回退旧 boxed 克隆；容器泛型/未知元素回退到保守 word 槽。
- 指针字段只能替换，不能透过 `Ref` 深改目标；覆盖 `Ref` 字段按写屏障处理旧引用。
- freeze 首版允许在边界做一次布局物化以保持当前单字值 ABI；每次 `update`/字段修改零分配。

## 非目标

完整 Rust lifetime/NLL、返回借用与结构体多生命周期引用、共享可变对象/`Rc`/GC 环、深改 `Ref`
目标、通用线性容器、跨 effect handler/fiber 的长寿命借用（首版限制在同步作用域内）。

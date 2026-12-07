# 容器族（vuna-base）

`vuna-base` 的容器不是各自独立的一堆类型，而是同一组轴上的取值：**值还是句柄**、**什么形状**、
**允许哪种访问**、**越界由谁负责**。选容器就是在这四条轴上定位，然后接受该位置的复杂度契约。

本文只写当下契约：每个成员的表示、独占复杂度、已知的禁用方式，以及类型类实例的现状。
模块清单与门面规则见 [stdlib.md](stdlib.md)；容器原语与 List 桥接见
[primitives.md](primitives.md) §6.1 / §9；`Mut*` 的行标记与生命周期见
[effects.md](effects.md) §8.8。

除 `List` 外，容器都不在 `Base` 门面里：`List` 由 `Vuna.Core` 自动可见、操作 helper 随 `Base`，其余按需
`import Base.Container.HashMap as HashMap`（`Base.Container` 门面只提供路径，不做扁平重导出）。
`insert` / `fromList` / `toList` / `size` 在多个容器同名，同文件用多个容器时写限定名。

## 1. 四条轴

### 1.1 值 vs 句柄

| | 值 | 句柄 |
| --- | --- | --- |
| 成员 | `List` / `Array` / `Vec` / `Stream` / `Cursor` / `Queue` / `PriorityQueue` / `HashMap` / `TreeMap` / `HashSet` / `TreeSet` | `MutRef` / `MutArray` / `MutVec` / `MutDynArray` / `MutBuffer` |
| 变更 | 返回新值，入参不变（结构共享） | 原地写穿同一块存储 |
| 类型 | `T a`，操作是纯函数 | `MutX a`，操作是 `Eff r` 且要求 `Member MutOp r` |
| 生命周期 | 不受作用域约束 | `with*` 打开 `MutOp` 标记、结束时关闭；`with*Pure` 收成 `Eff []` |
| 共享 | 共享读安全 | 非线程安全；句柄可逃逸（GC 所有权），但没有 region/ST 令牌 |

`MutOp` 是空标记，没有操作、实例名与 handler。按构造，`Eff []` 的行里没有 `MutOp`，
所以纯签名里读不到任何可变句柄；句柄可以存进 record、从函数返回、被闭包捕获，但读写都要求
某个 `MutOp` 作用域。多用不被禁止（没有线性句柄，见 [effects.md](effects.md) §8.8）。

### 1.2 形状

| 形状 | 成员 | 结构 |
| --- | --- | --- |
| cons 链 | `List` | 头 + 尾；头插 O(1)、结构共享 |
| 平坦块 | `Array`、`Vec`、`MutArray`、`MutVec` | 一段连续存储；`Array` 不暴露原地写；`Vec` 只把长度放进类型索引 |
| 可增长块 | `MutDynArray` | 平坦块 + 已用长度，容量按倍数增长 |
| 字节缓冲 | `MutBuffer` | 字节存储 + 已用长度，没有元素类型参数 |
| 单元 | `MutRef` | 一个隐藏的 `@vuna@Cell` |
| 双列表 | `Queue` | `front`（出队序）+ `back`（逆序）+ 计数 |
| 左偏堆 | `PriorityQueue` | rank 平衡的 min-heap + 计数 |
| HAMT | `HashMap`、`HashSet` | 小表扁平桶 → 32 叉 trie（5 bit/层，≤13 层）；计数 |
| AVL | `TreeMap`、`TreeSet` | 高度平衡二叉搜索树；计数 |
| 拉式 | `Stream` | 一步一个 `MkStream (Unit -> StreamStep a)`，无 memo |
| 状态机 | `Cursor` | 纯状态 `s` + 一步函数 `s -> Eff r (Maybe a, s)` |

### 1.3 访问模式

| 访问 | 成员 | 代价 |
| --- | --- | --- |
| 顺序（头/尾） | `List` | 头 O(1)；尾与长度 O(n) |
| 惰性顺序 | `Stream` | 每次推进触发一次计算，重算不缓存 |
| 效应顺序（一次性消费 / 可续读） | `Cursor` | 每步一次 `Eff r`；续读靠接住 `next` 返回的新游标 |
| 下标 | `Array`、`MutArray`、`MutDynArray` | O(1) |
| 类型安全下标 | `Vec`（`Fin n`）、`MutVec`（`Fin n`） | 都是 O(1)；`Vec` 的表示是元素数组 |
| FIFO | `Queue` | 摊还 O(1) |
| 优先（min） | `PriorityQueue` | O(log n) 进出 |
| 键 | `HashMap` / `HashSet`（无序）、`TreeMap` / `TreeSet`（有序） | 哈希 O(1) 期望；AVL O(log n) |
| 有序遍历 / 区间 | `TreeMap`（`toAscList` / `range`）、`TreeSet`（`toAscList`） | O(n) / O(log n + k) |

### 1.4 索引安全

| 级别 | 成员 | 越界行为 |
| --- | --- | --- |
| 无下标 | `List`、`Stream`、`Queue`、`PriorityQueue`、maps/sets | 不存在越界 |
| 类型层 `Fin n` | `Vec.get`、`MutVec.get` / `set` | 编译期排除；`Vec.get` 直接是数组下标 |
| 运行时界 | `Array`、`MutArray`、`MutDynArray` | 宿主 `Invalid_argument` / trap，无语言层诊断 |
| 运行时界 + `Maybe` | `Vec.getMaybe` | 越界返回 `Nothing` |

`MutBuffer.appendChar` 只取低 8 位、不做 UTF-8 校验；`String` 本身是字节串
（[primitives.md](primitives.md) §4），缓冲不提供码点语义。

## 2. 决策树

```text
默认 List
├─ 要 O(1) 随机读 / 定长同构块 / 交给 FFI ──────────→ Array
│   └─ 长度与下标要进类型 ────────────────────────→ Vec（O(1) 读，见 §3.2）
├─ 惰性、纯、逐元素流水线 ────────────────────────→ Stream
├─ 数据源本身是效应（IO / 分块读）───────────────→ Cursor
├─ 先进先出 ────────────────────────────────────→ Queue
├─ 每次取最小 ──────────────────────────────────→ PriorityQueue
├─ 按键存取
│   ├─ 只要查/建，不在乎顺序 ────────────────────→ HashMap / HashSet
│   └─ 要按序遍历或区间 ──────────────────────────→ TreeMap / TreeSet
└─ 构建期大量原地写 ─────────────────────────────→ Mut* + 冻结（§5）
```

配套判断：

- **默认 `List`**：`map` / `filter` / `foldl` / 模式匹配都在这里；头插 O(1)，结构共享最便宜。
- **要随机读或 FFI** → `Array`。FFI 只接受 `Array Int` / `Array String` / `Array Bool`。
- **要随机读 + 长度进类型** → `Vec`。表示是元素数组：`get` O(1)，`Fin n` 让越界在类型层不可能；构建/结构匹配仍会复制整块。
- **惰性纯顺序** → `Stream`；**效应源 / 可续读** → `Cursor`。
- **FIFO / 优先** → `Queue` / `PriorityQueue`，不要拿 `List` 手写（`pop` 的摊还 O(1) 已经做过）。
- **键** → 无序用 `HashMap`（键要 `Eq` + `Hashable`），有序用 `TreeMap`（键要 `Ord`）。
- **构建期** → `Mut*`，作用域内原地写，结束时冻结成不可变值。

## 3. 成员

每个成员给一张表：类型、角色、表示、独占复杂度、禁用方式。复杂度只列该成员特有的部分；
`fromList` / `toList` 这类转换统一是 O(n)（除非另注）。尺寸度量是 `Nat`
（`length` / `vlen` / `size`）。

### 3.1 顺序与惰性

#### `List a`

| 项 | 内容 |
| --- | --- |
| 类型 | `List a`；构造子 `Nil` / `(::)` 导出，可直接模式匹配与结构递归 |
| 角色 | 默认顺序容器；持久、可共享的基准 |
| 表示 | 单链表（cons 单元 + 共享尾） |
| 复杂度 | 头插、模式匹配、`foldl` 单步 O(1)；`append` O(xs 的长度)；`length`、尾访问 O(n) |
| 禁止用法 | 按下标访问（用 `Array`）；循环里对累加器反复 `append`（每次复制左侧，O(n²)）；在循环条件里重算 `length`（每次 O(n)）；对长列表用非尾递归的 `foldr` / `map` / `append`（栈深度） |

#### `Stream a`

| 项 | 内容 |
| --- | --- |
| 类型 | `Stream a`（`MkStream (Unit -> StreamStep a)`）；一步是 `SEnd` / `SOne x t` / `SSkip t` |
| 角色 | 拉式、纯、逐元素流水线；只在消费时计算 |
| 表示 | thunk 链；**没有 memo** |
| 复杂度 | `uncons` / `cons` O(1) 一次推进；`map` / `filter` 惰性；`take` / `toList` / `foldl` O(消费步数 + 跳过步数) |
| 禁止用法 | 当缓存或共享结果（消费两次就重算两次）；构造无限流（无界余递归过不了终止性判据；所有可构造的流都有限）；指望 `Traversable`（没有实例；`Foldable` 会消费整条流，重复折叠会重算，见 §4） |

#### `Cursor r s a`

| 项 | 内容 |
| --- | --- |
| 类型 | `Cursor r s a`（`MkCursor s (s -> Eff r (Maybe a, s))`；状态 `s` 对调用方隐藏） |
| 角色 | 效应源上的可续读游标；源可以是 `List`、`stdinReadLine` / `stdinReadBytes`、`fsFileCursor`（有界预读，窗口 `max chunk 64 KiB`，不逐块重开文件） |
| 表示 | 纯状态 + 一步函数；没有内部可变单元，游标可存进数据结构、跨作用域传 |
| 复杂度 | `next` O(1) + 一步的效应代价；`takeC` / `foldC` 每元素一次 `next`；`fsFileCursor` 的宿主读按预读窗口均摊到窗口内的块 |
| 禁止用法 | 把游标当共享位置（`next` 返回前进后的**新**游标，旧游标仍指旧状态）；无界消费（库内只有带 `Int` 上界的 `takeC` / `foldC`）；期望纯 `Foldable`（消费要跑 `Eff r`，见 §4） |

### 3.2 下标

#### `Array a`

| 项 | 内容 |
| --- | --- |
| 类型 | `Array a`；内建类型构造子，没有 `data` 构造子；模板是 `fromList` / `make` / `init` / `[||]` / `arrayEmpty` |
| 角色 | 定长、O(1) 随机读、FFI 边界；`map` / `init` 不经过 List |
| 表示 | OCaml `'a array`；语言层不可变（不暴露原地写）；核心下标/折叠在 `ArrayCore`（`HashMap` 只依赖它） |
| 复杂度 | `get` / `length` O(1)；`set` / `insertAt` / `removeAt` **复制整块 O(n)**；`make` O(n)；`map` / `init` O(n)（构建期 `MutDynArray` + `dynToArray`，含一次额外拷贝） |
| 禁止用法 | 循环里 `set` 累加（copy-on-write ⇒ 总代价 O(n²)，构建期用 `MutArray` / `MutDynArray`）；把 `set` 当原地写并假定共享者能看到；假定越界会返回 `Maybe`（下标是运行时界，越界是宿主异常；需要可恢复就先比 `length` 或用 `Vec.getMaybe`）；指望 `map` / `init` 零额外拷贝（它们先写 `MutDynArray` 再冻结） |

#### `Vec n a`

| 项 | 内容 |
| --- | --- |
| 类型 | `Vec n a`；构造子 `Nil` / `(::)`，索引 `n` 在前；`n` 与 `a` 都是 Rig0，运行时擦除 |
| 角色 | 长度进类型的顺序向量；`Fin n` 做全安全索引 |
| 表示 | 元素数组（`Base.Data.Vec` 里的 `_VecFlatMarker` 表示标记）；构造子在 lowering 落成空数组 / 位置 0 插入 |
| 复杂度 | `vhead` O(1)；`get` / `vlen` **O(1)**（数组下标 / 长度）；`vtail` O(n)（复制去掉首元素后的数组）；`getMaybe` O(1)；`tabulate` O(n)（下标构造 O(1)）；`vecToList` O(n)；结构 `case` 匹配按长度分支，`(::)` 分支的尾是 O(n) 复制 |
| 实例 | `Functor (Vec n)` / `Foldable (Vec n)` / `Eq` / `Show`（都经元素数组实现）；没有 `Traversable` / `Ord` / `Hashable` |
| 禁止用法 | 围绕 `(::)` 写长链结构递归（每次构造/取尾都复制整块，总代价 O(n²)）；把 `tabulate` 用在需要随机读源数据的算法里（第 `i` 项只能经 `f i` 生成）；假定 `Eq` / `Show` 比较是 O(1)（它们先转成数组再逐项比较 / 展示） |

### 3.3 FIFO 与优先

#### `Queue a`

| 项 | 内容 |
| --- | --- |
| 类型 | `Queue a`；record，构造器不导出；`empty` / `push` / `pushAll` / `pop` / `peek` / `isEmpty` / `size` / `fromList` / `toList` |
| 角色 | 持久 FIFO：worklist / BFS |
| 表示 | `(front, back)` 双列表 + 计数；`front` 空时把 `back` 反转 |
| 复杂度 | `push` O(1)、`pushAll` O(列表长度)；`pop` O(1) 摊还（`front` 空时一次反转，摊到该轮后续 `pop`）；`peek` 在 `front` 非空时 O(1)，为空时反转 `back` 取头（O(n)，且不保存结果）；`size` / `isEmpty` O(1)；`toList` O(n) |
| 禁止用法 | 在 `front` 常空的队列上反复 `peek`（每次 O(n)：`push` 后还没 `pop` 过就是这种状态）；用 `toList` 再取头代替 `peek`（每次 O(n) 且分配）；假定 `pop` 最坏 O(1)（只有摊还保证）；需要稳定优先级（用 `PriorityQueue`）；指望 `Eq`（无实例；`Functor` / `Foldable` 已有） |

#### `PriorityQueue a`

| 项 | 内容 |
| --- | --- |
| 类型 | `PriorityQueue a`；record，构造器不导出；`empty` / `push` / `pop` / `peek` / `size` / `isEmpty` / `fromList` / `toAscList` |
| 角色 | min-heap 优先队列 |
| 表示 | 左偏堆（rank = 右脊长度）+ 计数 |
| 复杂度 | `push` / `pop` O(log n)；`peek` / `size` / `isEmpty` O(1)；`toAscList` O(n log n)；`fromList` O(n log n) |
| 禁止用法 | `Functor`（对元素做任意映射不保堆序；不是实例，也不补）；`Foldable`（按优先级折叠需要元素侧 `Ord a`，实例头表达不了；用 `toAscList`）；当 FIFO（同优先级元素的出队顺序由堆结构决定，确定但**不是插入序**）；依赖稳定排序语义 |

### 3.4 键

#### `HashMap k v`

| 项 | 内容 |
| --- | --- |
| 类型 | `HashMap k v`；构造器不导出；**没有 `empty`**，空表写 `fromList []`；`insert` / `insertIfAbsent` / `insertAll` / `remove` / `lookup` / `member` / `fromList` / `toList` / `ofNames` / `size` |
| 角色 | 无序持久哈希映射；构造后频繁查找 |
| 表示 | 小表（≤16 条）扁平桶 → 32 叉 HAMT（5 bit/层，≤13 层，bitmap + 紧凑子节点，满 32 槽用 `HamtFull`）；降到 8 条收回；同哈希的键在桶内链表；计数字段 |
| 复杂度 | `insert` / `insertIfAbsent` / `lookup` / `member` / `remove` O(1) 期望（路径复制，共享未改子树；`insertIfAbsent` 命中时原样返回原表，不复制路径）；`size` O(1)；`toList` O(n) |
| 禁止用法 | 依赖 `toList` 的顺序（fragment 序，**不保证插入序**）；混用 `fromList` 与 `insertAll` 而不看优先级（`fromList` **前面**的条目优先，`insertAll` **后面**的覆盖前面）；写 `HashMap.empty`（不存在）；键缺 `Eq` + `Hashable`；以为 `insert` 保留旧值（同键替换为最新值），需要保留旧值用 `insertIfAbsent` |

#### `TreeMap k v`

| 项 | 内容 |
| --- | --- |
| 类型 | `TreeMap k v`；构造器不导出；`empty` / `insert` / `insertIfAbsent` / `remove` / `lookup` / `member` / `size` / `height` / `toAscList` / `toDescList` / `range` / `fromList` |
| 角色 | 有序持久映射；按序遍历、区间查询 |
| 表示 | AVL 树（节点存子树高度）+ 计数 |
| 复杂度 | `insert` / `insertIfAbsent` / `remove` / `lookup` / `member` O(log n)（`insertIfAbsent` 命中时原样返回原树，不复制路径）；`size` / `height` O(1)；`toAscList` / `toDescList` O(n)；`range lo hi` O(log n + k)；`fromList` O(n log n) |
| 禁止用法 | 拿它替代 `HashMap` 做纯查找（O(log n) 对 O(1) 期望）；期望批量 union / 区间删除（不提供）；`fromList` 同键优先级搞反（**后面**的条目覆盖前面的）；键缺 `Ord` |

#### `HashSet a`

| 项 | 内容 |
| --- | --- |
| 类型 | `newtype HashSet a`；`empty` / `insert` / `remove` / `member` / `fromList` / `toList` / `size` |
| 角色 | 去重、成员判定（无序） |
| 表示 | `HashMap a Bool`（键都映射到 `True`）；构造器不导出 |
| 复杂度 | 与 `HashMap` 同：`insert` / `member` / `remove` O(1) 期望（`insert` 命中时原样复用原表）；`size` O(1)；`toList` O(n) |
| 禁止用法 | 依赖 `toList` 顺序；`Eq`（无实例）；把 `HashSet.empty` 与 `HashMap` 记混（只有 `HashSet` 有 `empty`）；键缺 `Eq` + `Hashable` |

#### `TreeSet a`

| 项 | 内容 |
| --- | --- |
| 类型 | `newtype TreeSet a`；`empty` / `insert` / `remove` / `member` / `size` / `toAscList` / `toDescList` / `fromList` |
| 角色 | 去重 + 有序遍历 |
| 表示 | `TreeMap a Unit`；构造器不导出 |
| 复杂度 | `insert` / `remove` / `member` O(log n)（`insert` 命中时原样复用原树）；`size` O(1)；`toAscList` / `toDescList` O(n)；`fromList` O(n log n) |
| 禁止用法 | 找 `range`（`TreeSet` 不导出，区间要经 `treeSetMap` 用 `TreeMap.range`）；`Eq`（无实例）；批量 union / 区间删除（不提供） |

### 3.5 可变句柄

句柄操作全部是 `Eff r` 且要求 `Member MutOp r`（[effects.md](effects.md) §8.8）。
`raw` / `cell` 是内部表示的恒等投影，配合隐藏原语使用，**不是**冻结 API。

#### `MutRef a`

| 项 | 内容 |
| --- | --- |
| 类型 | `newtype MutRef a`；`new` / `read` / `write` / `modify` / `withMutRef` / `withMutRefPure` |
| 角色 | 单个可变单元；局部可变的最小单位 |
| 表示 | 隐藏的 `@vuna@Cell a`（OCaml `ref`） |
| 复杂度 | `new` / `read` / `write` / `modify` O(1) |
| 禁止用法 | 跨线程共享（非线程安全，属数据竞争）；离开 `MutOp` 作用域后读写（类型层要求行里有标记）；以为能在 `Eff []` 里直接读写（`Eff []` 的行里没有 `MutOp`）；当长期全局缓存（句柄可逃逸，但语义仍是共享可变存储） |

#### `MutArray a`

| 项 | 内容 |
| --- | --- |
| 类型 | `newtype MutArray a`；`new : Nat -> a -> Eff r (MutArray a)` / `get` / `set` / `size` / `toArray` / `withMutArray` / `withMutArrayPure` |
| 角色 | 定长原地数组；构建期批量写 |
| 表示 | 隐藏的 `@vuna@MArray a`（普通数组） |
| 复杂度 | `new` O(容量)（填 `init`）；`get` / `set` / `size` O(1)；`toArray` O(n)（复制成快照） |
| 禁止用法 | 越界读写（宿主 trap）；跨线程共享；把句柄当不可变值传出去后假定内容不变；指望追加（定长，没有 `push`；要变长用 `MutDynArray`） |

#### `MutVec n a`

| 项 | 内容 |
| --- | --- |
| 类型 | `newtype MutVec : Nat -> Type -> Type`（`MkMutVec`）；`new : Vec n a -> Eff r (MutVec n a)` / `get` / `set` / `size` / `toVec` / `withMutVec` / `withMutVecPure` |
| 角色 | 类型层定长的原地向量；越界在编译期排除 |
| 表示 | 隐藏的 `@vuna@MArray a`；`n` 是 Rig0 擦除索引（不占字段） |
| 复杂度 | `new` O(n)（种子数组单次拷贝）；`toVec` O(n)（复制成快照）；`get` / `set` / `size` O(1) |
| 禁止用法 | 跨线程共享；把 `new` / `toVec` 放在热路径（每次 O(n) 复制整块）；用运行时 `Nat` 下标（只有 `Fin n`） |

#### `MutDynArray a`

| 项 | 内容 |
| --- | --- |
| 类型 | `newtype MutDynArray a`；`new` / `get` / `set` / `push` / `size` / `clear` / `toList` / `withMutDynArray` / `withMutDynArrayPure` |
| 角色 | 运行时变长元素容器；构建期 append |
| 表示 | 隐藏的 `@vuna@MDynArray a`（`(Obj.t array * int) ref`） |
| 复杂度 | `new` O(1)；`push` O(1) 摊还（容量按倍数增长）；`get` / `set` O(1)；`size` / `clear` O(1)（`clear` 保留容量）；`toList` O(n)（复制前缀） |
| 禁止用法 | 把 `size` 当容量（是已用长度）；按已用长度之外的 `Nat` 读写（trap）；跨线程共享；期望 `toArray`（冻结用 `Array.fromDynArray`，见 §5） |

#### `MutBuffer`

| 项 | 内容 |
| --- | --- |
| 类型 | `newtype MutBuffer`（没有元素类型参数）；`new` / `append` / `appendChar` / `size` / `clear` / `toString` / `withMutBuffer` / `withMutBufferPure` |
| 角色 | 字节累积：拼字符串、编码输出 |
| 表示 | 隐藏的 `@vuna@MBuffer`（OCaml `Buffer.t` 装箱） |
| 复杂度 | `new` O(1)；`append` / `appendChar` O(1) 摊还；`size` / `clear` O(1)；`toString` **O(n) 复制** |
| 禁止用法 | 每次 append 后 `toString`（每取一次复制一遍，循环里是 O(n²)）；当通用元素容器（只存字节；`appendChar` 取低 8 位、不校验 UTF-8）；跨线程共享 |

## 4. 类型类矩阵

`✓` = 有实例；`—` = 没有实例且不在补充范围（不要依赖，也不要为对称补）；
`待定` = 没有实例，补充范围已定但契约未锁（先当没有，不要在新代码里依赖）。

| 容器 | `Functor` | `Foldable` | `Traversable` | `Eq` | `Show` | `Ord` | `Hashable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `List` | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| `Array` | ✓ | ✓ | — | ✓ | ✓ | — | — |
| `Vec` | ✓ | ✓ | — | ✓ | ✓ | — | — |
| `Stream` | ✓ | ✓ | — | — | — | — | — |
| `Cursor` | ✓ | — | — | — | — | — | — |
| `Queue` | ✓ | ✓ | — | — | ✓ | — | — |
| `PriorityQueue` | — | — | — | — | ✓ | — | — |
| `HashMap` | ✓ | ✓ | — | — | ✓ | — | — |
| `TreeMap` | ✓ | ✓ | — | — | ✓ | — | — |
| `HashSet` | — | — | — | — | ✓ | — | — |
| `TreeSet` | — | — | — | — | ✓ | — | — |
| `MutRef` | — | — | — | — | — | — | — |
| `MutArray` | — | — | — | — | — | — | — |
| `MutVec` | — | — | — | — | — | — | — |
| `MutDynArray` | — | — | — | — | — | — | — |
| `MutBuffer` | — | — | — | — | — | — | — |

`Traversable` 是双参数 class `Traversable t f`；表里的 `✓` 表示「有 `Traversable t f` 实例、
对任意 Applicative `f` 可用」。`Show` 一律要求元素侧（maps 是键与值两侧）也有 `Show`；
`PriorityQueue` 的 `Show` 还要求 `Ord`。

现状与补充范围：

- **`List` 已有全套**：`Functor` / `Applicative` / `Monad` / `Foldable` / `Traversable` /
  `Eq` / `Ord` / `Show` / `Hashable` / `Semigroup` / `Monoid`。
- **`Array` 有 `Eq` / `Show` / `Functor` / `Foldable`**：`map` / `init` 走 `MutDynArray` 构建 +
  `dynToArray` 冻结（O(n)，含一次额外拷贝）；`fold` 直接复用 `foldr`。`Traversable` 暂不承诺
  （需要逐元素 applicative 构建，先不做假实例）。
- **`Vec` 有 `Functor` / `Foldable` / `Eq` / `Show`**：都经元素数组实现（`Functor (Vec n)` /
  `Foldable (Vec n)` 的实例头带自由索引 `n`）；`Traversable` / `Ord` / `Hashable` 不承诺。
- **`Stream`**：`Functor`（`fmap = map`）与 `Foldable`（对 `uncons` 的 `StreamStep` 子项做右折叠）。
  流有限，折叠会走完整条流；没有 memo，同一流折两次会重算两次。
- **`Cursor`**：`Functor (Cursor r s)`（`fmap = mapC`）；**不加纯 `Foldable`**——消费是
  `Eff r`，`foldC` 已经带 `Int` 上界并返回剩余游标，包成纯折叠会丢掉续读位置。
- **`Queue`**：`Functor` / `Foldable`，顺序 = 出队序（经 `toList`）。
- **`PriorityQueue`**：**不做 `Foldable`**。`Foldable t` 要求 `t : Type -> Type`；
  `PriorityQueue` 的按序折叠需要元素侧 `Ord a`，而实例头无法给元素类型加约束
  （`instance Ord a => Foldable (PriorityQueue a)` 的 `PriorityQueue a` 已经是 `Type`，
  不是 `Type -> Type`）。需要按优先级遍历时直接用 `toAscList`；不做「按堆结构序」的
  假 `Foldable`。
- **maps**：值侧 `Functor` / `Foldable`；fold 的顺序就是各自 `toList` 的契约顺序
  （`HashMap` 是 fragment 序，`TreeMap` 是键序）。
- **sets**：一律不做 `Functor` / `Foldable`。对元素做映射需要重新 `Eq`/`Ord` 去重，
  基数会变；要遍历用 `toList` / `toAscList`。

明确不提供（不是待补项）：

| 不提供的实例 | 原因 |
| --- | --- |
| `Applicative` / `Monad Array`、`Applicative` / `Monad Vec` | 只能按笛卡尔积定义，合法但反直觉，且代价与「向量」的预期不符 |
| `Functor PriorityQueue` | 任意映射不保堆序；能保序的只有单调映射，类型类表达不了 |
| `Functor Mut*` | 句柄不是容器；映射要跑 `Eff` 且绕开原地写契约，等于把句柄退化成纯值 |
| `Semigroup` / `Monoid Array`、`Semigroup` / `Monoid Vec` | 拼接的语义（容量、`Vec` 的长度索引）不明确；`List` 的 `append` 已经有唯一明确语义 |
| `Functor` / `Foldable` sets | 见上：映射会改基数，遍历顺序不是集合的契约 |

## 5. 升级路径：构建期原地 → 冻结

构建期用句柄、收尾冻结成值，是同一条路径（签名省略隐式参数 `{a}` / `{b}` / `{r}`）：

```vuna
withMutArray      : Nat -> a -> (MutArray a -> Eff (MutOp :: r) b) -> Eff r b
withMutArrayPure  : Nat -> a -> (MutArray a -> Eff (MutOp :: Nil) b) -> b

withMutDynArray      : (MutDynArray a -> Eff (MutOp :: r) b) -> Eff r b
withMutDynArrayPure  : (MutDynArray a -> Eff (MutOp :: Nil) b) -> b
```

- 冻结必须发生在 `MutOp` 作用域**之内**：出了 `with*`，读写都不再类型正确。
- 目标值与构建期句柄的对应关系：

| 目标值 | 构建期句柄 | 冻结现状 |
| --- | --- | --- |
| `List a` | `MutDynArray a` | `toList` 可用 |
| `Array a` | `MutDynArray a` | `Array.fromDynArray` 可用 |
| `Array a` | `MutArray a` | `toArray` 可用 |
| `Vec n a` | `MutVec n a` | `toVec` 可用 |
| `String` | `MutBuffer` | `toString` 可用 |

- `MutBuffer.toString` 是取快照；`MutDynArray` 的冻结是 `toList` / `Array.fromDynArray`。
- `MutArray.toArray` / `MutVec.toVec` 与其它 `Mut*` 操作一样要求 `MutOp`，只能在 `with*` 作用域内调用；
  两者都是单次 O(n) 拷贝，快照与后续写入互不影响。
- `MutVec.new` 从种子数组单次拷贝；「`Vec` → 改 → 回 `Vec`」是两次 O(n) 拷贝
  （`new` + `toVec`），不共享底层数组。

## 6. 新增成员的原则

同时满足三条才加：

1. **空单元格**：形状表或类型类矩阵里确实没有对应位置，且现有成员无法在不付怪代价的
   情况下承担（例如用 `List` 模拟 FIFO 已经不是「稍慢」，而是复杂度不同）。
2. **真实 workload**：`bench/programs` 里有对应用例，不是合成微基准或「以后可能用得上」。
3. **可锁 benchmark**：能写进 `checks.vuna-container-growth`（相邻档 ≤3.0×）与
   `bench/baselines` 的 ratio 断言；锁不住的行为不算契约。

其它约束：

- **不为对称加类型**。「`TreeMap` 有 `range`，所以 `HashSet` 也要」不是理由；
  新成员要么解决空单元格，要么不加。
- **新成员自带 bench / growth 锁**：同时给用例与基线，否则不加。
- **抽象容器的构造器保持私有**：跨包只经 API，不可构造、不可模式匹配。
- 新增或修改复杂度时，同步改 §3 的表与 [stdlib.md](stdlib.md) 的复杂度表；两处口径必须一致。

## 相关阅读

- 模块清单、门面规则、`Vuna.Core` / `Base` 自动导入：[stdlib.md](stdlib.md)
- 容器原语（`array*` / `prim_m*`）与 List 桥接：[primitives.md](primitives.md) §6.1 / §9
- 值句柄、`MutOp` 标记与作用域：[effects.md](effects.md) §8.8
- 编译器自身的耗时与观测口径：[performance.md](performance.md)
- 生成程序基准与三端 ratio 基线：[benchmarks.md](benchmarks.md)
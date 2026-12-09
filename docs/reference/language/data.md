# 数据、容器与浮点

本页写数据侧的契约：容器族的选型轴与每个成员的表示 / 复杂度 / 禁用方式、类型类矩阵、构建期
句柄到冻结值的路径，以及 `Float`、字面量转换（`FromString` / `FromInt` / `FromFloat`）、
显式转换（`Convert` / `ConvertMaybe`）与 `Region` 作用域字节缓冲。模块清单与门面见
[stdlib.md](stdlib.md)；容器原语与 List 桥接见 [primitives.md](primitives.md)；`MutOp` 标记与
作用域见 [effects.md](effects.md)；线性令牌规则见 [types.md](types.md)。

## 容器：四条轴

`vuna-base` 的容器是同一组轴上的取值：**值还是句柄**、**什么形状**、**允许哪种访问**、
**越界由谁负责**。选容器就是在这四条轴上定位，然后接受该位置的复杂度契约。

除 `List` 外，容器都不在 `Base` 门面里：`List` 由 `Core` 自动可见、操作 helper 随 `Base`，
其余按需 `import Base.Container.HashMap as HashMap`（`Base.Container` 门面只提供路径）。
`insert` / `fromList` / `toList` / `size` 在多个容器同名，同文件用多个容器时写限定名。

### 值 vs 句柄

| | 值 | 句柄 |
| --- | --- | --- |
| 成员 | `List` / `Array` / `Vec` / `Stream` / `Cursor` / `Queue` / `PriorityQueue` / `HashMap` / `TreeMap` / `HashSet` / `TreeSet` | `MutRef` / `MutArray` / `MutVec` / `MutDynArray` / `MutBuffer` |
| 变更 | 返回新值，入参不变（结构共享） | 原地写穿同一块存储 |
| 类型 | `T a`，操作是纯函数 | `MutX a` 的操作是 `Eff r` 且要求 `Member MutOp r`；`ScopedX s a` 是线性值，操作是纯函数 |
| 生命周期 | 不受作用域约束 | `with*` 打开 `MutOp` 标记、结束时关闭；`Scoped*` 由 `Scope s` 封印在作用域内 |
| 共享 | 共享读安全 | 非线程安全；`MutX` 可逃逸（GC 所有权），`ScopedX` 线性且不能逃逸 |

`MutOp` 是空标记，没有操作、实例名与 handler。按构造，`Eff []` 的行里没有 `MutOp`，所以纯
签名里读不到任何可变句柄；句柄可以存进 record、从函数返回、被闭包捕获，但读写都要求某个
`MutOp` 作用域。多用不被禁止（没有线性句柄）。

### 作用域句柄

每个 `Mut*` 模块另有 `Scoped*` 变体，表示与 `Mut*` 相同（运行时 0 擦除），但带类型级
作用域参数 `s`，并且是**线性值**：

```vuna
Scoped s a          -- 构造子不导出
Scope.withScope    : ({s : Type} -> Scope s -> b) -> b
newScoped          : Scope s -> a -> Scoped s a
withScoped         : a -> ({s : Type} -> (1 h : Scoped s a) -> b) -> b
readScoped         : (1 h : Scoped s a) -> ScopedRead (Scoped s a) a
writeScoped        : (1 h : Scoped s a) -> a -> Scoped s a
releaseScoped      : (1 h : Scoped s a) -> Unit
```

`withScope` / `withScoped` 的 body 对 `s` 隐式全称量化，返回类型不能提到 `s`，所以句柄
不能直接返回；句柄是线性值，闭包捕获它会被 `TC_LinearCaptureEscapes` 拒绝，所以也不能
通过闭包逃逸。操作消费句柄并返回新句柄，读 / size 返回 `ScopedRead`（句柄 + 值）。同一个
`Scope s` 可以铸造多个句柄；同时持有多个时用 `Scope.withScope` 一次取到，避免嵌套
`withScoped` 的 body 闭包捕获外层线性句柄。

`Scoped*` 是纯 API（底层是 `Eff []` 原语）：作用域内的可变状态不可观察，所以不需要
`MutOp`；需要与其它效应组合或长生命周期共享时继续用 `Mut*`。

### 形状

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

### 访问模式

| 访问 | 成员 | 代价 |
| --- | --- | --- |
| 顺序（头 / 尾） | `List` | 头 O(1)；尾与长度 O(n) |
| 惰性顺序 | `Stream` | 每次推进触发一次计算，重算不缓存 |
| 效应顺序（一次性消费 / 可续读） | `Cursor` | 每步一次 `Eff r`；续读靠接住 `next` 返回的新游标 |
| 下标 | `Array`、`MutArray`、`MutDynArray` | O(1) |
| 类型安全下标 | `Vec`（`Fin n`）、`MutVec`（`Fin n`） | 都是 O(1)；`Vec` 的表示是元素数组 |
| FIFO | `Queue` | 摊还 O(1) |
| 优先（min） | `PriorityQueue` | O(log n) 进出 |
| 键 | `HashMap` / `HashSet`（无序）、`TreeMap` / `TreeSet`（有序） | 哈希 O(1) 期望；AVL O(log n) |
| 有序遍历 / 区间 | `TreeMap`（`toAscList` / `range`）、`TreeSet`（`toAscList`） | O(n) / O(log n + k) |

### 索引安全

| 级别 | 成员 | 越界行为 |
| --- | --- | --- |
| 无下标 | `List`、`Stream`、`Queue`、`PriorityQueue`、maps / sets | 不存在越界 |
| 类型层 `Fin n` | `Vec.get`、`MutVec.get` / `set` | 编译期排除；`Vec.get` 直接是数组下标 |
| 运行时界 | `Array`、`MutArray`、`MutDynArray` | 宿主 `Invalid_argument` / trap，无语言层诊断 |
| 运行时界 + `Maybe` | `Vec.getMaybe` | 越界返回 `Nothing` |

`MutBuffer.appendChar` 只取低 8 位、不做 UTF-8 校验；`String` 本身是字节串，缓冲不提供码点
语义。

## 决策树

```text
默认 List
├─ 要 O(1) 随机读 / 定长同构块 ────────────────────→ Array
│   └─ 长度与下标要进类型 ────────────────────────→ Vec
├─ 惰性、纯、逐元素流水线 ────────────────────────→ Stream
├─ 数据源本身是效应（IO / 分块读）───────────────→ Cursor
├─ 先进先出 ────────────────────────────────────→ Queue
├─ 每次取最小 ──────────────────────────────────→ PriorityQueue
├─ 按键存取
│   ├─ 只要查 / 建，不在乎顺序 ──────────────────→ HashMap / HashSet
│   └─ 要按序遍历或区间 ─────────────────────────→ TreeMap / TreeSet
└─ 构建期大量原地写 ─────────────────────────────→ Mut* + 冻结
```

- **默认 `List`**：`map` / `filter` / `foldl` / 模式匹配都在这里；头插 O(1)，结构共享最便宜。
- **要随机读** → `Array`；**随机读 + 长度进类型** → `Vec`（表示是元素数组，`get` O(1)，
  `Fin n` 让越界在类型层不可能；构建 / 结构匹配仍会复制整块）。
- **惰性纯顺序** → `Stream`；**效应源 / 可续读** → `Cursor`。
- **FIFO / 优先** → `Queue` / `PriorityQueue`，不要拿 `List` 手写。
- **键** → 无序用 `HashMap`（键要 `Eq` + `Hashable`），有序用 `TreeMap`（键要 `Ord`）。
- **构建期** → `Mut*`，作用域内原地写，结束时冻结成不可变值。

## 成员

复杂度只列该成员特有的部分；`fromList` / `toList` 这类转换统一是 O(n)。尺寸度量是 `Nat`。

### 顺序与惰性

| 类型 | 表示与复杂度 | 禁用方式 |
| --- | --- | --- |
| `List a`（构造子 `Nil` / `(::)` 导出） | 单链表；头插 / 模式匹配 / `foldl` 单步 O(1)，`append` O(xs 长度)，`length`、尾访问 O(n) | 按下标访问（用 `Array`）；循环里对累加器反复 `append`（O(n²)）；在循环条件里重算 `length`；对长列表用非尾递归的 `foldr` / `map` / `append` |
| `Stream a`（`MkStream (Unit -> StreamStep a)`，一步 `SEnd` / `SOne x t` / `SSkip t`） | thunk 链，**没有 memo**；`uncons` / `cons` O(1) 一次推进，`map` / `filter` 惰性，`take` / `toList` / `foldl` O(消费步数 + 跳过步数) | 当缓存或共享结果（消费两次就重算两次）；构造无限流（无界余递归过不了终止性判据）；指望 `Traversable`；重复折叠（会重算） |
| `Cursor r s a`（`MkCursor s (s -> Eff r (Maybe a, s))`，状态隐藏） | 纯状态 + 一步函数；`next` O(1) + 一步效应代价；`takeC` / `foldC` 每元素一次 `next`；`fsFileCursor` 宿主读按预读窗口均摊（`max chunk 64 KiB`） | 把游标当共享位置（`next` 返回前进后的**新**游标）；无界消费（库内只有带 `Int` 上界的 `takeC` / `foldC`）；期望纯 `Foldable` |

### 下标

| 类型 | 表示与复杂度 | 禁用方式 |
| --- | --- | --- |
| `Array a`（内建类型构造子，无 `data` 构造子） | OCaml `'a array`，语言层不可变；`get` / `length` O(1)；`set` / `insertAt` / `removeAt` 复制整块 O(n)；`map` / `init` O(n)（经 `MutDynArray` + `dynToArray`，含一次额外拷贝）；核心下标 / 折叠在 `ArrayCore` | 循环里 `set` 累加（copy-on-write ⇒ O(n²)，构建期用 `MutArray` / `MutDynArray`）；把 `set` 当原地写；假定越界返回 `Maybe`（越界是宿主异常）；指望 `map` / `init` 零额外拷贝 |
| `Vec n a`（构造子 `Nil` / `(::)`，`n` 与 `a` 都是 Rig0 擦除） | 元素数组；`vhead` / `get` / `vlen` / `getMaybe` O(1)，`vtail` O(n)（复制去首数组），`tabulate` O(n)，`vecToList` O(n)；结构 `case` 的 `(::)` 分支尾是 O(n) 复制。实例：`Functor` / `Foldable` / `Eq` / `Show`（无 `Traversable` / `Ord` / `Hashable`） | 围绕 `(::)` 写长链结构递归（总代价 O(n²)）；把 `tabulate` 用在需要随机读源数据的算法里；假定 `Eq` / `Show` 是 O(1) |

### FIFO 与优先

| 类型 | 表示与复杂度 | 禁用方式 |
| --- | --- | --- |
| `Queue a`（record，构造器不导出） | `(front, back)` 双列表 + 计数；`push` O(1)、`pushAll` O(列表长度)、`pop` O(1) 摊还；`peek` 在 `front` 非空时 O(1)，为空时反转 `back` 取头（O(n)，不缓存）；`size` / `isEmpty` O(1) | 在 `front` 常空的队列上反复 `peek`（每次 O(n)）；用 `toList` 再取头代替 `peek`；假定 `pop` 最坏 O(1)；需要稳定优先级（用 `PriorityQueue`）；指望 `Eq`（无实例） |
| `PriorityQueue a`（record，构造器不导出） | 左偏堆（rank = 右脊长度）+ 计数；`push` / `pop` O(log n)，`peek` / `size` / `isEmpty` O(1)，`toAscList` O(n log n)，`fromList` O(n log n) | 当 FIFO（同优先级元素的出队顺序确定但**不是插入序**）；依赖稳定排序；期望 `Functor` / `Foldable`（实例头表达不了元素侧约束，用 `toAscList`） |

### 键

| 类型 | 表示与复杂度 | 禁用方式 |
| --- | --- | --- |
| `HashMap k v`（构造器不导出，**没有 `empty`**） | 小表（≤16 条）扁平桶 → 32 叉 HAMT（≤13 层，bitmap + 紧凑子节点，满 32 槽用 `HamtFull`）；降到 8 条收回；同哈希的键在桶内链表；`insert` / `insertIfAbsent` / `lookup` / `member` / `remove` O(1) 期望（路径复制；`insertIfAbsent` 命中时原样返回原表），`size` O(1) | 依赖 `toList` 的顺序（fragment 序，不保证插入序）；混用 `fromList` 与 `insertAll` 不看优先级；写 `HashMap.empty`；键缺 `Eq` + `Hashable`；以为 `insert` 保留旧值（同键替换，需要保留用 `insertIfAbsent`） |
| `TreeMap k v`（构造器不导出） | AVL（节点存高度）+ 计数；`insert` / `insertIfAbsent` / `remove` / `lookup` / `member` O(log n)，`size` / `height` O(1)，`toAscList` / `toDescList` O(n)，`range lo hi` O(log n + k)，`fromList` O(n log n) | 拿它替代 `HashMap` 做纯查找；期望批量 union / 区间删除（不提供）；`fromList` 同键优先级搞反；键缺 `Ord` |
| `HashSet a`（`newtype`） | `HashMap a Bool`；`insert` / `member` / `remove` O(1) 期望，`size` O(1) | 依赖 `toList` 顺序；`Eq`（无实例）；把 `HashSet.empty` 与 `HashMap` 记混；键缺 `Eq` + `Hashable` |
| `TreeSet a`（`newtype`） | `TreeMap a Unit`；`insert` / `remove` / `member` O(log n)，`size` O(1)，`toAscList` / `toDescList` O(n)，`fromList` O(n log n) | 找 `range`（`TreeSet` 不导出，区间经 `treeSetMap` 用 `TreeMap.range`）；`Eq`（无实例）；批量 union / 区间删除（不提供） |

### 可变句柄

句柄操作全部是 `Eff r` 且要求 `Member MutOp r`。`raw` / `cell` 是内部表示的恒等投影，配合
隐藏原语使用，**不是**冻结 API。

| 类型 | 表示与复杂度 | 禁用方式 |
| --- | --- | --- |
| `MutRef a`（`newtype`） | 隐藏 `@vuna@Cell a`（OCaml `ref`）；`new` / `read` / `write` / `modify` O(1) | 跨线程共享（数据竞争）；离开 `MutOp` 作用域后读写；以为能在 `Eff []` 里直接读写；当长期全局缓存 |
| `MutArray a`（`newtype`） | 隐藏 `@vuna@MArray a`；`new` O(容量)（填 `init`），`get` / `set` / `size` O(1)，`toArray` O(n)（复制快照） | 越界读写（宿主 trap）；跨线程共享；把句柄当不可变值传出去后假定内容不变；指望追加（定长，要变长用 `MutDynArray`） |
| `MutVec n a`（`newtype MutVec : Nat -> Type -> Type`） | 隐藏 `@vuna@MArray a`；`n` 是 Rig0 擦除索引；`new : Vec n a -> Eff r (MutVec n a)` O(n)，`toVec` O(n)，`get` / `set` / `size` O(1) | 跨线程共享；把 `new` / `toVec` 放在热路径；用运行时 `Nat` 下标（只有 `Fin n`） |
| `MutDynArray a`（`newtype`） | 隐藏 `@vuna@MDynArray a`（`(Obj.t array * int) ref`）；`new` O(1)，`push` O(1) 摊还，`get` / `set` O(1)，`size` / `clear` O(1)（保留容量），`toList` O(n)（复制前缀） | 把 `size` 当容量；按已用长度之外的 `Nat` 读写（trap）；跨线程共享；期望 `toArray`（冻结用 `Array.fromDynArray`） |
| `MutBuffer`（`newtype`，无元素类型参数） | 隐藏 `@vuna@MBuffer`（OCaml `Buffer.t`）；`new` O(1)，`append` / `appendChar` O(1) 摊还，`size` / `clear` O(1)，`toString` **O(n) 复制** | 每次 append 后 `toString`（O(n²)）；当通用元素容器（只存字节）；跨线程共享 |

## 类型类矩阵

`✓` = 有实例；`—` = 没有实例且不在补充范围（不要依赖，也不要为对称补）。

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
| `MutRef` / `MutArray` / `MutVec` / `MutDynArray` / `MutBuffer` | — | — | — | — | — | — | — |

`Traversable` 是双参数 class `Traversable t f`；表里的 `✓` 表示「对任意 Applicative `f`
可用」。`Show` 一律要求元素侧（maps 是键与值两侧）也有 `Show`；`PriorityQueue` 的 `Show` 还
要求 `Ord`。

- **`List` 已有全套**：`Functor` / `Applicative` / `Monad` / `Foldable` / `Traversable` /
  `Eq` / `Ord` / `Show` / `Hashable` / `Semigroup` / `Monoid`。
- **`Array`** 有 `Eq` / `Show` / `Functor` / `Foldable`；`fold` 直接复用 `foldr`。`Traversable`
  不承诺（需要逐元素 applicative 构建）。
- **`Vec`** 有 `Functor` / `Foldable` / `Eq` / `Show`，都经元素数组实现（实例头带自由索引
  `n`）；`Traversable` / `Ord` / `Hashable` 不承诺。
- **`Stream`**：`Functor`（`fmap = map`）与 `Foldable`（对 `uncons` 的 `StreamStep` 子项做右
  折叠）。流有限，折叠走完整条流；没有 memo，同一流折两次会重算。
- **`Cursor`**：`Functor (Cursor r s)`（`fmap = mapC`）；**不加纯 `Foldable`**——消费是
  `Eff r`，`foldC` 已经带 `Int` 上界并返回剩余游标，包成纯折叠会丢掉续读位置。
- **`Queue`**：`Functor` / `Foldable`，顺序 = 出队序（经 `toList`）。
- **`PriorityQueue`**：**不做 `Foldable`**。`Foldable t` 要求 `t : Type -> Type`，而按序折叠
  需要元素侧 `Ord a`，实例头无法表达。需要按优先级遍历时直接用 `toAscList`。
- **maps**：值侧 `Functor` / `Foldable`；fold 的顺序就是各自 `toList` 的契约顺序（`HashMap`
  是 fragment 序，`TreeMap` 是键序）。
- **sets**：一律不做 `Functor` / `Foldable`（映射会改基数，遍历顺序不是集合的契约）；要遍历
  用 `toList` / `toAscList`。

明确不提供（不是待补项）：

| 不提供的实例 | 原因 |
| --- | --- |
| `Applicative` / `Monad Array`、`Applicative` / `Monad Vec` | 只能按笛卡尔积定义，合法但反直觉，代价与「向量」的预期不符 |
| `Functor PriorityQueue` | 任意映射不保堆序；能保序的只有单调映射，类型类表达不了 |
| `Functor Mut*` | 句柄不是容器；映射要跑 `Eff` 且绕开原地写契约 |
| `Semigroup` / `Monoid Array`、`Semigroup` / `Monoid Vec` | 拼接语义（容量、长度索引）不明确；`List.append` 已有唯一明确语义 |
| `Functor` / `Foldable` sets | 映射会改基数，遍历顺序不是集合的契约 |

## 构建期原地 → 冻结

构建期用句柄、收尾冻结成值，是同一条路径（签名省略隐式参数 `{a}` / `{b}` / `{r}`）：

```vuna
withMutArray      : Nat -> a -> (MutArray a -> Eff (MutOp :: r) b) -> Eff r b
withMutArrayPure  : Nat -> a -> (MutArray a -> Eff (MutOp :: Nil) b) -> b

withMutDynArray      : (MutDynArray a -> Eff (MutOp :: r) b) -> Eff r b
withMutDynArrayPure  : (MutDynArray a -> Eff (MutOp :: Nil) b) -> b
```

冻结必须发生在 `MutOp` 作用域**之内**：出了 `with*`，读写都不再类型正确。

| 目标值 | 构建期句柄 | 冻结入口 |
| --- | --- | --- |
| `List a` | `MutDynArray a` | `toList` |
| `Array a` | `MutDynArray a` | `Array.fromDynArray` |
| `Array a` | `MutArray a` | `toArray` |
| `Vec n a` | `MutVec n a` | `toVec` |
| `String` | `MutBuffer` | `toString` |

- `MutBuffer.toString` 是取快照；`MutDynArray` 的冻结是 `toList` / `Array.fromDynArray`。
- `MutArray.toArray` / `MutVec.toVec` 与其它 `Mut*` 操作一样要求 `MutOp`，只能在 `with*`
  作用域内调用；两者都是单次 O(n) 拷贝，快照与后续写入互不影响。
- `MutVec.new` 从种子数组单次拷贝；「`Vec` → 改 → 回 `Vec`」是两次 O(n) 拷贝，不共享底层
  数组。

## Float

`Float` 是编译器内建 primitive（与 `Int` / `String` 同类，没有 `data` 声明），运行时是 OCaml
IEEE-754 double。字面量语法只有一种：`1.5`（`digits '.' digits`）。

**没有**指数（`1e3`）、负号（写 `0.0 - x`）、十六进制或 `1.` 形式。`1e3` 会被词法拆成 `1` 与
`e3` 两个 token，于是按函数应用解析，在精化期报类型错误（不是词法 / 语法错误）。

- 字面量在 **checking 位置**按期望类型决定是 `Int` / `Nat` / `Float` / 用户类型；在 inference
  位置默认是 `Int`（`Float` 字面量默认 `Float`）。
- `+ - * /` 在两侧都是 `Float` 时特化到浮点内建；除法是 IEEE 语义（`1.0 / 0.0` 得
  `infinity`，`0.0 / 0.0` 得 `nan`），**不**抛除零错误（与 `Int` 除法不同）。
- `< <= > >=`、`==`、`/=` 在两侧都是 `Float` 时直接特化到浮点比较 / 相等。
- **没有隐式 Int↔Float 转换**：`1 + 1.5` 是类型错误。显式转换：

  ```vuna
  intToFloat : Int -> Float              -- Base.Data.Float.intToFloat
  floatToIntTrunc : Float -> Int         -- 向零截断
  floatToIntSat : Float -> Int           -- 向零截断后饱和（NaN → 0）
  floatToIntMaybe : Float -> Maybe Int   -- 不可表示 → Nothing
  ```

  这三条都是有损的全函数（`Int -> Float` 超过 53 位尾数会丢精度，`Float -> Int` 截断小数），
  因此不进入 `Convert`。底层 intrinsic 仍是 `floatFromInt` / `intFromFloat`：`intFromFloat` 对
  NaN / ±inf / 超界的行为由后端决定（wasm 的 `i64.trunc_f64_s` 会 trap），需要稳定语义时用
  `floatToIntSat` / `floatToIntMaybe`。
- 取整与判定不需要新原语：`trunc` / `floor` / `ceil` / `round : Float -> Float`（`.5` 远离
  零；`|x| >= 2^52` 时原样返回）、`isNaN` / `isInfinite` / `isFinite`、
  `floorToInt` / `ceilToInt` / `roundToInt : Float -> Maybe Int`、
  `floatToNat` / `floatToNatMaybe`。`floorToInt` 等先取整再判可表示性，所以仍返回 `Maybe`；
  `floatToNatMaybe` 先拒绝负数（`-0.5` 不会经截断变成 `0`），`floatToNat` 把负数与 NaN 都
  夹成 0。
- `Base.Data.Float` 随 `Base` 门面可见：`abs`、`sqrt`、转换 / 取整 helper、`FromFloat` 与
  `Show` 实例都不需要 import（`Eq` / `Ord` / `Num` / `Neg` 在 `Core`）。`show` 的文本规则与
  OCaml `string_of_float` 一致（`%.12g`：12 位有效数字、去掉尾随零、定点范围 `[-4, 12)`、
  整数值保留结尾 `.`）：

  | 值 | 文本 |
  | --- | --- |
  | `1.5` / `6.0` / `0.0001` | `1.5` / `6.` / `0.0001` |
  | `2.0 / 3.0` | `0.666666666667` |
  | `1000000000000.0` | `1e+12` |
  | `1.0 / 0.0` / `0.0 / 0.0` | `inf` / `nan` |

  实现是 `Base.Data.Float.floatRender`（只用 Float / Int 运算与字符串拼接），三个后端与模板
  插值共用这一份代码。NaN 不区分符号位，统一打印 `nan`。`main : Float` 的展示同样走
  `floatRender`；模板插值 `${1.5}` 与 `show` 同文本。
- **核心求值支持浮点**：`vuna test` 的纯测试与 REPL 求值按 IEEE-754 double 归约全部浮点原语
  （`+ - * /`、比较、`==`、`/=`、`abs` / `sqrt` → `floatAbs` / `floatSqrt`、
  `floatFromInt` / `intFromFloat`），语义与编译产物一致（除零得 `infinity`、`0.0 / 0.0` 得
  `nan`、`nan == nan` 为 False、`+0.0 == -0.0` 为 True）。`VFloat` 的值形态就是宿主 double：
  算术与比较**不经过文本**，字面量文本只在求值入口解析一次（`quote` 时按 `%.12g` 落回文本），
  因此 `1.0 / 3.0 * 3.0` 是 `1.0`、`0.1 + 0.2 == 0.3` 是 `False`。
- **类型表达式里的浮点字面量仍被拒绝**（类型语法不接受 `Float` 字面量）。

## 字面量转换 class

`"..."` / `42` / `1.5` 在 checking 位置如果期望类型**不是**对应的内建类型（`String` / `Int` /
`Float`；`Nat` 字面量精化成 canonical `TNat`），编译器会做一次实例搜索：

- 找到实例：字面量降级成 `fromString "..."` / `fromInt 42` / `fromFloat 1.5`，再按普通方法
  调用精化（隐式类参、字典 binder、延迟字典目标都走既有路径）；
- 找不到：回退到常规推断路径并给出通常的类型错误。

```vuna
-- Core（Base.Class.FromString 重导出）
class FromString a where
  fromString : String -> a
instance FromString String where fromString s = s

-- Core（Base.Class.FromInt 重导出）
class FromInt a where
  fromInt : Int -> a
instance FromInt Int where fromInt n = n

-- Core（Base.Data.Float / Base.Class 重导出）
class FromFloat a where
  fromFloat : Float -> a
instance FromFloat Float where fromFloat x = x
```

只有 **checking 位置**会降级（注解、函数实参、返回类型已知的分支等）；`let x = 42` 这类
inference 位置仍默认 `Int`。`Nat` 的整数字面量特例优先于 `FromInt`；显式 Int→Nat 用
`Base.Data.Nat.fromIntClamp`。

`deriving (FromString)` / `(FromInt)` / `(FromFloat)` 只接受**一个构造子、一个字段、字段类型
就是对应内建类型**的包装类型（record 在降级后同样适用）：

```vuna
import Base.Class.FromString as FromString

data Email : Type where
  MkEmail : String -> Email
deriving (FromString)
```

生成的是 `instance C T where fromX sx = C sx`（不递归调用 class，因此没有自引用 / 终止性
问题）。多构造子、多字段、字段类型不匹配都会给出可解释错误；跨类型语义（如字段是 `Email`
而不是 `String`）需要手写实例。

## 显式转换（Convert / ConvertMaybe）

`Base.Class.Convert` 提供两个显式转换 class。它们只由显式调用触发：编译器不做隐式插入，没有
`deriving`，也没有恒等 / 传递 blanket 实例。

| class | 方法 | 契约 |
| --- | --- | --- |
| `Convert a b` | `convert : a -> b` | 全函数、无损：总能返回，且不丢信息 |
| `ConvertMaybe a b` | `convertMaybe : a -> Maybe b` | 可失败：不成立返回 `Nothing`，不用 clamp / 截断兜底 |

有损但仍全函数的转换（`Nat.fromIntClamp` 的负数 clamp、`floatToIntTrunc` / `floatToIntSat`
的截断）**不进入**这两个 class，保留具名函数：损失写在名字上。

**有损转换的命名**：每个有损转换的失败策略都要能从名字读出来，不允许「裸名 + 后端未定义
行为」。

| 后缀 | 语义 | 例子 |
| --- | --- | --- |
| 裸名 | 无损，或该类型的规范算术语义 | `Nat.toInt`、`Nat.minus` |
| `Clamp` | 夹到目标区间 | `Nat.fromIntClamp` |
| `Sat` | 饱和到极值 | `floatToIntSat`、`Nat.plus` |
| `Trunc` | 向零截断 | `floatToIntTrunc` |
| `Maybe` | 不可表示 → `Nothing` | `Nat.fromIntMaybe`、`floatToIntMaybe` |
| `Or` | 解析失败 → 调用方给默认值 | `String.parseIntOr` |

`Float` 的取整用动词名（`trunc` / `floor` / `ceil` / `round`，都返回 `Float`）；转 `Int` 的
版本返回 `Maybe`，因为取整后仍可能超出 `Int`。`Ord.clamp` 是通用的三参夹取（`lo hi x`），不
替代各类型自己的具名转换。

**base 实例**：

| 实例 | 实现 | 落点 |
| --- | --- | --- |
| `Convert Nat Int` | `Nat.toInt` | `Base.Data.Nat` |
| `Convert (Fin n) Nat` | `Fin.finToNat` | `Base.Data.Fin` |
| `Convert (Fin n) Int` | `natToInt (finToNat j)` | `Base.Data.Fin` |
| `ConvertMaybe Int Nat` | `Nat.fromIntMaybe` | `Base.Data.Nat` |

`instance Convert (Fin n) ...` 的 `n` 是 Rig0 索引（不在运行时表示里），一个实例覆盖所有 `n`。

**进入 `Fin` 不是实例**：`Fin` 的索引在值上擦除，转换进 `Fin` 必须把界当运行时值传入：

```vuna
finFromNat : (n : Nat) -> Nat -> Maybe (Fin n)
finFromInt : (n : Nat) -> Int -> Maybe (Fin n)
```

类方法签名固定为 `a -> b` / `a -> Maybe b`，没有位置放这个界，所以 `Nat -> Fin n`、
`Int -> Fin n` 不能做成实例；`Fin n -> Fin m` 用 `finWeaken`（只放宽一层）。

**用法**：`convert` / `convertMaybe` 不随 `Base` 门面自动可见，写
`import Base.Class.Convert as Convert`（或拿扁平名字）。实例搜索按完整头 `Dict_Convert a b`
做，没有 functional dependency，所以两个类型参数都要已知——推断位置要注解：

```vuna
x : Int
x = convert (Nat.Succ Nat.Zero)      -- 目标 Int 由签名给出
```

**用户实例**：实例跟类型模块走，给自定义类型加转换就在定义该类型的模块写实例。同一对类型只能
有一个实例（coherence）；需要多套映射时写具名函数或函数记录。

**核心求值与后端**：转换走普通 class 字典，不做精化特化；实例是普通 vuna 定义，三端走同一份
codegen。核心求值器先 `force` 再做深度正规化，所以 `Nat` 结构递归（含 `finToNat` /
`finLast`）在 interp 路径可用；仍只做 compile + run 的夹具限于 interp 无法表达的原语（List
桥接、宿主副作用等）。

## Region：作用域字节缓冲

`Base.Container.Region` 是作用域字节缓冲 + `linear newtype` 令牌，三端（OCaml / WASM /
Native）走同一组原语；只含原始字节 payload，**不承载 GC 指针对象**。

设计边界：一块作用域内有效的字节缓冲，写路径**不建逐字节 cons**，也不产生每次操作的堆对象；
消费令牌时整块交给运行时；GC **不扫描** payload；令牌用线性类型保证「写链恰好消费一次」，
不能把区域带出普通数据路径。**不做**：含 GC 指针的 region 对象、注册根、作用域结束的自动
drop / RAII、borrow checker、全语言零 GC。

```vuna
import Base.Container.Region as Region

build : String
build =
  Region.withRegion (
      \r =>
        let
          r1 = Region.appendByte r 104
          r2 = Region.appendString r1 "i"
        in Region.finish r2
    )
```

| 入口 | 语义 |
| --- | --- |
| `withRegion : {a : Type} -> ({s : Type} -> (1 r : Region s) -> a) -> a` | 分配空缓冲，把线性令牌交给 body；body 必须恰好消费令牌，且不能返回令牌 |
| `appendByte : (1 r : Region) -> Int -> Region` | 追加一个字节（取低 8 位），返回同一令牌 |
| `appendString : (1 r : Region) -> String -> Region` | 追加字节串，返回同一令牌 |
| `snapshot : (1 r : Region) -> Snapshot` | 取快照（`String`）并保留令牌；`MkSnapshot r s` 解构后可继续写 |
| `clear : (1 r : Region) -> Region` | 清空内容（容量保留），用于逐 token 复用 scratch |
| `finish : (1 r : Region) -> String` | 消费令牌，返回最终串 |
| `release : (1 r : Region) -> Unit` | 显式 drop：消费令牌、丢弃内容（不付 `finish` 的拷贝），缓冲在这一点交给运行时 |

上面每个入口都带隐式 `{s : Type}`（签名里省略）；`Region s` 的 `s` 是类型级 phantom，运行时
0 擦除。表示：`Region` 是 `linear newtype` 包住隐藏的 `@vuna@MBuffer`，位置透明、**每次写
操作不分配包装对象**。`Snapshot` 是线性对（令牌 + 非线性的 `String`），只在需要「取快照后
继续写」时用。

**写法约束**：

- 令牌必须作为**最后一个参数**穿过 helper：`fill : Int -> (1 r : Region) -> Region`，调用
  `fill n r`。curried 多参数里线性参数在前会被判成线性闭包逃逸。
- 线性值不能进 `List` / `Maybe` / `(,)` 这类 ω 字段容器，也不能被普通函数返回
  （`TC_LinearOverused` / `TC_LinearCaptureEscapes`）。
- 把线性结果直接传给内建原语 / 通用函数时，先把结果 `let` 出来再用；应用位置按参数 Rig
  缩放，ω 参数会把整段表达式的用量放大。
- region 适合**直线写链**（逐段 append 后一次 `finish`），不适合把令牌线程穿过带错误分支的
  递归扫描器：用量检查对 `if` / `case` 分支取 join，`join(0, 1) = ω`，任何一条不消费令牌的
  路径都会把令牌判成「用了两次」。

**逃逸：封印**。`withRegion` 的 body 对类型级 region 参数 `s` **全称量化**，elaborator 插入
隐式 `\s =>` 并按**刚性类型变量**检查 body。于是 body 的返回类型 `a` 不能提到 `s`：令牌不能
直接返回，也不能经 helper / 线性包装返回（`TC_TypeMismatch`，诊断里是 `expected …, got s`）；
线性再保证令牌恰好消费一次。两者合起来，令牌一定在 body 内被 `finish` / `release` 消费，
缓冲的释放点确定。这是 ST 风格的生成性参数，用现有的依赖 Pi + 隐式 binder 实现，**不需要
新的类型系统原语**；`s` 是运行时 0 擦除的 phantom。回归锁
`compiler/typed/Typed/RegionSeal.vuna`。

**三端表示**：三个后端都只新增**纯原语**（写操作直接返回同一个隐藏句柄，避免 `Eff` thunk
每次调用分配，也让优化器看到「结果被后续写链使用」而不会删掉写操作）。

| 后端 | 存储 | 原语实现 |
| --- | --- | --- |
| OCaml | `bytes`（payload 不被 GC 扫描） | `dtp_regionNew` / `dtp_regionFinish` / `dtp_regionRelease` 复用 `dtp_mbuf*` |
| WASM | `$buf { data: (array i8), len, cap }` | `$rt_regionNew` / `$rt_regionFinish` / `$rt_regionRelease` 复用 `$rt_mbuf*` |
| Native | 句柄 `[data][len][cap]`（leaf）；`data` 是 `mmap` 匿名页 | `region_new` / `region_append*` / `region_finish` / `region_release`；增长 = mmap 新块 + 复制 + munmap 旧块 |

Native 的 `region_finish` 在复制出字符串后立即 `munmap`，`region_release` 直接 `munmap`；
`region_clear` 只把 `len` 置 0，保留映射供 scratch 复用。区域大小因此不进入 GC 的 `live` /
`mapped` / 回收次数，确定性释放只取决于 `finish` / `release` 这两个线性消费点。OCaml / WASM
的 payload 仍由 GC 回收，回收时机不确定。

## 相关阅读

- 模块清单、门面与自动导入：[stdlib.md](stdlib.md)
- 容器原语与 List 桥接：[primitives.md](primitives.md)
- 类型类与 `deriving`：[records.md](records.md)
- `MutOp`、值句柄与 `Region` 之外的效应：[effects.md](effects.md)
- 线性令牌、擦除与用量：[types.md](types.md)
- 后端与 GC 读数：[../backends/index.md](../backends/index.md)
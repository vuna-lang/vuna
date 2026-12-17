# 标准库与数据容器

本页是 `vuna-base` 的使用契约：模块与门面、自动导入、容器选型与每个成员的表示 / 复杂度 /
禁用方式、类型类矩阵、构建期句柄到冻结值、`Float`、字面量转换与 `Region`。模块清单与签名
用 `vuna-dev api` 查，本文不手写。

## 模块与门面

- **门面**：`Base`（整包）、`Base.Data`、`Base.Class`、`Base.Container`（只给路径）、
  `Base.Effect`（只给路径）、`Base.Effect.Pure`、`Base.Log`。门面做扁平重导出或提供路径，
  数据用 `Base.Data.X`、class 用 `Base.Class.X`、容器用 `Base.Container.X`、效应用
  `Base.Effect.X`，统一写 `import <门面>.<路径> as <别名>`（别名 import 同时绑定限定名与
  非限定名）。
- **`packages/shared/base/vuna.toml` 的 `[export]` 列出全部 `Base.*` 模块**：标准库没有跨包
  不可见的叶子，`import Base.Effect.Fs` / `Base.Container.HashMap` 都合法。新增 leaf 必须加进
  `[export]`，否则依赖方报 `LD_ModuleNotExported`；门面内部的清单以门面模块头为真源。
- **抽象容器的构造器私有**（`HashMap` / `HashSet` / `TreeMap` / `TreeSet` / `Queue` /
  `PriorityQueue`）。除 `List` 外容器都不在 `Base` 门面里（`insert` / `fromList` / `toList` /
  `size` 同名，同时重导出会歧义）；同文件用多个容器时写完整限定名。`HashMap` 没有
  `empty`，空表写 `fromList []`。

## 自动导入（Core / Base）

由**包上下文**决定（最近的 `vuna.toml` + 依赖闭包；无 manifest 的文件是 base-only 上下文），
入口在 `Loader.Load.implicitImports`：

- **`Core` 恒可见**：每个模块（含入口）自动获得 `Core`，且不能关闭；`Core` 自身不注入。
  `Bool` / `Nat` / `List` / `Fin` / `Unit` / `Vec` / `Ordering`、核心 class 与实例、`==` /
  `<` / `+` / `*` / `::` / `>>=` / `>>` 等 fixity 因此开箱可用。
- **`Base` 必须显式 import**：没有自动注入。`Maybe` / `Result` / `String` helper、`++` / `$` /
  `|>` 的 fixity 与其余库 helper 都要 `import Base`（或具体 `Base.*`）。
- **ad-hoc 单文件**同样只有 `Core`；需要标准库时显式 `import Base`。manifest 没有自动导入字段。

## 度量与 `Nat`

- **公开度量用 `Nat`**：`List.length`、`Array.length/get/set/make`、
  `String.byteLength/substring/repeat`、`fsFileSize`、各容器 `size`、`Vec.vlen`。
- **低层原语仍是 `Int`**（`strLength` / `arrayLength` / `prim_*Length`），Base 在边界用
  `natFromInt` / `natToInt` 转换；Int/Nat 归一化只在 Eff handler 的 result 族（`Print` /
  `WriteFile` / `FileSize` 返回 `Nat`）。
- **有符号 / 算法内部量保留 `Int`**：源码位置与 span、行列、燃料与终止性度量、de Bruijn
  level、meta id、哈希、退出码、时间、`-1` 哨兵、`take/drop/range` 的计数参数。
- `Nat` 可隐式提升为 `Int`；反向必须显式 `fromIntClamp` / `fromIntMaybe`。

## 内建与库的边界

权威语义（宽度、编码、转义、错误行为、核心求值边界）见 [primitives.md](primitives.md)。

- `Int` / `String` / `Float` 是语言 primitive 类型（没有 `data` 声明；`data Int` 是重定义
  错误）。`+ - * /` 的方法面在 `Core` 的 `Num`，实例由精化器特化回内建原语。
- `Bool` / `Nat` / `List` / `Fin` / `Vec` 声明在 `Core`，`Base.Data.*` 重导出并补 helper 与
  实例；返回或接收 `List` 的 10 个原语经 List 桥接 helper 落地（缺 canonical List 族报
  `CG_ListBridgeRequired`）。
- `Eff` 是唯一动作类型；入口 `main : Eff r a`，执行 `runPure`。细节见 [effects.md](effects.md)。
- `Show` / `Eq` / `Ord` / `Hashable` 的机制在编译器（`deriving` 展开、Int/String 特化），
  class 与内置类型实例在 `Core`，其余实例按落点规则分布（见 [operators.md](operators.md)）。
  相等是证据驱动的；字符串展示只有 `strShow` 一个实现。
- 宿主层原语是隐藏的 `@vuna@prim_eff_*` / `@vuna@host@*`（`Eff []`，外加可见的 `effTimeUs`），
  只有第一方包可引用；用户面只有 `Base.Effect.*` 标签 + handler。`prim_*` 对任何包可见。

## 容器：四条轴

容器的取值由四条轴定位：**值还是句柄**、**什么形状**、**允许哪种访问**、**越界由谁负责**。

### 值 vs 句柄

|          | 值                                                                                                                         | 句柄                                                                         |
| -------- | -------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------- |
| 成员     | `List` / `Array` / `Vec` / `Stream` / `Cursor` / `Queue` / `PriorityQueue` / `HashMap` / `TreeMap` / `HashSet` / `TreeSet` | `MutRef` / `MutArray` / `MutVec` / `MutDynArray` / `MutBuffer`               |
| 变更     | 返回新值，入参不变（结构共享）                                                                                             | 原地写穿同一块存储                                                           |
| 类型     | `T a`，操作是纯函数                                                                                                        | `MutX a` 的操作是 `Eff (MutOp :: r)`；`ScopedX s a` 是线性值，操作是纯函数   |
| 生命周期 | 不受作用域约束                                                                                                             | `with*` 打开 `MutOp` 标记、结束时关闭；`Scoped*` 由 `Scope s` 封印在作用域内 |
| 共享     | 共享读安全                                                                                                                 | 非线程安全；`MutX` 可逃逸（GC 所有权），`ScopedX` 线性且不能逃逸             |

`MutOp` 是空标记，没有操作与 handler。按构造，`Eff []` 的行里没有 `MutOp`，所以纯签名里读不到
任何可变句柄；句柄可以存进 record、从函数返回、被闭包捕获，但读写都要求某个 `MutOp` 作用域。

### 作用域句柄

每个 `Mut*` 模块另有 `Scoped*` 变体，表示与 `Mut*` 相同（运行时 0 擦除），但带类型级作用域
参数 `s`，并且是**线性值**：

```vuna
Scoped s a          -- 构造子不导出
Scope.withScope    : ({s : Type} -> Scope s -> b) -> b
newScoped          : Scope s -> a -> Scoped s a
withScoped         : a -> ({s : Type} -> (1 h : Scoped s a) -> b) -> b
readScoped         : (1 h : Scoped s a) -> ScopedRead (Scoped s a) a
writeScoped        : (1 h : Scoped s a) -> a -> Scoped s a
releaseScoped      : (1 h : Scoped s a) -> Unit
```

`withScope` / `withScoped` 的 body 对 `s` 隐式全称量化，返回类型不能提到 `s`，所以句柄不能直接
返回；线性规则拒绝闭包捕获（`TC_LinearCaptureEscapes`）。`Scoped*` 是纯 API（底层 `Eff []`
原语）：作用域内的可变状态不可观察，所以不需要 `MutOp`；需要与其它效应组合或长生命周期共享时
用 `Mut*`。

### 形状

| 形状     | 成员                                 | 结构                                                           |
| -------- | ------------------------------------ | -------------------------------------------------------------- |
| cons 链  | `List`                               | 头 + 尾；头插 O(1)、结构共享                                   |
| 平坦块   | `Array`、`Vec`、`MutArray`、`MutVec` | 一段连续存储；`Array` 不暴露原地写；`Vec` 只把长度放进类型索引 |
| 可增长块 | `MutDynArray`                        | 平坦块 + 已用长度，容量按倍数增长                              |
| 字节缓冲 | `MutBuffer`                          | 字节存储 + 已用长度，没有元素类型参数                          |
| 单元     | `MutRef`                             | 一个隐藏的 `@vuna@Cell`                                        |
| 双列表   | `Queue`                              | `front`（出队序）+ `back`（逆序）+ 计数                        |
| 左偏堆   | `PriorityQueue`                      | rank 平衡的 min-heap + 计数                                    |
| HAMT     | `HashMap`、`HashSet`                 | 小表扁平桶 → 32 叉 trie（5 bit/层，≤13 层）；计数              |
| AVL      | `TreeMap`、`TreeSet`                 | 高度平衡二叉搜索树；计数                                       |
| 拉式     | `Stream`                             | 一步一个 `MkStream (Unit -> StreamStep a)`，无 memo            |
| 状态机   | `Cursor`                             | 纯状态 `s` + 一步函数 `s -> Eff r (Maybe a, s)`                |

### 访问模式

| 访问            | 成员                                                         | 代价                                             |
| --------------- | ------------------------------------------------------------ | ------------------------------------------------ |
| 顺序（头 / 尾） | `List`                                                       | 头 O(1)；尾与长度 O(n)                           |
| 惰性顺序        | `Stream`                                                     | 每次推进触发一次计算，重算不缓存                 |
| 效应顺序        | `Cursor`                                                     | 每步一次 `Eff r`；续读靠接住 `next` 返回的新游标 |
| 下标            | `Array`、`MutArray`、`MutDynArray`                           | O(1)                                             |
| 类型安全下标    | `Vec` / `MutVec`（`Fin n`）                                  | O(1)；`Vec` 的表示是元素数组                     |
| FIFO            | `Queue`                                                      | 摊还 O(1)                                        |
| 优先（min）     | `PriorityQueue`                                              | O(log n) 进出                                    |
| 键              | `HashMap` / `HashSet`（无序）、`TreeMap` / `TreeSet`（有序） | 哈希 O(1) 期望；AVL O(log n)                     |
| 有序遍历 / 区间 | `TreeMap`（`toAscList` / `range`）、`TreeSet`（`toAscList`） | O(n) / O(log n + k)                              |

### 索引安全

| 级别               | 成员                                                    | 越界行为                                     |
| ------------------ | ------------------------------------------------------- | -------------------------------------------- |
| 无下标             | `List`、`Stream`、`Queue`、`PriorityQueue`、maps / sets | 不存在越界                                   |
| 类型层 `Fin n`     | `Vec.get`、`MutVec.get` / `set`                         | 编译期排除                                   |
| 运行时界           | `Array`、`MutArray`、`MutDynArray`                      | 宿主 `Invalid_argument` / trap，无语言层诊断 |
| 运行时界 + `Maybe` | `Vec.getMaybe`                                          | 越界返回 `Nothing`                           |

`MutBuffer.appendChar` 只取低 8 位、不做 UTF-8 校验；`String` 本身是字节串。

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
- **随机读 + 长度进类型** → `Vec`（`get` O(1)，`Fin n` 让越界在类型层不可能；构建 / 结构匹配
  仍复制整块）。
- **惰性纯顺序** → `Stream`；**效应源 / 可续读** → `Cursor`。
- **FIFO / 优先** → `Queue` / `PriorityQueue`，不要拿 `List` 手写。
- **键**：无序用 `HashMap`（键要 `Eq` + `Hashable`），有序用 `TreeMap`（键要 `Ord`）。
- **构建期** → `Mut*`，作用域内原地写，结束时冻结成不可变值。

## 成员

复杂度只列该成员特有的部分；`fromList` / `toList` 这类转换统一是 O(n)。尺寸度量是 `Nat`。

### 顺序与惰性

| 类型                                                               | 表示与复杂度                                                                                                                            | 禁用方式                                                                                                                                   |
| ------------------------------------------------------------------ | --------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------ |
| `List a`（构造子 `Nil` / `(::)` 导出）                             | 单链表；头插 / 模式匹配 / `foldl` 单步 O(1)，`append` O(xs 长度)，`length`、尾访问 O(n)                                                 | 按下标访问（用 `Array`）；循环里对累加器反复 `append`（O(n²)）；在循环条件里重算 `length`；对长列表用非尾递归的 `foldr` / `map` / `append` |
| `Stream a`（`MkStream (Unit -> StreamStep a)`）                    | 惰性链，**没有 memo**；`uncons` / `cons` O(1) 一次推进，`map` / `filter` 惰性，`take` / `toList` / `foldl` O(消费步数 + 跳过步数)       | 当缓存或共享结果（消费两次就重算两次）；构造无限流（无界余递归过不了终止性判据）；指望 `Traversable`                                       |
| `Cursor r s a`（`MkCursor s (s -> Eff r (Maybe a, s))`，状态隐藏） | 纯状态 + 一步函数；`next` O(1) + 一步效应代价；`takeC` / `foldC` 每元素一次 `next`；`fsFileCursor` 按预读窗口均摊（`max chunk 64 KiB`） | 把游标当共享位置（`next` 返回前进后的**新**游标）；无界消费；期望纯 `Foldable`                                                             |

### 下标

| 类型                                                          | 表示与复杂度                                                                                                                                                                                          | 禁用方式                                                                                                                                 |
| ------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| `Array a`（内建类型构造子）                                   | 不可变数组（native 布局 = 长度 + 元素）；`get` / `length` O(1)；`set` / `insertAt` / `removeAt` 复制整块 O(n)；`map` / `init` O(n)（经 `MutDynArray`，含一次额外拷贝）；核心下标 / 折叠在 `ArrayCore` | 循环里 `set` 累加（O(n²)，构建期用 `MutArray` / `MutDynArray`）；把 `set` 当原地写；假定越界返回 `Maybe`；指望 `map` / `init` 零额外拷贝 |
| `Vec n a`（构造子 `Nil` / `(::)`，`n` 与 `a` 都是 Rig0 擦除） | 元素数组；`vhead` / `get` / `vlen` / `getMaybe` O(1)，`vtail` O(n)，`tabulate` O(n)，`vecToList` O(n)；结构 `case` 的 `(::)` 分支尾是 O(n) 复制。实例：`Functor` / `Foldable` / `Eq` / `Show`         | 围绕 `(::)` 写长链结构递归（O(n²)）；把 `tabulate` 用在需要随机读源数据的算法里；假定 `Eq` / `Show` 是 O(1)                              |

### FIFO 与优先

| 类型                                      | 表示与复杂度                                                                                                                                                                  | 禁用方式                                                                                                     |
| ----------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------ |
| `Queue a`（record，构造器不导出）         | `(front, back)` 双列表 + 计数；`push` O(1)、`pushAll` O(列表长度)、`pop` O(1) 摊还；`peek` 在 `front` 非空时 O(1)，为空时反转 `back`（O(n)，不缓存）；`size` / `isEmpty` O(1) | 在 `front` 常空的队列上反复 `peek`；用 `toList` 再取头代替 `peek`；假定 `pop` 最坏 O(1)；指望 `Eq`（无实例） |
| `PriorityQueue a`（record，构造器不导出） | 左偏堆（rank = 右脊长度）+ 计数；`push` / `pop` O(log n)，`peek` / `size` / `isEmpty` O(1)，`toAscList` / `fromList` O(n log n)                                               | 当 FIFO（同优先级不是插入序）；依赖稳定排序；期望 `Functor` / `Foldable`（用 `toAscList`）                   |

### 键

| 类型                                            | 表示与复杂度                                                                                                                                                                                               | 禁用方式                                                                                                                              |
| ----------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| `HashMap k v`（构造器不导出，**没有 `empty`**） | 小表（≤16 条）扁平桶 → 32 叉 HAMT（≤13 层，bitmap + 紧凑子节点）；降到 8 条收回；同哈希键在桶内链表；`insert` / `insertIfAbsent` / `lookup` / `member` / `remove` O(1) 期望，`size` O(1)                   | 依赖 `toList` 顺序（fragment 序）；混用 `fromList` 与 `insertAll`；写 `HashMap.empty`；键缺 `Eq` + `Hashable`；以为 `insert` 保留旧值 |
| `TreeMap k v`（构造器不导出）                   | AVL（节点存高度）+ 计数；`insert` / `insertIfAbsent` / `remove` / `lookup` / `member` O(log n)，`size` / `height` O(1)，`toAscList` / `toDescList` O(n)，`range lo hi` O(log n + k)，`fromList` O(n log n) | 拿它替代 `HashMap` 做纯查找；期望批量 union / 区间删除；`fromList` 同键优先级搞反；键缺 `Ord`                                         |
| `HashSet a`（`newtype`）                        | `HashMap a Bool`；`insert` / `member` / `remove` O(1) 期望，`size` O(1)                                                                                                                                    | 依赖 `toList` 顺序；`Eq`（无实例）；键缺 `Eq` + `Hashable`                                                                            |
| `TreeSet a`（`newtype`）                        | `TreeMap a Unit`；`insert` / `remove` / `member` O(log n)，`size` O(1)，`toAscList` / `toDescList` O(n)，`fromList` O(n log n)                                                                             | 找 `range`（经 `treeSetMap` 用 `TreeMap.range`）；`Eq`（无实例）；批量 union / 区间删除                                               |

### 可变句柄

句柄操作全部要求行里有 `MutOp`。`raw` / `cell` 是内部表示的恒等投影，不是冻结 API。

| 类型                         | 表示与复杂度                                                                                                                                        | 禁用方式                                                                                                     |
| ---------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------ |
| `MutRef a`（`newtype`）      | 隐藏 `@vuna@Cell a`（单槽堆对象）；`new` / `read` / `write` / `modify` O(1)                                                                         | 跨线程共享；离开 `MutOp` 作用域后读写；以为能在 `Eff []` 里直接读写；当长期全局缓存                          |
| `MutArray a`（`newtype`）    | 隐藏 `@vuna@MArray a`；`new` O(容量)，`get` / `set` / `size` O(1)，`toArray` O(n)（复制快照）                                                       | 越界读写（宿主 trap）；跨线程共享；把句柄当不可变值传出去后假定内容不变；指望追加                            |
| `MutVec n a`（`newtype`）    | 隐藏 `@vuna@MArray a`；`n` 是 Rig0 擦除索引；`new : Vec n a -> Eff (MutOp :: r) (MutVec n a)` O(n)，`toVec` O(n)，`get` / `set` / `size` O(1)       | 跨线程共享；把 `new` / `toVec` 放在热路径；用运行时 `Nat` 下标（只有 `Fin n`）                               |
| `MutDynArray a`（`newtype`） | 隐藏 `@vuna@MDynArray a`（数组 + 已用长度）；`new` O(1)，`push` O(1) 摊还，`get` / `set` O(1)，`size` / `clear` O(1)，`toList` O(n)                 | 把 `size` 当容量；按已用长度之外的 `Nat` 读写（trap）；跨线程共享；期望 `toArray`（用 `Array.fromDynArray`） |
| `MutBuffer`（`newtype`）     | 隐藏 `@vuna@MBuffer`（`[data][len][cap]` 字节缓冲）；`new` O(1)，`append` / `appendChar` O(1) 摊还，`size` / `clear` O(1)，`toString` **O(n) 复制** | 每次 append 后 `toString`（O(n²)）；当通用元素容器；跨线程共享                                               |

## 类型类矩阵

`✓` = 有实例；`—` = 没有且不在补充范围（不要依赖，也不要为对称补）。

| 容器            | `Functor` | `Foldable` | `Traversable` | `Eq` | `Show` | `Ord` | `Hashable` |
| --------------- | --------- | ---------- | ------------- | ---- | ------ | ----- | ---------- |
| `List`          | ✓         | ✓          | ✓             | ✓    | ✓      | ✓     | ✓          |
| `Array`         | ✓         | ✓          | —             | ✓    | ✓      | —     | —          |
| `Vec`           | ✓         | ✓          | —             | ✓    | ✓      | —     | —          |
| `Stream`        | ✓         | ✓          | —             | —    | —      | —     | —          |
| `Cursor`        | ✓         | —          | —             | —    | —      | —     | —          |
| `Queue`         | ✓         | ✓          | —             | —    | ✓      | —     | —          |
| `PriorityQueue` | —         | —          | —             | —    | ✓      | —     | —          |
| `HashMap`       | ✓         | ✓          | —             | —    | ✓      | —     | —          |
| `TreeMap`       | ✓         | ✓          | —             | —    | ✓      | —     | —          |
| `HashSet`       | —         | —          | —             | —    | ✓      | —     | —          |
| `TreeSet`       | —         | —          | —             | —    | ✓      | —     | —          |
| `Mut*`          | —         | —          | —             | —    | —      | —     | —          |

`Traversable` 是双参数 class；`Show` 一律要求元素侧（maps 是键与值两侧）也有 `Show`；
`PriorityQueue` 的 `Show` 还要求 `Ord`。

- `List` 有全套（含 `Applicative` / `Monad` / `Semigroup` / `Monoid`）；`Array` / `Vec` 有
  `Eq` / `Show` / `Functor` / `Foldable`，不承诺 `Traversable` / `Ord` / `Hashable`。
- `Stream` 的 `Foldable` 走完整条流；没有 memo，折两次会重算。
- `Cursor` 只有 `Functor`（`fmap = mapC`）：消费是 `Eff r`，包成纯 `Foldable` 会丢掉续读位置。
- `PriorityQueue` 不做 `Foldable`（实例头表达不了元素侧 `Ord`）；按序遍历用 `toAscList`。
- maps 的值侧 `Functor` / `Foldable` 顺序 = `toList` 契约（`HashMap` 是 fragment 序，`TreeMap`
  是键序）；sets 一律不做 `Functor` / `Foldable`（映射会改基数）。
- 明确不提供：`Applicative` / `Monad` 于 `Array` / `Vec`（笛卡尔积反直觉）、`Functor
PriorityQueue`（任意映射不保堆序）、`Functor Mut*`（句柄不是容器）、`Semigroup` / `Monoid`
  `Array` / `Vec`（拼接语义不唯一）。

## 构建期原地 → 冻结

构建期用句柄、收尾冻结成值（签名省略隐式参数）：`withMutArray` / `withMutArrayPure` /
`withMutDynArray` / `withMutDynArrayPure`。冻结必须发生在 `MutOp` 作用域**之内**，出了 `with*`
读写都不再类型正确。

| 目标值    | 构建期句柄      | 冻结入口             |
| --------- | --------------- | -------------------- |
| `List a`  | `MutDynArray a` | `toList`             |
| `Array a` | `MutDynArray a` | `Array.fromDynArray` |
| `Array a` | `MutArray a`    | `toArray`            |
| `Vec n a` | `MutVec n a`    | `toVec`              |
| `String`  | `MutBuffer`     | `toString`           |

`MutArray.toArray` / `MutVec.toVec` 与其它 `Mut*` 操作一样要求 `MutOp`，都是单次 O(n) 拷贝，
快照与后续写入互不影响。`MutVec.new` 从种子数组单次拷贝；「`Vec` → 改 → 回 `Vec`」是两次
O(n) 拷贝。

## Float

`Float` 是编译器内建 primitive（与 `Int` / `String` 同类），运行时是 IEEE-754 double（native
装箱成堆对象，wasm 用原始 `f64`）。字面量只有 `1.5` 一种写法：没有指数、负号、十六进制或
`1.` 形式；`1e3` 被拆成 `1` 与 `e3`，按函数应用解析后在精化期报类型错误。

- 字面量在 checking 位置按期望类型决定；inference 位置默认 `Int`（`Float` 字面量默认 `Float`）。
- `+ - * /` 两侧都是 `Float` 时特化到浮点内建；除法是 IEEE 语义（`1.0 / 0.0` 得 infinity，
  `0.0 / 0.0` 得 nan），**不**抛除零错误。比较 / 相等同样特化。
- **没有隐式 Int↔Float 转换**（`1 + 1.5` 是类型错误）。显式转换 `intToFloat` /
  `floatToIntTrunc` / `floatToIntSat` / `floatToIntMaybe` 都是有损的全函数，因此不进 `Convert`；
  `intFromFloat` 对 NaN / ±inf / 超界的行为由后端决定，需要稳定语义时用 `floatToIntSat` /
  `floatToIntMaybe`。
- 取整与判定：`trunc` / `floor` / `ceil` / `round : Float -> Float`、`isNaN` / `isInfinite` /
  `isFinite`、`floorToInt` / `ceilToInt` / `roundToInt : Float -> Maybe Int`、
  `floatToNat` / `floatToNatMaybe`。
- `show` 的文本由 `floatRender` 给出（`%.12g`：12 位有效数字、去尾随零、定点范围 `[-4, 12)`、
  整数值保留结尾 `.`）：`6.0` → `6.`、`2.0 / 3.0` → `0.666666666667`、`1.0 / 0.0` → `inf`。
  两个后端与模板插值共用这一份代码；`main : Float` 同样走它。
- 核心求值按 IEEE-754 归约全部浮点原语，语义与产物一致（`nan == nan` 为 False、
  `+0.0 == -0.0` 为 True、`1.0 / 3.0 * 3.0` 是 `1.0`）。类型表达式里的浮点字面量仍被拒绝。

## 字面量转换 class

`"..."` / `42` / `1.5` 在 checking 位置如果期望类型不是对应的内建类型，编译器做一次实例搜索：
找到就降级成 `fromString` / `fromInt` / `fromFloat` 调用，否则回退到常规推断并给出类型错误。

```vuna
class FromString a where fromString : String -> a
class FromInt a where fromInt : Int -> a
class FromFloat a where fromFloat : Float -> a
```

只有 checking 位置会降级；`let x = 42` 仍默认 `Int`。`Nat` 的整数字面量特例优先于 `FromInt`；
显式 Int→Nat 用 `Nat.fromIntClamp`。`deriving (FromString)` / `(FromInt)` / `(FromFloat)` 只接受
一个构造子、一个字段、字段类型就是对应内建类型的包装类型；跨类型语义要手写实例。

## 显式转换（Convert / ConvertMaybe）

`Convert a b`（`convert`，全函数无损）与 `ConvertMaybe a b`（`convertMaybe`，可失败）只由显式
调用触发：编译器不做隐式插入，没有 `deriving`，也没有恒等 / 传递兜底实例。

有损转换不进这两个 class，保留具名函数，损失写在名字上：

| 后缀    | 语义                         | 例子                |
| ------- | ---------------------------- | ------------------- |
| 裸名    | 无损，或该类型的规范算术语义 | `Nat.toInt`         |
| `Clamp` | 夹到目标区间                 | `Nat.fromIntClamp`  |
| `Sat`   | 饱和到极值                   | `floatToIntSat`     |
| `Trunc` | 向零截断                     | `floatToIntTrunc`   |
| `Maybe` | 不可表示 → `Nothing`         | `Nat.fromIntMaybe`  |
| `Or`    | 解析失败 → 调用方给默认值    | `String.parseIntOr` |

base 实例：`Convert Nat Int`、`Convert (Fin n) Nat`、`Convert (Fin n) Int`、
`ConvertMaybe Int Nat`。`Fin` 的索引在值上擦除，进 `Fin` 必须把界当运行时值传入
（`finFromNat` / `finFromInt`），所以不能做成实例；`Fin n -> Fin m` 用 `finWeaken`。

`convert` 不随 `Base` 门面可见，写 `import Base.Class.Convert as Convert`；实例搜索按完整头
`Dict_Convert a b` 做，两个类型参数都要已知，推断位置要注解。实例跟类型模块走，同一对类型只能
有一个实例；需要多套映射时写具名函数或函数记录。转换走普通 class 字典，不做精化特化。

## Region：作用域字节缓冲

`Base.Container.Region` 是作用域字节缓冲 + `linear newtype` 令牌，两个后端同一组原语；只含
原始字节 payload，**不承载 GC 指针对象**。写路径不建逐字节 cons、不产生每次操作的堆对象；
消费令牌时整块交给运行时；GC 不扫描 payload。不做含 GC 指针的 region、注册根、自动 drop /
RAII、borrow 检查器。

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

| 入口                                                                    | 语义                                                          |
| ----------------------------------------------------------------------- | ------------------------------------------------------------- |
| `withRegion : {a : Type} -> ({s : Type} -> (1 r : Region s) -> a) -> a` | 分配空缓冲，交出线性令牌；body 必须恰好消费令牌且不能返回令牌 |
| `appendByte : (1 r : Region) -> Int -> Region`                          | 追加一个字节（取低 8 位），返回同一令牌                       |
| `appendString : (1 r : Region) -> String -> Region`                     | 追加字节串，返回同一令牌                                      |
| `snapshot : (1 r : Region) -> Snapshot`                                 | 取快照（`String`）并保留令牌                                  |
| `clear : (1 r : Region) -> Region`                                      | 清空内容（容量保留），复用 scratch                            |
| `finish : (1 r : Region) -> String`                                     | 消费令牌，返回最终串                                          |
| `release : (1 r : Region) -> Unit`                                      | 显式 drop：消费令牌、丢弃内容                                 |

每个入口都带隐式 `{s : Type}`（签名省略）；`Region s` 的 `s` 是 phantom，运行时 0 擦除。
`Region` 是 `linear newtype` 包住隐藏的 `@vuna@MBuffer`，每次写操作不分配包装对象；`Snapshot`
是线性对（令牌 + 非线性的 `String`）。

**写法约束**：

- 令牌必须作为**最后一个参数**穿过 helper（`fill : Int -> (1 r : Region) -> Region`）；
  curried 多参数里线性参数在前会被判成线性闭包逃逸。
- 线性值不能进 `List` / `Maybe` / `(,)` 这类 ω 字段容器，也不能被普通函数返回
  （`TC_LinearOverused` / `TC_LinearCaptureEscapes`）。
- 把线性结果传给内建原语 / 通用函数前先 `let` 出来；应用位置按参数 Rig 缩放。
- region 适合直线写链；用量检查对 `if` / `case` 分支取 join，任何不消费令牌的路径都会把它判成
  「用了两次」。

**逃逸：封印**。`withRegion` 的 body 对 `s` 全称量化，elaborator 按刚性类型变量检查，所以返回
类型不能提到 `s`；线性再保证恰好消费一次。两者合起来让释放点确定。这是 ST 风格的生成性参数，
用现有的依赖 Pi + 隐式 binder 实现，`s` 运行时 0 擦除。回归锁 `vunac/RegionSeal.vuna`。

**两后端表示**：都只新增纯原语（写操作返回同一隐藏句柄，避免 `Eff` thunk 分配）。WASM 用
`$buf { data: (array i8), len, cap }` 复用 `$rt_mbuf*`；Native 用 `[data][len][cap]` leaf，
`data` 是 `mmap` 匿名页，增长 = mmap 新块 + 复制 + munmap 旧块。Native 的 `finish` 复制后立即
`munmap`，`release` 直接 `munmap`，`clear` 只把 `len` 置 0；区域大小因此不进 GC 的
`live` / `mapped` / 回收次数。WASM 的 payload 仍由 GC 回收。

## 相关阅读

- 容器原语与 List 桥接：[primitives.md](primitives.md)
- 类型类与 `deriving`：[records.md](records.md)
- `MutOp`、值句柄与宿主效应：[effects.md](effects.md)
- 线性令牌、擦除与用量：[types.md](types.md)
- 后端与 GC 读数：[../backends/index.md](../backends/index.md)

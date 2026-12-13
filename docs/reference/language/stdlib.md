# 标准库（vuna-base）

本页是 `vuna-base`（模块 `Base.*`，模块根 `packages/shared/base/lib/`）的模块清单与使用规则：门面、
自动导入、度量用 `Nat` 的边界、内建与库的分工、容器复杂度契约。容器选型与每个成员的表示 /
复杂度见 [data.md](data.md)；效应语义见 [effects.md](effects.md)；原语语义见
[primitives.md](primitives.md)。

标准库是独立成员包。编译器是它的第一个用户：`packages/shared/compiler-base/lib/Vunac/Base/Check.vuna`
只是门面（整模块重导出 `Base.Data.Tuple.Ops` / `Base.Data.Bool` / `Base.Data.List` /
`Base.Data.Maybe` / `Base.Data.Result` / `Base.Data.String` + 保留编译器的 `Pos` / `Span`、
模块路径与诊断工具），编译器不再私自重复定义 `Maybe` / `List` 等类型。包名 `vuna-base` 与模块
命名空间 `Base.*` 是两回事。

语言内建层是独立的 `Core`（包 `core`，源码 `packages/shared/core/lib/Core.vuna`）。构建期由
`vunac builtin-artifact` 一次精化生成两份产物（都是构建输出，不入库；Nix 派生
`vuna-core-state` / devShell / rotation 生成，`checks.vuna-builtin-artifact` 校验生成器的
可重复性与载荷卫生）：

- `packages/compiler/vunac-driver/lib/Vunac/Builtin/CoreState.vuna`：完整**精化产物**
  （`ElabUnit` 的规范编码 + docstring），Loader 以已精化依赖模块的身份预置 `Core`
  （没有 parse / resolve / elab）；
- `packages/tools/toolkit-core/lib/Vuna/Toolkit/CoreSurface.vuna`：工具侧**表面投影**
  （导出表 + fixity），给 `FixityCache` 做 per-file fixity 解析与模块图校验用；
  类型 / 类 / 实例 / 定义体仍只来自完整 `CoreState`。

工作树里的生成物由 devShell / pre-commit / `vuna-run-tests` 自动补齐；裸 checkout 手动跑
自检时可用 `nix run .#vuna-builtin-artifact -- --pkg packages/shared/core --out
packages/compiler/vunac-driver/lib/Vunac/Builtin/CoreState.vuna --surface-out
packages/tools/toolkit-core/lib/Vuna/Toolkit/CoreSurface.vuna` 生成。`vuna-base` 声明 `core`
依赖，`Base.Data.Bool` / `Base.Data.List` / `Base.Data.Nat` 等模块从 `Core` 重导出类型与核心 class。

## 模块

| 模块 | 内容 |
| --- | --- |
| `Base.Data.Function` | 函数组合子：`id` / `const` / `flip` / `compose`；`$`（`infixr 0`）与 `\|>`（`infixl 1`）的定义与 fixity 都在 `Core` |
| `Base.Data.Tuple` / `.Tuple.Ops` / `Base.Data.Bool` / `.List` / `.Maybe` / `.Result` | 代数数据类型与常用 helper（`Bool` / `List` 的声明在 `Core`，其余类型在这里）；`List` 另有 `firstJust`（首个 `Just`）与 `firstSuccess`（顺序尝试动作，命中即停）；`Result` / `Maybe` / `List` 带 `Functor` / `Applicative` / `Monad` 实例；容器带约束 `Show`，代数容器另带 `Eq`（List / Maybe / 元组还有 `Ord`） |
| `Base.Class.Field` / `Base.Class.Record` | `FieldLabel` 类型级字段标签 + `HasField` class（声明在 `Core`）：nominal record 的泛型读访问；实例由编译器按 record 字段自动生成（仅导入 `Base.Class.Record` 的模块）。见 [records.md](records.md) |
| `Base.Data.String` | split / join / lines / unlines / trim / contains / startsWith / endsWith / repeat / substring；`byteLength : String -> Nat`；十进制解析 `parseNat` / `parseInt` / `parseIntOr`（只接受 `[+-]?[0-9]+`，溢出 `Nothing`） |
| `Base.Data.Sort` | 稳定排序 `mergeSort` / `sortBy`：已有序输入直接返回，长度 ≤16 走插入排序，其余混合归并（O(n log n)，归并步尾递归） |
| `Base.Container.HashMap` | 键与值都泛型的持久 HAMT 哈希映射（32 叉、bitmap + 紧凑子节点，深度 ≤13）；键需 `Eq` + `Hashable`；空表写 `fromList []` |
| `Base.Container.HashSet` | 键泛型的集合（内部 `HashMap a Bool`） |
| `Base.Container.TreeMap` | 键与值都泛型的有序持久映射（AVL，键需 `Ord`） |
| `Base.Container.TreeSet` | 键泛型的有序持久集合（内部 `TreeMap a Unit`） |
| `Base.Container.Queue` | 持久 FIFO 队列（双列表；`push` / `pop` O(1) 摊还） |
| `Base.Container.PriorityQueue` | 键泛型的优先队列（左偏堆，min-heap；元素需 `Ord`） |
| `Base.Data.Unit` | 单元素类型 `Unit(..)`（`MkUnit`）声明在 `Core`；本模块补 `Eq` / `Ord` / `Semigroup` / `Monoid` / `Hashable` 实例（`Show Unit` 在 `Core`） |
| `Base.Class.Hashable` | `hash : a -> Int`（62-bit 非负）、`hashStr`（String 64-bit 多项式 + 62-bit avalanche）、`hashCombine`；`String` / `Int` / `Bool` / `Nat` / `Unit` / `List` / `Maybe` / 元组 / `Result` / `Ordering` 实例，用户类型可 `deriving (Hashable)` |
| `Base.Class.Enumerate` | 有限类型枚举 class：`allValues : List a`；`deriving (Enumerate)` 只接受无类型参数、全部构造子无字段的 data，顺序 = 声明顺序 |
| `Base.Data.Bits` | 位运算命名库 + 32-bit 固定宽度包装：`band` / `bor` / `bxor` / `bnot` / `shl` / `shr`（64-bit 语义，移位越界 = 0）+ `mask8` / `mask32` / `shl32` / `shr32` / `add32` / `rotr32` / `rol32` |
| `Base.Data.Sha1` | SHA-1（RFC 3174）：`sha1` 给 40 字符小写十六进制摘要，`sha1Raw` 给 20 字节；输入按 UTF-8 字节串处理 |
| `Base.Data.Base64` | Base64（RFC 4648 标准字母表、带 padding）：`base64Encode` / `base64EncodeString` / `base64Decode`；解码严格，失败是 `Nothing` |
| `Base.Container.Array` | 不可变数组（内建类型构造子 `Array`）：`fromList` / `toList` / `length` / `get` / `set` / `insertAt` / `removeAt` / `make` / `map` / `init` / `fromDynArray`，长度与下标是 `Nat`；`set` / `insertAt` / `removeAt` 返回新数组 |
| `Base.Container.ArrayCore` | `Array` 的核心面（构造 / 下标 / 折叠 / `Eq` / `Show`）；`HashMap` 只依赖这一层，避免与 `MutDynArray` 形成模块环 |
| `Base.Effect.Cursor` | 有界消费的**持久游标**（`Cursor r a` = 初始状态 + 一步函数 `s -> Eff r (Maybe a, s)`，状态类型对调用方隐藏）：`next` 返回「前进后的游标」，`mapC` / `ofList` / `takeC` / `foldC` 都返回剩余游标；状态是纯数据，只有带 `Int` 上界的消费者 |
| `Base.Thread` | 多线程：`spawn` / `join` / `detach` / `yieldNow` / `currentId` / `parallelism`，`Mutex`（`newMutex` / `lockMutex` / `tryLockMutex` / `unlockMutex` / `withMutex`），`Condvar`，`Atomic`；线程体是 `Eff [] a`，见 [primitives.md](primitives.md) |
| `Base.Thread.Par` | 结构化并行：纯函数 `parMap` / `parMapWith` / `parFoldMap`；effectful `parMapEff` / `parMapEffWith`；连续分块、结果保序、并行度收敛到 `1..min 32 parallelism n`；wasm 上顺序退化 |
| `Base.Effect.Pure.State` / `.Reader` / `.Error` | 库级效应 monad：纯函数表示 + `Functor` / `Applicative` / `Monad` 实例；`State` 是 `s -> (a, s)`、`Reader` 是 `e -> a`、`Error` 是泛型 `Ok`/`Err` 和；handler 是 `runState` / `evalState` / `execState`、`runReader` / `askPure` / `localPure`、`foldError` / `throwError` / `catchError`。通用运行时效应见 [effects.md](effects.md) |
| `Base.Data.Nat` | `Nat`（`Zero` / `Succ`）声明在 `Core`；运行时是 OCaml `int`。`plus` / `minus` / `mult` / `toInt` / `fromIntClamp` / `fromIntMaybe` / `pred` / `isZero` + `Num` + `Eq` / `Ord` / `Show` / `Hashable` / `Semigroup` / `Monoid` / `Convert Nat Int` / `ConvertMaybe Int Nat` 实例 |
| `Base.Data.Fin` | 长度索引位置：`Fin n`（声明在 `Core`）恰有 n 个值（`FZero` / `FSucc`），`n` 是 Rig0、运行时擦除；运行时和 `Nat` 一样是 OCaml `int`；`finToNat` / `finWeaken` / `finLast` / `finFromNat` / `finFromInt` + `Convert (Fin n) Nat` / `Convert (Fin n) Int` 实例 |
| `Base.Class.Num` | `Num` class 与 fixity 在 `Core`；`Int` / `Float` 实例在 `Core`，`Nat` 实例在 `Base.Data.Nat`；实例体由精化器特化回内建原语。见 [operators.md](operators.md) |
| `Base.Data.Vec` | `Vec(..)`（声明在 `Core`；构造子 `Nil` / `(::)`，运行时是元素数组）与 `substTemplate` / `vhead` / `vlen` / `vtail` / `get`（`Fin n` 全安全索引，O(1)）/ `getMaybe`（`Nat` 下标，越界 `Nothing`）/ `tabulate` |
| `Base.Data.Stream` | 拉式流（`Stream a` 包 `Unit -> StreamStep a`，`SEnd` / `SOne` / `SSkip`）：`uncons` / `empty` / `cons` / `singleton` / `fromList` / `map` / `filter` / `take` / `toList` / `foldl`；无 memo；构造不出无限流 |
| `Base.Class.Monad` / `.Applicative` / `.Functor` | 三个 class 声明在 `Core`（`(>>=)`、`pure` / `ap` / `liftA2`、`fmap`）；`Base.Class` / `Base` 门面可见；`Maybe` / `List` / `Result` / `State` / `Reader` / `Error` / `Eff` 实例 |
| `Base.Class.Monoid` | `Semigroup`（`mappend`）与 `Monoid`（`mempty`）（无父类，泛型代码同时约束两者）；`List` / `String` / `Maybe` / `Nat` / `Unit` 实例 |
| `Base.Class.Foldable` | `Foldable`（方法 `fold`）+ 顶层 `foldMap`；`List` / `Maybe` / `Result` 实例 |
| `Base.Class.Traversable` | `Traversable t f`（容器 + Applicative）与方法 `mapM`；`List` / `Maybe` / `Result` 实例 |
| `Base.Class.Show` | `Show` class 与内置类型的 `Show` 实例在 `Core`（经门面可见）；`DebugShow`（blanket `instance Show a => DebugShow a`）在本模块声明 |
| `Base.Class.Template` | 模板插值的转换 class 在 `Core`：`Interp a` + blanket `Show a => Interp a` + 具体 `Interp String`；本模块提供该路径。降级规则见 [syntax.md](syntax.md) |
| `Base.Class.Eq` | `Eq` class（`(==)` / `(/=)`）在 `Core`；`Bool` 实例在本模块（Bool 是 `Eq` 返回类型，实例随 class） |
| `Base.Class.Ord` | `Ord` class 与 `Ordering(..)`（`LT` / `EQ` / `GT`）在 `Core`；`Bool` 与 `Ordering` 的 Eq/Ord 实例、`compare` / `min` / `max` / `clamp`（三参夹取 `lo hi x`）在本模块 |
| `Base.Data.Int` | `Int` 的 `Hashable` 实例宿主 + helper（`Int` 是 primitive；`Eq` / `Ord` / `Show` / `Num` / `Neg` 实例在 `Core`） |
| `Base.Data.Float` | `Float` primitive 类型模块（随 `Base` 门面可见）：`FromFloat` class（声明在 `Core`）+ `abs` / `sqrt` / `intToFloat` / `floatToIntTrunc` / `floatToIntSat` / `floatToIntMaybe` / `floatToNat` / `floatToNatMaybe` / `trunc` / `floor` / `ceil` / `round` / `floorToInt` / `ceilToInt` / `roundToInt` / `isNaN` / `isInfinite` / `isFinite` + `Show` 实例（`Eq` / `Ord` / `Num` / `Neg` 在 `Core`）。见 [data.md](data.md) |
| `Base.Class.FromString` / `.FromInt` | 字面量转换 class（`fromString` / `fromInt`）与 `String` / `Int` 恒等实例；class 与恒等实例声明在 `Core`；`deriving (FromString)` / `(FromInt)` 为单字段包装类型自动派生 |
| `Base.Class.Convert` | 显式转换 class：`Convert a b`（`convert`，全函数无损）与 `ConvertMaybe a b`（`convertMaybe`，可失败）；只有显式调用，无 `deriving` / 隐式插入 / 恒等实例，不随 `Base` 门面导出。见 [data.md](data.md) |
| `Base.Data.Bool` | 从 `Core` 重导出 `Bool` 与逻辑 helper；补 `Hashable` 实例。`Show Bool` 在 `Core`；`Eq` / `Ord` 实例因 Bool 是方法返回类型留在 `Base.Class.Eq` / `.Ord` |
| `Base.Log` | 文本日志库层：`logOn` / `logAt` / `logError` / `logWarn` / `logInfo` / `logDebug` / `logTrace`；`dbgShow : DebugShow a => a -> a`（经 `log! "debug"` 打印后返回原值）；热路径用内置宏 `log!`（关闭时实参不求值） |
| `Base.Effect.Core` | 通用运行时效应的库级核心：行 `Row` / `EffLabel` / `Member` / `rowRem`、动作 `Eff` 与三个实例在 `Core`（本模块重导出 `runPure` / `runEff`）；本模块提供 `sendCore` / `handleCore` / `handleCoreLin`、`performCoreLabel` / `handleWithLabel` / `handleWithAtLabel` + `EffSig` / `sigFn` / `sigOf` / `resIdx`、`bracket` / `finally`、`joinEff` / `raise` / `weakenRow` |
| `Base.Effect.Reader` / `.State` | 标签 `ReaderOp s` / `StateOp s`：`ask` / `handleReader` / `handleReaderLin` / `local`；`get` / `put` / `handleState`（answer `s -> (a, s)` 线程状态） |
| `Base.Effect.MutOp` | 内部可变状态标记 `MutOp`（空 data，无操作 / 无 handler）；`with*` 在作用域结束时关闭它。见 [effects.md](effects.md) |
| `Base.Container.MutRef` / `.MutArray` / `.MutVec` / `.MutDynArray` / `.MutBuffer` | 值句柄可变容器：`new` / 读写 / `size` 等 + `with*` / `with*Pure`；句柄可以逃逸，读写要求 `Member MutOp r`；越界 trap，`toArray` / `toVec` / `toString` 是复制快照。`Scoped*` 变体是纯线性句柄，由 `Scope` 封印生命周期 |
| `Base.Container.Scope` | 作用域令牌 `Scope s`（类型级 phantom、运行时 0 擦除）+ `withScope` + 线性读结果 `ScopedRead`；`s` 全称量化，返回类型不能提到 `s`；同一作用域可铸造多个 `Scoped*` 句柄。见 [data.md](data.md)「作用域句柄」 |
| `Base.Container.Region` | 作用域字节 region（`Region s`，`s` 是类型级 phantom、逃逸在类型层被拒）：`withRegion` 交出线性令牌，`appendByte` / `appendString` / `snapshot` / `clear` / `finish` / `release` 消费令牌；payload 只含字节、GC 不扫描。见 [data.md](data.md) |
| `Base.Effect.Fs` / `.Console` / `.Clock` / `.Env` / `.Stdin` / `.Tty` / `.Process` | 宿主效应标签与 handler（每族一个实例）；entry 预装的 `runXHost`、worker 用的 `runXEff` / `runXResult`、失败收口。逐条语义与失败分类见 [effects.md](effects.md) |
| `Base.Effect.Error` / `.ScopedError` | 一阶 Error 效应 + 作用域 `catch`；高阶 / 作用域 Error（`Try` 携带 `Eff` 子计算，`handleExn` / `runExn` / `catchExn` / `bracketExn`） |
| `Base.Data` | 数据门面：扁平重导出元组 / `TupleOps` / `Bool` / `List` / `Maybe` / `Result` / `String` / `Unit` / `Fin` / `Vec` / `Nat` / `Int` / `Float` / `Bits` / `Sort` / `Log`；也可写路径（`import Base.Data.List as List`） |
| `Base.Class` | class 门面：扁平重导出 `Eq` / `Ord` / `Show` / `Interp` / `Hashable` / `Monoid` / `Foldable` / `Traversable` / `Monad`（含 `Applicative` / `Functor`）/ `Record`（含 `FieldLabel` / `HasField`）/ `Num` / `Neg` / `FromInt` / `FromString` / `Convert`（含 `ConvertMaybe`） |
| `Base.Container` | 容器门面（只提供路径）：`HashMap` / `HashSet` / `TreeMap` / `TreeSet` / `Queue` / `PriorityQueue` / `Array` / `Region` / `Sort`，用路径区分 `insert` / `fromList` / `toList` / `size` 等同名操作 |
| `Base.Effect` | 效应门面（只提供路径）：`Core` / `CoreApi`（类型面）/ `State` / `Reader` / `Error` / `ScopedError` / `Ref` / `Fs` / `Console` / `Clock` / `Env` / `Stdin` / `Net` / `Process`，以及 `Pure` 子树 |
| `Base.Effect.Pure` | 纯效应表示门面（只提供路径，无运行时 handler） |
| `Core` | 语言内建层（`packages/shared/core/lib/Core.vuna`，包 `core`）：`Int` / `String` / `Float` / `Array` / `LinFun`（`axiom` 声明类型身份）与 `Bool` / `Nat` / `List` / `Fin` / `Unit` / `Vec` / `Ordering` / `EffLabel` / `Row` / `Member` / `Eff` / `HostOp` / `FieldLabel`，`Eq` / `Ord` / `Num` / `Neg` / `Show` / `Functor` / `Applicative` / `Monad` / `Interp` / `FromString` / `FromInt` / `FromFloat` / `HasField`，内置类型的 `Show` / `Eq` / `Ord` / `Num` / `Neg` 实例、`Monad (Eff r)`、`Interp` blanket、核心算子 fixity（含 `++` / `$` / `|>`）、`$` / `|>` 定义与 `Eff` 接口。对每个模块自动可见 |
| `Base` | 包门面：整模块重导出核心模块（`Core` + `Base.Data.*` / `Base.Class.*` 等；核心类型含 `Vec` / `Fin`，不含哈希容器）；不自动注入，需要时显式 `import Base` |

推荐入口层：每个模块自动可见 `Core`（语言必需的类型、class、运算符）；标准库需要显式
`import Base`（或具体 `Base.*`）。数据用 `Base.Data.X`、class 用 `Base.Class.X`、容器用
`Base.Container.X`、效应用 `Base.Effect.X`，统一写 `import <门面>.<路径> as <别名>`。别名
import 同时绑定限定名与非限定名。

`packages/shared/base/vuna.toml` 的 `[export]` 列出**全部** `Base.*` 模块：标准库没有「跨包不可见」
的叶子，`import Base.Effect.Fs` / `Base.Container.HashMap` 等跨包都合法。门面是推荐入口（它们
做扁平重导出），leaf 只在需要具体实现 / 类型时 import。新增 leaf 必须同时加进 `[export]`，
否则依赖方会报 `LD_ModuleNotExported`。`[export]` 名单与 `packages/shared/base/lib/**` 的模块头一一
对应；各门面内部的模块清单以门面模块头为真源。

抽象类型（`HashMap`、`HashSet`、`TreeMap`、`TreeSet`、`Queue`、`PriorityQueue`）的构造器保持
私有。`Sort` / `HashMap` / `HashSet` / `TreeMap` / `TreeSet` / `Queue` / `PriorityQueue` 都**不在**
`Base` 门面里；就容器而言 `Base` 门面只重导出 `Base.Data.Sort`——其余容器在 `insert` /
`fromList` / `toList` / `size` 上同名，同时重导出会让这些名字在使用点产生歧义。用哈希容器时
显式 `import Base.Container.HashMap as HashMap`；同文件使用多个容器时写完整限定名。

## 度量与 Nat

- **公开度量用 Nat**：`List.length`、`Array.length/get/set/make`、
  `String.byteLength/substring/repeat`、`Base.Effect.Fs.fsFileSize`、各容器的 `size`、
  `Vec.vlen`。
- **Nat 归一化只留在 Eff handler 的 result 族**：`Base.Effect.Console` 的 `Print` 与
  `Base.Effect.Fs` 的 `WriteFile` / `FileSize` 结果是 `Nat`（handler 在边界用 `natFromInt`
  转）；直接调用隐藏原语 `@vuna@prim_eff_print` / `@vuna@host@tryWriteFile` /
  `@vuna@host@fileSize` 得到 `Eff [] Int`；`@vuna@prim_eff_eprint` /
  `@vuna@host@tryWriteFileAtomic` 与内部状态码仍 `Int`。
- **低层原语仍是 Int**：`strLength` / `arrayLength` / `prim_*Length` 等保持 Int 签名；Base 在
  边界用 `natFromInt` / `natToInt` 转换（运行时恒等或单分支）。这样避免了改 intrinsic 签名的
  自举死锁。
- **有符号 / 算法内部量保留 Int**：源码位置 / span、行 / 列、fuel / 终止性度量、de Bruijn
  level、meta id、哈希、退出码 / 状态、时间、`-1` 哨兵、`List.take/drop/range` 的计数参数。
- `String.byteLength` 而非 `String.length`：`Base` 门面重导出 `Base.Data.List`；`length` 在
  **无实参 / 推断位置**仍会歧义，显式实参已知时应用头可按实参类型消歧。
- `Nat` 可隐式提升为 `Int`（`natToInt`）；反向必须显式 `fromIntClamp` / `fromIntMaybe`。

## 自动导入（Core / Base）

自动导入由**包上下文**决定（最近的 `vuna.toml` + 它的依赖闭包；无 manifest 的文件是 base-only
上下文），入口实现在 `Loader.Load.implicitImports`：

- **`Core` 恒可见**：每个模块（含入口 `app/Main.vuna`）自动获得 `Core`；显式 `import Core` 不再
  重复注入，`Core` 自身不注入。`Bool` / `Nat` / `List` / `Fin` / `Unit` / `Vec` / `Ordering`、
  `Eq` / `Ord` / `Num` / `Show` 等 class 与内置类型的核心实例、以及 `==` / `<` / `+` / `*` /
  `::` / `>>=` / `>>` 等 fixity 因此开箱可用。
- **`Base` 必须显式 import**：没有自动注入。`Maybe` / `Result` / `String` helper、`++` / `$` /
  `|>` 的 fixity 与其余库 helper 都要 `import Base`（或具体 `Base.*`）后才可见。
- **ad-hoc 单文件**：无 manifest 的文件是 base-only 上下文，自动获得 `Core`，并注入 `Base`（显式
  import 仍可用）。诊断在缺少显式 import 时仍会提示加对应 import。
- **没有开关**：`Core` 对所有模块恒注入且不能关闭；manifest 没有自动导入字段。
- **没有 base 依赖**的包只有 `Core`：`Maybe` / `Result`、`Base.Data.List` 的 helper、以及
  `++` / `$` / `|>` 的 fixity 都不在作用域。

## 内建与库的边界

权威语义（宽度、编码、转义、错误行为、核心求值边界）见 [primitives.md](primitives.md)；这里
只划「编译器提供什么、库提供什么」。

- **`Int` / `String` 是语言 primitive 类型**：没有 `data` 声明，字面量、`str*` 与**数值语义**
  由编译器提供（唯一真源 `Vunac.Base.Intrinsics`）；`+ - * /` 的**方法面**在 `Core` 的 `Num`
  class，Int / Nat / Float 实例由精化器特化回内建原语。`data Int` / `data String` 是重定义
  错误。
- **`Bool` 声明在 `Core`**：`Base.Data.Bool` 重导出 `Bool` / `True` / `False` / 逻辑 helper 并
  补 `Hashable` 等实例；`True` / `False` 精化为 `TBool`，codegen 表示是 OCaml `bool`，不生成
  变体。`if` / `case` / `main : Bool` 按 canonical 符号判定。用户写同名 `data Bool` 是普通
  data。
- **`List` 是 `Core` 的普通 `data` 声明**：`Base.Data.List` 重导出 `List` 并补 append / map /
  fold 等操作与实例。返回或接收 `List` 的 10 个原语经 List 桥接 helper 落地，桥接只为 canonical
  List 族生成；包内没有该族时 codegen 报 `CG_ListBridgeRequired`。
- **`Eff` 是唯一动作类型**：`Core` 的装箱 data（行擦除索引），运行时是一次性续延 + handler
  路由；入口 `main : Eff r a`，执行 `runPure`。细节见 [effects.md](effects.md)。
- **`Show` / `Eq` / `Ord` / `Hashable` 在库（声明与实例分离）**：`Core` 承载
  `Show` / `Eq` / `Ord` / `Num` / `Neg` 的 class 声明与内置类型的核心实例；`Base.Class.Hashable`
  承载哈希 class。其余实例按**落点规则**分布（见 [operators.md](operators.md)）。编译器只保留
  **机制**：`deriving` 的展开、`(==)` / `(<)` 等的 Int / String 运行时特化、`if` / 字面量等
  语法。
- **相等证据驱动**：`(==)`（含运算符写法）只有 Int / String 内建特化或 `Eq` 证据；无实例与
  函数相等在 check 期报错；参数化类型的 `deriving` 展开成约束实例（`instance Eq a => Eq (F a)`）。
  字符串展示只有一个实现 `strShow`——`Core` 的 `String` 实例是 `show s = strShow s`；
  `Show Bool` 用 `if` 输出 `True` / `False`；`Eq Bool` / `Ord Bool` 用模式匹配穷尽。
- **效果单表**：宿主层是隐藏的 `@vuna@prim_eff_*` / `@vuna@host@*`（`Eff []`，外加可见的
  `effTimeUs`），只有第一方包可引用，只由 base handler 与编译器 / 工具链内部使用；用户面只有
  `Base.Effect.Core.*` 标签 + handler，没有别名模块。`prim_*`（纯原语）对任何包可见。Int/Nat
  归一化只在 handler 的 result 族。
- **split 输出**（`compile` / `pack` 目录）的编译单元是 `Vuna_runtime` + `Vuna_deflocs`（程序
  定义位置表）+ 各源码模块 + `Main`。

## 容器复杂度契约

族谱与选型规则见 [data.md](data.md)。

| 容器 | 操作 | 复杂度 | 说明 |
| --- | --- | --- | --- |
| `List` | 头插 / 模式匹配 / `foldl` | O(1) | 尾部访问与 `length` 是 O(n) |
| `Array` | `get` / `length` | O(1) | `set` 是 copy-on-write，O(n) |
| `HashMap` | `lookup` / `insert` / `remove` | O(1) 期望 | 32 叉 HAMT（深度 ≤13）；路径复制 |
| `HashMap` | `size` | O(1) | 计数字段（`insert` 即去重） |
| `HashMap` | `toList` | O(n) | fragment 序展开，不保证插入序 |
| `HashSet` | 同 `HashMap` | — | 内部 `HashMap a Bool` |
| `TreeMap` | `lookup` / `insert` / `remove` | O(log n) | AVL；`size` / `height` O(1) |
| `TreeMap` | `toAscList` / `toDescList` | O(n) | 中序 / 逆中序 |
| `TreeMap` | `range lo hi` | O(log n + k) | 越界子树整棵剪掉（k = 命中条目数） |
| `TreeSet` | 同 `TreeMap` | — | 内部 `TreeMap a Unit` |
| `Queue` | `push` / `pushAll` / `pop` | O(1) 摊还 | 双列表；`pushAll` O(列表长度) |
| `Queue` | `peek` | `front` 非空时 O(1) | `front` 为空时反转 `back` 取头，O(n) 且不缓存结果 |
| `PriorityQueue` | `push` / `pop` | O(log n) | 左偏堆（min-heap）；`peek` / `size` O(1) |
| `Sort` | `sortBy` / `mergeSort` | O(n log n) 最坏 | 已有序输入 O(n) 且零分配；长度 ≤16 走插入排序 |

每个容器的尺寸度量由 `metric` 声明给出：`TreeMap = field treeMapCount`、
`Queue = sum queueFront queueBack`、`PriorityQueue = field priorityQueueCount`、
`HashMap = size`；`TreeSet` / `HashSet` 继承内层容器的度量。`String` / `Array` / `Vec`
是 Core 原语，由分析器按字节长度 / 元素个数 / 类型索引 `n` 原生建模，不写 `metric` 声明。

`checks.vuna-cost-table` 锁住三类事实：声明键（类型 / 字段 / `size`）可解析、base 导出
类型全覆盖（未建模的类型在 `checks/data/vuna-cost-unmodeled.tsv` 带 reason）、每条带探针的
度量在 N/2N/4N 上实测不低估；运行期增长率的基线在 `bench/`。

## 已知边界

- `HashMap k v` / `HashSet a` 是持久 HAMT 哈希容器：键需 `Eq` + `Hashable`；`insert` 即去重
  （同键命中就替换）、有 `remove`、`size` 由计数字段 O(1) 读；`toList` 按 fragment 序展开
  （不保证插入序）；分支是 32-bit bitmap + 紧凑 `Array`，同哈希的不同键进桶内链表；小表
  （≤16 条）走扁平桶，删到 ≤8 条收回；深度由 64-bit 哈希决定，最多 13 层。
- **只有 `HashMap` 没有导出 `empty`**：空表统一写 `fromList []`；`HashSet.empty` 仍在。
- **`fromList` 与 `insertAll` 的冲突语义不同**：`fromList` 列表**前面**的条目优先，`insertAll`
  **后面**的条目覆盖前面的。两者都是既定 API 语义，不要混用。
- 哈希容器的键由 `Eq` + `Hashable` 约束覆盖（没有 String / Int 专用容器）。有序需求用
  `TreeMap` / `TreeSet`（AVL，`Ord` 键）；只排一次序用 `Base.Data.Sort`。二者都不提供批量
  union / 区间删除；`PriorityQueue` 同优先级元素的出队顺序确定但**不是插入序**。
- **容器与可变数据**：不可变 `Base.Container.Array`；局部可变是 `Eff []` 内的
  `Base.Container.Mut*` 值句柄；`Array.get` 越界是宿主 `Invalid_argument`；`Array.set` 返回
  新数组。没有 region / ST 式可逃逸令牌（`Region` 是线性令牌，见 [data.md](data.md)）。
- **库级效应**：`Base.Effect.Pure.State` / `Reader` / `Error` 是带实例的纯函数 monad（不进入
  `Base` 门面，显式 import）；效应标签在库层，宿主 handler 内部直调隐藏原语。
- 抽象类型（`HashMap`、`HashSet` 等）跨包不可构造、不可模式匹配，只能经 API 使用。
- **`Applicative` 有 `pure` / `ap` / `liftA2` 三个方法**（无 default method，实例全部显式
  实现）；`liftA2` 也可以写成从 `ap` 派生的顶层函数（见 [records.md](records.md)）。
- `Array` 的 `Show` / `Eq` 实例在 `Base.Container.Array`（`Array` 是内建类型构造子、没有定义
  模块；孤儿规则对 `Array` 放宽）。实例体经 `toList` 复用 `List`。

## 相关阅读

- 容器选型、`Float`、转换与 `Region`：[data.md](data.md)
- 记录 / class / `do`：[records.md](records.md)
- 效应与 handler：[effects.md](effects.md)
- 原语语义：[primitives.md](primitives.md)
- 包机制与命令：[../tooling/index.md](../tooling/index.md)
- 自举与 seed 闭包：[../compiler/bootstrap.md](../compiler/bootstrap.md)
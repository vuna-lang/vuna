# 标准库（vuna-base）

标准库是独立成员包 `vuna-base`（模块 `Base.*`，模块根 `packages/base/lib/`）。编译器是它的第一个
用户：`packages/compiler-base/lib/Vuna/Compiler/Base/Check.vuna` 只是门面（整模块重导出 `Base.Data.Tuple.Ops` /
`Base.Data.Bool` / `Base.Data.List` / `Base.Data.Maybe` / `Base.Data.Result` / `Base.Data.String` + 保留编译器的
`Pos` / `Span`、模块路径与诊断工具），编译器不再私自重复定义 `Maybe` / `List` 等类型。
包名 `vuna-base` 与模块命名空间 `Base.*` 是两回事（包名 ≠ 模块名）。

语言内建层是独立的 `Vuna.Core`（包 `vuna-core`，源码 `packages/core/lib/Vuna/Core.vuna`）。
构建期由 `nix/tools/gen-core-source.sh` 从该文件生成编译器内嵌的
`packages/compiler/lib/Vuna/Compiler/CoreSource.vuna`（生成物，不入库），Loader 通过
`Builtin.builtinModuleSources` 注入 `("Vuna.Core", coreSource)`——即使包依赖里带
`vuna-core`，`Vuna.Core` 仍以编译器内嵌源码为准。`vuna-base` 声明 `vuna-core` 依赖，
`Base.Data.Bool` / `Base.Data.List` / `Base.Data.Nat` 等模块从 `Vuna.Core` 重导出类型与
核心 class。

| 模块 | 内容 |
| --- | --- |
| `Base.Data.Function` | 函数组合子与低优先级应用：`id` / `const` / `flip` / `compose` / `($)` / `(|>)`；`$`（`infixr 0`）与 `|>`（`infixl 1`）的 fixity 声明在 `Base.Internal.Operator`，随 `Base` 门面可见 |
| `Base.Data.Tuple` / `Base.Data.Tuple.Ops` / `Base.Data.Bool` / `Base.Data.List` / `Base.Data.Maybe` / `Base.Data.Result` | 代数数据类型与常用 helper（`Bool` / `List` 的声明在 `Vuna.Core`，其余类型在这里；本组模块补 append/reverse/map/filter/foldl/foldr/traverse/step/...）；`List` 另有候选选择组合子 `firstJust`（首个 `Just`）与 `firstSuccess`（顺序尝试动作，命中即停）；`Result` / `Maybe` / `List` 带 `Functor`/`Applicative`/`Monad` 实例（`do` 可用）；容器带约束 `Show`，代数容器另带 `Eq`（List/Maybe/元组 还有 `Ord`），容器 `Show` 的插值经 blanket `Interp` 复用 |
| `Base.Class.Field` / `Base.Class.Record` | `FieldLabel` 类型级字段标签（`FieldLabel "id"`）+ `HasField` class（声明在 `Vuna.Core`）：nominal record 的泛型读访问；`Base.Class.Record` 提供 Record/Field 路径；实例由编译器按 record 字段自动生成（仅导入 Base.Class.Record 的模块）。见 [records-classes.md](records-classes.md)「HasField」 |
| `Base.Data.String` | split/join/lines/unlines/trim/contains/startsWith/endsWith/repeat/substring；`byteLength : String -> Nat`；十进制解析 `parseNat` / `parseInt` / `parseIntOr`（只接受 `[+-]?[0-9]+`，溢出 `Nothing`） |
| `Base.Data.Sort` | 稳定排序 `mergeSort` / `sortBy`：已有序输入直接返回，长度 ≤16 走插入排序，其余混合归并（O(n log n)，归并步尾递归） |
| `Base.Container.HashMap` | 键与值都泛型的持久 HAMT 哈希映射（32 叉、bitmap + 紧凑子节点，深度 ≤13；insert/insertAll/remove/lookup/member/fromList/toList/size/ofNames；`insert` 即去重、`size` O(1)；键需 `Eq` + `Hashable`；空表写 `fromList []`）；大表、构造后频繁查找 |
| `Base.Container.HashSet` | 键泛型的集合（内部 `HashMap a Bool`；empty/insert/remove/member/fromList/toList/size；`size` O(1)；键需 `Eq` + `Hashable`） |
| `Base.Container.TreeMap` | 键与值都泛型的有序持久映射（AVL；insert/remove/lookup/member/size/height/toAscList/toDescList/range/fromList；键需 `Ord`；`size` O(1)）；需要有序遍历或区间查询 |
| `Base.Container.TreeSet` | 键泛型的有序持久集合（内部 `TreeMap a Unit`；empty/insert/remove/member/size/toAscList/toDescList/fromList；键需 `Ord`） |
| `Base.Container.Queue` | 持久 FIFO 队列（双列表；push/pushAll/pop/peek/isEmpty/size/fromList/toList；push/pop O(1) 摊还、size O(1)）；worklist / BFS |
| `Base.Container.PriorityQueue` | 键泛型的优先队列（左偏堆，min-heap；push/pop O(log n)、peek/size O(1)、toAscList/fromList；元素需 `Ord`） |
| `Base.Data.Unit` | 单元素类型 `Unit(..)`（`MkUnit`）声明在 `Vuna.Core`；本模块补 `Eq` / `Ord` / `Semigroup` / `Monoid` / `Hashable` 实例（`Show Unit` 在 `Vuna.Core`） |
| `Base.Class.Hashable` | 通用哈希 class：`hash : a -> Int`（满 63-bit）、`hashStr`（String 满位宽多项式 + avalanche）、`hashCombine`（折叠后再 avalanche）；`String`/`Int`/`Bool`/`Nat`/`Unit`/`List`/`Maybe`/元组（`Tuple2`..`Tuple8`）/`Result`/`Ordering` 实例，用户类型可 `deriving (Hashable)` |
| `Base.Class.Enumerate` | 有限类型枚举 class：`allValues : List a`；`deriving (Enumerate)` 只接受无类型参数、全部构造子无字段的 data，顺序 = 声明顺序 |
| `Base.Data.Bits` | 位运算命名库 + 32-bit 固定宽度包装：`band` / `bor` / `bxor` / `bnot` / `shl` / `shr`（63-bit 语义，移位越界 = 0）+ `mask8` / `mask32` / `shl32` / `shr32` / `add32` / `rotr32` / `rol32`；SHA-256 / 编码类算法使用 |
| `Base.Data.Sha1` | SHA-1（RFC 3174）：`sha1` 给 40 字符小写十六进制摘要，`sha1Raw` 给 20 字节；输入按 UTF-8 字节串处理 |
| `Base.Data.Base64` | Base64（RFC 4648 标准字母表、带 padding）：`base64Encode` / `base64EncodeString` / `base64Decode`；解码严格（长度、字母表、padding 位置），失败是 `Nothing` |
| `Base.Container.Array` | 不可变数组（内建类型构造子 `Array`；`fromList` / `toList` / `length` / `get` / `set` / `insertAt` / `removeAt` / `make` / `map` / `init` / `fromDynArray`，长度与下标是 `Nat`；`set` / `insertAt` / `removeAt` 返回新数组；`map` / `init` 经 `MutDynArray` 构建后一次拷贝） |
| `Base.Container.ArrayCore` | `Array` 的核心面（构造 / 下标 / 折叠 / `Eq` / `Show`）；`HashMap` 只依赖这一层，避免与 `MutDynArray` 形成模块环 |
| `Base.Effect.Cursor` | 有界消费的**持久游标**（`Cursor r a` = 初始状态 + 一步函数 `s -> Eff r (Maybe a, s)`，状态类型对调用方隐藏）：`next` 返回「前进后的游标」，`mapC` / `ofList` / `takeC` / `foldC` 都返回剩余游标；状态是纯数据（没有内部可变单元），只有带 `Int` 上界的消费者，库内无无界递归 |
| `Base.Thread` | 多线程：`spawn` / `join` / `detach` / `yieldNow` / `currentId` / `parallelism`，`Mutex`（`newMutex` / `lockMutex` / `tryLockMutex` / `unlockMutex` / `withMutex`），`Condvar`（`newCondvar` / `condWait` / `condSignal` / `condBroadcast`），`Atomic`（`newAtomic` / `atomicLoad` / `atomicStore` / `atomicFetchAdd` / `atomicExchange` / `atomicCompareExchange` / `atomicCas`）；线程体是 `Eff [] a`，见 [primitives.md](primitives.md) §6.2 |
| `Base.Thread.Par` | 结构化并行：纯函数 `parMap` / `parMapWith` / `parFoldMap`；effectful `parMapEff` / `parMapEffWith`（body `a -> Eff r b`，runner `Eff r b -> Eff [] c` 在 worker 内收口）。连续分块、结果保序、并行度收敛到 `1..min 32 parallelism n`；wasm 上顺序退化；见 [primitives.md](primitives.md) §6.2 |
| `Base.Effect.Pure.State` / `Base.Effect.Pure.Reader` / `Base.Effect.Pure.Error` | 库级效应 monad：纯函数表示 + `Functor`/`Applicative`/`Monad` 实例（`do` 可用）；`State` 是 `s -> (a, s)`、`Reader` 是 `e -> a`、`Error` 是泛型 `Ok`/`Err` 和；handler 是 `runState` / `evalState` / `execState`、`runReader` / `askPure` / `localPure`、`foldError` / `throwError` / `catchError`。通用运行时效应见 `Base.Effect.Core`（[effects.md](effects.md) §8） |
| `Base.Data.Nat` | 非负整数类型（`Zero` / `Succ`）声明在 `Vuna.Core`；运行时是 OCaml `int`。`plus` / `minus` / `mult` / `toInt` / `fromIntClamp` / `fromIntMaybe` / `pred` / `isZero` + `Num`（除法用 `/`）+ `Eq` / `Ord` / `Show` / `Hashable` / `Semigroup` / `Monoid` / `Convert Nat Int` / `ConvertMaybe Int Nat` 实例（`Show Nat` 在 `Vuna.Core`，其余在本模块） |
| `Base.Data.Fin` | 长度索引位置：`Fin n`（声明在 `Vuna.Core`）恰有 n 个值（`FZero` / `FSucc`），`n` 是 Rig0、运行时擦除；运行时和 `Nat` 一样是 OCaml `int`（不生成变体，下标读取 O(1)）；`finToNat` / `finWeaken` / `finLast` / `finFromNat` / `finFromInt`（带界转换，越界与负数 `Nothing`）+ `Convert (Fin n) Nat` / `Convert (Fin n) Int` 实例 |
| `Base.Class.Num` | 数值算术 class 与 fixity 声明在 `Vuna.Core`（`(+)` / `(-)` / `(*)` / `(/)`；经 `Base.Class` / `Base` 门面可见）。`Int` / `Float` 实例在 `Vuna.Core`，`Nat` 实例在 `Base.Data.Nat`；实例体由精化器特化回内建原语。用户类型实现 `Num`（配 `FromInt`）即可重载四则（见 [operators.md](operators.md)） |
| `Base.Data.Vec` | `Vec(..)`（声明在 `Vuna.Core`；构造子 `Nil` / `(::)`，运行时是元素数组）与 `substTemplate` / `vhead` / `vlen` / `vtail` / `get`（`Fin n` 全安全索引、O(1)）/ `getMaybe`（`Nat` 下标、越界 `Nothing`）/ `tabulate` |
| `Base.Data.Stream` | 拉式流（`Stream a` 包 `Unit -> StreamStep a`，`SEnd` / `SOne` / `SSkip`）：`uncons` / `empty` / `cons` / `singleton` / `fromList` / `map` / `filter` / `take` / `toList` / `foldl`；无 memo，每次推进真实计算；构造不出无限流（无界余递归不过终止性判据），`filter` 的跳过落成 `SSkip` 由消费方推进 |
| `Base.Class.Monad` | `Monad` class（`(>>=)`；父类 `Applicative`）在 `Vuna.Core`；`Base.Class` / `Base` 门面可见 `fmap` / `pure` / `liftA2` / `ap`；`Maybe` / `List` / `Result` / `Eff` 实例 |
| `Base.Class.Applicative` | `Applicative` class（`pure` / `ap` / `liftA2` 三个方法，各实例显式实现；父类 `Functor`）在 `Vuna.Core`；`Maybe` / `List` / `Result` / `State` / `Reader` / `Error` / `Eff` 实例 |
| `Base.Class.Functor` | `Functor` class（`fmap`）在 `Vuna.Core`；`Applicative` 的父类 |
| `Base.Class.Monoid` | `Semigroup`（`mappend`）与 `Monoid`（`mempty`）class（无父类，泛型代码同时约束两者）；`List` / `String` / `Maybe` / `Nat` / `Unit` 实例 |
| `Base.Class.Foldable` | `Foldable` class（方法 `fold`）+ 顶层 `foldMap : Foldable t, Monoid m, Semigroup m => ...`；`List` / `Maybe` / `Result` 实例 |
| `Base.Class.Traversable` | `Traversable t f`（双参数：容器 + Applicative）与方法 `mapM : (a -> f b) -> t a -> f (t b)`；`List` / `Maybe` / `Result` 实例 |
| `Base.Class.Show` | `Show` class（`show : a -> String`）与内置类型的 `Show` 实例在 `Vuna.Core`（经门面可见）；`DebugShow` class（`debugShow : a -> String`，blanket `instance Show a => DebugShow a`，所有 `Show` 实例自动获得）在本模块声明 |
| `Base.Class.Template` | 模板插值的转换 class 在 `Vuna.Core`：`Interp a` + blanket `Show a => Interp a`（默认 = `show`）+ 具体 `Interp String`（原样输出）；本模块提供该路径；插值降级与规则见 [templates.md](templates.md) |
| `Base.Class.Eq` | `Eq` class（方法 `(==)` / `(/=) : a -> a -> Bool`）在 `Vuna.Core`（经门面可见）；`Bool` 实例在本模块（Bool 是 `Eq` 返回类型，实例随 class） |
| `Base.Class.Ord` | `Ord` class（方法 `(<)` / `(<=)` / `(>)` / `(>=) : a -> a -> Bool`）与 `Ordering(..)`（`LT`/`EQ`/`GT`）在 `Vuna.Core`（经门面可见）；`Bool` 与 `Ordering` 的 Eq/Ord 实例、`compare` / `min` / `max` / `clamp`（三参夹取 `lo hi x`）在本模块 |
| `Base.Data.Int` | `Int` 的 `Hashable` 实例宿主 + helper（`Int` 是 primitive 类型；`Eq` / `Ord` / `Show` / `Num` / `Neg` 实例在 `Vuna.Core`，`Num Int` 的方法体由精化器特化回 `bi_*` 原语） |
| `Base.Data.Float` | `Float` primitive 类型模块（**随 `Base` 门面自动可见**）：`FromFloat` class（声明在 `Vuna.Core`）+ `abs` / `sqrt` / `intToFloat` / `floatToIntTrunc` / `floatToIntSat` / `floatToIntMaybe` / `floatToNat` / `floatToNatMaybe` / `trunc` / `floor` / `ceil` / `round` / `floorToInt` / `ceilToInt` / `roundToInt` / `isNaN` / `isInfinite` / `isFinite` + `Show` 实例（`Eq` / `Ord` / `Num` / `Neg` 实例在 `Vuna.Core`）；字面量、算术/比较、`main : Float`、模板插值本来就不需要 import。`Base` 门面的导入闭包包含本模块，所有依赖 `vuna-base` 的程序的 runtime 都带浮点 helper（[floats.md](floats.md)） |
| `Base.Class.FromString` / `Base.Class.FromInt` | 字面量转换 class（`fromString` / `fromInt`）与 `String` / `Int` 恒等实例；class 与恒等实例声明在 `Vuna.Core`（经 `Base.Class` / `Base` 门面可见）；`deriving (FromString)` / `(FromInt)` 为单字段包装类型自动派生（见 [floats.md](floats.md)） |
| `Base.Class.Convert` | 显式转换 class：`Convert a b`（`convert : a -> b`，全函数无损）与 `ConvertMaybe a b`（`convertMaybe : a -> Maybe b`，可失败）；只有显式调用，无 `deriving` / 隐式插入 / 恒等实例，不随 `Base` 门面导出。base 实例见 [conversions.md](conversions.md) |
| `Base.Data.Bool` | 从 `Vuna.Core` 重导出 `Bool` 类型与逻辑 helper（`if` 输出 `True` / `False`）；补 `Hashable` 实例。`Show Bool` 在 `Vuna.Core`；`Eq` / `Ord` 实例因 Bool 是方法返回类型留在 `Base.Class.Eq` / `Base.Class.Ord` |
| `Base.Log` | 文本日志库层：`logOn : Int -> String -> Bool`、`logAt : Int -> String -> String -> Int`、`logError` / `logWarn` / `logInfo` / `logDebug` / `logTrace : String -> String -> Int`（`scope, text`）；`dbgShow : DebugShow a => a -> a`（经 `log! "debug"` 打印后返回原值）；热路径用内置宏 `log!`（关闭时实参不求值），规范见 [logging.md](logging.md) |
| `Base.Effect.Core` | 通用运行时效应的库级核心（Layer 1）：行 `Row` / `Named` / `Member` / `rowRem`、动作 `Eff` 与 `Functor`/`Applicative`/`Monad (Eff r)` 实例本身在 `Vuna.Core`（`Base.Effect.Core` 重导出 `runPure` / `runEff`）；本模块提供线性 `handleCoreLin`（一次性续延 `LinFun`，abort 用 `discardLinFun`）、`sendCore`/`handleCore`、`joinEff`/`raise`/`weakenRow` 等组合子（`runPure`/`joinEff` 要求行已处理干净，入口处未处理效应是类型错误）；OCaml 5 一次性续延；见 [effects.md](effects.md) §8 |
| `Base.Effect.Reader` | 标签 `ReaderOp s` + `Ask`（实例名并进标签，如 `Named "counter" (ReaderOp Int)`）：`ask`/`handleReader`/`handleReaderLin`/`local`（作用域问答） |
| `Base.Effect.State` | 标签 `StateOp s` + `Get`/`Put`（实例名并进标签，如 `Named "counter" (StateOp Nat)`）：`get`/`put`/`handleState`（answer `s -> (a, s)` 线程状态） |
| `Base.Effect.MutOp` | 内部可变状态标记 `MutOp`（空 data，无操作 / 无实例名 / 无 handler）；`with*` 在作用域结束时关闭它。见 [effects.md](effects.md) §8.8 |
| `Base.Container.MutRef` | 可变单元的值句柄：`new` / `read` / `write` / `modify`、`withMutRef` / `withMutRefPure`；句柄是 `newtype` 包住 `@vuna@Cell a`，可以逃逸；读写要求 `Member MutOp r`。见 [effects.md](effects.md) §8.8 |
| `Base.Container.MutArray` | 定长原地数组的值句柄：`new` / `get` / `set` / `size` / `toArray`、`withMutArray` / `withMutArrayPure`；表示是普通数组（只有原地写是新的原语），越界 trap；`toArray` 复制成快照。 |
| `Base.Container.MutBuffer` | 变长字节缓冲的值句柄：`new` / `append` / `appendChar` / `size` / `clear` / `toString`、`withMutBuffer` / `withMutBufferPure`；追加原地进行、容量按倍数增长，`toString` 取快照。 |
| `Base.Container.Region` | 作用域字节 region（`Region s`，`s` 是类型级 phantom、逃逸在类型层被拒）：`withRegion` 交出线性令牌，`appendByte` / `appendString` / `snapshot` / `clear` / `finish` / `release` 消费令牌；payload 只含字节、GC 不扫描，写路径不建逐字节 cons。`release` 是显式 drop（丢弃内容、不取快照）。见 [regions.md](regions.md) 与 [ownership.md](ownership.md) |
| `Base.Container.MutVec` | 类型层定长的原地向量：`new` / `get` / `set` / `size` / `toVec`（`Fin n` 下标，越界在类型层排除）、`withMutVec` / `withMutVecPure`（用 `Vec n a` 种子引入）；句柄是 `newtype`，字段复用 `MArray a`；`new` / `toVec` 各做一次数组拷贝。 |
| `Base.Container.MutDynArray` | 运行时变长元素容器：`new` / `get` / `set` / `push` / `size` / `clear` / `toList`、`withMutDynArray` / `withMutDynArrayPure`；`push` 原地追加、容量按倍数增长，`get` / `set` 按已用长度 trap；`toList` 复制已用前缀，冻结成 `Array` 用 `Array.fromDynArray`。 |
| `Base.Effect.Fs` | 宿主-backed Fs 效应（完整 fs 面；标签 `FsOp`（实例名并进标签，如 `FsOp@mock`/`FsOp@real`，即 `Named "mock" FsOp`））：`ReadFile`/`ReadFileRange`/`WriteFile`/`WriteFileAtomic`/`ReadDir`/`IsDirectory`/`MakeDir`/`RemoveFile`/`FileExists`/`FileMtime`/`FileSize` + `fsReadFile`/`fsReadFileRange`（按偏移读片段）/`fsFileCursor`（按块读文件，有界预读窗口，配 `Base.Effect.Cursor`）/`fsWriteFile`/…（默认名；显式 `@name`；`handleFs n` 的 handler 仍显式 n）；`WriteFile` 的结果是 `Nat`（`WriteFileAtomic` 仍 `Int`）；`fsFileSize`/`fsFileMtime` 返回 `Maybe`（取不到 = 无值）；真实 handler 用 `@vuna@host@try*` 原语，宿主失败抛 `FsErrorOp`（`FsError`：missing/denied/no-space/not-dir/is-dir/exists/io，`fsErrorText` 渲染）；`runFsError n` 把失败收成 `Result`，`runFsHost` 是默认实例的真实 handler（entry 预装与 worker 显式安装共用），`runFsResult` 把默认 fs 行完整收成 `Eff [] (Result a)`（worker / 子计算用），entry 预装的 `runFsErrorHost` 打印 `vuna: fs: …` 并 exit 1；mock（纯 answer）与 real handler 可并存（`dt_base/37`、`dt_base/85`） |
| `Base.Effect.Error` | 一阶 Error 效应 + 作用域 `catch`：`throw`/`handleError`/`runError`/`catch` |
| `Base.Effect.ScopedError` | 高阶/作用域 Error：`Try` 操作携带 `Eff` 子计算，`handleExn`/`runExn`/`catchExn`/`bracketExn`；scoped handler |
| ~~`Base.EffSched` / `Base.EffChannel` / `Base.EffMutex`~~ | 单线程 fiber 调度器库面与 `prim_sched*` 原语已删除（commit `1c90517`、gh#100）。多线程走 `Base.Thread`，见 [primitives.md](primitives.md) §6.2 |
| `Base.Effect.Console` | console 标签 `ConsoleOp`（实例名并进标签，如 `ConsoleOp@mock`/`ConsoleOp@real`）：`Print`/`EPrint`；`consolePrint`（结果 `Nat`）/`consoleEprint`（仍 `Int`）/`handleConsole`/`runConsoleHost`（entry 预装的真实 handler，用 `@vuna@prim_eff_print`/`@vuna@prim_eff_eprint`，`Print` 在 result 族转 `Nat`）；`runConsoleEff` 把默认 console 行收成 `Eff []`（worker / 子计算用） |
| `Base.Effect.Clock` | clock 标签 `ClockOp`：`Now`（微秒）/`SleepMicros`；`clockNow`/`clockSleepMicros`/`handleClock`/`runClockHost`（entry 预装的真实 handler，用 `effTimeUs` 与原生 `@vuna@prim_eff_sleep`）；`runClockEff` 把默认 clock 行收成 `Eff []`（worker / 子计算用） |
| `Base.Effect.Env` | env 标签 `EnvOp`：`GetEnv`/`GetCwd`/`ExecPath`/`RealPath`；`envGetEnv`/`envGetEnvNonEmpty`（未设置或空串 ⇒ `Nothing`）/`envGetCwd`/`envExecPath`/`envRealPath`（符号链接与 `..` 都展开，失败原样返回入参）/`handleEnv`/`runEnvHost`（entry 预装的真实 handler，用 `@vuna@prim_eff_getenv`/`@vuna@prim_eff_getcwd`/`@vuna@prim_eff_execPath`/`@vuna@prim_eff_realPath`）；`runEnvEff` 把默认 env 行收成 `Eff []`（worker / 子计算用） |
| `Base.Effect.Tty` | 终端元数据标签 `TtyOp`：`IsTty`（stdout 是否连接终端，结果 `Bool`）；`ttyIsTty`/`handleTty`/`runTtyHost`（entry 预装的真实 handler，用 `@vuna@host@isTty`；wasm 的 WASI preview1 没有 isatty，恒 `False`）；`runTtyEff` 把默认 tty 行收成 `Eff []`（worker / 子计算用）；诊断格式的默认值依赖它 |
| `Base.Effect.Stdin` | 标准输入标签 `StdinOp`：`ReadLine`/`ReadBytes`；`stdinReadLine`/`stdinReadBytes`（返回 `Maybe String`，EOF = `Nothing`）/`handleStdin`/`runStdinHost`（entry 预装的真实 handler，用 `@vuna@prim_eff_readLine`/`@vuna@prim_eff_readBytes`）；`runStdinEff` 把默认 stdin 行收成 `Eff []`（worker / 子计算用） |
| `Base.Effect.Process` | process 标签 `ProcessOp`（`Self*` 当前进程、`Child*` 子进程）：`SelfArgs`/`SelfExit`/`ChildRunIn`/`ChildSpawn`/`ChildWait`；`selfArgs`/`selfExit`/`childRunIn`/`childSpawn`/`childWait`/`handleProcess`/`handleProcessHostWith`（观察 `SelfExit`）/`runProcessHost`（entry 预装：`SelfExit` 走真实退出）；启动失败（cwd 不存在 / 权限 / 并发子进程超上限）抛 `ProcessErrorOp`（`ProcessError`，`processErrorText` 渲染），`runProcessError n` 收成 `Result`，`runProcessResult` 把默认 process 行收成 `Eff [] (Result a)`（worker / 子计算用，`SelfExit` 仍真实退出），entry 预装的 `runProcessErrorHost` 打印 `vuna: process: …` 并 exit 1；**子进程非零退出码仍是值** |
| `Base.Data` | 数据门面：扁平重导出 元组（`Tuple2`..`Tuple8`）/ `TupleOps` / `Bool` / `List` / `Maybe` / `Result` / `String` / `Unit` / `Fin` / `Vec` / `Nat` / `Int` / `Float` / `Bits` / `Sort` / `Log`；也可写路径（`import Base.Data.List as List`）。叶子模块本身不跨包导出 |
| `Base.Class` | class 门面：扁平重导出 `Eq` / `Ord` / `Show` / `Interp` / `Hashable` / `Monoid` / `Foldable` / `Traversable` / `Monad`（含 `Applicative` / `Functor`）/ `Record`（含 `FieldLabel` / `HasField`）/ `Num` / `Neg` / `FromInt` / `FromString` / `Convert`（含 `ConvertMaybe`）；也可写路径（`import Base.Class.Monad as Monad`） |
| `Base.Container` | 容器门面（只提供路径）：`import Base.Container.HashMap as HashMap` / `...HashSet` / `...TreeMap` / `...TreeSet` / `...Queue` / `...PriorityQueue` / `...Array` / `...Region` / `...Sort`，用路径区分 `insert` / `fromList` / `toList` / `size` 等同名操作 |
| `Base.Effect` | 效应门面（只提供路径）：`Core`（运行时核心）/ `CoreApi`（类型面）/ `State` / `Reader` / `Error` / `ScopedError` / `Ref` / `Fs` / `Console` / `Clock` / `Env` / `Stdin` / `Net` / `Process`，以及 `Pure` 子树 |
| `Base.Effect.Pure` | 纯效应表示门面（只提供路径，无运行时 handler）：`Base.Effect.Pure.State` / `Reader` / `Error` |
| `Vuna.Core` | 语言内建层（`packages/core/lib/Vuna/Core.vuna`，编译器内嵌源码；包 `vuna-core`）：`Bool` / `Nat` / `List` / `Fin` / `Unit` / `Vec` / `Ordering` / `Named` / `Row` / `Member` / `Eff` / `HostOp` / `FieldLabel`，`Eq` / `Ord` / `Num` / `Neg` / `Show` / `Functor` / `Applicative` / `Monad` / `Interp` / `FromString` / `FromInt` / `FromFloat` / `HasField`，内置类型的 `Show` / `Eq` / `Ord` / `Num` / `Neg` 实例、`Monad (Eff r)`、`Interp` blanket、核心算子 fixity 与 `Eff` 接口（`runThunk` / `effThunk` / `runEff` / `effRun` / `runPure` / `runMain` / `weaken` / `sendCoreId` / `handleCoreId` / `handleCoreAtId`）。对每个模块自动可见（显式 `import Vuna.Core` 不重复；`Vuna.Core` 自身不注入），规则见下节「自动导入」 |
| `Base` | 包门面：整模块重导出核心模块（`Vuna.Core` + `Base.Data.Tuple` / `Base.Data.Function` / `Base.Data.Bool` / `Base.Data.List` / `Base.Data.Maybe` / `Base.Data.Result` / `Base.Data.String` / `Base.Data.Nat` / `Base.Data.Float` / `Base.Class.*` / `Base.Data.Unit` / `Base.Class.Hashable` 等；核心类型含 `Vec` / `Fin`，不含哈希容器；`import Base` 即可用）。依赖 `vuna-base` 的包按包上下文自动注入它（规则见下节「自动导入」；`[package]` 的 `implicit-prelude = false` 可关闭） |

推荐入口层：每个模块自动可见 `Vuna.Core`（语言必需的类型、class、运算符）；依赖
`vuna-base` 的包再自动注入 `Base` 门面（或显式 `import Base`）。数据用 `Base.Data.X`、
class 用 `Base.Class.X`、容器用 `Base.Container.X`、效应用 `Base.Effect.X`，统一写
`import <门面>.<路径> as <别名>`。别名 import 同时绑定限定名与非限定名。

目录树（模块名 = 门面路径）：

```text
packages/base/lib/
  Base.vuna
  Base/Data.vuna             Base/Class.vuna
  Base/Container.vuna        Base/Effect.vuna
  Base/Data/{Tuple,Bool,List,Maybe,Result,String,Unit,Fin,Vec,Nat,Int,Float,Bits,Sort}.vuna
  Base/Log.vuna
  Base/Data/Tuple/Ops.vuna
  Base/Class/{Eq,Ord,Show,Interp,Hashable,Monoid,Foldable,Traversable,
              Functor,Applicative,Monad,Record,Field,Num,Neg,FromInt,FromString,Convert}.vuna
  Base/Container/{HashMap,HashSet,TreeMap,TreeSet,Queue,PriorityQueue,Array,ArrayCore,Region}.vuna
  Base/Effect/{Core,CoreApi,State,Reader,Error,ScopedError,Ref,Fs,Console,Clock,
               Env,Stdin,Net,Process}.vuna
  Base/Effect/Pure.vuna      Base/Effect/Pure/{State,Reader,Error}.vuna
  Base/Internal/Operator.vuna
```

抽象类型（`HashMap`、`HashSet`、`TreeMap`、`TreeSet`、`Queue`、`PriorityQueue`）的构造器保持私有。`Sort` / `HashMap` / `HashSet` / `TreeMap` / `TreeSet` / `Queue` / `PriorityQueue` 都不在 `Base` 门面里；就容器而言，`Base` 门面只重导出 `Base.Data.Sort`，**不**含其余容器——它们在 `insert` / `fromList` / `toList` / `size` 上同名（`HashMap` 还有 `lookup` / `member`，`HashSet` 有 `member` 与 `empty`），同时重导出会让 `insert` 等名字在使用点产生歧义（同名条目允许共存，按候选集解析）。
用哈希容器时显式 `import Base.Container.HashMap as HashMap` / `...HashSet as HashSet`；同文件使用多个容器时写完整限定名（`HashMap.insert` / `HashSet.member`）。

`packages/base/vuna.toml` 的 `[export]` 列出**全部** `Base.*` 模块：标准库没有「跨包不可见」
的叶子，`import Base.Effect.Fs` / `Base.Container.HashMap` 等跨包都合法。门面仍是推荐入口
（它们做扁平重导出），leaf 只在需要具体实现/类型时 import。新增 leaf 必须同时加进 `[export]`，
否则依赖方会报 `LD_ModuleNotExported`。

`[export]` 名单与 `packages/base/lib/**` 的模块头一一对应（直接以 `vuna.toml` 为真源）。

各门面内部的模块清单以 `packages/base/lib/Base/{Data,Class,Container,Effect,Effect/Core,Effect/Pure}.vuna`
与 `packages/base/lib/Base.vuna` 的模块头为真源。

用户面只有 `Base.Effect.Core.*` 标签 + handler 一条路径；handler 内部直调隐藏宿主原语
`@vuna@prim_eff_*` / `@vuna@host@*`（只在内建模块里可引用，普通包引用报 `RN_UnknownVariable`）。
`Eff` / `Row` / `Member` / `runPure` / `runMain` 由 `Vuna.Core` 提供（自动可见）；
`joinEff` / `raise` 等库级组合子从 `Base.Effect.Core` 显式 import。
`Base` 门面的重导出清单见 `packages/base/lib/Base.vuna`，`Vuna.Core` 的声明面见
`packages/core/lib/Vuna/Core.vuna`。

## 度量与 Nat

- **公开度量用 Nat**：`List.length`、`Array.length/get/set/make`、
  `String.byteLength/substring/repeat`、`Base.Effect.Fs.fsFileSize`、
  `HashMap.size`、`HashSet.size`、`TreeMap.size`、`TreeSet.size`、
  `Queue.size`、`PriorityQueue.size`、`Vec.vlen`。
- **Nat 归一化只留在 Eff handler 的 result 族**：`Base.Effect.Console` 的 `Print` 与
  `Base.Effect.Fs` 的 `WriteFile` / `FileSize` 结果是 `Nat`（handler 在边界用 `natFromInt` 转）；
  直接调用隐藏原语 `@vuna@prim_eff_print` / `@vuna@host@tryWriteFile` / `@vuna@host@fileSize`
  得到 `Eff [] Int`；`@vuna@prim_eff_eprint` / `@vuna@host@tryWriteFileAtomic` 与内部状态码仍 `Int`。
- **低层原语仍是 Int**：`strLength` / `arrayLength` / `prim_*Length` 等保持 Int 签名；
  Base 在边界用 `natFromInt` / `natToInt`（运行时恒等或单分支）转换。这样避免了
  seed 阶段改 intrinsic 签名的自举死锁。
- **有符号 / 算法内部量保留 Int**：源码位置/span、行/列、fuel/终止性度量、de Bruijn
  level、meta id、哈希、退出码/状态、时间、`-1` 哨兵、`List.take/drop/range` 的计数参数。
- `String.byteLength` 而非 `String.length`：`Base` 门面重导出 `Base.Data.List`；
  `length` 在**无实参/推断位置**仍会歧义，显式实参已知时应用头可按实参类型消歧
  （`Base` 门面仍只平铺 `Base.Data.List` 一侧）。
- `Nat` 可隐式提升为 `Int`（`natToInt`）；反向必须显式 `fromInt`/`fromIntMaybe`
  （无损/失败边界也提供 `Convert Nat Int` / `ConvertMaybe Int Nat`，见 [conversions.md](conversions.md)）。
  算术与模式匹配规则见 [primitives.md](primitives.md) / [operators.md](operators.md)。

## 自动导入（Vuna.Core / Base）

自动导入由**包上下文**决定（最近的 `vuna.toml` + 它的依赖闭包；无 manifest 的文件是
base-only 上下文），入口实现在 `Loader.Load.implicitImports`：

- **`Vuna.Core` 恒可见**：每个模块（含入口 `app/Main.vuna`）自动获得 `Vuna.Core`；显式
  `import Vuna.Core` 不再重复注入，`Vuna.Core` 自身不注入。`Bool` / `Nat` / `List` / `Fin` /
  `Unit` / `Vec` / `Ordering`、`Eq` / `Ord` / `Num` / `Show` 等 class 与内置类型的核心实例、
  以及 `==` / `<` / `+` / `*` / `::` / `>>=` / `>>` 等 fixity 因此开箱可用。
- **`Base` 门面按包注入**：依赖闭包里含 `vuna-base` 的包内所有源文件（含入口）再自动注入
  `Base` 门面（显式 `import Base` 时不重复，`Base` 自身不注入）。`Maybe` / `Result` /
  `String` helper、`++` / `$` / `|>` 的 fixity 与其余库 helper 随它可见。
- **ad-hoc 单文件**：无 manifest 的文件是 base-only 上下文，自动获得 `Vuna.Core` 并注入
  `Base`（没有候选 `Base` 时只拿到 `Vuna.Core`）。
- **按包开关**：`[package]` 的 `implicit-prelude`（布尔，默认 `true`；key 名沿用）控制**本包
  模块**是否自动注入 `Vuna.Core` 与 `Base` 两项；`false` 时本包全部模块（入口文件同上）两项
  都不注入，显式 `import Vuna.Core` / `import Base` 仍然可用。开关只作用于本包模块，不影响
  本包的 `Base` 门面被依赖方注入——依赖本包的包照常自动导入它。`packages/core/vuna.toml`
  与 `packages/base/vuna.toml` 都设 `implicit-prelude = false`：core 模块自身不需要注入，
  base 模块显式 `import Vuna.Core`，`Base` 门面供依赖方自动注入。
- 显式 `import Vuna.Core` / `import Base` 时不再重复注入；同一上下文出现多个候选 `Base`
  报 ambiguous。
- **没有 base 依赖**的包只有 `Vuna.Core`：核心类型 / class / 运算符可用，但 `Maybe` /
  `Result`、`Base.Data.List` 的 helper、以及 `++` / `$` / `|>` 的 fixity（声明在
  `Base.Internal.Operator`）都不在作用域。
- `Nat` 类型与 `Eq` / `Ord` / `Show Nat` 核心实例在 `Vuna.Core`；`Base.Data.Nat` 提供
  `fromIntClamp` / `fromIntMaybe` / `Hashable` 等扩展，经 `Base` 门面重导出。

## 标准库与自举的关系

- `packages/base/lib/` 是 vuna 模块根，不是 OCaml 库目录；
- 自动注入只看包上下文（每个模块都拿到 `Vuna.Core`，有 base 依赖且未关闭
  `implicit-prelude` 时再拿到 `Base`），矩阵见上节；没有第二套加载模式；
- 动作类型 `Eff` / `Row` / `Member` 与 `runPure` / `runMain` 在 `Vuna.Core`，随每个模块
  自动可见；具体效应标签与 handler 仍在 `Base.Effect.*`，需要显式 import。`Vuna.Core`
  只提供动作表示与行，不引入具体效应；OCaml 后端仍不给纯值程序生成效应 runtime（见
  [effects.md](effects.md)、[performance-hotspots.md](performance-hotspots.md)）；
- `packages/base/` 在 seed 闭包内：修改 seed 闭包内的源码需要 seed rotation，见
  [bootstrap.md](bootstrap.md)。

## 内建与库的边界

权威语义（宽度、编码、转义、错误行为、核心求值边界）见 [primitives.md](primitives.md)；
这里只划「编译器提供什么、库提供什么」。

- **`Int` / `String` 是语言 primitive 类型**：没有 `data` 声明，字面量、`str*` 与**数值
  语义**由编译器提供（唯一真源 `Vuna.Compiler.Base.Intrinsics`）；`+ - * /` 的**方法面**
  在 `Vuna.Core` 的 `Num` class（经 `Base.Class` / `Base` 门面可见），Int/Nat/Float 实例由精化器
  特化回内建原语。`data Int` / `data String`
  是重定义错误。`String` 是 UTF-8 字节串、`Int` 是固定的 63 位（见 primitives.md）。
- **`Bool` 声明在 `Vuna.Core`**：`Vuna.Core` 是唯一权威定义，`Base.Data.Bool` 重导出
  `Bool` / `True` / `False` / 逻辑 helper 并补 `Hashable` 等实例；
  `True` / `False` 精化为 `TBool`，codegen 表示是 OCaml `bool`，不生成变体。
  `if` / `case` / `main : Bool` 按 canonical 符号判定，没有短名判定或 prelude 桩。
  用户写同名 `data Bool` 是普通 data，不与 canonical 冲突。
- **`List` 是 `Vuna.Core` 的普通 `data` 声明**：`Base.Data.List` 重导出 `List` 并补
  append/map/fold 等操作与实例。返回或接收 `List` 的 10 个原语（`strUnpack` / `strPack` /
  `strConcatMany` / `strSubstTemplate`、`@vuna@prim_eff_getArgs` / `@vuna@host@tryReadDir` /
  `@vuna@prim_eff_runIn` / `@vuna@prim_eff_spawn`、`arrayFromList` / `arrayToList`）经 List 桥接
  helper（`dtp_unpack` / `dtp_pack` / `dtp_listOf` 等）落地，桥接只为 canonical List 族生成；包内
  没有该族时 codegen 报 `CG_ListBridgeRequired`。`Vuna.Core` 对每个模块自动可见，所以
  `List` 类型与构造子总在作用域；操作 helper 由 `Base` 门面带入。
- **`Eff` 是唯一动作类型**：`Vuna.Core` 的装箱 data（行擦除索引），运行时是一次性续延 +
  handler 路由；入口 `main : Eff r a`（行里的内建宿主标签由 entry 预装 handler），执行 `runPure`；
  细节见 [effects.md](effects.md) §2。
- **`Show` / `Eq` / `Ord` / `Hashable` 在库（声明与实例分离）**：`Vuna.Core` 承载
  `Show` / `Eq` / `Ord` / `Num` / `Neg` 的 class 声明与内置类型的核心实例；
  `Base.Class` / `Base` 门面重导出它们，`Base.Class.Hashable`
  承载哈希 class。其余实例按**落点规则**分布（见 [operators.md](operators.md)）：
  `Int` → `Base.Data.Int`、`String` 的 Eq/Ord → `Base.Data.String`、`Show String` / `Show Bool` →
  `Vuna.Core`、`Eq/Ord Bool` → `Base.Class.Eq` /
  `Base.Class.Ord`（Bool 是方法返回类型）；容器 `Show` 实例在各自类型模块。核心实例随
  `Vuna.Core` 自动可见，其余实例由 `Base` 门面加载（`Base.vuna` 显式 `import Base.Data.Int`）。
  编译器只保留**机制**：
  `deriving (Show, Eq, Ord, Hashable)` 的展开、`(==)` / `(<)` 等的 `Int` / `String` 运行时特化、
  `if` / 字面量等语法。**运算符就是方法名**：`==` / `/=` / `<` / `<=` / `>` / `>=` 是
  `Vuna.Core` 的 `Eq` / `Ord` class 的 `(==)` / `(/=)` / `(<)` / `(<=)` / `(>)` / `(>=)`
  （经 `Base.Class` / `Base` 门面可见；fixity 在 `Vuna.Core`），因此 `a == b` 与
  `(==) a b` 是同一条路径；**`+` / `-` / `*` / `/` 同样是 `Vuna.Core` 的 `Num` class 方法
  `(+)` / `(-)` / `(*)` / `(/)`**（经 `Base.Class` / `Base` 门面可见；内建 `+ - * /` 只留给 codegen /
  核心求值的 runtime 映射，对源码不可见）。
  **相等证据驱动**：`(==)`（含运算符写法）只有 Int/String 内建特化或 `Eq` 证据
  （实例 / `deriving` / 约束实例），无实例与函数相等在 check 期报错；参数化类型的
  `deriving` 展开成约束实例（`instance Eq a => Eq (F a)`），库里可写的容器实例也按这个
  形态声明。字符串展示只有一个实现 `strShow`——`Vuna.Core` 的 `String` 实例是
  `show s = strShow s`，库不再另写一套转义；`Show Bool` 用 `if` 输出 `True` / `False`；
  `Eq Bool` / `Ord Bool` 用模式匹配穷尽（不依赖 `==` / `<`，避免实例体自引用）。
- **效果单表**：宿主层是隐藏的 `@vuna@prim_eff_*` / `@vuna@host@*`（`Eff []`，外加可见的
  `effTimeUs`），只有第一方包可引用，只由 base 的 handler 与编译器/工具链内部使用；用户面只有
  `Base.Effect.Core.*` 标签 + handler（`consolePrint` / `fsReadFile` / `selfExit` …），没有别名模块。
  `prim_*`（纯原语）对任何包可见，没有 manifest 能力/特权声明。
  动作只在 `main` 执行（钩子 `dtp_sched_main (fun () -> runPure v_main)`）；`runPure` 是
  唯一 main 执行入口。Int/Nat 归一化只在 handler 的 result 族。
- **ad-hoc 单文件与默认包内模块一致**：自动获得 `Vuna.Core` 并注入 `Base`（ad-hoc 文件没有
  manifest，按 base-only 上下文处理），`Show` / `Eq` / `Ord` 及其实例开箱可用；诊断在缺少显式
  import 时仍会提示加对应 import。
  ad-hoc 文件同样没有能力门控：
  效果经 `Base.Effect.Core` + handler，纯原语 `prim_*` 可直接调用（效果原语是隐藏名，只有第一方包可引用）。
- split 输出（`compile` / `pack` 目录）的编译单元是 `Vuna_runtime` + `Vuna_deflocs`（程序
  定义位置表，初始化时写进 runtime）+ 各源码模块 + `Main`；文件集以 `seed-ocaml/` 与
  `nix/seed/files.txt` 为准。

## 容器复杂度契约

族谱与选择规则见 [containers.md](containers.md)。

| 容器 | 操作 | 复杂度 | 说明 |
| --- | --- | --- | --- |
| `List` | 头插 / 模式匹配 / `foldl` | O(1) | 尾部访问与 `length` 是 O(n) |
| `Array` | `get` / `length` | O(1) | `set` 是 copy-on-write，O(n) |
| `HashMap` | `lookup` / `insert` / `remove` | O(1) 期望 | 32 叉 HAMT（bitmap + 紧凑子节点，深度 ≤13）；路径复制 |
| `HashMap` | `size` | O(1) | 计数字段（`insert` 即去重） |
| `HashMap` | `toList` | O(n) | fragment 序展开，不保证插入序 |
| `HashSet` | 同 `HashMap` | — | 内部 `HashMap a Bool` |
| `TreeMap` | `lookup` / `insert` / `remove` | O(log n) | AVL；`size` O(1)、`height` O(1) |
| `TreeMap` | `toAscList` / `toDescList` | O(n) | 中序 / 逆中序 |
| `TreeMap` | `range lo hi` | O(log n + k) | 越界子树整棵剪掉（k = 命中条目数） |
| `TreeSet` | 同 `TreeMap` | — | 内部 `TreeMap a Unit` |
| `Queue` | `push` / `pushAll` / `pop` | O(1) 摊还 | 双列表；`pushAll` O(列表长度)；`size` O(1) |
| `Queue` | `peek` | `front` 非空时 O(1) | `front` 为空时反转 `back` 取头，O(n) 且不缓存结果 |
| `PriorityQueue` | `push` / `pop` | O(log n) | 左偏堆（min-heap）；`peek` / `size` O(1) |
| `Sort` | `sortBy` / `mergeSort` | O(n log n) 最坏 | 已有序输入 O(n) 且零分配；长度 ≤16 走插入排序 |

契约由 `checks.vuna-container-growth`（相邻档 ≤3.0×）与 `bench/programs` 的三端 ratio 基线共同锁住。

## 已知边界

- `HashMap k v` / `HashSet a` 是持久 HAMT 哈希容器：键需 `Eq` + `Hashable`；`insert` 即去重
  （同键命中就替换）、有 `remove`、`size` 由计数字段 O(1) 读；`toList` 按 fragment 序展开
  （不保证插入序）；分支是 32-bit bitmap + 紧凑 `Array`（`insert` / `remove` 路径复制该节点），
  同哈希的不同键进桶内链表；小表（≤16 条）走扁平桶，删到 ≤8 条收回，避免阈值附近抖动；深度由 63-bit 哈希决定，最多 13 层；
- **只有 `HashMap` 没有导出 `empty`**：空表统一写 `fromList []`；`HashSet.empty` 仍在。
  `empty` 这个名字在容器模块间会与其它模块的同名条目冲突，哈希容器不新增该导出；
- **`fromList` 与 `insertAll` 的冲突语义不同**：`fromList` 列表**前面**的条目优先，`insertAll` **后面**的条目覆盖前面的。两者都是
  既定 API 语义，不要合并或用错；
- 哈希容器的键由 `Eq` + `Hashable` 约束覆盖（没有 String/Int 专用容器）；`Hashable` 实例
  覆盖 primitive 与常用容器，用户类型可 `deriving (Hashable)`。有序需求用 `TreeMap` / `TreeSet`
  （AVL，`Ord` 键，O(log n)）；只排一次序用 `Base.Data.Sort`。二者都不提供批量
  union / 区间删除；`PriorityQueue` 同优先级元素的出队顺序确定但**不是插入序**；
- **容器与可变数据**：不可变 `Base.Container.Array`；局部可变是 `Eff []` 内的
  `Base.Container.Mut*` 的值句柄；`Array.get` 越界是
  宿主 `Invalid_argument`；`Array.set` 返回新数组；命名单元见 [effects.md](effects.md) §8.8–§8.10，
  没有 region/ST 式可逃逸令牌；
- **库级效应**：`State` / `Reader` / `Error` 是带 `Functor`/`Monad` 实例的纯函数
  monad（**不进入 `Base` 门面**，显式 import）；`do` 可用；语言级 `perform`/`handle`
  语法见 [native-effects.md](native-effects.md)，通用签名索引效应
  （用户自定义 op + 深 handler + 行/重排）未实现（见 [债务清单](https://github.com/vuna-lang/vuna/issues?q=label%3Adebt) / [effects.md](effects.md)）；
  **效应标签在库层**：`Base.Effect.Fs` 是完整 fs 面并带命名实例（`Named "mock" FsOp` / `Named "real" FsOp`），
  `Base.Effect.Console` / `Base.Effect.Clock` / `Base.Effect.Env` / `Base.Effect.Process` 是命名实例 + 宿主 handler，宿主 handler
  内部直调隐藏原语 `@vuna@prim_eff_*`；原生 `@vuna@prim_eff_sleep`（`Base.Effect.Clock` 的 `SleepMicros` 用它）、可控
  `SelfExit`（`handleProcessHostWith`/`…Observed`）与工具链一条 console 路径（`vuna version`）都在；
  见 [effects.md](effects.md) §8.6；
- 抽象类型（`HashMap`、`HashSet`）跨包不可构造、不可模式匹配，只能经 API 使用；
- **`Applicative` 有 `pure` / `ap` / `liftA2` 三个方法**（vuna 无 default method，实例
  全部显式实现）：实例方法体可以直接对 `f (a -> b)` 做 `case` / pattern match；
  `liftA2` 也可以写成从 `ap` 派生的顶层函数——字典方法字段是不透明值，访问器在方法签名上
  cast 一次，`pure` / `ap` 各自按调用点实例化（回归夹具
  `packages/compiler/test/corpus/dt/95_lifta2_derive.vuna`，见 [records-classes.md](records-classes.md)）；
- `Array` 的 `Show` / `Eq` 实例在 `Base.Container.Array`（`Array` 是内建类型构造子、没有
  定义模块；孤儿规则对 `Array` 放宽）。实例体经 `toList`
  复用 `List`：`show (fromList [1, 2, 3]) == "[1, 2, 3]"`；`Eq` 逐元素比较。

## 相关阅读

- 记录、class、do/Monad 语义：[records-classes.md](records-classes.md)
- 效应 monad / 通用 Eff 的边界：[effects.md](effects.md)
- 包与 workspace 机制、工具链命令：[packages.md](packages.md)
- 编译器门面与 seed 闭包：[compiler.md](compiler.md)、[bootstrap.md](bootstrap.md)

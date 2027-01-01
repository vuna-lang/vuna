# 语言要点

语言语义与用户面的唯一真源；可变存储与所有权契约见 [ownership.md](ownership.md)。

## 类型与精化

- **依赖类型 + 双向精化**：类型层与值层分两个命名空间；类型位置只查类型表，值位置依次查
  值表与构造子。统一用编译器核心项求值器（`Compiler.Core`）做定义性相等检查。

## 效应与动作

- **效应显式化**：箭头行 `A ->{r} B` 是效应函数类型；空行 `{}` 与省略行都表示纯函数
  （`A -> B` ≡ `A ->{} B`，`() -> a` ≡ `() ->{} a`）。零参效应函数 `() ->{r} a` 与多参
  效应函数使用同一套箭头表示，调用/执行才发生效应。入口是 `main : () ->{r} a`；未处理的
  非标准效应是类型错误。`io` 是编译器内部原语效应标记，不可被 handler 消去，只在入口执行；
  标准效应（`console` / `fs` / `env` / `clock` / `process` / `stdin` / `tty`）是用户面效应；
  `console` / `clock` / `env` / `fs` / `stdin` / `tty` 为 tail-resumptive `linear effect`（操作均为
  `fun`），含 aborting 操作的 `process` 保持普通 `effect`。入口自动安装编译器内部默认实现把剩余
  标准效应转成 `{io}`；用户 handler 可先拦截，纯子句处理后的结果类型是 `() ->{} a`。入口执行是 lowering 的隐藏边界，源码没有通用行擦除或
  `runMain`；普通用户面只有标准效应声明与 handler，io 原语与默认实现不可见。
  常用标准效应组合由 `Base.Effect.cli` 提供（`console` / `fs` / `env` / `clock` / `process`），
  无特殊要求时入口写 `main : () ->{cli} a`；`stdin` / `tty` 等能力按需追加。普通函数的签名
  只声明实际执行的效应，不照抄整行；统一数据回调类型（如 `TestFn`）可以保留能力上界。
- **effect 与 handler**：effect 声明名必须全小写（不得含大写字母，如 `effect testenv`）；
  `effect name s`（显式 kind 写 `effect name (s : Type)`）声明 effect
  与操作（`fun` / `ctl` / `linear ctl` / `final ctl`）及 sender；`linear effect name ...` 声明
  控制流线性 effect，只允许 `fun` 与 `linear ctl` 操作（出现 `ctl` / `final ctl` 精化期报
  `TC_LinearEffectOpKind`）。普通 `effect` 不限制 op kind，也不会因 ops 恰好全是 `fun` 自动
  变为线性；flow（`EffectUnrestricted` / `EffectLinear`）是独立于闭合分类的显式元数据，随接口、
  Core / IR 行透传。效应行可直接写 effect 名（`{console}`、`{state Int}`），零参操作声明写作
  `ctl op : () -> R`。effect 声明的参数、闭合分类（可 handler 的 `EffectHandled` / 只占行标签的
  `EffectLabelOnly`，后者仅编译器内部用于 `io` 与 `st`）与操作元数据贯穿模块接口和精化；行标签
  直接由 effect 身份加参数构成。`fun` 子句隐式恰好恢复一次（续延绑定量为 1）；`ctl` 子句续延
  为仿射（`RigAtMost1`，可丢弃或恢复一次）；`linear ctl` 子句续延为线性（`Rig1`，恰好一次）。
  线性值在 effect 调用之后仍存活时，该调用 ambient 行必须是线性行（空行线性；闭合行按每个
  effect 的 flow 逐条判定；阶段 1 开尾 / 未解行保守非线性，无 qualified row）；若线性值跨过
  整个 `handle`，被处理 effect 与 residual row 都必须线性，handler 子句体同规则。`io` 与 `st`
  由编译器内部身份标为线性（仓库没有独立 `mut` effect：`Base.Mut` 是纯 owned 类型，作用域可变
  状态用 `st s`）；标准效应按操作形状区分：tail-resumptive 的 `console` / `clock` / `env` / `fs` /
  `stdin` / `tty` 为 `linear effect` + `fun`，含 aborting 操作的 `process` 保持普通 `effect`。
  handler `handle` / `handler` 统一接受 `fun` / `ctl` / `linear ctl` / `final ctl` 子句头，
  子句直接写小写操作名（如 `fun print s -> ...` / `ctl ask s k -> ...`），并与声明 op kind 交叉校验；handler 的
  `return` / op 子句与续延共享残余效应行。效应续延是一次性的（one-shot），native 只保留 direct
  效应 lowering，无法静态证明的 handler 形状在编译期报错拒绝。实例 tag 与 `mask @tag` 机制已删除。
- **direct style**：带箭头效应行的函数体按 direct style 检查：`let` 右值与纯表达式严格子位置
  （函数/构造子实参、`if` / `case` / 记录字段等）里的效应动作自动按求值顺序绑定，纯表达式
  自动提升到当前行；`() ->{r} a` 类型的形参是零参效应函数值，传给这类形参的实参不会被自动
  绑定执行。效应体的顺序组合只用 direct style 的 `let`；`do` / `<-` 只用于 Monad，效应动作
  不提供 do 语法，效应箭头也不是 Monad/Functor：`pure` / `>>=` / `fmap` 等类方法糖不作用于
  动作类型。零参效应操作与零参效应函数调用必须显式写 `()`（如 `op ()`、`f ()`）；只有
  `handle` 等动作语法在 direct-style 位置自动执行动作，期望函数值的位置（如回调参数）
  仍保留闭包值。无参数定义 `f = body` 是普通值定义，不按期望类型合成 Unit λ；定义 Unit 函数
  写 `f () = body`，其运行时 arity 为 1。零参箭头行（`{r : Row} ->{F | r} B`）的体同样按
  direct style 检查；局部无签名 λ 也会按体推断结果类型与箭头效应行，局部 `let` 绑定会把未解
  的类型与效应行元变量泛化成隐式参数。箭头行条目支持作用域状态效应（如 `{st s | r}`）、
  参数化 effect（如 `{state Int}`）、也允许直接跟在隐式 Pi binder 后（如
  `{r : Row} ->{F | r} B`）。
- **纯度**：`() ->{} a` 是纯效应函数（与 `() -> a` 等价），普通纯计算不写 `()`；动作入口由
  入口执行，源码不暴露 `runPure`。本地可变状态用 `st s` 空效应（label-only
  效应标签，作用域参数 `s : Region` 保留在行 key 中）：公开作用域入口是 `Base.Effect.St` 的
  `withST` / `withSTPure`（以及基于它们的 `withSTRef*` 与容器作用域入口 `withMutArray*` /
  `withMutDynArray*` / `withArena*`），绑定新鲜作用域并只关闭匹配的 `st s`；`STRef s a`
  （`Base.Effect.St`）与 `MutArray s a` / `MutDynArray s a` / `Arena s a` 句柄携带 region 索引
  `s : Region`，不能逃出作用域，不引入 `io`。owned 内联可变值 `Mut a` 属 `Base.Mut` 的纯所有权 API，
  不依赖 `st`；容器存储、布局与生命周期契约见 [ownership.md](ownership.md)。
- **所有权借用与显式间接**：`Base.Mut` 的 owned `Mut a` 可由
  `Base.Container.Borrow` 的 `withBorrow` / `inout` 在回调内临时借成只读 `Borrow s a` 或独占
  `BorrowMut s a`，回调结束归还 `Borrowed a b`；`withBorrowField` / `inoutField` 用直接
  projection lambda（`\r => r.field` / 嵌套字段）借用 record 字段路径；`BorrowMut` 仿射不可复制、
  借用不可逃逸且回调内不能使用原 owner（`TC_BorrowOwnerUsed`），容器元素用 `withBorrowAt` /
  `inoutAt`（`MutArray` / `MutDynArray` / `Arena`），动态容器扩容 / 清空 / 释放 / 冻结不能在借用
  回调内发生（回调纯效应与 owner 使用检查在编译期拒绝）。借用契约只允许饱和直接调用；作为函数
  值、局部别名、部分应用或高阶实参等非直接使用会报 `TC_BorrowNonDirect`；回调 / 字段 selector
  形态不满足契约约束（例如更新意图回调或字段 selector 不是直接 lambda 投影）报
  `TC_BorrowCallbackShape`；借用视图被回调内嵌套 lambda / handler 子句 / 返回动作闭包捕获报
  `TC_BorrowCaptureEscape`。`Base.Container.Ref` 提供可复制、目标不可变的显式共享
  间接 `Ref a`（`new` / `get`）。借用采用词法作用域规则，不引入完整 lifetime/NLL。

## 声明与数据

- **闭合集合**：符号集、错误码、规则集用 enum；需要遍历时 `deriving (Enumerate)` 并用
  穷尽匹配消费。不要用字符串表达闭合集合。
- **定义与值**：`[package]` manifest 声明包；入口恒为 `apps/Main.vuna`；ad-hoc 单文件只有
  ad-hoc 上下文并自动获得 `Prelude`，`Base` 需显式 import。记录、class / 实例、参数化
  `deriving`、模式匹配与效应 handler 的完整规则以编译器类型检查和 `packages/compiler/lib`
  源码为准。
- **模块身份**：文件不写 `module` 声明，模块名只由路径与标准模块根（`lib/`、`apps/`、
  `tests/`）推导；相对路径各段必须是合法模块名段（`[A-Z][A-Za-z0-9_]*`），`lib/` 用裸名、
  `apps/` 加 `Apps.` 前缀、`tests/` 加 `Tests.` 前缀。任一路径段首字母小写、含非法字符或
  文件不在模块根内即为匿名模块：不可被导入，只能单文件 check 或作为 ad-hoc 入口；manifest
  声明的 app 入口即使在 `apps/` 模块根内也走入口语义。导出只用逐定义 `export` 与
  `export import` / `export module`；文件顶部、首个 import/声明之前的列 1 `-- |` doc block
  是模块文档。
- **结构记录（行式）**：`{ x : Int, y : Bool }` 是闭行 `Struct` 类型（`{ x : Int | r }` 写
  开行类型）；支持字面量 `{ x = 1, y = 2 }`、投影 `p.x`、更新 `{ p | x = 3 }` 与闭行模式
  `{ x = a, y = b }`。同名字段可简写为 `{ x, y }`（构造 / 更新 / 模式等价于 `x = x`），
  模式支持嵌套解构。字段按 label 规范排序；闭形状投影静态定位，开行投影由调用点计算
  字段偏移证据；字面量、更新与模式要求闭行。闭行与闭行按字段名集合和字段类型定义性相等
  精确匹配，缺字段或多字段直接报错；只有开行 `{ x : Int | r }` 通过行变量实例化接受额外
  字段。单字段结构类型作箭头参数时写 `({ x : Int }) -> ...`，裸 `{ x : Int } -> ...` 保持
  隐式 Pi binder。
- **显式参数域与 `Region` 索引**：`record` / `data` / `newtype` 的参数可写显式域（如
  `newtype STRef (s : Region) (a : Type)`），`effect` 参数也可写显式域（如
  `effect st (s : Region)`）；裸参数等价隐式 `Type` 参数。`Region` 是 Prelude 提供的
  不透明索引类型：无构造子、无运行时值、运行时擦除，与 `Type` 处于同一宇宙但不是同一个
  类型；`s : Region` 只能作为类型 / effect / 行的索引参数使用，不能当普通类型或构造值
  （违反报 `TC_RegionNotValue`）。值的 home region 不 outlive 目标 region（年轻 region 流向
  老 region，或未建立 outlives 关系的兄弟 region 混用）报 `TC_RegionOutlives`。
- **透明类型别名**：普通顶层类型层定义即透明别名（如 `Point : Type` +
  `Point = { x : Int, y : Bool }`，参数化如 `PointR : Row -> Type` +
  `PointR r = { x : Int | r }`），按定义性相等完全展开，不产生名义身份或构造子。效应行缩写
  同样就是普通顶层 `Row` 定义（如 `io : Row` + `io = [...]`），在箭头行 / `[...]` 里按集合
  并展开。
- **名义记录**：`record R where` + 缩进字段（字段语法）是名义身份，运行时是规范排序的
  `Struct` 值，可使用记录构造、投影、更新与模式语法。声明参数支持旧式裸参数（隐式 `Type`）
  与显式域 binder（如 `record Frame (slots : Nat) where`）；显式参数是擦除索引，字段类型
  可引用它，构造、投影、更新与模式保持索引。字段类型还可引用更早声明的字段值（依赖字段）：
  投影类型按前序字段代入，更新时后续字段按新值重新检查；依赖字段的记录不能自动派生
  `Show` / `Eq` / `Ord` / `Hashable`（`Selectors` 仍可生成依赖签名）。
- **ADT 命名字段**：`data` 构造子的显式负载可写一个 `@{ label : T, ... }` 字段组，隐式 /
  族参数仍用普通 Pi 放在前面（如 `Rect : @{ width : Int, height : Int } -> Shape`）。
  显式字段达到 4 个及以上的源码 `data` 构造子必须这样声明（`newtype` / `record` 与内部派生
  族不受影响）；少于 4 个字段可写命名字段或位置箭头。已声明命名字段的构造子，构造和模式都
  必须按名写：按名构造写 `Rect@{ width = w, height = h }`，顺序任意且必须给全；同名字段可简写
  为 `Rect@{ width, height }`（等价于 `width = width, height = height`）。按名模式写
  `Rect@{ width = w, .. }`（字段同样可简写），省略字段必须带尾部 `..`，`C@{ .. }` 只匹配构造子
  tag；命名字段模式支持嵌套解构。构造值和模式都降级为位置构造子 / `PCon`；标签只是构造子
  元数据，不提供 ADT 投影、更新或部分按名构造。`C { ... }` 仍表示把记录值作为位置参数传给 `C`。
- **`@` 命名附着**：`@` 只标记附着的名字 / 标签选择器，不是运算符：`name@pat` 给匹配值
  绑定名字，`C@{ ... }` 选择构造子字段（声明 / 构造 / 模式）；后缀 `(pat)@name` 与
  `_@name` 已删除。docstring 的 `@key` 是注释层元数据，`@vuna@...` / `@ir@...` 是编译器
  内部编码，均不属于表达式语法。
- **透明包装**：`newtype X = C T` 只表示显式透明单字段包装（零成本去装箱，可写
  `deriving via field`）；名义记录使用 `record`，`newtype` 不再承担记录字段语法。
- **Sigma 依赖对**：Prelude 提供 `Sigma a b`（`a : Type`，`b : a -> Type`）与投影 `fst` /
  `snd`；专用语法 `(x : A) ** B` 是依赖对类型（等价于 `Sigma A (\x => B)`），`(x ** y)`
  是值/模式构造。`p.fst` / `p.snd` 可用于 `Sigma` 投影；`**` 是保留语法符号。
- **控制流**：`if` 是 Bool 专用惰性条件快速路径（保留 IR switch / 标量优化），`case` 是通用
  穷尽模式匹配；两者都保留并在各遍历点显式接线，不互相展开。

## 容器与结构层

- **容器分层**：用户面通用容器在 `Base.Container`：`Sequence`（有序序列）、`Array`
  （不可变 dense 索引序列）、`Stack`、`Queue`（FIFO）、`Set`、`Map`，以及作用域内可变内联
  容器 `MutArray` / `MutDynArray` / `Arena`；构造子与存储布局不公开，操作顺序、复杂度与可变性
  契约写在各模块文档；需要遍历/转换时优先用折叠接口而不是解构表示。`HashMap` / `ArrayOps`
  是包内 `Internal` 存储实现，不跨包导出；作用域可变单元 `STRef s a` 与 `st` 一起在
  `Base.Effect.St`，owned 可变值 `Mut` 在 `Base.Mut`。`List` 保留为显式内部结构存储模块
  （`Base.Data.List`），不再经 `Prelude` / `Base` / `Base.Data` 门面作为通用容器导出。`[]` /
  `[x, y]` 是容器字面量，必须由目标类型定向解析为结构族或 `Collection` 实例，不做隐式默认；
  `::` 仍是结构构造/模式语法，不泛化为所有容器的前置协议。Map 使用独立的键值条目字面量
  `[:]` / `[k => v, ...]`，由目标类型按 `FromEntries` 协议收集，同键以最后的条目为准，不复用
  普通元素序列协议。`String.split` / `lines` 通过 `Collection` 按目标类型构造容器，`join` /
  `unlines` 接收任意 `Foldable` 容器。
- **业务结构层**：编译器 / 工具中的集合、索引、作用域等用领域 newtype 隐藏存储与构造子
  （如 `NameSet` / `NameIndex` / `IntIndex` / `IntSet` / `BindingEnv`），同包内按领域语义提供
  查找、插入、过滤、保序折叠与批量构造；消费方使用 `foldl` / `foldr` / `filter` 或
  `fromFoldable` / `fromFoldableLast`，不把内部 `Set` / `Map` / `List` 当作接口，也不在热路径
  先展开成 `List` 再二次遍历。`List` 只保留给确实需要归纳形状的数据模型、AST / IR / 诊断与
  CLI 输出边界，或工具查询的显式上下文快照；需要 `List` 输出时在消费边界物化，不在领域结构
  层暴露通用 `toList`。

## 类型错误优先

能用类型、枚举、穷尽匹配表达的不变量，不写成运行时测试或文档约定。

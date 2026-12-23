# 语言要点

- **依赖类型 + 双向精化**：类型层与值层分两个命名空间；类型位置只查类型表，值位置依次查
  值表与构造子。统一用编译器核心项求值器（`Compiler.Core`）做定义性相等检查。
- **效应显式化**：箭头行 `A ->{r} B` 是效应函数类型；空行 `{}` 与省略行都表示纯函数
  （`A -> B` ≡ `A ->{} B`，`() -> a` ≡ `() ->{} a`）。零参效应函数 `() ->{r} a` 与多参
  效应函数使用同一套箭头表示，调用/执行才发生效应。入口是 `main : () ->{r} a`；未处理的效应是
  类型错误，宿主能力行由入口或受控边界的隐藏 `runMain` 收口。
  用户代码通过 `Base.Effect.*` 标签与 handler 组合。
  `effect name(params)` 可声明 `fun` / `ctl` / `val` / `final ctl` 操作并生成结果索引操作族与
  sender；效应行可直接写 effect 名（`{console}`、`{state Int}`），解析到对应结果索引族与
  `EffLabel`，显式 `EffLabel <Op>` 仍作为底层写法保留（effect 名与某个操作 sender 同名时
  无法同时作为值名，仍写展开族名 `<Effect>Op`）。生成 sender 与具体效应函数默认闭行，
  只有真正转发未知效应的函数写开放尾 `| r`；调用点通过行推断与闭行提升适配更大的行。
  同时生成 per-op handler 记录类型 `<族名>Handler`，字段类型按 op kind 区分：`fun` / `val`
  不暴露续延（由 wrapper 尾恢复），`ctl` 带显式续延 `(结果类型 -> b) -> b`，`final ctl`
  直接给出答案且不可恢复。handler 的 `return` / op 子句与续延共享残余效应行，子句可以执行
  残余行里的效应，效果随 handler 结果传播。`handle` / `handler` 统一接受
  `fun` / `val` / `ctl` / `final ctl` 子句头，并与声明 op kind 交叉校验；子句种类不匹配报
  `TC_EffectClauseKindMismatch`。效应续延是一次性的（one-shot）：二次 resume 是错误，
  当前不支持多射续延与线性效应；native 只保留 direct 效应 lowering，无法静态证明的 handler
  形状在编译期报错拒绝。
  带箭头效应行的函数体按 direct style 检查：`let` 右值与纯表达式严格子位置（函数/构造子实参、
  `if` / `case` / 记录字段等）里的效应动作自动按求值顺序绑定，纯表达式自动提升到当前行；
  `() ->{r} a` 类型的形参是零参效应函数值，传给这类形参的实参不会被自动绑定执行。
  效应体的顺序组合只用 direct style 的 `let`；`do` / `<-` 只用于 Monad，效应动作不提供 do 语法。
  零参箭头行（`{r : Row} ->{F | r} B`）的体同样按 direct style 检查；局部无签名 λ 也会按体
  推断结果类型与箭头效应行，局部 `let` 绑定会把未解的类型与效应行元变量泛化成隐式参数。
  箭头行条目支持本地可变效应（如 `{mut | r}`）、参数化 effect（如 `{state Int}`）、也允许直接
  跟在隐式 Pi binder 后（如 `{r : Row} ->{F | r} B`）；带实例 tag 的条目是
  `EffTagged <Op> "tag"`；`effect` 生成的操作 sender 调用解析到期望效应行里该 op 族最近的
  活跃实例（行条目与词汇作用域由内向外）。同一 tag 不能在嵌套 handler 中重复安装
  （`TC_DuplicateEffectInstance`）。
  `mask @tag <action>` 在当前效应行里临时删去该 tag 的条目（body 只能使用同族的其他实例），
  结果行恢复原行。
- **纯度**：`() ->{} a` 是纯效应函数（与 `() -> a` 等价），普通纯计算不写 `()`；动作入口统一由
  隐藏的 `runMain` 在 entry 收口，源码不暴露 `runPure`。可变状态用 `mut` 空效应（无操作 /
  handler），由 `with*` 作用域关闭；宿主能力效应（`Base.Effect.HostSet.host` 集合）只由入口 /
  受控边界关闭。
- **闭合集合**：符号集、错误码、规则集用 enum；需要遍历时 `deriving (Enumerate)` 并用
  穷尽匹配消费。不要用字符串表达闭合集合。
- **定义与值**：`[package]` manifest 声明包；入口恒为 `apps/Main.vuna`；ad-hoc 单文件只有
  ad-hoc 上下文并自动获得 `Prelude`，`Base` 需显式 import。记录、class / 实例、参数化 `deriving`、
  模式匹配与效应 handler 的完整规则以编译器类型检查和 `packages/compiler/lib` 源码为准。
- **模块身份**：文件不写 `module` 声明，模块名只由路径与标准模块根（`lib/`、`apps/`、`tests/`）
  推导；相对路径各段必须是合法模块名段（`[A-Z][A-Za-z0-9_]*`），`lib/` 用裸名、`apps/` 加
  `Apps.` 前缀、`tests/` 加 `Tests.` 前缀。任一路径段首字母小写、含非法字符或文件不在模块根内
  即为匿名模块：不可被导入，只能单文件 check 或作为 ad-hoc 入口；manifest 声明的 app 入口即使
  在 `apps/` 模块根内也走入口语义。导出只用逐定义 `export` 与 `export import` / `export module`；
  文件顶部、首个 import/声明之前的列 1 `-- |` doc block 是模块文档。
- **结构记录**：`{ x : Int, y : Bool }` 是闭行 `Struct` 类型（`{ x : Int | r }` 写开行类型）；
  支持字面量 `{ x = 1, y = 2 }`、投影 `p.x`、更新 `{ p | x = 3 }` 与闭行模式
  `{ x = a, y = b }`。字段按 label 规范排序；闭形状投影静态定位，开行投影由调用点计算
  字段偏移证据；字面量、更新与模式要求闭行。`check` 位置允许闭行结构宽度子类型 coercion。
  单字段结构类型作箭头参数时写 `({ x : Int }) -> ...`，裸 `{ x : Int } -> ...` 保持隐式 Pi binder。
- **透明类型别名**：普通顶层类型层定义即透明别名（如 `Point : Type` + `Point = { x : Int, y : Bool }`，
  参数化如 `PointR : Row -> Type` + `PointR r = { x : Int | r }`），按定义性相等完全展开，
  不产生名义身份或构造子。效应行缩写同样就是普通顶层 `Row` 定义（如 `io : Row` + `io = [...]`），
  在箭头行 / `[...]` 里按集合并展开。
- **名义记录**：`record R where` + 缩进字段（字段语法）是名义身份，运行时是规范排序的
  `Struct` 值，可使用记录构造、投影、更新与模式语法。声明参数支持旧式裸参数（隐式 `Type`）
  与显式域 binder（如 `record Frame (slots : Nat) where`）；显式参数是擦除索引，字段类型
  可引用它，构造、投影、更新与模式保持索引。字段类型还可引用更早声明的字段值（依赖字段）：
  投影类型按前序字段代入，更新时后续字段按新值重新检查；依赖字段的记录不能自动派生
  `Show` / `Eq` / `Ord` / `Hashable`（`Selectors` 仍可生成依赖签名）。
- **透明包装**：`newtype X = C T` 只表示显式透明单字段包装（零成本去装箱，可写
  `deriving via field`）；名义记录使用 `record`，`newtype` 不再承担记录字段语法。
- **Sigma 依赖对**：Prelude 提供 `Sigma a b`（`a : Type`，`b : a -> Type`）与投影 `fst` / `snd`；
  专用语法 `(x : A) ** B` 是依赖对类型（等价于 `Sigma A (\x => B)`），`(x ** y)` 是值/模式构造。
  `p.fst` / `p.snd` 可用于 `Sigma` 投影；`**` 是保留语法符号。
- **类型错误优先**：能用类型、枚举、穷尽匹配表达的不变量，不写成运行时测试或文档约定。

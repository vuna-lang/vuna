# 效应：Eff 动作、handler 与宿主层

本页写 vuna 唯一的动作类型 `Eff r a`、行与标签、`perform` / `handle` 的降级、运行时续延、
效应标签库、可变数据与宿主失败收口。纯效应 monad（`Base.Effect.Pure.*`）见
[stdlib-data.md](stdlib-data.md)；宿主原语的逐条签名与核心求值边界见 [primitives.md](primitives.md)；
线性续延的类型规则见 [types.md](types.md)。箭头行支持闭行与开行尾（见「箭头效应行」）；
行的位置固定在箭头链的最后一个箭头，余域因此是 `Eff` 动作；按箭头行的调用点效应推断仍是
已决取舍 [`DEC-koka-effects`](../../decisions.md) 的方向，尚未实现。

## 动作类型与入口

| 项             | 值                                                                                                                                                                                                                                                                            |
| -------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 用户面动作类型 | `Eff : Row -> Type -> Type`（`Core` 的 data；行是 Type-1 擦除索引）                                                                                                                                                                                                           |
| 表示           | 运行时就是 thunk：`MkEff : (EffUnit -> a) -> Eff r a` 不分配包装（native / wasm 的构造子与 `case` 按恒等展开）；`MkEff` 不导出                                                                                                                                                |
| main 入口      | `main : Eff r a`，或单参数 `Unit` 函数 `main : () ->{r} a`（内建宿主标签由 entry 预装 handler）；入口生成 `runMain` 调用（内建 handler 已折叠进行）                                                                                                                           |
| 执行           | `runPure : Eff [] a -> a`（纯动作，行必须 Nil）；`runMain`（`Core` 导出，只有 entry 生成的代码调用）执行折叠后带 `HostOp` 的动作。两者运行时都是 `runThunk` 应用 dummy 令牌                                                                                                   |
| 行             | `Row` / `(::)` / `Nil`；条目身份是条目类型（`EffLabel f` 是默认实例的 kind-lift，`EffTagged f "tag"` 是带实例 tag 的条目）；行是集合，`rowExtend` 是并集、`rowRestrict` 是集合差（`HostOp` 不归约），运行时按 key 路由（默认实例 key = op 族规范名，带 tag 的是 `canon@tag`） |

- **`main : Eff [] a` 的行检查在类型期**：entry 处仍有未处理行报 `TC_UnhandledEffects`；核心
  求值路径遇到动作入口报 `[CG_InterpCannotExecuteEffects]`（纯核心求值器只跑纯 main）。
- **入口形状**：`main : Eff r a` 与单参数 `Unit` 函数 `() ->{r} a` 都是入口。箭头行落在余域上
  （`() -> Eff r a`；显式空行 `() ->{} a` 就是普通箭头 `() -> a`），所以行检查与结果展示都落在
  余域。函数的定义 arity 是 1，而 IR 入口与 native / wasm 只接受零参入口：Elab 收尾合成零参
  定义 `@vuna@main_entry = main MkUnit` 并把入口名指向它，下游看到的仍是「零参、类型是入口结果
  类型」的定义。其它 Pi 形状（多个参数、domain 不是 `Unit`）报 `TC_MainEntryUnsupported`；
  剥掉动作层后余域仍是函数类型（`main : Eff r (a -> b)`）报 `TC_MainArity`。
- **`io` 是行缩写**：`Base.Effect.Io` 的 `io` 是七个内建宿主家族的集合，所以入口写成
  `main : () ->{io} ()`（等价于把 `ConsoleOp` / `FsOp` / `ClockOp` / `EnvOp` / `ProcessOp` /
  `StdinOp` / `TtyOp` 都写进行）。行缩写只是 `Row` 类型的名字，见「行缩写」。
- **`Eff []` 表示纯**：求值不观察也不改变外部世界（发散与不变式破坏不计）。宿主交互只能出现
  在 `HostOp` 行里（`HostOp` 在 `Core`，关闭器在 `Base.Effect.Host`），宿主原语的类型固定为
  `Eff [HostOp] a`，`rowRestrict` 不对 `HostOp` 归约；确定性的内部可变状态经 `MutOp` 标记行表达
  （`with*` 关闭），所以 `Eff []` 里读不到任何可变句柄。
- **信任入口只有两个**：`Core.runEff : {r : Row} -> Eff r a -> a`（任意行，供库内 handler /
  `bracket` 实现）与 `Base.Effect.Host.runHost : Eff [HostOp] a -> a`（只接受宿主行）。
  `hostSync` 把宿主原语放回任意行；`dropEffHead` 对行首条目做结构性删除（标记关闭与
  `hostSync` 的实现）。这些名字只允许出现在 base 内（`checks.eff-boundary` 把
  `dropEffHead` 与 `runEff` / `runHost` / `hostSync` 一起守）。
- **代数**：`Monad (Eff r)` / `Applicative` / `Functor` 实例已内建（`Core` 声明
  `instance Monad (Eff r)`，实例方法直接构造私有 `MkEff`）；用户用 `pure` / `do` / `>>=` /
  `fmap`，动作的构造入口只有这些实例方法，不提供 `bindEff` / `pureEff` 专用组合子。
- **错误报告**：没有异常 / handler 层之外的语言级异常；未捕获的宿主异常由生成的 main 钩子
  统一报告为 `vuna: runtime error: ...` + 位置帧 + exit 2。`log!` / `dbgShow` / `assert` /
  `todo` 是语言级调试构造，不参与效应系统。

## 行与标签

- `Row` 是 Type-1 数据，是**条目集合 + 尾**：`Nil` 是空行，
  `(::) : Type -> Row -> Row` 是「条目 + 尾行」。行只是擦除索引，不进入运行时值。
- **条目身份 = 条目类型本身**：效应行没有独立的 label 命名空间。`EffLabel f` 只是
  kind-lift（`f : Type -> Type` 不是 `Type`），把 op 族包成行条目；`MutOp` 这类本身
  就是 `Type` 的标记直接作条目。用户写 `Eff [ConsoleOp, FooOp Nat]`。
- **实例 tag**：需要同一 op 族的多个独立 handler 时，用类型级 tag 区分的条目
  `EffTagged f "mock"`（`f` 仍是 op 族）。默认实例（不标注）仍是 `EffLabel f`，没有 tag；
  显式 tag 用 `perform @mock` / `with @mock` / `handler @mock` 写。tag 是闭合的类型级字符串，
  由 Elab 按同一处构造条目与运行时 key，用户不写 `EffTagged`。
- **行是无序集合**：`[A, B]` 与 `[B, A]` 定义性相等；重复条目等价于一个
  （`rowExtend` 是集合并、`rowRestrict` 删除所有相等条目）。行字面量里写重复条目不是新能力：
  没有实例名，派发只按 key；需要多份独立状态 / 多套 handler 时用不同的参数化族或
  类型级 tag，不用 String。
- **每族一个实例**：同一参数化的 op 族在行里只算一个条目；派发只按 key（sender 与
  handler 约定的路由名）。
- **能力标记**：`MutOp : Type`（本地可变）以裸条目 `MutOp :: r` 出现；`HostOp : Type -> Type`
  （宿主行）以 `EffLabel HostOp` 出现。二者都没有操作与 handler，不是用户可解释的效应族。
- **op 族以结果类型收尾**：`<Op> : params… -> Type -> Type`，`perform o` 的结果类型就是
  op 的索引。scope 族的 `Try` 字段是 `Scoped a`（标签是普通 `EffLabel ExnOp`）。
- **列表字面量**按期望族展开（规则见 [language.md](language.md)）；在**期望 kind 为 `Row`**
  的位置 `[Fetch]` 展开为 `EffLabel Fetch :: Nil`，`[]` 展开为 `Core.Row.Nil`，裸标签包成
  `EffLabel`。
- **行字面量只写效应族**：`@` 在表达式位置没有实例名含义（只剩 pattern as-pattern）；行里只有效应族本身。

### 行缩写（`alias`）

`alias <名> = <e1, e2, …>` 给一行条目起名字。它就是**零参的 `Row` 定义**（透明、无运行时
表示）：加载期降级成 `名 : Row` 与 `名 = [e1, e2, …]`，效应行里把它当行值用。

| 写法                    | 展开                                                   |
| ----------------------- | ------------------------------------------------------ |
| `alias c = <ConsoleOp>` | `c : Row`、`c = [ConsoleOp]`                           |
| `Eff [c, FsOp] a`       | `Eff (rowExtend c (EffLabel FsOp :: Nil)) a`（集合并） |
| `a ->{c, FsOp} b`       | `a -> Eff (rowExtend c (EffLabel FsOp :: Nil)) b`      |
| `a ->{c \| e} b`        | `a -> Eff (rowExtend c e) b`（并完接开行尾）           |

- **条目是行值就并，不是就包 `EffLabel`**：判据是那个名字的签名就是 `Row` 本身，所以行缩写
  可以嵌行缩写，重复条目折叠成一个；`EffLabel f` 显式写的条目照旧是单个条目。
- **两侧都成立的位置**：行字面量（`Eff [...]` 与箭头行 `->{...}`）；行缩写自身也只写在
  这些位置。`Eff io a`（裸名当行）**不支持**——它要求识别「`Eff` 的第二实参是行」，容易误伤
  普通应用。
- **跨模块**：行缩写的定义体随接口（`cachedDefs`）走，和普通定义一样可见，所以另一个包把
  `io` 写进签名后仍能归约成具体条目（不需要单独的别名段）。
- **顺序**：行缩写要在**使用它的签名**之前定义。行在类型里是 `rowExtend` 应用，入口行检查 /
  行合一需要把它归约成条目；同一模块里靠前的定义体已在归约表里，靠后的还不在。
- **v1 边界**：别名只收闭行（`<a, b>`），没有参数化别名（`alias s(x) = <StateOp x>`）也没有
  尾参数（`alias io(e) = <console \| e>`）；这两类等 tag / 参数化效应一起看。

### 行的定义性相等

行不走通用的构造子逐位比较（`Conv.convRowsFuel`）：先把行 force 成
「条目 + 尾」（`Core/Eval.rowShapeOf`，条目保持书写顺序），再按集合匹配。

| 两侧尾部              | 规则                                                                                                                  |
| --------------------- | --------------------------------------------------------------------------------------------------------------------- |
| 闭 + 闭               | 共享条目逐条合一；两边都不能有剩余                                                                                    |
| 开 + 闭               | 开侧不能有剩余；闭侧剩余整体解给行变量                                                                                |
| 开 + 开，一侧无剩余   | 另一侧剩余接到自己的尾上再合一（集合语义）                                                                            |
| 开 + 开，两边都有剩余 | 两条尾都是未解元变量：造一个 fresh 共享尾（各自吸收对方剩余 + `fresh`）；任一侧是刚性行时不匹配（不替刚性行发明条目） |

- 条目用 `conv` 判等（参数化标签按定义性相等匹配），共享条目先合一；行变量求解沿用
  `solveMeta` 的 occurs 与作用域检查。
- **fresh 共享尾**：`Sols.solsNext` 分配编号并登记创建深度；`ecPutSolsOf` 把编号与深度
  段表随解表一起回写，后续 `newMeta` 不会撞号。刚性行尾不参与这条规则。
- **快路径**：书写顺序相同、长度相同的行按位逐条合一，命中时不做去重与集合匹配。
- **去重只在集合匹配路径做**：条目含未解 meta 时不参与去重（标签未定时不合并）。
- 行仍是擦除索引；删除 / 拼接的归约在 `Core/Eval`（`rowRestrictReduce` / `extendReduce`），
  只决定类型层结果，不产生运行时值。

### 箭头效应行

类型位置可以给箭头写效应行：`a ->{F, G} b`。行写在**箭头链的最后一个箭头**上，语义是
把该箭头的余域换成 `Eff r 余域`：

| 写法             | 精化结果                                                    |
| ---------------- | ----------------------------------------------------------- |
| `a ->{F, G} b`   | `a -> Eff (EffLabel F :: EffLabel G :: Nil) b`              |
| `a ->{} b`       | `a -> b`（显式空行，没有 `Eff` 层）                         |
| `a ->{F \| e} b` | `a -> Eff (EffLabel F :: e) b`                              |
| `a ->{ \| e} b`  | `a -> Eff e b`                                              |
| `a ->{e} b`      | `a -> Eff (EffLabel e :: Nil) b`（条目是名叫 `e` 的效应族） |
| `a ->{io} b`     | `a -> Eff (rowExtend io Nil) b`（条目是行值，按集合并展开） |
| `a -> b ->{F} c` | `a -> (b -> Eff (EffLabel F :: Nil) c)`                     |

- 定义体因此就是普通的 `Eff` 动作体：`do` / `perform` 照旧，`f : A ->{F} B` 的体按
  `Eff F B` 检查（实际行闭合且 ⊆ 声明行）。非空行下的纯体（`f x = x`）由纯体提升包成
  `MkEff (\_ => 体)`（运行时即 `pure`）。
- 行只能写在最后一个箭头上。括号不留在 AST 里，`a ->{r} (b -> c)` 与 `a ->{r} b -> c`
  是同一棵树，行的余域本身还是箭头时报 `TC_EffectArrowPlacement`，要写成
  `a -> b ->{r} c`。显式空行 `{}` 不产生动作层，也不参与位置检查。
- 具名 Pi binder（`(x : A) -> B`）不写行；返回值是函数时行写在对应的匿名箭头上。
- 行表达式与行字面量同形：条目按 `Row` 展开，裸族名包成 `EffLabel f`。
- 尾是行变量，必须能当 `Row` 用；签名里自由写出的尾变量与其它自由类型变量一样**隐式量化**
  （`a`、`b` 的同一路径），kind 取 `Row` 而不是 `Type`。尾写成非 `Row` 的值时按定义性相等
  报现有 `TC_TypeMismatch`（`expected Core.Row`）。
- 行按集合语义合一。行多态的箭头在调用点由隐式参数实例化尾：
  `A ->{F | e} B` 的值可以直接用在期望 `A ->{F} B` 或 `A ->{F, G | e'} B` 的位置。
- 行不落进 `TPi` 的 row 字段（那里保持空行）；动作层由余域的 `Eff` 承担。按箭头行的
  调用点效应推断与子效应规则仍未实现（gh#1154）。

### 效应成员

签名直接写行表达式，不再有成员证明：`consolePrint : {r : Row} -> String -> Eff (EffLabel ConsoleOp :: r) Nat`。
调用点的行与签名行按集合合一（`EffLabel ConsoleOp` 在期望位置，尾部由实际行补齐），
不需要隐式证明 binder。

## `perform` 与 `handle`

| 写法                                          | 降级目标                                                                                                                                                                            |
| --------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `perform (Print s)`                           | `Base.Effect.Core.performCoreLabel "<op族规范名>" (sigFn (\i => ConsoleOp i)) (Print s)`；标签 = `EffLabel (sigOf sig)`，key = op 族规范名，结果类型 = op 的索引                    |
| `perform @mock (Print s)`                     | `Base.Effect.Core.performCoreTagged (EffTagged ConsoleOp "mock") "<op族规范名>@mock" (sigFn …) (Print s)`；标签 = `EffTagged (sigOf sig) "mock"`，key = `canon@tag`                 |
| `handle comp { return x -> e1  C p k -> e2 }` | `Base.Effect.Core.handleWithLabel "<op族规范名>" (sigFn (\i => <Op> <族参数洞…> i)) comp (\x => e1) (\i, o, k => case o of { C p => e2 })`；comp 的行首就是被处理条目，结果行是尾行 |
| `handle`（comp 行多态）                       | `Base.Effect.Core.handleWithAtLabel "<op族规范名>" sig comp ret opH`；comp 的行首就是被处理的条目，结果行是剩下的 `er`                                                              |
| `with` 子句块                                 | 同 `handle`：合成 `@vuna@with` 标记，Elab 重写成 `handle` 标记（`ret` 恒等）后按 comp 形态选 `handleWithLabel` / `handleWithAtLabel`；`body` 是同一 do 块的剩余语句                 |
| `with @mock` 子句块                           | 同上，重写成 `@vuna@handle@tag` 后选 `handleWithTagged` / `handleWithAtTagged`；条目 = `EffTagged (sigOf sig) "mock"`，key = `canon@mock`                                           |
| `handler <子句块>`                            | `\comp -> handle comp { … }`：Elab 把 `@vuna@handler [ret, opH]` 重写成 `\comp -> @vuna@handle [comp, ret, opH]`，降级与 `handle` 相同                                              |
| `handler @mock` + 子句块                      | 同上，重写成 `\comp -> @vuna@handle@tag ["mock", comp, ret, opH]`，降级到 tagged 版本                                                                                               |
| `with <handler>`                              | 普通应用 `handler body`：Elab 把 `@vuna@with@h [h, body]` 重写成 `EApp h [body]`                                                                                                    |
| `[ConsoleOp]`                                 | `EffLabel ConsoleOp :: Nil`                                                                                                                                                         |
| `[FooOp Nat]`                                 | `EffLabel (FooOp Nat) :: Nil`                                                                                                                                                       |

`handle` 块的 clause 形状：

```vuna
handle comp {
  return x -> retFn            -- 可省略；省略时 ret = \x => x
  Ctor pats k -> body          -- \i, o, k => case o of { Ctor pats => body }
}
```

- 合成 λ 的第一个参数是结果索引（隐式擦除），第二个是 op，第三个是续延 `k`：alt 的 pattern
  **只含构造子实参**，不补通配；`k` 的类型就是该构造子的结果索引（`Ctor pats` 的索引），以
  依赖匹配按构造子索引收窄。同一 handle 块的所有 op 子句共用一个续延 binder 名
  （`PS_HandleContinuationNameMismatch`），续延是 ω。
- `handleWithLabel` / `handleWithAtLabel` 的 handler 类型显式写成
  `(i : Type) -> (o : sigOf sig i) -> (i -> b) -> b`，这是 `handleCore` 的裸
  `h : Type` 做不到的（否则 clause 里的 `case o of ...` 拿不到族、`k` 拿不到续延域）。
  `sig` 是**擦除量**（类型级函数不能作显式类型实参）。
- **参数化 op 族**（State / Reader 的 `k = 1`，Console 等 `k = 0`）：标签 =
  `EffLabel (<Op> <params…>)`，降级点按 `k` 给族参数补洞；结果索引由构造子匹配收窄。
- **op 族从 clause 构造子推断**：所有 clause 头构造子必须同族（`TC_HandleClauseFamilyMismatch`），
  族名不需要显式写出；显式参数不是类型的族报 `TC_HandleFamilyUnsupported`。
- **子句必须穷尽**该 op 族（合成 case 走普通覆盖检查，缺一个构造子即 `TC_NotExhaustive`）。
- **行多态 comp**（`handle (pure e) { … }`、内联 do 块）：降级到
  `handleWithAtLabel` / `handleWithLabel`：comp 的行定成 `EffLabel e :: er`（集合语义下
  “行首”只是一种书写），结果行就是 `er`。
- **语法编码**：`perform` / `handle` / `with` 不新增 `Expr` 构造子，用保留名标记
  `@vuna@perform` / `@vuna@handle` / `@vuna@with` 编码（`@vuna@handle@noret` 是「没有
  return 子句」的 ret 位哨兵）；带实例 tag 的形态用 `@vuna@perform@tag` /
  `@vuna@with@tag` / `@vuna@handler@tag`，`with` / `handler` 再重写成内部合成的
  `@vuna@handle@tag`。Elab 按标记降级，`exprSpan`、Fmt、Index、LSP 的结构遍历按标记处理。
- **`comp` 的形态**：`comp` 是裸标识符且紧跟 `{` 时按 handle 块解析；其它形态（应用、do 块、
  记录字面量）在源里建议加括号，`fmt` 回渲染时自动补（`renderHandleCompGo`）。`return` 不是
  全局关键字，只在 handle 子句头按标识符识别（位置 / 重复由 `PS_HandleReturnMisplaced` 覆盖）。
- **`performCoreLabel` 的签名形状**：`(key : String) -> (0 sig : EffSig) ->
{r} -> {i : Type} -> (o : sigOf sig i) -> Eff (EffLabel (sigOf sig) :: r) i`；
  `handleWithLabel` 的输入行首就是被处理条目、结果行是尾行；`comp` 放在 `ret` / `opH` 之前，
  先由 comp 解出 `a`，避免 handler 体里的字面量先默认成 `Int`。
- **降级实现约束**：`perform` 的降级锁进 `inferEFuel`，不新增会调用它的顶层函数（给精化器
  的互递归 SCC 加节点会让终止性检查从秒级涨到分钟级）；纯辅助抽成**不递归**的顶层函数是安全
  的。`inferEFuelHint` 有独立 `EApp` 分支，必须先拦标记。`with` 的重写
  （`withOperand`）同样内联在 `inferEFuel` / `checkEFuel` / `inferEFuelHint` 的标记分派之前，
  改写后按 `fuel - 1` 回到同一个函数。
- **base 的 key 配对**：`perform` 与 `handle` 的 key 都是 op 族规范名，二者配对；base 的
  sender / handler 用固定短 key（`"console"` / `"fs"` …）配对，不与语法交叉，所以参数化族的
  语法夹具用 `perform` 写程序。
- **实例 tag 的 key 与条目**：带 tag 的 `perform` / `handle` 在**同一处**由 Elab 生成
  `canon@tag`；条目是 `EffTagged (sigOf sig) "tag"`，作为擦除实参传给
  `performCoreTagged` / `handleWithTagged` / `handleWithAtTagged`（实参顺序
  `[entry, key, sig, comp, ret, opH]`）。标签字符集是小写标识符；`@` 只在
  `perform` / `with` / `handler` 之后有实例名含义。
- **重复安装同一 tag**：行是集合，内层 handler 删除条目后，尾行仍可再次包含同一 entry，
  所以重复安装**不会**被行合一拒绝；两次安装都能通过检查，运行时由最内层帧应答同一 key。
  需要拒绝重复实例时用 `TC_DuplicateEffectInstance`（与 `mask` 一起排期），当前不报。
- **参数化族的字面量边界**：`perform Put 1` 里字面量先按 Numeric 默认成 `Int`，而行的标签是
  `FooOp Nat` 时行合一无法把 `?s` 解成 `Nat`；写 `oneN : Nat` 后
  `perform Put oneN` 正常。

### `with` 作用域 handler

`with` 是**do 块语句**：它处理同一 do 块里**它之后**的语句，作用域在块的末尾结束。
写在其它位置报 `PS_WithOutsideDo`。

```vuna
prog : Eff [] Nat
prog =
  do
    with
      fun Print s -> natFromInt (strLength s)   -- 尾恢复：子句体是 op 的结果值
      ctl EPrint s k -> k 4                     -- 显式续延
    a <- perform (Print "abcd")
    b <- perform (EPrint "oops")
    pure (a + natFromInt b)
```

- **子句头写构造子**（`Print` / `EPrint` / `ThrowExn`），与 `handle` 一致：`effect` 声明的
  op 名（`print`）与构造子（`Print`）是两个名字，`with` 认构造子。
- 子句与 `with` **同行**写一条，或换行后**同列**写多条；子句块缩进不足报
  `PS_WithClauseNotIndented`。`with` 之后块里没有语句报 `PS_WithNeedsBody`。
- `fun` 子句体是 op 的**结果值**，降级成 `k expr`（续延由 `with` 合成，名字是
  `@vuna@handle@k`）；要在恢复前再执行效应，写 `ctl`。
- `fun` 的恢复值是**确定的**结果索引（`Print : String -> ConsoleOp Nat`）。结果索引是
  构造子自己的类型变量时（`ThrowExn : {a} -> String -> ExnOp a`）没有确定的恢复值类型，
  这类 op 只能用 `ctl`。
- `ctl` 的续延名写在模式**末尾**（与 `handle` 的 `C p k ->` 同一写法）；同一个 `with` 的
  所有 `ctl` 子句必须用同一个名字，否则 `PS_HandleContinuationNameMismatch`。子句体可以
  不用续延名（不恢复 = 丢弃续延）。
- 子句仍然**必须穷尽**该 op 族（`TC_NotExhaustive`）、**必须同族**
  （`TC_HandleClauseFamilyMismatch`）：`with` 一次处理整个族。
- **没有 `return` 子句**：v1 的 ret 是恒等（`\x => x`），正常返回的值原样进答案。
- **实例 tag**：`with @mock` + 子句块安装 `EffTagged F "mock"` 实例；之后的 `perform @mock`
  发送到它，未标注的 `perform` 仍走默认实例。`with @mock` 之后必须是子句块（不是一等值）；
  `with <handler>` 的写法不变。tag 只接受小写标识符，`@` 后缺 tag 报 `PS_ExpectedToken`。
- **降级**：parser 合成 `EApp (EVar "@vuna@with") [opH, body]`，`opH` 与 `handle` 的合成
  op λ 完全同形，`body` 是剩余语句的 `EDo`；Elab 把整条标记重写成
  `EApp (EVar "@vuna@handle") [body, @vuna@handle@noret, opH]` 后走现有 handle 路径，
  名字解析 / 穷尽性 / 族一致性 / 行删除 / lowering / 运行时全部复用。带 tag 的写法合成
  `@vuna@with@tag [tag, opH, body]`，重写成 `@vuna@handle@tag [tag, body, noret, opH]`。
- **key 配对**：与 `handle` 相同，`with` 的 key 是 op 族规范名，因此被 `with` 处理的动作要用
  `perform` 发送；`consolePrint` 这类 base sender 用的是短 key（`"console"`），只与 base 的
  handler 配对。
- **边界**：`with` 语句本身没有 `return` 子句，答案类型与 comp 的结果类型一致；需要改答案类型
  或要把 handler 当值传出去时用 `handler` 一等值（见下节）。

### `handler` 一等值

`handler` 是**表达式**：它读一个子句块，产出一个 handler 值，可以绑定一次、多处使用。

```vuna
mockConsole : {r : Row} -> Eff (EffLabel ConsoleOp :: r) a -> Eff r a
mockConsole =
  handler
    fun Print s -> natFromInt (strLength s)
    fun EPrint s -> 0

main : Eff [] Int
main =
  do
    with mockConsole
    n <- perform (Print "abcd")
    pure (natToInt n)
```

- **子句语法与 `with` 相同**：`fun C p1 .. pn -> e` / `ctl C p1 .. pn k -> e`，子句头写构造子，
  必须同族（`TC_HandleClauseFamilyMismatch`）且穷尽该族（`TC_NotExhaustive`）。子句块必须
  换行，列上比所在块更深（与 `handle` 的 `{ … }` 同一口径）；`handler` 后没有 op 子句报
  `PS_HandleNeedsOpClause`。
- **可选 `return` 子句**写在子句块最前（`return x -> e`），与 `handle` 的 `return` 同一写法；
  它决定答案类型，因此 handler 的答案类型可以不同于 comp 的结果类型
  （例如 `Eff (EffLabel ExnOp :: r) a -> Eff r (Result a)`）。省略时 `ret` 是恒等。
- **类型是普通函数类型** `Eff (EffLabel F :: r) a -> Eff r b`：隐式的 `r` / `a` / `b` 在
  使用点（或签名）实例化，所以 handler 是**普通值**，不是 rank-2 多态值——传参、放进记录、
  返回都给普通函数规则。行的类型变量与其它签名一样要写成 `{r : Row} ->`（自由小写名的
  自动量化给 `Type` 种类）。
- **表示**：parser 合成 `EApp (EVar "@vuna@handler") [ret, opH]`，`opH` 与 `handle` 的合成
  op λ 同形；Elab 重写成 `\comp -> @vuna@handle [comp, ret, opH]`，即 `handleWith*` 的
  部分应用。族 / 穷尽性 / 行删除 / lowering / 运行时全部复用 `handle` 路径。
- **`handler @tag`**：`handler @mock` + 子句块产出带 tag 的 handler 值，类型是
  `Eff (EffTagged F "mock" :: r) a -> Eff r b`。parser 合成
  `@vuna@handler@tag [tag, ret, opH]`，Elab 重写成 `\comp -> @vuna@handle@tag [tag, comp, ret, opH]`，
  与未标注的 `handler` 共用后续路径。
- **`with <handler>`**：`with` 之后不是 `fun` / `ctl` 时按**同一行的表达式**解析，body 仍是
  同一 do 块里它之后的语句，语义就是 `handler body`（普通应用）。parser 合成
  `EApp (EVar "@vuna@with@h") [h, body]`，Elab 重写成 `EApp h [body]`。作用域子句形式
  `with fun …` 保持不变；`with handler` 直接跟子句块也成立（`handler` 是表达式）。
- **签名边界**：`handler` 重写成 `\comp -> …`，在没有期望类型的位置与匿名 λ 同一限制：
  `let` 绑定 / 无签名顶层绑定报 `TC_LambdaNoSignature`。给绑定写签名，或在使用点提供
  期望类型（函数参数位置即可）。

## `effect` 声明

`effect <name>` 在缩进块里逐行声明操作，操作种类词是 `fun`：

```vuna
effect console
  fun print : String -> Nat
  fun eprint : String -> Int
  fun now : Int
```

展开（`Loader.Effects`，在名字解析之前完成）生成一族 `data` 与每个操作的 sender：

| 生成物 | 形态                                                                                                                                                   |
| ------ | ------------------------------------------------------------------------------------------------------------------------------------------------------ |
| op 族  | `ConsoleOp : Type -> Type`（名字 = 效果名首字母大写 + `Op`）                                                                                           |
| 构造子 | 操作名首字母大写：`Print : String -> ConsoleOp Nat`、`Eprint : String -> ConsoleOp Int`、`Now : ConsoleOp Int`                                         |
| sender | 操作名本身：`print : {r : Row} -> String -> Eff (EffLabel ConsoleOp :: r) Nat`，体是 `sendCore (EffLabel ConsoleOp) "<ConsoleOp 的规范名>" (Print x0)` |

- 操作类型按前导箭头拆参数与结果：`A -> B -> R` 生成 `A -> B -> <族> R`；没有箭头的
  `Int` 生成零参构造子与 `Eff r Int` 的 sender。
- 构造子是普通的 op 族构造子，`handle comp { Print s k -> ... }` 原样可用；sender 与
  `handle` 用同一个 key（op 族的规范名，`handle` 的降级口径），所以同一模块内成对出现。
- sender 体调用 `Base.Effect.Core.sendCore`：声明 `effect` 的模块需要有它可见
  （`import Base.Effect.Core`）。
- `export effect <name>` 导出展开后的族、构造子与 sender；普通声明位的 `effect` 与
  `data` 一样按模块默认私有处理。
- 当前不支持：`ctl` 操作（控制操作）与带类型参数的 `effect ask(a)`。两者都在展开时报
  `TC_EffectDeclUnsupported`，错误位置是整条 `effect` 声明。操作块的行首列必须与首条操作
  对齐，否则报 `PS_UnexpectedIndentInEffect`。

## 表示：不透明擦除值

当前表示是**结果索引的效应行**：`Eff r a` 是擦除后的 thunk；op 族以结果类型为最后索引
（`ConsoleOp : Type -> Type`），handler 形如
`(i : Type) -> (o : f i) -> (i -> b) -> b`，续延域就是该 op 的结果索引。结果索引是擦除量，
codegen 按类型头判定不透明（`Elab.Meta.valueOpaqueScoped`），所以 `k` 不会被单态化成
某个分支的索引。

运行时类型不可命名时用「不透明值 + 恒等 cast」表示：data 字段存后端的一个值槽，构造子实参与
binder 使用点是恒等 `IrCast` / `prim_erase`。判据是 `Elab.Meta.valueOpaqueScoped`（精化与
代码生成同源），两侧入口与边界见 [elaboration.md](../compiler/elaboration.md)「擦除」。cast
对定义性相等、正规化与核心求值透明，也不放大线性值的使用。

## 运行时核心

**开放行 + 单实例效应族 + 一阶效应**。`Eff` 是抽象动作，控制由续延捕获：native 走堆上 handler
帧（direct lowering），wasm 与回退路径走 `Base.Effect.Core` 的库机器（`Control` 循环 + 帧链）。
`perform` 按整数 keyId 找最近帧，`handle` 安装帧，`self` 在当前帧上重装同一层 handler
（`handleScoped` / `handleSelf`）。opH 执行期间同 keyId 的 send 跳过当前帧（self-masking），
resume 清掩码；非尾 resume 在子句余下部分重新戴上掩码。

`bracket` / `finally` 的 release 登记在每纤程 cleanup 栈上，所以非 `Exn` abort 也会执行。
续延是一次性（resume 两次运行期拒绝）；未处理操作报 `vuna: runtime error: unhandled effect`
并 exit 2。核心求值路径不执行运行时效应。隐藏原语与 `effectId` 公式见
`Base.Effect.Core` / `Ir.EffectDispatch`。

## 效应模块

每个族是一个模块：`Base.Effect.Console` / `Fs` / `Clock` / `Env` / `Process` / `Stdin` / `Tty`，
外加标记 `MutOp`、错误族 `Error` / `ScopedError`，以及 `Base.Container.Mut*`（见「可变数据」）。
标签、sender 与 handler 的全集用 `vuna-dev api Base.Effect.<模块>` 查；语义要点：

| 模块                | 标签                                             | 收口与要点                                                                                                                                                                       |
| ------------------- | ------------------------------------------------ | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Console             | `ConsoleOp`（Print / EPrint）                    | `runConsoleHost`（entry）/ `runConsoleEff`；写失败（EPIPE 等）返回 0，不崩进程                                                                                                   |
| Fs                  | `FsOp`（读写 / 目录 / 元数据）                   | entry → `@vuna@host@try*` + 状态槽；失败抛 `FsErrorOp`，`runFsError` 收 `Result`；`fsFileSize` / `fsFileMtime` 是 `Maybe`                                                        |
| Clock               | `ClockOp`（Now / SleepMicros）                   | `runClockHost` / `runClockEff`                                                                                                                                                   |
| Env                 | `EnvOp`（GetEnv / GetCwd / ExecPath / RealPath） | `runEnvHost` / `runEnvEff`；wasm 的 `realPath` 恒等                                                                                                                              |
| Process             | `ProcessOp`（Self* / Child*）                    | `runProcessHost`（`SelfExit` 真实退出）；启动失败抛 `ProcessErrorOp`，`runProcessResult` 收 `Result`；非零退出码是**值**，`ChildRead` 用 `ChildReadResult` 区分数据 / EOF / 超时 |
| Stdin / Tty         | `StdinOp` / `TtyOp`                              | `runStdinHost` / `runTtyHost`（wasm `isTty` 恒 False）                                                                                                                           |
| MutOp               | `MutOp`（空标记）                                | 无操作 / 无 handler；`with*` 用 `dropEffHead` 关闭                                                                                                                               |
| Error / ScopedError | `ErrorOp` / `ExnOp`                              | 一阶 `Error` + `catch`；`ExnOp` 是 scoped handler（`tryWith` / `bracketExn`）                                                                                                    |

- **宿主 handler 的形态**：`runXHost`（entry 预装）接受行首为 `EffLabel XOp` 的
  `Eff (EffLabel XOp :: r) a`，返回 `Eff (rowExtend r [HostOp]) a`（错误收口族把行尾接到
  `Err` 标签，原语经 `hostSync` 同步执行），由 `joinEff` 执行；非错误族的结果行尾是宿主行
  `[HostOp]`。
- **闭合 runner**：`runXEff : Eff [XOp] a -> Eff [] a`（Console / Clock / Env / Stdin / Tty）
  与 `runXResult : Eff [XOp] a -> Eff [] (Result a)`（Fs / Process）把 entry 用的同一个真实
  handler 装进 `Eff []` 的 worker / 子计算；`Process` 的 `SelfExit` 在这些 runner 里仍是真实
  退出。
- **worker / 并行批次的行收口**：`Base.Effect.TestRow.runTestRow` 把
  `[MutOp, EffLabel FsOp, EffLabel ConsoleOp, EffLabel ClockOp, EffLabel EnvOp, EffLabel ProcessOp]`
  逐层删掉、宿主原语就地执行，成功给 `Ok`、fs / 进程启动失败给 `Err`；结果行是 `Eff []`，供
  `parMapEffWith` 的 worker 用（entry 的 handler 栈不跨线程继承）。

## 高阶 / 作用域与线性续延

- `Base.Effect.Error`：`catch` 在 comp 内安装临时 Error handler，丢弃 Throw 的一次性续延；
  `throw` 本身返回 `a`，`Result` 只由 `runError` 收出来；fallback 在 handler **之外**执行，
  因此嵌套 catch 的 fallback 抛错可被外层 catch 捕获。
- `Base.Effect.ScopedError`：`ExnOp.Try` 携带一个 `Eff` 子计算；`handleExn` 的 op handler 用
  `runEff (runExn sub)` 在**嵌套 handler** 下运行子计算，外层运行时 handler 继续处理子计算里
  的其它效应；`catchExn` 在 `tryWith` 上组合。
- `bracket` / `finally`（`Base.Effect.Core`）与 `bracketExn`（ScopedError）把 release 注册到
  handler 的 cleanup 栈：`use` 里任意效应 abort（含非 `Exn` 的 abort）都会执行 release。
- 线性续延：`handleCoreLin` 的 `opH` 接收 `(1 k : LinFun i b)`，重复应用被用量检查拒绝，
  abort 用 `discardLinFun`。通用 `handleCore` 的续延仍是普通函数（可丢弃；多射由运行时拒绝）。
  类型规则见 [types.md](types.md)。
- 单线程 fiber 调度器库面（`Base.EffSched` / `EffMutex` / `EffChannel` 与 `prim_sched*`）已
  删除；调度器 runtime 只服务 `main` 钩子与观测。多线程走 `Base.Thread`（见
  [primitives.md](primitives.md)）。
- **check 方向的行子集提升**：实际行闭合且是期望行的子集时，`Eff r a` 直接用在
  `Eff s a` 的位置（行擦除，运行时恒等、不插项）；开放的实际行不提升。显式扩行仍用
  `weaken` / `weakenRow` / `raise`。
- **长 do 链**：程序级字典目标求解是单趟 worklist（`Dict.resolveDictGoals` 每个目标每趟只
  处理一次），do 块按块共享一个 monad / 字典；行多态 `Eff r` 的 `do` 不受影响。编译器内部用
  限定 `Vunac.Base.Check.bind`（固定类型的内部选择）。
- **多深度 `::` 分支**：同一 `case` 里深 `::` 分支在前、浅 `::` 分支在后时，深分支部分匹配
  失败会回退到浅分支，浅分支的变量绑到自己那一层的元素。匹配器按 clause 各自改名
  （`Elab/Match.prepVarColumn`）。按实参个数分派的地方仍可写「`length` 判别 + 每臂单 `::`
  分支」。
- **`fmt` 与列表字面量模式**：`fmt` 把 `a :: b :: []` 精确链改写成 `[a, b]` 后，与该模式相邻
  的后续 `::` 分支会触发 `TC_RedundantCtorBranch`，因此模式里不写 `Nil` / `[]` 结尾。
- **延迟 answer 的 one-shot**：answer 是函数时（例如本地 State handler 的 `s -> Pair a s`）答案函数
  逃逸到 `MkHandle` 之外；机器层的 one-shot 由续延槽 epoch 在单个 `MSt` 内保证，逃逸后两次
  应用会各自从 `MkSeed` 快照重跑（`LinFun` 线性 handler 仍在用量检查阶段拒绝）。库 handler
  的 `opH` 必须把 resumption 之后的多余参数写成 `k ... extra` 形状。
- **native / wasm 的续延**：native direct 路径走堆上 handler 帧；wasm 与回退路径跑
  `Base.Effect.Core` 的库机器（`Control` 循环 + handler 帧链）。`prim_effectPerformId` /
  `prim_effectHandleId` 只在 lowering 的派发 pass 之后作为机器步骤的构造入口，后端不各自
  实现续延。

## 可变数据：值句柄 + `MutOp`

局部可变是**值**，不是行条目：`Base.Container.Mut{Ref,Array,Vec,DynArray,Buffer}` 提供可逃逸
的句柄；分配与读写要求行里有 `Base.Effect.MutOp.MutOp`，`with*` 打开标记并在作用域结束时
关闭，`with*Pure` 是 `runPure` 端点。需要类型级生命周期时用同模块的 `Scoped*` 变体 +
`Base.Container.Scope`（见下）。

```vuna
count : Eff [] Int
count =
  MutRef.withMutRefPure 0 (\acc =>
      do
        MutRef.write acc 41
        x <- MutRef.read acc
        MutRef.write acc (x + 1)
        MutRef.read acc
  )                                  -- 42
```

形状（以 `MutRef` 为例；其余四族同构）：

```vuna
export newtype MutRef a : Type where
  cell : @vuna@Cell a

new   : {r : Row} -> a -> Eff (MutOp :: r) (MutRef a)
read  : {r : Row} -> MutRef a -> Eff (MutOp :: r) a
write : {r : Row} -> MutRef a -> a -> Eff (MutOp :: r) Unit
withMutRef     : a -> (MutRef a -> Eff (MutOp :: r) b) -> Eff r b
withMutRefPure : a -> (MutRef a -> Eff (MutOp :: Nil) b) -> b
```

- **身份在值上**：`Mut*` 句柄是普通值（`newtype` 包住隐藏表示，构造 / 投影是定义性恒等；
  `MutVec n a` 用显式 kind 把 `n` 固定在类型层）。句柄可以存进 record、从函数返回、被闭包
  捕获。`Scoped*` 句柄是线性值，只能在线性作用域内消费。
- **`MutOp` 是标记**：空 data，无操作 / 无 handler，与 `HostOp` 同构；`with*` 用
  `dropEffHead` 消掉它（标记消除，不是 handler 解释）。`Eff []` 里因此读不到任何句柄。
- **没有派发**：操作直接走隐藏原语（`@vuna@prim_mref*` / `marr*` / `dyn*` / `mbuf*`），没有
  名字查找、没有精化期句柄合成；行里只要求 `MutOp` 条目。
- **嵌套作用域**：`MutOp` 是集合里的一个条目，嵌套 `with*` 不会产生第二个身份；`dropEffHead` 关闭一层标记。
- **逃逸**：`Mut*` 允许（GC 所有权；长生命周期共享状态）。需要类型级生命周期时用
  `Scoped*` 变体 + `Scope`：线性句柄既不能直接返回，也不能被闭包捕获。
- **作用域句柄**：`Scoped*` 是 `Mut*` 的线性变体（类型级作用域参数 `s`，构造子不导出），
  封装与逃逸规则见 [stdlib-data.md](stdlib-data.md)「作用域句柄」；需要与其它效应组合时用
  `Mut*`。

| 类型            | 表示                                                      | 操作                                                            |
| --------------- | --------------------------------------------------------- | --------------------------------------------------------------- |
| `MutRef a`      | `@vuna@Cell a`（单槽堆对象）                              | `new` / `read` / `write` / `modify`                             |
| `MutArray a`    | `@vuna@MArray a`（普通数组）                              | `new` / `get` / `set` / `size`                                  |
| `MutVec n a`    | `newtype`，字段 `@vuna@MArray a`；`Fin n` 下标            | `new` / `get` / `set` / `size`                                  |
| `MutDynArray a` | `@vuna@MDynArray a`（数组 + 已用长度的可变句柄）          | `new` / `get` / `set` / `push` / `size` / `clear`               |
| `MutBuffer`     | `@vuna@MBuffer`（字节块 + `len` / `cap`，追加只改 `len`） | `new` / `append` / `appendChar` / `size` / `clear` / `toString` |

作用域字节缓冲另走线性令牌 `Base.Container.Region`（`linear newtype`，payload 只含字节、
GC 不扫描），API 与逃逸边界见 [stdlib-data.md](stdlib-data.md)。

## 宿主失败：typed error

宿主操作会失败，失败分四类，**落点不同**：

| 语义                     | 载体                                                     | 例子                                                                            |
| ------------------------ | -------------------------------------------------------- | ------------------------------------------------------------------------------- |
| 正常值                   | `a`                                                      | 读到的文件内容、子进程退出码                                                    |
| 无值（正常流程的一部分） | `Maybe a` / `Bool`                                       | `fsFileExists`、`envGetEnvNonEmpty`、`fsFileSize` / `fsFileMtime`、stdin 的 EOF |
| 可恢复的失败（控制流）   | **行里的 typed error**（`FsErrorOp` / `ProcessErrorOp`） | 文件不存在、权限不足、磁盘满、cwd 不存在                                        |
| 不变式破坏（bug）        | 崩溃（exit 2 + 报告器）                                  | 越界、未处理效应、内部句柄非法                                                  |

机制（三段）：

1. **运行时**：`@vuna@host@try*` 原语不抛宿主异常，而是把失败码写进当前线程 / 纤程的状态槽
   （`@vuna@prim_eff_hostStatus`，0 = 成功），返回默认值。
2. **base handler**：真实 handler 读状态槽，失败时 `fsFail` / `processFail` 往行里抛
   `FsErrorOp` / `ProcessErrorOp`（abort 语义，不恢复续延）。**调用点签名不变**：
   `fsReadFile p : Eff r String` 不需要解包，只有想恢复的地方才把签名行扩成带 `EffLabel FsErrorOp` 并 `runFsError` / `catch`。
3. **entry 收口**：`Lowering` 在内建 family handler 之后追加 `runFsErrorHost` /
   `runProcessErrorHost`（左折 → 最外层），打印
   `vuna: <family>: <op> <上下文>: <原因>` 并以**退出码 1** 结束（可恢复失败）；exit 2 留给
   不变式破坏与未处理效应。错误载荷带操作名与路径 / 句柄。

**为什么没有源码位置帧**：typed error 在 effect handler 里抛，用户函数编译成 `Eff` 闭包并由
运行时经尾调用重的 bind / joinEff 链执行——`get_callstack` / 异常 backtrace 都只剩运行时与
base 帧（用户 def 的帧不进栈）。收口只给操作上下文；崩溃路径（`dt_report_exn`）仍有源码帧。

「无值」永远进 `Maybe`，不进错误通道；console 的写失败不是宿主错误（返回 0 并停止输出）。

## 边界与非目标

- **多射续延不做**：只有 one-shot；一次性续延由 `LinFun` 表达（`handleCoreLin`），它只能在
  `opH` 体里直接消费，`do` 块 / 闭包捕获报 `TC_LinearCaptureEscapes`（细节见 [types.md](types.md)）。
- **完整的 rank-2 高阶效应类型不做**（对子计算的行 / answer 做 rank-2 量化、multi-shot）：
  scope op 用 `Scoped a` 的一等擦除子计算 + `handleScoped`（行在 `scope` 处检查）；
  `handle` 语法支持结果索引族（含 scope 族），但显式参数不是类型的族仍报
  `TC_HandleFamilyUnsupported`。自动 lift 只在 check 方向。
- **类型级能力行不做**（`Eff [caps] r a`）：行只描述、不授权，没有类型级能力检查。
- **宿主层无 manifest 门控**：没有 `[capabilities]` / `[trust]` / `[privileged]` 与宿主模块
  import 门控——`prim_*`（纯原语）任何包都可直调；宿主效应原语是隐藏名，只有第一方包可引用
  （`Frontend.Name.allowsInternalNames`，判据是包归属而不是模块名前缀），**类型固定为
  `Eff [HostOp] a`**，唯一路径是 `Base.Effect.*` 标签 + handler；关闭宿主行只有
  `Base.Effect.Host.runHost` / `hostSync`，`rowRestrict` 不对 `HostOp` 归约。parser 合成的表面
  标记对任何包放行（源码写不出）。
- **没有 transformer 栈**：错误用 `Base.Effect.Error`（高阶作用域错误用
  `Base.Effect.ScopedError`）；运行时状态用值层 `MutRef` 或显式穿参，环境用显式参数。
  没有 `MonadIO` 式能力类、`Base.StateT` / `ReaderT` / `ErrorT`，也没有 `Base.EffAsync`。
  纯表示版本 `Base.Effect.Pure.State` / `Reader` / `Error` 保留，与运行时 handler 无关。
- **没有 `Base.ST`**：局部可变是 `Mut*` / `Scoped*` 值句柄 + `MutOp` 标记；`Mut*` 可逃逸
  （GC 所有权），`Scoped*` 是纯的线性句柄、由 `Scope` 封印生命周期，但不是行里的 region
  令牌，也不能与其它效应组合。句柄身份在值上。
- **箭头行的余域是 `Eff` 动作**：`a ->{F, G} b` / `a ->{F | e} b` 把行搬到最后一个箭头的
  余域（`a -> Eff … b`），体按动作检查；`a ->{} b` 是普通箭头。行写在前面的箭头上报
  `TC_EffectArrowPlacement`。按箭头行的调用点效应推断与子效应不存在
  （[`DEC-koka-effects`](../../decisions.md)、epic gh#1122、gh#1154）。
- **没有多线程之外的并行层**：多线程走 `Base.Thread`（OS 线程；wasm 单线程退化），线程体是
  `Eff [] a`、续延不跨线程；宿主效应要在任务体内显式安装真实 handler
  （`runFsError (runFsHost comp)`）。结构化并行入口是 `Base.Thread.Par`。没有取消
  token / 通道 / 动态任务队列 / 异步 I/O。

## 相关阅读

- 类型、QTT 与线性续延：[types.md](types.md)
- 宿主原语签名与核心求值边界：[primitives.md](primitives.md)
- 效应模块清单与门面：[stdlib-data.md](stdlib-data.md)
- 容器与 `Region`：[stdlib-data.md](stdlib-data.md)
- 效应机器的后端实现：[../compiler/ir.md](../compiler/ir.md)、[../backends/index.md](../backends/index.md)

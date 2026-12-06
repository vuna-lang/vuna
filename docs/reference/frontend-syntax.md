# 前端语法：表面形式、降级与边界

本文是 vuna **表面语法**的唯一清单：每种写法长什么样、解析后降级成什么、工具面怎么处理、
哪些形式**不支持**以及为什么。语义规则不放这里——每张表的「语义」列指向对应主题页。

阅读顺序：

- 想知道「这个写法是什么意思」→ [language.md](language.md) / [type-system.md](type-system.md)
  / [qtt.md](qtt.md) / [records-classes.md](records-classes.md) / [operators.md](operators.md)
  / [templates.md](templates.md) / [effects.md](effects.md)；
- 想知道「新增一个写法要动哪里、值不值得」→ §10 成本模型；
- 想知道「为什么不支持 X」→ §11 未支持与已决边界。

## 0. 分层约定

```text
源码文本 → Lexer → Parser（无损树 + AST 投影）→ Loader（fixity/section/do/模板/宏）
        → Elab（名字已解析、糖已消失）→ Core → IR → 后端
```

- **AST 是树的投影**：`parseSourceDetailed` 返回的 `parsedFile` 由 `Frontend.AstView.ofTree`
  只按树节点的语义载荷与顺序重建；树是 parser 的唯一结构产物（区间 / 身份 / 表面形状 /
  载荷），不重读 token，也没有第二套文法。编译器路径（`parseSource`）只取 AST、不建主树。
- **表面语法只活到 `Frontend.Ast`**：括号 / 中缀 / section 在 parser 里就降级成普通
  `EVar` / `EApp` / 单 binder λ；section 的书写形态记在 `Frontend.Cst.surfaceSections`，
  `Loader.Fixity` 只按 fixity 重排并折叠立即应用，Elab 的输入里没有 section 构造子。
- **纯书写形式不建 AST 节点**：括号（层数）与「哪些 token 是括号」由 parser 的建树事件
  按节点 id 记录在 `Frontend.Cst` 里（`(e)` / `((e))` / `(f x) y` / `f (a)` 都覆盖；
  模板洞是独立 token 子流，洞的子树挂在模板节点上）；反引号链步同理（名字是普通标识符，
  形状认不出）。Fmt 打印与 fixity 重排的括号边界都读这份表面形状。
- 部分糖**不新增 AST 构造子**，而用保留名编码（`@vuna@list@*` / `@vuna@handle` /
  `@vuna@macro@*` / `@vuna@tuple@*` / `@vuna@ascribe` / `@vuna@do@*` / `?hole`）：列表字面量、
  `perform` / `handle`、`f@name`、行条目、元组 / unit、类型标注、do 链、洞、内置宏都走这条路。
  新增形式优先考虑这条路径（§10）。所有前缀常量与编解码都在 `Frontend.Reserved`
  （唯一真源，`Frontend.Ast` 只重导出）：表面标记是 `data Reserved`
  （载荷在构造子字段里），`classify` / `reservedText` 是唯一一对线上字符串编解码。
- **工具面看的是 `Frontend.Ast` 原形**：`Fmt` 按源码顺序打印、`Index`/`Lsp` 扫 binder 与引用、
  `Lint` 做归一化建议。任何表面形式都必须在这三处有明确处理，否则工具会漂移。

表格约定：

- 「入口」写 `模块.符号`（不写行号，行号会漂；定位用 `vuna-dev map find`）；
- 状态只有三种：**支持** / **不支持（决定）** / **待评估**。

## 1. 词法

| 形式 | 写法 / 规则 | 入口 |
| --- | --- | --- |
| 行注释 | `--` 到行尾 | `Frontend.Lexer` |
| 块注释 | `{- ... -}`，可嵌套 | `Frontend.Lexer` |
| 标识符 | `[A-Za-z_][A-Za-z0-9_']*`，允许尾随 `'` | `Frontend.Lexer` |
| 点号名 | 词法只产出独立的 `.` token；parser 把 `TIdent (. TIdent)*` 合并成一个点号名（`p.x`、`A.B.c`，段间允许空白 / 换行）。Loader 是唯一把点号名解释成模块限定名 / 字段访问的地方；`.` 后不是标识符时仍是独立符号（限定运算符 `A.+` 不可达） | `Frontend.Lexer`、`Frontend.Parser.expectDottedIdent`、`Loader.Resolve` |
| 内部名 | `@vuna@...`：parser / Loader 合成的标记（`Frontend.Reserved.classify` 的分类域）；放行按**包归属**判定（`Frontend.Name.allowsInternalNames`，第一方包 `vuna-base` / `vuna-compiler-base` / `vuna-compiler` / `vuna-obs`），这些包的源码可显式引用，其它包只放行 `isParserSurface` 认出的 parser 产物，其余被 `Loader.Resolve` 拒绝（伪造 `lib/Base/X.vuna` 不算）。`#...` 是编译器合成名，源码写不出（`#` 不是标识符字符） | `Frontend.Reserved`、`Frontend.Name`、`Frontend.Lexer`、`Loader.Resolve` |
| 整数 | 纯十进制，上限 63-bit | `Frontend.Lexer` |
| 浮点 | 只有 `digits.digits`；无指数、无 `1.`、无前导 `.` | `Frontend.Lexer`、[floats.md](floats.md) |
| 负号 | 不是字面量的一部分：`-1` 由 parser 折成负字面量，`-e` 展开成 `negate e` | `Frontend.Parser` |
| 十六进制 / 下划线数字 | **不支持** | — |
| 单行字符串 | `"..."` | `Frontend.Lexer` |
| 多行字符串 | `"""..."""`，内容逐字，只丢开引号后的一个换行；不做 dedent | `Frontend.Lexer`、[templates.md](templates.md) |
| 转义 | 仅 `\n \t \r \" \\ \' \$`；未知转义报错；无 raw string / `\u` | `Frontend.Lexer` |
| 插值 | `"hi ${expr}"`，洞内是完整表达式 token 流 | `Frontend.Lexer`、`Loader.Resolve`、[templates.md](templates.md) |
| 运算符字符集 | `! $ % & * + - . / < = > ? @ \ ^ \| ~ :` 连续成一个符号 token | `Frontend.Lexer.isOpChar` |
| 保留语法符号 | `->` `=` `\|` `,` `\` `=>` `:` `.` `` ` `` 与括号 / 方括号 / 花括号；不能当可定义名 | `Frontend.Parser.State.isSyntaxSym` |
| layout | offside：顶层声明、`data` 构造子块、`case` 分支、`let`/`where` 绑定按块列对齐；跨行表达式必须缩进超过所在块列。布局状态是显式帧栈（`LayoutBlock col` / `LayoutOff`），见下方「布局帧栈」 | `Frontend.Parser`、`Frontend.Parser.State` |
| 关键字 | 硬关键字表见 `Frontend.Lexer.isKeyword`；`export` / `abstract` 是软关键字（只在声明位置特定上下文生效） | `Frontend.Lexer` |
| 私有构造子约定 | `_` 紧邻大写字母的标识符在模式里按构造子解析（`_C`）；单独 `_` 仍是通配，`_x` 是变量 | `Frontend.Parser.State` |

- **布局帧栈**：解析状态保存显式的 `Layout` 栈。`LayoutBlock col` 要求跨行 token 的列大于
  `col`；`LayoutOff` 关闭布局，用于没有块边界的整段表达式（单表达式入口、class 头、模板洞）。
  进入 `data` 构造子 / `case` 分支 / `let`·`where` 绑定 / `record` 字段 / class 成员 /
  instance 体 / `do` 语句 / `handle` 子句这些块时压入首项列，退出恢复外层帧。
  括号 / 分隔符不打开新帧：括号内的续行仍按外层块列判定（`case` 分支嵌在括号里也不能
  低于外层块列）。
- **`do` 裸表达式语句**：语句循环已经确认首 token 与语句列对齐，表达式入口跳过首 token 的
  缩进判定；语句体后续行仍按 do 语句列判定。
- **`case` 分支块的收尾**：分支之后比分支列更深的 token，只有「不属于表达式之后的收尾」
  时才是缩进错误（`PS_UnexpectedIndentAfterCaseAlt`）。收尾 token 按语法角色判定：
  闭括号（`tokBracketStep` 结构化判定，含 `}`）、`,` / `;`、以及 `then` / `else` / `in` /
  `of` / `where`。因此 `case` 结果嵌在记录字面量、括号、外层 `if` / `let` / `where` 里时，
  外层收尾不必与分支列对齐；分支体自身的续行（运算符 / 实参）由 `parseExpr` 消费。
  入口：`Frontend.Parser.State.badCaseIndent`。

## 2. 表达式

| 形式 | 例子 | 降级 / 语义落点 | 入口 |
| --- | --- | --- | --- |
| 应用 | `f a b` | `EApp` | `Frontend.Parser` |
| 实例名覆盖（应用） | `f@audit x` | `f (@vuna@inst@arg audit) x`，在第一个隐式 String binder 处消费 | `Frontend.Parser`、`Elab.Term.Impl` |
| 行条目实例名（后置） | `e @audit` | `@vuna@row@at` 编码，行展开期使用 | `Frontend.Parser`、`Elab.Term.Impl` |
| 中缀 | `a + b` / `` a `f` b `` | parser 直接降级成 `EApp (EVar op) [l, r]`（源码顺序、右嵌套，反引号写法登记在 `Frontend.Cst`）；Loader 按可见 fixity 重排；未知符号运算符报错 | `Frontend.Parser`、`Loader.Fixity`、[operators.md](operators.md) |
| section | `(+)` / `(+ e)` / `(e +)` | `EVar op` / lambda；直接应用 `(+ e) a` 折叠成 `a + e`（不生成 lambda） | `Loader.Fixity` |
| `>>` | `a >> b` | `(>>=) a (\_ => b)`（用调用点可见的 `>>=`） | `Loader.Fixity.infixTerm` |
| 一元负号 | `-1` / `-e` | 负字面量 / `negate e` | `Frontend.Parser` |
| `if` | `if c then a else b` | `TIf`（三段必写） | `Elab.Term.Impl` |
| `case` | `case e of pat => body` | `Elab.Match` 模式矩阵；字面量分支降成 `if` 链；单 scrutinee | `Elab.Match`、[type-system.md](type-system.md) |
| `let` | `let` + 绑定块 + `in body` | 顺序 let：`TApp (TLam x body) value` | `Elab.Term.Impl`、[language.md](language.md) |
| `where` | `f x = e where` + 绑定块 | 函数体后的绑定块（每个绑定必须写签名） | `Frontend.Parser`、`Elab.Term.Support`、[language.md](language.md) |
| lambda | `\x, y => e` | `ELam`；参数只能是名字（逗号分隔，无 `->` 形式、无参数模式） | `Frontend.Parser` |
| `do` | `let pat = e` / `pat <- e` / 裸表达式 | do 链（`@vuna@do@bind@*` 标记）；**最后一条必须是裸表达式**；`let` 是纯绑定（对后续语句可见）；`pat <- e` 接受任意不可反驳模式，可反驳模式按普通 `case` 报穷尽性错误；语句是绑定还是表达式按语句内深度 0 的 `<-` 判定（写坏的模式不会被当成表达式重解） | `Frontend.Parser`、`Loader.Resolve`、[records-classes.md](records-classes.md) |
| `perform` | `perform (Print s)` | `Base.Effect.Core.performCore` | `Elab.Term.Impl`、[native-effects.md](native-effects.md) |
| `handle` | `handle c { return x -> e`，随后每个 `C p k -> e` 一行，`}` 收尾 | `handleWith` / `handleWithAt` | `Elab.Term.Impl`、[native-effects.md](native-effects.md) |
| 记录构造 | `Point { y = 2, x = 1 }` | 合成位置构造子应用；字段必须写全、必须写 `=` | `Elab.Records`、[records-classes.md](records-classes.md) |
| 记录更新 | `{ p \| x = 3 }`；可直接作实参 `f { p \| x = 3 }` | `TRecUpd`（语义 = 单分支 case）。实参位置的 `{ name \|` 按更新解析，`{ field = …` 仍是记录字面量 | `Elab.Term.Impl`、`Frontend.Parser` |
| 字段访问 | `p.x` / `s.start.x` | `TProj`；刚性类型变量走 `HasField` | `Elab.Term.Impl`、[records-classes.md](records-classes.md) |
| 列表字面量 | `[]` / `[a, b]` | 保留名 `@vuna@list@nil` / `@vuna@list@cons`，按期望族展开成 `Nil` / `(::)` | `Elab.Term.Impl`、[language.md](language.md) |
| 行字面量 | `[Fetch]` / `[ConsoleOp@audit]` | 与列表同一语法；行位置的元素展开成 `Named "default"/"audit" ...` | `Elab.Term.Impl`、[effects.md](effects.md) |
| 模板字符串 | `"hi ${name}"` | `Base.Class.Template.interp e` + `++` 链 | `Loader.Resolve`、[templates.md](templates.md) |
| 洞 | `_` / `?name` | goal（check 位必须有期望类型） | `Elab.Term.Support`、[language.md](language.md) |
| 内置宏 | `log! "level" msg` / `mark! name` | `Loader.Expand` 展开成隐藏 runtime 原语 | `Loader.Expand`、[logging.md](logging.md)、[observability.md](observability.md) |
| 元组 | `(a, b, c)` | 扁平 n 元应用 `TupleN a b c`（N = 2..8 的闭合集合；超出报 `PS_TupleTooManyElements`）；类型 / 值 / 模式同一套语法（要求元组族可见） | `Frontend.Parser`、`Loader.Resolve` |
| unit | `()` | 类型位置是 `Unit`，值 / 模式位置是 `MkUnit`（要求可见） | `Frontend.Parser`、`Loader.Resolve` |
| 类型标注 | `(e : T)` | parser 编码成 `@vuna@ascribe`，解析后保持 `EApp (EVar @vuna@ascribe)` 应用，由 Elab 在应用处按 `T` 检查 `e` | `Frontend.Parser`、`Loader.Resolve`、`Elab.Term.Impl` |
| 低优先级应用 / 管道 | `f $ x` / `x \|> f` | 普通运算符：定义在 `Base.Data.Function`，fixity 在 `Base.Internal.Operator` | `Base.Data.Function`、[operators.md](operators.md) |
| **不支持** | guard、`\case`、range、comprehension | 见 §11 | — |

## 3. 模式

| 形式 | 例子 | 说明 | 入口 |
| --- | --- | --- | --- |
| 构造子 | `C p q`、`x :: xs`、`Just y` | 同名构造子按期望族 / scrutinee 族定向解析 | `Elab.Match`、[language.md](language.md) |
| 符号构造子 | `(<+>) p q`、`(::)` | 声明位带括号，使用位裸写 | `Frontend.Parser` |
| 字面量 | `42` / `"s"` | Nat 按 `Zero` / `Succ` 构造子模式展开（可与构造子混用）；`Int` / `String` 走字面量分支，必须带变量 / `_` 兜底 | `Elab.Match` |
| 变量 / 通配 | `x` / `_` | 兜底只能放最后一个分支 | `Elab.Match` |
| as-pattern | `x@pat` / `_@x` | 整个值绑定到 `x`；case 分支里降成 `let` | `Elab.Match`、`Elab.Records` |
| 记录模式 | `R { x = p, y }` | 可省略字段（= 通配）；`{ y }` 是 pun | `Elab.Records` |
| 列表模式 | `[]` / `[a, b]` / `x :: xs` | 按 scrutinee 族展开 | `Elab.Term.Impl` |
| 元组模式 | `(a, b)` / `(a, b, c)` | 扁平匹配 `TupleN`；`()` 是 `MkUnit` | `Elab.Match` |
| 重复 binder | `f x x = ...` | 拒绝（`PS_RepeatedPatternBinder`）；不实现相等约束 | `Frontend.Parser` |
| `let` / `where` 绑定左端 | `MkPoint x y = e` | 必须不可失败（穷尽）；绑定出的名字在后续绑定与 body 可见 | `Elab.Term.Impl` |
| **不支持** | guard、view pattern、pattern synonym、浮点字面量模式 | 见 §11 | — |

## 4. 类型表达式

| 形式 | 例子 | 说明 | 入口 |
| --- | --- | --- | --- |
| 宇宙 | `Type` | `Type : Type` 被拒绝；无累积性 | [type-system.md](type-system.md) |
| Pi binder | `(x : T) -> U` / `{x : T} -> U` | 显式 / 隐式；同一组多名字展开成嵌套 Pi（`(x y : T) ->`） | `Frontend.Parser.parsePiBinder` |
| QTT 量词 | `(0 x : T) -> U` / `(1 x : T) -> U` | 0 = 擦除，1 = 线性，缺省 = ω；没有依赖 multiplicity / multiplicity 多态 | [qtt.md](qtt.md) |
| 自由小写名 | `vhead : Vec n a -> a` | 自动量化为隐式参数（`{a : Type}` 等），不需要显式 `forall` | `Elab.Driver`、[type-system.md](type-system.md) |
| 约束前缀 | `f : Eq a, Show a => a -> String` | 允许顶层签名、`where` / `let` 绑定签名、class 方法与 class 头；`axiom` / 构造子 / 字段 / instance 方法仍报 `PS_ConstraintUnsupportedHere` | [records-classes.md](records-classes.md) |
| `Member` 签名糖 | `Member n ConsoleOp r => ...` | 展开成 `Member (Named n e) r` + 隐式 `Rig0` 证明 binder | `Elab.Driver`、[native-effects.md](native-effects.md) |
| 类型层字面量 | `Vec 3 a`、`Box "books"` | 只放行 `Int` / `String`；其它（含浮点）报 invalid type expression | [type-system.md](type-system.md) |
| 索引族应用 | `Vec (Succ n) a` | 索引构造子按名字解析 | [type-system.md](type-system.md) |
| 元组类型 | `(Int, String)` / `(Int, Int, Int)` | `Tuple2 Int String` / `Tuple3 Int Int Int`（扁平，不嵌套） | `Frontend.Parser`、`Loader.Resolve` |
| unit 类型 | `()` | `Unit` | `Frontend.Parser`、`Loader.Resolve` |
| **不支持** | 类型层 lambda `\n => ...`、类型位置 `_` 洞、`f {e}` 隐式实参、`@T` 类型应用、`(n ** p)` | §11；`Sigma (\n => ...)` 因类型 lambda 缺失写不出来 | — |

## 5. 声明

| 形式 | 例子 | 说明 | 入口 |
| --- | --- | --- | --- |
| `data` | `data Vec : Nat -> Type -> Type where (::) : ...` / `data Color = Red \| Green` | 参数是裸名字（不能写 kind 注解）；完整体逐行 `C : Ty`，紧凑体用 `= A \| B`（参数只收类型原子，复杂类型加括号）；Type-1 族合法 | `Elab.Data`、[type-system.md](type-system.md) |
| `newtype` | `newtype UserId = MkUserId Int` / `newtype UserId : Type where MkUserId : Int -> UserId` | 位置透明包装：单构造子、单运行时字段；类型别名 + 构造/模式恒等 | `Elab.Representation`、[records-classes.md](records-classes.md) |
| `record` | `record Tagged a b where value : a` | 名义类型 + 合成位置构造子；字段访问 / 更新 / 模式都按字段表；恒装箱 | `Elab.Records`、[records-classes.md](records-classes.md) |
| 派生 | `deriving (Show, Eq)` / `deriving (Enumerate)` / `deriving via field (Show)` | `Elab.Derive` 展开；`via field` 走字典委托 | `Elab.Derive` |
| `class` / `instance` | `class Eq a where (==) : ...` | 无默认方法、无关联类型、无命名实例 | [records-classes.md](records-classes.md) |
| `axiom` | `axiom t : Type` | 无体 / 类型层；运行时使用报 `CG_AxiomAtRuntime` | `Elab.Data` |
| `extern` | `extern f "c_name" : T` | 绑定宿主符号 | `Elab.Data` |
| 抽象修饰 | `opaque` / `transparent` / `abstract` | 对下游隐藏 / 显式默认 / 本模块 seal | `Frontend.Parser`、[language.md](language.md) |
| 签名 | `f : C a => A -> B` | 可带约束前缀；η 收缩：子句参数少于签名时 body 须已是函数值 | `Elab.Class`、[language.md](language.md) |
| 子句块 | `f 0 = ...` 紧接 `f n = ...` | 同名子句必须相邻成块（块内只有空行 / 注释）；零参定义只能一条；子句不得被前面的子句覆盖 | `Frontend.Parser`（`PS_ClauseNotAdjacent` / `PS_DefinitionDuplicate` / `PS_ClauseShadowed`）、`Elab.Match`（`TC_ClauseUnreachable`）、[language.md](language.md) |
| fixity | `infixl 6 +` / `infixr 5 ::` / `infix 4 ==` | 声明位在 imports 之后、第一个声明之前；**不接受 `= target` 别名** | `Frontend.Parser.parseFixityDecl`、[operators.md](operators.md) |
| 运算符定义 | `(<+>) : Int -> Int -> Int` + `(<+>) = add` | 符号名与标识符同等；声明位带括号 | `Frontend.Parser`、[operators.md](operators.md) |
| **不支持** | `type` 关键字、`mutual`、`syntax` / `notation` 规则 | §11 | — |

## 6. 模块、导入与导出

| 形式 | 例子 | 说明 | 入口 |
| --- | --- | --- | --- |
| 模块头 | `module A.B where` / `module A.B (x, T(..), module C) where` | 括号列表给出该模块的导出集；没有列表 = 不导出（模块默认私有） | `Frontend.Parser.parseModDecl` |
| import | `import M` / `import qualified M` / `import M as P` / `import qualified M as P` | 四种引用形态：裸名 / 弱限定短名 / 强 alias / 完整模块名 | `Loader.Modules`、[language.md](language.md) |
| 命名空间 import | `import A.X as Y` | 必须写 `as`；等价于按 A 导出的命名空间路径 X 找目标模块 | `Loader.Modules` |
| 逐定义导出 | `export f : T` / `export data T(..)` / `export T(A, B)` | 模块默认私有；`T` 只导出类型，`T(..)` 导出全部构造子 | `Loader.Modules`、[language.md](language.md) |
| 重导出 | `export import M (x, T(..))` / `export module M` / `export module M as X` | 平铺 vs 只导出命名空间路径 | `Loader.Modules` |
| 导出方式互斥 | 模块头导出列表与逐定义 `export` 不能同时出现 | 同时写报 `RN_DuplicateExport`（`module header`） | `Loader.Load.computeExports` |

## 7. 效应表面语法

| 形式 | 例子 | 说明 | 入口 |
| --- | --- | --- | --- |
| 行类型 | `Eff [ConsoleOp@audit, StateOp Nat@counter] Nat` | 行就是列表字面量，元素可带实例名 | [effects.md](effects.md) |
| 裸标签 | `Member n ConsoleOp r` | 实例名默认 `"default"` | [native-effects.md](native-effects.md) |
| 显式实例名 | `f@audit` / `[ConsoleOp@audit]` | 只允许行解或字面量；不参与位置实参 | `Elab.Term.Impl` |
| `perform` | `perform (Print s)` | 结果类型 = op 的索引 | `Elab.Term.Impl` |
| `handle` | `handle comp { return x -> pure x`，随后每个 `Print msg k -> ...` 一行，`}` 收尾 | 省略 `return` 时是 `\x => x` | `Elab.Term.Impl` |
| **不支持** | `consolePrintAt` 形式的具名调用、`Defaulted` / `:=` 默认参数、`a ->{r} b` 箭头效应 | 见 [native-effects.md](native-effects.md) 的非目标 | — |

## 8. 洞与宏

| 形式 | 规则 | 入口 |
| --- | --- | --- |
| 匿名洞 `_` | 只能在表达式 check 位；模式位报 `ExpectedPattern`，类型位按未绑定名报错 | `Elab.Term.Support` |
| 命名洞 `?name` | `?` 与标识符紧邻；同名多次是互相独立的洞；未解报 `TC_UnsolvedHole` | `Elab.Term.Support` |
| 宏调用 `name!` | `!` 与名字**紧邻**才算宏；`a ! b`（有空格）是普通中缀；`!=` / `!!` 不触发 | `Frontend.Parser.macroBangAt` |
| 宏调用的语法节点 | 每次调用（含嵌套）是树里的 `macro` 节点（载荷 `SemMacro name arity`）；`Frontend.MacroMap.macroCallsOf` 直接列出调用表，`vuna-dev macro FILE` 打印它 | `Frontend.Cst`、`Frontend.MacroMap` |
| 展开节点的身份 | 生成节点的 span = 调用点、id = `Ast.synthNodeRef`（`synthNodeIdBase + 调用点起点`）；`isSynthNodeRef` 可判定、`macroCallSynthId` 给出对应调用 | `Frontend.Ast`、`Frontend.MacroMap`、`Loader.Expand` |
| 参数贪婪 | `f log! "debug" x` 解析为 `f (log! "debug" x)`；块实参用括号 | `Frontend.Parser` |
| 内置宏集合 | `log!` / `mark!`；都展开成隐藏 runtime 原语，不需要 import | `Loader.Expand`、[logging.md](logging.md)、[observability.md](observability.md) |
| 用户宏声明 | `macro name p1 p2 = body`；模板是单个表达式，参数是语法洞 | `Frontend.Parser.parseMacroDecl`、`Frontend.Ast.MacroDecl` |
| 用户宏可见表 | 本模块 → 直接 import → import 传递闭包（与 fixity 同一条闭包口径）；同层歧义报 `RN_AmbiguousMacro` | `Loader.Macro`、`Loader.Load.macroTiers` |
| 用户宏卫生 | 模板 binder 换成 `#macro…`；模板自由名在定义模块解析并用 `@vuna@macro@ref@` 标记保护；嵌套宏按定义模块展开 | `Loader.Macro`、`Frontend.Reserved` |
| 不支持 | 模式位置 / 声明位置调用、`Mod.name!` 限定调用、模式宏、宏生成宏、typed macro | §11 |

## 9. 工具面对表面语法的约定

- **Fmt**：`parse → 规范打印`，按源码顺序与源码括号输出，不按 fixity 重排；因此不需要程序级
  fixity 闭包。新增表面形式必须能原样打印回可重新 parse 的源码（幂等）；元组本来就是
  扁平 n 元应用，打印与解析逐位往返。
- **Lint**：`vuna lint --fix` 的 `list-literal` 规则把表达式 / 类型位置的闭合 `::` 链
  归一成 `[..]`；裸 `Nil` / `Cons` 是普通构造子名，不当语法糖（与 Fmt 同一口径），模式里的
  `::` 保持原样。`pair-sugar` 把表达式 / 类型 / 模式位置的显式
  显式 `Tuple2 a b`（历史名 `Pair`）应用归一成元组语法 `(a, b)`，与 parser 的元组编码等价。
  `nat-literal` 把表达式 / 类型 / 模式位置的闭合 `Zero` / `Succ` 链归一成十进制字面量；
  开放链 `Succ n` 不动；Nat 字面量模式在矩阵/覆盖率里按 `Zero` / `Succ` 视图消费，不再展开成构造子链。
- **Index / Lsp**：洞名与宏标记不算引用；`@` 实例名是静态名字；任何引入新 binder 的形式
  （tuple 模式、类型层 binder 等）都要在绑定扫描与 rename 里有对应分支。
- **Parser 工具模式**：`PmTool` 跳过部分严格检查（如重复 binder），供 fmt / lint / index / doc / LSP
  在源码有错时仍能工作；编译器路径（`PmStrict`）仍然拒绝。**例外是子句块规则**
  （`PS_ClauseNotAdjacent` / `PS_DefinitionDuplicate` / `PS_ClauseShadowed`）：那是语法形状，
  两种模式同判——违规源码的「定义」边界本身有歧义，工具不应猜。

## 10. 成本模型：新增一个表面形式要动什么

实测一个**新 AST 节点**会落在约 18 个文件里（已删的 `ESect*` 曾是例子）：
`Frontend.Ast` + `Frontend.Canonical.Ast`（哈希编码 / 解码）
+ `Frontend.Parser` + `Loader.{Fixity,Expand,Flatten,Resolve}` + `Elab.{Match,Term.Impl}`
+ `Fmt.{Expr,Comment}` + `Index.Scan` + `Lint.Rules` + `Lsp.{Bindings,Rename}` + `Sig`。

三条降低成本的路径：

1. **保留名编码**：parser 合成 `@vuna@...` 名字，Elab / Loader 解释，AST 不变
   （列表字面量、`perform` / `handle`、`f@name`、行条目、洞、宏）。
2. **只在 Parser 降级**：直接构造已有节点（如 `(+ e) a` → `a + e`），但 Fmt 仍要能打印原形。
3. **库层实现**：运算符只是普通名字 + fixity 声明，所以 `$` / `|>` / 组合子这类形式
   **零编译器改动**（只需要 `Base` 里有定义 + `infix*` 声明）。

另外两条硬约束：

- `packages/compiler` 的前端**在 seed 闭包里**：改 Parser/Ast 会让 seed 落后于源码
  （rotation 时机见 [bootstrap.md](bootstrap.md)），且新 seed 必须满足 stage1 == stage2；
  「只是语法」不等于「不进 TCB」。
- `packages/cli` 的 Fmt / Index / Lint / Lsp / Sig 不进 seed，但必须同轮更新，否则工具与编译器漂移。

## 11. 未支持与已决边界

记号：H = Haskell，I2 = Idris2，PS = PureScript。「决定」是当前结论，不是待办清单。

| 形式 | H | I2 | PS | vuna 现状 | 决定 |
| --- | --- | --- | --- | --- | --- |
| `$` 低优先级应用 | ✓ | ✓ | ✓ | `Base.Data.Function.($)`，`infixr 0` | 已支持（库层） |
| 管道 `\|>` / `&` | `&` | — | `#` | `Base.Data.Function.(\|>)`，`infixl 1`（`&` / `#` 不做） | 已支持（库层） |
| 组合子 `id` / `const` / `flip` / `compose` | ✓ | ✓ | ✓ | `Base.Data.Function`，随 `Prelude` 可见 | 已支持 |
| `do` 内 `let` | ✓ | ✓ | ✓ | `let` + 绑定块（签名行 / 局部函数 / `let pat = e` 都可用） | 已支持（纯绑定） |
| `do` 模式绑定 | ✓ | ✓ | ✓ | 降级成 `bind e (\v -> case v of pat => 后续语句)` | 已支持（不可反驳模式；可反驳模式报 `TC_NotExhaustive`，无 `MonadFail`） |
| guards（函数 / case / let） | ✓ | ✓ | ✓ | 无 | 不做（穷尽性 + 模式矩阵成本高） |
| lambda 参数模式 | ✓ | ✓ | ✓ | 参数只能是名字 | 不做（无签名 lambda 无期望类型） |
| `\case` | ✓ | — | ✓ | 无 | 不做 |
| tuple / unit 语法 | ✓ | ✓ | ✓ | `(a, b, c)` 扁平 n 元到 `TupleN`；`()` 按位置展开成 `Unit` / `MkUnit` | 已支持（要求元组族 / `Unit` / `MkUnit` 可见） |
| 表达式类型标注 `(e : T)` | ✓ | ✓ | ✓ | 保持 `@vuna@ascribe` 应用（与 where 签名同一条检查路径） | 已支持 |
| `case` 多 scrutinee | — | — | — | 无专用语法 | 不做（写 `case (a, b)`） |
| 多 binder 重复（非线性模式） | — | ✓ | — | 拒绝 | 不做（需要相等约束） |
| Sigma `(n ** p)` / 依赖对 | — | ✓ | — | 无 `Sigma`；`**` 只是未知运算符 | 阻塞于**类型层 lambda**（见下） |
| 类型层 lambda / 类型层 section | — | ✓ | — | 报 invalid type expression | 类型系统特性，优先级低 |
| `with` 记法 | — | ✓ | — | 无 | 等具体痛点 |
| `rewrite` / `sym` / `trans` 糖 | — | ✓ | — | 无 | 同上 |
| list range / comprehension | ✓ | ✓ | — | 无（`List.range` 是库函数） | 不做 |
| `RecordWildCards` `{..}` | ✓ | — | — | 无（模式 pun 已支持） | 不做 |
| `TypeApplications` `@T` | ✓ | `@{}` | — | `@` 已被实例名占用 | 不做（语义冲突） |
| `MultiWayIf` / `ado` / unicode 语法 | 部分 | — | 部分 | 无 | 不做 |
| 十六进制 / 下划线数字 / 指数 | ✓ | ✓ | ✓ | 无 | 不做 |
| `newtype` / `type` 关键字 | ✓ | ✓ | ✓ | `newtype` 支持（位置透明包装）；`type` 仍不做 | `newtype` 已做；`type` 不做 |
| 命名实例 / 默认方法 / 关联类型 | 部分 | ✓ | — | 刻意不做 | 不做 |
| 用户宏 / `syntax` 规则 | — | ✓ | — | 表达式模板宏（`macro name p = body`）；模式 / 声明位置与 typed macro 未做 | 后续按宏轨道推进 |
| 模块头导出列表 | ✓ | ✓ | ✓ | 括号列表逐项解析；与逐定义 `export` 互斥 | 已实现 |

## 12. 与其它页面的边界

| 内容 | 归属 |
| --- | --- |
| 表面形式、降级目标、工具约定、支持矩阵 | **本文** |
| 语言语义：绑定块签名约束、case 穷尽性、模块解析顺序、导出语义、η 展开 | [language.md](language.md) |
| 类型规则：宇宙、索引族、依赖匹配、相等证据、擦除、终止性 | [type-system.md](type-system.md) |
| QTT 用量与线性 | [qtt.md](qtt.md) |
| 记录 / class / deriving / do / Monad | [records-classes.md](records-classes.md) |
| 运算符语义、fixity 表、实例落点 | [operators.md](operators.md) |
| 模板字符串语义与转义边界 | [templates.md](templates.md) |
| 效应系统与 `perform` / `handle` 语义 | [effects.md](effects.md) / [native-effects.md](native-effects.md) |
| 诊断码与错误形态 | [diagnostics.md](diagnostics.md) |
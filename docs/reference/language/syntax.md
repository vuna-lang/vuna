# 语法：表面形式、降级与边界

本页是 vuna **表面语法**的唯一清单：每种写法长什么样、解析后降级成什么、工具面怎么处理、
哪些形式不支持。语义不在本页：语言语义见 [language.md](language.md)，类型规则见
[types.md](types.md)，记录 / class / `do` 见 [records.md](records.md)，运算符见
[operators.md](operators.md)，效应见 [effects.md](effects.md)。模板字符串的转换语义与
书写约定在本页「模板字符串与多行字面量」一节。

## 分层约定

```text
源码文本 → Lexer → Parser（无损树 + AST 投影）→ Loader（fixity/section/do/模板/宏）
        → Elab（名字已解析、糖已消失）→ Core → IR → 后端
```

- **AST 是树的投影**：`parseSourceDetailed` 返回的 `parsedFile` 由 `Frontend.AstView.ofTree`
  只按树节点的语义载荷与顺序重建；树是 parser 的唯一结构产物（区间 / 身份 / 表面形状 /
  载荷），不重读 token，也没有第二套文法。编译器路径（`parseSource`）只取 AST、不建主树。
- **表面语法只活到 `Frontend.Ast`**：括号 / 中缀 / section 在 parser 里就降级成普通
  `EVar` / `EApp` / 单 binder λ；section 的书写形态记在 `Frontend.Cst.CstSurface.cstSection`，
  `Frontend.Fixity` 只按 fixity 重排并折叠立即应用，Elab 的输入里没有 section 构造子。
- **纯书写形式不建 AST 节点**：括号（层数）与「哪些 token 是括号」由 parser 的建树事件
  按节点 id 记录在 `Frontend.Cst` 里；反引号链步同理（名字是普通标识符，形状认不出）。
  Fmt 打印与 fixity 重排的括号边界都读这份表面形状。
- **部分糖用保留名编码**，不新增 AST 构造子：`@vuna@list@*` / `@vuna@handle` / `@vuna@with` /
  `@vuna@handler` / `@vuna@with@h` / `@vuna@macro@*` / `@vuna@tuple@*` / `@vuna@ascribe` /
  `@vuna@do@*` / `?hole` 等覆盖
  列表字面量、`perform` / `handle` / `with` / `handler`、元组 / unit、类型标注、do 链与洞。
  前缀常量与编解码集中在 `Frontend.Reserved`（`data Reserved` + `classify` /
  `reservedText` 这一对线上字符串编解码）。
- **工具面看 `Frontend.Ast` 原形**：`Fmt` 按源码顺序打印、`Index` / `Lsp` 扫 binder 与引用、
  `Lint` 做归一化建议。任何表面形式都必须在这三处有明确处理，否则工具会漂移。

表格里「入口」写 `模块.符号`；状态只有**支持** / **不支持（决定）**。

## 词法

| 形式                  | 写法 / 规则                                                                                                                                                                                                                                                             | 入口                                                  |
| --------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------- |
| 行注释                | `--` 到行尾                                                                                                                                                                                                                                                             | `Frontend.Lexer`                                      |
| 块注释                | `{- ... -}`，可嵌套                                                                                                                                                                                                                                                     | `Frontend.Lexer`                                      |
| 标识符                | `[A-Za-z_][A-Za-z0-9_']*`，允许尾随 `'`                                                                                                                                                                                                                                 | `Frontend.Lexer`                                      |
| 点号名                | 词法只产出独立的 `.` token；parser 把 `TIdent (. TIdent)*` 合并成一个点号名（`p.x`、`A.B.c`，段间允许空白 / 换行）。Loader 是唯一把点号名解释成模块限定名 / 字段访问的地方                                                                                              | `Frontend.Parser.expectDottedIdent`、`Loader.Resolve` |
| 内部名                | `@vuna@...`：parser / Loader 合成的标记；放行按**包归属**判定（`Frontend.Name.allowsInternalNames`，第一方包 `vuna-base` / `vuna-prelude` / `vunac-base` / `vunac` / `vuna-obs`），其它包只放行 `isParserSurface` 认出的 parser 产物。`#...` 是编译器合成名，源码写不出 | `Frontend.Reserved`、`Frontend.Name`                  |
| 整数                  | 纯十进制，上限 `Int.maxInt`（64 位）                                                                                                                                                                                                                                    | `Frontend.Lexer`                                      |
| 浮点                  | 只有 `digits.digits`；无指数、无 `1.`、无前导 `.`                                                                                                                                                                                                                       | `Frontend.Lexer`、[stdlib-data.md](stdlib-data.md)    |
| 负号                  | 不是字面量的一部分：`-1` 由 parser 折成负字面量，`-e` 展开成 `negate e`                                                                                                                                                                                                 | `Frontend.Parser`                                     |
| 十六进制 / 下划线数字 | **不支持**                                                                                                                                                                                                                                                              | —                                                     |
| 单行字符串            | `"..."`                                                                                                                                                                                                                                                                 | `Frontend.Lexer`                                      |
| 多行字符串            | `"""..."""`，内容逐字，只丢开引号后的一个换行；不做 dedent                                                                                                                                                                                                              | `Frontend.Lexer`、本页「模板字符串」                  |
| 转义                  | 仅 `\n \t \r \" \\ \' \$`；未知转义报错；无 raw string / `\u`                                                                                                                                                                                                           | `Frontend.Lexer`                                      |
| 插值                  | `"hi ${expr}"`，洞内是完整表达式 token 流                                                                                                                                                                                                                               | `Frontend.Lexer`、`Loader.Resolve`                    |
| 运算符字符集          | `! $ % & * + - . / < = > ? @ \ ^ \| ~ :` 连续成一个符号 token                                                                                                                                                                                                           | `Frontend.Lexer.isOpChar`                             |
| 保留语法符号          | `->` `=` `\|` `,` `\` `=>` `:` `.` `` ` `` 与括号 / 方括号 / 花括号；不能当可定义名                                                                                                                                                                                     | `Frontend.Parser.State.isSyntaxSym`                   |
| layout                | offside：顶层声明、`data` 构造子块、`case` 分支、`let`/`where` 绑定按块列对齐；跨行表达式必须缩进超过所在块列                                                                                                                                                           | `Frontend.Parser`、`Frontend.Parser.State`            |
| 关键字                | 硬关键字表见 `Frontend.Lexer.isKeyword`（`with` 是硬关键字，只在 do 块语句位置成立；`handler` 是表达式的硬关键字）；`export` / `abstract` 是软关键字（只在声明位置特定上下文生效）                                                                                      | `Frontend.Lexer`                                      |
| 私有构造子约定        | `_` 紧邻大写字母的标识符在模式里按构造子解析（`_C`）；单独 `_` 仍是通配，`_x` 是变量                                                                                                                                                                                    | `Frontend.Parser.State`                               |

- **布局帧栈**：解析状态保存显式的 `Layout` 栈。`LayoutBlock col` 要求跨行 token 的列大于
  `col`；`LayoutOff` 关闭布局，用于没有块边界的整段表达式（单表达式入口、class 头、模板洞）。
  进入 `data` 构造子 / `case` 分支 / `let`·`where` 绑定 / `record` 字段 / class 成员 /
  instance 体 / `do` 语句 / `handle` 子句这些块时压入首项列，退出恢复外层帧。
  括号 / 分隔符不打开新帧：括号内的续行仍按外层块列判定。
- **`do` 裸表达式语句**：语句循环已经确认首 token 与语句列对齐，表达式入口跳过首 token 的
  缩进判定；语句体后续行仍按 do 语句列判定。
- **`case` 分支块的收尾**：分支之后比分支列更深的 token，只有「不属于表达式之后的收尾」
  时才是缩进错误（`PS_UnexpectedIndentAfterCaseAlt`）。收尾 token 按语法角色判定：
  闭括号（`tokBracketStep` 结构化判定，含 `}`）、`,` / `;`、以及 `then` / `else` / `in` /
  `of` / `where`。入口：`Frontend.Parser.State.badCaseIndent`。

## 表达式

| 形式                | 例子                                                                                | 降级 / 语义落点                                                                                                                                                                                                           | 入口                                                          |
| ------------------- | ----------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------- |
| 应用                | `f a b`                                                                             | `EApp`                                                                                                                                                                                                                    | `Frontend.Parser`                                             |
| 中缀                | `a + b` / ``a `f` b``                                                               | parser 直接降级成 `EApp (EVar op) [l, r]`（源码顺序、右嵌套）；Loader 按可见 fixity 重排；未知符号运算符报错                                                                                                              | `Frontend.Fixity`、[operators.md](operators.md)               |
| section             | `(+)` / `(+ e)` / `(e +)`                                                           | `EVar op` / lambda；直接应用 `(+ e) a` 折叠成 `a + e`                                                                                                                                                                     | `Frontend.Fixity`                                             |
| `>>`                | `a >> b`                                                                            | `(>>=) a (\_ => b)`（用调用点可见的 `>>=`）                                                                                                                                                                               | `Frontend.Fixity.infixTerm`                                   |
| 一元负号            | `-1` / `-e`                                                                         | 负字面量 / `negate e`                                                                                                                                                                                                     | `Frontend.Parser`                                             |
| `if`                | `if c then a else b`                                                                | `TIf`（三段必写）                                                                                                                                                                                                         | `Elab.Term.Impl`                                              |
| `case`              | `case e of pat => body`                                                             | `Elab.Match` 模式矩阵；字面量分支降成 `if` 链；单 scrutinee                                                                                                                                                               | `Elab.Match`、[language.md](language.md)                      |
| `let`               | `let` + 绑定块 + `in body`                                                          | 顺序 let：`TApp (TLam x body) value`                                                                                                                                                                                      | `Elab.Term.Impl`、[language.md](language.md)                  |
| `where`             | `f x = e where` + 绑定块                                                            | 函数体后的绑定块（每个绑定必须写签名）                                                                                                                                                                                    | `Elab.Term.Support`、[language.md](language.md)               |
| lambda              | `\x, y => e`                                                                        | `ELam`；参数只能是名字（逗号分隔，无 `->` 形式、无参数模式）                                                                                                                                                              | `Frontend.Parser`                                             |
| `do`                | `let pat = e` / `pat <- e` / 裸表达式 / `with` 子句块                               | do 链（`@vuna@do@bind@*` 标记）；**最后一条必须是裸表达式**；`let` 是纯绑定；`pat <- e` 接受任意不可反驳模式，可反驳模式按普通 `case` 报穷尽性错误；`with` 之后同一块的剩余语句是被处理的动作（[effects.md](effects.md)） | `Frontend.Parser`、`Loader.Resolve`、[records.md](records.md) |
| `perform`           | `perform (Print s)`                                                                 | `Base.Effect.Core.performCoreLabel`                                                                                                                                                                                       | `Elab.Term.Impl`、[effects.md](effects.md)                    |
| `handle`            | `handle c { return x -> e`，随后每个 `C p k -> e` 一行，`}` 收尾                    | `handleWithLabel` / `handleWithAtLabel`                                                                                                                                                                                   | `Elab.Term.Impl`、[effects.md](effects.md)                    |
| `with`              | `with fun C p -> e`（单子句同行）或 `with` + 同列子句块，随后是同一 do 块的剩余语句 | 处理整个 op 族、无 `return` 子句；合成 `@vuna@handle` 标记                                                                                                                                                                | `Elab.Term.Impl`、[effects.md](effects.md)                    |
| `handler`           | `handler` + 缩进子句块（`return` 子句在前，op 子句用 `fun` / `ctl`）                | 一等 handler 值：`Eff (EffLabel F :: r) a -> Eff r b`；合成 `@vuna@handler` 标记，Elab 重写成 `\comp -> @vuna@handle`                                                                                                     | `Elab.Term.Impl`、[effects.md](effects.md)                    |
| `with <expr>`       | `with h`（`with` 之后不是 `fun` / `ctl`），随后是同一 do 块的剩余语句               | 作用域 handler 的一等值形态：语义是 `h body`；合成 `@vuna@with@h` 标记                                                                                                                                                    | `Elab.Term.Impl`、[effects.md](effects.md)                    |
| 记录构造            | `Point { y = 2, x = 1 }`                                                            | 合成位置构造子应用；字段必须写全、必须写 `=`                                                                                                                                                                              | `Elab.Records`、[records.md](records.md)                      |
| 记录更新            | `{ p \| x = 3 }`；可直接作实参 `f { p \| x = 3 }`                                   | `TRecUpd`（语义 = 单分支 case）。实参位置的 `{ name \|` 按更新解析，`{ field = …` 仍是记录字面量                                                                                                                          | `Elab.Term.Impl`                                              |
| 字段访问            | `p.x` / `s.start.x`                                                                 | `TProj`；刚性类型变量走 `HasField`                                                                                                                                                                                        | `Elab.Term.Impl`、[records.md](records.md)                    |
| 列表字面量          | `[]` / `[a, b]`                                                                     | 保留名 `@vuna@list@nil` / `@vuna@list@cons`，按期望族展开成 `Nil` / `(::)`                                                                                                                                                | `Elab.Term.Impl`、[language.md](language.md)                  |
| 行字面量            | `[Fetch]` / `[EffLabel ConsoleOp]`                                                  | 与列表同一语法；行位置的裸标签包成 `EffLabel`，已写 `EffLabel f` 的原样使用                                                                                                                                               | `Elab.Term.Impl`、[effects.md](effects.md)                    |
| 模板字符串          | `"hi ${name}"`                                                                      | `Base.Class.Template.interp e` + `++` 链                                                                                                                                                                                  | `Loader.Resolve`、本页「模板字符串」                          |
| 洞                  | `_` / `?name`                                                                       | goal（check 位必须有期望类型）                                                                                                                                                                                            | `Elab.Term.Support`、[language.md](language.md)               |
| 内置宏              | `log! "level" msg` / `mark! name`                                                   | `Loader.Expand` 展开成隐藏 runtime 原语                                                                                                                                                                                   | `Loader.Expand`                                               |
| 元组                | `(a, b, c)`                                                                         | 扁平 n 元应用 `Base.Data.Tuple.TupleN a b c`（N = 2..8 的闭合集合；超出报 `PS_TupleTooManyElements`）；糖绑定 canonical 族，用户自定义同名 `TupleN` 不捕获                                                                | `Frontend.Parser`、`Loader.Resolve`                           |
| unit                | `()`                                                                                | 类型位置是 `Unit`，值 / 模式位置是 `MkUnit`（要求可见）                                                                                                                                                                   | `Loader.Resolve`                                              |
| 类型标注            | `(e : T)`                                                                           | parser 编码成 `@vuna@ascribe`，Elab 在应用处按 `T` 检查 `e`                                                                                                                                                               | `Elab.Term.Impl`                                              |
| 低优先级应用 / 管道 | `f $ x` / `x \|> f`                                                                 | 普通运算符：定义与 fixity 都在 `Core`                                                                                                                                                                                     | [operators.md](operators.md)                                  |

不支持：guard、`\case`、range、comprehension（见文末「已决边界」）。

## 模式

| 形式                     | 例子                         | 说明                                                                                        | 入口                                     |
| ------------------------ | ---------------------------- | ------------------------------------------------------------------------------------------- | ---------------------------------------- |
| 构造子                   | `C p q`、`x :: xs`、`Just y` | 同名构造子按期望族 / scrutinee 族定向解析                                                   | `Elab.Match`、[language.md](language.md) |
| 符号构造子               | `(<+>) p q`、`(::)`          | 声明位带括号，使用位裸写                                                                    | `Frontend.Parser`                        |
| 字面量                   | `42` / `"s"`                 | Nat 按 `Zero` / `Succ` 构造子模式展开；`Int` / `String` 走字面量分支，必须带变量 / `_` 兜底 | `Elab.Match`                             |
| 变量 / 通配              | `x` / `_`                    | 兜底只能放最后一个分支                                                                      | `Elab.Match`                             |
| as-pattern               | `x@pat` / `_@x`              | 整个值绑定到 `x`；case 分支里降成 `let`                                                     | `Elab.Match`                             |
| 记录模式                 | `R { x = p, y }`             | 可省略字段（= 通配）；`{ y }` 是 pun                                                        | `Elab.Records`                           |
| 列表模式                 | `[]` / `[a, b]` / `x :: xs`  | 按 scrutinee 族展开                                                                         | `Elab.Term.Impl`                         |
| 元组模式                 | `(a, b)` / `(a, b, c)`       | 扁平匹配 `Base.Data.Tuple.TupleN`；`()` 是 `MkUnit`                                         | `Elab.Match`                             |
| 重复 binder              | `f x x = ...`                | 拒绝（`PS_RepeatedPatternBinder`）；不实现相等约束                                          | `Frontend.Parser`                        |
| `let` / `where` 绑定左端 | `MkPoint x y = e`            | 必须不可失败（穷尽）；绑定出的名字在后续绑定与 body 可见                                    | `Elab.Term.Impl`                         |

不支持的模式形式：guard、view pattern、pattern synonym、浮点字面量模式。

## 类型表达式

| 形式         | 例子                                                                                          | 说明                                                                                                                                                                                                                                           | 入口                                                                |
| ------------ | --------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------- |
| 宇宙         | `Type`                                                                                        | `Type : Type` 被拒绝；无累积性                                                                                                                                                                                                                 | [types.md](types.md)                                                |
| Pi binder    | `(x : T) -> U` / `{x : T} -> U`                                                               | 显式 / 隐式；同一组多名字展开成嵌套 Pi（`(x y : T) ->`）                                                                                                                                                                                       | `Frontend.Parser.parsePiBinder`                                     |
| 箭头效应行   | `Int ->{ConsoleOp} Int` / `Int ->{ConsoleOp \| e} Int` / `Int ->{ \| e} Int` / `Int ->{} Int` | 条目是效应族名，`\|` 后面是开行尾变量（签名自由名，隐式量化成 `Row`）；`{}` 是显式空行（与 `Int -> Int` 定义性相等），`{e}` 是单条目；行只能写在最后一个箭头上（`Int -> Int ->{ConsoleOp} Int`），余域因此是 `Eff` 动作；具名 Pi binder 不写行 | `Frontend.Parser.parseArrowRowCod`、`Elab.Term.Impl.inferArrowFuel` |
| QTT 量词     | `(0 x : T) -> U` / `(1 x : T) -> U` / `(? x : T) -> U`                                        | 0 = 擦除，1 = 线性（恰好一次），`?` = 仿射（至多一次），缺省 = ω                                                                                                                                                                               | [types.md](types.md)                                                |
| 自由小写名   | `vhead : Vec n a -> a`                                                                        | 自动量化为隐式参数（`{a : Type}` 等），不需要显式 `forall`                                                                                                                                                                                     | `Elab.Driver`、[types.md](types.md)                                 |
| 约束前缀     | `f : Eq a, Show a => a -> String`                                                             | 允许顶层签名、`where` / `let` 绑定签名、class 方法与 class 头；`axiom` / 构造子 / 字段 / instance 方法报 `PS_ConstraintUnsupportedHere`                                                                                                        | [records.md](records.md)                                            |
| 类型层字面量 | `Vec 3 a`、`Box "books"`                                                                      | 只放行 `Int` / `String`；其它（含浮点）报 invalid type expression                                                                                                                                                                              | [types.md](types.md)                                                |
| 索引族应用   | `Vec (Succ n) a`                                                                              | 索引构造子按名字解析                                                                                                                                                                                                                           | [types.md](types.md)                                                |
| 元组类型     | `(Int, String)`                                                                               | `Base.Data.Tuple.Tuple2 Int String`（扁平，不嵌套；糖绑定 canonical 族）                                                                                                                                                                       | `Loader.Resolve`                                                    |
| unit 类型    | `()`                                                                                          | `Unit`                                                                                                                                                                                                                                         | `Loader.Resolve`                                                    |

不支持：类型层 lambda `\n => ...`、类型位置 `_` 洞、`f {e}` 隐式实参、`@T` 类型应用、
`(n ** p)`。`Sigma (\n => ...)` 因类型 lambda 缺失写不出来。箭头行支持闭行与开行尾，
行只能写在最后一个箭头上（写在前面的箭头上报 `TC_EffectArrowPlacement`）；按箭头行的
调用点效应推断 / 子效应还没有语法与类型规则（gh#1154）。

## 声明

| 形式                 | 例子                                                                            | 说明                                                                                                                     | 入口                                                            |
| -------------------- | ------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------ | --------------------------------------------------------------- |
| `data`               | `data Vec : Nat -> Type -> Type where (::) : ...` / `data Color = Red \| Green` | 参数是裸名字（不能写 kind 注解）；完整体逐行 `C : Ty`，紧凑体用 `= A \| B`；Type-1 族合法                                | `Elab.Data`、[types.md](types.md)                               |
| `newtype`            | `newtype UserId = MkUserId Int`                                                 | 位置透明包装：单构造子、单运行时字段；类型别名 + 构造 / 模式恒等                                                         | `Elab.Representation`、[records.md](records.md)                 |
| `record`             | `record Tagged a b where value : a`                                             | 名义类型 + 合成位置构造子；字段访问 / 更新 / 模式都按字段表；恒装箱                                                      | `Elab.Records`、[records.md](records.md)                        |
| 派生                 | `deriving (Show, Eq)` / `deriving (Enumerate)` / `deriving via field (Show)`    | `Elab.Derive` 展开；`via field` 走字典委托                                                                               | `Elab.Derive`                                                   |
| metric 子句          | `metric struct` / `metric field f` / `metric sum f1 f2`                         | 尺寸度量：贴在 `data` / `newtype` / `record` / `axiom` 的 body（与 `deriving`）之后；六种形态是闭合枚举，`opaque` 推出 ⊤ | `Elab.Metric`、代价分析                                         |
| `class` / `instance` | `class Eq a where (==) : ...`                                                   | 无默认方法、无关联类型、无命名实例                                                                                       | [records.md](records.md)                                        |
| `effect`             | `effect console` + `fun print : String -> Nat`                                  | op 族与 sender 由 `Loader.Effects` 展开；`ctl` 与类型参数报 `TC_EffectDeclUnsupported`                                   | [effects.md](effects.md)                                        |
| `alias`              | `alias io = <ConsoleOp, ClockOp>`                                               | 行缩写：加载期降级成 `io : Row` + `io = [...]` 的零参定义；效应行里按集合并展开                                          | `Loader.Effects.expandAliases`、[effects.md](effects.md)        |
| `axiom`              | `axiom t : Type`                                                                | 无体 / 类型层；运行时使用报 `CG_AxiomAtRuntime`                                                                          | `Elab.Data`、[language.md](language.md)                         |
| 抽象修饰             | `opaque` / `transparent` / `abstract`                                           | 对下游隐藏 / 显式默认 / 本模块 seal                                                                                      | [language.md](language.md)                                      |
| 签名                 | `f : C a => A -> B`                                                             | 可带约束前缀；η 收缩：子句参数少于签名时 body 须已是函数值                                                               | `Elab.Class`、[language.md](language.md)                        |
| 子句块               | `f 0 = ...` 紧接 `f n = ...`                                                    | 同名子句必须相邻成块（块内只有空行 / 注释）；零参定义只能一条；子句不得被前面的子句覆盖                                  | `Frontend.Parser`、`Elab.Match`、[language.md](language.md)     |
| fixity               | `infixl 6 +` / `infixr 5 ::` / `infix 4 ==`                                     | 声明位在 imports 之后、第一个声明之前；**不接受 `= target` 别名**                                                        | `Frontend.Parser.parseFixityDecl`、[operators.md](operators.md) |
| 运算符定义           | `(<+>) : Int -> Int -> Int` + `(<+>) = add`                                     | 符号名与标识符同等；声明位带括号                                                                                         | [operators.md](operators.md)                                    |

不支持：`type` 关键字、`mutual`、`syntax` / `notation` 规则。

### `metric` 尺寸度量

`metric` 是类型声明上的子句，紧跟 body 或 `deriving` 之后（每类型最多一条）：

```vuna
record Queue a where
  queueFront : List a
  queueBack : List a
  queueCount : Int
metric sum queueFront queueBack

axiom Hidden : Type
metric opaque
```

形态词是闭合枚举：

| 形态                   | 含义                                                 |
| ---------------------- | ---------------------------------------------------- |
| `metric struct`        | 结构度量：`data` / `record` 的默认形态               |
| `metric field f`       | 读 `record` 的计数字段 `f`                           |
| `metric sum f1 f2 ...` | 若干字段之和，例如 `metric sum queueFront queueBack` |
| `metric size`          | 容器的 `size` 计数                                   |
| `metric index`         | 类型索引 `n`，例如 `Vec n a` 的 `n`                  |
| `metric opaque`        | 分析器按 `⊤` 处理，不猜尺寸                          |

`field` / `sum` 要求宿主是带字段表的 `record`：字段不存在或落在 `data` / `newtype` 上报
`TC_MetricBadField`；类型层 `axiom` 只接受 `opaque`，其余形态报 `TC_MetricMisplaced`。
`metric` 后面必须跟形态词，写第二条 `metric` 行是语法错误。度量由代价分析消费：表条目用
`MetricDecl` 绑定形式参数的度量，逐定义分析的口径与当前边界见 [cost.md](../tooling/cost.md)。

## 模块、导入与导出

| 形式            | 例子                                                                            | 说明                                                          | 入口                                         |
| --------------- | ------------------------------------------------------------------------------- | ------------------------------------------------------------- | -------------------------------------------- |
| 模块头          | `module A.B where` / `module A.B (x, T(..), module C) where`                    | 括号列表给出该模块的导出集；没有列表 = 不导出（模块默认私有） | `Frontend.Parser.parseModDecl`               |
| import          | `import M` / `import qualified M` / `import M as P` / `import qualified M as P` | 四种引用形态：裸名 / 弱限定短名 / 强 alias / 完整模块名       | `Loader.Modules`、[language.md](language.md) |
| 命名空间 import | `import A.X as Y`                                                               | 必须写 `as`；等价于按 A 导出的命名空间路径 X 找目标模块       | `Loader.Modules`                             |
| 逐定义导出      | `export f : T` / `export data T(..)` / `export T(A, B)`                         | 模块默认私有；`T` 只导出类型，`T(..)` 导出全部构造子          | `Loader.Modules`                             |
| 重导出          | `export import M (x, T(..))` / `export module M` / `export module M as X`       | 平铺 vs 只导出命名空间路径                                    | `Loader.Modules`                             |
| 导出方式互斥    | 模块头导出列表与逐定义 `export` 不能同时出现                                    | 同时写报 `RN_DuplicateExport`（`module header`）              | `Loader.Load.computeExports`                 |

## 效应表面语法

| 形式          | 例子                                                                                   | 说明                                                                                                                                      | 入口                                                         |
| ------------- | -------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------ |
| 行类型        | `Eff [ConsoleOp, FooOp Nat] Nat`                                                       | 行就是列表字面量，元素是效应族（裸标签自动包成 `EffLabel`）                                                                               | [effects.md](effects.md)                                     |
| 显式标签条目  | `Eff [EffLabel ConsoleOp] Nat`                                                         | 与 `Eff [ConsoleOp]` 等价；每族只出现一次                                                                                                 | [effects.md](effects.md)                                     |
| 效应行        | `Eff (EffLabel ConsoleOp :: r) a`                                                      | 行是条目集合，`::` 是条目 + 尾；调用点按集合合一                                                                                          | [effects.md](effects.md)                                     |
| 箭头行        | `a ->{ConsoleOp, ClockOp} b` / `a ->{ConsoleOp \| e} b` / `a ->{ \| e} b` / `a ->{} b` | 条目 + 可选的 `\|` 开行尾；`{}` 是显式空行（与 `a -> b` 定义性相等），尾变量隐式量化成 `Row`；行只能写在最后一个箭头上，余域是 `Eff` 动作 | `Frontend.Parser.parseArrowRowCod`、[effects.md](effects.md) |
| 行缩写        | `alias io = <ConsoleOp, ClockOp>` / `a ->{io, ConsoleOp} b`                            | `alias` 是上下文关键字（`alias <名> = <条目…>`）；行位置出现 `Row` 类型的名字按集合并展开，重复条目折叠                                   | `Loader.Effects.expandAliases`、[effects.md](effects.md)     |
| `perform`     | `perform (Print s)`                                                                    | 结果类型 = op 的索引                                                                                                                      | `Elab.Term.Impl`                                             |
| `handle`      | `handle comp { return x -> pure x`，随后每个 `Print msg k -> ...` 一行，`}` 收尾       | 省略 `return` 时是 `\x => x`                                                                                                              | `Elab.Term.Impl`                                             |
| `effect` 声明 | `effect console`，随后每行 `fun print : String -> Nat`                                 | 生成 op 族 `ConsoleOp` 与 sender `print`（`ctl` / 类型参数暂不支持）                                                                      | `Loader.Effects`、[effects.md](effects.md)                   |

不支持：`Op@name` / `f@name` 实例名（表达式位置没有 `@` 实例名语法；`@` 只剩 pattern as-pattern）、`consolePrintAt` 形式的具名调用、
`Defaulted` / `:=` 默认参数。

## 洞与宏

| 形式             | 规则                                                                                                                                             | 入口                                     |
| ---------------- | ------------------------------------------------------------------------------------------------------------------------------------------------ | ---------------------------------------- |
| 匿名洞 `_`       | 只能在表达式 check 位；模式位报 `ExpectedPattern`，类型位按未绑定名报错                                                                          | `Elab.Term.Support`                      |
| 命名洞 `?name`   | `?` 与标识符紧邻；同名多次是互相独立的洞；未解报 `TC_UnsolvedHole`                                                                               | `Elab.Term.Support`                      |
| 宏调用 `name!`   | `!` 与名字**紧邻**才算宏；`a ! b`（有空格）是普通中缀；`!=` / `!!` 不触发                                                                        | `Frontend.Parser.macroBangAt`            |
| 宏调用的语法节点 | 每次调用（含嵌套）是树里的 `macro` 节点（载荷 `SemMacro name arity`）；`Frontend.MacroMap.macroCallsOf` 列出调用表，`vuna-dev macro FILE` 打印它 | `Frontend.Cst`、`Frontend.MacroMap`      |
| 展开节点的身份   | 生成节点的 span = 调用点、id = `Ast.synthNodeRef`（`synthNodeIdBase + 调用点起点`）；`isSynthNodeRef` 可判定、`macroCallSynthId` 给出对应调用    | `Frontend.MacroMap`、`Loader.Expand`     |
| 参数贪婪         | `f log! "debug" x` 解析为 `f (log! "debug" x)`；块实参用括号                                                                                     | `Frontend.Parser`                        |
| 内置宏集合       | `log!` / `mark!`；都展开成隐藏 runtime 原语，不需要 import                                                                                       | `Loader.Expand`                          |
| 用户宏声明       | `macro name p1 p2 = body`；模板是单个表达式，参数是语法洞                                                                                        | `Frontend.Parser.parseMacroDecl`         |
| 用户宏可见表     | 本模块 → 直接 import → import 传递闭包（与 fixity 同一条闭包口径）；同层歧义报 `RN_AmbiguousMacro`                                               | `Loader.Macro`、`Loader.Load.macroTiers` |
| 用户宏卫生       | 模板 binder 换成 `#macro…`；模板自由名在定义模块解析并用 `@vuna@macro@ref@` 标记保护；嵌套宏按定义模块展开                                       | `Loader.Macro`、`Frontend.Reserved`      |

不支持：模式位置 / 声明位置调用、`Mod.name!` 限定调用、模式宏、宏生成宏、typed macro。

## 模板字符串与多行字面量

插值与多行都是**纯语法糖**：`Loader.Resolve` 在名字解析后把 `"text ${e} rest"` 降级成
`Base.Class.Template.interp e` 与 `++` 链（空文本块跳过）；Elab / 代码生成看不到模板节点。
转换由 base 的 `Interp` 实例决定：`Show a => Interp a` 是兜底，`Interp String` 是具体实例
（原样输出，不加引号）；具体实例之间仍禁止重叠。缺实例报 `TC_InterpNoInstance`，不提供
`deriving (Interp)`。

- 洞内是任意表达式（可嵌套模板 / `let` / `case` / `do`），**不支持**模式；
  `${}` 空洞报 `PS_TemplateHoleEmpty`，未闭合报 `LX_UnterminatedInterpolation`。
- `""" ... """` 逐字保留内容（换行 / tab / 引号都算），只丢掉紧跟开引号的那一个换行；
  不做 dedent；`fmt` 的规范形与这条规则一致。
- 共用转义 `\n \t \r \" \\ \'` 与 `\$`（字面 `${`）；文本里 `$` 紧跟 `{` 时 `fmt`
  自动写成 `\$`。
- 洞内类型必须有 `Interp`（或 `Show`）；String / Int / Nat / Float 洞有静态快捷路径，
  其它类型走兜底实例。`${...}` 里的注释会被词法跳过、不进 AST（`fmt` 会丢失）。
- 仓库源码约定：字面量 + 值的拼接用模板，`++` 只用于纯值拼接或逐段构造字符串（优先
  `strConcatMany`）；固定多行文本用 `"""` 且只作为整个 RHS；base 模块用模板要显式
  `import Base.Class.Template`。

## 工具面约定

Fmt 按源码顺序与括号打印（不按 fixity 重排，新增表面形式必须能幂等打印回去）；Lint 的
`list-literal` / `pair-sugar` / `nat-literal` 只归一闭合链，模式里的 `::` 与裸构造子名不动；
Index / LSP 不把洞名、宏标记、as-pattern 绑定当引用；工具用的 `PmTool` 跳过部分严格检查，
但子句块规则（`PS_ClauseNotAdjacent` / `PS_DefinitionDuplicate` / `PS_ClauseShadowed`）两种模式
同判。规则细节见 [fmt.md](../tooling/fmt.md) 与 [lint.md](../tooling/lint.md)。

## 已决边界（不做）

| 形式                                    | 现状与理由                                         |
| --------------------------------------- | -------------------------------------------------- |
| guards（函数 / case / let）             | 无；与穷尽性 + 模式矩阵组合成本高                  |
| lambda 参数模式                         | 参数只能是名字（无签名 lambda 没有期望类型）       |
| `\case`                                 | 无；写 `case`                                      |
| `case` 多 scrutinee                     | 无专用语法；写 `case (a, b)`                       |
| 多 binder 重复（非线性模式）            | 拒绝；需要相等约束                                 |
| Sigma `(n ** p)` / 依赖对               | 无 `Sigma`；`**` 是未知运算符，阻塞于类型层 lambda |
| 类型层 lambda / section                 | 报 invalid type expression                         |
| `with` / `rewrite` / `sym` / `trans` 糖 | 无                                                 |
| list range / comprehension              | 无（`List.range` 是库函数）                        |
| `RecordWildCards` `{..}`                | 无（模式 pun 已支持）                              |
| `TypeApplications` `@T`                 | `@` 已用于 as-pattern 与解析器保留语法             |
| `MultiWayIf` / `ado` / unicode 语法     | 无                                                 |
| 十六进制 / 下划线数字 / 指数            | 无                                                 |
| `type` 关键字                           | `newtype` 支持，`type` 不做                        |
| 命名实例 / 默认方法 / 关联类型          | 刻意不做                                           |
| 用户宏的模式 / 声明位置、typed macro    | 表达式模板宏支持，其余不做                         |

## 相关阅读

- 语言语义与模块系统：[language.md](language.md)
- 类型规则与擦除：[types.md](types.md)
- 记录、class、`do`：[records.md](records.md)
- 运算符与 fixity：[operators.md](operators.md)
- 效应语法与语义：[effects.md](effects.md)
- 前端实现（Lexer / Parser / Loader）：[../compiler/pipeline.md](../compiler/pipeline.md)

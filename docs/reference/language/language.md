# 语言语义与模块系统

本页写 vuna 的**语言语义**与模块系统：绑定块、`axiom` / `opaque` / `abstract`、η 收缩、
子句块、洞与宏的语义、`case` 匹配、模块解析与导出、三个命名空间，以及包 → 模块根与命名
契约。写法本身（词法、降级表、工具约定）见 [syntax.md](syntax.md)；类型规则见
[types.md](types.md)；记录 / class / `do` 见 [records.md](records.md)。

## 语义要点

- 类型：`Int` / `String` / `Float` 是语言 primitive 类型；`Bool` / `List` / `Nat` / `Fin` /
  `Unit` / `Vec` / `Ordering` 是 `Core` 的普通 `data` 声明（`Base.Data.*` 重导出）。类型签名
  参与精化，运行时是否保留由擦除判据（`Rig`）决定。
- **类型表达式里的字面量**：签名、族 kind、构造子索引里只放行 `Int` / `String` 字面量
  （`Vec 3 a`、`Box "books"`）；其它字面量（包括浮点）报 `invalid type expression`。
- **列表 / 行字面量与模板串**：列表字面量按**期望族**展开（`List` / `Vec` / `Row` / 用户
  同形族），行位置的元素补默认实例名或 `@name`；模板串降级成
  `Base.Class.Template.interp` 调用（见 [syntax.md](syntax.md)）。
- **`record` 不降级成 `data`**：`Elab.Data` 直接精化 `DRecord`，内部保留合成位置构造子服务
  构造 / 模式 / 字段投影；语义见 [records.md](records.md)。
- **零成本表示**：`newtype`（单构造器单运行时字段）表示为字段类型的 OCaml 类型别名，不改变
  类型检查与 `deriving` 语义；判据见 [records.md](records.md)。
- `main` 必须是零参数定义；展示由编译器钩子完成（`Int` / `Nat` → 十进制、`String` →
  `strShow`、`Bool` → `True` / `False`、`Float` → `floatRender`）。`show` 是 `Core` 的
  `Show` class 方法，不是 `main` 的展示钩子；核心求值路径只展示 `Int` / `Nat` / `String` /
  `Bool`（`main : Float` 也支持），归约边界见 [primitives.md](primitives.md)。
- 内建值（`Vunac.Base.Intrinsics.allIntrinsics` 里用户可见的项）：`+ - * /`、`&& ||`、`++`、
  `strFromInt` / `strUnpack` / `strPack` / `strLength` / `strConcatMany` /
  `strSubstTemplate` / `strHash` / `strAt` / `strShow`、`timeUs` 与位运算原语；宽度、编码与
  核心求值边界见 [primitives.md](primitives.md)。
- **运算符 = 方法名**：`==` / `/=` / `<` / `<=` / `>` / `>=` 是 `Core` 的 `Eq` / `Ord`
  class 的方法，`+` / `-` / `*` / `/` 是 `Num` 的方法。`a == b` 与 `(==) a b` 同义；Int /
  String 上由内建实例特化，其它类型走字典。落点规则见 [operators.md](operators.md)。
- 效果入口**只有 `Base.Effect.*` 的标签 + handler**（`consolePrint` / `fsReadFile` /
  `envGetEnv` / `selfExit` …）；宿主层原语是隐藏的 `@vuna@prim_eff_*` / `@vuna@host@*`
  （只有第一方包可引用）；`effTimeUs` 是唯一可见的效果内建（`Eff [] Int`）。没有 manifest
  门控；见 [effects.md](effects.md)。
- `&&` / `||` 短路求值：先求左操作数，左侧能决定结果时不求值右侧；`if` 同样只求选中分支，
  条件卡在变量上时保持 stuck。
- **类型身份**：`Int` / `String` / `Float` 是语言 primitive 类型；`Bool` / `List` / `Nat` 是
  `Core` 里的普通 `data` 声明（canonical 身份按声明处判定，`Base.Data.*` 重导出），`Core`
  对每个模块自动可见。用户写同名 `data` 是普通声明，不与 canonical 冲突；`True` / `False` /
  `(::)` / `Nil` 与其他构造子一样**按声明身份**解析。规则见 [primitives.md](primitives.md)。

## `let` / `where` 绑定块与显式签名

`let` 与 `where` 共用同一套**绑定块**模型（顺序作用域 + 可选签名），实现只有一份
（parser 的 `parseBindingItemsAt` / `bindingItemsToBinds`，Elab 的 `checkBindingSigs`）。

```vuna
f : Int -> Int
f x = g x where
  h : Int -> Int
  h y = y * 2

  g : Int -> Int
  g y = h y + 1

g : Int
g =
  let
    k : Int
    k = 3
  in k + 4
```

- 两种记法只差一条约束：**`where` 块每个绑定必须写签名行**（缺签名报
  `[TC_WhereNeedsSig]`）；`let` 块的签名行可选，但**只有值 / 通配 / 模式绑定（`pat = expr`）
  可以省**——函数子句没有签名时落成待推断的 lambda，没有可检查的期望类型，精化期报
  `[TC_LambdaNoSignature]`。
- 签名行可以带 class 约束前缀（`go : Eq a => a -> Bool`）：自由小写名按**外层作用域之外**
  量化为隐式参数，约束生成**局部**字典 binder（`{_dctx<level> : Dict_C a}`），不提升到外层
  定义的签名上。细节见 [records.md](records.md)。
- 两种子句形态都支持：`pat = expr` 与函数子句 `name pats = expr`。
- **局部多 clause 函数**：同一名字的**相邻**多条子句合并成一个局部函数（`where` 与 `let`
  都支持），参数是任意模式，匹配语义与顶层函数子句一致（编译期走 `Elab.Match` 的模式矩阵，
  穷尽性同 `case`）。一条签名行覆盖该名字的**全部**子句（写在第一条子句之前）；非相邻的
  同名子句仍报 `[PS_WhereSigMultiClause]`。局部函数仍是**顺序作用域**：不能自递归 /
  互递归，需要递归时放到顶层定义组。

  ```vuna
  main : Int
  main = pick (Succ Zero) Zero where
    pick : Nat -> Nat -> Int
    pick Zero _ = 1
    pick (Succ _) Zero = 2
    pick (Succ _) (Succ _) = 3
  ```

- **`let` 模式解构**：左端可以是构造子 / 记录 / 字面量模式。语义等价单分支 `case`：模式必须
  不可失败（穷尽），否则报 `[TC_NotExhaustive]`；模式绑定出的变量在之后的绑定与 `in` body
  中可见。

  ```vuna
  main : Int
  main =
    let
      MkPoint x y = MkPoint 40 2
    in x + y
  ```

- 签名写在同名子句**之前**；悬空签名 / 重复签名 / 缩进越界都是 `PS_` 前缀的明确诊断
  （`PS_WhereSigNoDef` / `PS_WhereSigDuplicate` / `PS_WhereSigBeforeClause` /
  `PS_UnexpectedIndentInBinding`）。
- 有签名的绑定按签名以 checking 模式精化；无签名绑定走推断。
- 绑定块是**顺序作用域**：每个绑定只能引用它**之前**的绑定，不支持前向引用、自递归或
  互递归（递归放进顶层定义组，顶层定义组支持互递归 / 自递归 / 前向引用）。
- `where` 绑定的名字只在该函数体内可见（不导出、不参与模块导出列表），与顶层定义同名时以
  局部绑定为准；`let` 绑定同理只在该表达式内可见。
- `vuna fmt` 保留签名行并按「签名行 + 子句」输出（let 与 where 都幂等），缩进 2 空格。

## `axiom` 声明

`axiom name : Ty` 声明一个**无体 / 不透明**顶层：

```vuna
axiom t : Type
axiom step : t -> t

idT : t -> t
idT x = x
```

- axiom 是**擦除 / 类型层**定义：只参与类型检查与类型层计算，codegen 不生成运行时定义
  （`DtAxiom`，没有定义体）；
- 类型层引用合法（上面的 `t` 作类型常量、`step` 作类型层值）；签名里的自由小写名与普通
  签名一样量化为隐式类型参数（`axiom anyEq : a -> a` 等价 `{a : Type} -> a -> a`）；
- 运行时位置使用 axiom 是硬错误（`check` 与 `compile` 同一条诊断）：
  `[CG_AxiomAtRuntime] axiom ... cannot be used at runtime (it has no runtime definition)`；
- axiom 是普通顶层声明：名字自动 mangle、默认不导出、`export` 后可进模块导出表；同一名字
  不能再有定义体（`[TC_AxiomWithDefinition]`），也不能重复声明；
- `axiom` 是保留关键字。

## `opaque` / `transparent` / `abstract` 定义

```vuna
export opaque N : Type
N = Int

export transparent M : Type
M = Int
```

- `opaque` 定义体在**下游模块**的 deftbl 中不出现：跨包接口路径不会 delta 展开它，
  `ifaceHash` 只含名字 + 类型，不含体；定义模块自身仍需要体来检查 / 生成代码。
- `transparent` 是显式默认，等价于不写。
- `abstract` 让定义体在**本模块内**也不可展开（seal）；`opaque` 只对下游隐藏，定义模块仍可
  展开。
- 包 check/build（含增量路径）、单文件 `Dt.Check.dtCheckSource`、REPL / 表达式求值与
  `Dt.Eval.dtEvalFile` 均使用模块边界 seal；goal / tolerant 查询不复用模块过滤。
- 没有表示档位前缀：`data` 带 tag、`record` 恒装箱、位置透明包装写 `newtype`
  （见 [records.md](records.md)）。

## 签名的 class 约束

约束前缀（`f : Eq a, Show a => a -> String`）允许在：顶层签名、`where` / `let`（含 do-let）
绑定签名、class 方法签名，以及 class 头的父类前缀（`class Functor f => Applicative f where`）。
语义、绑定顺序、诊断与边界见 [records.md](records.md)。`axiom` / 构造子 / 记录字段 /
instance 方法签名写 `=>` 报 `[PS_ConstraintUnsupportedHere]`。

显式隐式 binder 可以写在约束之前（`{a b : Type} -> Convert a b => a -> b`）：同一 binder
组内的多个名字展开成嵌套 Pi，解析器把这段 Pi 前缀搬到返回类型上，约束本身仍是 `C a b`。
多名字 binder 同样适用于普通 `(x y : T) -> ...` / `{x y : T} -> ...` 形态。

## 成员约束与实例名

`Member n e r => ...` 是签名糖，不是 class：它展开成 `Member (Named n e) r`（`Member` 是
2 个索引的归纳族：行条目 + 行）。编译器生成隐式 `{_member : Member (Named n e) r}` 证明
binder（`Rig0`），并把 `n` / `r` 的域分别量化为 `String` / `Row`。

```vuna
consolePrint : Member n ConsoleOp r => String -> Eff r Nat
consolePrint s = sendCore (Named n ConsoleOp) "console" n (Print s)
```

- 隐式 `String` 实例名按 `RigOmega` 运行，定义体可按名字引用；resolver 只把 String 域隐式
  名与 `Member` ctx 的自由小写名加进子句作用域。
- 调用点不写实例名：裸标签行取默认 `"default"`，命名行按行解；多实例行用 `f@name` 显式选。
  实例名是静态的（行解或字面量），`@` 是可选隐式实参覆盖，不参与位置实参。
- `Member` 约束只在顶层签名支持，`where` / `let` 绑定签名里报 `[TC_ConstraintNotDict]`。
- 行、求解与 `rowRem` 的完整规则见 [effects.md](effects.md)。

## 源码写法惯例

vuna / base / compiler 三包源码统一按当前语言能力书写，新增 / 修改代码沿用：

- **签名不写可量化的类型参数**：自由小写名由精化器量化为隐式参数（`vhead : Vec n a -> a`
  等价 `{a : Type} -> ...`）；纯索引写 `{n : Nat} ->`，子句与调用点不手写该参数。
- **class 约束显式**：泛型函数依赖 Eq/Ord/Show 字典时在需要字典的那一层签名写 `Eq a =>`
  （顶层或 where/let 局部函数），不依赖 body 里 `==` 的隐式字典提升。
- **Bool 不做字面量搬运**：`if c then True else False` 写 `c`，`if c then e else False` 写
  `c && e`，`not (a == b)` 写 `a /= b`；单簇 helper 用 `Base.Data.Bool.not`。
- **单构造器类型用 `record` + 字段访问**：需要一等函数形态时用生成的字段选择器
  （`map Point.x`）或限定名 `R.x`，不手写位置访问器。
- **导出有两种互斥写法**：模块头导出列表（`module M (x, T(..)) where`）或逐定义 `export`；
  同一模块不能同时写（报 `RN_DuplicateExport`）。

## 函数定义与 η 收缩

定义子句的参数可以少于签名：剩余 Pi 与 body 的类型按 `conv` 做 **η 收缩**相容检查，所以
`f : Int -> Int` 配 `f = inc` 合法（body 本身就是函数值）。精化**不合成** `\_arityN` 参数；
body 不是函数值时按普通类型不匹配（`TC_TypeMismatch`）报错。参数**多于**签名报
`[TC_DefMoreParams]`。多 clause 与 where 绑定共用同一条精化路径。

### 子句块

顶层同名子句必须组成**连续块**（块 = 可选的 1 行签名 + 1 条及以上同名子句，块内只允许空行
与注释）：

- 别的声明、别的函数的签名、`infixl` 之类的 fixity 行、逐定义 `export` 行都会结束当前块；
  同名子句在其后再次出现报 `[PS_ClauseNotAdjacent]`（`PmTool` 与 `PmStrict` 同判）。
- **零参定义只能有一条子句**：`f = 1` 之后再写 `f = 2` 报 `[PS_DefinitionDuplicate]`。
- 子句**不得被前面的子句覆盖**：`f _ = 0` 之后再写任何 `f ...` 报 `[PS_ClauseShadowed]`
  （语法蕴含：变量 / `_` 顶，构造子同名同元数逐位，字面量同值，record 字段逐名）；并集覆盖
  （`f True` / `f False` 之后再写 `f _`）在精化期由模式矩阵判，报 `[TC_ClauseUnreachable]`。
- 判据只对**参数个数相同**的子句生效（arity 不同由 `[TC_DefMoreParams]` 单独报）；未知构造子
  族 / 重载构造子 / 覆盖性搜索耗尽燃料时不报。

## 洞（`_` / `?name`）

表达式（check 位）可以留洞：匿名 `_`，或命名洞 `?name`（`?` 与标识符**紧邻**）。洞在精化时
变成目标（goal）；LSP hover 报位置、目标类型与作用域内可见的绑定；未解的洞在 `check` /
`compile` / `build` 时报 `TC_UnsolvedHole`（命名洞的诊断带洞名）。

- 洞必须有**期望类型**：`f = ?goal` 这类推断位报 `TC_HoleNoExpectedType`，与 `_` 一致；
- 洞只在表达式位置：模式位置报 `ExpectedPattern`，类型位置按未绑定名报错；
- 同一个 `?name` 出现多次是**互相独立的洞**（不按名字共享求解）；
- `?` 只有紧邻标识符时才是洞；要写 `?` 运算符的中缀 / section 用空格分隔；
- 洞不进索引：`vuna-dev map` / references 不把洞名当引用。

## 宏（`name!`）

标识符后**紧邻**的 `!` 是一次宏调用：`log! "debug" "x"`。`!` 与名字之间不能有空格；带空格的
`a ! b` 仍是普通中缀运算符（`!` 也可以被 `infix` 声明），`!=` / `!!` 不触发。

- **参数按原子贪婪**：`f log! "debug" x` 解析为 `f (log! "debug" x)`；块实参用括号。
- **只出现在表达式位置**：模式位置不解析 `!`；宏也不能当函数值传递。
- **展开时机**：`Loader` 在 fixity 重排之后、名字解析之前做 AST→AST 展开
  （`Loader.Expand`），Elab / 后端 / 接口缓存只看到普通表达式；parser 用保留名
  `@vuna@macro@<name>` 编码调用，Fmt 反向渲染回 `name!`，Index 不把标记当引用。
- **span**：内置宏生成的节点继承调用点 span；用户宏的模板节点也贴到调用点（实参保留自身
  span），诊断可回溯到 `name!`。

### 内置宏

- `log! "level" msg` → `if @vuna@log@on level scope then @vuna@log@emit level scope msg else 0`，
  `scope` 是所在模块名、展开期烘入；`level` 必须是 `error|warn|info|debug|trace` 字面量，
  关闭或被 scope 过滤时 `msg` **不求值**，表达式返回 `Int 0`。
- `mark! name` → 瞬时标记事件。
- 内置宏在任何包可用、不需要 import；它们只引用隐藏 runtime 原语（`@vuna@log@*` /
  `@vuna@obs@*`），不生成 binder。

### 用户宏

```vuna
macro twice e = e + e

main : Int
main = twice! 21
```

- **声明**：`macro name p1 p2 = body`；零参写作 `macro name = body`。参数是语法洞（名字，
  不写类型），模板是单个表达式。
- **语义**：展开是参数替换——同一个参数在模板里出现几次就求值几次。
- **作用域**：宏名与 fixity 共用一套可见表——本模块声明 → 直接 import → import 传递闭包；
  同层两个不同定义报 `[RN_AmbiguousMacro]`。宏不额外受 `[export]` 门控（跨包仍受
  `[export].modules` 的模块加载门控）。`log` / `mark` 是保留名。
- **卫生性**：模板 binder 在定义期换成 `#macro…` 合成名；模板自由名在**定义模块**解析成
  canonical 名；模板里嵌套的宏按定义模块的可见表递归展开，循环报 `[RN_MacroCycle]`；参数洞
  与模板 binder 同名时报 `[RN_MacroParamShadow]`。
- **错误**：`[RN_UnknownMacro]` / `[RN_MacroArity]` / `[RN_DuplicateMacroParam]` /
  `[RN_DuplicateMacro]` / `[RN_LogLevelUnknown]` / `[RN_LogLevelNotLiteral]`。
- **边界**：宏只覆盖表达式位置（值 / 类型）；模式位置、声明位置、`Mod.name!` 限定调用、
  模式宏、宏生成宏与 typed macro 都不支持。

## `case` 分支与模式

`case e of` 的每个分支左端是模式：构造子模式（可嵌套）、`Int` / `String` 字面量模式、Nat
字面量模式（矩阵 / 覆盖率按 `Zero` / `Succ` 视图消费）、变量或通配。分支按书写顺序匹配：

- **as-pattern**：`x@pat` 匹配 `pat` 并把整个匹配值绑定到 `x`（`_@x` 等价 `x@_`）。可用于
  顶层 / 局部函数子句的参数与嵌套模式位置；带参数的内层模式需括号（`x@(t :: rest)`），
  变量 / 字面量 / 0 元构造子不需要。编译期由模式矩阵注入绑定（`Elab.Match`）；`case` 分支
  左端的 as-pattern desugar 为 `let` 绑定，scrutinee 是纯表达式，重复求值语义等价。
- **非线性格（重复绑定名）不支持**：同一子句的全部参数模式之间、同一模式内部的嵌套子模式
  之间、as 名与内层模式之间（以及同一个 `case` 分支 / `let`(`where`) 绑定 / `do-bind` 的
  模式内部）同名 binder 只能绑定一次，重复报 `[PS_RepeatedPatternBinder]`（不实现相等
  约束）。不同子句 / 分支 / 绑定各自独立作用域。
- 变量 / 通配兜底只能放**最后一个**分支，否则报 `TC_CatchAllNotLast`。
- `Bool` 的 `case` 只认 `True` / `False` / 变量 / 通配（`TC_BoolCaseRestriction`）。
- `Int` / `String` 的 `case` 必须有一个变量 / 通配兜底（`TC_IntStringCaseNeedsFallback`），
  字面量分支降级成嵌套 `if` 链；Nat 字面量模式按 `Zero` / `Succ` 视图参与矩阵，可与构造子
  模式混用，穷尽性由矩阵判定（`case n of 0 => a; Succ k => b` 即穷尽）。
- 不可达分支是**错误**：`TC_RedundantCtorBranch` / `TC_RedundantLiteralBranch` /
  `TC_BranchAfterCatchAll`；被索引排除的分支与分支上下文含空归纳族的分支可以**省略**，写
  出来报 `TC_ImpossibleBranchIndex` / `TC_ImpossibleBranchEmptyCtx`。
- 嵌套模式与同一构造子的多分支由模式矩阵降级（规范形：每构造子一个分支 + 变量子模式）。
  依赖索引的细化见 [types.md](types.md)。

## 模块系统

- **文件 = 模块**，加载语义由**包上下文**唯一决定：文件向上找最近的 `vuna.toml`，可用模块根
  = 该包 `lib/` + 依赖闭包各包的 `lib/`，`packages/shared/vunac-frontend/lib/Vunac/Frontend/Parser.vuna`
  ⇔ 模块 `Vunac.Frontend.Parser`。
- **无 manifest 的文件只有 base 上下文**：base 由 `VUNA_BASE` 覆盖，否则按可执行文件相对
  布局探测 `<exeDir>/base` 到 `<exeDir>/../../../base`，都找不到时明确报错；这类 ad-hoc
  单文件自动获得 `Core` 并注入 `Base`（显式 `import` 仍可用）。
- 模块按可用根查找；同名模块出现在多个根时是硬错误（不静默覆盖）。
- 路径段必须匹配 `[A-Z][A-Za-z0-9_]*`，路径 / 文件名与模块名**精确一致**，没有大小写映射。
- 入口文件按路径得到模块名：包入口固定是 `app/Main.vuna` ⇒ 模块 `Main`（`module Main where`
  可写、名字必须匹配；带导出面 / 重导出 / opacity 的头报 `LD_ModuleHeaderInEntryFile`）。
  `Main` 是**普通模块**：写接口、参与 `[layers]`、可被同包 app / test 模块 import；顶层名
  mangle 成 `Main.*`，但 `main` 是程序入口绑定，保持裸名且**永不出现在导出面**。依赖方与
  `lib/` 模块看不到它（`LD_ReservedEntryModule`）。其它文件入口（ad-hoc 单文件、
  `compile <file>`）没有模块名，等价匿名入口。目录入口（`check/build <dir>`）只认该目录
  自己的 `vuna.toml`，**不向上找**。
- 包模式下模块根由 `vuna.toml` 解析：本包 `lib/` + 依赖包 `lib/`（按依赖 DAG 排序，跨包只
  看得见依赖包 `[export]` 里的模块）。`app/` 是**本包模块根**：入口 / app / test 模块可以
  import 它；依赖方与 `lib/` 模块看不见它（`lib/` → `app/` 的 import 报 `LD_ModuleNotFound`）。
  app 文件按路径得到模块名，`module` 头可选（写了必须匹配）。
- 每个模块（含入口 `Main`）自动获得 `Core`，没有开关可以关闭；`Base` 不自动注入，需要标准库
  时必须显式 `import Base`（或具体 `Base.*`）。显式 `import Core` 时不重复注入，`Core` 自身
  不注入。
- `import` 只能在文件顶部，是**直接依赖**；循环导入是硬错误。重复 import 合并；重复 alias 或
  alias 与模块名同名不再在 import 期报错，而是形成限定名候选集，只在**使用点**无法唯一确定
  时报歧义。
- import 的四种形式（每个 import 产生四种引用形式：裸名、最后一段短名（弱限定）、显式
  alias（强限定）、完整模块名（强限定））：

  ```vuna
  import Vunac.Frontend.Ast              -- 依赖 + 自动 open：EVar 可直接用
  import qualified Vunac.Frontend.Ast    -- 只依赖：必须写 Vunac.Frontend.Ast.EVar
  import Vunac.Frontend.Parser as P      -- 依赖 + open，并可用 P.parseSource
  import qualified Vunac.Frontend.Lexer as L  -- 只依赖，并可用 L.PTok
  ```

  强限定优先；多个弱候选里只有一个模块导出该成员时才解析，否则在使用点报歧义。未使用的
  import 不参与冲突判定；alias 必须是单个大写段。同名的多个值候选会保留到精化：有期望类型
  时按类型选唯一可检查者，无期望类型或仍不唯一时报 `TC_AmbiguousName`。命名空间路径也可以
  直接作为 import：`import A.X as Y`（必须写 `as`）等价于按 A 导出的命名空间路径 X 找到
  目标模块并以 Y 限定使用；目标模块可以不在依赖包的 `[export]` 里。
- **逐定义导出**：模块默认 **module-private**，只有 `export` 标在定义前的名字对下游可见。

  ```vuna
  module Vuna.Math where

  export three : Int
  export data Nat(..) : Type where
    Z : Nat
    S : Nat -> Nat
  export record UserId(..) where
    raw : Int
  export class Show a(..) where
    show : a -> String

  export module Vunac.Base.Check       -- 导入 + 整模块重导出
  export import B (x, T(..))              -- 选择性重导出
  export module Base.Container.HashMap as HashMap   -- 只导出命名空间路径
  ```

  `export data T` 只导出类型（抽象，构造器不可见）；`T(..)` 导出全部公开构造器，`T(A, B)`
  只导出子集；record / class 同理。`export` 可写在 `opaque` / `transparent` 之前或之后；
  `export import` / `export module` 直接替换同模块的普通 `import`。导出项顺序不是语义。

  `export module C` 与 `export module C as X` 是两种模式：不带 alias 时把 C 的导出项**平铺**
  进本模块；带 alias 时**只导出命名空间路径**（下游 `A.X.insert`，同时保留完整路径
  `A.C.insert`），不平铺。路径条目按最长点号前缀匹配；符号的 canonical 身份仍是定义处。
- **私有性只看 `export`**：模块默认 module-private；`_` 前缀没有特殊私有含义，`export
  _helper` 是合法的。裸 `_` 仍不能作顶层名。
- **抽象类型**：导出项 `T` 只导出类型、不导出构造器，跨模块既不能构造也不能模式匹配。
- **模块路径不变式**：模块路径的最后一段是文件名、中间段是目录，目录本身不是模块。因此
  `packages/shared/base/lib/Base.vuna`（模块 `Base`）与 `packages/shared/base/lib/Base/Data/List.vuna`
  （模块 `Base.Data.List`）能在同一个根下共存；包门面可以直接命名为 `Base` 或 `Vuna`。
- 非限定名的查找顺序（值位置）：局部绑定 → 本模块值定义（定义 / 签名 / 实例名）→ 本模块
  构造子 → 内建（intrinsic）/ 精化器 prelude → 已自动 open 的 import 导出（先值项、再构造
  子）→ 本模块类型名 → import 模块导出的类型名（后两者是**类型作为项**的退路）。两个 open
  import 导出同名但指向不同定义时，裸名报歧义（指向同一定义的重复导出不算歧义）；import 只
  提供目标模块**导出集**中的名字。
- **构造子身份是「数据类型 + 构造子」**：data 构造子的 canonical 名是 `Module.Data.Ctor`
  （包入口是 `Main.Data.Ctor`，匿名 ad-hoc 入口是 `Data.Ctor`），record / class 保持
  `Module.Name`。因此不同数据类型可以有同名构造子（`List.Nil` 与 `Vec.Nil`）；codegen 按族
  限定生成 OCaml 名，诊断显示族短名。
- **构造子名重载**：裸构造子名在解析期收集候选（本模块 data/record 构造子 + 所有 open
  import 的 data/record 构造子），多于一个候选时交给精化器按**期望类型 / scrutinee 族**选
  canonical 构造子（值位置、应用实参、类型位置、`case` 分支、多子句函数、实例方法、局部
  函数都参与）。期望族未知时不默认到 `List`：多候选报 `[TC_AmbiguousCtor]`。显式
  `Data.Ctor`（如 `Vec.Nil`）永远无歧义；与本地**类型名**同名的 record / 双命名空间构造子
  仍保持本地词法遮蔽。
- **列表字面量按族通用展开**：parser 把 `[]` / `[a, b]` 解析成保留名
  `@vuna@list@nil` / `@vuna@list@cons`，精化器按期望族的短名 `Nil` / `(::)` 展开（`List` /
  `Vec` / `Core.Row` / 用户自定义同形族都可用）；期望未知时默认 `Core.List`。模式
  `[]` / `[a, b]` 同样按 scrutinee 族展开。
- **`::` 的家族定向解析**：`::` 是普通构造子名，`List`、`Vec` 与 `Core.Row` 都声明了它；写
  `x :: xs` 时按期望族 / scrutinee 族选 canonical 构造子，期望族未知时报
  `[TC_AmbiguousCtor]`。这也是 `Eff [..]` 行字面量与普通列表字面量能共用同一套糖的原因。
- **`Named` 是普通类型构造子**：`Named : String -> Type -> Type`，在类型位置正常引用；它只在
  行条目 / `Member` 语境下被编译器当作「带实例名的标签」解读，不做特殊名字放行。
- 限定名用**完整模块名**或 alias，永远不会歧义，但同样只解析目标模块的导出项；import 只算
  直接依赖，**不传递**：A import B，C import A 看不到 B 的名字——除非 A 用
  `export module B [as X]` / `export import B (x)` 显式重导出；`export module B as X` 导出的
  命名空间路径可以继续向下重导出，形成 `A.X.Y.name`。
- Loader 解析 import 图、做名字解析后 **flatten** 成一个 program（内部名字带模块前缀，如
  `Vunac.Frontend.Parser.parseSource`），解释器与 codegen 复用同一份实现；`show` 只显示
  最后一段。

## type / value 双命名空间

解析层有三个命名空间，与导出表的 kind 一一对应，**不存在一张拍平的总表**：

| 命名空间 | 内容 | 导出 kind |
| --- | --- | --- |
| 值 | 定义（DFun / 签名 / 实例名） | `val` |
| 构造子 | data 构造子、record 名、class 方法 | `ctor` |
| 类型 | data / record / class 的类型名 | `type` |

- **类型位置只查类型命名空间**：先本模块声明的类型名（**优先于内建名**——`Base.Data.Bool`
  重新声明 `Bool` 就靠这条），再内建类型名；小写名保持为隐式类型变量（未被本模块值定义占用
  时）。退化约定：非小写名找不到类型时按**索引构造子**解析（`Vec Zero a` 的 `Zero`），最后
  才退到本模块值定义（类型层 def，如 `sel : Nat -> Type`）。
- **值位置查值命名空间**：局部绑定 → 本模块值定义 → 本模块构造子 → 内建 → import 导出
  （值项、再构造子）→ **本模块类型名 → import 导出的类型名**（类型作为项的两级退路，与类型
  位置一样本模块优先）。
- **导入面的值与构造子同名**：两者都作为重载候选，使用点按期望类型选；应用头先按**结果
  类型**选，结果类型仍多命中时，再用第一个**显式实参**的类型逐个检查候选的第一个显式参数
  域（隐式参数用元变量剥掉），唯一命中才选。只有构造子候选时仍按族定向。无法唯一命中时报
  `TC_AmbiguousName`（推断位置一律报歧义）。
- **不同命名空间不互相遮蔽**：本模块声明的**类型**名不抢走同名的导入**值**；本模块的值定义
  也不进类型命名空间（除非走上面的类型层 def 退化路径）。
- 导出侧按名字各自的命名空间解析（裸 `T` 导出类型、`T(..)` 导出构造子）；解析器不把三张表
  拍平，精化器也不靠「kind 是不是宇宙」猜名字属于哪个命名空间。
- **跨模块类型层引用**：类型层 def 退化路径只看**本模块**同名值定义；跨模块类型层定义（含
  `axiom t : Type`）只要在本模块 import 的导出面里，类型位置的裸小写名也会解析到它（值 →
  构造子 → 类型顺序，与限定名 `M.t` 等价）。未导入 / 未绑定的小写名仍是隐式类型变量；显式
  `{a : Type}` binder 会遮蔽同名 import。
- **同名声明**：三套命名空间互不遮蔽；同模块 `data T` 与值 `T` 同名也可用——类型位置取族
  kind（`DtData.dtDataKind`），值位置取值签名；与数据族同名的值定义不做 delta 展开。

## 包 → 模块根、模块与类型命名契约

命名契约约束**包 → 模块根、模块名、类型名、跨包同名**四件事；新增包或新增公开模块前先核对。

**包拥有唯一模块根**：模块名由路径决定；每个包必须把所有 `[export].modules` 放在自己的根
下，跨包只通过依赖包的根引用。一个模块名只能属于一个包；层包可以共享顶层前缀（如
`Vunac.Frontend.*` 在 `vunac-frontend`，`Vunac.Driver.*` 在 `vunac`）。

| 目录 | `[package] name` | 模块根 |
|---|---|---|
| `packages/shared/core` | `core` | `Core` |
| `packages/shared/base` | `vuna-base` | `Base.*` |
| `packages/shared/vunac-frontend` | `vunac-frontend` | `Vunac.Frontend.*` |
| `packages/compiler/vunac-core` | `vunac-core` | `Vunac.Core.*` |
| `packages/shared/vunac-loader` | `vunac-loader` | `Vunac.Loader.*` |
| `packages/compiler/vunac-elab` | `vunac-elab` | `Vunac.Elab.*` |
| `packages/compiler/vunac-lowering` | `vunac-lowering` | `Vunac.Lowering.*` |
| `packages/compiler/vunac` | `vunac` | `Vunac.Driver.*` / `Vunac.Builtin.CoreState` |
| `packages/shared/compiler-base` | `vunac-base` | `Vunac.Base.*` / `Vunac.Builtin` |
| `packages/shared/ir` | `vuna-ir` | `Vuna.Ir.*` |
| `packages/compiler/vunac-native` | `vunac-native` | `Vuna.Target.Native.*` |
| `packages/tools/target-wasm` | `vuna-target-wasm` | `Vuna.Target.Wasm.*` |
| `packages/tools/cli` | `vuna` | `Vuna.Cli.*`（入口独占） |
| `packages/tools/toolchain` | `vuna-toolchain` | `Vuna.Toolchain.*` |
| `packages/tools/toolkit-core` | `vuna-toolkit-core` | `Vuna.Toolkit.*`（SourceScan / FixityCache / Changed / EffectExec / Cli） |
| `packages/tools/toolkit-semantic` | `vuna-toolkit-semantic` | `Vuna.Toolkit.*`（Index / Interp / TypeRender） |
| `packages/shared/plugin-kit` | `vuna-plugin-kit` | `Vuna.Plugin.*` |
| `packages/tools/dev` | `vuna-dev` | `Vuna.Dev.*` |
| `packages/tools/fmt` | `vuna-fmt` | `Vuna.Fmt.*`（引擎 + 命令层同包） |
| `packages/tools/lint` | `vuna-lint` | `Vuna.Lint.*`（命令层 `Vuna.Lint.Plugin` / `Spec`） |
| `packages/tools/lsp` | `vuna-lsp` | `Vuna.Lsp.*`（命令层 `Vuna.Lsp.Plugin` / `Spec`） |
| `packages/tools/repl` | `vuna-repl` | `Vuna.Repl.*`（命令层 `Vuna.Repl.Cli` / `Plugin` / `Spec`） |
| `packages/tools/test` | `vuna-test` | `Test.*`（app 用 `Test.App.*` / `Test.Cli.*` / `Test.Runner`） |
| `packages/tools/json` | `vuna-json` | `Vuna.Json.*` |
| `packages/tools/obs` | `vuna-obs` | `Obs` |

**命令插件三段式**：每个命令插件 `<Root>`（Fmt/Lint/Lsp/Repl/Dev/Test）用同一组模块名——
`<Root>.Cli`（命令分发入口，有独立分发壳时才拆出）、`<Root>.Spec`（命令表）、
`<Root>.Plugin`（describe / dispatch 注册，插件入口的唯一名字）。产品工具链没有独立插件根，
命令面放在 `Vuna.Toolchain.Commands`（命令表）与 `Vuna.Toolchain.Wiring`（接线）。

**模块命名**：

1. 模块名 = 主类型名或明确角色：`List` / `Maybe` / `Render` / `Codec` / `Load` / `Emit`。
2. 数据叶子可以用 `Model` / `Types`，但只放数据定义；状态、上下文、求值搬到独立模块。
3. 禁止无信息模块名：`Common` / `Aux` / `Support` / `Util` / `Misc`。门面命名为主类型
   （如 `Check`）或包根门面。
4. `Elab.BuiltinEnv` 专指编译器的内建签名 / 类型头翻译模块；不要把 `Prelude` 用作门面名。
   `Core` 恒注入，`Base` 必须显式 `import Base`。
5. 模块名必须覆盖其主要导出：加载主体不叫 `Flatten`，插值模块不叫 `Interp`，构建元数据不叫
   `Meta`，包内容不叫 `Source`。

**类型命名**：

1. 闭合集合（符号集、码集、规则集）用 enum + `deriving (Enumerate)`，消费点穷尽匹配；名字
   文本只作为显式 ABI / 展示映射保留在 enum 旁。
2. 错误码载荷类型统一 `*Error`（`TcError` / `LdError` / …），模块名取语义域（`Elab` /
   `Resolve` / `Codegen` / `Load` / `Package` / `LexParse` / `Usage` / `Internal`）。
3. 跨包核心类型必须加限定，禁止裸 `HostOp` / `Frame` / `Project` / `Spec` / `Registry` 在
   不同包指不同东西；重名时按所属包或领域加前缀（`TestHostOp` / `WsFrame` / `CaseSet` /
   `DescribeManifest` / `Catalog`）。
4. 类型名与模块名同时出现时，模块名应落在主类型或主职责上。

**改名**：改包名 / 模块根时，在同一 PR 内更新本表与目录图；模块清单与行数以 `vuna-dev map`
为准，不在文档里手写。

## 相关阅读

- 表面写法与降级：[syntax.md](syntax.md)
- 类型规则与擦除：[types.md](types.md)
- 记录、class、`do`：[records.md](records.md)
- 效应与行：[effects.md](effects.md)
- 包机制与工具链：[../tooling/index.md](../tooling/index.md)
- Loader 与名字解析实现：[../compiler/pipeline.md](../compiler/pipeline.md)
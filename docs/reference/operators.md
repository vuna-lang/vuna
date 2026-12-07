# 操作符与名字

本文是运算符语义的**唯一权威**：运算符与函数的关系、`Eq` / `Ord` / `Num` 的真源、fixity 声明的唯一
来源、可见闭包与去重、实例落点规则、内建特化、反引号 / section / 用户符号名，以及系统边界。
语言语法的形式清单见 [frontend-syntax.md](frontend-syntax.md)，class / 字典见 [type-system.md](type-system.md)，原语见
[primitives.md](primitives.md)。

## 终态模型

**运算符 = 有 fixity 的普通名字**：`a op b` 与 `op a b` 同义；`` a `f` b `` 与 `f a b` 同义。
运算符不拥有独立语义，也不存在「只有编译器能定义运算符」的第二套命名空间。

比较 / 相等 `==` `/=` `<` `<=` `>` `>=` **就是** `Vuna.Core` 的 `Eq` / `Ord` class 的方法名
（经 `Base.Class` / `Base` 门面可见）；算术 `+` / `-` / `*` / `/` **就是** `Vuna.Core`
的 `Num` class 方法名（经 `Base.Class` / `Base` 门面可见；内建四则对用户不可见，codegen / 核心求值仍
按 runtime 映射；用户实现 `Num` 配 `FromInt` 即可重载）。
class 方法、instance 方法与 data 构造子都可以用符号名声明。

**声明位带括号，使用位裸写**：`(==) : a -> a -> Bool`、`(<+>) x y = ...`、
`(::) : a -> List a -> List a`；使用时写中缀 `a == b`，把运算符当值/前缀应用时写
`(==)` / `(==) a b`。fmt 以带括号为规范形式。

一元负号：前缀 `-` 在数字字面量上直接成为负字面量（`-1`，`(-1)` 与 `(- 1)` 按
`-` 与数字是否紧邻区分）；其它表达式展开成 `negate e`，`negate` 是独立的
`Base.Class.Neg` class（`Int` / `Float` 有实例）。`Nat` 没有加法逆元，`-x : Nat` 是类型错误；
`f - 1` 仍是二分减法。

## 机制（`Vuna.Compiler.Loader.Fixity`）

1. **parser 不做优先级**：中缀链按源码顺序**右嵌套**，但降级成普通应用
   `EApp (EVar op) [lhs, rhs]`（`a op b` 就是一个应用节点，id 与树里的表达式节点一致）；
   `::` 在 pattern 里也保留符号原形。括号**不建 AST 节点**（纯书写形式，分组边界由树按
   节点 id 记录，见 `Frontend.Cst` 的括号层数）；反引号写法（``a `f` b``）的名字是普通
   标识符、没法从形状区分，也记在 `Frontend.Cst` 里。
2. **Loader 在名字解析之前重排**：按模块可见 fixity 表做 precedence climbing，把链重排成
   `EApp` / `EPi`；section 已在 parser 降级成 `EVar` / 单 binder λ，Loader 只折叠「section
   立即应用」（`(+ e) a` ⇒ `a + e`）。
3. **重排后 AST 里没有未展开的 section**：Elab / codegen 看到的是普通应用 / λ；中缀链本身
   就是应用，不需要再消除。
4. **fixity 唯一来源 = 源码里的 `infixl` / `infixr` / `infix` 声明**（库或用户）；
   核心运算符（`==` `/=` `<` `<=` `>` `>=` `+` `-` `*` `/` `::` `>>=` `>>`）的声明在
   `Vuna.Core`，随每个模块自动可见；`++` / `$` / `|>` 的声明在 `Base.Internal.Operator`，
   随 `Base` 门面可见。用户模块仍就地声明。
   编译器只为内建符号（`->`、`&&`、`||`）提供固定声明
   （`Loader.Fixity.builtinFixityDecls`），用户对它们声明 fixity 会报 `RN_BuiltinFixity`。
5. **未知运算符 = 报错**：符号运算符用于中缀、但可见表里没有声明 ⇒
   `unknown fixity for operator <op> (declare it with infixl/infixr/infix)`，check / compile
   非 0。**不静默默认优先级**——否则漏声明时 `a + b * c` 会静默变成 `(a + b) * c`。
   只有反引号名字没有声明时按 9 左结合（与 Haskell 一致）。
6. **可见 fixity = 本处声明 + 本处 import 的传递闭包**：`Module` 只存本模块自己的声明，
   重排按**每个模块自己的** import 闭包拼表（`Loader.Load.fixitiesVisibleFrom` /
   `moduleFixitiesVisible`），入口文件同理。import 到定义模块（或它的再导出路径）即生效；
   「本模块优先」只体现在本处声明排在闭包之前。同一个文件单独处理与和无关文件一起处理
   看到同一张表——工具链的模块图缓存只复用已加载模块，不扩大任何文件的可见表。
   **全程序唯一**：一个运算符在同一加载闭包里只能有一处声明；重复声明报
   `RN_DuplicateFixity`（指向后一处）。核心声明集中在 `Vuna.Core`（每个模块都可见），
   `++` / `$` / `|>` 集中在 `Base.Internal.Operator`；代价是用户自定义同名运算符的冲突面
   变宽（这是有意的取舍）。
7. **unused-import 与重排同一条判据**：某个 import 的可见闭包提供了源码里用到的运算符
   fixity 就算使用（不只是直接模块自己的声明），删掉它会让运算符变成 unknown fixity。
8. **fmt 用同一张表**：`Loader.Load.fixitiesForSource` 给出本文件可见的声明表；重复/内建
   冲突在 fmt 路径同样报错，不静默按第一处处理。

## `Eq` / `Ord` 的唯一真源

- 方法名是唯一真源：`Vuna.Core` 的 `Eq` class 的 `(==)` / `(/=)`、`Ord` class 的
  `(<)` / `(<=)` / `(>)` / `(>=)`（经 `Base.Class` / `Base` 门面可见）。
- `Elab` 的运算符特化按「名字是否为 Eq/Ord 类的方法投影」判定
  （`Elab.Dict.isEqMethod` / `isCmpMethod`，从类表取投影名，不硬编码模块前缀）；
  投影名最后一段就是运算符名（`Vuna.Core.Eq.==` → `==`），实例与派生体用哪种写法都能命中。
- Int / String / Float 上的特化（`bi_eq_int` / `bi_eq_str` / `bi_eq_float` / `bi_*_int` /
  `bi_*_float` / `bi_*_str` / `bi_*_bool`）是 **内建实例实现**，不是运算符的独立语义：它可以发生在
  方法投影的饱和应用上，因此手写实例、`deriving` 生成的比较都命中同一条规则；
  特化优先于字典搜索，实例体里写 `==` 不会递归。
- 无 `Eq` 证据（具体类型无实例、`Eq` 类不在作用域）仍在 check 期报错；没有结构比较兜底。

## `Num` 的唯一真源

- 方法名是唯一真源：`Vuna.Core` 的 `Num` class 的 `(+)` / `(-)` / `(*)` / `(/)`
  （经 `Base.Class` / `Base` 门面可见；fixity 也在 `Vuna.Core`）。
- `Elab` 的算术特化按「名字是否为 `Num` 类的方法投影」判定（`Elab.Dict.numMethodOpName`，
  从类表取投影名、不硬编码模块前缀），把投影映射回运算符名后复用
  `Elab/Term/Impl.specializeArithCheck/AppFuel`；实例体里写 `x + y` 不会自递归。
- Int / Nat / Float 的 `Num` 实现在类型模块（`Base.Data.Int` / `Base.Data.Nat` / `Base.Data.Float`），
  精化器把它们特化回 `bi_*` / `nat*` 内建原语；其它类型回落到普通 class 方法应用
  （`Num a =>` 泛型代码）。
- **用户类型可重载四则**：实现 `Num`（并配 `FromInt` 让字面量在期望类型位置降级）后
  `1 + 2 : MyNum` 可用；期望结果类型经 hint 先解出类参数，实参字面量再按该类型 check
  （夹具 `packages/compiler/test/corpus/classes/53_user_num`）。推断位置（没有期望类型）仍按 Int 字面量，
  与既有「字面量默认 Int」一致。
- 终止性检查的 fuel 递减规则认 `-` 与 `Vuna.Core.Num.-` 投影
  （`Elab/Termination/Measure.isSubOpName`）。
- 算术运算符来自 `Vuna.Core` 的 `Num` class（fixity 也在 `Vuna.Core`）；`Vuna.Core` 对每个
  模块自动可见，所以 `+ - * /` 与 `Eq` / `Ord` 方法在任何包上下文都可用。base 包内模块自己
  关闭了自动注入，因此显式 `import Vuna.Core` 取用。

## 库声明表

用 `infixl N op` / `infixr N op` / `infix N op`；声明位置是模块头与
import 之后、第一个声明之前（fmt 的规范位置），每条一行。核心运算符的声明在 `Vuna.Core`
（每个模块自动可见）；base 侧剩余的 `++` / `$` / `|>` 集中在 `Base.Internal.Operator`
（引用这些运算符的模块 import 它）；`->` / `&&` / `||` 的 fixity 由编译器固定
（`Loader.Fixity.builtinFixityDecls`），不在源码声明里。

| 符号 | 优先级 / 结合 | 定义所在模块 | 说明 |
| --- | --- | --- | --- |
| `==` | 4 左 | `Vuna.Core` | `Eq` 方法（`(==)`；经门面可见） |
| `/=` | 4 左 | `Vuna.Core` | `Eq` 方法（`(/=)`；经门面可见） |
| `<` `<=` `>` `>=` | 4 左 | `Vuna.Core` | `Ord` 方法（`(<)` 等；经门面可见） |
| `&&` `\|\|` | 3 / 2 左 | 编译器内建 | 短路内建（不是 class 方法）；fixity 由编译器固定 |
| `+` `-` | 6 左 | `Vuna.Core` | `Num` 方法（`(+)` / `(-)`；实例由精化器特化回内建原语） |
| `*` `/` | 7 左 | `Vuna.Core` | `Num` 方法（`(*)` / `(/)`） |
| `++` | 5 右 | `Base.Data.String` | String 内建值；fixity 在 `Base.Internal.Operator` |
| `::` | 5 右 | `Vuna.Core` | `List` 与 `Row` 两个族各自的 cons 构造子（同名，按期望族定向解析） |
| `>>=` | 1 右 | `Vuna.Core` | `Monad` 方法（`(>>=)`；经门面可见） |
| `>>` | 1 左 | `Vuna.Core` | `a >> b` 展开为 `(>>=) a (\_ => b)`（Loader 的 do 派生，用调用点可见的 `>>=`） |
| `$` | 0 右 | `Base.Data.Function` | 低优先级应用：`f $ x` ≡ `f x`；fixity 在 `Base.Internal.Operator` |
| `\|>` | 1 左 | `Base.Data.Function` | 正向管道：`x \|> f` ≡ `f x`；fixity 在 `Base.Internal.Operator` |

`>>` 留在 Loader 的 do 派生里：它需要「丢弃第一个结果」的适配，且必须用**调用点可见**
的 `>>=`（模块内自定义 Monad class 时也要绑对）；`Vuna.Core` 提供它的 fixity 声明，
`Vuna.Core` 提供 `(>>) : Monad m => m a -> m b -> m b` 的等价定义。base 包模块
**不**自动注入 `Vuna.Core` / `Base`（`packages/base/vuna.toml` 设 `implicit-prelude = false`），
因此每个模块用到的运算符必须由本模块声明或 `import Vuna.Core` / import 闭包可见。

`pure` 在 `Vuna.Core` 的 `Applicative` class（`Base.Class` / `Base` 门面可见）；`Applicative` 的三个方法 `pure` / `ap` /
`liftA2` 都由实例显式实现（class 没有默认实现）。把 `liftA2` 写成从 `ap` 派生的顶层函数
也可以：字典方法字段是不透明值，访问器在方法签名上 cast 一次，`pure` / `ap` 各自按调用点
实例化（见 [records-classes.md](records-classes.md)）。

## 反引号中缀、section、用户符号名

- **反引号中缀**：`` a `f` b `` ≡ `f a b`。`f` 可以是标识符或符号名；fixity 按名字查表，
  没有声明时按 9 左结合（Haskell 默认），**不报错**（前缀形式本身无歧义）。
- **section**（语法糖，parser 在解析时降级，Loader 只折叠立即应用）：
  - `(+)` ≡ 运算符作为值（`(==)` / `(::)` / `(>>=)` 就是方法 / 构造子本身）；
  - `(+ e)` ≡ `\#section => #section + e`；
  - `(e +)` ≡ `\#section => e + #section`。
  - section 不要求运算符有 fixity 声明（`(+)` 是无歧义的前缀使用）。
  - 降级产物是 **lambda**，因此把 section 传给带签名的参数（`inc : Int -> Int`、
    `inc = (+ 3)`）正常；推断位置直接写 `(+ 3) 4` 时 `Loader.Fixity` 把它折叠成 `3 + 4`
    （不生成 lambda），而当值传递且无期望类型时仍会命中 `TC_LambdaNoSignature`。
  - section 的书写形态（op 值 / 左 / 右、op 拼写）记在 `Frontend.Cst.surfaceSections`，
    Fmt 据此打印；Fixity 据此排除链重排。
- **用户符号名**：`<+> a b = ...` 与 `<+> : Int -> Int -> Int` 允许符号名 def / signature，
  可出现在中缀（需 `infix*` 声明）、反引号、section、导出列表；`->`、反引号与语法符号是保留
  集合，不能当可定义名。codegen 把非 `[A-Za-z0-9]` 字符转义成 `_x<code>_`
  （`<+>` → `_x60__x43__x62_`），`ensureUniqueOcamlNames` 仍是单射性护栏。

## fmt 与 fixity

- `Vuna.Fmt.formatSourceWith : String -> Result String`：无需 fixity 闭包。
- 中缀链 / 反引号 / section 按**源码顺序与源码括号**打印：fmt 不重排中缀、不按优先级补
  括号，未知运算符也不会让格式化失败。链步靠**形状**认出来（符号名作函数的 2 参应用只可能
  来自中缀降级——前缀写法必须加括号，那是 section），反引号写法读 `Frontend.Cst`。
- fmt 会**打印 `infix*` 声明**（imports 之后、源码顺序，每条一行），声明的 span 参与注释锚点。
- 需要按 fixity 重排的消费者（Elab、lint、index、doc）仍走 `Loader.Fixity.reorderProgram`。

## 算术运算符的特化

`+ - * /` 是 `Vuna.Core` 的 `Num` class 方法；`Int` / `Float` 实例在 `Vuna.Core`，`Nat` 实例在
`Base.Data.Nat`。实例方法体写内建运算符，精化器按期望类型/实参类型把它们特化回内建原语：

- 期望类型或两侧都是 Nat（含 Nat + 整数字面量）→ `natAdd/natSub/natMul/natDiv`，结果 Nat；
- 任一操作数是真正的 `Int` → 保持 Int intrinsic，Nat 一侧插入 `natToInt`（隐式提升）；
- 期望 Int 而表达式推出 Nat → 整个表达式提升；期望 Nat 而操作数是 Int（非字面量）→ 类型错误；
- 期望类型是其它类型（用户 `Num` 实例）→ 不特化，走普通 class 方法应用；字面量实参按
  `FromInt` 在该类型下降级（期望结果类型 hint）；
- Float 的特化到 IEEE 语义（除零不失败，见 [floats.md](floats.md)），与 Int 的除零检查不同。

实现入口：`Elab/Dict.numMethodOpName` + `Elab/Term/Impl.specializeArith*`（与 `==`/比较
特化同一层）；OCaml 后端（`Target.Ocaml.Term`）对 Int 路径用内联运算符，对 Nat 路径用 `bi_nat*` helper。

## 系统边界

- **语法性符号**仍由编译器处理：`->`（Pi）、`=`（定义/绑定）、`|`、`,`、`\`、`=>`、反引号
  定界符，以及括号 / 分隔符（`(` `)` `[` `]` `{` `}`）、`.`（字段选择）——它们出现在表达式
  位置时 parser 立即停止中缀链，不是可声明的值名。
- **内部生成名**：`Elab.Derive`（deriving 展开）与 `Elab.Match`（字面量模式降级）在 Elab 内部
  直接构造 `EVar "=="` / `EVar "<"`，不经过 Loader 重排；`Elab.Dict` 的
  `isEqMethod` / `isCmpMethod` 接受这些内部名。用户源码的 `==` 解析后也是同名方法投影，
  内部名不会泄漏到用户语义。
- **parser 没有固定运算符表**：`Frontend/Parser/State.vuna` 没有 `infixInfo`；`::` / `>>=` /
  `>>` 都由声明表提供 fixity（`>>` 另走 do 派生）。`[]` / `[a, b]` 列表字面量与 pattern 仍以
  `(::)`/`Nil` 折叠（语法糖，不是运算符）。
- **`&&` / `||`** 是短路内建（不是 class 方法），fixity 由编译器固定（`Loader.Fixity.builtinFixityDecls`）。
- **`++`** 是 String 内建值，fixity 来自 `Base.Internal.Operator`；**`+` / `-` / `*` / `/`** 是
  `Vuna.Core` 的 `Num` 方法（fixity 也在 `Vuna.Core`），内建名只保留给 codegen / 核心求值
  的 runtime 映射（`intrinsicVisible=False`）。

## 实例落点规则

**实例优先放类型模块**（类型模块 import class 模块，依赖单向）；**仅当 class 签名直接
依赖该类型、放类型模块会成环时，才放 class 模块**。

| 类型 | 实例落点 | 原因 |
| --- | --- | --- |
| `Bool` | `Show` → `Vuna.Core`；`Eq` / `Ord` → `Base.Class.Eq` / `Base.Class.Ord` | `Show` 与类型同模块（`Vuna.Core`）；`eq : a -> a -> Bool` 的返回类型是 Bool，放 `Vuna.Core` 会形成 `Vuna.Core ↔ Base.Class.Eq` 的 import 环（Loader 报 `ImportCycle`） |
| `Int` | `Vuna.Core`（`Eq` / `Ord` / `Show` / `Num` / `Neg`）；`Hashable` → `Base.Data.Int` | primitive 类型；实例体走 Int 内建特化 |
| `Float` | `Base.Data.Float` | primitive 类型模块；`Show` 实例在这里，`Eq` / `Ord` / `Num` / `Neg` 在 `Vuna.Core`；实例体走 Float 内建特化 |
| `String` | `Eq` / `Ord` → `Base.Data.String`；`Show` → `Vuna.Core` | String 是 primitive；`Show String` 与 `Interp` 同在内建层，不引入库环 |
| `List` / `Maybe` / 元组 / `Result` | `List` / `Vec` 的核心 `Show` → `Vuna.Core`；其余实例在各自模块 | 约束 `Show`；另有 `Eq`（List/Maybe/元组/Result）、`Ord`（List/Maybe/元组）、`Hashable`、`Applicative` / `Foldable` / `Traversable` 实例 |
| `Ordering` / `Unit` | `Ordering` 的 Eq/Ord → `Base.Class.Ord`；`Unit` 的 `Show` → `Vuna.Core`，其余 → `Base.Data.Unit` | 两个类型都声明在 `Vuna.Core`；`compare` 依赖 `Ordering`，`Unit` 的其余实例跟类型模块 |
| `Array` | 内建类型，实例可放任意模块（约定 `Base.Container.Array` 等） | 没有定义模块；孤儿规则对它们放行（`isGlobalHeadType` 对内建类型放行）。`Show` / `Eq (Array a)` 已落在 `Base.Container.Array`（实例体经 `toList` 复用 List） |
| `HashMap` / `HashSet` | 各自模块 | 抽象类型，构造器不导出；`Show` 实例经 `toList`（不需要键约束） |

实例实现：data 类型用模式匹配（`Bool` 按 `True`/`False` 穷尽；`deriving (Eq)` 生成
同形实例）；primitive 没有构造子，`Int`/`String` 的实例体写 `==` / `<`，命中内建特化，
不自递归。实例必须被加载才参与搜索：内置类型的核心实例随 `Vuna.Core` 自动可见；
`Base.vuna` 显式 `import Base.Data.Int` 加载其余库实例；`Show Bool` 随 `Vuna.Core` 自动可见，
`Eq/Ord Bool` 随 `Base.Class.Eq` / `Base.Class.Ord` 加载。

## 实现落点

| 关注点 | 位置 |
| --- | --- |
| 中缀重排 / section 立即应用折叠 / keep 模式 | `Loader.Fixity`（`reorderProgram` / `lookupFixity` / `lookupFixityDecl` / `syntaxFixityDecls` / `tableOf` / `tableOfKeepOps`） |
| fixity 声明语法与收集 | `Frontend.Parser`（`parseFixityDecl` / `parseSectionAtom` / `parseInfix`）+ `Frontend.Ast`（`FixityDecl` / `Source.fixities`） |
| 可见 fixity 闭包与去重 | `Loader.Modules.Module.fixities` + `Loader.Load.fixitiesVisibleFrom` / `moduleFixitiesVisible` / `dedupeFixitiesOf` |
| 文件可见 fixity（lint / index / doc / 符号排序） | `Loader.Load.fixitiesForSource` + `Loader.Fixity.reorderProgram` |
| 方法投影判定 / 特化 | `Elab.Dict.isEqMethod` / `isCmpMethod` / `specializeEqTy` / `specializeCmpTy` |
| 内建 runtime 名 | `Vuna.Compiler.Base.Intrinsics.allIntrinsics`（`bi_*` 仅内部可见） |
| 核心 class 声明 | `packages/core/lib/Vuna/Core.vuna`（`Eq` / `Ord` / `Num` / `Neg` / `Show` / `Monad` / `Applicative` / `From*` 等） |
| 库声明表 / 实例 | `packages/base/lib/Base/{Eq,Ord,Bool,Int,String,List,Monad,Applicative,Monoid,Foldable,Traversable,Hashable}.vuna` |
| 核心 fixity | `packages/core/lib/Vuna/Core.vuna`；`++` / `$` / `|>` 在 `packages/base/lib/Base/Internal/Operator.vuna` |
| `>>` 的展开 | `Loader.Fixity.infixTerm`（`bind a (\_ -> b)`）；fixity 声明在 `Vuna.Core` |
| 终止性守卫识别 | `Elab.Termination.Measure.guardPosVar`（按 `Ord` 方法短名 `<`/`<=`/`>`/`>=`；实现也接受 `lt`/`le`/`ge` 形状） |

## 测试

- `packages/compiler/test/corpus/classes/16_eq_ord_alias.vuna`：`==` / `/=` / `<` 等运算符与
  `(==)` / `(<)` 前缀写法一致；Int/String 特化、Bool 模式匹配实例、`deriving (Eq, Ord)`、`mem` 的字典穿参。
- `packages/compiler/test/corpus/dt/64_backtick_infix`：反引号中缀与默认 9 左结合、与 `+` / `*` 混排。
- `packages/compiler/test/corpus/dt/65_section`：`(+)` / `(+ e)` / `(e +)`、`(::)` / `(==)` 作为值、与普通括号混用。
- `packages/compiler/test/corpus/dt/66_user_symbol_fn`：用户符号名定义 + `infixl` / `infixr` + 反引号 + section。
- `packages/compiler/test/corpus/dt/96_fixity_operator_def`：`(<+>) = add` + `infixl 6 <+>`（运算符是普通名字）。
- `packages/compiler/test/corpus/dt_err/53_unknown_fixity`：未知符号运算符报 `unknown fixity`。
- `packages/compiler/test/corpus/dt_err/111_fixity_alias_target`：fixity 声明不写 `= target`（语法错误）。
- `packages/base/test/corpus/stdlib/12_function`：`$`（`infixr 0`）/ `|>`（`infixl 1`）的优先级与
  `id` / `const` / `flip` / `compose`。
- `packages/cli/test/corpus/fmt/23_fixity_decls` / `24_backtick_sections` / `25_custom_ops`：声明打印与
  fmt 新语法往返。
- `nix run .#vuna-run-tests` 全量；`sh nix/seed/rotate.sh <vuna>` 验证自举 fixed point。
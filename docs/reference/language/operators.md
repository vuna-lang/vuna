# 运算符与 fixity

本页是运算符语义的唯一权威：运算符与函数的关系、`Eq` / `Ord` / `Num` 的真源、fixity 声明与
可见闭包、内建特化、section / 反引号 / 用户符号名、实例落点规则。写法与降级表见
[syntax.md](syntax.md)；class / 字典见 [records.md](records.md)；原语见
[primitives.md](primitives.md)。

## 运算符即名字

**运算符 = 有 fixity 的普通名字**：`a op b` 与 `op a b` 同义；``a `f` b`` 与 `f a b` 同义。
运算符不拥有独立语义，也不存在「只有编译器能定义运算符」的第二套命名空间。

比较 / 相等 `==` `/=` `<` `<=` `>` `>=` **就是** `Core` 的 `Eq` / `Ord` class 的方法名（经
`Base.Class` / `Base` 门面可见）；算术 `+` / `-` / `*` / `/` **就是** `Core` 的 `Num` class
的方法名（内建四则对用户不可见，代码生成 / 核心求值仍按 runtime 映射；用户实现 `Num` 配
`FromInt` 即可重载）。class 方法、instance 方法与 data 构造子都可以用符号名声明。

**声明位带括号，使用位裸写**：`(==) : a -> a -> Bool`、`(<+>) x y = ...`、
`(::) : a -> List a -> List a`；使用时写中缀 `a == b`，把运算符当值 / 前缀应用时写 `(==)` /
`(==) a b`。fmt 以带括号为规范形式。

一元负号：前缀 `-` 在数字字面量上直接成为负字面量（`-1`，`(-1)` 与 `(- 1)` 按 `-` 与数字
是否紧邻区分）；其它表达式展开成 `negate e`，`negate` 是独立的 `Base.Class.Neg` class
（`Int` / `Float` 有实例）。`Nat` 没有加法逆元，`-x : Nat` 是类型错误；`f - 1` 仍是二分
减法。

## 机制（`Vunac.Frontend.Fixity`）

1. **parser 不做优先级**：中缀链按源码顺序**右嵌套**，但降级成普通应用
   `EApp (EVar op) [lhs, rhs]`；`::` 在 pattern 里也保留符号原形。括号**不建 AST 节点**
   （纯书写形式，分组边界由树按节点 id 记录，见 `Frontend.Cst`）；反引号写法
   （``a `f` b``）的名字是普通标识符、没法从形状区分，也记在 `Frontend.Cst` 里。
2. **Loader 在名字解析之前重排**：按模块可见 fixity 表做 precedence climbing，把链重排成
   `EApp` / `EPi`；section 已在 parser 降级成 `EVar` / 单 binder λ，Loader 只折叠「section
   立即应用」（`(+ e) a` ⇒ `a + e`）。
3. **重排后 AST 里没有未展开的 section**：Elab / 代码生成看到的是普通应用 / λ。
4. **fixity 唯一来源 = 源码里的 `infixl` / `infixr` / `infix` 声明**（库或用户）；核心运算符
   （`==` `/=` `<` `<=` `>` `>=` `+` `-` `*` `/` `::` `++` `>>=` `>>` `$` `|>`）的声明在
   `Core`，随每个模块自动可见；用户模块仍就地声明。编译器只为内建符号（`->`、`&&`、`||`）提供固定声明
   （`Frontend.Fixity.builtinFixityDecls`），用户对它们声明 fixity 报 `RN_BuiltinFixity`。
5. **未知运算符 = 报错**：符号运算符用于中缀、但可见表里没有声明 ⇒
   `unknown fixity for operator <op> (declare it with infixl/infixr/infix)`，check / compile
   非 0。**不静默默认优先级**——否则漏声明时 `a + b * c` 会静默变成 `(a + b) * c`。只有
   反引号名字没有声明时按 9 左结合（与 Haskell 一致）。
6. **可见 fixity = 本处声明 + 本处 import 的传递闭包**：`Module` 只存本模块自己的声明，重排
   按**每个模块自己的** import 闭包拼表（`Loader.Load.fixitiesVisibleFrom` /
   `moduleFixitiesVisible`），入口文件同理；import 到定义模块（或它的再导出路径）即生效，
   「本模块优先」只体现在本处声明排在闭包之前。**全程序唯一**：一个运算符在同一加载闭包里
   只能有一处声明；重复声明报 `RN_DuplicateFixity`（指向后一处）。
7. **unused-import 与重排同一条判据**：某个 import 的可见闭包提供了源码里用到的运算符 fixity
   就算使用（不只是直接模块自己的声明），删掉它会让运算符变成 unknown fixity。
8. **fmt 用同一张表**：`Loader.Load.fixitiesForSource` 给出本文件可见的声明表；重复 / 内建
   冲突在 fmt 路径同样报错，不静默按第一处处理。

## `Eq` / `Ord` 的唯一真源

- 方法名是唯一真源：`Core` 的 `Eq` class 的 `(==)` / `(/=)`、`Ord` class 的
  `(<)` / `(<=)` / `(>)` / `(>=)`（经 `Base.Class` / `Base` 门面可见）。
- `Elab` 的运算符特化按「名字是否为 Eq/Ord 类的方法投影」判定（`Elab.Dict.isEqMethod` /
  `isCmpMethod`，从类表取投影名，不硬编码模块前缀）；投影名最后一段就是运算符名
  （`Core.Eq.==` → `==`），实例与派生体用哪种写法都能命中。
- Int / String / Float 上的特化（`bi_eq_int` / `bi_eq_str` / `bi_eq_float` / `bi_*_int` /
  `bi_*_float` / `bi_*_str` / `bi_*_bool`）是 **内建实例实现**，不是运算符的独立语义：它可以
  发生在方法投影的饱和应用上，因此手写实例、`deriving` 生成的比较都命中同一条规则；特化优先
  于字典搜索，实例体里写 `==` 不会递归。
- 无 `Eq` 证据（具体类型无实例、`Eq` 类不在作用域）仍在 check 期报错；没有结构比较兜底。

## `Num` 的唯一真源

- 方法名是唯一真源：`Core` 的 `Num` class 的 `(+)` / `(-)` / `(*)` / `(/)`（经
  `Base.Class` / `Base` 门面可见；fixity 也在 `Core`）。
- `Elab` 的算术特化按「名字是否为 `Num` 类的方法投影」判定（`Elab.Dict.numMethodOpName`，
  从类表取投影名、不硬编码模块前缀），把投影映射回运算符名后复用
  `Elab/Term/Impl.specializeArithCheck` / `AppFuel`；实例体里写 `x + y` 不会自递归。
- Int / Nat / Float 的 `Num` 实现在类型模块（`Base.Data.Int` / `Base.Data.Nat` /
  `Base.Data.Float`），精化器把它们特化回 `bi_*` / `nat*` 内建原语；其它类型回落到普通 class
  方法应用（`Num a =>` 泛型代码）。
- **用户类型可重载四则**：实现 `Num`（并配 `FromInt` 让字面量在期望类型位置降级）后
  `1 + 2 : MyNum` 可用；期望结果类型经 hint 先解出类参数，实参字面量再按该类型 check。推断
  位置（没有期望类型）仍按 Int 字面量。
- 终止性检查的 fuel 递减规则认 `-` 与 `Core.Num.-` 投影
  （`Elab/Termination/Measure.isSubOpName`）。

## fixity 声明表

用 `infixl N op` / `infixr N op` / `infix N op`；声明位置是模块头与 import 之后、第一个声明
之前（fmt 的规范位置），每条一行。`->` / `&&` / `||` 的 fixity 由编译器固定
（`Frontend.Fixity.builtinFixityDecls`），不在源码声明里。

| 符号              | 优先级 / 结合 | 定义所在模块 | 说明                                                                           |
| ----------------- | ------------- | ------------ | ------------------------------------------------------------------------------ |
| `==`              | 4 左          | `Core`       | `Eq` 方法（`(==)`；经门面可见）                                                |
| `/=`              | 4 左          | `Core`       | `Eq` 方法（`(/=)`；经门面可见）                                                |
| `<` `<=` `>` `>=` | 4 左          | `Core`       | `Ord` 方法（经门面可见）                                                       |
| `&&` `\|\|`       | 3 / 2 左      | 编译器内建   | 短路内建（不是 class 方法）                                                    |
| `+` `-`           | 6 左          | `Core`       | `Num` 方法（实例由精化器特化回内建原语）                                       |
| `*` `/`           | 7 左          | `Core`       | `Num` 方法                                                                     |
| `++`              | 5 右          | `Core`       | String 内建值；fixity 在 `Core`                                                |
| `::`              | 5 右          | `Core`       | `List` 与 `Row` 两个族各自的 cons 构造子（同名，按期望族定向解析）             |
| `>>=`             | 1 右          | `Core`       | `Monad` 方法（经门面可见）                                                     |
| `>>`              | 1 左          | `Core`       | `a >> b` 展开为 `(>>=) a (\_ => b)`（Loader 的 do 派生，用调用点可见的 `>>=`） |
| `$`               | 0 右          | `Core`       | 低优先级应用：`f $ x` ≡ `f x`；fixity 与定义都在 `Core`                        |
| `\|>`             | 1 左          | `Core`       | 正向管道：`x \|> f` ≡ `f x`；fixity 与定义都在 `Core`                          |

`>>` 留在 Loader 的 do 派生里：它需要「丢弃第一个结果」的适配，且必须用**调用点可见**的
`>>=`（模块内自定义 Monad class 时也要绑对）；`Core` 只提供它的 fixity 声明，没有 `(>>)`
定义，把 `>>` 当值用会解析失败。`Core` 对每个模块恒可见，因此核心运算符
（含 `++` / `$` / `|>`）都不需要额外 import。

`$` / `|>` 是**表面语法**：Loader 在宏展开后、名字解析前把完全应用的 `f $ x` 还原成 `f x`、
把 `x |> f` 还原成 `f x`（`Loader.Load.desugarApplyOps`）。因此它们与括号写法在名字解析
（按元数消歧）、Nat→Int 隐式提升与终止性分析里完全等价；`($)` / `(|>)` 作为值仍可正常使用。

`pure` 在 `Core` 的 `Applicative` class（`Base.Class` / `Base` 门面可见）；`Applicative` 的
三个方法 `pure` / `ap` / `liftA2` 都由实例显式实现。把 `liftA2` 写成从 `ap` 派生的顶层
函数也可以：字典方法字段是不透明值，访问器在方法签名上 cast 一次（见 [records.md](records.md)）。

## 反引号中缀、section、用户符号名

- **反引号中缀**：``a `f` b`` ≡ `f a b`。`f` 可以是标识符或符号名；fixity 按名字查表，没有
  声明时按 9 左结合（Haskell 默认），**不报错**（前缀形式本身无歧义）。
- **section**（语法糖，parser 在解析时降级，Loader 只折叠立即应用）：
  - `(+)` ≡ 运算符作为值（`(==)` / `(::)` / `(>>=)` 就是方法 / 构造子本身）；
  - `(+ e)` ≡ `\#section => #section + e`；
  - `(e +)` ≡ `\#section => e + #section`；
  - section 不要求运算符有 fixity 声明（`(+)` 是无歧义的前缀使用）；
  - 降级产物是 **lambda**，因此把 section 传给带签名的参数（`inc = (+ 3)`）正常；推断位置
    直接写 `(+ 3) 4` 时 `Frontend.Fixity` 把它折叠成 `3 + 4`（不生成 lambda），而当值传递且
    无期望类型时仍会命中 `TC_LambdaNoSignature`；
  - section 的书写形态（op 值 / 左 / 右、op 拼写）记在 `Frontend.Cst.CstSurface.cstSection`，Fmt
    据此打印，Fixity 据此排除链重排。
- **用户符号名**：`<+> a b = ...` 与 `<+> : Int -> Int -> Int` 允许符号名 def / signature，可
  出现在中缀（需 `infix*` 声明）、反引号、section、导出列表；`->`、反引号与语法符号是保留
  集合，不能当可定义名。代码生成把非 `[A-Za-z0-9_]` 字符转义成 `_x<code>_`
  （`<+>` → `_x60__x43__x62_`）；native 的 `Native.Abi.nativeName` 与 wasm 的
  `Wasm.Types.watName` 用同一条规则，名字唯一性由单元内的 `Ir.Analysis.checkUniqueDefNames`
  保证。

## fmt 与 fixity

- `Vuna.Fmt.formatSourceWith : String -> Result String`：无需 fixity 闭包。
- 中缀链 / 反引号 / section 按**源码顺序与源码括号**打印：fmt 不重排中缀、不按优先级补括号，
  未知运算符也不会让格式化失败。链步靠**形状**认出来（符号名作函数的 2 参应用只可能来自中缀
  降级——前缀写法必须加括号，那是 section），反引号写法读 `Frontend.Cst`。
- fmt 会**打印 `infix*` 声明**（imports 之后、源码顺序，每条一行），声明的 span 参与注释
  锚点。
- 需要按 fixity 重排的消费者（Elab、lint、index、doc）仍走 `Frontend.Fixity.reorderProgram`。

## 算术运算符的特化

`+ - * /` 是 `Core` 的 `Num` class 方法；`Int` / `Float` 实例在 `Core`，`Nat` 实例在
`Base.Data.Nat`。实例方法体写内建运算符，精化器按期望类型 / 实参类型把它们特化回内建原语：

- 期望类型或两侧都是 Nat（含 Nat + 整数字面量）→ `natAdd/natSub/natMul/natDiv`，结果 Nat；
- 任一操作数是真正的 `Int` → 保持 Int intrinsic，Nat 一侧插入 `natToInt`（隐式提升）；
- 期望 Int 而表达式推出 Nat → 整个表达式提升；期望 Nat 而操作数是 Int（非字面量）→ 类型
  错误；
- 期望类型是其它类型（用户 `Num` 实例）→ 不特化，走普通 class 方法应用；字面量实参按
  `FromInt` 在该类型下降级（期望结果类型 hint）；
- Float 的特化到 IEEE 语义（除零不失败，见 [stdlib-data.md](stdlib-data.md)），与 Int 的除零检查不同。

实现入口：`Elab/Dict.numMethodOpName` + `Elab/Term/Impl.specializeArith*`（与 `==` / 比较
特化同一层）；到后端只剩符号：native 把 Int 运算与 `natAdd` / `natSub` / `natFromInt` /
`natToInt` 在调用点内联成指令序列（`Native.Select`），其余走运行时调用。

## 系统边界

- **语法性符号**仍由编译器处理：`->`（Pi）、`=`（定义 / 绑定）、`|`、`,`、`\`、`=>`、反引号
  定界符，以及括号 / 分隔符、`.`（字段选择）——它们出现在表达式位置时 parser 立即停止中缀
  链，不是可声明的值名。
- **内部生成名**：`Elab.Derive`（deriving 展开）与 `Elab.Match`（字面量模式降级）在 Elab
  内部直接构造 `EVar "=="` / `EVar "<"`，不经过 Loader 重排；`Elab.Dict` 的
  `isEqMethod` / `isCmpMethod` 接受这些内部名。用户源码的 `==` 解析后也是同名方法投影。
- **parser 没有固定运算符表**：`Frontend/Parser/State.vuna` 没有 `infixInfo`；`::` / `>>=` /
  `>>` 都由声明表提供 fixity（`>>` 另走 do 派生）。`[]` / `[a, b]` 列表字面量与 pattern 仍以
  `(::)` / `Nil` 折叠（语法糖，不是运算符）。
- **`&&` / `||`** 是短路内建（不是 class 方法），fixity 由编译器固定。
- **`++`** 是 String 内建值，fixity 来自 `Core`；**`+` / `-` / `*` / `/`**
  是 `Core` 的 `Num` 方法（fixity 也在 `Core`），内建名只保留给代码生成 / 核心求值的
  runtime 映射（`intrinsicVisible=False`）。

## 实例落点规则

**实例优先放类型模块**（类型模块 import class 模块，依赖单向）；**仅当 class 签名直接依赖该
类型、放类型模块会成环时，才放 class 模块**。

| 类型                               | 实例落点                                                                                    | 原因                                                                                                                         |
| ---------------------------------- | ------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------- |
| `Bool`                             | `Show` → `Core`；`Eq` / `Ord` → `Base.Class.Eq` / `Base.Class.Ord`                          | `Show` 与类型同模块（`Core`）；`eq : a -> a -> Bool` 的返回类型是 Bool，放 `Core` 会形成 `Core ↔ Base.Class.Eq` 的 import 环 |
| `Int`                              | `Core`（`Eq` / `Ord` / `Show` / `Num` / `Neg`）；`Hashable` → `Base.Data.Int`               | primitive 类型；实例体走 Int 内建特化                                                                                        |
| `Float`                            | `Base.Data.Float`                                                                           | primitive 类型模块；`Show` 在这里，`Eq` / `Ord` / `Num` / `Neg` 在 `Core`                                                    |
| `String`                           | `Eq` / `Ord` → `Base.Data.String`；`Show` → `Core`                                          | String 是 primitive；`Show String` 与 `Interp` 同在内建层，不引入库环                                                        |
| `List` / `Maybe` / 元组 / `Result` | `List` / `Vec` 的核心 `Show` → `Core`；其余实例在各自模块                                   | 另有 `Eq`、`Ord`（List/Maybe/元组）、`Hashable`、`Applicative` / `Foldable` / `Traversable`                                  |
| `Ordering` / `Unit`                | `Ordering` 的 Eq/Ord → `Base.Class.Ord`；`Unit` 的 `Show` → `Core`，其余 → `Base.Data.Unit` | 两个类型都声明在 `Core`；`compare` 依赖 `Ordering`                                                                           |
| `Array`                            | 内建类型，实例可放任意模块（约定 `Base.Container.Array`）                                   | 没有定义模块；孤儿规则对它们放行。`Show` / `Eq (Array a)` 落在 `Base.Container.Array`（经 `toList` 复用 List）               |
| `HashMap` / `HashSet`              | 各自模块                                                                                    | 抽象类型，构造器不导出；`Show` 实例经 `toList`                                                                               |

实例实现：data 类型用模式匹配（`Bool` 按 `True` / `False` 穷尽；`deriving (Eq)` 生成同形
实例）；primitive 没有构造子，`Int` / `String` 的实例体写 `==` / `<`，命中内建特化，不自
递归。实例必须被加载才参与搜索：内置类型的核心实例随 `Core` 自动可见；`Base.vuna` 显式
`import Base.Data.Int` 加载其余库实例。

## 实现落点

中缀重排、可见 fixity 闭包与特化的入口用 `vuna-dev map find` 查：`Frontend.Fixity`、
`Loader.Load.fixitiesVisibleFrom`、`Elab.Dict` 与 `Vunac.Base.Intrinsics`。

## 相关阅读

- 表面写法与降级：[syntax.md](syntax.md)
- 类型、相等证据与擦除：[types.md](types.md)
- class / 实例 / `deriving`：[records.md](records.md)
- 原语与 runtime 映射：[primitives.md](primitives.md)
- 精化器与特化实现：[../compiler/elaboration.md](../compiler/elaboration.md)

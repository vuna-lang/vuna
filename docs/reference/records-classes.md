# 记录、类型类（class）与 do/Monad

本文覆盖建立在核心类型系统之上的语言机制：记录、类型类（`class`，即 typeclass）/ 实例 /
`deriving`、`do` 与 Monad / Functor。`class` 由隐式字典传递实现，实例按 head 全局唯一，
`deriving` 可生成实例；与 Rust 的 trait 不同，没有 `impl` / `dyn` / 默认方法 / 关联类型。
宇宙、索引族、依赖匹配、相等证据与擦除规则见
[type-system.md](type-system.md)；基础语法与模块系统见 [language.md](language.md)；
标准库模块清单见 [stdlib.md](stdlib.md)。

## 记录

```vuna
record Point where
  x : Int
  y : Int

p : Point
p = Point { y = 2, x = 1 }         -- 字段顺序任意，但必须给全

q : Point
q = { p | x = 3 }                  -- 字段更新，可一次更新多个字段

sum : Point -> Int
sum p = case p of
  Point { x = a, y = b } => a + b  -- 可省略字段（省略 = 通配）

onlyX : Point -> Int
onlyX p = case p of
  Point { x } => x                 -- pun：等价于 Point { x = x }
```

- 记录可以参数化（`record Tagged a b where`）；记录类型名同时是它的构造器名。
- 字段访问写作 `p.x`，支持链式（如 `s.start.x`）。
- **字段访问按 base 类型消歧**：`EField` / `ERecUpdate` 在精化期按 base 类型的
  单构造子 data / telescope 找字段，不要求字段名全局唯一；两个 record 可以有同名字段
  （字段类型可以不同），按标注的 base 类型选择。
- 编译器/stdlib 内部单构造器产品类型用 `record` + 字段访问取代「data + 位置访问器」；
  需要一等函数形态时用**字段选择器**（见下节），不再手写访问器。
- 导出遵循模块规则：`T` 只导出记录类型（构造器隐藏，跨模块不能构造 / 模式匹配，即
  抽象），`T(..)` 才公开记录构造器。
- 实现上 `DRecord` **不降级成 `data`**：`Elab.Data` 直接精化 record 声明；内部保留
  一个**合成位置构造子**（名字 = 记录名）服务 `TMk` / eval / codegen。构造 / 模式匹配在
  语法降级后就是该构造子的应用，字段访问 / 更新在精化期按字段表生成 `TProj` / `TRecUpd`。
- **字段身份是结构化元数据**（见下节）：构造子字段 binder 只带位置信息
  （`@vuna@record@arg<i>`），字段名 / 序号 / 类型由 `RecordMeta`（模块状态）与
  `DtData.dtDataFields`（Core）承载；精化期按表查字段，不反推 binder 名。
- 字段访问 / 更新的 base 类型必须可推断；具体类型由基类型确定；推断不出（刚性类型变量）
  时字段访问走 `HasField` 约束（见下），更新则报错提示补类型。
- 错误：缺字段 / 重复字段 / 未知字段 / 非记录类型；记录支持 `deriving (Show, Eq, Ord, Hashable)`。

### 字段选择器

每个 record 字段都有一个**选择器**：`f : {params} -> R params -> T`，可以被传递、
部分应用、传给 `map` / `foldl` 等（`map Point.x ps`）。两层入口：

- **裸名**：Loader 在解析后为本模块的 record 字段生成 `f`（顺序 = 声明顺序 × 字段顺序，
  逐字节稳定）。`f` 的体是构造子 case（`f p = case p of R s0 .. sn => si`），与手写访问器
  同形，因此终止性 / 尺寸分析按「构造子字段是结构子项」直接下降。
- **限定名** `R.f`：值位置直接写记录名 + 字段名即得同一个选择器，用于共享字段名或不想
  依赖生成声明的地方。

规则（生成与导出共用同一判据）：

| 情形 | 行为 |
|---|---|
| 字段名在本模块唯一 | 生成、并随 record 类型一起导出（`export R` 与 `R(..)` 都算） |
| 同名字段被 ≥2 个 record 共用 | **错误**（`RN_SelectorShared`），在唯一 owner 上写 `deriving (Selectors)` 认领 |
| ≥2 个 record 都认领同一名字 | **错误**（`RN_SelectorConflict`） |
| 与已有顶层声明同名 | **错误**（`RN_SelectorNameTaken`），删掉手写访问器或改名 |
| `lin record` | 不生成；`R.f` 也报错（投影会丢弃其它线性字段） |

`_` / `eq` 这类共享字段名在跨模块导入面上按期望类型消歧（与普通同名值一致）：两个模块
都导出 `fieldName` 时，导入方写 `Ast.fieldName` 限定。

### 字段表

`record` 声明抽取成 `RecordMeta`（`Elab.Records`）：名字 / 参数 / 字段表
（`RecordFieldMeta` = 名字 + 类型 + 声明序号）/ 派生 / 构造子 / 线性标记。
它进 `ModuleState.msRecords`（模块状态载荷由 `stateObjectCodec` 版本化），并参与 `msIfaceHash`：字段重排、改名、
序号变化都会让依赖者失效；字段类型由 `hashDatas`（`DtData` 的 Marshal）覆盖。

Core 侧每个 record 族的 `DtData.dtDataIsRecord = True`（`data` / 字典族为 `False`），
`DtData.dtDataFields : List DtFieldMeta` 存（名字、序号、外层字段类型）；字段类型在精化
record 体时取合成构造子 telescope 的域项并用 `shift 0 (-i)` 去掉前序字段 binder 槽位，
因此投影只需 `eval (reverse idxs) dtFieldType`。该「字段类型只依赖族参数」是硬不变量：
字段名不在字段类型的 scope 里，`Elab.Data.recordFieldIndependent` 在构造 `DtData` 时检查
（移位后出现负索引即内部错），`Driver.Cache` 读摘要时也按族参数个数校验字段类型。`EField` / `ERecUpdate` 在精化期消歧后，
解析计划 `FieldAccessPlan` / `UpdateAccessPlan` 显式携带（记录名，字段序号 / 被改字段
序号）标注，供 `TProj` 原语直接消费；AST 形状不变。

Core 侧的记录原语（codegen 展开回普通 `case`/构造子，产物逐字节一致）：
`TProj base ctor fieldTele absIdx fieldIdx`（字段访问，`VProj` 是卡住形态，`force` 会先
force base 再取字段）、`TRecUpd base ctor fieldTele updatedIdxs rebuiltBody`（更新，语义 =
单分支 `TCase`）、`TMk ctor args`（记录构造，语义 = `TCon`）。

record 是一等声明：`Elab.Records.recordsOfDecls` 只收集 `RecordMeta`，`prepareDecls*`
返回的 decls **保留 `DRecord`**；`Elab.Data.elabDataHead`/`elabDataBodies` 直接处理 record
（kind 固定 `{params} -> Type`，body 阶段合成位置构造子 + 字段表）；`Elab.Derive` 直接从
字段表展开 `deriving`。`TRecord name args` 是 record 类型应用的前导（语义 = `TGlobal name`
的应用脊，只在精化期存在，codegen 展开回 `TApp` 链，产物逐字节一致）。`data` 没有记录
语义：`deriving via field` 与自动 `HasField` 只服务对应声明；`newtype` 显式声明透明；
`record` 恒装箱；普通 `data` 恒带 tag。

字段表随 `msCached.cachedDatas` 跨包流动（普通 `data` 为空表），所以抽象记录
（`07_export_abstract`）也能字段访问 / 更新；工具面（`vuna-dev api` / LSP hover）按
`msRecords` 渲染，不依赖前缀约定。字段名只存在于字段表，`fieldBinderName` 前缀不存在。

### 零成本表示（`newtype`）

运行时表示由**声明种类**决定，没有表示档位、没有自动推断：

| 声明 | 运行时 |
| --- | --- |
| `data N = A \| B`（或 `data N : Ty where ...`） | tagged 变体 |
| `record R where ...` | OCaml record（恒装箱） |
| `newtype N = Mk T`（或 `newtype N : Ty where Mk : Tele -> N args`） | 字段类型的别名（构造 / 模式恒等） |

`newtype` 的合法性判据（`Elab.Representation.unboxedCandidateOfData`，由擦除后的
构造子形状决定，`ctorKeepFlags`）：

1. 恰好一个构造子；
2. 恰好一个**运行时保留**的字段（索引位 = 数据参数之后；类型参数、隐式参数、
   `(0 _)` 参数不算）；
3. 该字段类型可被 OCaml 表示；函数 / Pi 字段与不透明 / 未知名字段拒绝（OCaml 值限制与可命名性）；
4. 自身 / 互递归的 `newtype` 拒绝（循环类型别名）；
5. `Bool` / `Nat` / 内建特殊族不参与。

不满足报 `[TC_NewtypeInvalid]`，不会静默回退装箱。

```vuna
newtype UserId = MkUserId Int

newtype Box a : Type where
  MkBox : a -> Box a

record Handle where
  h : Int

data Wrap = MkWrap Int

-- UserId / Box 透明（OCaml 里就是字段类型）；
-- Handle 是 OCaml record；Wrap 是带 tag 的变体。
getUser : UserId -> Int
getUser (MkUserId n) = n
```

类型参数个数不影响判定：`newtype Tag a : Type where MkTag : Int -> Tag a` 的别名不声明
`a`（它只出现在擦除位置）；`newtype Box a = MkBox a` 的别名保留 `a`。**多字段 record 生成
真正的 OCaml record**
（`type t_Point = { f_Point_x : int; f_Point_y : int }`，字段标签按 record 名前缀避免撞车），
构造是 `{ f_Point_x = 1; f_Point_y = 2 }`、投影是 `p.f_Point_x`、更新是
`{ p with f_Point_x = 40 }`、模式是 `{ f_Point_x = x; f_Point_y = y }`；跨单元时标签按
`Unit.f_...` 限定。普通 `data` 即使形状是单构造子单保留字段，也生成自己的 OCaml 变体
（`type t_W = C_W_MkWrap of int`），不是类型别名。单字段 `record` 同样恒装箱；想要
零开销写 `newtype`。
判定是**声明级**的，不改变语义、类型检查或 `deriving` 的结果；它只改变运行时表示。

### `deriving via field`

只有 `newtype` 可以写 `deriving via field (C1, C2, ...)`：包装必须实际透明。
普通 `data` / `record` 写 `via field` 报 `[TC_DerivingViaOnlyNewtype]`。
实例不是逐方法生成的，而是在实例搜索期做 **字典委托**（GND）：

```text
搜索 Dict_C Wrapper
  → 如果没有 Wrapper 的显式实例，搜索 Dict_C Field
  → 复用底层类型的同一份字典
```

因此能委托的 class **完全由底层字段类型有没有该实例决定**，不是固定列表：`Show` /
`Eq` / `Ord` 只是常见例子，用户自定义 class 同样可用。括号里的类名是允许委托的集合
（`via field ()` 表示不委托任何类）。

```vuna
newtype UserId = MkUserId Int
deriving via field (Show, Eq)

newtype Box a = MkBox a
deriving via field (Show)

class Pretty a where
  pretty : a -> String

instance Pretty Int where
  pretty n = strFromInt n

newtype Tagged = MkTagged Int
deriving via field (Pretty)

main : String
main = show (MkUserId 3) ++ "/" ++ show (MkBox 5) ++ "/" ++ pretty (MkTagged 7)
```

- **只允许 `newtype`**：包装必须实际透明；普通 `data` / `record` 写 `via field` 报
  `[TC_DerivingViaOnlyNewtype]`；`newtype` 形状不满足时报 `[TC_DerivingViaUnboxedRequired]`
  （多字段、多构造子、函数 / Pi 字段、递归包装、未知名 / 不透明字段）。
- 委托是**表示级**的：只有 wrapper 与 field 运行时表示完全一致时才成立。因此函数 / Pi
  字段包装（`Eff` / `Reader` / 续延）不能用 `deriving via field`（它们装箱；这是委托
  表示级判据的直接后果）。
- 显式实例优先：如果 wrapper 自己声明了 `instance C Wrapper`，不会被委托覆盖。
- 参数化包装的字段类型会代入 wrapper 的实参；多参数 class 中 wrapper 出现在任一参数位置
  时也可以委托。
- 目前只处理 class 参数**头部**是 wrapper 的委托；`C (List (Wrapper a))` 这种嵌套在容器里的
  包装不会自动回溯到 `C (List (Field a))`（同上，委托只覆盖头部参数）。
- `newtype` 提供位置透明包装；`deriving via field` 负责实例，结构 `deriving` 保持逐字段
  比较 / 展示。
- 实现：`Elab.Dict.searchInstFuel` 的 `tryViaDict` 在实例搜索期替换类参数；
  `Elab.Data.checkViaDataDecls` 校验表示条件。因为核心求值是纯 Core 求值器（不做
  codegen 去装箱），对依赖表示委托的 `show` 等程序不适用；这些夹具用
  compile + run 验证。

### `HasField`：nominal 记录的泛型读访问（`Base.Class.Record`）

行类型记录没有落地；只读的泛型字段访问用类型类约束表达，对任意 nominal record 都成立，
且与字段位置无关：

```vuna
import Base.Class.Record as Record

getId : HasField (Field "id") a String => a -> String
getId p = p.id

getCreated : HasField (Field "created") a Timestamp => a -> Timestamp
getCreated p = p.created
```

- `Field` 是**类型级**标签（`Field "id"`，见 `Base.Class.Field`）；`HasField (l : Type) (a : Type) (t : Type)` 是
  class，方法 `getField : a -> t`。标签做成类型 `Field "id"` 而不是 `String` 值索引：
  隐式参数不能是 `String` 值，类型级标签可以正常参与字典匹配。
- 编译器为导入了 `Base.Class.Record` 的模块中的 record 字段自动生成实例；显式 `instance HasField ...` 也可用，两者混用时自动生成会跳过。
- 具体 record 的 `p.f` 仍是内联投影（零字典）；只有 base 类型是刚性类型变量时，`p.f`
  使用签名里的 `HasField` 约束字典（调用点由自动生成或显式实例填充）。
- 没有运行时按标签查找；没有行类型 / 结构子类型 / 字段重排。自动实例只生成在定义 record 的模块且该模块需 `import Base.Class.Record`；其他模块的 record 需要显式实例。
- **状态**：具体 record 的 `p.f`、泛型函数体里的约束字典、自动生成实例在核心求值与 compile 路径都可用；归属表按 record 声明为生成的实例补了模块归属，`10_has_field` 已回到 `records_files`（compile + 核心求值对比）。限制：自动实例只覆盖定义 record 且 `import Base.Class.Record` 的模块；显式实例存在时跳过自动生成；仍未支持行类型 / 跨包自动实例。
- `{ p | f = ... }` 更新仍要求具体 record 类型（未知行的更新没有 `SetField` 支持）。


### 写库时的三条形状限制

- **类型参数不能带 kind 注解**：`record Foo (r : Row)(..) where …` 在解析期报
  `PS_ExpectedToken: expected where`——record 的参数 kind 由字段类型推断，缺省是 `Type`。
  要表达以 `Row` 为索引的抽象（以效应行参数化的传输 / 句柄 / 回调），用**索引数据类型**：

  ```vuna
  export data Duplex(..) : Row -> Type where
    Dup : {r : Row} -> (Int -> Eff r String) -> (String -> Eff r Int) -> Eff r Int -> Duplex r

  readSomeOf : Duplex r -> Int -> Eff r String
  readSomeOf (Dup rd _ _) = rd
  ```

  与 `Eff : Row -> Type -> Type` / `Vec : Nat -> Type -> Type` 同一形状：类型头写显式 kind，
  构造子写 `{r : Row}`，投影用函数头模式匹配。
- **记录不能用 `case` 解构**：`case p of Pair a b => …` 报 `TC_NotInductiveFamily`
  （`case` 的 scrutinee 必须是索引归纳族）。记录只有两种解构方式：构造子在**函数头**的模式
  （`firstOf (a, b) = a`）与字段投影（`p.x`）。
- **投影要求静态已知的类型**：没有动态派发，lambda 参数没标注时 `\h => h.first` 报
  「cannot resolve field first; add a HasField … constraint」。把投影抽成带签名的函数
  （`isNamed : String -> (String, String) -> Bool`），再把它传给 `map` / `filter`。

## 类型类（class）与实例

```vuna
class Pretty a where
  pretty : a -> String

data Color : Type where
  Red : Color
  Blue : Color
  deriving (Show, Eq)

instance Pretty Color where          -- 实例按 head 唯一（无命名实例）
  pretty c = case c of
    Red => "red"
    Blue => "blue"

main : String
main = pretty Red ++ "/" ++ show Red
```

- **class 支持 N>=1 个参数**：字典类型是 `Dict_C p1 .. pn`，构造子字段仍是方法；
  方法字段在运行时是**不透明值**（`Obj.t`）——OCaml 记录字段承载不了 `∀a` 的方法签名，
  访问器在方法签名上 cast 一次，因此同一字典可以按不同实例化使用。方法投影的签名是
  `{p1 .. pn} -> {d : Dict_C p1 .. pn} -> <方法类型>`；字典 binder 是**隐式但运行时**
  参数（`RigOmega`：投影体要 case 它取字段），与约束字典一致。默认方法、关联类型
  未实现（见 [债务清单](https://github.com/vuna-lang/vuna/issues?q=label%3Adebt)）；**父类约束可用**：`class Functor f => Applicative f where ...`。
  每个参数的 kind 可显式写：`class C (a : Type) (r : Row) where ...`；未写时从方法签名
  推断（参数被应用 k 次即 `Type -> ... -> Type`，否则 `Type`；显式 kind 里的中缀如 `Type -> Type` 也会被 Loader 重排）。空参数表报
  `[TC_ClassNoParam]`。非 Type 类参数（如 `Row`）的实例搜索已支持；但**头可合一的重叠实例
  仍被 coherence 拒绝**（`Member e (e :: r)` 与 `Member e r => Member e (x :: r)`），
  因此 class 版 `Member e r` 不可用。**这不是待修债务**：行成员约束用 Type-1 归纳族
  `Base.Effect.Core.Member` 实现（精化器按行结构构造 `Here`/`There`），不需要 class 重叠实例。
  实例头的 tele 变量 kind 按实参推断：裸变量取对应类参数的 kind，嵌套变量从
  构造子的参数 kind 反推（`instance Pretty (T n)` 配 `T : N -> Type` ⇒ `n : N`，
  `instance Monad (Eff r)` 配 `Eff : Row -> Type -> Type` ⇒ `r : Row`）；
  都解不出时回退「被应用次数」启发式。
  ```vuna
  class Convert a b where
    convert : a -> b
    convertBack : b -> a

  instance Convert Int String where
    convert n = strFromInt n
    convertBack _ = 0

  idConvert : {a b : Type} -> Convert a b => a -> b
  idConvert x = convert x
  ```
  签名约束、实例头与实例 ctx 的实参个数必须与 class 的参数个数一致；实例搜索按完整的
  `Dict_C a1 .. an` 头统一（不是只看第一个参数）。
  base 实际提供的 `Base.Class.Convert` 是单方法形状（`Convert` / `ConvertMaybe`，没有
  `convertBack`），且不提供 `deriving` 或恒等实例；契约、实例与进入 `Fin` 的边界见
  [conversions.md](conversions.md)。
- **父类约束**：`class Functor f => Applicative f where ...`（多个用逗号）。父类字典
  **不嵌入**子类字典值；实例声明时逐个搜索直接父类实例（实例 ctx 或全局实例），缺失报
  `TC_SuperclassNotSatisfied`。泛型 body 使用父类方法时，刚性字典目标走既有提升规则，
  变成额外隐式字典参数，调用点按实例搜索填充（`Monad m =>` 因而不必手写三段约束）。
  父类必须是在当前声明之前可见的 class（同模块按源顺序），因此父子关系天然无环。
- **实例方法名支持运算符与标识符两种写法**（`==` / `eq`、`<` / `lt` …），按规范短名
  归一后匹配类方法；同一方法在一份实例里只能声明一次，两种写法同时出现报
  `[TC_InstanceDuplicateMethod]`（同名重复仍按多 clause 处理）。
- **实例按 head 全局唯一**：同一 head 的重复 / 重叠实例报 `duplicate instance` /
  `overlapping instance`（含 `deriving` 生成的实例）。**没有命名实例**：不存在
  `instance C T as name` 或 `@name` 选择，相干性只靠「同一 head 唯一」。
  实例的**身份**是 `DtInst.dtInstKey`（完整类名 + 头在 telescope 变量归一后的规范摘要，
  span / 声明顺序无关）。`dtInstSym` 是 codegen 的字典符号（类短名 + 完整类名的 16 位十六进制摘要（64 bit） + head，
  注入式转义；不同模块的同名类也得到不同符号），`dtInstName` 是诊断 / 候选列表的
  显示名（类短名 + head）。`ecAddInst` 去重、
  coherence、iface 排序与缓存去重都用 key；符号撞名仍单独拒绝。
- **blanket 实例是 fallback**：head 实参是裸类参数（全部 tele 都是类参数）的实例
  是兜底，例如 base 的 `instance Show a => Interp a`；搜索分两阶段——具体实例先匹配，匹配
  不到才试 blanket。**具体实例覆盖 blanket**（`instance Interp String` 赢过 blanket），
  具体实例之间仍禁止重叠；两个 blanket 仍报 `TC_DuplicateInstance`（见 [templates.md](templates.md)）。
- **实例落点**：实例跟类型模块走；class 签名直接依赖该类型、放类型模块会成 import 环时
  例外（`Eq` / `Ord` 的 `eq : a -> a -> Bool` 返回 Bool，Bool 实例随 class 留在 `Base.Class.Eq` /
  `Base.Class.Ord`；`Show String` 留在 `Base.Class.Show`，因为 String 经 Interp 依赖 Show。`Show Bool`
  的签名不依赖 Bool，按规则放 `Base.Data.Bool`）。精化器**强制孤儿检查**：实例必须声明在
  定义 class 的文件，或定义 head 类型（任一类型参数）的文件；`Int` / `String` 是
  全局可见的内建类型，允许在任意模块声明实例（如 `Show Int`）。违反报 `TC_OrphanInstance`。
  规则与理由见 [operators.md](operators.md)。
- **约束实例**：ctx 写在 head 前，搜索时递归求解：

  ```vuna
  data Box a : Type where
    MkBox : a -> Box a

  instance Eq a => Eq (Box a) where  -- 字典 def 带隐式类型参数 + ctx 字典参数
    eq x y = case x of
      MkBox a => case y of
        MkBox b => a == b
  ```

- **实例方法体参与终止性检查**：分析输入取自精化产物（`Elab.Termination.Input`），
  实例字典按字段拆成 `<字典符号>#<方法短名>` 一组，方法体里的 `proj dict x` 只有
  `dict` 是本包实例（`TGlobal <字典符号>`）时才连到该组；字典是 ctx 参数（泛型函数里的
  约束）时不连边。跨实例的同名方法（如 `Applicative.pure` 调 `Eff` 的 `pure`）因此
  不会被当成本实例的自递归。
- **参数化 `deriving (Show, Eq, Ord, Hashable)`**：按 data 的每个类型参数生成 ctx（形态是约束
  实例 `instance Eq a => Eq (F a)`）；`Show` 要求字段可 show。`mem (Box 1) [...]`
  这类需要 `Dict_Eq (Box Int)` 的用法因此可用。
- **`deriving (Enumerate)`**：只接受**无类型参数、全部构造子无字段**的 data，否则报
  `[TC_DeriveNotEnumerable]`；生成 `instance Enumerate T where allValues = [C1, ..]`，
  顺序 = 构造子声明顺序。`Enumerate` 声明在 `Base.Class.Enumerate`（方法
  `allValues : List a`，经 `Prelude` 可见）。闭合符号集（运行时契约、诊断码目录这类
  「全构造子」清单）用它替代手写列表。
- **顶层函数签名也可以写约束**：`f : Eq a, Show a => a -> String`。约束是定义体的
  字典假设（隐式字典参数，`Rig` 是 `RigOmega`，运行时保留），body 的方法调用优先命中
  它；调用点仍按实例搜索补字典。
  不写约束的形态仍按推断提升（`{a} -> {d : Dict_Eq a} -> ...`）；三包源码
  统一写显式约束。语法与边界见 [language.md](language.md) §签名的 class 约束。
- **`Show` / `Eq` / `Ord` 是库里的普通 class（声明与实例分离）**：声明在
  `Base.Class.Show` / `Base.Class.Eq` / `Base.Class.Ord`；实例按**落点规则**分布：`Int` → `Base.Data.Int`、
  `String` 的 Eq/Ord → `Base.Data.String`、`Show String` → `Base.Class.Show`、`Show Bool` →
  `Base.Data.Bool`、`Eq/Ord Bool` → `Base.Class.Eq` / `Base.Class.Ord`；容器 `Show` 实例在各自类型模块。
  运算符 `==` / `/=` / `<` 等就是这些方法名本身（见 [type-system.md](type-system.md)）。
  包上下文内所有源文件
  （含 ad-hoc 单文件）随自动注入的 `Prelude` 可用（`Prelude` 显式 `import Base.Data.Int`
  以加载 Int 实例）；`show` / `(==)` / `(<)` 等短名不由编译器放行，必须经 import 解析。
  `deriving` 的展开使用 Loader 解析后的完整类名（如 `Base.Class.Show.Show`）。详见
  [operators.md](operators.md)。
- **没有结构性自动回退**：`List a` / `Box a` 这类要能比较 / 展示，必须有约束实例或
  具体实例；Base 带 `Int` / `String` / `Bool` 与 `List` / `Maybe` / 元组（`Tuple2`..`Tuple8`） / `Result` 的
  `Show` 实例。字符串展示只有 `strShow` 一个实现。
- 实现：字典按 class 方法扁平化（`data Dict_C` + 方法投影 + 实例搜索）。具体类型的
  调用点走静态派发；方法调用点类型是**裸类型变量**时做方法级字典穿参（类型检查给该
  函数增加方法函数参数），支持跨函数传播、前向引用与递归。高阶 kind 与一般约束泛化
  可用（如 `Monad m` 的 `m a`）。
- 命名空间与导出：class 名在类型命名空间、方法名在值命名空间；无模块头 = 全部导出
  （含方法），显式导出列表需 `Class(..)` 才导出方法；实例按整个程序（flatten）参与
  搜索。
- 相等 / 比较的规则（证据驱动、无泛型兜底）见 [type-system.md](type-system.md)。

### 签名的 class 约束

顶层签名可以写约束前缀（逗号分隔，与 instance 头 ctx 同一套语法）：

```vuna
describe : Show a, Eq a => a -> a -> String
describe x y = if x == y then show x else show x ++ "/" ++ show y
```

- `C a` 里的 `a` 不是新参数：它是签名自由小写名的隐式类型参数（见
  [type-system.md](type-system.md)）；约束另外生成隐式**字典参数**
  `{_ctx0 : Dict_C a}`（`Rig` 为 `RigOmega`，运行时保留），插在类型参数之后、显式参数之前。
- body 的方法调用优先命中声明的假设；签名没覆盖的刚性需求提升成额外隐式
  参数（与不写约束的签名同一条推断路径，`mem : a -> L a -> Bool` 因此不变）。
  提升的 binder 紧跟在隐式前缀之后，组按约束顺序**逆序**排列（第 0 组最靠内），
  名字是 `#dict<组序号>`；位置由 `Elab.Class` 的 `DictPlan` 一处给出，签名、λ 链与
  自调用点的字典实参不再各自推算索引。
- 调用点没有新语法：类型实参由统一解出，字典实参按实例搜索填充。
- 同一套约束前缀也允许出现在 `where` / `let`（含 do-let）的绑定签名上：

  ```vuna
  helper : Int -> String
  helper n = go n ++ "/" ++ go "x"
    where
      go : Eq a => a -> String
      go x = if x == x then "same" else "diff"
  ```

  局部签名的自由小写名按**外层作用域之外**量化；约束生成**局部**字典
  binder（`{_dctx<level> : Dict_C a}`，同一个位置规则与 `RigOmega`；名字按插入点的绝对 level，避免与外层字典 / 实例 ctx 重名）。区别在作用域：这些字典
  随局部函数自己的 λ 链传入，调用点按实例搜索补，**不**参与 `liftFreeDictGoals`——外层
  `helper` 的签名不会因为块里的 `==` 多出隐式字典参数。`Member` 约束只在顶层签名支持
  （局部签名里报 `[TC_ConstraintNotDict]`）。
- class 方法签名同样可以写约束前缀：

  ```vuna
  class Box f where
    showAll : Show a => f a -> String
  ```

  语义是**调用点义务**：方法的实现被精化成一个以隐式字典为参数的函数（字典 Pi 由
  `elabLocalSigType` 插在方法签名的前导隐式 Pi 之后，`RigOmega`）；字典构造子字段、方法
  投影与实例方法体都沿用现有机制——投影把字典作为运行时实参传给字段，实例方法体自动
  绑定该隐式字典，调用点按实例搜索补。方法约束只承认**先前声明**的 class（与父类约束
  同一条限制，自引用报 `unknown class`）；`Member` 仍只在顶层签名支持。
- 仍只支持上述位置：`axiom` / `extern` / 构造子 / 记录字段 / instance 方法签名写 `=>` 报
  `[PS_ConstraintUnsupportedHere]`（instance 方法的约束写在 instance 头，父类约束写在
  class 头）。未声明接口头报 `unknown class <name>`；实参个数与 class 参数个数不符报
  `[TC_ConstraintNotDict]`；kind 不符报 `[TC_TypeMismatch]`。

## 字面量转换类型类（FromString / FromInt / FromFloat）

checking 位置的 `"..."` / `42` / `1.5` 在期望类型不是对应内建类型（`String` / `Int` /
`Float`；`Nat` 字面量仍展开成 `Zero`/`Succ` 链）时，会搜索 `FromString` / `FromInt` /
`FromFloat` 实例，命中就把字面量降级成 `fromString "..."` / `fromInt 42` /
`fromFloat 1.5`（找不到则回退，报通常的类型错误）。三者都是单方法 class，且都随
`Prelude` 自动可见（`FromFloat` 由 `Base.Data.Float` 导出）。

```vuna
newtype Email : Type where
  MkEmail : String -> Email
deriving (FromString)          -- 单构造子单字段、字段类型 String

main : String
main = case (MkEmail "x@y") of MkEmail s => s
```

`deriving` 只接受单构造子、单字段、字段类型正好是 `String` / `Int` / `Float` 的包装
类型（record 由字段表判断）；多构造子/多字段/字段不匹配都报可解释错误。跨类型语义需手写
实例。完整语义与核心求值 / REPL 限制见 [floats.md](floats.md)。

## do、Monad 与 Functor

- 语法：`do` 块，语句是 `let pat = e`、`pat <- expr` 或裸表达式，最后一条必须是裸表达式；
  `a >>= f` 等价 `bind a f`，`a >> b` 等价 `bind a (\_ -> b)`（顺序执行）。
- **`do` 内 `let`** 是纯绑定（`let` + 绑定块，签名行 / 局部函数 / `let pat = e` 都可用），
  只对块内后续语句可见；需要包住整段表达式时仍可写 `let … in …` 作为语句。
- **`do` 模式绑定**接受任意不可反驳模式（变量、`_`、元组、单构造子/单字段记录的构造子模式），
  降级成 `bind e (\v -> case v of pat => 后续语句)`；可反驳模式（如 `Just x`）缺分支时按普通
  `case` 报 `TC_NotExhaustive`——vuna 没有 `MonadFail` 等价的运行期失败路径。
- `do` 在 Loader 里 desugar 成 `bind` / lambda（Parser 保留 `EDo`，formatter 因此能
  还原 do 语法）：

  ```vuna
  import Base.Class.Monad as Monad
  import Base.Data.Maybe as Maybe

  safeDiv : Int -> Int -> Maybe Int
  safeDiv a b = if b == 0 then Nothing else Just (a / b)

  main : Maybe Int
  main = do
    x <- safeDiv 10 2
    y <- safeDiv x 0
    pure (x + y)
  ```

- `Functor`（`fmap`）在 `packages/base/lib/Base/Functor.vuna`；`pure` / `liftA2` / `ap` 在
  `Base.Class.Applicative`；`Monad`（`bind`）在 `Base.Class.Monad`（重导出 `Base.Class.Applicative` /
  `Base.Class.Functor`）。`Maybe` / `List` / `Result` / `State` / `Reader` / `Error` 各有
  `Functor` / `Applicative` / `Monad` 三个实例（`Eff r` 也有，见 [effects.md](effects.md) §8）。
  `Monad m` 的 `m` 是 kind `* -> *`：class 声明的类型参数可以当类型构造器应用（`m a`），
  实例 head 是类型构造器本身（`instance Monad Maybe`），kind 不符（如 `instance Monad Int`）在
  声明期报错。**父类链**：`class Functor f => Applicative f`、`class Applicative m => Monad m`；
  每个实例仍要写全三个（实例声明检查父类实例存在）。泛型代码只写 `Monad m =>` 时，
  body 对 `pure` / `fmap` 的刚性字典需求由既有提升机制变成额外隐式字典参数，
  调用点按实例搜索填充；不需要手写三段约束。
- **`Eff`** 是 `packages/base/lib/Base/Eff.vuna` 的抽象动作类型（构造子 `MkEff` 不导出）；组合统一用
  `Functor` / `Applicative` / `Monad` class 的 `fmap` / `bind` / `pure` / `liftA2`、`>>=` 与 `do`。动作只在 `main`
  由运行时经 `runPure` 执行。
  参数化效应 monad（`Base.Effect.Pure.State` / `Base.Effect.Pure.Reader` / `Base.Effect.Pure.Error`）见
  [effects.md](effects.md)。
- **库内组合约定**：类型已有实例时，组合统一写 `do` / `>>=` / `>>` / `bind` / `pure` /
  `fmap` / `liftA2` / `ap` / `foldMap` / `mapM`，没有 `pureX` / `bindX` / `andThen` 这类重复入口
  （`Base.Data.Result.andThen`/`mapResult`、`Base.Data.Maybe.mapJust`、`Base.Data.List.flatMap` 不存在）。
  编译器内部 `Vuna.Compiler.Base.Check.bind` 是固定类型的 `Result` 绑定（限定名调用，
  不是 base 公开 API；固定类型是内部实现选择）。`Eff` 的 `do` 全面可用；长 do 链的精化
  走单趟字典求解（20 步约 100ms）；期望类型定向与 do 块单 monad 都生效。
### Applicative / Foldable / Traversable / Monoid / Hashable

- `Applicative`：三个方法 `pure : a -> f a`、`ap : f (a -> b) -> f a -> f b`、
  `liftA2 : (a -> b -> c) -> f a -> f b -> f c`，实例全部显式实现（vuna 无 default
  method）。实例方法体可以直接对 `f (a -> b)` 做 `case` / pattern match。
  派生写法 `liftA2Derived f x y = ap (ap (pure f) x) y` 作为顶层函数可用：字典方法字段
  是不透明值（`Obj.t`），访问器在方法签名上 cast 一次，`pure` / `ap` 各自按调用点实例化。
  回归夹具 `packages/compiler/test/corpus/dt/95_lifta2_derive.vuna`。
  `Base.Class.Monad` 重导出 `Base.Class.Applicative`，`import Base.Class.Monad` 仍能看到 `pure` / `ap` / `liftA2`。
- `Semigroup`（`mappend`）/ `Monoid`（`mempty`）：无父类，泛型代码同时写
  `Monoid m, Semigroup m =>`；方法名避开 `List.append` / `TreeMap.empty`。
- `Foldable`（方法 `fold`）+ 顶层 `foldMap : Foldable t, Monoid m, Semigroup m => ...`；
  方法名不用 `foldr`，以免与自动注入的 `Base.Data.List.foldr` 短名歧义。
- `Traversable t f`（双参数：容器 + Applicative）方法 `mapM : (a -> f b) -> t a -> f (t b)`；
  实例形如 `instance Applicative f => Traversable List f`。方法名不用 `traverse`，
  保留 `Base.Data.Result.traverse`（List + Result 的具体组合子）。
- `Hashable`：`hash : a -> Int`（满 63-bit），泛型 `HashMap` / `HashSet` 的键约束；HAMT 从低位起
  每 5 bit 取一段。用户类型可 `deriving (Hashable)`（与 Show/Eq/Ord 同一套展开，复合字段用
  `hashCombine`，结果再做 avalanche）。

- 效果 API 直接返回 `Eff`：用户面经 `Base.Effect.Core.*` 标签 + handler（如 `consolePrint` /
  `fsReadFile`）；handler 内部直调隐藏宿主原语 `@vuna@prim_eff_*` / `@vuna@host@*`
  （`print`/`readFile`/`writeFile`/`readLine`/`println` 这类源码别名不存在；handler 里换行写
  `@vuna@prim_eff_print (s ++ "\n")`——隐藏名只在内建模块里可引用），原语返回 `Eff []`（例如
  `@vuna@prim_eff_getArgs : Eff [] (List String)`、`@vuna@prim_eff_print : String -> Eff [] Int`）。
  `prim_*`（纯原语）对任何包可见：源码里可直接调用（没有 manifest 能力声明，见
  [primitives.md](primitives.md)）。
- 可执行包 / `vuna pack` 要求 `main : Eff r a`（行里的内建宿主标签由 entry 预装 handler，
  自定义效应必须先 handle 成 `Nil`）；核心求值路径（`vuna test` 纯测试 / REPL 的纯表达式）是
  纯核心求值，任何 `main : Eff ...` 一律报错。`vuna test` 的纯 `String` / `Int` / `Bool` 测试走核心求值，
  `main : Eff ...` 走 compile + 运行；REPL 的 `Eff r a` 表达式在私有临时目录编译成可执行文件
  运行（不发布产物）。
- 实现：`Elab/Dict`、`Elab/Class`、`Elab/Derive`；record 精化与字典编码在
  [core.md](core.md)。

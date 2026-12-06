# 类型系统（依赖类型）

vuna 只有一套类型检查器：依赖类型（DT）的双向精化 + NbE 定义性相等。没有可切换的
检查器，也没有「DT 子集」开关；所有命令（`check` / `compile` / `build` /
LSP / 测试夹具）都走它。本文是类型规则的语义页；表面语法见
[frontend-syntax.md](frontend-syntax.md)，模块系统见 [language.md](language.md)，
记录 / class / `do` 见 [records-classes.md](records-classes.md)，
quantity / 线性规则见 [qtt.md](qtt.md)（quantity 与擦除口径以该页为准）；Core 表示与
合一实现见 [core.md](core.md)，未关闭的债务见 [债务清单](https://github.com/vuna-lang/vuna/issues?q=label%3Adebt)。

## 宇宙与 kind

- **严格分层、非累积**：`Type i : Type (i+1)`；Pi formation 取 `max(i, j)`；
  `Type i` 与 `Type j`（`i ≠ j`）**不相等**；没有一般 subtyping / cumulativity（唯一的隐式提升是 Nat → Int，见下），
  `Type : Type` 被拒绝。唯一的层级流动是显式写更小的宇宙：`Type 0` 可以赋给
  `Type 1` 的签名（因为 `Type 0` 的类型就是 `Type 1`），反过来不行。
- **data kind**：`data F : <kind>` 的 kind 必须是「Pi 链 → `Type l`」，`l ≥ 0`；
  族层级就是末尾的 `l`（`data Vec : Nat -> Type -> Type` 的族层级是 0）；kind 里每个
  binder 的域必须是类型。不以宇宙收尾的 kind 报 `TC_DataKindArrows`。
- **构造子字段层级**：构造子类型 `... -> F r1..rk` 的前 `arity` 个 binder 是族参数 /
  索引（不受层级限制），其余是字段；每个字段 binder 的域 sort 必须 `≤` 族层级，
  违反报 `TC_CtorError`。检查在表面类型表达式上逐段做（带 binder 进入 `Ctx`），
  依赖字段按正确上下文计算。
- **构造子字段严格正性**：字段域里本族不得作为 **Pi 定义域的头**出现（任何深度）：
  `MkD : (D -> Void) -> D` 会给出 `D -> Void`，`get (MkD get)` 因此有类型 `Void`，
  违反报 `TC_CtorNotStrictlyPositive`。正位置递归照常放行——直接递归
  （`Node : Tree -> Tree -> Tree`）、族作容器实参（`MkRose : List Rose -> Rose`）、
  自身应用（`Cont` 的 `(v -> Cont v)`）与互递归都在合法面内。边界：族作 **Pi 定义域里
  其它族的实参**（如 `(List D -> Void)`）暂不拒绝——base 效应机把续延编码成
  `(v -> Control v)`，按教科书极性翻转会连带拒绝 `Control` / `Frame` / `Ctx` 整族；
  更强的判据要先给效应机换表示（[债务清单](https://github.com/vuna-lang/vuna/issues?q=label%3Adebt)）。
- **没有宇宙多态**：族参数按 `Type 0` 落地，索引可以用更大层级的类型。层级显示区分
  0 层与更高层：`Type 0` 打印成 `Type`，`Type n`（n > 0）打印成 `Type n`
  （`Core/Eval.showValueAt`），所以非累积的类型不匹配文案是
  `expected Type, got Type 1` 这类可定位的形式。显示是诊断约定，不改变相等判定。
- 实现：`Elab/Meta.kindWellFormed`（kind 形状 / 层级）、`Elab/Data.elabCtor` +
  `checkCtorFieldSorts`（字段层级与严格正性）。

## Nat → Int 隐式提升

- `Nat` 是 `Int` 的数值子集；精化器只在**检查点**（函数实参、返回、构造子字段、`if`
  分支汇合、`==`/比较、算术特化）把 `Nat` 项包装成 `natToInt` 当 `Int` 用。运行时
  `natToInt` 恒等，类型规则仍是定义性相等（`Nat` 与 `Int` 不相等，包装后的项才是 `Int`）。
- 反向没有隐式：`Int → Nat` 必须显式 `Base.Data.Nat.fromIntClamp`（负数 clamp 0）或 `fromIntMaybe`。
- 这与宇宙/一般子类型无关：`Vec 3 Nat` 与 `Vec 3 Int` 仍不相等。

## data 与索引归纳族

- 声明形式是 `data F : <kind> where` 加缩进的构造子表。kind 的**箭头个数 = 族的
  参数 / 索引个数（arity）**，域依次对应族应用的位置；`data Vec : Nat -> Type -> Type`
  就是 `Vec n a`。族参数不写圆括号，构造子用**完整 telescope** 重新绑定：前 `arity`
  个 binder 对应族参数 / 索引，其余是字段，结果索引写在类型里。
- **族的参数顺序约定：值类型放最后**（`Vec n a` / `Eff r a` / `Error e a` / `Base.Effect.State.State n s`）：
  前面位置是参数 / 索引 / 上下文。除了与 base 其它族同序，硬理由是 class 高阶实例只按
  **最后一个类型参数**匹配——`Functor f` / `Monad m` 要求 `f : Type -> Type`，所以
  `instance Functor (Vec n)` 只有在 `data Vec : Nat -> Type -> Type` 时成立
  （`Vec a : Nat -> Type` 永远不行）。
- 构造子应用要写全**显式**族参数 / 索引（`Cons Zero Int 1 (Nil Int)`）；隐式索引
  （`{n : Nat}`）由调用点或期望类型反推。推断仍是一阶的：没有期望类型、又需要解出
  带局部变量的解时可能报 `TC_UnsolvedMetavar`。
- **期望结果类型定向求解**：check 模式下应用会先用期望结果类型收敛残余元变量
  （`inferEFuelHint` / `tryUseHint`），再检查实参；因此 `fromMaybe 0 (o : Maybe Nat)` 里
  `fromMaybe` 的 `a` 先解成 `Nat`，`0` 再按 Nat 展开。没有期望类型的推断位置字面量仍默认 `Int`。
- **类型表达式里的字面量**：`Loader.Resolve` 只放行 `Int` 与 `String` 字面量，其余字面量
  报 `invalid type expression`。所以 `Vec 3 a`（Int 索引）与用户 data 的 String 索引
  （如 `Box "books"`）都可用；字面量按值参与索引相等（`Core/Eval.valueEqFuel` 的 `VStr`
  分支与 `Core/Conv` 的字符串比较）。
- **元变量求解**：局部变量 spine 优先走 Miller pattern（提取成 λ 抽象）；Miller pattern
  之外保留「头一致就提取」近似（`Core/Conv.solveMetaHoLegacyFuel`），能提取就
  提取，提取不到才报 `TC_CannotSolveHigherOrder`。完整高阶合一未实现（gh#95）。
- 族的类型级应用（`Vec n a`）保持中性（`TGlobal` / `NGlobal` spine），只在 unification
  时按定义性相等比较，不做类型级求值。
- 没有内置的归纳相等族 `Eq`（DT 用来做证明的 `data Eq`）；`Base.Class.Eq` 是 class。`Nat` / `Vec` /
  `Fin` 也是普通族（`Base.Data.Nat` / `Base.Data.Vec` / `Base.Data.Fin`，用户也可以自己声明）。
  `Bool` / `List` 的 canonical 身份见 [primitives.md](primitives.md)。
- 索引 binder 的擦除：隐式索引恒擦除（无运行时字段）；显式索引未标注时是 `RigOmega`，
  保留运行时字段（`Vec n a` 的 `(n : Nat)` 可被读回）；要擦除显式索引就写
  `(0 n : Nat)`（quantity 规则见 [qtt.md](qtt.md)），代价是分支体读不到它。擦除只按
  binder 的 quantity 判定，不做整程序使用分析。
- 实现：`Elab/Data`、`Elab/Types`；unification 见 [core.md](core.md)。

## 依赖模式匹配与 case

- `case e of` 的 scrutinee 必须是归纳族应用；分支绑定构造子的**全部显式 telescope
  binder**（族参数、索引与字段各占一个位置），隐式 binder 不消费子模式。
- **索引精化**：每个分支把构造子结果索引与 scrutinee 索引做 unification，得到该分支的
  索引等式（`level ↦ value` 精化），分支体的期望类型随之精化。打在裸形参或包装族上时
  还会把 scrutinee 的值与构造子结果值再合一（scrutinee 反射）。
- **省略与写出共用同一判据**（`Elab.Case.BranchVerdict`）：
  - 构造子结果索引与 scrutinee 索引一阶合一失败 ⇒ 分支不可达（`TC_ImpossibleBranchIndex`）；
  - 分支上下文含空归纳族（如 `Fin Zero`）⇒ 不可达（`TC_ImpossibleBranchEmptyCtx`）；
  - 不可达分支**省略合法、写出报错**；可达分支必须写出，写出即接受。
  - 索引含中性项时无法证明空族，判据保守判「可能非空」：分支必须写出且会被接受。
- `case` 的**唯一规范形**：先做家族无关的源级校验（兜底位置、重复构造子、重复字面量），
  需要嵌套模式 / 同构造子多分支时经模式矩阵降级（每构造子一个分支 + 变量子模式），
  再按 scrutinee 家族降低（`Bool` → `if`，`Int` / `String` 字面量 → `if` 链，Nat 字面量
  先按 `Zero` / `Succ` 视图走归纳族矩阵，归纳族 → `TCase`）。多 clause 函数与
  源级 `case` 共用这套模式矩阵。
- **`Int` / `String` 字面量 case 必须有变量 / 通配兜底**（`TC_IntStringCaseNeedsFallback`）；
  Nat 字面量模式是构造子模式的一部分，不要求兜底。
  `Bool` 的 `case` 只认 `True` / `False` / 变量 / 通配（`TC_BoolCaseRestriction`）。
- **覆盖 / 可达性只有一个结论类型**（`Elab.Coverage.CoverVerdict`：`CoverProved` /
  `CoverMissing` / `CoverUnknown`）。`CoverUnknown`（索引族 / 未知族 / 重载构造子 / 燃料
  耗尽）表示**无法证明**，不等于「已覆盖」：需要「缺分支」结论的路径只消费前两者，
  需要「多写了分支」结论的路径遇到它只能不报（否则是保守误拒）。
  家族归属也只有一处（`Coverage.ctorFamily`：参数族可按名字判，索引族的名字集合不等于
  可达集合，重载/缺失构造子按未知处理）。
- **诊断**：重复构造子分支、重复字面量、兜底之后的分支分别是
  `TC_RedundantCtorBranch` / `TC_RedundantLiteralBranch` / `TC_BranchAfterCatchAll`；
  兜底不在最后报 `TC_CatchAllNotLast`；漏写可达分支报 `TC_NotExhaustive`。
  多 clause 函数的子句有用性（`Coverage.clauseCover`）在**根列**（第一个显式参数）消费
  `Elab.Case.firstColumnCover` 给出的「全部构造子 + 其中可达的名字」，因此索引族上
  `f Nil = …; f v = …`（`v : Vec a Zero`）会报 `TC_ClauseUnreachable`，而 `Vec a n`
  （中性索引）上的同一式子句照常接受。索引族里不可构造的构造子不算「缺分支」。
  「需要矩阵消解的同构造子多分支」不是冗余——矩阵会让两条都可达。
- `Bool` / `Int` / `String` / Nat 字面量的降低是**特化路径**（Bool → `if`、字面量 → `if`
  链），覆盖结论与通用判据同源（`Coverage.specializationCover`：这些族没有索引，
  「目标分支或兜底写了」⇔ `CoverProved`，否则 `CoverMissing`），没有第二套「按已覆盖放行」。
- 语法与 as-pattern 的当前适用范围见 [language.md](language.md)；实现见
  `Elab/Coverage`、`Elab/Case`、`Elab/Match`、[core.md](core.md)。

## 相等与比较

- **`==` / `/=` 是证据驱动的**，只有两条路径：
  1. `Int` / `String` 的内建特化（`bi_eq_int` / `bi_eq_str` / `bi_*_int` / `bi_*_str` / `bi_*_bool`）；
  2. `Eq` 证据：手写实例、`deriving (Eq)` 生成的实例、约束实例。
  具体类型没有实例、函数类型相等、`Eq` 类不在作用域，都在 `check` 期报错
  （`TC_NoInstanceFound` / `TC_EqRequiresEvidence`）。**没有泛型结构比较兜底**，
  核心求值与编译产物也没有第二套相等算法。
- **运算符是方法名**：`==` / `/=` / `<` / `<=` / `>` / `>=` 不是独立的语义
  入口，而是 `Base.Class.Eq` / `Base.Class.Ord` 的方法名本身。`a == b` 与 `(==) a b` 是同一个调用；
  Elab 的特化按「`Eq` / `Ord` 方法投影的饱和应用」判定（`Elab.Dict.isEqMethod` /
  `isCmpMethod`），不按运算符名。运算符不产生新的运行时名字。实例落点规则见
  [operators.md](operators.md)。
- **`<` / `<=` / `>` / `>=`**：`Int` 内建特化；`String` / `Bool` 保留泛型运行时；
  其它类型必须有 `Ord` 证据，无实例 / 无类在 `check` 期报错。
- 相等发生在**刚性类型变量**上时，搜不到实例会提升成隐式字典参数（延迟到调用点），
  实例（含 `deriving` 生成的）仍优先。`Eq` / `Ord` / `Show` 的**声明**在
  `Base.Class.Eq` / `Base.Class.Ord` / `Base.Class.Show`；实例按**落点规则**分布：`Int` → `Base.Data.Int`、
  `String` 的 Eq/Ord → `Base.Data.String`、`Show String` → `Base.Class.Show`（String 经 Interp 依赖
  Show，成环）；`Show Bool` → `Base.Data.Bool`，`Eq/Ord Bool` 随 class 留在 `Base.Class.Eq` /
  `Base.Class.Ord`（Bool 是方法返回类型）；容器 `Show` 实例在各自类型模块。包上下文内所有源文件
  （含 ad-hoc 单文件）随自动注入的 `Prelude` 可用（`Prelude` 显式 `import Base.Data.Int` 以加载
  Int 实例）；class 与实例语义见 [records-classes.md](records-classes.md)。
- **延迟字典目标的诊断**：类参数已解出但实例搜索失败的延迟目标在收尾时报
  `TC_NoInstanceFound`（带字典目标）；同类目标的实例搜索若因递归深度预算（`instDepthBound`）
  耗尽而失败，则报 `TC_InstanceSearchExhausted`——「预算用完」不被降级成「缺实例」，
  候选的 ctx 求解也不会在耗尽时静默跳过。类参数仍含未解元变量、或类参数是刚性类型变量时
- **延迟字典目标的 ctx 化重解**：`resolveRowGoalsCtx` 在定义体收尾的 ctx 里先解行成员目标，再对类参数已解、不触发刚性快路径的字典目标做实例搜索（`tryMatchInst` 按 ctx 深度 quote）；行元变量解出后 `Monad (Eff r)` 等参数化实例的字典因此能静态求出，不会被 `liftFreeDictGoals` 提升成单态字典参数。类参数里**嵌套**的未解 meta 也按未解处理（结构判定），避免提前搜索。
  保持 `unsolved metavariable`。立即搜索失败同样报 `TC_NoInstanceFound`。
- **type-as-value**：不引入 type codes。Type 级等式走**擦除的 `Eq` 证据 + `cast`
  组合子**；把类型放到**运行时位置**仍被擦除检查拒（`CG_TypeUsedAtRuntime` /
  `CG_TypeLevelBindingRuntime` / `CG_TypeLevelNameRuntime`）。显式 `Type` binder 按
  擦除规则处理，因此「类型当显式实参」（`Refl2 Int`）可行，但它不是 type-as-value。

## 证明与索引

- **隐式值参数 `{x : a}`**：域是类型 / 索引 / 证明域时可用；隐式 binder 默认擦除（`Rig0`），
  值只参与类型 / 索引 / 证明，子句体不能按名字引用。例外：隐式 `String` 实例名（effect wrapper 的
  `{n : String}`）是运行时值，rig 为 `RigOmega`，子句体可按名字引用；`Member n e r =>` 签名糖会
  生成隐式证明 binder（`Rig0`）并把 `n`/`r` 量化为 `String`/`Row`。糖展开成
  `Member (Named n e) r`：`Member` 只有 2 个索引（行条目 + 行），而 `Named n e` 就是该条目，
  名字是**标签内的 String 索引**（行本身只有 `Nil` / `(::)`）。其它值类型隐式仍拒绝。
- **构造子的 η**：构造子的未饱和引用 / 应用按 η 展开参与 `conv`，因此
  `cong ... Succ ...`、裸构造子当值传递后再应用都可用。
- **Tarski 式存在式**：依赖索引取值用运行时类型码 `Ty` + 指标族 `Tm : Ty -> Type` +
  存在式 `Some` 表达，让 `Ctx n -> Fin n -> Some` 这类 lookup 写成普通函数（构造存在式
  的值时给出类型码与指标）。泛型 Σ 的值级构造（字段类型依赖运行时值）未实现
  （[债务清单](https://github.com/vuna-lang/vuna/issues?q=label%3Adebt)）。
- **空族判定**：索引含中性项时无法证明族为空，判据保守判「可能非空」（细节见
  「依赖模式匹配与 case」）；隐式模式 `{p}` 与 `auto` / 隐式等式搜索未实现。

## 擦除与运行时表示

- **唯一判据**：`Elab.Meta.rigOfQty` 按 binder 的 quantity 算出 `Rig`（隐式 / 类型层域
  ⇒ `Rig0`；显式 `(0 x)` ⇒ `Rig0`；显式 `(1 x)` ⇒ `Rig1`；显式未标注 ⇒ `RigOmega`；
  线性域自动 `Rig1`），`Core.rigIsErased` 是唯一读取点。quantity 语义与完整判定规则见
  [qtt.md](qtt.md)，这里只列与运行时表示相关的结论。
- `Rig0` binder 不进运行时表示（不生成参数、不算字段）；`Rig1` / `RigOmega` 都保留，
  区别在用量纪律（`Rig1` 恰好一次，`RigOmega` 任意次）。**不做整程序使用分析**：要擦除
  的值写 `(0 x)`，要擦除的索引写隐式 binder 或 `(0 n)`。
- **例外**：编译器为 class 约束生成的隐式**字典** binder 是 `RigOmega`（字典是运行时值，
  `f : Eq a => τ` 与推断提升的 `{d : Dict_Eq a}` 同形），不适用「隐式 ⇒ `Rig0`」。
- **用量检查**在 `Elab/Usage`：精化后、`DtProgram` 组装前对运行时定义体做一次结构遍历；
  rig 只由精化决定，codegen 不再推导。
- **类型族**（结果以 `Type` 收尾的 Pi 链，如 `sel : Nat -> Type`）整体擦除，不生成运行时
  定义；在运行时定义里把擦除参数当值用报错。
- **擦除依赖类型的运行时表示（`resIdx i o` 这类位置）**：类型族应用出现在**运行时位置**时
  （典型是续延的参数类型 `resIdx i o -> ans`），OCaml 侧无法命名该类型，按「不透明擦除值」
  处理：data 构造子字段渲染成 `Obj.t`，构造子实参插 `Obj.magic`，binder 的每个使用点
  插隐藏 cast `prim_erase`（求值期恒等消去）。判据与 codegen 同源（`valueOpaqueScoped`）：
  不可表示的全局类型头，或 kind 的 Pi 链含非宇宙域的**类型族参数**（`res : f -> Type`）；
  普通类型构造子参数（`m : Type -> Type`）与数据族的索引值实参不算。判据逐节点规范化
  元变量：已解按解判定，精化期仍未解的元变量在 binder 使用点按保守方向算不可表示
  （多插的 cast 对语义透明），声明位置的字段表示按 codegen 视角处理。细节与边界见
  [effects.md](effects.md) §5。
- **零成本表示**：`newtype` 在 OCaml 侧没有包装变体，而是字段类型的类型别名
  （`type t_UserId = int`）。判据只看构造子形状（`ctorKeepFlags`）：单构造子、
  单保留字段、字段类型可表示（函数 / Pi 与不透明 / 未知名字段拒绝，避免 OCaml 值限制
  与不可命名）、候选间无递归环、排除 `Bool` / `Nat` / 内建特殊族；类型参数个数无关。
  构造应用变成恒等，构造子 `case` 变成 `let` 绑定；不改变类型检查、`deriving`
  或语义，只改运行时表示。普通 `data` / `record` 恒装箱；多字段 / 多构造子类型仍是普通变体，
  二者可在同一 `and` 组共存。用户视角与例子见 [records-classes.md](records-classes.md) §零成本表示。
- `axiom name : Ty` 是无运行时定义的擦除 / 类型层声明；运行时（非擦除位置）使用报
  `CG_AxiomAtRuntime`。
- 擦除相关实现与 codegen 不变量（构造子字段形状 keep flags、作用域护栏、唯一名字）见
  [core.md](core.md)；codegen 输出见 [compiler.md](compiler.md)。

## 定义与终止性

- 顶层定义必须有类型签名（缺签名报 `[TC_ExpectedSignature] expected a type signature for <name>`）；签名里的
  自由小写名量化为隐式类型参数（量化 banned 集按模块作用域计算）。签名可带 class
  约束 `C a =>`：`a` 照常量化，约束另外生成隐式字典参数（`{_ctx0 : Dict_C a}`，插在类型
  参数之后、显式参数之前）；只出现在约束里的变量也参与量化。定义子句参数少于签名时，
  body 的类型须与剩余 Pi **η 收缩**相容（不合成额外 λ）；多于签名报 `TC_DefMoreParams`。
- 局部绑定（`where` / `let` / do-let）的签名行同样量化自由小写名（外层作用域里的名字不量化），
  并支持 `C a =>`：约束生成**局部**隐式字典 binder（`{_dctx<level> : Dict_C a}`，插在类型参数之后、
  显式参数之前，`RigOmega` 运行时保留）。字典是局部 binder，调用点按实例搜索补；**不会**被
  `liftFreeDictGoals` 提升成外层定义的隐式参数。非 `Type` 的索引变量要显式写 binder。
- class 方法签名也支持 `C a =>`：自由小写名按类参数之外量化，约束生成隐式字典 Pi
  （方法实现因此以字典为参数；调用点补字典）。方法约束只承认先前声明的 class；`Member`
  只在顶层签名支持。
- **终止性**：递归（含互递归组内调用）必须在某个固定测度位置上递减。测度可以是形参的
  真子项（含嵌套构造子模式、`case` 分支、`let` / `do` 绑定的别名与解构、`f v` 形式的单
  clause 投影 / accessor、非 newtype 的字段投影 `r.f`——`case r.f of` 的模式同样
  继承该路径；newtype 的构造/模式是恒等，不计下降，同名字段下标不一致时也保守丢弃），或
  **带守卫的 Int**：`n - k`（k > 0）且能证明 `n > 0`——
  证据来自 `if n <= 0`（或 `n < 1`）的 else 区、`if n > 0` / `n >= 1`（或
  `0 < n` / `1 <= n`）的 then 区，或 SCC 入口假设；阈值不限于 0/1（`n <= k` 为假、
  `n < k` 为真都推出 `n > 0`，k ≥ 0 / k ≥ 1 各自成立）。`&&` 的真分支合并两侧事实、
  `||` 的假分支合并两侧事实；其余组合只保留两侧共有的结论（「至少一侧为正」不构成
  证据）。`n /= 0` 只给非零、不给非负，
  不能单独作证据（Int 上从负起点 `n - 1` 永不触底）。**有界升序计数器**：单函数自递归
  里，counter 形参在每次自调用都写成 `counter + 1`，上界形参原样传回，且调用点处于
  `counter < 上界` 的严格上界分支（`if counter >= 上界` 的 else 区、`if counter < 上界`
  的 then 区；`&&` 的真分支 / `||` 的假分支合并两侧事实）。测度 `上界 - counter` 每次
  递归严格下降，递归分支的上界事实保证它非负，触界即返回基例。只认严格上界与步长 1：
  Int 是 63-bit 且 `+` 回绕，非严格上界 `i <= n` 在 `i = n = maxInt` 时会把 `i + 1`
  回绕成负数；步长大于 1 也可能越过 maxInt。界参数必须原样传回，被改写的界不构成证据。
  检查按调用图 + SCC 进行，每个 SCC
  的每个环都要有严格下降边；单测度位置覆盖不全时由 size-change termination 接管。
  递减要求覆盖所有调用形态：HOF 递归、`where` 绑定体里调外层函数、`Cons x (f x)` 这类
  藏在实参里的递归同样检查。HOF 只按 base 的规范模块名识别（`Base.Data.List.{map,filter,
  concatMap,mapMaybe,foldl,foldr}`、`Base.Data.Result.traverse`、`Check.traverse`）：
  回调参数按容器的真子项计，折叠只有元素参数是子项、累加器不带尺寸；`\a, b =>` 与
  `\a => \b =>` 两种写法都识别，本地同名函数（如自定义 `map`）按普通调用处理。
  只把形参当函数调用、其余实参由形参拼出的转发器（`apply k x = k x`、
  `flip k x y = k y x`）按定义性归约成直接调用后再分析。三条形状扩展：回调实参可以是
  形参上的**无 binder 表达式**（`applyTail k c = k (tail c)`、`applySub k n = k (n - 1)`：
  模板按调用点实参替换后照常过一遍尺寸判据）；被调者可以是**另一个转发器**
  （`via k = apply k`：转发器被部分应用后再调用，归约时把两层实参拼起来继续归约）；
  应用脊椎先拼平（`(g a) b` 按 `g [a, b]` 归约）。模板只收无 binder 形状
  （`if` / `case` / `let` / `λ` 一类实参留在普通调用路径上，按盲调用计）；回调实参里出现
  本组名字的定义不算转发器（否则改写会在自己的定义体上反复展开）。**边界**：经 class 方法
  投影（ctx 字典变量）的转发不做归约——分析层没有实例类型信息，认不出「字典之后的实参」，
  这类形状仍按未识别调用计（跨实例字典派发）。
  实例方法体同样参与检查：方法按短名在整个包内归为一组（覆盖 class dispatch 的任意
  实例选择，派生实例也在内），同名方法的自递归 / 互递归都会被看到。
  **重建构造子不算下降**：实参 `Ctor x0..xn` 只有在某个 `xk`
  是形参对应字段的**真**子项时才严格下降；各字段都原样拼回（`xk` 就是该字段）只算相等。
  fuel 判据要么全组都带 `if fuel <= 0` 守卫，要么每个环都穿过一个守卫节点（不含守卫的
  子图无环）——无限下降必然反复经过守卫节点，而守卫节点在 `fuel <= 0` 时直接返回。
  `fuel` 形参按**守卫变量**定位（不必是第 0 个形参）；组内每个调用点都要能被识别成
  「传 `fuel`」或「传 `fuel - k`」（k > 0），识别不出的调用点按**弱边**计入调用图——
  不能把它丢掉，否则「弱环」会在图上消失、判据退化成误判可终止。
  结构判据同样不能丢边：实参拿不到尺寸关系时按「实参真实依赖的形参位」落**弱边**
  （`f x y = f x (y - 1)` 只得到 1→1，不会凭空造出 0→1 / 1→0 的环）；callee 经函数参数
  转发（`apply f x`）或遍历预算耗尽时，按 caller 全形参位 × callee arity 落全弱边，
  并在诊断里点名「未识别调用」。`let g = f` 这类指向组内函数的直别名在站点收集前替换成
  `f`（同名 binder 会屏蔽解析），因此别名调用按直接调用参与判据。这些边只可能阻止
  终止性证明，不会伪造严格下降。
  分析因未识别调用、正性事实不动点 / 弱环可达性步数上限、size-change 图数 / 轮数上限
  而**放弃**时报 `TC_TerminationBudgetExhausted`（明确不是证明不终止）；其余真正证不出
  的形状——无守卫的 `n - 1`、没有严格上界的升序 `i + 1` 与无下降的互递归——
  报 `TC_CannotProveTermination`；失败时 `fields.call` 逐条给出被测的形参位置与该实参拿
  不到关系的原因（缺非负证明 / 升序计数器 / 无尺寸来源 / 关系落在别的形参 / 无关系）。
- **没有包级豁免**：依赖模块、入口模块与编译器包共用同一套终止性 / 覆盖率判据，不按
  包名跳过检查。
- **零参顶层定义求值一次**：生成 `let v_x = body`；递归组里的零参非构造子 RHS 报
  `CG_RecursiveValueDefinition`。
- **`main`**：`check` 不要求 `main`，`compile` / `pack` 要求；`main` 可为
  `Int` / `Nat` / `String` / `Bool` 或 `Eff [] a`（`Eff` 是 `Base.Effect.Core` 的动作类型）。
  核心求值路径（`vuna test` 纯测试 / REPL）是纯核心求值，只展示 `Int` / `Nat` /
  `String` / `Bool`，任何 `main : Eff [] a` 一律明确报错。
- 洞 `_` / 命名洞 `?name` 未解时报 `TC_UnsolvedHole`（带位置与目标类型，命名洞带洞名）；
  `vuna-dev goal` 与 LSP hover 用**容错**目标查询（`goalsOfProgramTolerant` / `dtGoalsSourceTolerant`），
  所以未解的洞也能列出目标与上下文（[tooling.md](tooling.md)）。

### 实现侧护栏（fuel / measure 站点）

终止性判据之外，前端与加载器的状态机（词法、语法、TOML / JSON、目录遍历）用输入规模
线性放大的显式 fuel 或可证明的结构递归；精化 / 降级的入口同理：预算按
`AstQuery.exprWeight`（节点数）派生，递归位置仍按 `fuel - 1` 递减，所以合法的大表达式
（长算子链、长 `let` 链）不会因嵌套深度报 `IC_FuelExhausted`。下表是各站点的真实上界。
编译器、前端与加载器的站点耗尽守卫时报明确的 internal 错误；工具链站点（Fmt / Files /
Index / Repl / Lsp）按不可达规模设置上界，正常输入不触发。深层 / 长输入夹具锁定合法规模
不会耗尽守卫。

| 站点 | measure / 上界 |
| --- | --- |
| `Base.Data.String.split` | `2*len(text)+len(sep)+2`；每步消费 1 字符或跳过 ≤`len(sep)` 字符 |
| `Frontend.Lexer` | `4*len(source)+64`；每个递归调用消费 ≥1 字符，trivia / token 不重叠 |
| `Frontend.Parser` | `128*剩余 token 数+1024`；每个循环至少消费 1 token（offside 状态机保留守卫） |
| `Frontend.Toml` | 逐字符状态机 `2*len+16`；逐行主循环 `4*lines+16` |
| `Loader.Resolve` | 显式 fuel 而非结构递归：每个子项重新播种 `1073741824`（1G），每步递减（守卫 Int 判据） |
| `Frontend.Packages.Pkg` | `pkgFuelBound = 1048576`：每条依赖边 / 展开一个包目录消费 ≥1 步，`memStackDir` 防环 |
| `Elab.Term` 入口（`checkE` / `inferE` / `checkType` / `checkTypeInfer` / `checkByInfer`） | `256 + 8*exprWeight`；嵌套深度 ≤ 节点数，应用脊椎每层经若干层包装器合计约 5 步 |
| `Elab.Records`（record / record pattern 降级） | `512 + 8*exprWeight`、`64 + 8*patWeight`；每个节点至少 1 步 |
| `Elab.Termination.Visit`（`walk` 的三种模式） | `32 + 8*exprWeight`；每个被访问节点至少消耗 1 步。三套分析共用一份 `Expr` 构造子遍历（含 `EInterp`），只由 `WalkMode` 决定叶子 / 调用点与尺寸策略；binder 名收集统一走 `AstWalk.patBinders` |
| `Elab.Meta.zonkTerm` / `Core.Eval.substSolvedMetasAtTbl` | `128 + 4*termSize`（上限 1e6）：预算按项规模派生，深项不再静默停在原项上 |
| `Core.Eval.normalize`（interp 深度正规化） | `interpFuelBound = 262144`：`main` 的递归深度由数据决定，不复用精化预算 `defaultFuel`（512，100 层递归就要 ~600 步）；条件卡住时只正规化条件、保持 `VIf` 卡住（与 `normalizeCaseFuel` 对中性 scrutinee 同口径），不展开两个分支 |
| `Core.Eval.natValueMaybe`（interp 的 `Nat` 值） | 直接构造 `VNat`；字面量不物化构造子链，没有构造子规模上限 |
| `Core.Conv`（`convFuel`） | 基值 `convFuelBase = 4096`；`fuel` 同时是该互递归组唯一的 SCT 递减测度，所以结构比较每层扣 1（≈1000 层嵌套），元变量求解另按解链扣减 |
| `Vuna.Json` | `8*len+64`；互递归组返回剩余输入，SCT 不可见，用同参数位 `fuel - 1` |
| `Vuna.Fmt.Expr` | 固定预算 `formatFuelBound = 1073741824`（1G）；块级布局同时沿 AST 与缩进 / 模式前进 |
| `Vuna.Toolkit.SourceScan` / `Index.Scan` | 目录树每下钻一层递减（起点 `1048576`）；上界 = 目录深度，符号链接环被截断 |
| `Vuna.Repl` / `Vuna.Lsp` | 交互 / 服务主循环保留 `1073741824`（1G）：非全函数，只防不可达死循环 |

## 与其它页的分工

- 表面语法（形式、降级、工具约定、未支持清单）：[frontend-syntax.md](frontend-syntax.md)
- 模块系统、`let` / `where` 语义、命名空间：[language.md](language.md)
- 记录、class / 实例 / `deriving`、`do` / Monad：[records-classes.md](records-classes.md)
- Core 表示、NbE、合一、精化器、擦除 codegen 不变量：[core.md](core.md)
- 原语身份、Int / String 语义、宿主层：[primitives.md](primitives.md)
- 未关闭的债务：[债务清单](https://github.com/vuna-lang/vuna/issues?q=label%3Adebt)

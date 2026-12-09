# 类型、量词与线性

本页写类型规则与用量纪律：宇宙与 kind、索引归纳族、依赖模式匹配、相等与证据、擦除，
以及 QTT 四值 quantity、线性数据类型、一次性闭包和线性值的显式释放。模块系统与
绑定块见 [language.md](language.md)；记录 / class 见 [records.md](records.md)；
运算符特化与实例落点见 [operators.md](operators.md)；原语身份见 [primitives.md](primitives.md)。

## 一套检查器

vuna 只有一套类型检查器：依赖类型（DT）的双向精化 + NbE 定义性相等。没有可切换的检查器，
也没有「DT 子集」开关；所有命令（`check` / `compile` / `build` / LSP / 测试夹具）都走它。

## 宇宙与 kind

- **严格分层、非累积**：`Type i : Type (i+1)`；Pi formation 取 `max(i, j)`；`Type i` 与
  `Type j`（`i ≠ j`）**不相等**；没有一般 subtyping / cumulativity（唯一的隐式提升是
  Nat → Int），`Type : Type` 被拒绝。唯一的层级流动是显式写更小的宇宙：`Type 0` 可以赋给
  `Type 1` 的签名（因为 `Type 0` 的类型就是 `Type 1`），反过来不行。
- **data kind**：`data F : <kind>` 的 kind 必须是「Pi 链 → `Type l`」，`l ≥ 0`；族层级就是
  末尾的 `l`（`data Vec : Nat -> Type -> Type` 的族层级是 0）；kind 里每个 binder 的域必须
  是类型。不以宇宙收尾的 kind 报 `TC_DataKindArrows`。
- **构造子字段层级**：构造子类型 `... -> F r1..rk` 的前 `arity` 个 binder 是族参数 / 索引
  （不受层级限制），其余是字段；每个字段 binder 的域 sort 必须 `≤` 族层级，违反报
  `TC_CtorError`。检查在表面类型表达式上逐段做（带 binder 进入 `Ctx`）。
- **构造子字段严格正性**：字段域里本族不得作为 **Pi 定义域的头**出现（任何深度）：
  `MkD : (D -> Void) -> D` 会给出 `D -> Void`，`get (MkD get)` 因此有类型 `Void`，违反报
  `TC_CtorNotStrictlyPositive`。正位置递归照常放行——直接递归（`Node : Tree -> Tree -> Tree`）、
  族作容器实参（`MkRose : List Rose -> Rose`）、自身应用（`Cont` 的 `(v -> Cont v)`）与互
  递归都在合法面内。边界：族作 **Pi 定义域里其它族的实参**（如 `(List D -> Void)`）不拒绝
  ——base 效应机把续延编码成 `(v -> Control v)`，按教科书极性翻转会连带拒绝 `Control` /
  `Frame` / `Ctx` 整族。
- **没有宇宙多态**：族参数按 `Type 0` 落地，索引可以用更大层级的类型。层级显示区分 0 层与
  更高层：`Type 0` 打印成 `Type`，`Type n`（n > 0）打印成 `Type n`
  （`Core/Eval.showValueAt`），所以非累积的类型不匹配文案是 `expected Type, got Type 1`。
  显示是诊断约定，不改变相等判定。
- 实现：`Elab/Meta.kindWellFormed`（kind 形状 / 层级）、`Elab/Data.elabCtor` +
  `checkCtorFieldSorts`（字段层级与严格正性）。

## Nat → Int 隐式提升

- `Nat` 是 `Int` 的数值子集；精化器只在**检查点**（函数实参、返回、构造子字段、`if` 分支
  汇合、`==` / 比较、算术特化）把 `Nat` 项包装成 `natToInt` 当 `Int` 用。运行时 `natToInt`
  恒等，类型规则仍是定义性相等（`Nat` 与 `Int` 不相等，包装后的项才是 `Int`）。
- 反向没有隐式：`Int → Nat` 必须显式 `Base.Data.Nat.fromIntClamp`（负数 clamp 0）或
  `fromIntMaybe`。`Vec 3 Nat` 与 `Vec 3 Int` 仍不相等。

## data 与索引归纳族

- 声明形式是 `data F : <kind> where` 加缩进的构造子表。kind 的**箭头个数 = 族的参数 /
  索引个数（arity）**，域依次对应族应用的位置；`data Vec : Nat -> Type -> Type` 就是
  `Vec n a`。族参数不写圆括号，构造子用**完整 telescope** 重新绑定：前 `arity` 个 binder
  对应族参数 / 索引，其余是字段，结果索引写在类型里。
- **族的参数顺序约定：值类型放最后**（`Vec n a` / `Eff r a` / `Error e a` /
  `Base.Effect.State.State n s`）：前面位置是参数 / 索引 / 上下文。硬理由是 class 高阶实例
  只按**最后一个类型参数**匹配——`Functor f` / `Monad m` 要求 `f : Type -> Type`，所以
  `instance Functor (Vec n)` 只有在 `data Vec : Nat -> Type -> Type` 时成立。
- 构造子应用要写全**显式**族参数 / 索引（`Cons Zero Int 1 (Nil Int)`）；隐式索引
  （`{n : Nat}`）由调用点或期望类型反推。推断仍是一阶的：没有期望类型、又需要解出带局部
  变量的解时可能报 `TC_UnsolvedMetavar`。
- **期望结果类型定向求解**：check 模式下应用会先用期望结果类型收敛残余元变量
  （`inferEFuelHint` / `tryUseHint`），再检查实参；因此 `fromMaybe 0 (o : Maybe Nat)` 里
  `fromMaybe` 的 `a` 先解成 `Nat`，`0` 再按 Nat 展开。没有期望类型的推断位置字面量仍默认
  `Int`。
- **类型表达式里的字面量**：`Loader.Resolve` 只放行 `Int` 与 `String` 字面量，其余报
  `invalid type expression`。字面量按值参与索引相等（`Core/Eval.valueEqFuel` 的 `VStr`
  分支与 `Core/Conv` 的字符串比较）。
- **元变量求解**：局部变量 spine 优先走 Miller pattern（提取成 λ 抽象）；Miller pattern
  之外保留「头一致就提取」近似（`Core/Conv.solveMetaHoLegacyFuel`），能提取就提取，提取
  不到才报 `TC_CannotSolveHigherOrder`。
- 族的类型级应用（`Vec n a`）保持中性（`TGlobal` / `NGlobal` spine），只在 unification 时
  按定义性相等比较，不做类型级求值。
- 没有内置的归纳相等族 `Eq`（DT 用来做证明的 `data Eq`）；`Core` 的 `Eq` 是 class。
  `Nat` / `Vec` / `Fin` 也是普通族（`Base.Data.Nat` / `Base.Data.Vec` / `Base.Data.Fin`，
  用户也可以自己声明）。
- 索引 binder 的擦除：隐式索引恒擦除（无运行时字段）；显式索引未标注时是 `RigOmega`，保留
  运行时字段（`Vec n a` 的 `(n : Nat)` 可被读回）；要擦除显式索引就写 `(0 n : Nat)`，代价
  是分支体读不到它。擦除只按 binder 的 quantity 判定，不做整程序使用分析。
- 实现：`Elab/Data`、`Elab/Types`；unification 见 [../compiler/elaboration.md](../compiler/elaboration.md)。

## 依赖模式匹配与 case

- `case e of` 的 scrutinee 必须是归纳族应用；分支绑定构造子的**全部显式 telescope
  binder**（族参数、索引与字段各占一个位置），隐式 binder 不消费子模式。
- **索引精化**：每个分支把构造子结果索引与 scrutinee 索引做 unification，得到该分支的索引
  等式（`level ↦ value` 精化），分支体的期望类型随之精化。打在裸形参或包装族上时还会把
  scrutinee 的值与构造子结果值再合一（scrutinee 反射）。
- **省略与写出共用同一判据**（`Elab.Case.BranchVerdict`）：构造子结果索引与 scrutinee 索引
  一阶合一失败 ⇒ 不可达（`TC_ImpossibleBranchIndex`）；分支上下文含空归纳族（如
  `Fin Zero`）⇒ 不可达（`TC_ImpossibleBranchEmptyCtx`）；不可达分支**省略合法、写出报错**；
  可达分支必须写出，写出即接受。索引含中性项时无法证明空族，判据保守判「可能非空」。
- `case` 的**唯一规范形**：先做家族无关的源级校验（兜底位置、重复构造子、重复字面量），
  需要嵌套模式 / 同构造子多分支时经模式矩阵降级（每构造子一个分支 + 变量子模式），再按
  scrutinee 家族降低（`Bool` → `if`，`Int` / `String` 字面量 → `if` 链，Nat 字面量先按
  `Zero` / `Succ` 视图走归纳族矩阵，归纳族 → `TCase`）。多 clause 函数与源级 `case` 共用
  这套模式矩阵。
- **`Int` / `String` 字面量 case 必须有变量 / 通配兜底**
  （`TC_IntStringCaseNeedsFallback`）；Nat 字面量模式是构造子模式的一部分，不要求兜底。
  `Bool` 的 `case` 只认 `True` / `False` / 变量 / 通配（`TC_BoolCaseRestriction`）。
- **覆盖 / 可达性只有一个结论类型**（`Elab.Coverage.CoverVerdict`：`CoverProved` /
  `CoverMissing` / `CoverUnknown`）。`CoverUnknown`（索引族 / 未知族 / 重载构造子 / 燃料
  耗尽）表示**无法证明**，不等于「已覆盖」：需要「缺分支」结论的路径只消费前两者，需要
  「多写了分支」结论的路径遇到它只能不报。家族归属也只有一处（`Coverage.ctorFamily`）。
- **诊断**：`TC_RedundantCtorBranch` / `TC_RedundantLiteralBranch` /
  `TC_BranchAfterCatchAll` / `TC_CatchAllNotLast` / `TC_NotExhaustive`。多 clause 函数的
  子句有用性（`Coverage.clauseCover`）在**根列**（第一个显式参数）消费
  `Elab.Case.firstColumnCover` 给出的「全部构造子 + 其中可达的名字」，因此索引族上
  `f Nil = …; f v = …`（`v : Vec a Zero`）会报 `TC_ClauseUnreachable`，而 `Vec a n`（中性
  索引）上的同一式子句照常接受。索引族里不可构造的构造子不算「缺分支」。
- `Bool` / `Int` / `String` / Nat 字面量的降低是**特化路径**，覆盖结论与通用判据同源
  （`Coverage.specializationCover`），没有第二套「按已覆盖放行」。
- 语法与 as-pattern 的适用范围见 [language.md](language.md)；实现见 `Elab/Coverage`、
  `Elab/Case`、`Elab/Match`。

## 相等与比较

- **`==` / `/=` 是证据驱动的**，只有两条路径：`Int` / `String` 的内建特化（`bi_eq_int` /
  `bi_eq_str` / `bi_*_int` / `bi_*_str` / `bi_*_bool`），或 `Eq` 证据（手写实例、
  `deriving (Eq)` 生成的实例、约束实例）。具体类型没有实例、函数类型相等、`Eq` 类不在作用域，
  都在 `check` 期报错（`TC_NoInstanceFound` / `TC_EqRequiresEvidence`）。**没有泛型结构比较
  兜底**，核心求值与编译产物也没有第二套相等算法。
- **运算符是方法名**：`==` / `/=` / `<` / `<=` / `>` / `>=` 是 `Core` 的 `Eq` / `Ord`
  class 的方法名本身；Elab 的特化按「`Eq` / `Ord` 方法投影的饱和应用」判定
  （`Elab.Dict.isEqMethod` / `isCmpMethod`），不按运算符名。详见 [operators.md](operators.md)。
- **`<` / `<=` / `>` / `>=`**：`Int` 内建特化；`String` / `Bool` 保留泛型运行时；其它类型
  必须有 `Ord` 证据。
- 相等发生在**刚性类型变量**上时，搜不到实例会提升成隐式字典参数（延迟到调用点），实例
  （含 `deriving` 生成的）仍优先。
- **延迟字典目标的诊断**：类参数已解出但实例搜索失败的延迟目标在收尾时报
  `TC_NoInstanceFound`（带字典目标）；实例搜索若因递归深度预算（`instDepthBound`）耗尽而
  失败，报 `TC_InstanceSearchExhausted`——「预算用完」不被降级成「缺实例」。类参数仍含未解
  元变量、或类参数是刚性类型变量时保持 `unsolved metavariable`。
- **延迟字典目标的 ctx 化重解**：`resolveRowGoalsCtx` 在定义体收尾的 ctx 里先解行成员目标，
  再对类参数已解、不触发刚性快路径的字典目标做实例搜索（`tryMatchInst` 按 ctx 深度 quote）；
  行元变量解出后 `Monad (Eff r)` 等参数化实例的字典因此能静态求出，不会被
  `liftFreeDictGoals` 提升成单态字典参数。类参数里**嵌套**的未解 meta 也按未解处理。
- **type-as-value**：不引入 type codes。Type 级等式走**擦除的 `Eq` 证据 + `cast` 组合子**；
  把类型放到**运行时位置**仍被擦除检查拒（`CG_TypeUsedAtRuntime` /
  `CG_TypeLevelBindingRuntime` / `CG_TypeLevelNameRuntime`）。显式 `Type` binder 按擦除规则
  处理，因此「类型当显式实参」（`Refl2 Int`）可行，但它不是 type-as-value。

## 证明与索引

- **隐式值参数 `{x : a}`**：域是类型 / 索引 / 证明域时可用；隐式 binder 默认擦除（`Rig0`），
  值只参与类型 / 索引 / 证明，子句体不能按名字引用。例外：隐式 `String` 实例名（effect
  wrapper 的 `{n : String}`）是运行时值，rig 为 `RigOmega`，子句体可按名字引用；
  `Member n e r =>` 签名糖会生成隐式证明 binder（`Rig0`）并把 `n` / `r` 量化为
  `String` / `Row`（见 [effects.md](effects.md)）。其它值类型隐式仍拒绝。
- **构造子的 η**：构造子的未饱和引用 / 应用按 η 展开参与 `conv`，因此 `cong ... Succ ...`、
  裸构造子当值传递后再应用都可用。
- **Tarski 式存在式**：依赖索引取值用运行时类型码 `Ty` + 指标族 `Tm : Ty -> Type` +
  存在式 `Some` 表达，让 `Ctx n -> Fin n -> Some` 这类 lookup 写成普通函数（构造存在式的值
  时给出类型码与指标）。泛型 Σ 的值级构造（字段类型依赖运行时值）没有实现。
- **空族判定**：索引含中性项时无法证明族为空，判据保守判「可能非空」；隐式模式 `{p}` 与
  `auto` / 隐式等式搜索没有实现。

## 擦除与运行时表示

- **唯一判据**：`Elab.Meta.rigOfQty` 按 binder 的 quantity 算出 `Rig`（隐式 / 类型层域 ⇒
  `Rig0`；显式 `(0 x)` ⇒ `Rig0`；显式 `(1 x)` ⇒ `Rig1`；显式未标注 ⇒ `RigOmega`；线性域
  自动 `Rig1`），`Core.rigIsErased` 是唯一读取点。
- `Rig0` binder 不进运行时表示（不生成参数、不算字段、case binder 也不进）；`Rig1` /
  `RigOmega` 都保留，区别在用量纪律。**不做整程序使用分析**：要擦除的值写 `(0 x)`，要擦除
  的索引写隐式 binder 或 `(0 n)`。`TPi` 类型层项不参与用量。
- **例外**：编译器为 class 约束生成的隐式**字典** binder 是 `RigOmega`（字典是运行时值，
  `f : Eq a => τ` 与推断提升的 `{d : Dict_Eq a}` 同形），不适用「隐式 ⇒ `Rig0`」。
- **用量检查**在 `Elab/Usage`：精化后、`DtProgram` 组装前对运行时定义体做一次结构遍历；rig
  只由精化决定，codegen 不再推导。
- **类型族**（结果以 `Type` 收尾的 Pi 链，如 `sel : Nat -> Type`）整体擦除，不生成运行时
  定义；在运行时定义里把擦除参数当值用报错。
- **擦除依赖类型的运行时表示**：类型族应用出现在**运行时位置**时（典型是续延的参数类型
  `resIdx i o -> ans`），OCaml 侧无法命名该类型，按「不透明擦除值」处理：data 构造子字段
  渲染成 `Obj.t`，构造子实参插 `Obj.magic`，binder 的每个使用点插隐藏 cast `prim_erase`
  （求值期恒等消去）。判据与 codegen 同源（`valueOpaqueScoped`），详见 [effects.md](effects.md)。
- **零成本表示**：`newtype` 在 OCaml 侧没有包装变体，而是字段类型的类型别名
  （`type t_UserId = int`）。判据只看构造子形状（`ctorKeepFlags`）；构造应用变成恒等，构造子
  `case` 变成 `let` 绑定；不改变类型检查、`deriving` 或语义。普通 `data` / `record` 恒装箱。
  用户视角与例子见 [records.md](records.md)。
- `axiom name : Ty` 是无运行时定义的擦除 / 类型层声明；运行时（非擦除位置）使用报
  `CG_AxiomAtRuntime`。
- 擦除相关实现与 codegen 不变量见 [../compiler/elaboration.md](../compiler/elaboration.md)。

## 定义与终止性

- 顶层定义必须有类型签名（缺签名报 `[TC_ExpectedSignature]`）；签名里的自由小写名量化为
  隐式类型参数（量化 banned 集按模块作用域计算）。签名可带 class 约束 `C a =>`：`a` 照常
  量化，约束另外生成隐式字典参数（`{_ctx0 : Dict_C a}`，插在类型参数之后、显式参数之前）；
  只出现在约束里的变量也参与量化。定义子句参数少于签名时，body 的类型须与剩余 Pi **η 收缩**
  相容（不合成额外 λ）；多于签名报 `TC_DefMoreParams`。
- 局部绑定（`where` / `let` / do-let）的签名行同样量化自由小写名（外层作用域里的名字不
  量化），并支持 `C a =>`：约束生成**局部**隐式字典 binder
  （`{_dctx<level> : Dict_C a}`，`RigOmega` 运行时保留），不会被 `liftFreeDictGoals` 提升成
  外层定义的隐式参数。非 `Type` 的索引变量要显式写 binder。
- class 方法签名也支持 `C a =>`：自由小写名按类参数之外量化，约束生成隐式字典 Pi。方法约束
  只承认先前声明的 class；`Member` 只在顶层签名支持。
- **终止性**：递归（含互递归组内调用）必须在某个固定测度位置上递减。测度可以是形参的真
  子项（含嵌套构造子模式、`case` 分支、`let` / `do` 绑定的别名与解构、`f v` 形式的单 clause
  投影 / accessor、非 `newtype` 的字段投影 `r.f`——`case r.f of` 的模式同样继承该路径；
  `newtype` 的构造 / 模式是恒等，不计下降），或**带守卫的 Int**：`n - k`（k > 0）且能证明
  `n > 0`——证据来自 `if n <= 0`（或 `n < 1`）的 else 区、`if n > 0` / `n >= 1` 的 then 区，
  或 SCC 入口假设；阈值不限于 0/1。`&&` 的真分支合并两侧事实、`||` 的假分支合并两侧事实；
  其余组合只保留两侧共有的结论。`n /= 0` 只给非零、不给非负，不能单独作证据。
- **有界升序计数器**：单函数自递归里，counter 形参在每次自调用都写成 `counter + 1`，上界
  形参原样传回，且调用点处于 `counter < 上界` 的严格上界分支。测度 `上界 - counter` 每次
  递归严格下降。只认严格上界与步长 1：Int 是 63-bit 且 `+` 回绕，非严格上界 `i <= n` 在
  `i = n = maxInt` 时会把 `i + 1` 回绕成负数；步长大于 1 也可能越过 maxInt。界参数必须原样
  传回。
- 检查按调用图 + SCC 进行，每个 SCC 的每个环都要有严格下降边；单测度位置覆盖不全时由
  size-change termination 接管。递减要求覆盖所有调用形态：HOF 递归、`where` 绑定体里调外层
  函数、`Cons x (f x)` 这类藏在实参里的递归同样检查。HOF 只按 base 的规范模块名识别
  （`Base.Data.List.{map,filter,concatMap,mapMaybe,foldl,foldr}`、
  `Base.Data.Result.traverse`、`Check.traverse`）：回调参数按容器的真子项计，折叠只有元素
  参数是子项、累加器不带尺寸。只把形参当函数调用的转发器（`apply k x = k x`）按定义性归约
  成直接调用后再分析。
- **重建构造子不算下降**：实参 `Ctor x0..xn` 只有在某个 `xk` 是形参对应字段的**真**子项时
  才严格下降。fuel 判据要么全组都带 `if fuel <= 0` 守卫，要么每个环都穿过一个守卫节点。
- 识别不出的调用点按**弱边**计入调用图——不能把它丢掉，否则「弱环」会在图上消失、判据退化
  成误判可终止。结构判据同样不能丢边：实参拿不到尺寸关系时按「实参真实依赖的形参位」落
  弱边。这些边只可能阻止终止性证明，不会伪造严格下降。分析因未识别调用、正性事实不动点 /
  弱环可达性步数上限、size-change 图数 / 轮数上限而**放弃**时报
  `TC_TerminationBudgetExhausted`（明确不是证明不终止）；其余真正证不出的形状——无守卫的
  `n - 1`、没有严格上界的升序 `i + 1` 与无下降的互递归——报 `TC_CannotProveTermination`，
  失败时 `fields.call` 逐条给出被测的形参位置与原因。
- 实例方法体同样参与检查：方法按短名在整个包内归为一组（覆盖 class dispatch 的任意实例
  选择，派生实例也在内）。
- **没有包级豁免**：依赖模块、入口模块与编译器包共用同一套终止性 / 覆盖率判据，不按包名
  跳过检查。
- **零参顶层定义求值一次**：生成 `let v_x = body`；递归组里的零参非构造子 RHS 报
  `CG_RecursiveValueDefinition`。
- **`main`**：`check` 不要求 `main`，`compile` / `pack` 要求；`main` 可为 `Int` / `Nat` /
  `String` / `Bool` / `Float` 或 `Eff [] a`（`Eff` 是 `Core` 的动作类型）。核心求值路径是纯
  核心求值，只展示内建值，任何 `main : Eff [] a` 一律明确报错。
- 洞 `_` / 命名洞 `?name` 未解时报 `TC_UnsolvedHole`；LSP hover 用**容错**目标查询
  （`goalsOfProgramTolerant` / `dtGoalsSourceTolerant`），未解的洞也能列出目标与上下文。

## QTT：quantity 与线性

`Rig` 四值（0 / 1 / ≤1 / ω）由 binder 的 quantity 在精化期决定，同时是擦除表示与用量检查的
依据；`≤1` 是仿射档（至多一次，0 次或 1 次都合法）。实现入口：`Core/Term.vuna`
（Rig 代数）、`Elab/Meta.vuna`（binder quantity → Rig）、`Elab/Usage.vuna`（用量检查）、
`Elab/Driver.vuna`（在 `DtProgram` 组装前调用）。

### 语法

```vuna
f : (0 n : Nat) -> (1 x : Int) -> Int
f n x = x

g : (? x : Int) -> Bool -> Int
g x b = if b then x else 0     -- 至多一次：一条路径消费、另一条丢弃

linear record Slot a where
  slotData : Array a

linear data Token : Type where
  MkToken : (1 h : Int) -> Token
```

- `(0 x : A)`：运行时零次使用，binder 整体擦除。
- `(1 x : A)`：运行时恰好一次。
- `(? x : A)`：运行时至多一次（仿射）；0 次或 1 次都合法，多分支合计不超过一次。
  与命名洞 `?name` 不冲突：binder 位置由 `binderHead` 先匹配（`?` 后紧跟名字且以 `:` 收尾）。
- `(x : A)`：ω，运行时任意次（含 0 次），但**类型线性时自动取 1**。
- 隐式 binder `{x : A}` 与类型层域（`Type` / 高阶 kind）恒为 0；写 `{1 ...}` 报错。例外：
  隐式 String 实例名（`{n : String}`）按 `RigOmega` 保留；`Member n e r =>` 生成 `Rig0`
  证明 binder。
- `linear data` / `linear record` / `linear newtype` 把族标记为线性；该族的值只能被 quantity
  1 的 binder 绑定（`0` / `?` / `ω` 都不行：`?` 允许不消费，线性令牌会泄漏）。

### Rig 代数

`Rig = Rig0 | Rig1 | RigAtMost1 | RigOmega`，四值格（`≤1` 在偏序里介于 0 / 1 与 ω 之间）：

| 运算 | 规则 |
| --- | --- |
| `rigAdd`（同一变量多次出现 / 顺序组合） | `0+x=x`；其余非 0 组合 ⇒ `ω`（`1+1`、`1+≤1`、`≤1+≤1` 都算两次以上） |
| `rigScale`（按 binder quantity 放大一段用量） | `0·x=0`；`1·x=x`；`≤1·0=0`；`≤1·1=≤1`；`≤1·≤1=≤1`；`≤1·ω=ω`；`ω·0=0`；`ω·非0=ω` |
| `rigJoin`（分支合并） | `0∨0=0`；`1∨1=1`；`0∨1=≤1`；`ω∨x=ω`；其余含 `≤1` 的组合 ⇒ `≤1` |
| 适配检查 `rigFits` | declared 0 ⇒ 实测 0；declared 1 ⇒ 实测 1；declared ≤1 ⇒ 实测 0 / 1 / ≤1；ω ⇒ 任意 |

`Core/Term.vuna` 是唯一实现；其它模块不自己写格运算分支。违规诊断：声明 1 而实测 `≤1`
报 `TC_LinearPartialUse`（只在部分路径消费），声明 `≤1` 而实测 `ω` 报 `TC_AffineOverused`。

### binder quantity 判定

`Elab/Meta` 集中实现：`rigOfQty` 是「源码 quantity → `Rig`」的唯一映射；`binderRig` 是未带
标注时的默认入口（隐式 / 类型层域 ⇒ 0，显式未标注 ⇒ ω）；线性类型域另有
`rigForLinearDomain`（强制 1）、`rigOfLinearValue`（值类型线性 ⇒ 1）与 `implicitBinderRig`
（隐式 `String` 实例名 ⇒ ω）。所有 binder 构造点（`inferPi`、`checkLam`、`checkBinders`、
`inferArgsGo`、`TCon` 构造、case 分支、记录投影、eta、`let`）都走同一入口：

1. 隐式或类型层域 ⇒ 0；显式非 0 标注报 `TC_MultiplicityImplicit` /
   `TC_MultiplicityTypeDomain`。
2. 域是线性类型 ⇒ 1；显式 0 / `?` / ω 报 `TC_LinearTypeNeedsOne`。
3. 其它 ⇒ 标注 0 / 1 / `?`；未标注 ω。
4. `let` binder：值类型线性 ⇒ 1，否则 ω。

线性值传给非 1 形参报 `TC_LinearValueNeedsLinearBinder`；顶层定义本身是线性类型报
`TC_LinearTopLevel`（全局值可被任意复制）。

### 用量检查

精化完成后、组装 `DtProgram` 之前，对每个**运行时** `DtDef` 的 body 做一次结构遍历（类型层
定义跳过）：

- 变量出现 1 次；`TPi` / 类型位置不产生运行时用量；`TApp` / `TCon` 的实参用量按该实参的
  Rig `rigScale`；case 的 scrutinee 一次，分支外层用量 `rigJoin`，分支 binder 各自精确检查。
- λ 不额外放大外层用量（闭包复制由 let / application 的实参 scaling 负责）；但捕获线性值的
  λ 有额外逃逸规则（见下）。
- `TInt/TStr/TBool/TGlobal/TType/TMeta` 为 0；`TMeta` 在运行时位置不应残留。

错误：`TC_LinearUnused`（1 未用）、`TC_LinearOverused`（1 用多于一次）、
`TC_ErasedBinderUsed`（0 在运行时使用）。

### 线性数据类型

- `linear data` / `linear record` 的族名进入 `DtData.dtDataLinear`；`isLinearType` 查头，
  只看族头；不通过类型实参传播（避免把 `Eff [] (Ref r a)` 误判为线性）。
- 线性性按类型结构传播：非线性类型构造子带线性实参时，该类型整体是线性的（`List Token` /
  `Eff r Token`），但**类型形成本身被拒绝**：`TC_LinearInNonLinearType`。线性值只能放进
  `linear data` / `LinFun` 或专用的线性记录。
- 非线性族的 rig-1 字段被拒绝（`TC_LinearFieldNeedsLinearFamily`）：族值可复制，字段的一次性
  承诺不可靠。线性族（`Region` / `Snapshot` 等）不受影响。
- 线性值的 case：`_` 丢弃因分支 binder 用量为 0 报 `TC_LinearUnused`；变量模式正常绑定。
- 线性箭头 binder `(1 x : A) -> B` 是既有语法：`x` 在体内恰好用一次。它**不是**「函数值
  本身线性」的箭头类型；要让一个闭包只能被消费一次，用内建的 `LinFun`。
- **没有**依赖 multiplicity / multiplicity 多态；签名里写不出 multiplicity 变量
  （`(p : Qty) -> …` 不可写）。
- 线性值可以出现在 `Eff r a` 的返回值里，行不影响线性性；但**不能**放进 handler 状态、
  cleanup 闭包或 `Eff` 的捕获环境（ω 位置），这些位置会被用量检查拒绝。因此「作用域自动
  drop」在 Eff 路径上的形态是 cleanup 栈持有隐藏句柄（非线性的 `@vuna@MBuffer`），而不是把
  线性令牌交给 cleanup 闭包。
- 实例体里不要构造线性值：类型类实例方法的形参默认 ω，线性值传不进去。

### 一次性闭包（`LinFun`）

捕获线性值（线性数据类型）的 λ 是一个「线性闭包」：闭包被复制就等于复制它捕获的线性值。
编译器内建的 `LinFun a b` 是**一次性闭包类型**，也是唯一的合法出口：

- λ 在期望类型为 `LinFun a b` 时允许捕获外层线性值；运行时 `LinFun` 是裸函数，没有数据包装，
  应用一次即消费闭包；
- λ 在期望普通函数类型 `a -> b` 时，如果捕获外层线性值，仍走位置白名单（只允许立即按 rig-1
  消费的形态，其余报 `TC_LinearCaptureEscapes`）；普通 Pi 位置不能直接写成 `LinFun`，需要
  类型定向的调用方显式声明；
- `LinFun` 可以嵌套（`LinFun a (LinFun b c)`）、可以从函数返回、可以作为线性数据的 rig-1
  字段，只要值本身被恰好消费一次；
- 参数 multiplicity 与闭包值线性是两件事：`LinFun` 的参数按普通函数规则，所以
  `\_ => ...` 仍然合法。

需要静态 resume-once 的 handler 用 `Base.Effect.Core.handleCoreLin`：它的 `opH` 接收
`(1 k : LinFun i b)`，重复应用会被用量检查拒绝。`handleCoreLin` 只是 `handleCoreId` 的
薄别名，运行时只有一条路径。通用 `handleCore` 的续延仍是普通函数（可丢弃；多射由运行时
拒绝），因为 `Monad.bind` 的函数参数不是线性箭头。

**边界：线性续延进不了 `do` 块。** `Eff` 的 thunk 字段是 ω 位置
（`MkEff : (EffUnit -> a) -> Eff r a`，构造子只在 `core` 内可见），所以
`do` 脱糖出的 `>>=` 续延（`a -> m b`）一旦捕获 `(1 k)` 就报 `TC_LinearCaptureEscapes`
（同 `dt_err/161`）；`MkEff` 也不导出，base 无法自己写一个线性 bind。`k` 目前只能在
`opH` 体里直接消费（`k x` 或 `discardLinFun k`）。要让 `do` 块持有它，需要一个**线性
动作类型**（thunk 字段是 `LinFun`、值本身线性）与配套 runner，见 gh#747。

```vuna
mk : (1 t : Token) -> LinFun Int Int
mk t = \x => useToken t + x   -- 捕获 t；期望 LinFun → 允许
```

curried 多参数可以直接用嵌套 `LinFun`（`LinFun a (LinFun b c)`）。case 分支体是 λ 且结果
类型未定时，精化器会合成 ω 的 Pi 元变量；这种推断位置里的捕获仍按普通函数类型拒绝。

## 线性值的释放与非 GC 堆

- **运行时不做所有权检查**：线性是静态纪律；擦除只按 `rigIsErased`（0 擦除，1/ω 保留）。
  运行时没有引用计数，也没有析构器。
- 当前 base 里的线性值有 `Base.Container.Region`（作用域字节缓冲）和它配套的
  `Snapshot`，以及各 `Mut*` 模块的 `Scoped*` 句柄（`ScopedRead` 是线性读结果）。编译器
  内建的 `LinFun a b` 是一次性闭包类型，但它是函数值，不是待释放资源。`MutRef` /
  `MutArray` / `MutBuffer` 等非 `Scoped` 的句柄是 ω 值，靠 `MutOp` 行标记 + `with*` 关闭，
  不是所有权。见 [effects.md](effects.md)。
- **drop 是显式函数**：`Region.release : (1 r : Region) -> Unit` 消费令牌、丢弃内容（不付
  `finish` 的拷贝）。drop 不能做成类型类（实例方法的形参默认 ω，线性值传不进去；擦除后也
  没有运行时字典可选析构），释放函数按具体资源类型定义。
- 释放的语义统一为：**内容不再可读，资源可以在这一点回收**；不承诺立即把页还给 OS
  （allocator 可以缓存）。
- **逃逸在类型层被封印**：`withRegion : {a : Type} -> ({s : Type} -> (1 r : Region s) -> a) -> a`
  的 body 对类型级参数 `s` 隐式全称量化，elaborator 把隐式 lambda binder 当刚性类型变量
  检查，因此返回类型 `a` 不能提到 `s`：令牌既不能直接返回，也不能经 helper / 线性包装返回
  （`TC_TypeMismatch`）。这是 ST 风格的生成性参数，用现有的依赖 Pi + 隐式 binder 实现，
  不需要新的类型系统原语；`s` 运行时 0 擦除。回归锁 `compiler/typed/Typed/RegionSeal.vuna`。
  `Mut*` 的 `Scoped*` 变体与 `Scope.withScope` 用同一机制封印生命周期（回归锁
  `compiler/typed/Typed/ScopedHandles.vuna`）：`Scoped*` 句柄是线性值，所以闭包捕获也会被
  `TC_LinearCaptureEscapes` 拒绝，逃逸有两个出口都被堵住。`Region` 是纯线性缓冲，
  `Scoped*` 是纯线性容器句柄；两者都不与 `Eff` 的捕获环境组合。
- **非 GC 堆按后端**：`Region` 的 payload 在三端都**不被 GC 扫描**。OCaml 是 `bytes`
  （no-pointer block，major heap）；WASM 是 WasmGC `array i8`（无引用，不被 tracing 扫描）；
  Native 是 `mmap` 的匿名页（不在 GC 段内），句柄是 3 字 GC 块（leaf，不扫描 payload 指针、
  不写屏障），增长时 mmap 新块 + 复制 + munmap 旧块，`finish` 复制出串后立即 `munmap`，
  `release` 直接 `munmap`。确定性只体现在**释放点**：OCaml / WASM 的 payload 仍由 GC 回收，
  回收时机不确定。
- 除释放点之外还有一层确定性退出机制：Eff 的 `bracket` / `bracketExn` 把 release 注册到
  handler 的 cleanup 栈，**use 里任意效应 abort 都会执行 release**。它作用于效应动作，不
  作用于纯值。
- **线性值不产生环**：线性值必须恰好消费一次，用线性类型构造环要么在某处复制（被线性规则
  拒绝），要么要求无限次消费（不可能）。可成环的是 ω 值句柄（`MutRef` 之间互指），它们仍归
  GC；region payload 只含字节、无指针，也没有环。

## 相关阅读

- 模块系统、绑定块与命名：[language.md](language.md)
- 记录、class 与 `do`：[records.md](records.md)
- 运算符特化与实例落点：[operators.md](operators.md)
- 效应行、handler 与 `MutOp`：[effects.md](effects.md)
- 容器与 `Region` API：[data.md](data.md)
- 精化器与 Core 实现：[../compiler/elaboration.md](../compiler/elaboration.md)
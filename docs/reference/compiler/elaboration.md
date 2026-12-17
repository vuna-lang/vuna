# 精化：Core 类型论、NbE 与双向检查

本页覆盖 Core 的表示、按值求值（NbE）与定义性相等、元变量求解、双向精化规则、擦除判据、
case 可达性，以及代码生成侧的决策护栏。**用户可见的类型规则**见
[../language/types.md](../language/types.md)（quantity / 线性同页）；编译链分层
与输出模型见 [pipeline.md](pipeline.md)；擦除后的 IR 见 [ir.md](ir.md)。

## 1. Core 表示

`Vunac.Core.Term` 是表示层的唯一真源：

```vuna
data Term where
  TVar    : String -> Int -> Span -> Term  -- 名字（显示用）+ de Bruijn index + 使用点 span
  TMeta   : Int -> Term
  TGlobal : String -> Term
  TType   : Level -> Term
  TPi     : String -> Bool -> Rig -> Term -> Term -> Term
  TLam    : String -> Rig -> Maybe (Pair (Maybe Term) (Maybe Term)) -> Span -> Term -> Term
  -- binder 名 / multiplicity / 类型槽（binder 类型 + 结果类型，均可缺）/ binder 名 span
  TApp    : Term -> Term -> Rig -> Term
  TCon    : String -> List (Pair Term Rig) -> Term   -- 构造子应用（实参自携 Rig）
  TCase   : Term -> List CaseAlt -> Term
  TInt / TStr / TBool / TIf
```

- `CaseAlt` 是「构造子名 + 绑定子（`Binder`：名字 / `Rig` / 名 span）+ 体」；`VCaseAlt`
  把体换成闭包并把 binder 压成（名字 / `Rig`）。binder span 只服务诊断，编码与哈希里丢弃。
- `TLam` 的类型槽是 `Pair binderTy resultTy`：binder 类型写在外层上下文里（不引用该
  binder 自己），结果类型写在 binder 作用域里；两项都可缺，`Nothing` 表示未记录。
  精化 λ 检查时填入，`shift` / `substVarAt` / `zonkTerm` 按各自的 cutoff 搬移；它只是
  派生信息，规范编码、iface 哈希、缓存载荷都不含它，求值与转换（`quote`）忽略它。
- 值：`VType` / `VPi` / `VLam`（闭包）/ `VNeutral` / `VMeta` / `VCon` / `VCase` /
  `VApp`（卡住的应用，禁止静默丢实参）/ 字面量 / `VIf`；neutral 头是
  `NVar name level spine` 或 `NGlobal name spine`。
- `Rig` 是四值格子（`Rig0` / `Rig1` / `RigAtMost1`（仿射 `?`）/ `RigOmega`），四个值都由
  精化器产生（显式未标注 binder 默认 ω）；组合走 `Core.Term` 的 `rigAdd` / `rigScale` / `rigJoin`（唯一实现，
  规则见 [../language/types.md](../language/types.md)）。**读取判据只有 `rigIsErased`**，默认构造入口是
  `Core.Term.rigOfBinder`，带源码 quantity 的路径走 `Elab.Meta.rigOfQty`；另有
  `Elab.Meta.{binderRig,rigForLinearDomain,rigOfLinearValue,implicitBinderRig}` 四个同族入口，
  `Core` 之外不得模式匹配 `Rig`。
- `Level` 不透明：内部是 `Level Int`（字段 `levelToInt`），外部只能经 `levelZero` / `levelSucc` /
  `levelMax` / `levelToInt` / `levelEq` / `levelLt` 访问，不得自行做 Int 算术。
- `Sols` 携带解表（list 权威 + 哈希索引）与元变量创建深度索引。`Ec.deftbl`
  的语义是「名字 → **定义体**」：签名项绝不能进 deftbl，否则 `force` 会把 primitive 类型
  归约成 `Type`（接口摘要路径上的假歧义，见 [cache.md](cache.md)）。

## 2. NbE

- `eval : List Value -> Term -> Value`：环境闭包求值。函数与实参都先 `eval` 成值再
  `applyClosure`（闭包环境里放的是**已求值的值**，不是 thunk）；全局保持 opaque neutral。
  真正按需发生的只有 `force` 对全局定义的 delta 展开（下一条）与 `if` 分支 thunk；
  其余没有 call-by-name 意义上的惰性。
- `TIf` 先求条件到 WHNF；两支以闭包 thunk 保存在 `VIf` 里，只有条件落到 `Bool`
  后才求选中支。条件卡住时保持 stuck `VIf`，不擅自选支；`normalize` / `quote` 只在
  选中形态下钻选中支，代码生成编译两支、运行期只执行选中支。
- `force`：展开已解元变量，并按需 **delta 展开**有定义的全局；步数上限
  `defaultFuel = 512`，到限返回 stuck（不 panic）。`primReduce` 在 force 内做内建归约
  （`IntrinsicOp` 分派）。delta 每次重新求值定义体，没有求值缓存（按定义记忆化的前置
  安全检查比命中收益更贵，见 [../tooling/performance.md](../tooling/performance.md)）。delta 只认 deftbl 里的
  定义体（签名表 `ecGlobalsTbl` 不参与展开）。
- `quote` / `normalize`：值 → 项；深度正规化（构造子字段与卡住应用的实参也继续归约）
  用于显示与终止性检查。
- 浮点值 `VFloat` 的载荷是宿主 `Float`（IEEE-754 double）：算术与比较直接作用在 double
  上，与编译产物逐位一致；`quote` / 展示才落成 `string_of_float` 的 12 位规范文本
  （`showFloatOf`，与产物的 `floatRender` 同格式），文本不回灌进值。字面量文本在 `eval`
  入口解析一次（`[-]digits[.digits][e±NN]`、`nan`、`inf`）。
- `Nat` 的闭合值是 `VNat n`（项层 `TNat n`），`Zero` / `Succ` 是它的构造子视图
  （`Core.NatView.natView`）。字面量不物化构造子链；开放链（`Succ n`、中性脊）仍按
  构造子 / 脊形态求值与判等。
- 类型级 `Vec n a` 是 `VNeutral (NGlobal "Vec" ...)`，因此两个族应用相等当且仅当参数
  定义性相等或可被元变量统一——这就是索引 unification 的用武之地。

## 3. 定义性相等与元变量求解

`Core.Conv.conv` 做 beta + delta + eta 的结构比较：

- 先走 `fastSame` 原子快速路径（同一类型常量、字面量、同层变量等，不做 delta）；
  `fastSameSols` 另外展开实参顶层的已解元变量后比较同一中性头 / 同一卡住应用——
  否则递归定义在卡住 case 上会被反复 delta 展开（每层引入新 binder，不终止）；
- `VPi` / `VLam` 做 eta（fresh var）；neutral 逐 spine 比较；`VCon` / `VCase` 逐
  构造子 / 分支比较（**行是例外**）；卡住的 `VCase` 与 `VCon` 不相等；
- **行按集合比较**（`convRowsFuel`）：先把行 force 成「条目 + 尾」（`Core.Eval.rowShapeOf`），
  条目用 `conv` 配对、共享条目先合一，剩余条目由尾行吸收——闭 + 闭要求无剩余，开 + 闭把闭侧
  剩余解给行变量，两侧都开时一侧剩余接到另一侧尾上；两侧都开且都有剩余时，两条尾都是
  未解元变量就造 fresh 共享尾（最一般解），否则按不匹配处理。书写顺序相同且等长的行先走
  按位快路径，命中时不做去重 / 集合匹配。
  行是无序集合：`[A, B] ≡ [B, A]`，重复条目在集合匹配路径折叠；
- 卡住 case 的分支体比较（`convBranchFuel`）把路径上正在比较的卡住值对记下来：同一对
  （头部标识 + 实参；`NVar` 按 `level - depth` 归一，binder 名不参与）再次出现时按余归纳
  判等，同级其余分支照常比较——两个不同递归族在同一中性 scrutinee 上逐层推进出新的卡住
  应用时，不这样判停就会一路烧光 fuel 报 `IC_FuelExhausted`，而差别其实落在另一支上。
  解表规模变了就不认命中（仍走展开路径，保守失败，不静默判等）；
- 失败返回 `type mismatch: expected X, got Y`（带位置的版本 `mismatchAt`）。

元变量求解（`solveMeta`）：

1. **空 spine**：解 = rhs；就地检查 rhs 的自由变量都早于元变量创建深度（不会逃逸作用域）。
2. **Miller pattern**：spine 全是互不相同的局部中性变量 ⇒ 解 = `λx1..xn. body`，spine
   变量抽象成对应 λ 绑定，其余自由变量必须早于创建深度。
3. **非 pattern 形状的兜底**：先走「头一致」提取（`solveMetaHoLegacyFuel`，有 fuel 上限）
   ——rhs 是 `VMeta`，或 `NVar` / `NGlobal` 中性头且实参数不少于 spine 时，先解元变量 /
   把多出的实参拆给头部求解，再比较剩余 spine；这是保守近似，不是合一理论的一部分。
   提取不到才报 `TC_CannotSolveHigherOrder`。

元变量创建深度随 `Sols` 携带（`solsDepth`），求解点就地检查；已解元变量进项只有两个入口：
精化期 `Elab.Meta.zonkTerm`（深度感知）与序列化 / 摘要 `Core.Eval.substSolvedMetasAtTbl`
（按出现点深度 quote；`quote 0` 会把 binder 下的解拍成负 / 错位索引）。
`occurs check` 失败报 `TC_CannotSolveOccurs`。

## 4. 精化规则（双向检查）

| 表面形式                               | 规则                                                                               |
| -------------------------------------- | ---------------------------------------------------------------------------------- |
| `EVar x`                               | 局部：`TVar`（类型取上下文）；全局：`TGlobal`（取签名）；找不到报 `TC_UnknownName` |
| `_`                                    | check：新建元变量；infer：报 `TC_HoleNoExpectedType`                               |
| 字面量                                 | `Int` / `String` / `Bool`                                                          |
| `\x => e`                              | 只支持 check：逐层消费显式 Pi；遇隐式 Pi 自动绑定；`Rig` 由 `binderRig` 决定       |
| `f a b`                                | 推断 `f`，每个显式实参前插入隐式元变量，实参按域 check                             |
| `if c then t else e`                   | `c` check `Bool`，分支 check 期望类型                                              |
| `A -> B` / `(x:A) -> B` / `{x:A} -> B` | Pi formation：域 / 余域必须是类型；返回 `Type (max i j)`                           |
| `Type` / `Type n`                      | `TType 0` / `TType n`，类型是 `Type (n+1)`                                         |
| `C a b`（构造子）                      | 按构造子 telescope 插入隐式族参数 / 索引，显式实参按字段域 check，生成 `TCon`      |
| `case e of alt...`                     | 见 `Elab.Case`：scrutinee 必须是归纳族应用，分支按索引 unification 精化            |

精化顺序：按源顺序精化全部签名（每个签名只对 `prelude` + 之前的签名可见；前向引用的
类型别名不可用）→ 按源顺序检查定义体（已检查的定义体进入 delta 表）→ 检查未解元变量。
记录 / `deriving` 在精化前降级（`Elab.Records` / `Elab.Derive`），多 clause 与嵌套模式
经 `Elab.Match` 的模式矩阵降级。

## 5. 擦除

- **唯一判据链**：quantity → `Rig`（`rigOfQty`）→ `Core.rigIsErased`（读取）。隐式 / 类型层
  binder 恒 `Rig0`；显式 `(0 x : A)` 是 0、`(1 x : A)` 是 1、未标注显式 binder 是 ω；
  线性类型域强制 1。擦除仍只看 `Rig0`（0 与 1 都产生运行时字段，1 额外受恰好一次检查）；
  `Elab.Usage` 在精化后做整程序用量检查，不改变擦除判据。
- 精化器产出的项，其 lambda 链元数必须与该类型的 Pi 链逐 binder 对齐，`Rig0` 位置两侧
  都跳过；class 投影 / 方法调用共用同一份 rigs（`methodArgRigsOf` / `methodArgLams`）。
- 擦除检查在 `check` 与 `compile` 都跑：运行时位置引用被擦除绑定 / 类型级定义 / `TPi`
  报错。类型族（结果以 `Type` 收尾的 Pi 链）整体擦除；`axiom` 强制进类型级分区，运行时
  使用报 `CG_AxiomAtRuntime`。
- **上下文环境的两个视角**：`Ctx` 的求值环境在绑定点增量维护（level 是绝对编号，加
  binder 不改变已有 level）。唯一入口是 `ctxEnv : CtxEnvView -> Ctx -> List Value`：
  `CtxEnvDeclared` 是**未代入**索引精化的声明侧环境，`CtxEnvRefined` 是取用侧（类型求值
  享受分支等式）。不透明判定（`isOpaqueRuntimeTyIn` / 分支 binder / 字段）必须用前者：
  把精化塞进声明侧会让 `res x` 在具体索引下归约成 `Int`，擦除决定与生成的表示错配
  （回归夹具 `packages/compiler/vunac-elab/tests/cases/dt/family/74_ctor_check_index/74_ctor_check_index.vuna`）。
- **表现层 cast**：`prim_erase` 是隐藏 intrinsic，`IntrinsicOp.OpIdentity`
  让求值期把它归约为唯一实参；`Core.Eval.applyValueFuel` 另外在**函数位置**直接消去，
  避免 `(prim_erase h) k` 累积成多实参中性项。因此 cast 对定义性相等 / 正规化 / 核心求值
  完全透明，不改变 0/1/ω 判据（应用记 `Rig1`，不放大线性用量）。Elab 插 `prim_erase`
  与 Lowering 插 `IrCast` 的条件是同一个谓词 `needsRuntimeCastFlag`（擦除位置恒 False，
  运行时位置按不透明表示判定）。

## 6. case 规范形与可达性

源级 `case` 只有一条精化路径：

1. **源级校验**：兜底位置、重复构造子、重复字面量（`Elab.Case`）；
2. 需要嵌套模式或同构造子多分支时，经**模式矩阵**降级（`Elab.Match.multiToCaseExpr`）：
   每构造子一个分支 + 变量子模式，这是唯一规范形；降级按**行优先级**剪枝（某行的剩余
   模式全不可辩时它覆盖之后所有行、后面的行不可达，首行全通配时直接取它的体），
   否则「多列规则 + 兜底」会按每列展开成指数体积；
3. 按 scrutinee 家族降低：`Bool` → `if`；`Int` / `String` 字面量 → `if` 链（必须有
   兜底）；归纳族 → `TCase`。

分支可达性只有一个判据 `BranchVerdict`（`Elab.Case`）：索引一阶合一失败
（`BranchImpossibleIndex`）或分支上下文含空归纳族（`BranchImpossibleEmptyCtx`）⇒
不可达。省略与写出共用同一判据：省略合法、写出报错；可达分支必须写出。索引含中性项时
保守判「可能非空」。空族判定的唯一实现是 `isEmptyFamilyValue` → `allCtorsUnsatisfiable`；
可达性只对**没写出来**的构造子计算（写出的分支直接跳过，避免性能爆炸）。

## 7. 代码生成侧决策护栏

决策在 `Lowering`（产出 `Ir`），渲染在 `Vuna.Target.Native.*` / `Vuna.Target.Wasm.*`（只消费 `Ir`）：

- **构造子字段形状单一真源**：`Elab.Representation.ctorKeepFlags` 从构造子 telescope 的 rig
  算出 keep flags；Lowering 用它把实参归一成运行时实参表、决定 case binder 形状，后端只
  渲染。
- **不透明字段单一真源**：`ctorOpaqueFlagsOf` 与 keep flags 逐位对齐，由「运行时类型是否
  不可命名」判据算出；Lowering 据此产出 `IrTyOpaque`（表示未定的值）与 `IrCast`
  （构造子实参的表现层转换）、以及 arity / used-levels 的跳过规则。精化器侧的 binder
  cast 必须用同一判据（`Elab.Meta.valueOpaqueScoped`），两侧不一致会让后端拿到错配的
  字段表示。
- **de Bruijn 作用域护栏**：`Core.varIndexM` 对越界 level 返回 `Nothing`，`quote` 落成
  `-1` 哨兵（不静默指向 0），`Core.Conv.termScopedTo` 拒绝负索引；
  `Lowering.Program.checkProgramOf` → `Erase.checkAllDefScopes` 对运行时会生成的定义体做作用域
  校验，越界报内部错误。`IrVar` 携带 binder 身份（不是裸下标），所以「渲染出未绑定名字」
  在 IR 层不可表达。
- **名字 / 入口 / 分组 / 边界护栏**：`checkUniqueDefNames`（单元内源码名去重）、
  `checkResolvedModules`（模块前缀与非匿名入口）、Kosaraju SCC（`assembleGroupNames` +
  `irGroupIsRec`，零参顶层定义是 CAF）与 `checks.ir-boundary` 的归属都在
  [ir.md](ir.md)「三条硬边界」「分析与分组」；包间方向由 `[dependencies]` 声明、loader 强制。

## 8. 实现入口

| 层   | 入口                                                                                                                                                                                                                     |
| ---- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Core | `Core.Eval.eval` / `force` / `normalize` / `quote`；`Core.Conv.conv` / `solveMeta`                                                                                                                                       |
| Elab | `Elab.Driver.elabProgramFull` / `goalsOfProgram`；`Elab.Term.inferE` / `checkE`；`Elab.Case` / `Elab.Match` / `Elab.Data` / `Elab.Class` / `Elab.Termination`                                                            |
| IR   | `Lowering.Program.lowerTerm` / `lowerUnitOf` / `lowerProgramOf`；`Ir.Model`（数据）/ `Ir.Analysis`（SCC）/ `Ir.Validate`（校验）                                                                                         |
| 后端 | `Lowering.Program.checkProgramOf`（程序级检查）/ `checkProgramCodegenOf`（check 路径）；`Lowering.Program.lowerUnitCheckedFrom`（模块级 lowering）；`Lowering.Checks.*`；`Driver.Target.compileBackend`（native / wasm） |

## 相关阅读

- 编译链分层与各层入口：[pipeline.md](pipeline.md)
- 擦除后的 IR 与运行时契约：[ir.md](ir.md)
- 用户可见的类型 / 效应 / quantity 规则：[../language/types.md](../language/types.md) /
  [../language/effects.md](../language/effects.md)
- 测试标签与夹具组织：[../tooling/testing.md](../tooling/testing.md)

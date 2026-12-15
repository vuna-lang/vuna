# 效应：Eff 动作、handler 与宿主层

本页写 vuna 唯一的动作类型 `Eff r a`、行与标签、`perform` / `handle` 的降级、运行时续延、
效应标签库、可变数据与宿主失败收口。纯效应 monad（`Base.Effect.Pure.*`）见
[stdlib.md](stdlib.md)；宿主原语的逐条签名与核心求值边界见 [primitives.md](primitives.md)；
线性续延的类型规则见 [types.md](types.md)。箭头行 + `effect` 声明 + 实例 tag 的替代方向是
已决取舍 [`DEC-koka-effects`](../../decisions.md)，尚未实现；本页只描述当前成立的语义，落地时随之重写。

## 动作类型与入口

| 项 | 值 |
| --- | --- |
| 用户面动作类型 | `Eff : Row -> Type -> Type`（`Core` 的 data；行是 Type-1 擦除索引） |
| 表示 | 运行时就是 thunk：`MkEff : (EffUnit -> a) -> Eff r a` 不分配包装（native / wasm 的构造子与 `case` 按恒等展开）；`MkEff` 不导出 |
| main 入口 | `main : Eff r a`（内建宿主标签由 entry 预装 handler）；入口生成 `runMain` 调用（内建 handler 已折叠进行） |
| 执行 | `runPure : Eff [] a -> a`（纯动作，行必须 Nil）；不导出的 `runMain` 执行折叠后带 `HostOp` 的动作。两者运行时都是 `runThunk` 应用 dummy 令牌 |
| 行 | `Row` / `(::)` / `Nil` + `Member`；条目身份是条目类型（`EffLabel f` 只是 kind-lift）；行是集合，`rowAppend` 是并集、`rowRem` 是集合差（`HostOp` 不归约），运行时按 key 路由（每族一个实例） |

- **`main : Eff [] a` 的行检查在类型期**：entry 处仍有未处理行报 `TC_UnhandledEffects`；核心
  求值路径遇到动作入口报 `[CG_InterpCannotExecuteEffects]`（纯核心求值器只跑纯 main）。
- **`Eff []` 表示纯**：求值不观察也不改变外部世界（发散与不变式破坏不计）。宿主交互只能出现
  在 `HostOp` 行里（`HostOp` 在 `Core`，关闭器在 `Base.Effect.Host`），宿主原语的类型固定为
  `Eff [HostOp] a`，`rowRem` 不对 `HostOp` 归约；确定性的内部可变状态经 `MutOp` 标记行表达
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
- **行是无序集合**：`[A, B]` 与 `[B, A]` 定义性相等；重复条目等价于一个
  （`rowAppend` 是集合并、`rowRem` 删除所有相等条目）。行字面量里写重复条目不是新能力：
  没有实例名，派发只按 key；需要多份独立状态 / 多套 handler 时用不同的参数化族或
  类型级 tag，不用 String。
- **每族一个实例**：同一参数化的 op 族在行里只算一个条目；派发只按 key（sender 与
  handler 约定的路由名）。
- **能力标记**：`MutOp : Type`（本地可变）以裸条目 `MutOp :: r` 出现；`HostOp : Type -> Type`
  （宿主行）以 `EffLabel HostOp` 出现。二者都没有操作与 handler，不是用户可解释的效应族。
- **op 族以结果类型收尾**：`<Op> : params… -> Type -> Type`，`perform o` 的结果类型就是
  op 的索引。scope 族的 `Try` 字段是 `Scoped a`（标签是普通 `EffLabel ExnOp`）。
- **列表字面量通用展开**：parser 把 `[]` / `[e1, e2]` 解析成保留名
  `@vuna@list@nil` / `@vuna@list@cons`，精化器按**期望族**的短名 `Nil` / `(::)` 展开。在
  **期望 kind 为 `Row`** 的位置 `[Fetch]` 展开为 `EffLabel Fetch :: Nil`，`[]` 展开为
  `Core.Row.Nil`；已写 `EffLabel f` 的条目原样使用，其它裸标签包成 `EffLabel`。模式同样按
  scrutinee 族逐层展开。
- **行字面量只写效应族**：`@` 在表达式位置没有实例名含义（只剩 pattern as-pattern）；行里只有效应族本身。

### 行的定义性相等

行不走通用的构造子逐位比较（`Conv.convRowsFuel`）：先把行 force 成
「条目 + 尾」（`Core/Eval.rowShapeOf`，条目保持书写顺序），再按集合匹配。

| 两侧尾部 | 规则 |
| --- | --- |
| 闭 + 闭 | 共享条目逐条合一；两边都不能有剩余 |
| 开 + 闭 | 开侧不能有剩余；闭侧剩余整体解给行变量 |
| 开 + 开，一侧无剩余 | 另一侧剩余接到自己的尾上再合一（集合语义） |
| 开 + 开，两边都有剩余 | 两条尾都是未解元变量：造一个 fresh 共享尾（各自吸收对方剩余 + `fresh`）；任一侧是刚性行时不匹配（不替刚性行发明条目） |

- 条目用 `conv` 判等（参数化标签按定义性相等匹配），共享条目先合一；行变量求解沿用
  `solveMeta` 的 occurs 与作用域检查。
- **fresh 共享尾**：`Sols.solsNext` 分配编号并登记创建深度；`ecPutSolsOf` 把编号与深度
  段表随解表一起回写，后续 `newMeta` 不会撞号。刚性行尾不参与这条规则。
- **快路径**：书写顺序相同、长度相同的行按位逐条合一，命中时不做去重与集合匹配。
- **去重只在集合匹配路径做**：条目含未解 meta 时不参与去重（标签未定时不合并）。
- 行仍是擦除索引；删除 / 拼接的归约在 `Core/Eval`（`rowRemReduce` / `appendReduce`），
  只决定类型层结果，不产生运行时值。

### `Member` 与 `HasEff` 签名糖

- `Member : Type -> Row -> Type 1` 是归纳族，只有 `Here` / `There`；索引是**行条目**
  （`EffLabel f`，或 `MutOp` 这类裸标记）。
- op 族的约束用 `HasEff e r =>` 签名糖（内部为 `Member (EffLabel e) r`，生成隐式 `Rig0`
  证明 binder）；`e` 是 `Type -> Type` 的 op 族。能力标记没有对应的糖，写显式
  `{w : Member MutOp r}`。
- 显式 binder 也可以直接写 `{w : Member (EffLabel e) r}`（此时 `r : Row` 需自己声明）。
- 精化器按行结构构造证明（定义级 ctx 收尾），调用点不写名字。
- 隐式证明只从行解：探测计数 + 唯一候选才提交；**拒绝贪婪 Here**（必须全扫描）。
- 行未解时报未解，不发明行结构。

### 成员求解规则

表面糖 `HasEff e r =>` 展开成 `Member (EffLabel e) r`，求解器看到的是
`Member ?label ?r`（`?label` 如 `EffLabel (FooOp ?s)`）：

| 扫描结果 | 结果 |
| --- | --- |
| 行是未解 `VMeta` / 未知形态 | 推迟（`MemberStuck`；不发明行） |
| 0 候选 + 具体 `Nil` | `MemberAbsent`（缺效应诊断） |
| 0 候选 + 刚性开放尾 | `MemberStuck`（推迟） |
| 恰好 1 条匹配 | 在目标条目上提交条目合一，构造 `Here` / `There` |
| ≥2 条匹配 + 标签含未解 meta | 推迟（`MemberStuck`；候选不唯一） |
| ≥2 条匹配 + 标签具体 | 行是集合，重复条目在比较时折叠；证明取最近一处（任一位置都合法） |

每个条目对标签做一次 **`convEc` 探测**（在快照 Ec 上跑、结果丢弃，不提交解表）来计数；
只有唯一候选才真正提交。参数化标签（`EffLabel (FooOp ?s)` vs 行里的
`EffLabel (FooOp Nat)`）靠标签探测匹配。**禁止贪婪 Here**：计数先于证明构造。

**开放行的收束**：`{r : Row}` 这种刚性开放尾行下不可能数完全部标签候选，所以扫描到未知
尾部即收束为「具体前缀的候选 + open 标记」——0 候选 + 具体 `Nil` → 缺效应，0 候选 + 开放尾
→ 推迟；前缀有候选即可构造 `Here` / `There`。

### 行删除

`rowRem : Type -> Row -> Row` 从行里删除所有与该条目相等的出现（集合差；
`rowRem (EffLabel ConsoleOp) r`）。它不是类型族，由编译器按条目类型的值结构相等归约
（`Core/Eval.rowRemReduce`）。归约前对条目做一次 `force`：解表不改写已构造好的 value，
已解 meta 在结果行里仍是 `VMeta` 节点（`handle` 语法依赖这条才让结果行归约掉）。
它是公理 + 归约，不能写成类型族。`HostOp` 是例外：源码层 `rowRem` 不对它归约，关闭宿主行
只有 entry 的 `runMain`。`rowAppend` 的归约是集合并：`rowAppend Nil t = t`、
`rowAppend r Nil = r`、闭侧前缀 ∪ 另一侧（重复条目折叠）。

## `perform` 与 `handle`

| 写法 | 降级目标 |
| --- | --- |
| `perform (Print s)` | `Base.Effect.Core.performCoreLabel "<op族规范名>" (sigFn (\i => ConsoleOp i)) (Print s)`；标签 = `EffLabel (sigOf sig)`，key = op 族规范名，结果类型 = op 的索引 |
| `handle comp { return x -> e1  C p k -> e2 }` | `Base.Effect.Core.handleWithLabel "<op族规范名>" (sigFn (\i => <Op> <族参数洞…> i)) comp (\x => e1) (\i, o, k => case o of { C p => e2 })`；结果行 `rowRem (EffLabel (sigOf sig)) r` |
| `handle`（comp 行多态） | `Base.Effect.Core.handleWithAtLabel "<op族规范名>" sig comp ret opH`；comp 的行首就是被处理的条目，结果行是剩下的 `er` |
| `[ConsoleOp]` | `EffLabel ConsoleOp :: Nil` |
| `[FooOp Nat]` | `EffLabel (FooOp Nat) :: Nil` |

`handle` 块的 clause 形状：

```vuna
handle comp {
  return x -> retFn            -- 可省略；省略时 ret = \x => x
  Ctor pats k -> body          -- \i, o, k => case o of { Ctor pats => body }
}
```

- 合成 λ 的第一个参数是结果索引（隐式擦除），第二个是 op，第三个是续延 `k`：alt 的 pattern
  **只含构造子实参**，不补通配；`k` 的类型是 `resIdx i (Ctor pats)`（归约到该构造子的结果
  索引），依赖匹配下按构造子索引收窄。同一 handle 块的所有 op 子句共用一个续延 binder 名
  （`PS_HandleContinuationNameMismatch`），续延是 ω。
- `handleWithLabel` / `handleWithAtLabel` 的 handler 类型显式写成
  `(i : Type) -> (o : sigOf sig i) -> (resIdx i o -> b) -> b`，这是 `handleCore` 的裸
  `h : Type` 做不到的（否则 clause 里的 `case o of ...` 拿不到族、`k` 拿不到续延域）。
  `sig` 是**擦除量**（类型级函数不能作显式类型实参）；`resIdx` 是索引投影。
- **参数化 op 族**（State / Reader 的 `k = 1`，Console 等 `k = 0`）：标签 =
  `EffLabel (<Op> <params…>)`，降级点按 `k` 给族参数补洞；结果索引由构造子匹配收窄。
- **op 族从 clause 构造子推断**：所有 clause 头构造子必须同族（`TC_HandleClauseFamilyMismatch`），
  族名不需要显式写出；显式参数不是类型的族报 `TC_HandleFamilyUnsupported`。
- **子句必须穷尽**该 op 族（合成 case 走普通覆盖检查，缺一个构造子即 `TC_NotExhaustive`）。
- **行多态 comp**（`handle (pure e) { … }`、内联 do 块）：`handleWithLabel` 的 `r` 仍未解、
  结果行 `rowRem (EffLabel (sigOf sig)) r` 归约不了，check 位置失败后改降级到
  `handleWithAtLabel`：comp 的行被定成 `EffLabel e :: er`（条目在行首）、结果行就是 `er`。
  正常 handler 完全体（comp 是参数或行首已有的具体行）仍走 `handleWithLabel`，支持条目在行中
  任意位置。
- **语法编码**：`perform` / `handle` 不新增 `Expr` 构造子，用保留名标记
  `EVar "@vuna@perform"` / `@vuna@handle@ret` / `@vuna@handle@op` 编码，Elab 按标记降级；
  `exprSpan`、Fmt、Index、LSP 的结构遍历按标记处理。
- **`comp` 的形态**：`comp` 是裸标识符且紧跟 `{` 时按 handle 块解析；其它形态（应用、do 块、
  记录字面量）在源里建议加括号，`fmt` 回渲染时自动补（`renderHandleCompGo`）。`return` 不是
  全局关键字，只在 handle 子句头按标识符识别（位置 / 重复由 `PS_HandleReturnMisplaced` 覆盖）。
- **`performCoreLabel` 的签名形状**：`(key : String) -> (0 sig : EffSig) ->
  {r} -> {w : Member (EffLabel (sigOf sig)) r} -> {i : Type} -> (o : sigOf sig i) -> Eff r i`；
  `handleWithLabel` 的 `{w}` 放在 `comp` 之后、`ret` / `opH` 之前，先由行解出标签参数，避免
  handler 体里的字面量先默认成 `Int`。
- **降级实现约束**：`perform` 的降级锁进 `inferEFuel`，不新增会调用它的顶层函数（给精化器
  的互递归 SCC 加节点会让终止性检查从秒级涨到分钟级）；纯辅助抽成**不递归**的顶层函数是安全
  的。`inferEFuelHint` 有独立 `EApp` 分支，必须先拦标记。
- **base 的 key 配对**：`perform` 与 `handle` 的 key 都是 op 族规范名，二者配对；base 的
  sender / handler 用固定短 key（`"console"` / `"fs"` …）配对，不与语法交叉，所以参数化族的
  语法夹具用 `perform` 写程序。
- **参数化族的字面量边界**：`perform Put 1` 里字面量先按 Numeric 默认成 `Int`，而行的标签是
  `FooOp Nat` 时 `Member` 无法把 `?s` 解成 `Nat`；写 `oneN : Nat` 后
  `perform Put oneN` 正常。

## `effect` 声明

`effect <name>` 在缩进块里逐行声明操作，操作种类词是 `fun`：

```vuna
effect console
  fun print : String -> Nat
  fun eprint : String -> Int
  fun now : Int
```

展开（`Loader.Effects`，在名字解析之前完成）生成一族 `data` 与每个操作的 sender：

| 生成物 | 形态 |
| --- | --- |
| op 族 | `ConsoleOp : Type -> Type`（名字 = 效果名首字母大写 + `Op`） |
| 构造子 | 操作名首字母大写：`Print : String -> ConsoleOp Nat`、`Eprint : String -> ConsoleOp Int`、`Now : ConsoleOp Int` |
| sender | 操作名本身：`print : {r : Row} -> {w : Member (EffLabel ConsoleOp) r} -> String -> Eff r Nat`，体是 `sendCore (EffLabel ConsoleOp) "<ConsoleOp 的规范名>" (Print x0)` |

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

当前表示是**结果索引的效应行**：`Eff r a` 只是擦除后的 thunk；op 族以结果类型为最后索引
（`ConsoleOp : Type -> Type`），`perform o` 的结果 = `o` 的索引；handler 形如
`(i : Type) -> (o : f i) -> (resIdx i o -> b) -> b`。

**为什么需要 `resIdx`**：handler 对每个构造子要拿到不同的续延域（`Print` 是 `Nat`、`EPrint`
是 `Int`）。直接写 `i -> b` 时，生成的 native / wasm 代码会把同一个 `k` 单态化成第一个分支的 `i`（普通变体
没有 GADT 收窄），其它分支的续延域就错了。`resIdx i o`（`resIdx i o = i`）在类型层
可归约到分支索引，但它的类型头是类型族定义 → codegen 按「不可命名的运行时类型」处理。

| 位置 | 表示 | 机制 |
| --- | --- | --- |
| data 构造子字段（声明位置） | 不透明值（后端各自的一个值槽：native 一个机器字、wasm `anyref`） | 字段类型里出现「不可命名的运行时类型」时，整个字段按不透明值处理 |
| 构造子实参 | 恒等转换（`IrCast`） | `Lowering.Program` 在 kept 位置插 `IrCast`；运行时不产生操作 |
| binder 使用（表达式位置） | `prim_erase`（隐藏 intrinsic，恒等） | 精化器在每个使用点包 cast；求值期直接消去 |

**判据（elab 与 codegen 同源，`Elab.Meta.valueOpaqueScoped`）**：运行时类型不可命名 ⇔ 类型头
不可表示：

- 全局类型头既不是数据族、也不是 `Int` / `String` / `Array`（即类型族定义 / axiom / 未知
  全局；`resIdx`、`sigOf` 属于这一类）；
- 或**类型族参数**：kind 的 Pi 链里出现非宇宙域（`m : Type -> Type` 这类普通类型构造子参数
  **不算**，所以字典方法字段 / base 泛型代码不受影响）；
- 数据族的**索引值实参**（`Vec (Succ n) a` 的 `Succ n`）是擦除后的索引，不参与判定；
- 元变量：判据逐节点规范化（只解元变量、不做 delta），**已解**的按解判定；**仍未解**的在
  表达式位置按保守方向算不可表示（多插的 cast 对语义透明），在声明位置按可表示处理
  （那里必须与 codegen 同源，codegen 看不到精化期解表）。

`Elab.Meta.isOpaqueRuntimeTyIn`（表达式位置）与 `isOpaqueRuntimeTyDecl`（声明位置）是两侧的
入口，`Lowering.Context.ctorOpaqueFlagsOf` 与后者同源。class 自动生成的 λ（方法投影）里的
字典字段使用点由 `Elab.Class.projectionDefsOpaque` 按同一判据补 cast。

**注意这不是 QTT 能解决的**：续延是**真的运行时函数**（要被 handler 以真实值调用），
`resIdx i o` 是类型级、按擦除纪律 0 用量、在运行时不可命名；QTT 只把 0/1/ω 用量写精确，
不会让后端写出它的静态类型。表示轴用「不透明值 + 恒等 cast」绕开它。cast 对语义透明：
`prim_erase` 求值期归约为实参本身，对定义性相等 / 正规化 / 核心求值不可见；用量检查里 cast
应用记 `Rig1`，不放大线性值的使用；终止性分析的输入翻译也看穿 cast。判据两侧缺一就会在
`cc` 处错配。

## 运行时核心

**开放行 + 单实例效应族 + 一阶效应**。`Eff` 只是抽象动作；控制由运行时的续延捕获：
native 走堆上 handler 帧（direct lowering），wasm 与 native 的回退路径走
`Base.Effect.Core` 的库机器（`Control` 循环 + 帧链）。

- 隐藏 intrinsic `prim_effectPerformId` / `prim_effectHandleId` / `prim_effectSelf`
  （宿主层原语，常规只由 `Base.Effect.Core` 包装使用）：
  - `perform` → 按单个整数 keyId 找最近的 handler 帧；
  - `handle` → 安装帧（keyId、`ret`、`opH`、`comp`）；opH 执行期间帧带 busy 位；
  - `self` → 在当前帧上重装同一层 handler，运行 `Scoped` 子计算。`Base.Effect.Core.Scoped a`
    是 op 里的一等子计算值（行只在 `scope` 处检查一次，之后擦除），handler 用
    `handleScoped` 运行它（`handleSelf` 是 `handleScoped ∘ scope`）。`ret` 是恒等的 handler
    时用 `handleScopedDirect`：直接执行 thunk，不重装 handler、不应用 `ret`。
- **self-masking（跳过自己）**：handler 的 opH 执行期间，同 keyId 的 send 跳过当前帧、交给
  下一个外层帧（否则 clause 里再发同族操作会重入自己、覆盖 in-flight 的 op）。resume 清掉
  掩码，续延里的 send 仍由本帧处理；非尾 resume 在子句余下部分重新戴上掩码。
  `handleScoped` / `handleSelf` 不读掩码，显式重入当前帧。native direct 运行时用帧上的
  busy 位，库机器用 frame-id mask。
- cleanup 机制：`prim_cleanupPush` / `prim_cleanupPop`（隐藏）登记 / 弹出每纤程 cleanup 栈；
  `Base.Effect.Core.bracket` / `finally` 用它保证非 `Exn` abort 也跑 release。
- 语义是**一次性（one-shot）**：resume 两次被拒绝（运行期报 `continuation already resumed`）；
  多射续延不做。
- 未处理的操作由运行时报告器报 `vuna: runtime error: unhandled effect`（带 effect key /
  name）并 exit 2。
- 核心求值路径是纯求值器，不执行运行时效应；效果程序只能 `check` + `compile` + run。
- `effectId : String -> Int` 是派发 id（FNV-1a 32 位取低 30 位，两个后端的 runtime 与编译器
  折叠同一公式）。

## 效应模块

| 模块 | 标签与操作 | 用户面 sender | 真实 handler |
| --- | --- | --- | --- |
| `Base.Effect.Console` | `ConsoleOp`：`Print String` / `EPrint String` | `consolePrint`（结果 `Nat`）/ `consoleEprint`（`Int`）/ `handleConsole` | `runConsoleHost`（entry）→ `@vuna@prim_eff_print` / `@vuna@prim_eff_eprint`；`runConsoleEff`（worker）。写失败（EPIPE 等）返回 0、不崩进程 |
| `Base.Effect.Fs` | `FsOp`：`ReadFile` / `ReadFileRange` / `WriteFile` / `WriteFileAtomic` / `ReadDir` / `IsDirectory` / `MakeDir` / `RemoveFile` / `FileExists` / `FileMtime` / `FileSize` | `fsReadFile` / `fsReadFileRange` / `fsFileCursor` / `fsWriteFile` / `fsWriteFileAtomic` / `fsReadDir` / `fsIsDirectory` / `fsMakeDir` / `fsRemoveFile` / `fsFileExists` / `fsFileMtime` / `fsFileSize` / `fsRemoveTree` / `fsRename` / `fsSymlink` / `fsMakeDirExclusive`；`handleFs` | `runFsHost`（entry）→ `@vuna@host@try*` + 状态槽；失败抛 `FsErrorOp`，`runFsError` 收成 `Result`；`runFsResult` 收 `Eff [] (Result a)`。`fsFileSize` / `fsFileMtime` 返回 `Maybe`；`WriteFile` 结果是 `Nat` |
| `Base.Effect.Clock` | `ClockOp`：`Now`（微秒）/ `SleepMicros` | `clockNow` / `clockSleepMicros` / `handleClock` | `runClockHost`（entry）→ `effTimeUs` + `@vuna@prim_eff_sleep`；`runClockEff` |
| `Base.Effect.Env` | `EnvOp`：`GetEnv` / `GetCwd` / `ExecPath` / `RealPath` | `envGetEnv` / `envGetEnvNonEmpty` / `envGetCwd` / `envExecPath` / `envRealPath` / `handleEnv` | `runEnvHost`（entry）→ `@vuna@prim_eff_{getenv,getcwd,execPath,realPath}`；`runEnvEff`。wasm 的 `realPath` 恒等 |
| `Base.Effect.Process` | `ProcessOp`：`SelfArgs` / `SelfExit` / `ChildRunIn` / `ChildSpawn` / `ChildWait` / `ChildSpawnPiped` / `ChildSpawnPty` / `ChildWrite` / `ChildRead` / `ChildClose` / `ChildResize` | `selfArgs` / `selfExit` / `childRunIn` / `childSpawn` / `childWait` / `childSpawnPiped` / `childSpawnPty` / `childWrite` / `childRead` / `childClose` / `childResize` / `handleProcess` / `handleProcessHostWith` | `runProcessHost`（entry：`SelfExit` 真实退出）；启动失败抛 `ProcessErrorOp`，`runProcessResult` 收成 `Result`；子进程非零退出码仍是**值**。`ChildRead` 用 `ChildReadResult` 区分数据 / EOF / 超时 |
| `Base.Effect.Stdin` | `StdinOp`：`ReadLine` / `ReadBytes` | `stdinReadLine` / `stdinReadBytes`（`Maybe String`，EOF = `Nothing`）/ `handleStdin` | `runStdinHost` → `@vuna@prim_eff_readLine` / `readBytes`；`runStdinEff` |
| `Base.Effect.Tty` | `TtyOp`：`IsTty`（`Bool`） | `ttyIsTty` / `handleTty` | `runTtyHost` → `@vuna@host@isTty`（wasm 恒 `False`）；`runTtyEff` |
| `Base.Effect.MutOp` | `MutOp : Type`（空 data 标记） | — | 无操作 / 无 handler；`with*` 用 `dropEffHead` 关闭 |
| `Base.Container.Mut*` | 见「可变数据」 | `MutRef` / `MutArray` / `MutVec` / `MutDynArray` / `MutBuffer` | 分配与读写要求 `Member MutOp r`；`with*` / `with*Pure` |
| `Base.Effect.Error` | `ErrorOp` | `throw` / `handleError` / `runError` / `catch` | 一阶 Error + 作用域 `catch` |
| `Base.Effect.ScopedError` | `ExnOp : Type -> Type`，`Try` 携带 `Scoped a` | `tryWith` / `runExn` / `catchExn` / `bracketExn` | scoped handler；`handle` 语法可直接写 Exn（`Try sub k -> k (handleScoped sub)`） |

- **每族一个实例**：console / clock / env / process / fs 的标签都是 op 族应用，行里每族出现
  一次；sender 与 handler 用同一个 key 配对。需要多套同类 handler 时用不同的参数化族（或
  类型级 tag），不能在同一行里放同一族的多个实例。fs 的入口是 `fsReadFile path`，handler 是
  `handleFs`。
- **宿主 handler 的形态**：`runXHost`（entry 预装）接受行首为 `EffLabel XOp` 的
  `Eff (EffLabel XOp :: r) a`，返回 `Eff (rowAppend r [HostOp]) a`（错误收口族把行尾接到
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

- `Base.Effect.Error`：`catch` 在 comp 内安装临时 Error handler；Throw 丢弃一次性续延并返回
  `Result`；fallback 在 handler **之外**执行，因此嵌套 catch 的 fallback 抛错可被外层 catch
  捕获。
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
- **自动行 lift**：`checkByInferFuel` 在 conv 失配时调用独立 `tryEffLift`：期望形如
  `Eff (label :: tail) a`、实际结果行与 `tail` 相等时，合成 `Core.weaken {label}{r}{a}` 应用
  （不 re-check，避免 SCT 互递归）；`weaken` 不在作用域或期望是 `Eff []` 时不触发（后者仍报
  `TC_UnhandledEffects`）。只在 check 方向，不自动重排 / 合并行。
- **长 do 链**：程序级字典目标求解是单趟 worklist（`Dict.resolveDictGoals` 每个目标每趟只
  处理一次），do 块按块共享一个 monad / 字典；行多态 `Eff r` 的 `do` 不受影响。编译器内部用
  限定 `Base.Check.bind`（固定类型的内部选择）。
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

new   : Member MutOp r => a -> Eff r (MutRef a)
read  : Member MutOp r => MutRef a -> Eff r a
write : Member MutOp r => MutRef a -> a -> Eff r Unit
withMutRef     : a -> (MutRef a -> Eff (MutOp :: r) b) -> Eff r b
withMutRefPure : a -> (MutRef a -> Eff (MutOp :: Nil) b) -> b
```

- **身份在值上**：`Mut*` 句柄是普通值（`newtype` 包住隐藏表示，构造 / 投影是定义性恒等；
  `MutVec n a` 用显式 kind 把 `n` 固定在类型层）。句柄可以存进 record、从函数返回、被闭包
  捕获。`Scoped*` 句柄是线性值，只能在线性作用域内消费。
- **`MutOp` 是标记**：空 data，无操作 / 无 handler，与 `HostOp` 同构；`with*` 用
  `dropEffHead` 消掉它（标记消除，不是 handler 解释）。`Eff []` 里因此读不到任何句柄。
- **没有派发**：操作直接走隐藏原语（`@vuna@prim_mref*` / `marr*` / `dyn*` / `mbuf*`），没有
  名字查找、没有精化期句柄合成、没有 `Member (EffLabel …)` 约束（只有裸标记 `Member MutOp r`）。
- **嵌套作用域**：重复的 `MutOp` 条目是同一标记，`Member` 取最近的头部；没有名字需要消歧。
- **逃逸**：`Mut*` 允许（GC 所有权；长生命周期共享状态）。需要类型级生命周期时用
  `Scoped*` 变体 + `Scope`：线性句柄既不能直接返回，也不能被闭包捕获。
- **作用域句柄**：`Scoped*` 与 `Mut*` 同表示，但带类型级作用域参数 `s`，且是**线性值**
  （构造子不导出）：

  ```vuna
  Scoped s a
  Scope.withScope   : ({s : Type} -> Scope s -> b) -> b
  newScoped         : Scope s -> a -> Scoped s a
  withScoped        : a -> ({s : Type} -> (1 h : Scoped s a) -> b) -> b
  readScoped        : (1 h : Scoped s a) -> ScopedRead (Scoped s a) a
  writeScoped       : (1 h : Scoped s a) -> a -> Scoped s a
  releaseScoped     : (1 h : Scoped s a) -> Unit
  ```

  - `withScope` / `withScoped` 的 body 对 `s` 隐式全称量化，返回类型 `b` 不能提到 `s`，
    句柄不能直接返回（`TC_TypeMismatch`）；
  - 句柄是线性值，捕获它的闭包被拒（`TC_LinearCaptureEscapes`），所以也不能通过闭包逃逸；
  - 操作消费句柄并返回新句柄；读 / size 返回 `ScopedRead`（句柄 + 值），解构后继续；
  - 同一个 `Scope s` 可以铸造多个句柄（`newScoped`）；同时持有多个句柄时用 `withScope`
    一次取到，不要再嵌套 `withScoped` 的 body 闭包（内层闭包会捕获外层的线性句柄）。
  - `Scoped*` 是纯 API（`Eff []` 原语）：作用是局部的、不可观察的；需要与其它效应组合时
    用 `Mut*`。

| 类型 | 表示 | 操作 |
| --- | --- | --- |
| `MutRef a` | `@vuna@Cell a`（单槽堆对象） | `new` / `read` / `write` / `modify` |
| `MutArray a` | `@vuna@MArray a`（普通数组） | `new` / `get` / `set` / `size` |
| `MutVec n a` | `newtype`，字段 `@vuna@MArray a`；`Fin n` 下标 | `new` / `get` / `set` / `size` |
| `MutDynArray a` | `@vuna@MDynArray a`（数组 + 已用长度的可变句柄） | `new` / `get` / `set` / `push` / `size` / `clear` |
| `MutBuffer` | `@vuna@MBuffer`（字节块 + `len` / `cap`，追加只改 `len`） | `new` / `append` / `appendChar` / `size` / `clear` / `toString` |

作用域字节缓冲另走线性令牌 `Base.Container.Region`（`linear newtype`，payload 只含字节、
GC 不扫描），API 与逃逸边界见 [data.md](data.md)。

## 宿主失败：typed error

宿主操作会失败，失败分四类，**落点不同**：

| 语义 | 载体 | 例子 |
| --- | --- | --- |
| 正常值 | `a` | 读到的文件内容、子进程退出码 |
| 无值（正常流程的一部分） | `Maybe a` / `Bool` | `fsFileExists`、`envGetEnvNonEmpty`、`fsFileSize` / `fsFileMtime`、stdin 的 EOF |
| 可恢复的失败（控制流） | **行里的 typed error**（`FsErrorOp` / `ProcessErrorOp`） | 文件不存在、权限不足、磁盘满、cwd 不存在 |
| 不变式破坏（bug） | 崩溃（exit 2 + 报告器） | 越界、未处理效应、内部句柄非法 |

机制（三段）：

1. **运行时**：`@vuna@host@try*` 原语不抛宿主异常，而是把失败码写进当前线程 / 纤程的状态槽
   （`@vuna@prim_eff_hostStatus`，0 = 成功），返回默认值。
2. **base handler**：真实 handler 读状态槽，失败时 `fsFail` / `processFail` 往行里抛
   `FsErrorOp` / `ProcessErrorOp`（abort 语义，不恢复续延）。**调用点签名不变**：
   `fsReadFile p : Eff r String` 不需要解包，只有想恢复的地方才在签名里加
   `{w : Member (EffLabel FsErrorOp) r}` 并 `runFsError` / `catch`。
3. **entry 收口**：`Lowering` 在内建 family handler 之后追加 `runFsErrorHost` /
   `runProcessErrorHost`（左折 → 最外层），打印
   `vuna: <family>: <op> <上下文>: <原因>` 并以**退出码 1** 结束（可恢复失败）；exit 2 留给
   不变式破坏与未处理效应。错误载荷带操作名与路径 / 句柄。

**为什么没有源码位置帧**：typed error 在 effect handler 里抛，用户函数编译成 `Eff` 闭包并由
运行时经尾调用重的 bind / joinEff 链执行——`get_callstack` / 异常 backtrace 都只剩运行时与
base 帧（用户 def 的帧不进栈）。收口只给操作上下文；崩溃路径（`dt_report_exn`）仍有源码帧。

「无值」永远进 `Maybe`，不进错误通道；console 的写失败不是宿主错误（返回 0 并停止输出）。

## 边界与非目标

- **多射续延不做**：`perform` / `handle` 只有 one-shot 续延；一次性续延由 `LinFun` 表达
  （`handleCoreLin`，它是 `handleCoreId` 的薄别名，运行时只有一条路径）。通用 handler 的
  续延仍是普通函数。**线性续延只能在 `opH` 体里直接消费**：`Eff` 的 thunk 字段在 ω 位置，
  `do` 块 / 闭包捕获 `(1 k)` 报 `TC_LinearCaptureEscapes`；支持 `do` 需要线性动作类型，
  见 gh#747。
- **完整的 rank-2 高阶效应类型不做**（对子计算的行 / answer 做 rank-2 量化、multi-shot）：
  scope op 用 `Scoped a` 的一等擦除子计算 + `handleScoped`（行在 `scope` 处检查）；
  `handle` 语法支持结果索引族（含 scope 族），但显式参数不是类型的族仍报
  `TC_HandleFamilyUnsupported`。自动 lift 只在 check 方向。
- **类型级能力行不做**（`Eff [caps] r a`）：行只描述、不授权，没有类型级能力检查。
- **宿主层无 manifest 门控**：没有 `[capabilities]` / `[trust]` / `[privileged]` 与宿主模块
  import 门控——`prim_*`（纯原语）任何包都可直调；宿主效应原语是隐藏名，只有第一方包可引用
  （`Frontend.Name.allowsInternalNames`，判据是包归属而不是模块名前缀），**类型固定为
  `Eff [HostOp] a`**，唯一路径是 `Base.Effect.*` 标签 + handler；关闭宿主行只有
  `Base.Effect.Host.runHost` / `hostSync`，`rowRem` 不对 `HostOp` 归约。parser 合成的表面
  标记对任何包放行（源码写不出）。
- **没有 transformer 栈**：错误用 `Base.Effect.Error`（高阶作用域错误用
  `Base.Effect.ScopedError`）；运行时状态用值层 `MutRef` 或显式穿参，环境用显式参数。
  没有 `MonadIO` 式能力类、`Base.StateT` / `ReaderT` / `ErrorT`，也没有 `Base.EffAsync`。
  纯表示版本 `Base.Effect.Pure.State` / `Reader` / `Error` 保留，与运行时 handler 无关。
- **没有 `Base.ST`**：局部可变是 `Mut*` / `Scoped*` 值句柄 + `MutOp` 标记；`Mut*` 可逃逸
  （GC 所有权），`Scoped*` 是纯的线性句柄、由 `Scope` 封印生命周期，但不是行里的 region
  令牌，也不能与其它效应组合。句柄身份在值上。
- **箭头类型没有效应域**：效应只进 `Eff r a`。箭头行 `a ->{r} b` 是已决的替代方向
  （[`DEC-koka-effects`](../../decisions.md)、epic gh#1122），在当前实现里还不存在。
- **没有多线程之外的并行层**：多线程走 `Base.Thread`（OS 线程；wasm 单线程退化），线程体是
  `Eff [] a`、续延不跨线程；宿主效应要在任务体内显式安装真实 handler
  （`runFsError (runFsHost comp)`）。结构化并行入口是 `Base.Thread.Par`。没有取消
  token / 通道 / 动态任务队列 / 异步 I/O。

## 相关阅读

- 类型、QTT 与线性续延：[types.md](types.md)
- 宿主原语签名与核心求值边界：[primitives.md](primitives.md)
- 效应模块清单与门面：[stdlib.md](stdlib.md)
- 容器与 `Region`：[data.md](data.md)
- 效应机器的后端实现：[../compiler/ir.md](../compiler/ir.md)、[../backends/index.md](../backends/index.md)
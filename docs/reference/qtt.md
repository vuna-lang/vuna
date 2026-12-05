# QTT：量词化类型论与线性数据

本文定义 vuna 的 quantity 体系（QTT 核心）与线性数据类型子集。`Rig` 三值
（0 / 1 / ω）由 binder 的 quantity 在精化期决定，同时是擦除表示与用量检查的依据。

实现入口：`Core/Term.vuna`（Rig 代数）、`Elab/Meta.vuna`（binder quantity → Rig 判定）、
`Elab/Usage.vuna`（用量检查）、`Elab/Driver.vuna`（在 `DtProgram` 组装前调用）、
`Lowering/Checks.vuna`（擦除防御）。语法与工具链入口见 `Frontend/{Ast,Lexer,Parser}`。

## 1. 语法

```vuna
-- 显式 quantity 前缀；不写 = ω
f : (0 n : Nat) -> (1 x : Int) -> Int
f n x = x

-- 线性数据类型/记录
linear record Slot a where
  slotData : Array a

linear data Token : Type where
  MkToken : (1 h : Int) -> Token
```

- `(0 x : A)`：运行时零次使用；binder 整体擦除。
- `(1 x : A)`：运行时恰好一次。
- `(x : A)`：ω，运行时任意次（含 0 次），但**类型线性时自动取 1**。
- 隐式 binder `{x : A}` 与类型层域（`Type`/高阶 kind）恒为 0；写 `{1 ...}` 报错。
  例外：隐式 String 实例名（effect wrapper 的 `{n : String}`）按 `RigOmega` 保留（见
  [type-system.md](type-system.md) 证明与索引）；`Member n e r =>` 生成 `Rig0` 证明 binder。
- `linear data` / `linear record` 把族标记为线性；该族的值只能被 quantity 1 的 binder 绑定。

## 2. Rig 代数

`Rig = Rig0 | Rig1 | RigOmega`，三值格：

| 运算 | 规则 |
| --- | --- |
| `rigAdd`（同一变量多次出现/顺序组合） | `0+x=x`；`1+1=ω`；`ω+x=ω` |
| `rigScale`（按 binder quantity 放大一段用量） | `0·x=0`；`1·x=x`；`ω·0=0`；`ω·1=ω`；`ω·ω=ω` |
| `rigJoin`（分支合并） | `0∨0=0`；`1∨1=1`；`0∨1=ω`；`ω∨x=ω` |
| 精确检查 | declared 0 ⇒ 0；declared 1 ⇒ 1；ω ⇒ 任意 |

`Core/Term.vuna` 是唯一实现；其它模块不自己写三值分支。`rigIsErased` 仍是
「0 ⇒ 擦除」的唯一读取入口。

## 3. binder quantity 判定

在 `Elab/Meta` 集中实现：`rigOfQty` 是「源码 quantity → `Rig`」的唯一映射；`binderRig`
是未带标注时的默认入口（隐式 / 类型层域 ⇒ 0，显式未标注 ⇒ ω）；线性类型域另有
`rigForLinearDomain`（强制 1）、`rigOfLinearValue`（值类型线性 ⇒ 1）与
`implicitBinderRig`（隐式 `String` 实例名 ⇒ ω）。所有 binder 构造点
（`inferPi`、`checkLam`、`checkBinders`、`inferArgsGo`、`TCon` 构造、case 分支、
记录投影、eta、`let`）都走同一入口：

1. 隐式或类型层域 ⇒ 0；显式非 0 标注报 `TC_MultiplicityImplicit` /
   `TC_MultiplicityTypeDomain`。
2. 域是线性类型 ⇒ 1；显式 0/ω 报 `TC_LinearTypeNeedsOne`。
3. 其它 ⇒ 标注 0/1；未标注 ω。
4. `let` binder：值类型线性 ⇒ 1，否则 ω。

线性值传给非 1 形参报 `TC_LinearValueNeedsLinearBinder`；顶层定义本身是线性类型报
`TC_LinearTopLevel`（全局值可被任意复制）。

## 4. 用量判断

精化完成后、组装 `DtProgram` 之前，对每个**运行时** `DtDef` 的 body 做一次结构遍历
（类型层定义跳过；入口在 `Elab/Driver`，实现在 `Elab/Usage`）：

- 变量出现 1 次；`TPi`/类型位置不产生运行时用量；`TApp`/`TCon` 的实参用量按该实参的
  Rig `rigScale`；case 的 scrutinee 一次，分支外层用量 `rigJoin`，分支 binder 各自精确检查。
- λ 不额外放大外层用量（闭包复制由 let/application 的实参 scaling 负责）；但捕获线性值的
  λ 有额外逃逸规则（§6）。
- `TInt/TStr/TBool/TGlobal/TType/TMeta` 为 0；`TMeta` 在运行时位置不应残留。

错误：`TC_LinearUnused`（1 未用）、`TC_LinearOverused`（1 用多于一次）、
`TC_ErasedBinderUsed`（0 在运行时使用）。

## 5. 线性数据类型

- `linear data` / `linear record` 的族名进入 `DtData.dtDataLinear`；`isLinearType` 查头，
  只看族头；不通过类型实参传播（避免把 `Eff [] (Ref r a)` 误判为线性）。
- 线性性按类型结构传播：非线性类型构造子带线性实参时，该类型整体是线性的
  （`List Token` / `Eff r Token`），但**类型形成本身被拒绝**：
  `TC_LinearInNonLinearType`。线性值只能放进 `linear data` / `LinFun` 或专用的
  线性记录。
- 非线性族的 rig-1 字段被拒绝（`TC_LinearFieldNeedsLinearFamily`）：族值可复制，
  字段的一次性承诺不可靠。线性族（`Region` / `Snapshot` 等）不受影响。
- 线性值的 case：`_` 丢弃因分支 binder 用量为 0 报 `TC_LinearUnused`；as-pattern 别名
  暂未单独区分（同样会落成未用/多次用）。变量模式正常绑定。
- 线性箭头 binder `(1 x : A) -> B` 是既有语法：`x` 在体内恰好用一次。它**不是**
  「函数值本身线性」的箭头类型；要让一个闭包只能被消费一次，用内建的 `LinFun`（见 §6）。
- **没有**依赖 multiplicity / multiplicity 多态；线性多态与泛型容器见
  gh#97。

## 6. 线性捕获与一次性闭包（已实现）

捕获线性值（线性数据类型）的 λ 是一个「线性闭包」：闭包被复制就等于复制它捕获的线性
值。编译器内建的 `LinFun a b` 是**一次性闭包类型**，也是唯一的合法出口：

- λ 在期望类型为 `LinFun a b` 时允许捕获外层线性值；运行时 `LinFun` 是裸函数，
  没有数据包装，应用一次即消费闭包；
- λ 在期望普通函数类型 `a -> b` 时，如果捕获外层线性值，仍走旧的位置白名单
  （只允许立即按 rig-1 消费的形态，其余报 `TC_LinearCaptureEscapes`）；普通 Pi 位置
  目前不能直接写成 `LinFun`，需要类型定向的调用方显式声明；
- `LinFun` 可以嵌套（`LinFun a (LinFun b c)`）、可以从函数返回、可以作为线性数据的
  rig-1 字段，只要值本身被恰好消费一次；
- 参数 multiplicity 与闭包值线性是两件事：`LinFun` 的参数按普通函数规则
  （非线性的参数是 ω，线性域强制 1），所以 `\_ => ...` 仍然合法。

需要静态 resume-once 的 handler 用 `Base.Effect.Core.handleCoreLin`：它的 `opH` 接收
`(1 k : LinFun i b)`，重复应用会被用量检查拒绝。通用 `handleCore` 的续延仍是普通函数
（可丢弃；多射由运行时拒绝），因为 `Monad.bind` 的函数参数不是线性箭头，do 块的续延
λ 会捕获 `k`。要统一两者需要线性 bind / multiplicity 多态（gh#97）。

示例（`dt_base/100_linfun`）：

```vuna
mk : (1 t : Token) -> LinFun Int Int
mk t = \x => useToken t + x   -- 捕获 t；期望 LinFun → 允许
```

curried 多参数可以直接用嵌套 `LinFun`（`LinFun a (LinFun b c)`）。case 分支体是 λ
且结果类型未定时，精化器会合成 `ω` 的 Pi 元变量；这种推断位置里的捕获仍按普通函数
类型拒绝。

## 7. 擦除

- 0 binder 的 λ 形参、应用实参、构造子字段、case binder 都不进入运行时表示；1/ω 保留。
- codegen 的 `rigIsErased` 是唯一读取点；`Lowering.Checks` 的运行时使用检查保留为第二道
  防御。`(0 p : Int)` 在生成的 OCaml 中不应出现对应参数。
- `TPi` 类型层项不参与用量；把值类型写成 0 是显式、可检查的擦除手段。

## 8. linear record 与线性子集

`linear record` / `linear data` 语法与 QTT 规则保留；当前 base 里有
`linear newtype Region`（作用域字节缓冲，配套 `linear data Snapshot`）；一次性续延是
内建 `LinFun`，不再有 `linear data Cont`。没有库级线性 record 用例（没有 `Base.ST`，
重建约束见 gh#105）。显式 drop 与作用域释放的
口径见 [ownership.md](ownership.md)。

## 9. 边界

- 无依赖 multiplicity、multiplicity 变量/多态：`Rig` 只有 `0 / 1 / ω` 三值，签名里
  写不出 multiplicity 变量（`(p : Qty) -> …` 不可写）。探针：`packages/compiler/test/corpus/dt/80_qtt_usage`
  只覆盖三值；多态 multiplicity 需要 `Rig` 变成项层/类型层数据 + 依赖 Pi
  （gh#97）。
- 无 multiplicity 多态与借用（`&`）、region 推断。一次性闭包由内建类型
  `LinFun a b` 表达（运行时裸函数，λ 在期望 `LinFun` 时允许捕获线性值）；
  需要静态 resume-once 的 handler 用 `handleCoreLin`。线性 binder
  `(1 x : A) -> B` 是参数用量，本身可用（§1），与闭包值线性是两件事。
- 捕获规则：`LinFun` 位置类型定向放行；普通函数位置仍走旧的位置白名单（保守，
  只误拒、不误放）；推断位置（case 分支体结果类型未定）按普通函数处理。
  非线性构造子的线性实参与非线性族的 rig-1 字段已在类型层拒绝（§5）；
  gh#102 的 bracket cleanup 与统一 handler 仍开放。
- `Eff r Token` / `List Token` / `Maybe Token` 在类型形成处报
  `TC_LinearInNonLinearType`：线性值不能经效果动作或通用容器传递；需要作用域时用
  `withRegion` 这类组合子。
- 用量检查把 let 的 RHS 按单次求值计（应用 rig=1），线性值经 let 传递不误报；
  但推断位置把线性值传给通用运算符/class 方法仍被拒（形参默认 ω；期望类型触发
  `bi_add` 等特化才通过），见 gh#97。
- 线性世界令牌未做（没有 per-module `unsafe` 门控，见 gh#97）。
- 运行时不做所有权检查；线性仍是静态纪律。非线性族的 rig-1 字段与非线性构造子的
  线性实参已在类型层拒绝（DEC-closed-linear）；#102 的运行时 cleanup 仍开放。

## 10. 与其它文档

- 类型系统与擦除：[type-system.md](type-system.md)
- Core 表示/NbE：[core.md](core.md)
- 效应：[effects.md](effects.md)
- 未关闭的债务：[债务清单](https://github.com/vuna-lang/vuna/issues?q=label%3Adebt)
# IR：擦除后的中间表示与运行时契约

本页覆盖 `vuna-ir` 包：IR 数据模型、binder 身份与类型槽、运行时符号契约、SCC 分组、
CPS / 尾标记 / `Ir.Kinds` 等共享部分、效应机器落地后的 IR 契约，以及跨进程编码。
`Core → IR` 的决策在 [elaboration.md](elaboration.md) 与 [pipeline.md](pipeline.md)；
各后端如何消费 IR 见 [../backends/index.md](../backends/index.md)。

## 位置与形状

```text
Loader → Elab → Core ──Lowering──> IR ─┬─ Vuna.Target.Native.* ──> x86-64 汇编
                                        └─ Vuna.Target.Wasm.*   ──> WAT

Ir.RuntimeContract：运行时符号契约（符号名 + 桥接标记）
Native.Runtime / Wasm.Runtime：符号 → 目标实现
```

- **IR 是后端唯一的输入面**：native / wasm 都不 import `Core` / `Elab` / `Intrinsics`，
  只对接 IR。运行时实现是显式的后端对象：native 的汇编模板（`Native.Runtime`）、wasm 的
  instr 序列（`Wasm.Runtime`）。
- **Lowering 是 Core 唯一的消费者**：擦除、表示决策、入口分类都发生在这一步，后端只做
  名字编码、跨单元限定、布局与运行时实现。class 投影调用 `p dict a…`
  在字典是程序级已知值、且字段是 `Eff` 的 thunk builder（`Monad.>>=` / `Applicative.pure`
  等）时直接展开成字段应用（β/ι 等价，行多态安全）：bind/pure 因此在 IR 里是可见语法树，
  后端可以消掉每个动作的包装闭包。
- **ANF（wasm 前置）**：`Ir.Anf` 把每条非简单表达式绑定到 `IrLet`，binder 用单调
  `next` 编号（不是路径深度）；它保持求值顺序与作用域，给效应 thunk 的 CPS 变换提供
  一阶输入。wasm 在代码生成前跑一次 ANF。
- **派发 id（Lowering 内）**：`Ir.EffectDispatch` 在 lowering 之后把 `sendCore` /
  `performCoreLabel` / `handleCore*` / `handleWithLabel` / `handleWithAtLabel` 的调用换成
  `*Id` 变体，并在 key 后面插入一个 `effectId` 实参（字面量在编译期折成整数，其余留给
  运行时；`effectId` 是 FNV-1a 32 位取低 30 位）。运行时的 handler 匹配因此只比整数；
  源码层入口仍是 String，key 随 `*Id` 原语传入供未处理效应诊断。
- **直接风格化（`Ir.Direct`）**：`Eff` 在目标层仍是 thunk，但 do 链不必
  每段一个：pass 识别 Lowering 展开后的 bind 形状
  `\e k -> MkEff (\u -> case e of MkEff a => case (k (a u)) of MkEff b => b u)`，把
  「运行动作」的语义下沉成单个 token 传递（`run (MkEff (\u -> body)) t = body[u:=t]`，
  并推进 `let` / `case` / `if` 分支）。一条 do 链因此合成一个 thunk；binder 名在 def 末尾
  按 id 唯一化，避免融合后遮蔽。对 Eff 返回的函数再发射一个 `__direct` 双发射（多一个
  token 形参、直接运行 body）：run 位置直接调用它（递归动作因此是直接尾调用），值位置
  仍用原定义。`raise` 是行擦除后的恒等，pass 直接运行其内层动作；饱和应用的
  `IrEffThunk`（宿主原语 thunk）在 run / bind 位置直接求值。只有可达闭包里**没有真实
  perform** 的整程序走这条路（native 因此跳过 CPS）；出现真实效应时整程序仍交给 `Ir.Cps`。
- **CPS lowering（native / wasm）**：`Ir.Cps` 是 `Ir -> Ir` 的后端内变换（不改变
  Lowering 产物）：只把 `MkEff` / `MkScoped` / `IrEffThunk` 的 thunk 改成显式 `k`，并把
  `prim_effect*` 换成 `@ir@cps@*`；末尾把 `case e of MkEff f` 统一规范化成
  `let f = e`（`Eff` 就是 thunk，不需要 tag 分派）。纯代码与调用约定不变。CPS 是整个
  效应机器唯一的前置变换，`cpsDefsMachine` 是它的入口。
- **尾位置标记（`Ir.TailMark`）**：CPS 末尾跑一次纯 pass，把结果位置的调用包成 `IrTail`。
  native / wasm 只消费标记并发射各自的尾调用指令；标记是语义提示，后端能力不足时回退
  普通调用。
- 确定性：同一 IR 的文本产物逐字节确定；pass 顺序由各链自己的数据依赖串接。

## 三条硬边界

| 边界     | 规则                                                                                                                                                                                                                                                               | 守护                                                                                           |
| -------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ---------------------------------------------------------------------------------------------- |
| 依赖方向 | `Vuna.Ir.*` 是独立包 `vuna-ir`，只依赖 `vuna-base` 与 `vunac-base`（位置 / 诊断 / 内建符号表）；跨包可见性由 `[export]` 管，包内没有 `[layers]` 层表。native / wasm 只吃 IR；上游的唯一消费者是 `Lowering.Program`（Core → IR）与 `Lowering.Checks`（Core 侧检查） | `checks.ir-boundary`（正向断言与 IR 形状）+ `packages/shared/ir/vuna.toml` 的 `[dependencies]` |
| 名字     | IR 节点里只有**源码名**与**闭合的运行时符号**（`IrRt` / `IrRtApp`；符号是 `Ir.Sym.IrRtSym`，节点里没有目标文本）；`v_` / `t_` / `C_` / `f_` 前缀、转义、`Unit.` 限定、运行时表达式都属于后端                                                                       | 同上 + 复核                                                                                    |
| 数据     | IR 只有确定性纯数据（`String` / `Int` / `Bool` / `List` / `Pair` / `Maybe` / `Span` 与闭合符号枚举 `IrRtSym`）：不含闭包、`HashMap`、`Value`、`Term`                                                                                                               | `Vuna.Ir.Model` 的 import 面                                                                   |
| 编码     | 跨进程边界只用 `Vuna.Ir.Codec`（`Vunac.Base.Encoding` 的规范字节文法）；`encode` / `decode` 必须往返（`packages/shared/ir/tests/Codec.vuna`）                                                                                                                      | `vuna test packages/shared/ir`                                                                 |

## 数据模型（`Vuna.Ir.Model`）

### 节点 `Ir`

只保留运行时形状；被擦除的实参不产生节点。

| 节点                                        | 含义                 | 备注                                                                                                                                                          |
| ------------------------------------------- | -------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `IrVar binder`                              | 运行时 binder 引用   | 携带 binder **身份**（Lowering 已解析 de Bruijn 下标）；擦除 binder 不进 IR                                                                                   |
| `IrGlobal name`                             | 顶层运行时定义引用   | 跨单元限定时由后端加前缀并记依赖                                                                                                                              |
| `IrCtor family ctor typeArgs args`          | 构造子应用           | `typeArgs` 是族的运行时类型实参（未知时 `Nothing`）；实参已按 keep 形状对齐；不可命名字段已包 `IrCast`；record 族的构造也走这里，字段名与槽位顺序由族声明给出 |
| `IrProj base family field resultTy`         | record 投影          | `resultTy` 是字段的运行时类型（未知时 `Nothing`）；非 record 族的投影由 Lowering 降成 `IrCase`                                                                |
| `IrRecUpd base family fields resultTy`      | record 更新          | `resultTy` 是更新结果的运行时类型；只含被改字段                                                                                                               |
| `IrRt sym`                                  | 运行时符号引用       | `sym : IrRtSym`（契约符号 `RtC` / 机器符号 `RtM`）；目标文本由后端映射（不记依赖）                                                                            |
| `IrRtApp sym args`                          | 运行时符号的饱和应用 | 符号 + 实参；实现（运算符 / 运行时函数）在后端；arity 由 `irInlineArity` 定                                                                                   |
| `IrCast from to ir`                         | 表现层转换           | 表示改变、运行时不产生操作；`from` / `to` 是可选运行时类型，后端渲染成自己的转换形式                                                                          |
| `IrInt` / `IrStr` / `IrBool` / `IrFloatLit` | 字面量               | `IrInt` 也承载 canonical Nat 字面量与折叠后的开放链；`IrStr` 未转义                                                                                           |
| `IrLet binders e body`                      | `let`                | unboxed case 降级用；binder 表是完整 telescope（含擦除占位）                                                                                                  |
| `IrLam binders resultTy body`               | lambda 链            | 擦除 binder 占位不渲染；无运行时 binder 时退化成体；`resultTy` 是体的运行时类型                                                                               |
| `IrApp ty f a`                              | 应用                 | `ty` 是函数类型与结果类型（`Pair`；未知时 `Nothing`）；擦除实参已丢弃                                                                                         |
| `IrTail inner`                              | 尾位置标记           | 求值与 inner 相同；只用于结果位置的调用；后端可回退                                                                                                           |
| `IrIf c t e`                                | `if`                 |                                                                                                                                                               |
| `IrCase scrutTy resultTy scrut alts`        | 通用 `match`         | 分支 binder 带按构造子字段实例化的类型；无 catch-all 时后端补不可达兜底臂                                                                                     |
| `IrNatCase scrut fresh zero succ catch`     | Nat case 降级        | Nat 运行时是整数机器字，不能生成变体 match；`fresh` 是 `dtnat__<n>` 的编号                                                                                    |
| `IrConcatMany parts`                        | `++` 链展平          | `String.concat "" [a; b; c]`                                                                                                                                  |
| `IrEffThunk family ctor unitTy arity prim`  | 动作 thunk 构造      | 原语运行时仍是 eager 函数，`Eff` 直接就是 `\_ => prim args`（不分配 `MkEff`）                                                                                 |

### binder 身份 `IrBName`

binder 的**身份**在 Lowering 分配，前缀与编号渲染属后端：

| 构造子         | 渲染                       | 用途                               |
| -------------- | -------------------------- | ---------------------------------- |
| `IrBUser name` | 源码名转义（保留字加 `_`） | lambda 参数                        |
| `IrBArm n`     | `dtb__<n>`                 | case 分支 binder（按生成顺序编号） |
| `IrBNat n`     | `dtnat__<n>`               | Nat case 的 scrutinee binder       |
| `IrBWild`      | `_`                        | 丢弃                               |

`IrBName` 只负责渲染；binder 的**身份**是 `IrBinder` 的 `irBinderId`（`sameBinderId`
只比这个值，名字与类型不参与比较）：

| id 区间                             | 分配者                      | 说明                                          |
| ----------------------------------- | --------------------------- | --------------------------------------------- |
| `1..`                               | Lowering（`LwSt.lwBinder`） | 每单元单调递增，跨定义不复用                  |
| `-1`                                | 类型注解遍历                | 不进 IR 的临时 binder 哨兵                    |
| `-(1 + kind*10^15 + fuel*10^6 + i)` | CPS                         | kind 区分 fresh 前缀；fuel 沿作用域链严格递减 |
| `-(10^17 + n)`                      | ANF                         | `__anf<n>`                                    |
| `-(2*10^17 + n)`                    | native / wasm 合成          | `effArg` / `eta` / 宿主包装                   |
| `0`                                 | 全仓共享                    | 擦除占位（不进运行时，`IrVar` 不得引用）      |

单个定义内 id 只需沿作用域链唯一。Pass 里的合成 binder 区间互不相交。
`Ir.Validate` 校验运行时 binder 的 id 非 0、同一 telescope 内不重复。
模块级 `IrUnit` 落盘前用 `Vuna.Ir.Canonical.canonicalizeUnit` 把每个定义的 binder
身份按遍历顺序从 1 重编号（生成名序号同步），因此单元产物与单元顺序 / 其它单元无关。
装配时 `assembleProgramOf` 再用 `renumberDefFrom` 按 SCC 顺序把各定义串成互不相交的
程序级编号；native 内联会合并多个定义的体，这一步保证合并后 binder 身份仍不相撞。
对拍用同一套规范化后的定义体比较，见 `Vuna.Ir.Canonical`。

`irBinderErased = True` 只占 de Bruijn 槽位、不进 pattern / 参数表。`irBinderTy` 是可选的
运行时类型（`IrTy`）：Lowering 只在外层 binder 与类型实参都能落到可命名的运行时类型时
填入，擦除占位与类型参数保持 `Nothing`；后端的 kind 分析与槽分类消费它
（`Target.Native.Repr`）。`IrLam`
另带体的结果类型，由 Core 的 λ 类型槽下传；`Ir.Validate` 校验「擦除 binder 不带注解」、
`IrTyData` 的实参个数、以及 `IrLam` 结果类型与 `IrDef` 签名。

### 类型表面 `IrTy`

`IrTyVar i`（族参数槽）、`IrTyInt` / `IrTyStr` / `IrTyBool` / `IrTyFloat`、`IrTyOpaque`
（运行时类型不可命名、表示也未定）、`IrTyBoxed`（**表示确定为堆引用**、类型不可
命名：机器对象 / 宿主句柄 / 擦除包装后的闭包）、`IrTyArray` / `IrTyRef`（内建类型构造子）、
`IrTyData name args`（程序数据族）、`IrTyFun dom cod`（显式函数；隐式 Pi 已剥掉）。隐式 Pi /
索引 / telescope 在 Lowering 消解，不进 IR。

### 声明、定义与单元

- `IrTyDecl`：`IrVariantDecl` / `IrRecordDecl` / `IrUnboxedDecl`（去装箱别名）。参数槽分配、
  不透明字段、record 字段表都在 Lowering 定好。
- `IrDef`：`IrDef name arity deps sig body recOk initGuard span`。`sig` 是 `renderPiTy` 产出的
  运行时签名（隐式 / 擦除 binder 已剥掉，不可命名的部分落 `IrTyOpaque`）；`arity` 是调用
  约定里的运行时参数个数。`irDefDeps` 是运行时引用到的顶层定义（Core 遍历顺序的去重表），
  SCC 分组吃它。
- `IrGroup`：`irGroupIsRec` + 成员（SCC 序）。`IrUnit`：类型声明 + 分组 + `hasListFamily` +
  `typeRefs` + 可选 `IrEntry`。`IrProgram`：`IrShared` + 一个 `IrUnit`。代码生成默认先按
  模块 lowering 出 `List IrUnit`，`assembleProgramOf` 重算全局 SCC / 重编号 / 摊平成这个
  单单元形状；`vuna-dev ir` 与后端插件边界仍只看到摊平后的 `IrProgram`。
  `VUNA_IR_ASSEMBLY=0` 可退回整程序单单元 lowering（对拍 / 排障）；`VUNA_IR_CACHE=1` 可
  启用模块 `IrUnit` 落盘复用（opt-in，域与布局见 [cache.md](cache.md)）。
- `IrShared`：record 运行时字段表、canonical List 族、`usesFloat` / `usesTrace` / `usesObs` /
  `usesHost` / `usesEff`、定义位置行。它只承载**后端渲染要消费**的表示决策结果；构造子形状、
  去装箱集合、类型参数槽是 Lowering 内部的查表输入，不进 IR。

## 运行时契约（`Vuna.Ir.RuntimeContract`）

**IR 里没有目标文本**：`IrRt sym` / `IrRtApp sym args` 只引用符号；契约符号集由
`Vunac.Base.RuntimeSym` 闭合声明（与 `Intrinsics` 同层，供两侧引用），`Vuna.Ir.Sym` 加上
机器符号组成 `IrRtSym = RtC 契约符号 | RtM 机器符号` 并重导出契约集；名字文本只出现一次；
符号到目标实现的映射属于后端表（`Wasm.Runtime` / `Native.Runtime`）。

`irRtContract` 由 `Base.RuntimeSym` 的 `IrRtContractSym` 闭合声明（声明顺序即契约顺序；
条数由枚举穷尽，本文不手写计数）：

| 类别            | 说明                                                                                                                                    |
| --------------- | --------------------------------------------------------------------------------------------------------------------------------------- |
| 普通内建名      | `Intrinsics` 用 `intrinsicSym` 直接指向符号（名字 = `intrinsicName`）                                                                   |
| 线程 / 同步原语 | `@vuna@prim_eff_{thread,mutex,condvar,atomic}*`；wasm 只实现调度子集的顺序退化                                                          |
| 桥接内建名      | 运行时实现构造 / 消费 canonical List 族的元素：缺 List 族报 `CG_ListBridgeRequired`，跨单元按 List 族单元限定；`irRtBridgesList = True` |
| 合成符号        | `@ir@natSucc`、`@ir@show{Int,Nat,Str,Float,Bool}`、`@ir@at`（入口展示 / Nat 后继 / 位置标注，不对应内建）                               |

另有机器符号（`IrRtMachineSym`，`@ir@cps@*` / `@ir@m@*` / `@ir@d@*`）：只有 IR pass
（Cps / native direct lowering）产出，不在 `irRtContract` 里；`allValues`
（`deriving (Enumerate)`）让覆盖检查与 codec 解码表都不再手写清单。

契约里的名字就是 IR 实际携带的符号名：宿主效应面是 `@vuna@prim_eff_*` / `@vuna@host@*`
隐藏名（只对第一方包可引用；普通包写出的名字在解析期报 `RN_UnknownVariable`；
`effTimeUs` 是唯一可见的效果内建）。

后端义务（契约只固定符号面，各后端按同一组语义实现自己的子集）：

1. **全覆盖**：契约里每个符号都要有该目标的实现。wasm 的 `rtImplOf` / native 的
   `nativeRtTarget` 按 `IrRtSym` 穷尽匹配（不支持写显式 `RtUnsupported` / `Nothing`），
   漏一条编译失败。
   目标是否接受某符号由 `Ir.RuntimeContract.irRtSupports` 查询（闭合支持类，见
   `RuntimeSym.rtTargetSupportOf`）。
2. **桥接**：`irRtBridgesList` 为真的符号，其实现里的 List 元素构造 / 消费要按 List 族归属
   单元限定并把该单元记成直接依赖；各后端在自己的对象表示上实现这套桥接。
3. **语义**：契约不固定实现，只固定「符号面」（名字 + 桥接标记；arity 由 `irInlineArity`
   定）。符号名（`bi_*` 系列与 `strUnpack` / `strPack` 这类名字）是跨后端共享的 ABI 名，
   各后端在自己的运行时里按同一组语义实现它。

校验（`Ir.Validate` 只在 build 路径跑）：

- `validateUnit` / `validateProgram`：符号的闭合性由 `IrRtSym` 类型保证；`IrRtApp` 的实参
  个数必须等于 `irInlineArity`（违反即 `IC_InvariantViolated`）。
- `validateTarget`：入口 / 可达定义引用的符号必须被目标接受；否则报
  `CG_RuntimeSymbolUnsupported`（用户面错误；不可达定义不检查）。
- `Lowering.Program.checkRuntimeContract`（挂在 `checkProgramOf`）：`Base.Intrinsics` ↔
  契约名字集相等 + 后端表对契约双向全覆盖。三处任一漂移都是内部错。
- `checks.ir-boundary`：方向由包依赖（`vuna-ir` 只依赖 base / compiler-base）保证；脚本只留
  形状断言。

改动规则：新增内建要同步三处——`Base.Intrinsics`（语义）+ `Ir.RuntimeContract`（契约名字 /
桥接标记）+ 各后端运行时表。漏任一处会在下一次 `vuna check` 直接报内部错，不会静默生成
坏代码。

## 表示选择（族级擦除在 Lowering）

去装箱族（`newtype`）的**项形态**在 Lowering 就定下来：构造子应用直接返回唯一保留字段的
值（不分配包装），单构造子 `case` 降级成 `IrLet`（分支 binder 表就是完整 telescope）。
判据是 `LwEnv.lwUnboxed`（`Elab.Representation.unboxedInfoOf` 的结论），IR 里没有
「表示选择」pass，也没有去装箱表；类型声明侧仍在 `Lowering.TypeRender`（字段类型与 arity
需要 Elab 的 telescope 信息）。

## 局部化简（`Vuna.Ir.Simplify`）

目标中立的项重写，只收「构造完立刻拆开」的形状，不改任何类型的表示：

- `case Ctor … args of …` 选中匹配臂（实参按 keep 形状对齐到非擦除 binder）；
- `(Ctor … args).field` 直接取实参（被丢弃的分量必须 total）；
- `(λx. body) arg`（`arg` 平凡，或 total 且 `x` 至多用一次）；
- `let x = trivial in body` 直接代入。

侧条件由 call-by-value 决定：丢弃分量必须 `isTotal`，非平凡实参不复制求值。β 搬动 lambda
体时按新位置处理 `IrTail`：尾位置保留（去掉体顶部的重复层），非尾位置清掉。native 链在
CPS 之后与 `native.simplify` 之后各跑一遍。
实现不 import 任何后端，也不做跨定义内联 / 严格性分析 / 表示决策。

## 运行时 kind（`Vuna.Ir.Kinds` + `Vuna.Ir.Repr`）

IR 的类型槽是选择性填充的，因此「binder / 值位置落在哪种机器表示」需要显式分析：`Ir.Kinds`
是唯一判据（`irKindOfTy` / `irRtKindOf` / `irKindOfValue` / `irBinderKind` /
`irAltBinderKindFallback`），`Ir.Repr` 是唯一遍历（线程化 binder 环境、统计槽 / 值分布）。
后端只做目标投影（native `Target.Native.Repr`、wasm 的 local 值类型）。

kind 是目标中立的：`KInt` / `KFloat` / `KBool` / `KStr` / `KRef`，加四个互不合并的未知类
`KOpaque` / `KMissing` / `KVar` / `KSymbol`（合并会把「缺类型」误记成「不可命名」）。
`irKindIsScalar` 只认 `KInt` / `KBool`——Float 是否装箱是各后端的表示决策。消费方：native
槽 kind 表（GC 栈图）、wasm local 值类型、`vuna-dev ir dump --after repr|repr-cps`。

## 尾位置标记（`Vuna.Ir.TailMark`）

CPS 之后的共享 pass，输出仍是同一个 `Ir`：定义体 / `IrLam` 体是尾位置，`IrLet` 体、`If` 两支、
`Case` 各臂、`IrCast` 内层继承；实参、构造 / record 字段、scrutinee 不是。标记只包调用形状
（`IrApp` / `IrRtApp` / `IrRt` / 零参 `IrGlobal`）。native 发 `jmp`，wasm 发 `return_call`；
来参区不够、闭包慢路径与非法目标回退普通调用，wasm 零参定义在 `_start` 内联并用 `stripTail`
去掉标记。`IrTail` 与续延的 `MkRestTail` 无关。

## 分析与分组（`Vuna.Ir.Analysis`）

Kosaraju（完成序 → 反向图收集 → 依赖就绪排序），分组顺序决定定义在产物里的落盘顺序：

- `groupNames`：纯名字级分组；依赖里不属于本单元的名字被忽略。
- `assembleGroupNames`：同一个分组算法但在**生成体之前**跑（名字 + 「右值形状合法」回调），
  因为 fresh binder 编号是单元内全局递增的，生成顺序必须等于分组顺序。
- `groupNeedsRec`：单函数 SCC 且不引用自身 → 非递归组；自递归 / 互递归 → 递归组
  （`irGroupIsRec = True`，后端按自己的形态发递归定义）。
- `assembleGroups`：按分组序列落成 `IrGroup`，并对递归组里零参定义的右值形状做护栏
  （`CG_RecursiveValueDefinition`；判据由 Lowering 放进 `irDefRecValueOk`）。
- `checkUniqueDefNames`：单元内定义名去重（IR 层按源码名，后端再按渲染名）。
- `reachableDefs`：从入口种子出发的依赖闭包（名字表一次建好、预算 = 种子数 + 依赖边数），
  按程序顺序返回；native / wasm 共用。
- `checkGroupsCover`：分组必须覆盖全部名字：DFS 预算耗尽或分组异常时报内部错。

## 效应机器：已落地的 IR 与运行时契约

wasm 与 native 都跑 base 的显式效应机器（`Base.Effect.Core.Control` + `machineRun`），
native 另有一条 direct 路径（见本节末）。IR 侧只有一处 CPS，机器步骤由 `@ir@m@*` 符号
承载：

- 协议原语：`@ir@m@perform` / `@ir@m@handle` / `@ir@m@resume` / `@ir@m@done` / `@ir@m@run`
  / `@ir@m@apply` / `@ir@m@runThunk` / `@ir@m@self`（`IrRtMachineSym`）。它们只由
  `Ir.Cps.cpsDefsMachine` 与 lowering 的宿主直连路径发射，不在 `irRtContract` 里。
- 库侧机器状态：`Machine = (Control, HandlerStack, ContStack)`；`Control` 是
  `Done` / `Apply` / `Perform` / `Handle` / `Return` / `KDone` / `Resume`（库实现在
  `Base.Effect.Core`，`runGo` 单层循环消费，续延调用只返回 `Control`）。handler 帧的
  `answerMode` 表示 `opH` 返回 `Eff`（answer row），该帧活到 answer 计算完成；
  一次性由 epoch 表拒绝（重复 resume 报 `continuation already resumed`）。
- 尾 resume：lowering 用 `__mchTK` 标记尾位置的续延 binder，resume 发 `MkRestTail`
  （共享尾槽、不压 ctx）；非尾 resume 发 `MkRestCont` 并压 `MkCtx`，`msCtx` 深度是真正的
  嵌套 resume 深度。`bracket` / `finally` 的 cleanup 由 `prim_cleanupPush/Pop` 维护 LIFO，
  机器在弹帧前按帧记录深度跑 `dropCleanups`。
- 延迟 answer（`opH` 返回函数）：答案函数由 `kDone` 包成 `MkKDone`，机器照常弹帧；
  答案函数被应用时 `runDetached` 用 `MkSeed` 快照（帧链 / epoch / 续延槽，不带 `msCtx`）
  重新驱动续延。夹具 `effect_common/108_eff_answer_fn`、
  `pure_cross/97_eff_state_answer_fn`。
- clause 收集按签名判定（结果是 `Eff` 且参数是 `op -> k -> b` 形状），签名不可用时回退
  arity；resumption 一律**饱和**成 `k v kRest`（`Ir.Cps.usesResumption` 决定是否多接一个
  续延参数），do 块续延 λ 由 λ 结果类型识别（`mEffContLambda`）。
- native 另有 direct 路径：`Vuna.Target.Native.DirectEffect` 把整程序可证明为
  tail-resumptive 的 handler 改写成 `@ir@d@*`（栈切换 fiber，见
  [../backends/native.md](../backends/native.md)）；证明不了的形态整程序回退 `Ir.Cps`。

## 责任分界

| 决策                                                    | 归属                                                        |
| ------------------------------------------------------- | ----------------------------------------------------------- |
| 只有运行时定义进 IR；类型级定义 / axiom 分区            | Lowering（复用 Core 侧分区与擦除检查）                      |
| 擦除（binder / 实参 / 分支 binder）、de Bruijn 槽位占位 | Lowering                                                    |
| Nat 字面量 / 开放链折叠、Nat case 降级                  | Lowering（`IrInt` / `IrNatCase`）                           |
| record 表示 / 构造 / 投影 / 更新 / pattern              | Lowering（决策）+ 后端（字段槽位与布局）                    |
| 构造子实参对齐、不透明 cast                             | Lowering                                                    |
| 内建饱和内联、`++` 链展平                               | Lowering 判定（`IrRtApp` / `IrConcatMany`），实现文本在后端 |
| 入口分类（动作 vs 值）、展示函数、handler 列表          | Lowering（`IrEntry`）                                       |
| SCC 分组                                                | `Ir.Analysis`（Lowering 调用）                              |
| 尾位置判定（CPS 之后）                                  | `Ir.TailMark`（native / wasm 共享）                         |
| 局部项重写（known-ctor / β / 平凡 let）                 | `Ir.Simplify`（共享；native 链调用）                        |
| 尾调用发射 / 回退                                       | 后端（native `jmp`，wasm `return_call`）                    |
| 名字编码 / 保留字 / 跨单元限定 / fresh 编号前缀         | 后端                                                        |
| 布局 / 对象与栈帧 / 运行时实现                          | 后端                                                        |

## 校验入口

- `Ir.Validate.validateUnit` / `validateProgram`：定义名唯一 + 分组自洽（每个依赖只指向更早的
  组或同组，线性扫描，不重跑 SCC）+ 入口引用的 `main` 存在 + 运行时符号已声明且 arity 一致。
  `vuna check` 不跑（check 不装配 IR）；build 路径跑——模块 lowering 经
  `lowerUnitCheckedFrom` 逐单元一次，装配后再由 `assembleProgramOf` 对摊平后的程序跑
  `validateProgram`；整程序单单元对拍路径经 `lowerProgramCheckedOf` 一次。
- **类型形状**：`checkDefTy` 校验 `IrDef` 的运行时签名；`checkNodeBinderTys` 校验 λ binder
  注解、`IrLam` 结果、`IrCast` 源 / 目标、`IrApp` 函数 / 结果、`IrCase` scrutinee / 结果、
  `IrCtor` 类型实参与值实参个数、record / projection / update 结果类型。`checkDefArityVsSig`
  要求**运行时 arity ≤ 签名箭头数**（η-收缩的定义可以更少；签名不可命名时跳过）。
  跨单元类型只做递归形状检查；这不是第二套精化器。
- **作用域**：`checkScopedUnit` 逐节点检查每个 `IrVar` 指向语法作用域内的 binder，且擦除
  占位 binder 不得出现在变量位置；它把「well-scoped」从约定变成门禁。
- 擦除检查、作用域护栏、axiom 运行时护栏**仍在 Core 侧**（`Lowering.Checks`，由
  `Lowering.Program` 调用），诊断文本与顺序不变。

## 结构遍历的无 catch-all 约束

`Ir.Model.irChildren` / `irSizeChildren` / `irResultTyFuel`、`Ir.Validate.scopedChildren`
与 `Ir.Analysis` 的三个收集器（`irStringsOf` / `irFloatLitsOf` / `irGlobalsOf`）是泛型遍历的
地基：它们显式列出全部 `Ir` 构造子，不用 `_` 兜底。新增 `Ir` 构造子时这些定义会编译失败，
必须一起决定它的子节点、规模、结果类型、作用域与三张收集表。CPS 的整树重写
（`mHandlers` / `mSyms` / `mScopedCalls` / `mApplys` / `mMarked` / `mSteps` 与
`collectHandlerGlobals`）也已显式列出全部构造子；`cpsExpr` / `cpsApp` 的默认分支是 CPS
降级语义的一部分，不属于结构遍历。

## pass 表与观测

- 名字、层、kind、**作用域**（`psScope`：`PsTerm` / `PsDef` / `PsGroup` / `PsUnit` /
  `PsFunc` / `PsProgram`；`PsFunc` 是发射后的机器级函数体）与**缓存粒度**（`psCache`：
  `PcModule` / `PcProgram`）声明在
  `Vuna.Ir.PassTable`（`PassSpec`，纯数据）；不变量是「整程序 pass 只能 `PcProgram`，
  其余 `PcModule`」，由 `packages/shared/ir/tests/Passes.vuna` 锁住。`passSpan` 把一步
  求值放进 `ph:"X"` 跨度，事件名 `vuna.pass.<name>`。
- **级别**是 `OptLevel`（`Opt0..Opt3`）+ `OptConfig`（内联尺寸 / 预算、克隆上限的唯一真源）；
  级别只选管线集合与预算。native 的顺序声明是 `Target.Native.Module.nativePipeline`
  （`NativePass` 枚举 + 穷尽 `nativePassSpec`），O2 与引入级别前的链逐字节一致。
- 已接线：`Ir.Cps.cpsDefsMachine`、`Target.Native.Module.build` 与
  `Target.Wasm.Module.build`。顺序由各链自己的数据依赖串接；表负责命名、观测、前后校验
  与 dump 的公共词汇。
- `vuna-dev ir dump --after ir.<pass>` 可以停在机器链的任意一步；`--only` 覆盖
  `ir.*` / `wasm.*` / `native.*`。native 的函数级步骤（`native.peephole` / `native.regs` …）
  目前只有 span 事件和 `--only` 的词表登记：它们在 `native.emit` 里逐函数跑，没有整程序
  中间态，`--after` 还不支持。它是 **dump 选择器，不是执行器**：整条链照常跑，只打印
  点名步骤之后的文本。链上每一步的输入形状由前一步的输出产生，跳过中间步骤没有可定义的
  产物。
- 单步的可观察性质只有**幂等**，且只在少数 pass 上有依据（`packages/shared/ir/tests/Passes.vuna`
  与 `packages/compiler/vunac/tests/Inline.vuna`）：`ir.tail.annotate` 幂等；`native.ir-simplify`
  幂等；`native.alias` 近似幂等；`wasm.anf` **不幂等**（fresh 编号从高一位开始）。
- 三层链的 `psCheckAfter` 都已消费：`Passes.checkPassAfter` 跑
  `Ir.Validate.validateScopedDefs`（定义名唯一 + `IrVar` 作用域），失败信息带 pass 名。
  它**不查**运行时符号契约（`@ir@cps@*` / `@ir@m@*` 与后端内部符号不在
  `Ir.RuntimeContract` 里）。
- 校验边界是**链首 before + 每步 after**：`psCheckBefore` 只由 IR 机器链逐步消费，
  native / wasm 在链尾对链首输入跑一次 `psCheckBefore`、再用 `checkAfterAll` 检查各步输出。

## 预算

- 后端没有固定步数预算：IR 上每个节点一次结构递归。
- Lowering 的预算按项规模派生（`lowerBudgetFor size = 8 * size + 512`，只防项本身有病），
  因此深层嵌套的单定义体（如 150 层嵌套应用）不会误报 `IC_FuelExhausted (codegen)`。
- 回归夹具：`packages/compiler/vunac/tests/cases/dt_deep`（150 层嵌套应用），由
  `packages/compiler/vunac/tests/cases/103_ir_*/case.toml`（深层项与 IR dump）与
  `packages/compiler/vunac/tests/cases/104_ir_*/case.toml`（符号 → 文本映射）以及
  `checks.ir-boundary` 一起守住。

## 跨进程编码（`Vuna.Ir.Codec`）

wasm 后端插件是独立进程，IR 必须能落成字节再读回（协议见 [../tooling/cli.md](../tooling/cli.md)
「后端插件协议」）；native 已内建在编译器进程，不经过编码路径：

- `encodeProgram : IrProgram -> String` / `decodeProgram : Int -> String -> Maybe IrProgram`
  （`encodeUnit` / `decodeUnit` 用于单单元载荷）；
- 编码复用 `Vunac.Base.Encoding` 的原子文法（`#tag` / `i<n>;` / `s<len>:` / `[<n>:`），
  字段顺序固定；解码吃节点预算并拒绝尾随字节；
- 载荷**没有版本字段**：字段按位置编码，增删字段直接改变字节布局。旧载荷不会静默误读
  ——形状 / 尾随字节校验失败时 `decode*` 返回 `Nothing`；读侧因此必须与写侧同源
  （后端插件与编译器同一份构建，自举锚点随发布前进）；
- 往返夹具在 `packages/shared/ir/tests/Codec.vuna`（全部构造子 + 单元 + 截断拒绝）；
- 诊断走 `Vunac.Base.Diagnostic.Codec`，与 IR 载荷分离：编译器只解码诊断，不把后端的
  目标文本读回来。

## 已知边界

- IR 的类型信息仍是**选择性**的：λ binder、`IrLam` 结果、`IrDef` 签名、`IrCast` 两端、
  `IrCtor` 类型实参、`IrApp` 函数 / 结果、`IrCase` scrutinee / 结果、分支 binder、record /
  projection / update 结果都已带类型槽；不可命名的部分落 `IrTyOpaque`，没有 IR 级类型检查器。
  `IrCast` 位点仍靠 Lowering 写对；结构化校验只查形状、arity 与构造子实参数，不复刻精化器。
- **擦除后 Core 是 typed view**：`Lowering.ErasedView` 只把运行时位置的 `TVar` 下标归一化
  （只数运行时 binder），类型面（`TLam` 槽、`TApp` 的 `Rig0` 实参、`TCon` 族参数、
  telescope）原样保留；CPS 的 `isEffResultTy` 因此仍有类型依据。擦除 binder / 类型实参
  **就是类型面**，有意保留；IR 侧 `IrLam` 不再携带擦除占位，节点类型槽都填成 `Just`
  （未知落 `IrTyOpaque`）。CPS 合成的续延 / 机器 binder 也带类型：续延是
  `IrTyFun dom ans`，值 binder 取绑定点的运行时类型（`let` / `case` / 实参 / 应用结果）；
  机器级对象（`Control` / 步进 / 续延恢复产物）无法命名但表示确定，落 `IrTyBoxed`；
  只有擦除多态与依赖符号仍落 `IrTyOpaque`。`Ir.Validate` 拒绝空的节点类型槽。
- binder 类型有两种口径：`annotTyOfTotal` 保留结构（`a -> b` 是 `Opaque -> Opaque`），是否
  可作为显式注解由 `irTyAnnotatable` 判定（含 `IrTyOpaque` / 类型变量 / `IrTyBoxed` 的不带
  注解）；顶层 λ 链优先用定义签名回填。IR 没有 fuel（结构上限按项规模派生）也不做内容寻址。
- 两个消费者 wasm / native 各自覆盖白名单子集；未实现的符号在 IR 校验期报
  `CG_RuntimeSymbolUnsupported`（后端构造子对外映射为 `CG_BackendRejected`），不做 trap 兜底。
  运行时（GC / 字符串 / I/O / 一次性续延）各后端自带。

## 相关阅读

- 编译链与 Core→IR 决策：[pipeline.md](pipeline.md)、[elaboration.md](elaboration.md)
- 两个后端：[../backends/index.md](../backends/index.md)
- 槽 kind 与性能观测：[../tooling/performance.md](../tooling/performance.md)
- 包依赖与层约束：[../tooling/packages.md](../tooling/packages.md)

# 架构：子系统地图与数据流

本文是 vuna 仓库的**子系统地图**：回答“改一个功能要在哪些模块动手、该跑哪段测试”。逐模块
职责见 [pipeline.md](reference/compiler/pipeline.md)，Core / 精化器见 [elaboration.md](reference/compiler/elaboration.md)，
语义见 [language.md](reference/language/language.md) / [types.md](reference/language/types.md) / [types.md](reference/language/types.md)，
自举 / 内建原语与宿主层见 [bootstrap.md](reference/compiler/bootstrap.md) / [primitives.md](reference/language/primitives.md)，
模块级接口缓存与输入寻址对象库存取见 [cache.md](reference/compiler/cache.md)（域表 / 命中判据 /
roots 与 GC / 编译器身份；排障用 `VUNA_IFACE_AUDIT=1` 双路径对拍）。

> 本页是**现状**地图；不变量与非目标见文末「边界」一节。

## 仓库分层

包按**区域**分布（目录即区域，依赖方向由 `checks/lib/tool-boundary.sh` 断言）：

- `packages/shared/`：编译器与工具都直接消费的基础层（`base` / `core` / `compiler-base` / `ir` /
  `plugin-kit` / `vunac-frontend` / `vunac-loader`），只依赖自身；
- `packages/compiler/`：编译流水线、驱动与入口（`vunac*` 六个包），依赖 shared ∪ compiler，**= 编译器闭包**；
- `packages/tools/`：插件、产品入口与工具库（含 `vunac-tool-api`），依赖 shared ∪ tools，永不进编译器闭包。

```text
packages/shared/core/lib/Core.vuna   （包 core：语言内建层；精化产物构建期生成为
                                   Vunac.Builtin.CoreState（不入库），Loader 以已精化模块预置；
                                   工具侧另有 CoreSurface 表面投影：导出表 + fixity）
packages/shared/compiler-base/lib/Vunac/Base/   （独立包 vunac-base：IR 与编译器共用的最低层）
├─ Loc Check Diagnostic{,.Codec,.Render,.Dedupe} Encoding Hash Version Store CompilerObs Intrinsics RuntimeSym
│               ErrorCatalog.vuna ErrorCatalog/{CatalogSupport,Internal,Codegen,Package,Resolve,Usage,Elab,Load,LexParse}
│                             位置/诊断模型、编码原语、摘要与身份、落盘层、内建真源
packages/shared/ir/lib/Vuna/Ir/              （独立包 vuna-ir：擦除后的中间表示，后端（含内建 native）的唯一输入面）
├─ Model Analysis RuntimeContract Validate Represent Anf Cps EffectDispatch TailMark Kinds FamilyShape
│  Alias Synthetic Codec Render   形状 / SCC / 运行时契约 / 校验 / 表示选择 / 变换 /
│                             kind 与布局 / 跨进程编码 / 调试文本
packages/compiler/vunac-native/lib/Vuna/Target/Native/  （native 后端，随编译器进闭包；模块名 Vuna.Target.Native.*）
├─ Abi Gc Model Module Render Runtime Audit Pal Repr Select Plugin   IR→x86-64 汇编文本
│                            （不 import Core / Elab）
packages/tools/target-wasm/lib/Vuna/Target/Wasm/      （独立包 vuna-target-wasm 插件：wasm 后端，不在编译器闭包内）
├─ Instr Model Module Render Runtime Types Plugin    IR→WAT 文本
packages/shared/vunac-frontend/lib/Vunac/Frontend/   （独立包 vunac-frontend：词法 / 语法 / TOML / 包图 / fixity）
├─ Ast AstView AstWalk AstWeight MacroMap Lexer Cst Parser Parser/State Toml Manifest
│               Reserved Canonical/{Ast,Pkg} Packages/{Pkg,Content,StateDir} Name Fixity
│                             词法（含无损 CST）/ 语法 / AST 投影 / vuna.toml / 规范编码 / 包图
packages/shared/vunac-loader/lib/Vunac/Loader/       （独立包 vunac-loader：模块图 / 名字解析 / flatten）
├─ Modules Resolve Load Expand ContentAddress CompilerId Layers ClosureGraph Selectors
│                             模块图 / 名字解析 / flatten / 地址与身份 / 层约束
packages/compiler/vunac-core/lib/Vunac/Core/           （独立包 vunac-core：Core TT / NbE）
├─ Term Eval Conv Canonical      Core TT / NbE / 定义性相等 / 规范编码
packages/compiler/vunac-elab/lib/Vunac/Elab/           （独立包 vunac-elab：双向精化）
├─ Sig Types Meta MetaSpans Case Dict Term{,.Impl,.Support} Data Class
│               InstName InstCoherence Driver Termination{,.Input,.Measure,.Visit,.Sct}
│               BuiltinEnv Match Records Derive Coverage Representation Usage Canonical   双向精化
packages/compiler/vunac-lowering/lib/Vunac/Lowering/   （独立包 vunac-lowering：Core→IR）
├─ Program Context TypeRender Entry ErasedView Checks    Core→IR 唯一入口（程序级表/类型表面/入口形态）+ 擦除视图 + Core 侧检查
packages/compiler/vunac-driver/lib/Vunac/              （独立包 vunac-driver：驱动 / 构建缓存 / CLI）
├─ Driver/      Dt/* Compile Cache CheckPolicy Iface Owner CompilerCli
│               Graph Target NativeBuild  输出模型 / facade / 后端驱动 / CLI
└─ Builtin/CoreState.vuna       packages/shared/core 的内建精化产物（构建期生成，不入库）
packages/compiler/vunac/app/Main.vuna   薄入口（自举链每一跳共用）
入口包 vuna（`packages/tools/cli/`，入口 `packages/tools/cli/app/Main.vuna`）：只有 `Vuna.Cli` / `Vuna.Cli.Discover`，
  负责插件发现、命令表合并与 argv 路由（见 [cli.md](reference/tooling/cli.md) §0）。
共享工具库 `vuna-toolkit-core`（`packages/tools/toolkit-core/lib/`：SourceScan / FixityCache / Changed /
  EffectExec / Cli.Args；`Vuna.Toolkit.CoreSurface` 是 `Core` 的构建期表面投影（导出表 + fixity，
  不入库），`FixityCache` 只消费它，不依赖 `vunac-driver`）与 `vuna-toolkit-semantic`（`packages/tools/toolkit-semantic/lib/`：Index（+子模块）/
  Interp / TypeRender）；JSON 在 vuna-json（`packages/tools/json/lib/`）：Vuna.Json（+ Frame/Rpc/Server）。
代价分析插件 vuna-cost（`packages/tools/cost/lib/`）：Vuna.Cost.{Bound,Size,Solve,Analyze,Table,Report,Frontier,Recompute,Spec,Plugin}，
  独立插件、不进编译器闭包；命令面 `vuna cost report|analyze|frontier|check|recompute`，口径见
  [cost.md](reference/tooling/cost.md)。
产品工具链包 vuna-toolchain（`packages/tools/toolchain/lib/`）：Doc / Search / Run / Add / Clean / Fetch /
  PackageStore / PackageIndex / Inspect.{Errors,Map,Spec} 与 {Commands,Wiring,Help,Err}。
测试入口（包内模块 case / family / sidecar）在独立插件 `packages/tools/test`（二进制 `vuna-test`）；
维护命令（测试 inventory / audit / ledger、obs（+子模块 Types/Read/Validate/Summarize/Run；
可观测性工具链，见 [observability.md](reference/tooling/observability.md)）、错误码文档、IR dump）
在 `packages/tools/dev`（二进制 `vuna-dev`；含门禁的规划与执行器 `vuna-dev verify`，只读 git、
`checks/` 与测试 inventory，直接 exec 插件二进制）。工具包与编译器之间只通过
`packages/tools/vunac-tool-api` 的 `Vunac.Tool.*` 投影交互（[tool-api.md](reference/tooling/tool-api.md)）。
依赖图：vuna → vunac → {vunac-frontend, vunac-core, vunac-loader, vunac-elab,
  vunac-lowering, vunac-native, vuna-ir, vunac-base} → vuna-base（vuna 也直接依赖 base）；
  native 后端在 `vunac-native` 包内（`--target native` 进程内完成）；vuna-target-wasm 只依赖
  base + compiler-base + ir，由编译器按 `--target wasm` 起进程。
测试库 vuna-test（模块根 packages/tools/test/lib/）：Test.{Case,Source,Driver,Expect,Host,Schedule,
  Engine,Report,Bundle,Project,Property,Matrix,Env,Harness,RealHost,Kit}，测试引擎的通用层（来源 / 驱动器 / Case 模型 / 断言 /
  宿主策略 / 调度与报告）；只依赖 vuna-base，不进编译器闭包；选择 / 分片 / LPT / 报告 / 退出码只在
  `Test.Driver` 一处实现，包内模块 case 与 family/sidecar 共用；vuna 自己的模块 case / family /
  sidecar / 矩阵适配在 packages/tools/test/app（见 [testing.md](reference/tooling/testing.md)）。
```

**包边界按消费者切，层方向由 manifest 声明**：每层一个包，`[dependencies]` 声明包间方向
（`vunac-frontend` → `vunac-loader` → `vunac-elab`；`vunac-core` 与 `vunac-frontend` 汇入
`vunac-elab`；`vunac-lowering` 消费 `vunac-elab` 与 `vuna-ir`；`vunac-driver` 依赖全部层，
`vunac` 只保留 app 入口并依赖 driver），
由 loader 在 import 时强制；包内方向用 `[layers]`（越层报 `LD_LayerViolation`，见
[packages.md](reference/tooling/packages.md) 的「层约束」）。`checks.ir-boundary` 只留
「必须 import 某模块」的正向断言与 IR 形状断言。
`Core` / `Elab` / `Loader` 的纯门面已删除，消费方直接 import 具体子模块
（如 `Core.Term` / `Core.Eval` / `Core.Conv`、`Loader.Load` / `Loader.Modules`、`Elab.*`）；
`Ir` 的校验入口在 `Ir.Validate`。数据定义只在叶子（`Core.Term`、`Elab.Types` 等）。
目标每模块 ≤~800 行；仍超标的集中在
`Frontend/Parser.vuna`、`Driver/Compile.vuna`、`Elab/Class.vuna`、`Elab/Term/Impl.vuna`，
行数以 `vuna-dev map` 为准。
`packages/compiler/vunac/app/Main.vuna` 的 import 闭包（含 `vunac-driver` / `vunac-frontend` /
`vunac-core` / `vunac-loader` / `vunac-elab` / `vunac-lowering` / `vunac-native` / `vuna-ir` /
`vunac-base` / `vuna-base` / `core`）是编译器闭包；`packages/tools/` 工具链与
`vuna-target-wasm` 在编译器闭包之外（黑名单 `nix/bootstrap/forbidden.txt`）；
`packages/shared/base/` 模块名即 API。

## 1. 编译链：Frontend → Loader → Elab → Codegen

**何时该看这里**：改语法、import / 模块解析、DT 精化规则、索引 unification、擦除 codegen。

```text
源文件
 → Frontend.Lexer.lexSource      （token + Pos/Span；lexSourceWithComments 一次给 token + 注释）
 → Frontend.Parser.parseSource   （offside layout → AST + imports；工具用 parseSourceWithComments）
 → Frontend.Packages.Pkg.contextForFile   （最近 vuna.toml + 依赖闭包 → PackageContext；无则 base-only）
 → Loader.Load.loadProject    （import 图 → flatten → 宏定义期处理 `Loader.Macro` → fixity 重排 → `Loader.Expand` 展开内置 / 用户宏 → 名字解析；自动导入：`Core` 恒可见且不能关闭，`Base` 必须显式 `import Base`）
 → Elab.Driver.elabProgramFull   （只读 Ast；Records/Derive 展开 → 精化）
 → Lowering.ErasedView                （运行时 TVar 下标归一化 + 校验；类型面保留）
 → Lowering.Program               （Core → Ir：表示/形态/入口分类，程序级检查）
 → Native.Module                     （IR → x86-64 汇编：runtime + 各模块 + Main）
 → Native.Render / build.sh          （文件集落盘；cc 链接）
```

**唯一装配**：`compile` / `build` 与语言夹具共用这条链（`check` 只跑精化与 codegen
检查，不装配 IR）；ad-hoc 单文件只是换包上下文（最近 manifest，无则 base-only），
flatten / 精化 / codegen 与包内模块相同——无第二套加载语义。

**native / wasm 的 IR 后段**：`Lowering.Program`（含族级去装箱）之后走
`Ir.Cps.cpsDefsMachine`（效应机器 + `Ir.TailMark` 尾位置标记）→ `Ir.Simplify`（共享的局部
化简；当前由 native 链调用）→ `Native.Module` / `Wasm.Module`。
`Ir.TailMark` 与 `Ir.Simplify` 都是共享实现；发射仍是各自后端（native `jmp`，wasm `return_call`）。

**运行时错误报告**：native 运行时在 `runtime.s` 里带 `dt_def_locs`（定义位置表：mangled
值名 → `定义名 (相对路径:行)`，路径按 `PackageContext` 的模块根/包目录归一）与回栈报告器；
入口动作在 `_start` 的 main 钩子里捕获运行时错误。详见
[debugging.md](reference/tooling/debugging.md)。

**名字解析三命名空间**：`Loader.Resolve` 的解析期状态是三个**分开**的表
（`Loader.Modules.Namespaces`：值 `nsValues` / 构造子 `nsCtors` / 类型 `nsTypes`，与导出
`kind` 的 `val` / `ctor` / `type` 一一对应）。类型位置只查类型表（退化：索引构造子 →
本模块类型层 def），值位置查值表（def → ctor → 导入值 / ctor → **类型作为项**的两级退路：
本模块类型名，再到导入模块导出的类型名）。
语义与边界见 [language.md 的「type / value 双命名空间」](reference/language/language.md)。

**运算符与 fixity**：parser 把中缀链直接降级成普通应用 `EApp (EVar op) [l, r]`（源码顺序、
右嵌套；括号、反引号与 section 写法来自树的表面形状 `Frontend.Cst`），section 由 parser
降级成 `EVar` / 单 binder λ，Loader 只折叠立即应用；
`Loader.Load` 按每个模块**自己的** import 闭包拼可见表（`fixitiesVisibleFrom` /
`moduleFixitiesVisible`，`dedupeFixitiesOf` 首现去重）在名字解析前调
`Frontend.Fixity.reorderProgram` 重排 / 换别名 / 展开 section。表来源 = 源码 `infix*` 声明
（`->` 由 `syntaxFixityDecls` 恒可见；未知符号运算符报错）；fmt / LSP / lint 用
`fixitiesForSource(In)` 取本文件可见闭包。详见 [operators.md](reference/language/operators.md)。

**模板字符串**：lexer 产出 `TTmpl`（洞内 token 原位保留），parser 组成 `EInterp`；`"""` 写法
记在 `Frontend.Cst.surfaceInterps`，AST 只保留语义分段。`Loader.Resolve` 在名字解析后
**降级**成 `Base.Class.Template.interp` 调用 + `++` 链（纯语法糖，Elab/codegen 看不到模板）。
fmt/lint/index/doc 只 parse，仍按 `EInterp` 处理。详见
[syntax.md](reference/language/syntax.md)。

**擦除 / 合一 / 定义形式**：类型层 / 擦除判据集中在 `Elab.Meta` 的一组具名谓词
（`isTypeLayerSignature` 判定义签名、`isTypeDomain` 判 binder 域、`isKindWithCtx` 判隐式域放行、
`isFamilyKindValue` 判类型族参数），擦除链只有一条（`isTypeDomain` → `piBinderRig` →
`Core.rigOfBinder`，读取侧统一 `Core.rigIsErased`）；运行时类型不可命名时
（卡住的类型族应用）另走「不透明擦除值 + 恒等 cast」表示（插入条件
`needsRuntimeCastFlag`，见 [effects.md](reference/language/effects.md) §5）；元变量求解在
`Core.Conv.solveMeta`（created-depth 随 `Sols` 就地检查，非空 spine 走 Miller pattern）；
已解元变量进项只经 `Elab.Meta.zonkTerm`；`axiom` 是无体擦除定义（`DtAxiom`，运行时使用由
`Lowering.Checks.checkNoAxiomRuntime` 拒绝），定义参数少于签名时 body 的类型须与剩余 Pi
η-收缩相容（不合成额外 λ）。细节见 [elaboration.md](reference/compiler/elaboration.md)。

**相等 / 实例 / 证明**：`==` / 比较是证据驱动的（Int/String 内建或 `Eq` / `Ord` 字典，
无泛型兜底）；约束实例与参数化 `deriving` 可用，命名实例不存在；隐式值参数 `{x : a}` 与
构造子 η 展开在 `Elab.Meta`；`DtDef` 带来源 span。class / 实例语义见
[records.md](reference/language/records.md)。

**内建语义单一真源**：`Vunac.Base.Intrinsics` 是运行时符号 / 签名 / arity / 归约 /
可见性的唯一真源；每个内建直接用闭合的 `intrinsicSym : IrRtContractSym`
（契约符号集在 `Base.RuntimeSym`），名字写错是编译错误。`Loader.Resolve`（arity、放行）、
`Elab.BuiltinEnv`（签名）、`Core.Eval`（归约）、`Lowering.Program`（目标 → IR 节点）都消费它；native 运行时实现直接按契约表生成。内置身份按声明 symbol 判定：`Bool` / `List` / `Nat` 是
`Core` 的普通 data（`Base.Data.Bool` / `Base.Data.List` / `Base.Data.Nat` 重导出），
不按短名。

擦除检查由 `Lowering.Program.checkProgramOf` 负责（判据 `Core.rigIsErased`）；不透明字段的
判定也在 Lowering（`ctorOpaqueFlagsOf`），后端只把 `IrTyOpaque` / `IrCast` 映射成自己的
不透明值槽与恒等转换。核心求值路径（`vuna test` 纯测试 / REPL 的纯表达式）
走同一精化链后由 `Driver.Dt.Eval.dtEvalFile` 求 `main`（纯求值：只展示 `Int`/`String`/`Bool`，
任何 `main : Eff ...` 报错并提示 `compile`）。

**入口符号**：`Driver.Dt.Check.dtCheck` / `dtCheckTargetParts` / `dtCheckTargetWithIfacesParts` / `Driver.Dt.Emit.dtSplitProjectParts` / `Driver.Dt.Eval.dtEvalFile` /
`dtEvalExpr`；`Loader.Load.loadProject*` / `resolveProject`；`Elab.Driver.elabProgramFull`
（洞目标 `goalsOfProgram`）、`Elab.Termination.checkTerminationDecls`、`Elab.Match.multiToExpr`、
`Core.Eval` / `Core.Conv`；`Vunac.Base.Intrinsics.findIntrinsic`；
`Lowering.Program.*`（Core→IR）、`Vuna.Target.Native.*`；
`Driver.Owner.splitMetaOf`（声明归属）、`Lowering.Program.lowerUnitCheckedFrom`（模块级
lowering）；CLI 经 `Driver.Compile.*` 接 `Driver.CompilerCli`。

**通常连带改动**：语法 = `Frontend.{Lexer,Parser,Ast}` + `Fmt` + `Elab.Term` / `Elab.Match` +
`Codegen`；名字解析 = `Loader.{Modules,Resolve,Flatten,Expand}`；类型规则 = `Elab.*` +
`Elab.{Records,Derive}` + `Codegen`；单元归属 = `Driver.Owner`；诊断 =
`Base.Diagnostic` / `Base.Loc` + 各阶段 `Diagnostic` + golden（模型见
[diagnostics.md](reference/compiler/diagnostics.md)）。测试：`--area compiler-frontend*` / `compiler-core`；包构建 / codegen 与上下文回归用 `--area tests`。

**native 后端**：`IR --Native.Module.build--> NativeProgram --Native.Render--> runtime.s + <Module/Path>.s`
由编译器进程内落盘、CLI 的 `build` 分支调 `cc` 链接成静态 ELF；
编译器侧驱动是 `Vunac.Driver.Target.compileBackend`（`--target native` 走 `dispatchNative`）。
覆盖 Int/Nat/Bool 纯值 + String
（字面量 / `++` / `strFromInt` / `strLength` / `strAt` / `strSubstring` / `strHash` /
`strShow` / 字符串相等 / String 入口）与堆段 + 尺寸类复用 + 两代标记-清扫 GC；支持面、
ABI 与值表示见 [native.md](reference/backends/native.md)，运行时符号、GC、验证与边界见
[native-runtime.md](reference/backends/native-runtime.md)，native 自举的读数与成本形状见
[native-selfhost.md](reference/backends/native-selfhost.md)。

**wasm 后端**：`IR --Wasm.Module.build--> WasmModule --Wasm.Render.renderModule-->
main.wat`，再由 CLI 的 `build` 分支跑 `build.sh`：`wasm-tools parse` 汇编成 `main.wasm`，
再经 `wasm-opt`（binaryen）优化（`--wasm-opt N`，0..3，默认 3）；编译器侧驱动同样是
`Vunac.Driver.Target.compileBackend`，落盘在 `vuna-target-wasm` 插件里。支持 Int/Nat/String/Bool 纯值、`let`/`if`、
顶层饱和调用、Nat 结构递归与 `++` 链；WasmGC 表示、WAT 稳定布局与运行时符号覆盖见
[wasm.md](reference/backends/wasm.md)。

## 2. 包与 workspace

**何时该看这里**：改 `vuna.toml`、workspace 成员、依赖 DAG、`[export]` 可见性、包上下文。

```text
vuna.toml → Frontend.{Toml.parseToml, Manifest.parseManifest/validateManifest}
 → Frontend.Packages.Pkg.loadPackage / workspacePackages（DAG、模块根）
 → contextForFile（最近 manifest + 依赖闭包）| contextForDir（工具/REPL 从 cwd）
   | locateBase（无 manifest → base-only：`VUNA_BASE` 或 exe 相对布局，失败报错）
 → Loader.loadProject（PackageContext → Project）
```

**入口符号**：`Frontend.Packages.Pkg.loadPackage` / `workspacePackages` / `findManifestDirMaybe` /
`contextForFile` / `contextForDir` / `locateBase`
（`PackageContext` 抽象 + `contextPackage` / `contextRoots` / `contextDir`）；
`Loader.Load.loadProject*` / `resolveProject`；CLI 在
`Driver.Compile.checkPackage` / `compileToDir`。

**约束**：Toml/Manifest 不碰 I/O，Pkg 只做 lexical 规范化；**每个源文件唯一包上下文**，
目录入口 `check/build <dir>` 直接 `loadPackage` 只认该目录 manifest（不向上找）；跨包只认
依赖包 `[export]`，隐藏模块报错；依赖图 DAG、包名唯一；`[package]` 只接受 `name`（本仓库没有
`[capabilities]` / `[trust]` / `[privileged]` 段，也没有自动导入开关）。
**依赖定位**：`path` 依赖 = 工作树目录（可变输入）；`git`/`url` 依赖 = 项目内物化视图
`<项目根>/.vuna/packages/pkgs/<内容摘要>`（`vuna deps fetch` 写入，check/build 只读）。
摘要规则与布局见 [packages.md](reference/tooling/packages.md)，已决取舍见 [decisions.md](decisions.md)。
测试：`--area tests` + 对应的 sidecar / 模块 case case。

## 3. 产品 CLI 工具链（`packages/tools/` 与 `packages/shared/plugin-kit/`）与编译器闭包边界

**何时该看这里**：改 `vuna` 子命令、fmt/lint/repl/doc/test/map、解释器 facade、插件发现。

- 入口二进制 `vuna`（`packages/tools/cli/`）只做发现与路由：扫 `<exeDir>` / `$VUNA_EXEC_PATH` 上的
  `vuna-*` 插件，用 `--vuna-describe` 取回命令表，再把 argv 原样转交拥有该命令的插件进程。
  余下命令与 `Vuna.Toolchain.{Commands,Wiring,Help}` 在 `packages/tools/toolchain/`（二进制 `vuna-toolchain`）；
  `fmt` / `lint` / `lsp` / `repl` 各自是独立插件包（`vuna-fmt` / `vuna-lint` / `vuna-lsp` / `vuna-repl`；
  `vuna-fmt` 同时拥有格式化引擎 `Vuna.Fmt.*`），共享实现在 `packages/tools/toolkit-core/` / `packages/tools/toolkit-semantic/`，JSON 在
  `packages/tools/json/`；命令面数据模型与纯解析在
  `packages/shared/plugin-kit/`（协议见 [cli.md](reference/tooling/cli.md) §0）。
- `Vuna.Toolkit.Interp.interpretFile/evalExprInfoWithAux`（`PackageContext` 入参，
  实际 `Driver.Dt.Eval.dtEvalFile`）、`Vuna.Repl.runRepl`（`:type/:load/:reload/:browse`）、
  `Vuna.Toolchain.Run.runRun`（`vuna run`）、`Test.Runner`（`UnitOpts`：filter / list / verbose / fail-fast / jobs / timeout）、`Vuna.Toolchain.Doc.runDoc`（docstring -> 单文件 HTML；`Vunac.Frontend.DocComments` + `Vuna.Toolchain.Doc.{Model,Prose,Html,Run}`）、
  `Vuna.Toolchain.Search.runSearch`、`Vuna.Toolkit.SourceScan.collectVunaFiles`；fmt/lint 见 `Fmt.formatSourceWith` /
  `Lint.runLint`；诊断渲染（short/human/JSON）见 `Base.Diagnostic.Render`（模型见
  [diagnostics.md](reference/compiler/diagnostics.md)）；效果显式化：`packages/tools/{cli,toolchain}/lib` 与 compiler 壳层
  都是显式 `Eff`——`runCompilerCliFor : … -> Eff [] Int`，`packages/tools/cli/lib/Vuna/Cli.vuna`、
  `packages/tools/toolchain/lib/Vuna/Toolchain/Run.vuna`、`packages/tools/repl/lib/Vuna/Repl.vuna`、`packages/tools/lsp/lib/Vuna/Lsp.vuna` 与三个 `app/Main.vuna` 直接 bind；`Driver/CompilerCli` 的打印/诊断/子进程/recovery 全部显式，
  `CliOpts` 是显式参数；`Base.Diagnostic.Render` 语言也是显式 `lang` 参数。
  API 文档与检索见
  [doc.md](reference/tooling/doc.md)，调试工作流见 [debugging.md](reference/tooling/debugging.md)。
- **代价分析（`vuna-cost`，工具链侧，不进编译器闭包）**：`Vuna.Cost.Spec` 注册
  `vuna cost report|analyze|frontier|check|recompute`；`Vuna.Cost.Report.analyzeRoots` 逐定义分析源码、
  `deltaOf` 做基线差分，`Vuna.Cost.Project.analyzeProject` 按 import 拓扑序算跨模块摘要，
  `Vuna.Cost.Frontier.frontierOfTexts` 从入口展开调用图并分类断点，
  `Vuna.Cost.Recompute.recomputeAll` 做表条目重算，表与偏序在
  `Vuna.Cost.Table` / `Vuna.Cost.Bound`。两道基线分别由 `checks.vuna-cost-audit`（表侧重算）与
  `checks.vuna-cost-regression`（差分，bump；参照是上一版发布的 `cost-baseline.jsonl`，
  只判共同定义上的变差）守；覆盖与探针也在 `checks.vuna-cost-audit` 内。语义与已知边界见
  [cost.md](reference/tooling/cost.md)。
- 进程执行只在 `Driver.CompilerCli.runIn`（`@vuna@prim_eff_runIn`）。
- **stdio / socket server 公共层**（工具链，不进编译器闭包）：`Vuna.Json.Frame`（字节级
  `Content-Length` 帧 + 16 MiB 上界）、`Vuna.Json.Rpc`（JSON-RPC 信封与错误码）、
  `Vuna.Json.Server.serveConnection`（读帧 → 分发 → 发帧的连接循环）；LSP 共用这一层，
  传输与退出策略由调用方传入。
- **运行时效应（Layer 1–3）**：`prim_effectPerformId` / `prim_effectHandleId` 把一次性
  续延接入 `Base.Effect.Core`（开放行 + 单实例效应族 + 一阶效应）。native direct 路径用
  堆上 handler 帧（`d_handle` / `d_perform` / `d_resume`，按单个整数 keyId 匹配）；wasm 与
  回退路径跑库机器（`Control` 循环 + 帧链）。handler 退出时执行每纤程 cleanup 栈
  （`prim_cleanupPush` / `prim_cleanupPop`），`bracket` / `finally` 的 release 因此在非
  `Exn` abort 时也会跑。native 运行时包含单线程 fiber 调度器（`fiber_new` / `fiber_switch`）：
  main 钩子把 main 跑成 fiber 0；不暴露用户可写的 `prim_sched*`（`Base.EffSched` 已删除）。
  核心求值路径不执行运行时效应（见 [effects.md](reference/language/effects.md) §8）。
- **闭包边界**：工具链永不进编译器闭包（`packages/compiler/vunac/app/Main.vuna` 闭包不含 `Vuna.*`
  工具模块；`nix/bootstrap/forbidden.txt` 黑名单）；效应边界**不由 manifest 门控**：没有
  `[capabilities]` / `[trust]` / `[privileged]`，`prim_*`（纯原语）对任何包可见
  （用户包/ad-hoc 也可直调）。宿主层原语是隐藏的 `@vuna@prim_eff_*` / `@vuna@host@*`
  （只有第一方包可引用，只由 base 的 handler 与编译器/工具链内部使用）；用户面的唯一入口是
  `Base.Effect.Core.*` 标签 + handler。原语返回 `Eff []` 动作（只在 `main` 执行，
  钩子是 `v_main 0`）。放行口径见 [effects.md](reference/language/effects.md) §8.6。

## 4. LSP 与索引（工具链侧，不进编译器闭包）

- `Vuna.Lsp.runLsp`：JSON-RPC over stdio；帧按字节读（`Vuna.Json.Frame` +
  `Vuna.Json.Server.serveConnection`，body 后无换行，见
  [tooling.md](reference/tooling/index.md) §2）；诊断走 `Pkg.contextForFile` + DT 精化；
  hover = 洞目标（容错查询，未解洞也给目标+上下文）→ `Vuna.Lsp.Bindings`（模块名 + 局部绑定，
  parse 级、不依赖 Index）→ Index 符号；definition 同序（模块名 → 目标文件 `module` 头 /
  局部 binder → Index）；另有 formatting / documentSymbol / references / completion /
  codeAction（lint quick fix）/ lint 诊断；`Vuna.Lsp.Semantic` 提供 semanticTokens/full
  （CST 词法流 + 声明表），`Vuna.Lsp.Highlight` / `Vuna.Lsp.Folding` 提供 documentHighlight
  与按缩进的 foldingRange。
- `Vuna.Toolkit.Index`：parse 级索引 v3（`vuna-dev map` / `vuna-dev api`，`symDoc` / `symType`）；每次调用在
  进程内重建（不落对象库）；`Vuna.Toolchain.Search` 消费它做名称/doc/类型检索。

## 5. 自举链：bootstrap.lock → vunac-bootstrap → vunac-native → 组装产物

**何时该看这里**：改 `packages/compiler/vunac/`、怀疑锚点失效、要更新 `bootstrap.lock`、改 Nix 构建图。

```text
bootstrap.lock（发布产物 .tar.zst）→（nix 解包 + sha256 校验）→ vunac-bootstrap（stage 0）
  →（pack --target native --out s1 compiler；sh s1/build.sh）→ stage1（vunac-native）
  →（stage1 再编同一份源码）→ stage2 → stage3；stage2 == stage3
```

仓库里没有编译器源码的生成物：`bootstrap.lock` 指向 GitHub Release 里的二进制，nix 解包后
得到 stage 0。`checks.bootstrap-selfhost` 跑 stage1 → stage2 → stage3 并断言
`stage2 == stage3`（二进制；`.s` 只做审计），改了 codegen 时 stage1 与 stage2 不同是正常的。

产品侧不是一次整包构建：每个库包（含 `compiler`）一个派生，接上直接依赖的
包状态后只 `check` 自己（写模块接口）。每个插件派生按 manifest 的直接依赖拷对应的库 store，
再只构建自己的包（`vuna-cli` / `vuna-toolchain` / `vuna-target-*` / `vuna-dev`）。
编译器是 `vunac-native`；`vunac-native-with-<backend>` 只把选定的 wasm 插件拷进同一个
`bin/`（native 后端在进程内，`-with-native` 是宿主别名）。`vunac-native` 由
`vunac-bootstrap`（stage 0）编出。开发 / 测试 exec path 与 PR 门禁的编译器都用锚点
（`vunac-bootstrap`），stage 1 只用于自举门禁；三跳各是一个 Nix 派生
（`.#vunac-stage1/2/3`），bump 门禁在 stage2 上跑全量并留下 proof，**发布**用同一批派生
组装产物、重建产品 bundle（`VUNA_BOOTSTRAP_LOCAL`）；stage2 与发布资产的 stage3 逐字节相同
（[release.md](reference/process/release.md) §7）。`vuna` 是
面向最终用户的完整捆绑包，Nix 生态
与自动化不依赖它。入口用可执行文件自身位置做插件发现，所以安装是拷贝而不是链接。改一个插件
只重建它的派生；编译器身份 `cache-tag` 随每个产物安装
（见 [cache.md](reference/compiler/cache.md)「编译器身份」）。

命令 / 入口：`pack --no-compile --out`（native 后端逐模块 codegen）、
`scripts/release/pin-bootstrap.sh`、`checks.bootstrap-selfhost`。**硬不变量**：
锚点能编译当前源码；链路 fixed point（stage2 == stage3）；锚点只含编译器闭包（工具链与
wasm 插件在编译器闭包之外）。口径见 [bootstrap.md](reference/compiler/bootstrap.md)。

## 改一处 → 跑什么

测试按 `--area` 选影响面（family 的 `[case].areas` / `@tag area:`）；改到编译器闭包时再加
`checks.bootstrap-selfhost`。默认先跑小范围，合并队列跑 `merge`，全量门禁在 bump。

| 你改了什么 | 最小验证 |
| --- | --- |
| `packages/tools/cli/` / `packages/tools/toolchain/` / `packages/tools/toolkit-core/` / `packages/tools/toolkit-semantic/` | `--area toolchain` + `vuna check --lib --app .` |
| `packages/shared/base/`（含效应 monad / `log!` / `dbgShow` / `assert`） | `--area base` + `vuna check --lib --app .` |
| `packages/compiler/vunac*/` 语法 / 类型 / 精化 / 擦除 | `--area compiler-frontend*` / `compiler-core` + `checks.bootstrap-selfhost` |
| `packages/shared/ir/` | `--area ir` + `checks.ir-boundary` |
| 代价分析（`packages/tools/cost/`、表 / 基线） | `--area cost` + `vuna test packages/tools/cost` + `checks.vuna-cost-*` |
| codegen 运行时 / main 钩子 / 位置表 | `--area codegen-native` / `runtime` + `checks.bootstrap-selfhost` |
| 观测 / 日志（`VUNA_OBS*` / `VUNA_LOG*`） | `--area obs` + `checks.vuna-obs-*` + `vuna check --lib --app .` |
| 多线程原语（`Base.Thread` / native `clone` + futex） | `--area runtime` + `vuna test packages/shared/base` |
| CLI 工具（`run` / `test` 选项 / REPL / LSP） | `--area toolchain` + `vuna test packages/tools/lsp --only lsp/` |
| 工具链 / 插件自身（fmt/lint/dev/后端） | `scripts/dev/dev-loop.sh -p <pkg> -- <cmd>` |
| 包构建产物 / `vuna.toml` | `--area tests` + `vuna check --lib --app .` |
| Nix / checks | `checks` 门禁 + `nix build .#vunac-native` |
| 文档 | `checks.vuna-docs-lint` + `check:context-budget` |

```console
nix develop .#check -c vuna-test --all --area toolchain --cost fast
nix develop .#check -c vuna-test --all --only <owner/family>
```

## 边界：不变量与非目标

判断「某需求该不该进核心」先看这一节，再看对应域参考页。这里只留当前成立的边界；
设计论证与历史决策进 [`decisions.md`](decisions.md) 或 issue。

### 不变量

1. **一种表示只服务一个抽象层**：CST / Core / 擦除后 IR / 效应机器 / 后端 IR 之间只有显式转换。
2. **一切产物都是其内容哈希的纯函数**：没有手工失效路径。
3. **只有一个输入寻址对象库**：CLI、LSP、REPL、测试、文档都是它的客户端。
4. **语法是数据且作用域化**：宏、DSL、运算符优先级共用同一套可见表。
5. **工具链不进编译器闭包**：`bootstrap.lock` 指向的产物只含编译器入口闭包，工具链与
   wasm 插件不进编译器闭包（`nix/bootstrap/forbidden.txt`）。
6. **一份 IR 驱动所有后端**：后端之间只差运行时契约，不差语义。
7. **工具从编译器派生，不从文本模式派生**。
8. **自举闭环**：当前锚点是上一版发布的自举产物（`bootstrap.lock`）；细节见
   [`bootstrap.md`](reference/compiler/bootstrap.md)。
9. **确定性**：相同输入产生逐字节相同的产物。
10. **可观测**：每个工作单元都有 span，任何「慢」都能归因到一个节点。
11. **宏携带 span**：任何展开都能回溯到用户源码位置。

### 非目标

- 不把 LLVM / MLIR 作为后端基础设施；仓库里不再保留 LLVM 后端。
- 不做第二套类型检查器、第二套 codegen、第二套加载语义。
- 不提供动态逃生舱：无运行时反射、无动态派发、无 `any` 类类型。
- 不在核心里出现 web 专有词汇或特判。
- 不为每种 DSL 手写编辑器插件；工具语义化是唯一路径。
- 不做包分发协议（签名 / 撤销 / 透明日志 / 账户 / 多源索引）。
- 不引入归档 / 解压原语来支持 tarball 依赖。
- 不为并行而并行、不为多后端而多后端、不为宏而宏。
- 不把 wasm 后端做成系统级运行时：进程 / 信号 / 网络 / 线程同步原语 / stdin 不在契约内
  （线程调度子集按单线程顺序退化；见 [`wasm.md`](reference/backends/wasm.md)）。
- 不走「先做框架、再回头补语言」的顺序。

### 分层表示

每层只有一种类型；相邻层之间只有一个显式转换函数，每层配一个校验入口与一个确定性 dump。

| 层 | 类型 | 该层负责的不变量 |
| --- | --- | --- |
| CST | 无损具体语法树（节点 + span + trivia） | 逐字节还原源码；trivia 属于树 |
| Ast | surface 语法 | 只表示源码写出的构造（含糖） |
| Core | 类型论核心 | 带类型、元变量、隐式参数与用量标注 |
| 擦除后 Core | Core 规范化 | 无元变量、无隐式、无擦除位可达 |
| IR | 运行时形状 | 显式、带类型、well-scoped、无元变量 |
| 效应机器 | 显式帧与续延 | 同一组机器原语，两个后端同一语义 |
| 后端 IR | 目标形状 | 只差运行时契约与目标文本 |

新增层类型必须先满足任一条：节点语义变了；有独立消费者或独立缓存身份；能表达上层表达
不了的不变量。规范化与 pass 不新增类型，但规范化要有幂等断言，pass 前后要跑该层校验。

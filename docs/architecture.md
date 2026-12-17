# 架构：子系统地图与数据流

本文是仓库的**子系统地图**：改一个功能要在哪些模块动手、该跑哪段测试。逐模块职责见
[pipeline.md](reference/compiler/pipeline.md)，Core 与精化器见
[elaboration.md](reference/compiler/elaboration.md)，语义见 [language.md](reference/language/language.md) /
[types.md](reference/language/types.md)，自举与宿主层见
[bootstrap.md](reference/compiler/bootstrap.md) / [primitives.md](reference/language/primitives.md)，
缓存与对象库见 [cache.md](reference/compiler/cache.md)。

> 本页是**现状**地图；不变量与非目标见文末「边界」。

## 仓库分层

包按**区域**分布（目录即区域，依赖方向由 `checks/lib/tool-boundary.sh` 断言）：

| 区域                 | 含义                                                           |
| -------------------- | -------------------------------------------------------------- |
| `packages/shared/`   | 编译器与工具都直接消费的基础层，只依赖自身                     |
| `packages/compiler/` | 编译流水线、驱动与入口，依赖 shared ∪ compiler，属于编译器闭包 |
| `packages/tools/`    | 插件、产品入口与工具库，依赖 shared ∪ tools，永不进编译器闭包  |

```text
shared    core（Core.vuna，构建期生成 CoreState / CoreSurface，不入库）
          base（Base.*，标准库，进编译器闭包）
          compiler-base（Vunac.Base.*：位置 / 诊断 / 编码 / 摘要 / 落盘 / 内建符号表）
          ir（Vuna.Ir.*：形状 / SCC / 运行时契约 / 校验 / 表示 / 变换 / 跨进程 codec）
          vunac-frontend（词法 / 语法 / TOML / manifest / 包图 / fixity）
          vunac-loader（模块图 / 名字解析 / 展平 / 地址与身份 / 层约束）
          plugin-kit（命令面数据模型、纯参数解析与 describe 协议）
compiler  vunac-core（Core TT / NbE）        vunac-elab（双向精化）
          vunac-lowering（Core → IR）         vunac-driver（驱动 / 缓存 / CLI）
          vunac-native（Vuna.Target.Native.*，IR → x86-64 汇编）
          vunac（apps/Main.vuna 薄入口，自举链每一跳共用）
tools     target-wasm（Vuna.Target.Wasm.*，wasm 后端插件，不在闭包）
          vunac-tool-api（Vunac.Tool.* 投影，唯一允许工具 import 驱动 / 精化的包）
          dev（vuna-dev：测试账本 / obs / 错误码 / IR dump / verify）
          cli（vuna，只做插件发现与路由）    toolchain（vuna-toolchain）
          toolkit-core / toolkit-semantic（SourceScan / Index / Interp / TypeRender）
          test（Test.* 通用层）  fmt / lint / lsp / repl / cost / json / obs / release
```

**包边界按消费者切，层方向由 manifest 声明**：`[dependencies]` 声明包间方向
（`vunac-frontend` → `vunac-loader` → `vunac-elab`；`vunac-core` 汇入 `vunac-elab`；
`vunac-lowering` 消费 `vunac-elab` 与 `vuna-ir`；`vunac-driver` 依赖全部层；`vunac` 只留 apps
入口），由 loader 在 import 时强制；包内方向用 `[layers]`（越层报 `LD_LayerViolation`，见
[packages.md](reference/tooling/packages.md)「层约束」）。`checks.ir-boundary` 只留正向断言与
IR 形状断言。数据定义只在叶子（`Core.Term`、`Elab.Types` 等），消费方直接 import 具体子模块。
目标每模块 ≤~800 行，超标的以 `vuna-dev map` 现值为准。

`packages/compiler/vunac/apps/Main.vuna` 的 import 闭包（含 `vunac-*`、`vuna-ir`、`vunac-base`、
`vuna-base`、`vuna-prelude`）是编译器闭包；`packages/tools/` 与 `vuna-target-wasm` 在闭包之外
（黑名单 `checks/data/forbidden.txt`）。

## 1. 编译链：Frontend → Loader → Elab → 代码生成

**何时该看这里**：改语法、import / 模块解析、DT 精化规则、索引合一、擦除代码生成。

```text
源文件
 → Frontend.Lexer.lexSource      （token + Pos/Span；lexSourceWithComments 也给注释）
 → Frontend.Parser.parseSource   （offside layout → AST + imports）
 → Frontend.Packages.Pkg.contextForFile   （最近 vuna.toml + 依赖闭包；无则 base-only）
 → Loader.Load.loadProject    （import 图 → 展开 → fixity 重排 → 名字解析；`Core` 恒可见，`Base` 显式 import）
 → Elab.Driver.elabProgramFull   （Records/Derive 展开 → 精化）
 → Lowering.ErasedView           （运行时 TVar 下标归一化 + 校验；类型面保留）
 → Lowering.Program              （Core → Ir：表示 / 形态 / 入口分类，程序级检查）
 → Native.Module                （IR → x86-64 汇编：runtime + 各模块 + Main）
 → Native.Render / build.sh     （文件集落盘；cc 链接）
```

**唯一装配**：`compile` / `build` 与语言夹具共用这条链（`check` 只跑精化与代码生成检查，
不装配 IR）；ad-hoc 单文件只是换包上下文，展平 / 精化 / 代码生成与包内模块相同。

**IR 后段**：`Lowering.Program` 之后走 `Ir.Cps.cpsDefsMachine`（效应机器）与
`Ir.TailMark`；native 链再跑 `Ir.Simplify`。发射各归后端（native `jmp`，wasm `return_call`）。

**运行时错误报告**：native 运行时的 `runtime.s` 带 `dt_def_locs`（mangled 值名 →
`定义名 (相对路径:行)`）与回栈报告器，入口动作在 `_start` 的 main 钩子里捕获错误；详见
[debugging.md](reference/tooling/debugging.md)。

**三个命名空间**：`Loader.Modules.Namespaces` 分开维护值 / 构造子 / 类型三张表，与导出 `kind`
一一对应。类型位置只查类型表；值位置查值表（本模块 def → ctor → 导入值 / ctor → 类型作为项）。
语义见 [language.md](reference/language/language.md)「type / value 双命名空间」。

**运算符与 fixity**：parser 把中缀链降级成普通应用 `EApp (EVar op) [l, r]`；section 的书写形态
记在 `Frontend.Cst.CstSurface.cstSection`，parser 降级成 `EVar` / 单 binder λ。`Loader.Load` 按
模块自己的 import 闭包拼可见表（`fixitiesVisibleFrom` / `moduleFixitiesVisible`，
`dedupeFixitiesOf` 首现去重），在名字解析前调 `Frontend.Fixity.reorderProgram` 重排 / 换别名 /
展开 section；`->` 由 `syntaxFixityDecls` 恒可见，未知符号运算符报错。fmt / LSP / lint 用
`fixitiesForSource(In)`。详见 [operators.md](reference/language/operators.md)。

**模板字符串**：lexer 产出 `TTmpl`，parser 组成 `EInterp`；`Loader.Resolve` 在名字解析后降级成
`Base.Class.Template.interp` + `++` 链（纯语法糖）。fmt / lint / index / doc 只 parse。详见
[syntax.md](reference/language/syntax.md)。

**擦除 / 合一 / 定义形式**：类型层与擦除判据集中在 `Elab.Meta` 的具名谓词
（`isTypeLayerSignature` / `isTypeDomain` / `isKindWithCtx` / `isFamilyKindValue`），擦除链只有
`isTypeDomain` → `piBinderRig` → `Core.rigOfBinder`，读取侧统一 `Core.rigIsErased`；运行时类型
不可命名时走「不透明擦除值 + 恒等 cast」（`needsRuntimeCastFlag`，见
[effects.md](reference/language/effects.md)「表示」）。元变量求解在 `Core.Conv.solveMeta`，
已解元变量只经 `Elab.Meta.zonkTerm` 进项；`axiom` 是无体擦除定义（`DtAxiom`，运行时使用由
`Lowering.Checks.checkNoAxiomRuntime` 拒绝），少于签名的定义按 η 收缩检查。细节见
[elaboration.md](reference/compiler/elaboration.md)。

**相等 / 实例**：`==` / 比较是证据驱动的（Int/String 内建或 `Eq` / `Ord` 字典，无泛型兜底）；
约束实例与参数化 `deriving` 可用，命名实例不存在。class / 实例语义见
[records.md](reference/language/records.md)。

**内建语义单一真源**：`Vunac.Base.Intrinsics` 是运行时符号 / 签名 / arity / 归约 / 可见性的唯一
真源（契约符号集在 `Base.RuntimeSym`）；`Loader.Resolve`、`Elab.BuiltinEnv`、`Core.Eval`、
`Lowering.Program` 都消费它，native 运行时按契约表生成。`Bool` / `List` / `Nat` 是 `Core` 的普通
数据，按声明 symbol 判定身份。擦除检查由 `Lowering.Program.checkProgramOf` 负责，不透明字段判定
在 Lowering（`ctorOpaqueFlagsOf`）。核心求值路径（`vuna test` 纯测试 / REPL）由
`Driver.Dt.Eval.dtEvalFile` 求 `main`；`main : Eff ...` 报错并提示 `compile`。

**入口符号**：`Driver.Dt.Check.dtCheck` / `dtCheckTargetParts` / `dtCheckTargetWithIfacesParts`、
`Driver.Dt.Emit.dtSplitProjectParts`、`Driver.Dt.Eval.dtEvalFile` / `dtEvalExpr`；
`Loader.Load.loadProject*` / `resolveProject`；`Elab.Driver.elabProgramFull`（洞目标
`goalsOfProgram`）、`Elab.Termination.checkTerminationDecls`；`Core.Eval` / `Core.Conv`；
`Vunac.Base.Intrinsics.findIntrinsic`；`Lowering.Program.*`；`Vuna.Target.Native.*`；
`Driver.Owner.splitMetaOf`；CLI 经 `Driver.Compile.*` 接 `Driver.CompilerCli`。

**连带改动**：语法 = `Frontend.{Lexer,Parser,Ast}` + `Fmt` + `Elab.Term` / `Elab.Match` +
代码生成；名字解析 = `Loader.{Modules,Resolve,Expand}`；类型规则 = `Elab.*` +
`Elab.{Records,Derive}` + 代码生成；单元归属 = `Driver.Owner`；诊断 =
`Base.Diagnostic` / `Base.Loc` + 各阶段 `Diagnostic` + golden（见
[diagnostics.md](reference/compiler/diagnostics.md)）。测试：`--area compiler-frontend*` /
`compiler-core`；包构建 / 代码生成与上下文回归用 `--area tests`。

**native 后端**：`IR --Native.Module.build--> NativeProgram --Render--> runtime.s + <Module/Path>.s`，
编译器进程内落盘，CLI 的 `build` 分支调 `cc` 链接成静态 ELF；驱动是
`Vunac.Driver.Target.compileBackend`。支持 Int/Nat/Bool 纯值 + String 与堆段 + 两代标记-清扫 GC；
支持面、ABI 与表示见 [native.md](reference/backends/native.md)，运行时与 GC 见
[native-runtime.md](reference/backends/native-runtime.md)，自举读数见
[native-selfhost.md](reference/backends/native-selfhost.md)。

**wasm 后端**：`IR --Wasm.Module.build--> WasmModule --Render--> main.wat`，CLI 的 `build` 分支跑
`build.sh`（`wasm-tools parse` + `wasm-opt`，`--wasm-opt 0..3` 默认 3）；落盘在
`vuna-target-wasm` 插件里。支持面与 WasmGC 表示见 [wasm.md](reference/backends/wasm.md)。

## 2. 包与 workspace

**何时该看这里**：改 `vuna.toml`、workspace 成员、依赖 DAG、`[export]` 可见性、包上下文。

```text
vuna.toml → Frontend.{Toml.parseToml, Manifest.parseManifest/validateManifest}
 → Frontend.Packages.Pkg.loadPackage / workspacePackages（DAG、模块根）
 → contextForFile（最近 manifest + 依赖闭包）| contextForDir（工具 / REPL 从 cwd）
   | locateBase（无 manifest → base-only：VUNA_BASE 或 vuna home 的 lib/vuna/packages/base）
 → Loader.loadProject（PackageContext → Project）
```

入口符号：`Frontend.Packages.Pkg.loadPackage` / `workspacePackages` / `findManifestDirMaybe` /
`contextForFile` / `contextForDir` / `locateBase`（`PackageContext` 抽象）；`Loader.Load.loadProject*`；
CLI 在 `Driver.Compile.checkPackage`。

约束：Toml/Manifest 不碰 I/O，Pkg 只做词法规范化；**每个源文件唯一包上下文**，目录入口
`check/build <dir>` 只认该目录 manifest（不向上找）；跨包只认依赖包 `[export]`；依赖图 DAG、
包名唯一；`[package]` 只接受 `name`（没有能力 / 特权段，也没有自动导入开关）。
**依赖定位**：`path` 依赖 = 工作树目录；`git`/`url` 依赖 = 项目内物化视图
`<项目根>/.vuna/packages/pkgs/<内容摘要>`（`vuna deps fetch` 写入，check/build 只读）。规则见
[packages.md](reference/tooling/packages.md)。

## 3. 产品 CLI 与编译器闭包边界

**何时该看这里**：改 `vuna` 子命令、fmt/lint/repl/doc/test/map、插件发现。

- 入口二进制 `vuna`（`packages/tools/cli/`）只做发现与路由：扫 `<exeDir>` / `$VUNA_EXEC_PATH`
  上的 `vuna-*` 插件，用 `--vuna-describe` 取命令表，再把 argv 转交插件进程。其余命令在
  `vuna-toolchain`；`fmt` / `lint` / `lsp` / `repl` 各自独立插件，共享实现在
  `toolkit-core` / `toolkit-semantic`，JSON 在 `vuna-json`；命令面模型与纯解析在
  `packages/shared/plugin-kit/`（协议见 [cli.md](reference/tooling/cli.md)「插件发现」）。
- 工具与编译器之间只经 `packages/tools/vunac-tool-api` 的 `Vunac.Tool.*` 投影交互
  （[tool-api.md](reference/tooling/tool-api.md)）。
- 效应显式化：CLI / toolchain / REPL / LSP 壳层都是显式 `Eff`（`runCompilerCliFor : … -> Eff [] Int`
  等直接 bind），`CliOpts` 与 `Base.Diagnostic.Render` 的语言都是显式参数。进程执行只在
  `Driver.CompilerCli.runIn`。
- stdio / socket 公共层：`Vuna.Json.Frame`（字节级 `Content-Length` 帧 + 16 MiB 上界）、
  `Vuna.Json.Rpc`、`Vuna.Json.Server.serveConnection`；LSP 共用这一层。
- 代价分析 `vuna-cost` 是独立插件、不进 `check` 默认路径：`Vuna.Cost.*` 做源码分析、跨模块摘要、
  调用图与基线差分；两道基线由 `checks.vuna-cost-audit` 与 `checks.vuna-cost-regression` 守
  （见 [cost.md](reference/tooling/cost.md)）。
- 运行时效应：`prim_effectPerformId` / `prim_effectHandleId` 把一次性续延接入
  `Base.Effect.Core`（开放行 + 单实例效应族）。native direct 路径用堆上 handler 帧，wasm 与回退
  路径跑库机器；handler 退出时跑每纤程 cleanup 栈，所以 `bracket` / `finally` 在非 `Exn` abort 时
  也会执行。native 运行时含单线程 fiber 调度器（main 跑成 fiber 0），不暴露用户可写的调度原语。
- 闭包边界：工具链永不进编译器闭包（`checks/data/forbidden.txt` 黑名单）；效应边界不由
  manifest 门控（没有能力 / 特权机制，`prim_*` 对任何包可见），宿主层是隐藏名。放行口径见
  [effects.md](reference/language/effects.md)「边界与非目标」。

## 4. LSP 与索引

- `Vuna.Lsp.runLsp`：JSON-RPC over stdio；帧按字节读（`Vuna.Json.Frame` +
  `Vuna.Json.Server`）。诊断走 `Pkg.contextForFile` + DT 精化；hover = 洞目标（容错查询）→
  `Lsp.Bindings`（parse 级局部绑定）→ Index；definition 同序。另有 formatting /
  documentSymbol / references / completion / codeAction（lint quick fix）/ lint 诊断；
  `Lsp.Semantic` / `Highlight` / `Folding` 提供语义 token、高亮与折叠。
- `Vuna.Toolkit.Index`：parse 级索引 v3（`vuna-dev map` / `api`，`symDoc` / `symType`）；每次调用
  在进程内重建，不落对象库；`Vuna.Toolchain.Search` 消费它做名称 / doc / 类型检索。

## 5. 自举链

**何时该看这里**：改 `packages/compiler/vunac/`、怀疑锚点失效、要更新 `bootstrap.lock`、改 Nix 构建图。

```text
bootstrap.lock（发布产物 .tar.zst）→（解包 + sha256）→ stage0（release-vunac）
  →（pack --target native）→ stage1（.#src-vunac-stage1）→ stage2 → stage3；stage2 == stage3
```

`checks.bootstrap-selfhost` 跑三跳并断言 `stage2 == stage3`（二进制；`.s` 只做审计）。开发 /
测试 exec path 与 PR 门禁用锚点（`release-vunac`），stage1 只用于自举门禁；三跳各是一个 Nix
派生（`.#src-vunac-stage1/2/3`），bump 门禁在 stage2 上跑全量并留下 proof。发布用同一批派生组装
产物、重建 bundle（见 [release.md](reference/process/release.md)）。`vuna` 是面向最终用户的
捆绑包，Nix 生态与自动化不依赖它；安装是拷贝而不是链接（入口用可执行文件自身位置发现插件）。

## 改一处 → 跑什么

测试切片的单位是 owner 包：PR 门禁按 `vuna test --changed` 的依赖闭包选 case，本机有模块
trace 时再收紧到「加载过改动模块」的 case（见
[testing.md](reference/tooling/testing.md)「模块 trace」）；需要人工缩小时用 `--area`
（family 的 `[case].areas` / `@tag area:`）。改到编译器闭包时再加
`checks.bootstrap-selfhost`。默认先跑小范围，合并前再跑完整门禁。

| 你改了什么                                                              | 最小验证                                                                    |
| ----------------------------------------------------------------------- | --------------------------------------------------------------------------- |
| `packages/tools/cli/` / `toolchain/` / `toolkit-*`                      | `--area toolchain` + `vuna check --lib --app .`                             |
| `packages/shared/base/`（含效应 monad / `log!` / `dbgShow` / `assert`） | `--area base` + `vuna check --lib --app .`                                  |
| `packages/compiler/vunac*/` 语法 / 类型 / 精化 / 擦除                   | `--area compiler-frontend*` / `compiler-core` + `checks.bootstrap-selfhost` |
| `packages/shared/ir/`                                                   | `--area ir` + `checks.ir-boundary`                                          |
| 代价分析（`packages/tools/cost/`、表 / 基线）                           | `--area cost` + `checks.vuna-cost-*`                                        |
| 代码生成运行时 / main 钩子 / 位置表                                     | `--area codegen-native` / `runtime` + `checks.bootstrap-selfhost`           |
| 观测 / 日志（`VUNA_OBS*` / `VUNA_LOG*`）                                | `--area obs` + `checks.vuna-obs-*` + `vuna check --lib --app .`             |
| 多线程原语（`Base.Thread` / native `clone` + futex）                    | `--area runtime` + `vuna test packages/shared/base`                         |
| CLI 工具（`run` / `test` 选项 / REPL / LSP）                            | `--area toolchain` + `vuna test packages/tools/lsp --only lsp/`             |
| 工具链 / 插件自身（fmt/lint/dev/后端）                                  | `scripts/dev/dev-loop.sh -p <pkg> -- <cmd>`                                 |
| 包构建产物 / `vuna.toml`                                                | `--area tests` + `vuna check --lib --app .`                                 |
| Nix / checks                                                            | `checks` 门禁 + `nix build .#src-vunac`                                     |
| 文档                                                                    | `checks.vuna-docs-lint` + `checks.context-budget`                           |

```console
nix develop .#check -c vuna-test --all --area toolchain --cost fast
nix develop .#check -c vuna-test --all --only <owner/family>
```

## 边界：不变量与非目标

判断「某需求该不该进核心」先看这一节，再看对应域参考页；设计论证见
[`decisions.md`](decisions.md)。

### 不变量

1. **一种表示只服务一个抽象层**：CST / Core / 擦除后 IR / 效应机器 / 后端 IR 之间只有显式转换。
2. **一切产物都是其内容哈希的纯函数**：没有手工失效路径。
3. **只有一个输入寻址对象库**：CLI、LSP、REPL、测试、文档都是它的客户端。
4. **语法是数据且作用域化**：宏、DSL、运算符优先级共用同一套可见表。
5. **工具链不进编译器闭包**（`checks/data/forbidden.txt`）。
6. **一份 IR 驱动所有后端**：后端之间只差运行时契约，不差语义。
7. **工具从编译器派生，不从文本模式派生**。
8. **自举闭环**：锚点是上一版发布的自举产物（[bootstrap.md](reference/compiler/bootstrap.md)）。
9. **确定性**：相同输入产生逐字节相同的产物。
10. **可观测**：每个工作单元都有 span，任何「慢」都能归因到一个节点。
11. **宏携带 span**：任何展开都能回溯到用户源码位置。

### 非目标

- 不把 LLVM / MLIR 作为后端基础设施。
- 不做第二套类型检查器、第二套代码生成、第二套加载语义。
- 不提供动态逃生舱：无运行时反射、无动态派发、无 `any` 类类型。
- 不在核心里出现 web 专有词汇或特判。
- 不为每种 DSL 手写编辑器插件；工具语义化是唯一路径。
- 不做包分发协议（签名 / 撤销 / 透明日志 / 账户 / 多源索引）。
- 不引入归档 / 解压原语来支持 tarball 依赖。
- 不为并行而并行、不为多后端而多后端、不为宏而宏。
- 不把 wasm 后端做成系统级运行时：进程 / 信号 / 网络 / 线程同步 / stdin 不在契约内
  （线程调度子集按单线程顺序退化；见 [wasm.md](reference/backends/wasm.md)）。
- 不走「先做框架、再回头补语言」的顺序。

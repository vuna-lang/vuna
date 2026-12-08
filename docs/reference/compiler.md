# 编译器参考：模块职责、codegen 表示与输出模型

本文覆盖 `packages/vunac/` 包（`vunac`，模块 `Vunac.*`）的模块职责与 codegen
实现要点。子系统的数据流与「改哪里」速查见 [architecture.md](../architecture.md)，Core /
精化器内部规则见 [core.md](core.md)，种子与自举链见 [bootstrap.md](bootstrap.md)。

## 模块地图

`packages/vunac/` 是编译器包（seed 的唯一来源）。入口闭包 = `packages/vunac/app/Main.vuna`
的 import 闭包 ∪ 本包 `[export].modules`，它就是 `seed-ocaml/` 的内容（规模以 `seed-ocaml/`
与 `nix/seed/files.txt` 为准）；工具链在独立插件包（`packages/{cli,toolchain,toolkit,fmt,lint,lsp,repl,test,dev}`），
不在闭包里。
代码按**目录即层**组织：`Frontend → Loader → Core → Elab → Lowering → Driver`；
OCaml 后端在 `packages/target-ocaml`，wasm 后端插件在 `packages/target-wasm`，
native 后端在 `packages/vunac/app/Vuna/Target/Native/`；三者都只消费 `vuna-ir`。依赖方向由
`packages/vunac/vuna.toml` 的 `[layers]` 声明、由 loader 强制（语义见
[packages.md](packages.md)「层约束」）。本包模块**全部在 `[export]` 里**——
没有内部模块，纯门面模块已删除（`Core` / `Elab` / `Loader` 的 `*.vuna` 门面，以及随 OCaml 后端
迁到 `packages/target-ocaml` 的 `Codegen` 门面；`Ir` 的校验入口拆到 `Ir.Validate`），
消费方直接 import 具体子模块；`Elab` 没有选择性重导出门面，子模块即公开面。
目标每模块 ≤~800 行，`Frontend/Parser.vuna`、`Elab/Term/Impl.vuna`、`Elab/Class.vuna`
与 `Driver/Compile.vuna` 已明显超标；模块清单与行数以 `vuna-dev map` 为准，不在这里手写。

### Base（位置、诊断、编码、摘要、落盘）

| 模块 | 职责 | 关键入口 |
| --- | --- | --- |
| `Base.Loc` | 底层位置/路径层（无 `Result`）：`Pos`/`Span`、路径拼接、近似名建议 | `showSpanLoc`、`suggest`、`splitPath` |
| `Base.Diagnostic` | 结构化诊断模型（severity/phase/category/label/field/trace/ICE）与结果通道 `Check`（`ErrC Diagnostic`）；`diagText` 是 short 渲染 | `Check`、`Diagnostic`、`diagText`、`icFuel`、`withFallbackSpan` |
| `Base.Diagnostic.Render` | 诊断渲染唯一入口：short/human/JSON | `renderShort`、`renderHuman`、`renderJsonList` |
| `Base.Diagnostic.Codec` | `Diagnostic` / 检查结果的规范字节编码（`Base.Store` 对象载荷） | `encDiagnostics`、`decDiagnostics`、`encCheckOutcome`、`checkResultCodec` |
| `Base.Check` | 编译器门面：重导出 `Base.Loc` + `Base.Diagnostic`，并保留固定类型的 `bind`/`step`/`traverse` | `bind`、`showSpanLoc`、`suggest`、`splitPath` |
| `Base.ErrorCatalog`（门面） | 错误码体系入口：重导出 `Base.ErrorCatalog.Elab`/`Codegen`/`Internal`、`Base.Check` 与 `Base.Data.Nat`/`Vec` | `tcErr0`、`cgErr0`、`icFuel`、`tcAll`、`cgAll` |
| `Base.ErrorCatalog.Elab` / `Codegen` | `TcError : Nat -> Type` / `CgError : Nat -> Type` 域枚举（构造子携带模板、arity 由索引锁定）；`tcAll`/`cgAll` 按 arity 分块（避免单行巨表） | `tcCode`、`tcTemplate`、`cgCode`、`cgTemplate` |
| `Base.ErrorCatalog.{Resolve,Package,Load,LexParse,Usage,Internal,CatalogSupport}` | 各阶段错误码域（`RN_` / `PKG_` / `LD_` / `LX_` / `UN_` / `IC_`）与共享拼装 helper | `rnCode`、`pkgCode`、`ldCode`、`lexCode`、`warnCode` |
| `Base.Diagnostic.Dedupe` | 诊断告警去重入口（按首次出现顺序，键与 `sameDiag` 等价） | `dedupeWarnings` |
| `Base.Encoding` | 规范字节编码的原子层：自定界文法 `#tag;` / `i<n>;` / `s<len>:<bytes>` / `b0\|b1` / `[<n>:…]` / `0\|1…`，累积器编码 + 游标解码器（`Cur` = 原串 + 偏移，避免 `strUnpack` 整串拷贝） | `encConcat`、`encTag`、`encInt`、`encStr`、`encMaybe`、`decStr`、`curOf`、`thenPair` |
| `Base.Hash` | 内容寻址摘要原语：**SHA-256**（用 `Base.Data.Bits` 的 32-bit 包装在语言内实现：OCaml / wasm / 核心求值同摘要）；`digestHex`（64 位十六进制）/ `digestInt`（63-bit 派生键）/ `prehashOfString`（MB 级载荷折叠）/ `contentKey`·`contentAddress`（大输入：预折叠 + SHA，缓存 key 与内容地址） | `digestOfString`、`digestHex`、`digestIntOf`、`contentKey`、`contentAddress`、`prehashOfString` |
| `Base.GitIgnore` | `.gitignore` 规则解析与匹配（`!` 取反、尾部 `/` 目录专用、含 `/` 锚定、`**` 跨段）；从 git 根逐层加载规则，扫描根不在仓库时只读本层及更深层 | `parseGitignore`、`ignoreContextEff`、`loadIgnoreFile`、`isIgnored` |
| `Base.Walk` | `.gitignore` 感知的目录遍历骨架（fmt / lint / doc / test / index / lsp 共用）；调用方传目录跳过谓词与文件名保留谓词 | `collectFilesEff` |
| `Base.Version` | 版本号唯一真源；产品 CLI / `vunac` / build meta / VSCode 探测共用 | `vunaVersion` |
| `Base.Store` | **唯一**缓存载荷落盘层：`vuna-cache-frame 2\|<tag>\|<codec>\|<len>\|<内容地址>\n<payload>` 的编解码（纯）、读侧三层校验（framing → 头内内容地址 → 调用方语义自证）、原子写、去抖写、缓存根探测、对象族读写（`objects/<kind>/`）与 roots 登记 | `storeEncode`、`storeDecode`、`storeReadEff`、`storeReadAsEff`、`storeWriteEff`、`storeWriteIfChangedEff`、`storeObjectWriteEff`、`storeRootAppendEff`、`storeCacheBaseEff` |
| `Vunac.Base.CompilerObs` | 编译器观测插桩层（`obsCheck` / `obsDefCheck` / `obsMarkEff`；直接包隐藏原语，规范见 [observability.md](observability.md)） | `obsCheck`、`obsDefCheck`、`obsMarkEff` |
| `Vunac.Base.Intrinsics` | **内建语义唯一真源**：运行时符号（`intrinsicSym : IrRtContractSym`，闭合类型）/签名形状（`BuiltinTy`）/arity/归约标签（`IntrinsicOp`）/用户可见性（没有 `Capability` 能力位）；运行时文本不在本模块（`Ir.RuntimeContract` 契约 + `Target.Ocaml.RuntimeSym` 实现）；内置身份按声明 symbol（`Core.Bool` / `Core.List` / `Core.Nat`） | `findIntrinsic`、`intrinsicSym`、`intrinsicName`、`intrinsicArity` |

### Frontend（词法、语法、manifest、包图、规范编码）

| 模块 | 职责 | 关键入口 |
| --- | --- | --- |
| `Frontend.Ast` | 语法类型与 AST helper（`Expr`/`Decl`/`Pat`/`Ctor`/`Import`/`ModDecl`/`ClassMethod`）。`Decl` / `Import` / `FixityDecl` / `Ctor` / `Field` / `ClassMethod` / `DoStmt` / `Expr` / `Pat` / `ModDecl` / `ExportItem` 的末位是 `NodeRef`（节点 id + 区间）：id 由 parser 的 `withExtent` 分配、与建树事件同一个，`declSpan` / `importSpan` / `exprSpan` / `patSpan` 等访问器从 `NodeRef` 取区间。表达式的区间根由 `parseExpr` / `parsePatternSingle` 在区间出口贴 id（`withExprId` / `withPatId`，只换 id、不改构造子自己的 span：链步的 span 从运算符起，树节点覆盖整个表达式）。where/let 签名行是 `Binding.bindSig`（约束前缀 + 类型 + 签名行 `binding` 节点），不再编码成表达式标注；`ELet` 的绑定是 `Binding`（`bindPat` / `bindValue` / `bindSig` / `bindRef` = 定义行的 `binding` 节点），`bindValue` 是 `BindingValue`（`BVal` 普通表达式 / `BClauses` 局部函数子句组）；`ECase` 的分支是 `Alt`（`altPat` / `altBody` / `altRef` = `alt` 节点），局部函数组的子句是 `LocalClause`（参数模式 + 体 + 子句 `binding` 节点 + 子句头 `pat` 节点）：每个条目都用自己树节点的 id 挂注释。`(e : T)` 保持 parser 的 `@vuna@ascribe` 应用，Elab 在应用处按标注类型检查；工具侧按 `BindingValue`（`BVal` / `BClauses`）与 `Binding.bindSig` 分别遍历值与签名。括号与中缀链**不是构造函数**：括号层数由 `Frontend.Cst` 按节点 id 记；中缀链在 parser 里降级成普通应用 `EApp (EVar op) [l, r]`（符号名作函数的 2 参应用只可能来自中缀降级），反引号写法记在同一张表面形状表里。Fmt 打印与 `Loader.Fixity` 的括号边界 / 链识别都读它。没有解析身份的路径（接口解码 / 合成节点）用 `detachedNodeRef` / `noNodeRef`；宏展开的生成节点用 `synthNodeRef`（id 从 `synthNodeIdBase = 2^40` 起、由调用点区间起点决定，`isSynthNodeRef` 判定），这是展开 source map 的节点侧 | `clausesFor`、`funArity`、`declNames`、`declRef` |
| `Frontend.AstView` | AST 作为无损树的投影：`ofTree` 只按文件根 children 的语义载荷与顺序重建 `SourceFile`（模块头 / import / fixity / 声明 + 逐定义导出与重导出）；不重读 token、没有第二套文法。嵌套节点的载荷（表达式 / 模式 / 绑定 / 分支 / do 语句）留给需要「源码位置 → 语法位置」的消费者 | `ofTree` |
| `Frontend.MacroMap` | 宏调用的 source map 视图：`macroCallsOf` 从树里的 `macro` 节点（载荷 `SemMacro name arity`）取调用表（名字 / 实参个数 / 区间 / 节点身份），`macroCallSynthId` 给出该调用展开节点共享的合成 id（与 `Ast.synthNodeRef` 同一公式）；含模板洞子树，按源码起点排序 | `macroCallsOf`、`macroCallSynthId` |
| `Frontend.Lexer` | 字符游标、token 与位置。token 路径（`lexChars`，不分配注释）与注释路径（`lexSourceWithComments`：一次扫描同时给 token 与注释）分开；`lexCharsUpTo` 按字节预算在 token 边界提前结束（header-only 扫描用）；注释正文规则（`collectLineBody` / `collectBlockBody`）只有一份 | `lexSource`、`lexSourceWithComments`、`lexCharsUpTo`、`lexComments` |
| `Frontend.Cst` | 无损 CST 词法层：token 携带前置 trivia（空白 / 行注释 / 块注释）与 span，`renderCst` 逐字节还原源码；位置由一条**单调前进**的行/列游标给出（O(bytes)，不再按 token 走行表）。`lexTokensOf` 由已完成的词法（token + 注释）纯组装 trivia 流，工具路径不重复词法。节点树的区间由 **parser 发射**（`NodeEvent`：解析点成功后再补一对 open/close），`nestToTree` 只做一遍线性组装，**不从缩进或括号反推布局**；`collectLeaves` 与 token 流对齐即是无损断言。分支节点带 **parser 分配的 id**（文件根 0，`withExtent` 处递增并由 `EvOpen` 携带，`nodeIndex` 给 id → 节点的 O(1) 索引），这是节点身份：span 可被改写，id 在一次解析内不变；AST 的每个可挂注释条目都携带同一个 id（`NodeRef`）；`name!` 调用是 `macro` 节点（载荷 `SemMacro name arity`），工具不重读 token 就能列出宏调用。`anchorRefsOfTree` 在树上按种类取条目节点，注释锚点因此来自树而不遍历 AST；分支节点还携带 `CstSurface`（括号层数 / 反引号 / section / 模板 `"""` / 模板洞子树 `cstHoleTrees`）与**语义载荷** `CstSem`（`withExtent` 在 `EvClose` 前发 `EvSem`；`nodeSem` 读回），消费者只读节点字段：Fmt 用 `cstIndexOf` 建 id / span 定位表，加载器用 `fixityFactsOfParts` 直接从 parser 直出的括号 / 反引号 / section 表派生三条中缀重排事实（不建主树）。洞内节点不在主树的 `children` 里（`TTmpl` 叶已覆盖那段字节），子树挂在所属模板节点的 `cstHoleTrees`。树有两套显式投影，判定点只在一处：`CstProjection`（`ProjBytes` / `ProjNodes`）+ `cstChildren`
是「洞子树是否下降」的唯一真源，所有遍历都从它取子节点。**字节投影**（`nodeChildren` /
`collectLeaves` / 渲染 / `AstView` / `anchorRefsOfTree`）只走主树；**节点投影**
（`nodeChildrenAll` / `nodeIndex` / `cstIndexOf` / 事实派生 / 宏调用）追加洞子树，因此洞内
负 id 也能被索引。递归遍历带显式 fuel（`cstWalkFuel`）：`cstChildren` 是普通函数调用，
SCT 看不到结构下降（洞子树还挂在 `CstSurface` 字段上）。注释锚点不覆盖洞：洞内注释在词法阶段丢弃 | `lexCst`、`lexTokensOf`、`renderCst`、`roundtripOk`、`nestToTree`、`holeRootOf`、`nodeId`、`nodeChildren`、`nodeChildrenAll`、`nodeIndex`、`anchorRefsOfTree`、`collectLeaves`、`cstIndexOf`、`parenDepthOfIndex`、`fixityFactsOf`、`fixityFactsOfParts`、`nodeSem` |
| `Frontend.Parser` | offside layout parser → 无损树 + AST（值在树的 `CstSem` 载荷里）；`where` 块与绑定签名行（顶层 / where / let 签名都可带约束 ctx（`C A =>`），instance 方法签名拒绝）；方法签名带 span。需要注释与原文的工具用 `parseSourceDetailed`（**一次**词法同时给出注释表 / token 流 / trivia 流 / 无损树 / 表面形状；`parsedFile` 由 `AstView.ofTree` 投影，`parsedToks` 是建树时已组装好的 trivia 流）；`parseHeaderTokens` / `parseHeaderSource` 只解析模块头 + import 区（依赖边扫描），预算不足才续读；`ParseMode` 分档：编译器路径 `PmStrict` 拒绝非线性格（重复 binder），只读工具 `PmTool` 只报语法、把语义留给诊断 | `parseSource`、`parseSourceWithComments`、`parseSourceDetailed`、`parseExpressionSource`、`parseHeaderTokens`、`parseHeaderSource` |
| `Frontend.Parser.State` | parser 的状态与 token 小工具（`PState` 游标、span、期望符号、`ParseMode`）；`withExtent` 按 `EventMode` 决定事件：`EvNone` 只要 AST（连 open/close 都不分配）、`EvLayout` 只记 open/close（加载器算括号层数）、`EvFull` 再挂语义载荷（建树）；区间入口分配节点 id；模板洞是独立 token 子流（`subStream`，洞内 id 取负、与主文件不相交），子流的事件不进主树，洞内子树随模板节点携带（`templateHoles`）；运算符表不在 parser：fixity 由 `Loader.Fixity` 按可见表重排 | `mkState`、`spanOf`、`expectSym`、`ParseMode` |
| `Frontend.Reserved` | 保留 / 合成名的唯一编码：`?hole`、表面语法糖标记（`data Reserved`：list / tuple / ascribe / local-sig / perform / handle / row / app / inst-arg / over-ctor / over-value / macro / do，载荷是构造子字段）、`classify` / `reservedText` 是唯一一对线上字符串编解码，以及编译器合成的 `#...` 名（`#section` / `#dict…` / `#eta…` / `#tele` / `#ov…`）。`isParserSurface` 是 Loader 放行普通包 `@vuna@…` 的白名单（无通配分支）。`Frontend.Ast` 重导出它 | `Reserved`、`classify`、`reservedText`、`isParserSurface`、`isInternalSyntaxName`、`sectionBinderName`、`isSynthName` |
| `Frontend.Name` | 名字身份与字符串分类：`RName`（局部、全局(module,name)、内建、宏、洞）与 `classifyName`（唯一按前缀分类的入口，`Loader` / 工具不得自行按包名前缀判别）；`splitGlobalKey` 按最后一个点切 canonical 名；`allowsInternalNames`（`@vuna@` 内部名放行的第一方包判据）与 `typeFormNameTypes`（`Type` / `->` 形式头清单）。注：`Elab` 不读 `RName`——引用名就是字符串，变量解析按名字先查局部 ctx，特殊形式名（`Type` / `->` / `@vuna@…`）不可能被 binder 遮蔽 | `RName`、`classifyName`、`splitGlobalKey`、`allowsInternalNames`、`typeFormNameTypes` |
| `Frontend.AstWeight` | 语法树规模查询：`patWeight` / `exprWeight` 与入口预算 `patBudget` / `exprBudget`（节点数派生步数预算；权重按 `weightCap` 截断，纯遍历也用它作显式燃料） | `exprBudget`、`patBudget`、`exprWeight` |
| `Frontend.AstWalk` | AST 形状的唯一真源：`exprChildren` / `patChildren` / `declExprs` / `declPats` 显式列出全部构造子；`foldExpr` / `foldPat` / `foldDecl` 做只读折叠；`mapExpr` / `mapExprPat` / `mapPat` / `mapDeclWith` 做重写（保留 `NodeRef`）；`scopedExprChildren` / `mapScopedExpr` / `mapScopedExprPat` / `patBinders` / `PatAlg` / `foldPatAlg` 给名字解析用（顺序 `let` / do 链返回 `Nothing`，由 pass 钩子处理）。新增构造子只在这里编译失败，不再让各 pass 的 `_` 静默跳过 | `exprChildren`、`foldDecl`、`mapExpr`、`mapDeclWith`、`scopedExprChildren`、`patBinders` |
| `Frontend.Toml` | TOML 子集解析器 | `parseToml`、`lookupEntry` |
| `Frontend.Manifest` | `vuna.toml` 的语义模型与结构校验（`[package]` 只有 `name`；`[layers]` 的键/值形状；不做 I/O） | `parseManifest`、`validateManifest` |
| `Frontend.Packages.Pkg` | 包 / workspace 解析层：manifest 图、依赖 DAG、**每个文件的包上下文**（最近 manifest + 依赖闭包）、base 定位（不碰 Loader / CLI）。模块根 `Root` 显式携带所属包目录（`rootPkgDir`）与角色（`RootLib` / `RootApp`，后者只对本包入口与 app 模块可见）：包状态目录由它给出，不从 `<包目录>/lib` 反推 | `loadPackage`、`workspacePackages`、`contextForFile`、`contextForDir`、`locateBase` |
| `Frontend.Packages.Content` | 包内容收集与摘要：`vuna.toml` + `lib/`/`app/`/`test/` 源文件 → `PackageSource` → 内容摘要 / 语义身份 | `packageSourceEff`、`contentHashOf`、`identityHashOf`、`skipSourceDir` |
| `Frontend.Packages.StateDir` | 包状态目录：默认 `<包目录>/.vuna`，`VUNA_PKG_STATE` 整体重定向；建不出来时显式失败（不回退共享 store） | `pkgStateDirOf`、`pkgStateDirEff`、`ensurePkgStateDirEff`、`ifaceDirOf` |
| `Frontend.Canonical.Ast` | Frontend `Expr` / `Pat` / `Decl` / `SourceFile` 的规范编码 / 解析（**全部 span 丢弃**：它只服务 iface 哈希输入与 roundtrip 自检；**不要**拿它当缓存载荷，缓存命中会丢诊断位置） | `encExpr`、`encDecl`、`encDecls`、`encSourceFile`、`decDeclsComplete`、`decSourceFileComplete` |
| `Frontend.Canonical.Pkg` | 包内容编码（codec `pkg-source 1`）：文件集合 → 规范字节，服务内容摘要与语义身份 | `encPackageContent`、`decPackageContent`、`identityOfSource`、`encPackageIdentity` |

### Loader（模块图、名字解析、地址、层约束）

| 模块 | 职责 | 关键入口 |
| --- | --- | --- |
| `Loader.Modules` | 加载器的数据与模块图（叶子）：模块根、import 边、导出表结构；模块名查找与按名查导出各有一张表（`moduleTblOf` / `moduleExportIndexOf`），解析期不再线性扫模块表或导出表 | `collectModuleFiles`、`moduleAllImportsOf`、`moduleTblOf`、`exportIndexOfModuleIn` |
| `Loader.Resolve` | 名字解析：把 parse 后声明/表达式解析成带模块前缀的名字；内建 arity / prelude 放行消费 `Vunac.Base.Intrinsics`。解析特判的**唯一真源**是几处具名清单：`typeFormNames`（`Type` / `->` 形式头）、`isUniverseName`（`Type` 头不解析实参）、`listCtorShortNames`（`Nil` / `Cons` / `::` 本地 ∪ import union）、`doBindNameCandidates`（do 的 `>>=` → `bind` 双名回落）、`implicitBinderDomainNames`（可引用隐式 binder 的域 `String` / `Type` / `Row`），调用点只查表/谓词。表达式侧的结构下降走 `AstWalk.mapScopedExpr` / `mapScopedExprPat`（`let` / do 的顺序绑定仍是本 pass 的钩子），模式解析仍返回 binder 表 | `resolveProgram` |
| `Loader.Load` | 模块导出表计算、加载流程与 flatten（自动导入——`Core` 恒可见且不能关闭，`Base` 必须显式 import，含 ad-hoc 单文件；`[export]` 可见性）；内存源码的**库模块**入口（LSP）；`parseFileWithPath` 每次从源文本 lex + 语法分析（不做 token/AST 缓存），`parseHeaderWithPath` 只解析模块头 + import 区给闭包扫描用（词法按预算早停）；加载完成后调 `Loader.Layers` 跑一次层约束检查 | `loadProject`、`loadProjectModules`、`loadProjectSource`、`loadModuleSource`、`parseHeaderWithPath`、`fixitiesVisibleFrom` / `moduleFixitiesVisible` / `dedupeFixitiesOf`、`fixitiesForSource` / `fixitiesForSourceIn`（lint/index/doc 的文件可见 fixity） |
| `Vunac.Builtin` | 编译器内建模块名单：唯一项是 `Core`（没有磁盘源文件） | `builtinModuleNames`、`isBuiltinModule` |
| `Vunac.Builtin.CoreState` | 生成物：`Core` 的 `ModuleState` 规范编码 + 源摘要 + docstring（`vuna-dev builtin-artifact` 生成，`checks.vuna-builtin-artifact` 校验） | `coreStateCodec`、`coreStateSrcDigest`、`coreStatePayload` |
| `Vunac.Driver.BuiltinState` | 解码内建产物并以已精化接口注入（当前包自己导出 `Core` 时不注入） | `builtinIfaces`、`builtinIfacesFor`、`withBuiltinModules` |
| `Vunac.Driver.Dt.BuiltinElab` | 全量路径的内建依赖种子（`Core` 的 `Ec` / record / 终止性上下文） | `elabProgramWithBuiltin`、`withBuiltinProgram` |
| `Loader.Expand` | 内置宏展开 pass：parser 把 `name!` 编码成保留名 `@vuna@macro@name`，这里在 fixity 重排后、名字解析前做 AST→AST 展开（内置宏 `log!` / `mark!`，展开到隐藏 runtime 原语；插入节点 span = 调用点、id 取 `Ast.synthNodeRef`，生成节点因此可反查调用点）。结构下降走 `AstWalk.mapDeclWith` / `mapExpr`，宏头拦截留在本 pass | `expandDecls` |
| `Loader.Fixity` | 按每模块可见表重排中缀 / 换别名 / 展开 section（`->` 恒可见；未知符号运算符报错） | `reorderProgram` |
| `Loader.Selectors` | record 字段选择器的生成与冲突判据（`Loader.Load` 在解析后、导出表计算前调用）：模块内唯一的字段名生成 `f : {params} -> R params -> T`，同名字段要在一处 `deriving (Selectors)` 认领，与顶层声明撞名报错；`export R` / `R(..)` 都带上生成的选择器，导出表按源码声明计算（生成的声明不在 `topNames` 里） | `selectorDecls`、`selectedFieldNames`、`selectorDerivingName` |
| `Loader.ClosureGraph` | 闭包图上的纯算法：`reachableFrom`（可达名字传递闭包）、`topoOrderBy`（依赖序拓扑排序，起点顺序由调用方决定）与 `topoLayers`（依赖层切分，供并行调度；成环显式错误）。只吃 `(名字, 依赖名)` 投影；源码扫描 / 接口读取 / loader 可见性仍在各自层 | `reachableFrom`、`topoOrderBy`、`topoLayers` |
| `Loader.ContentAddress` | **输入摘要（地址）唯一构造器**：`addrOf`（域分隔 + 规范编码 + SHA-256）、模块头依赖边抽取 `importNamesOfHeader`（显式 import + `export module` 合成边，去重）；所有对象路径都由这里的纯函数决定 | `addrOf`、`importNamesOfHeader` |

| `Loader.CompilerId` | 编译器身份的唯一来源：**身份属于编译器闭包**——本包模块含 `Vunac.Loader.CompilerId` 时按源闭包 + 依赖身份定址（`compilerIdOf`，`build-id` 由构建写入产物目录），其余包继承构建它的编译器身份；运行时读 `VUNAC_TAG` → 可执行文件旁 `build-id` → 路径+大小+mtime 兜底。iface 分桶、lex/check/split/unit 的 key 与 framing tag 共用；缓存键另用 `cacheTagEff`（`$out/cache-tag` = 二进制 sha256，回退 `build-id`），同源不同 seed 的二进制不共享缓存 | `compilerIdOf`、`compilerTagEff`、`compilerFingerprintEff`、`buildIdFileName`、`textHashOf` |
| `Loader.Layers` | `[layers]` 的执行者：模块属于所有匹配的层前缀，import 合法 ⇔ 对每个匹配层目标落在自身子树或 `closure(uses)` 的层子树；只看直接 import 边，依赖包恒放行 | `checkProjectLayers`、`labelOf` |

Loader 的引用收集（`Flatten.declRefNames`）、宏展开（`Expand`）与中缀重排（`Fixity`）已走
`Frontend.AstWalk`：结构下降只有一张构造子表，各 pass 只保留自己的钩子（引用名、宏头、
section / 链）。`Flatten` 的引用收集也覆盖 `ClassParam.classParamKind`（与
`Index.Scan.refsInParamKinds` 同口径）。`Fixity` 的非局部重写（优先级攀爬、section 立即
应用）保留了显式 fuel：通用 `mapExprPat` / `mapPat` 让 SCT 看不到构造子下降，上界只防
实现 bug，耗尽报 `IC_FuelExhausted`。

`Elab.Sig` 的 `exprMaxAppArity` / `exprLowerVars` / `argParamKinds` 与 `Elab.Class.exprFreeLower`
也走 `AstWalk.foldExpr`：只保留每个节点的名字/应用数钩子，不再各自手写 15 个构造子与
绑定/分支/do 辅助。`Loader.Resolve.resolvePattern` 走 `PatAlg` / `foldPatAlg`（每个构造子
返回解析后的模式与 binder 表），tuple/unit 的保留名改写只替换构造名、不重复解析已折叠的子模式。

### Core（类型论、求值、相等、Core 编码）

| 模块 | 职责 | 关键入口 |
| --- | --- | --- |
| `Core.Term` | `Term`/`Value`/`Neutral`/`Closure`/`Rig`/`Level`/`Sols` 等数据（唯一真源）与 `shift`/`substVarAt`/显示等纯项变换 | `shift`、`substVarAt`、`rigIsErased` |
| `Core.Eval` | beta 求值、delta 展开、prelude 原语归约、深度正规化与 quote | `eval`、`force`、`applyClosure`、`normalize`、`quote` |
| `Core.Conv` | 定义性相等（beta + delta + eta）与元变量求解（Miller pattern + 创建深度就地检查；非 pattern 报 `TC_CannotSolveHigherOrder`） | `conv`、`convBoth`、`solveMeta` |
| `Core.Canonical` | Core `Term` 的规范编码 / 解析（tag = 构造子声明序；`TVar` / `TLam` / `TApp` / `Binder` 的 span 丢弃） | `encTerm`、`encTermBytes`、`decTermComplete` |

### Elab（双向精化）

| 模块 | 职责 | 关键入口 |
| --- | --- | --- |
| `Elab.Sig` | 签名工具：class 类参数 kind 推断 + 签名自由名量化（约束 ctx 与类型一起参与自由名扫描与 kind 推断）。顶层量化的 banned 集按模块作用域计算（`qualifiedBannedTbl` 一次建表 + per-sig O(1) 查）；局部签名（`where` / `let`）走同一核心 `quantifySigGroup`，banned 是外层作用域名 ∪ 已定义全局名 ∪ prelude 名，kind 按签名组内应用次数推断。约束拆分（`C a1..an`）也在这里，顶层 / 实例 ctx / 局部签名共用 | `quantifyTopSigCtxCachedKinds`、`quantifyLocalSig`、`constraintPartsOf`、`classParamKindOf` |
| `Elab.Types` | Elab 的数据定义与共享状态：`DtDef`/`DtAxiom`/`DtCtor`/`DtData`/`DtGoal`/`DtClass`/`DtInst`/`DtProgram` 与 `Ctx`；`Ec` 带 ctor 索引缓存。**`Ec.deftbl` 的语义是「名字 → 定义体」**（delta 展开的唯一来源） | `dtDataName`、`dtDefType`、`dtDefBody`、`dtProgDefs` |
| `Elab.Meta` | 共享工具层：值/构造子引用、`convEc`、元变量创建深度与统一 `zonkTerm`、类型层 / 擦除判据（`isTypeLayerSignature` / `isTypeDomain` / `isKindWithCtx` / `isFamilyKindValue` / `piBinderRig`）、不透明表示的插入条件（`needsRuntimeCastFlag`）、命名空间查询（`typeLookup`/`valueLookup`）、canonical Bool 的 `TBool` 表示；字典 binder 的插入布局（`insertSigDicts` / `leadingImplicitCount` / `leadingImplicitCtx`）与隐式 binder rig 规则（字典域 → `RigOmega`，与 String 实例名同档） | `convEc`、`zonkTerm`、`piBinderRig`、`implicitBinderRig`、`isDictDomainIn`、`insertSigDicts`、`typeLookup`、`dictTypeName` |
| `Elab.MetaSpans` | 元变量 / 洞的创建点 span 登记（诊断与 LSP 洞目标用） | `recordMetaSpan`、`metaSpanOf`、`newHoleMeta` |
| `Elab.Case` | case 规范形：索引合一（`unifyIdx`）、scrutinee 反射、单一可达性判据（`BranchVerdict`/`allCtorsUnsatisfiable`）、空族与冗余/不可达诊断 | `unifyIdx`、`reflectScrutinee`、`checkCoverage`、`isEmptyFamilyValue` |
| `Elab.Dict` | 字典编码的表示与实例搜索：字典类型/实例头识别、`conv` 头匹配、实例搜索（递归解 ctx / 约束实例）、`==`/比较运算符特化（Int/String 内建或 Eq/Ord 字典；无泛型结构比较兜底）；Eq / Ord / Num 的方法判定与 runtime 名都查同一张 `BuiltinOp` 表 | `searchInstance`、`dictFamilyNameOf`、`builtinOpOf`、`numMethodOpName`、`deferEqDict` |
| `Elab.Term` | 项的双向检查（与 case 规则互递归的核心）：`inferE`/`checkE`/应用/隐式插入/类型检查。局部绑定签名的内部标记 `@vuna@localSig [value, ty, ctx...]` 在这里消费：量化自由名 → 逐条约束按类参数 kind 精化字典域 → 插在前导隐式 Pi 之后 → 按该类型 checking 值；离开局部作用域前把体里延迟的字典目标解到局部 binder（`solveLocalDictGoals`，否则会外溢成外层定义的隐式参数） | `inferE`、`checkE`、`checkApp`、`checkType`、`inferLocalSigFuel`、`elabLocalSigType` |
| `Elab.Data` | `data` 声明与构造子精化：`elabCtor`、`elabDataHead(s)`、`elabDataBodies`；校验 kind 结果层级、构造子字段 sort 与严格正性 | `elabDatas`、`checkCtorFieldSorts` |
| `Elab.Representation` | 运行时表示判定：newtype 形状判定（`unboxedInfoOf`）、构造子字段形状、字段可表示性 | `unboxedInfoOf`、`ctorKeepFlags`、`unboxedFamilySet` |
| `Elab.Class` | class/instance 声明与实例体：类参数 kind（方法签名含约束前缀一起参与应用次数扫描）、方法投影、实例头检查（重复/相干性；无命名实例、支持约束实例 ctx）、方法体精化；方法签名的字段类型经 `elabLocalSigType`（与 where/let 同一实现）量化并插隐式字典 Pi，字典构造子字段/投影/实例体沿用既有机制；实例 ctx 与顶层签名 ctx 共用 `elabConstraintDomains`（含类参数 kind 校验），隐式字典 binder 按 RigΩ 绑定（运行时保留、可多次使用）；方法签名带 span，实例名=单类前缀+完整 head 名；刚性字典目标提升（`liftFreeDictGoals`）由 `DictPlan` 统一给出布局（binder 名 `#dict<组序号>`、最终 level、域、替代的元变量），签名/λ/自调用实参都从同一处读位置 | `checkInstanceHeads`、`elabInstanceBodies`、`elabConstraintDomains`、`liftFreeDictGoals`、`instanceName` |
| `Elab.InstName` | 实例名生成规则（单类前缀 + 完整 head 名）的唯一实现 | `instanceName` |
| `Elab.InstCoherence` | 实例相干性检查（重叠头判据） | `findInstanceClash`、`headsOverlap` |
| `Elab.Driver` | 精化入口与程序组装：签名（约束 ctx → 隐式字典 binder）→ data/class/instance → 定义体（声明的字典目标先解到 ctx binder，剩余才提升）→ zonk/终止性检查 → `DtProgram`；洞目标（含洞名）。`goalsOfProgramTolerant` 与严格收尾拆开：只读 core 的 goals，未解洞也能给目标+上下文（供 LSP hover）。接口摘要路径用 `elabProgramFullWithAux`（起始 Ec 由依赖摘要注入；termAux 只喂 record 头与终止性的依赖上下文） | `elabProgramFull`、`elabProgramFullWithAux`、`goalsOfProgram`、`goalsOfProgramTolerant`、`dtEvalExprIn` |
| `Elab.Termination` | 终止性检查：调用图 + SCC，结构下降 / 守卫 Int / 有界升序计数器判据（无包级豁免）。输入是**精化后**的定义组（见 `Elab.Termination.Input`）；`checkTerminationGroups` 只报告本包组名的失败，依赖包声明只作 SCT 上下文 | `checkTerminationGroups`、`checkTerminationDecls` |
| `Elab.Termination.Input` | 从 `DtProgram` 构造分析组：普通定义一组；实例字典按字段拆成 `<字典符号>#<方法>` 一组；`Term` → 分析表达式（丢弃擦除实参、`case` 分支转构造子模式、Nat 字面量 `TNat` / 开放链折回整数）；「投影 + 已知字典值」的调用点改写成语义分组名，跨实例同名方法因此不会误报自递归 | `elabTermInput`、`dictGroupKey` |
| `Elab.Termination.Visit` | 终止性分析唯一的表达式遍历：结构递归与 fuel 语义只写一份，`WalkMode`（`WalkStr` / `WalkSite` / `WalkPos`）只决定叶子、调用点与尺寸策略（`WalkPos` 不扩投影/绑定、不认 HOF）；三种消费方是 `strClause`（size-change 边）、`siteCollect`（调用站点 + 盲站点）、`posWalk` / `posScanNames`（正性事实候选） | `walk`、`strClause`、`siteCollect`、`posScanNames` |
| `Elab.BuiltinEnv` | 把 `Vunac.Base.Intrinsics` 表翻译成 DT 内建 globals（签名）；没有第二份名字/签名表 | `builtinGlobals`、`builtinTyName`、`cmpBuiltinTyName` |
| `Elab.Match` | 多 clause 模式矩阵降级：构造子列 → `case`、字面量列 → `if` 链（纯 Ast→Ast）；降级前先做子句可达性检查（`TC_ClauseUnreachable`） | `multiToExpr`、`checkReachable`、`buildColumnExpr` |
| `Elab.Records` | `record` 的语法与结构化元数据：收集 `RecordMeta`、把 record 表达式/模式降级成**合成位置构造子**的引用（不降级成 `DData`）；`prepareDecls*` 返回的 decls 保留 `DRecord` | `desugarRecords`、`recordsOfDecls`、`prepareDecls` |
| `Elab.Derive` | `deriving (Show, Eq, Ord, Hashable, Enumerate)` 的实例生成（展开成等价 `instance`，交给既有实例精化；派生规则按**完整类名**匹配，用户模块里同短名的 class 不会被当成内建类；`Hashable` 的字段哈希用 `Base.Class.Hashable.hashCombine`；Eq/Ord 的 Bool 结果引用 canonical `Core.Bool.True/False`；`Enumerate` 只接受无类型参数、全空构造子的 data，生成按声明顺序的 `allValues`） | `expandDerivings` |
| `Elab.Coverage` | 覆盖性见证构造（缺失模式 / 冗余分支）、子句可达性（usefulness）与诊断渲染 | `improveExhaustive`、`coverageWitness`、`clauseCover`、`renderWitness` |
| `Elab.Usage` | 整程序用量检查（QTT 0/1/ω，见 [qtt.md](qtt.md)） | `checkProgramUsage`、`checkDefUsage` |
| `Elab.Canonical` | 接口载荷与哈希输入域：`DtDef` / `DtData` / `DtInst` / `DtClass` / `RecordMeta` / `ExportEntry` / `FixityDecl` / `Import`（span 丢弃、字段全覆盖；`DtCtor` 随 `DtData` 编码） | `encDtDef`、`encDtData`、`encDtInst`、`encDtClass`、`encExportEntry`、`encRecordMeta`、`encFixity`、`encImport` |

### Ir（擦除后 IR）

| 模块 | 职责 | 关键入口 |
| --- | --- | --- |
| `Ir.Model` | IR 数据模型（纯数据，无 `Term`/`Value`/`DtDef`）：节点、binder、分支、类型声明、定义/分组、入口形态、共享元数据、内联 arity 表 | `Ir`、`IrBinder`、`IrTy`、`IrTyDecl`、`IrDef`、`IrShared`、`IrUnit`、`IrEntry` |
| `Ir.Analysis` | SCC 分组（Kosaraju、依赖就绪排序、递归值形状护栏、覆盖自证）+ 入口可达性（native / wasm 共用） | `assembleGroups`、`assembleGroupNames`、`groupNames`、`reachableDefs` |
| `Ir.EffectDispatch` | lowering 之后把 `sendCore` / `performCore` 等派发点改写成语义 id（native / wasm 共用） | 见 [ir.md](ir.md)「派发 id」 |
| `Ir.Anf` | ANF 规范化（wasm 前置）：每条非简单表达式绑定到 `IrLet`，binder 名用单调 next 计数 | `anfProgramDefs` |
| `Ir.Cps` | 效应 thunk 的 CPS lowering（native / wasm）：`MkEff` / `MkScoped` 的 lambda 加 continuation，`prim_effect*` 换成 `@ir@cps@*` 符号；纯代码保持直接风格 | `cpsDefsMachine` |
| `Ir.TailMark` | 尾位置标记 pass（CPS 之后）：只加 `IrTail` 注解，native / wasm 各自发射尾调用指令 | `annotateDefs` |
| `Ir.Kinds` | IR 值的**运行时 kind** 单一真源：native 的 GC 槽 kind、wasm 的 local 值类型、`vuna-dev ir dump` 的槽分布都读同一份判据 | `irKindOf*` |
| `Ir.FamilyShape` / `Ir.Alias` / `Ir.Synthetic` | 表示布局、类型别名、合成符号（`@ir@*`）的共享约定 | 见 [ir.md](ir.md) |
| `Ir.Codec` | 跨进程边界的规范编码（编译器 → 后端插件），`encode` / `decode` 必须往返 | `encodeProgram`、`decodeProgram` |
| `Base.RuntimeSym` | **运行时契约符号集**（唯一真源，205 条）：空构造子枚举 + `deriving (Enumerate)`；`Intrinsics` 与 IR 两侧共用（放在最低层避免成环），名字文本只在 `irRtContractSymText` | `IrRtContractSym`、`irRtContractSymText`、`irRtContractAllSyms` |
| `Ir.Sym` | **IR 运行时符号集**：重导出契约集 + `IrRtMachineSym`（10，IR pass 专用）+ `IrRtSym = RtC / RtM`；名字文本 `irRtSymText` | `IrRtSym`、`irRtSymText`、`irRtSymOfText`、`irRtAllSyms` |
| `Ir.RuntimeContract` | **IR ↔ 运行时契约**：线程 / 桥接能力子集、按符号的能力查询、`Ir` 项符号遍历；IR 节点里没有目标文本 | `irRtContract`、`irRtSupports`、`irRtBridgesList`、`irSymbolsOfUnit` |
| `Ir.Validate` | 单元 / 程序级校验：定义名唯一、分组自洽、入口 `main` 存在、符号已声明且 arity 一致、每个 `IrVar` 在作用域内且不引用擦除占位 | `validateUnit`、`validateProgram`、`checkScopedUnit` |

### Lowering / 三个后端（`packages/target-*`）

| 模块 | 职责 | 关键入口 |
| --- | --- | --- |
| `Lowering.Program` | **Core → IR 的唯一入口**：擦除决策（binder 占位、实参/分支丢弃）、表示决策（record 字段表、newtype、构造子对齐与不透明 cast、Nat 折回与 Nat case 降级）、形态判定（内建内联、`++` 展平、分支 binder 形状）、入口分类（动作/值、展示函数、宿主 handler）。程序级检查（分区/擦除/axiom/作用域/名字单射/运行时契约）与 `vuna check` 的 codegen 检查（含 SCC 递归值护栏 / List 桥接判据，不装配 IR）也在这里；不产文本 | `lowerTerm`、`lowerUnitOf`、`lowerProgramOf`、`lowerEntryOf`、`mkLwEnv`、`checkProgramOf`、`checkProgramCodegenOf` |
| `Lowering.Context` | `LwEnv` / `LwSt`、表示判定、类型参数槽不动点、共享元数据、定义体使用事实（`termUseInto`） | `mkLwEnv`、`lwEnvWithUnit`、`termUseInto` |
| `Lowering.TypeRender` | 类型表面：`IrTy` 渲染与类型声明（纯函数，不进项） | `irTyOf`、`irTyDeclsOf` |
| `Lowering.Entry` | 入口形态：动作行 / 值入口分类、展示函数、宿主 handler 序列 | `lowerEntryOf`、`entryShapeOf` |
| `Lowering.ErasedView` | **擦除后 Core 的 typed view**：运行时 `TVar` 下标归一化 + 校验；类型面（binder 槽 / 类型实参 / telescope）保留 | `eraseTerm`、`validateErased` |
| `Lowering.Checks` | Core 侧检查（不产生 IR）：擦除检查、axiom 运行时使用检查、de Bruijn 作用域护栏、定义体事实（`termUseInto`：运行时依赖 + float/tracing/obs 旗标，一次遍历） | `checkAllErasure`、`checkAllDefScopes`、`checkNoAxiomRuntime`、`termUseInto`、`partitionDefs` |
| `Target.Ocaml.Decl` | 名字编码（sanitize/前缀/保留字）+ 跨单元引用限定（`Unit.name`）+ IR 类型/声明 → 后端模型 | `irTyText`、`irTypeDeclsText`、`ctorOcamlName`、`qualValueText` |
| `Target.Ocaml.Model` | OCaml 后端模型：类型面 `OTy` / `OCtor` / `ODecl`，项面 `OPat` / `OTerm` / `ODef`。**不含目标文本**（运行时模板与内联内建展开是显式的 `ORaw`）；名字编码、限定与括号在渲染侧 | `OTy`、`OTerm`、`OPat`、`ODef` |
| `Target.Ocaml.Render` | 后端模型的文本渲染：参数槽、构造子/字段布局、`type ... and ...` 块、模式的 `C (p1, p2)` 形态、表达式的括号策略 | `renderTy`、`renderDecls`、`renderTerm`、`renderPat` |
| `Target.Ocaml.Term` | IR → 后端模型（`OTerm` / `ODef`）+ DT 运行时模板（`bi_*`、`dtp_*`、宿主原语桥接）+ 定义位置表/异常报告器 + main 钩子模板；`IrRt` 的文本从 `Target.Ocaml.RuntimeSym` 查表；**不感知 Core** | `dtRuntime`、`dtRuntimeWith`、`dtObsRuntime`、`dtDefLocTable`、`genIr`、`genGroups`、`genEntryHook`、`lineDirectiveOf`（`#line` 注入） |
| `Target.Ocaml.RuntimeSym` | **契约的 OCaml 实现**：符号 → OCaml 运行时表达式（`ocamlRtText`，按 `IrRtContractSym` 穷尽匹配）+ List 桥接 helper 名单 | `ocamlRtText`、`ocamlRtHelperNames` |
| `Target.Ocaml.UnitGen` | `IrUnit` 装配：open 头 + 类型声明 + List 桥接 + 分组正文 + 直接依赖表 | `genUnitParts`、`genUnitText`、`unitPartsDeps` |
| `Target.Native.*`（`packages/vunac/app/Vuna/Target/Native/`，随编译器进 TCB） | native 后端：`IrProgram` → `NativeProgram` → x86-64 汇编文本；`--target native` 在进程内调用 `Module.buildWith` + `Render.renderFiles`，支持面 / ABI / GC 见 [native.md](native.md) | `Module.buildWith`、`Render.renderFiles` |
| `Target.Wasm.*`（独立包 `vuna-target-wasm`） | wasm 插件：`IrProgram` → `WasmModule` → WAT；入口 `Plugin.runPlugin`，WasmGC 表示 / 布局 / 能力上限见 [wasm.md](wasm.md) | `Module.build`、`Render.renderModule` |

### Driver（输出模型、facade、后端驱动、CLI）

| 模块 | 职责 | 关键入口 |
| --- | --- | --- |
| `Driver.SplitGen` | **唯一** codegen 生成器：逐模块 split 的声明归属表与分文件装配（每单元经 `Lowering.Program` 出 `IrUnit`） | `generateDtSplitProgram` |
| `Driver.Split` | 输出文件模型与构建脚本生成：`SplitFile`、依赖序、按内容哈希增量的 `build.sh` | `SplitFile`、`buildScript`、`writeSplitFiles`、`writeSplitFilesIfChanged` |
| `Driver.Owner` | **声明归属表**（从 `Driver.SplitGen` 抽出）：声明名 / 实例名 / 派生实例名 / class 投影名 / `Dict_` → 模块。来源两类：源码模块从已解析声明推导，状态模块从 `msCached` 重建；codegen 与状态切分共用 | `unitOwnersOfDecls`、`unitOwnersOfCached`、`splitMetaOf`、`splitDefOwnerOf` |
| `Driver.Cache` | 接口摘要载体（TTC 思路）：`CachedProgram` = 闭合 datas / defs（含 body）/ globals / insts / classes（**不含 sols/next**）；写侧按出现点深度 zonk（class 字段类型的深度 = 类参数个数，多参数 class 不是固定 1），读侧 `cachedProgramValid` 校验（无 meta/负索引/自由变量；body 擦除位置的未解 meta 允许，写侧冻结成负编号） | `cachedOfProgram`、`cachedProgramValid`、`freezeCachedProgram` |
| `Driver.Iface` | **模块状态**（TTC 思路）：`ModuleState`（闭合产物 + 终止性上下文 `msPrepared` + `msRecords` + exports/fixities/imports + `msIfaceHash`/`msDepHashes`/`msSource`/`msDefLocs`/`msDocs`），按固定路径写 `<pkg>/.vuna/modules/<pkgKey>/<模块>.state`（`Base.Store` framing，codec = `module-state 2@<cmAddr>`）；按归属把 `DtProgram` 切成每模块状态 | `stateOfPackage`、`readStateOfModEff`、`writeStates` |
| `Driver.Dt.*` | DT 路径按阶段拆分（不再有单文件 facade）：`Dt.Core`（无状态工具：解析结果视图、声明/缓存拼接、增量 elab 桥、codegen 检查薄封装）、`Dt.Load`（`CheckTarget` 与全量 / 接口预置加载）、`Dt.Check`（全量 / 接口预置 / 增量检查、`CheckedPackage` 与告警收尾）、`Dt.Repl`（REPL / LSP 会话的加载、自动签名与洞查询）、`Dt.Eval`（`main` 求值与测试入口一次精化）、`Dt.Split`（逐模块 codegen）、`Dt.Warn` / `Dt.Interp` / `Dt.ElabStart` / `Dt.AutoSig` / `Dt.Seal` / `Dt.Visibility` / `Dt.Materialize` / `Dt.Aux`。子模块之间只向下依赖，不引用已删除的 `Dt` facade | `dtCheck`（`Dt.Check`）、`dtEvalTestEntry`（`Dt.Eval`）、`dtSplitProjectParts`（`Dt.Split`） |
| `Driver.Compile` | 编译入口：`PackageContext` 检查/编译、目录式 codegen、构建脚本执行；源码扫描的唯一实现是 `scanRootsEff ScanDigest|ScanImports`（`rootSources` 与 `closureModsEff` 都是它的投影；`ScanImports` 只解析模块头 + import 区取依赖边，不解析声明区；`ClosureMod.cmKey` 同时保留 build-meta 用的 63-bit 键）；包级 check 按固定路径读 `<包状态>/modules/<pkgKey>/<模块>.state` 的帧头（本包与依赖各自目录；依赖导出面缺件 ⇒ 回退全量），同树 build 由 `<pkg>/.output` 的 `build-meta.json` 判新鲜、显式 `--no-compile --out` 每次重跑 codegen；依赖模块状态按帧头逐模块探测（导出面缺件 ⇒ 递归构建依赖，仍缺才回退全量；模块顺序按内容键 / 模块名排序，不落盘），依赖身份由依赖根的源码闭包 + manifest 现场算；状态影子写、`VUNA_ELAB_FULL=1` 强制全量、`VUNA_IFACE_AUDIT=1` 双路径对拍；判据见 [cache.md](cache.md) | `checkPackage`、`compileToDir`、`depIfacesOf`、`buildMetaText`、`metaUpToDate` |
| `Driver.Graph` | 查询图节点表：`GraphNode`（key = 输入地址、kind = 源摘要/模块状态/pass、deps、cost）与 `ifaceNodesOf` / `graphLayers` / `graphStats`。当前接模块状态 / 源摘要 / 优化 pass 节点（`ifaceGraphOf` / `passNodesOf`），闭包外依赖保留 `ext:` 哨兵；`planLayers` 按依赖层输出 `NodeHit` / `NodeRecompute`（`isHit` 由调用方给，图本身不做 I/O），`planSummary` 给命中/重算计数；有效性由模块状态的帧头回答。生产路径只接模块状态节点：pass 节点不执行、不落盘，IR pass 链仍走 `PassTable.passSpan` | `ifaceNodesOf`、`graphLayers`、`graphStats` |
| `Driver.CompilerCli` | 编译器自己的 CLI（`vunac`）；含受限进程执行入口 `runIn`；workspace check/build 单元、`pack --package`、`version` | `runCompilerCli`、`compilerUsageLines`、`runIn` |
| `Driver.Target` | 非 OCaml 目标的后端驱动：检查 + lowering 后分派；native 在进程内跑（`dispatchNative`），wasm 把 `IrProgram` 编码后经临时文件交独立进程 `vuna-target-wasm`（`--ir` / `--out` / `--print` / `--diag`）；产物不缓存 | `compileBackend`、`dispatch` |

`packages/vunac/vuna.toml` 的 `[export]` 列出全部模块（模块即公开面，没有内部模块；
`seed-ocaml/` 闭包另含 `vuna-ir` / `vunac-base` / `vuna-target-ocaml`）；
编译器直接使用 `prim_*`（无 manifest 能力/特权声明）。工具链模块不在此包。

## 产品 CLI 与工具链模块（不进 seed）

模块按包分布：入口 `packages/cli`、共享库 `packages/toolkit`、命令实现 `packages/toolchain`、
命令插件 `packages/{fmt,lint,lsp,repl,dev}`、测试 `packages/test`、JSON `packages/json`；
下表只列主要入口，完整清单见各包 `[export].modules`。

| 模块 | 职责 |
| --- | --- |
| `Vuna.Cli` | 产品 CLI：工具命令分发 + in-process 调 compiler 命令（`runCli`） |
| `Vuna.Toolkit.Interp` | 解释器 facade（DT 精化 + 核心求值，调 `Driver.Dt.Eval.dtEvalFile`；工具链侧） |
| `Vuna.Toolkit.SourceScan` | 目录遍历小工具（fmt/doc/test/Index 共用，`collectVunaFiles`；骨架在 `Vunac.Base.Walk`，遵守 `.gitignore`） |
| `Vuna.Fmt`（+ `Fmt.Comment`/`Decl`/`Expr`/`Util`） | 源码格式化器（`vuna fmt`，parse → 规范打印；门面只导出 `formatSourceWith`）。注释槽位以条目节点的 `NodeRef` id 为键：`anchorRefs` 从 parser 的事件流按树节点种类收集挂载点（声明 / 模块头 / 导出项 / import / fixity / 构造器 / 字段 / 方法 / do 语句 / 绑定 / 分支），渲染时同一个 id 直接查表 |
| `Vuna.Lint`（+ `Lint.Rules`/`Fix`/`Diagnostics`） | 风格检查与自动修复（`vuna lint`）；规则见 [lint.md](lint.md) |
| `Vuna.Repl` | 交互式 REPL（`vuna repl`；定义自动签名、行编辑/Ctrl-R、`:load` 文件/目录/模块；表达式经 DT 求值） |
| `Vuna.Toolchain.Doc`（+ `Doc.Types`/`Comments`/`Model`/`Prose`/`Html`/`Run`） | docstring 提取 + 单文件交互 HTML（`vuna doc`）；见 [api-docs.md](api-docs.md) |
| `Vuna.Toolkit.TypeRender` | 语法级类型打印单一真源（api / doc / search 共用） |
| `Vuna.Toolchain.Search`（+ `Search.Types`/`Query`/`Run`） | 名称 / docstring / 类型检索（`vuna-dev map search`） |
| `Vuna.Toolkit.Index`（+ `Index.Types`/`Scan`/`Query`/`Render`） | 源码符号索引（`vuna-dev map` / `vuna-dev api`；parse 级，进程内重建、不落对象库） |
| `Vuna.Lsp`（+ `Lsp.Protocol`/`Diagnostics`/`Query`） | LSP 服务端（JSON-RPC over stdio；方法见 [tooling.md](tooling.md)） |
| `Vuna.Json` | JSON 值模型 + Content-Length 帧 + JSON-RPC 信封 + 连接循环（LSP/REPL 共用） |
| `Test.Runner` | 包内测试运行器（`packages/test/app`；`vuna test`） |

这些模块永不进入 seed（见 [bootstrap.md](bootstrap.md) 的 TCB 边界）。

## 编译链

只有一条链：`Loader → Elab → Lowering.Program（Core → IR）→ Target.Ocaml.{Decl,Term,Assembly}`，
由 `Vunac.Driver.Compile` 的 `checkPackage` / `compileToDir` 组合：

- `Pkg.contextForFile` / `contextForDir` 给出唯一 `PackageContext`（最近 manifest + 依赖
  闭包；无 manifest 为 base-only）；
- `Loader.Load.loadProject` / `loadProjectModules` / `loadProjectSource` 解析 import 图并
  flatten（内部名字带模块前缀；包入口按路径得到普通模块 `Main`、`main` 保持裸名且不进
  导出面，匿名 ad-hoc 单文件没有前缀；`Core` 恒注入，`Base` 必须显式 import），随后
  `Loader.Expand`
  在名字解析前展开内置宏；
- `Loader.Resolve` 的内建 arity / 内建环境放行、`Elab.BuiltinEnv` 的签名全部来自
  `Vunac.Base.Intrinsics`；没有 manifest 能力/特权/信任检查；
- `Elab.Driver.elabProgramFull` 做 DT 双向精化（record 声明由 `Elab.Data` 直接精化、
  `deriving` 由 `Elab.Derive` 从字段表展开，多 clause 由 `Elab.Match` 展开），产出
  `DtProgram`（datas / defs / classes / insts）；
- `Lowering.Program` 把本次程序的 datas/defs 降成 `Ir`（`checkProgramOf` 跑程序级检查，
  `lowerUnitOf` 出 `IrUnit`，`lowerEntryOf` 出 `IrEntry`；`check` 只调
  `checkProgramCodegenOf`，不装配）——它是 **Core 的唯一消费者**；
- `Target.Ocaml.UnitGen.genUnitParts` 把 `IrUnit` 装配成「open 头 + 类型 + 桥接 + 正文」；
  `Target.Ocaml.Term.genEntryHook` 渲染 main 钩子；native / wasm 走 `Driver.Target.compileBackend`
  （native 在进程内 codegen；wasm 编码 IR 后交 `vuna-target-wasm` 插件进程）；
- `Driver.SplitGen.generateDtSplitProgram` 按 loader 模块序与声明归属切成逐模块 `SplitFile`
  （每单元经 `Lowering.Program` 出 `IrUnit`；含直接依赖；**唯一输出模型**；`compile` 与 `build` 都走它）。

`check` 只做精化 + 擦除检查并返回警告，不生成代码。包级检查按 `--lib` / `--app` / `--tests`
选择检查面（默认 `--lib`，多个 flag 可叠加，`--all` 打开全部）：`--lib` 以
`[export].modules` 为根，没有 `[export]` 的入口包以 `lib/` 全部模块为根；`--app` 检查
`app/Main.vuna`；`--tests` 用测试上下文检查 `test/Typed/*.vuna`
（与 `vuna test` 同一发现口径）。未给 scope flag 时默认 `--lib`；纯入口包（没有 `[export]`
也没有 `lib/`）回退 `--app`，避免默认 check 对可执行包变成空操作。

单文件夹具没有单独的加载路径：它按最近 `vuna.toml` 取包上下文（无 manifest 为 base-only），
之后与包内模块走同一 flatten / 精化 / codegen——只有包上下文不同，没有第二套加载语义。

## 接口摘要（TTC 式模块化精化）

`vuna check` / `build` / `compile` 可以**只精化本包声明**：依赖包的模块产物被压缩成闭合的
模块状态，根包从状态重建精化起始状态。模型参考 Idris2 的 TTC：**状态只含闭合结果，不携带
elab 状态**（没有跨包 `sols` / `next` / dict goals）。

粒度是一层：

- **模块状态**：`Driver.Iface.ModuleState`（闭合产物 + 终止性上下文 + 元数据），
  每模块一个文件 `<pkg>/.vuna/modules/<pkgKey>/<模块名路径>.state`。文件是标准 Store
  framing，codec 里带输入摘要（`module-state 2@<cmAddr>`）：读侧只读帧头判断是否命中，
  写侧只写内容变化的模块。没有独立的 Core 对象、没有 `VUNA_CORE_*` 开关。
- **依赖身份**：`manifest:<toml 摘要>:<根源闭包摘要>`，不落独立对象；依赖模块状态的
  覆盖性按帧头探测导出面。模块状态的顺序不在载荷里：由编译器按
  （内容键, 模块名）确定性排序。

设计、字段、失效判定与 `ifaceHash` 口径见 [cache.md](cache.md)。

### 数据流

```text
check / build pkg
  ├─ 没有 check 结果重放：每次都精化（失败的检查同样重跑，干净模块按状态复用）
  ├─ VUNA_ELAB_FULL=1 → 全量：loadProject + elabProgramFull（整闭包）
  └─ 否则 depIfacesOf：逐依赖包读 `<包状态>/modules/` 帧头（导出面缺件 ⇒ 回退全量）
        ├─ 帧头 codec 里的输入摘要 / 载荷校验 / 源码模块集合 任一失败
        │     → 全量回退（并重写本包模块状态）
        └─ 全部可用 → 状态路径（无干净模块 = 包内全量；有干净模块 = 只精化脏模块）：
              modulesOfStates + cleanModules → Loader.loadProjectWithPreloaded（依赖 + 干净模块零 parse）
                → resolveProjectKeeping（种子模块已解析，跳过）
                → depStartOf（起始 Ec + globals；依赖 artifacts 来自模块状态）
                → elabProgramFullWithAux（只喂脏模块 decls；干净/依赖 decls 只作终止性/record 上下文）
                → checkDtProgram（擦除/名字护栏；datas = 依赖 datas + 本包 datas）
                → 写本包 per-module 状态（stateOfPackage：按归属切分 + zonk + iface 哈希）
```

状态字段（每个模块只存**自己的声明**，依赖闭包由读方逐包合并）：`datas`（kind + 构造子类型）、
`defs`（type + body）、`globals`（签名面）、`insts`（tele / 约束 / 头）、`classes`（投影 /
字段类型）、`msRecords`（record 头）、`msPrepared`（终止性上下文）、exports / fixities /
imports、`msSource`、`msIfaceHash`、`msDepHashes`、`msDefLocs`。

### 硬不变量

1. **`Ec.deftbl` 只能装定义体**（`DtDef` 的 body）。签名项（尤其 `Int ↦ Type`、`String ↦ Type`
   这类内建类型 global）绝不能进 deftbl：`force` 会做 delta 展开，把 primitive 类型归约成
   `Type`，进而让 `Eq String` 的类参数变成 `Type`、所有内建实例头同归约，报出
   `TC_AmbiguousInstance (Eq Type)` 假歧义。
2. 摘要项必须**闭合、无 `TMeta`、无负 de Bruijn 索引**；已解元变量按出现点深度 quote
   （`Core.Eval.substSolvedMetasAtTbl`，`quote 0` 会把 binder 下的解拍成负/错位索引，而
   `lookupEnv` 对 `i <= 0` 取最内层变量 ⇒ 静默取错 binder）。
3. 失败语义：摘要缺失/不闭合/校验失败 ⇒ 回退全量；**摘要路径的 `Err` 必须上报**（绝不回退，
   否则吞掉本包真实错误）。安全阀宁可慢，不静默漏检。
4. 精化器允许**擦除位置**的未解元变量：写摘要时按「模块名 + 首次出现顺序」冻结成负编号
   （`Driver.Cache.freezeCachedProgram`）。fresh 元变量从 0 起编号 ⇒ 负号与 fresh 天然不
   相交，读侧直接合并、不做任何重编号；同一模块的同一结构位置永远得到同一 id（载荷与接口
   哈希跨精化路径稳定）。
5. **record 精化需要依赖包的 record 头**：字段访问 / record 更新 / record 模式在语法降级里
   依赖 `RecordMeta`。状态路径把依赖模块的 `msRecords` 作为 `termAux` 传入
   `prepareDeclsWith`，只取 record 头参与降级、不精化它们——缺了它，依赖包类型上的字段访问
   会报 `unknown field`（如 `c.commentKind`）。
6. **接口哈希链必须闭合**：`msIfaceHash` 覆盖导出面 + 导出定义体（不含 span / 源路径）；
   `msDepHashes` 记录直接 import 的接口哈希，读侧逐项比对（包内模块也参与）。
7. **全量与摘要路径精化同一模块集**：两条路径都只保留入口 import 闭包（`filterProjectToImports`）。
   装载器为名字解析注入的内建模块（及其 import 闭包）不一定被入口引用，不裁剪就会让全量
   冷路径把未引用模块也精化进 codegen，与摘要路径的产物不一致（`VUNA_IFACE_AUDIT=1` 的
   `subject=compile` 对拍即此口径）。

### 已知边界

- 状态物理单位是**模块**（per-module 文件）；包内精化按模块增量（干净模块复用、脏性沿 import 保守传播）。
- 依赖包的实例/类仍全部并入精化环境（过近似）；模块签名隔离另立项。
- 纯代码生成整包跑（生成占冷 build ~10–20%，逐单元可并部分仅 7–8%，
  并行收益 <7%；见 [compiler-benchmarks.md](compiler-benchmarks.md)）。
- LSP / REPL 消费接口默认开启（`VUNA_IFACE_TOOL=0` 关闭）：惰性闭包 + 会话缓存 + 单文件
  增量 + 单模块写回；工具写回与整包产物按 `meOrigin` 结构性隔离。残留擦除位 meta
  在写摘要时冻结成负编号（`Driver/Cache.freezeCachedProgram`），跨包共享不再依赖读侧
  段号重编号（gh#136）。
- 源校验默认内容哈希；mtime+size 只用于同秒安全窗（`mtimeSafetyWindowSec`），不参与判等；缓存载荷是
  各模块的规范编码（`Base.Encoding` / `Frontend.Canonical.*` / `Core.Canonical` / `Elab.Canonical`）+ `Base.Store` framing（magic/tag/codec/len/内容地址），读侧坏条目
  即 miss 并覆盖写（见 [cache.md](cache.md)）。

## codegen 的表示

擦除型 codegen 用 `Core` 的 `Term` 视图生成原生 OCaml：用户 `data` 编译成 OCaml 变体
（每个族一个 `type 'a t_F = ...`）；`Int`/`String` 是语言 primitive（OCaml `int`/`string`），
`Bool`/`List` 是 `Core` 的普通 data：canonical `Core.Bool` 精化成 OCaml `bool`
（`TBool`），`List` 按完整符号生成普通变体；`case` 编译成 OCaml `match`、构造器直接
构造变体。`Core.Nat` 同样不进运行时变体：零/后继、字面量与 `case` 降成 OCaml `int`
与 `if`/`let`（表示类别来自 `Vunac.Base.Intrinsics.canonicalFamilies` 的 `FamilyRepr`；
`Lowering.Program` 过滤族、把 `TNat` / 开放 Succ 链降成整数字面量、降级 Nat case，后端只渲染），
算术走 `bi_nat*`。运行时表示由 `Core.rigIsErased` 判定（0 擦除，1/ω 保留）；
**例外（`resIdx i o` 这类擦除依赖）**：运行时类型在 OCaml 里不可命名时（卡住的类型族应用）
整个字段用不透明值 `Obj.t`、构造子实参插 `Obj.magic`（判据 `ctorOpaqueFlagsOf`）；表达式
位置的 binder 使用由精化器插隐藏 cast `prim_erase`（求值期恒等消去）。见
[effects.md](effects.md) §5。`Elab.Usage` 另做整程序用量检查（QTT 0/1/ω，见
[qtt.md](qtt.md)），不依赖 multiplicity。运行时前导代码（`bi_*`、`dtp_*`、宿主原语桥接等）在
`Target.Ocaml.Term.dtRuntime` / `dtRuntimeWith`；宿主原语段（`dtHostRuntime`）是唯一引用
Unix（`Unix.stat` / `gettimeofday` / `readlink`）的块，`build.sh` 按文本里是否出现 `Unix.`
决定链不链接 `unix.cmxa`——原语语义见 [primitives.md](primitives.md)。`dtRuntimeWith` 按程序级
旗标（`IrShared`（`Ir.Model`）的 `irSharedUsesFloat` / `irSharedUsesTrace` / `irSharedUsesObs` /
`irSharedUsesHost` / `irSharedUsesEff`）**按需追加**运行时段：不引用
浮点 / tracing / 观测 / 宿主 / 效应机器的程序，产物里根本没有那些代码（因此关闭口径下
产物逐字节不变）。调度器 runtime 不存旗标：动作入口（`dtp_sched_main`）与观测
（当前任务槽）各自触发它。字符串 / 数组 / 字节缓冲 helper（`dtStrRuntime` / `dtArrRuntime` /
`dtBufRuntime`）另按**剪枝后保留单元**的文本里是否引用对应 helper 名决定：纯数值程序的
`Vuna_runtime.ml` 不带 `bi_str*` / `dt_show_string` / `dtp_array*` / `dtp_mbuf*`，因此
`String` / `Bytes` / `List` / `Array` / `Char` 整串 stdlib 模块都不进产物启动路径。
异常报告器（`dtReporterRuntimeWith`）用字符 / 字节原语实现位置表扫描与帧名解析，同样不引用
这些模块。观测段（`Target.Ocaml.Term.dtObsRuntime`，约 390 行 OCaml）提供 `dtp_obs_*`：
级别读取、span、计数、日志、CPU 采样（`ITIMER_PROF` + `SIGPROF`）、内存采样
（`Gc.Memprof`）与 `at_exit` flush；规范见 [observability.md](observability.md) §3/§6。

只用 OCaml 标准库 + Unix（运行时前导代码），不依赖解释循环。代码质量要点：

- **依赖分组**（函数级 SCC，与模块间依赖无关）：用 Kosaraju SCC 求函数依赖分量
  （`Lowering.Program` 用 `Ir.Analysis.assembleGroupNames`，分组结果带 `irGroupIsRec`），
  自/互递归分量才用 `let rec ... and ...`，非自递归
  单函数用 `let`；
- **比较运算符特化**：精化期按实参类型把 `==` `/=` `<` `<=` `>` `>=` 重写为
  `bi_eq_int` / `bi_eq_str` 等单态 helper；其它类型走 `Eq`/`Ord` 字典参数；
- **短路**：`a && b` / `a || b` 在精化期降成 `TIf`，左侧能决定结果时不求值右侧；
- **字符串拼接**：`++` 走 `bi_concat`（OCaml `^`）；
- **零参定义求值一次**：零运行时参数的顶层定义直接生成 `let v_x = body`；递归组里零参
  非构造子 RHS 报 `CG_RecursiveValueDefinition`；
- 唯一输出模型是**逐模块**：`Driver.SplitGen` 把同一个 `DtProgram` 按模块切成
  `Vuna_runtime.ml` + 各源码模块 + `Main.ml`（**不生成 `.mli`**）。

编译产物为 OCaml 源码后由 `ocamlopt` 编译链接：`vuna compile` 只产源码目录，由调用方执行
生成的 `build.sh` 编译；`vuna pack` 在 codegen 后直接执行 `build.sh`
（`Driver.Split.buildScript`，flags `-g -w -a+39 -warn-error +39`），按直接依赖分层构建
（层内并行）、每模块精确增量并链接出 `DIR/bin/<包名>`。

### 输出模型（唯一：逐模块 split）

`Driver.SplitGen.generateDtSplitProgram`（入口 `Driver.Dt.Emit.dtSplitProjectParts`（接口路径 `dtSplitProjectWithIfaces`））接收 loader 的
模块序（依赖在前）、entry decls 与完整 `DtProgram`，产出 `List SplitFile`；每个 `SplitFile`
= 编译单元名 + 磁盘相对路径 + 文本 + **直接依赖单元列表**（含 `Vuna_runtime`、不含自身；
runtime 单元依赖为空，其余依赖只记实际引用到的单元，不是「所有前序单元」）：

1. `Vuna_runtime.ml`：`dtRuntimeWith`（`Target.Ocaml.Term`）= 运行时常量 + `dt_def_locs`
   定义位置表（mangled 值名 → `定义名 (相对路径:行)`，路径来自 `IrShared.irSharedDefLocs`
   + 增量路径的 `extraDefLocs`，已按模块根/包目录归一，落盘前排序保证确定性）
   + `dt_report_exn` 未捕获异常报告器（见 [debugging.md](debugging.md)）；
2. 每个源码模块一个 `.ml`，磁盘路径 = 完整模块名（`Vunac.Frontend.Parser` →
   `Vuna/Compiler/Frontend/Parser.ml`、`Base.Data.List` → `Base/Data/List.ml`；拓扑序）；
   OCaml 编译单元名仍是去掉包前缀后点转 `_d` 的扁平名（`Frontend_dParser` / `B_dData_dList`）。
   文件头**只** `open Vuna_runtime`，
   没有 open 链；跨单元引用（值 `v_*` / 构造子 `C_*` / 类型 `t_*`）一律渲染成 OCaml
   限定名 `Unit.name`（`Unit` = 定义该名字的编译单元，如
   `B_dData_dList.C_List_Cons`），同单元内仍是裸名。名字只编码**本地段**：单元内的声明
   共享同一个模块前缀，所以 `A.B.foo` 写成 `v_foo` 而不是把整条路径背进标识符；`List` 桥接放在声明 `List`
   族的模块文件里；
3. `Main.ml`：入口模块 `Main` 的 datas + defs + `main` 钩子（入口文件里的 `data` 也必须发进来）；
   首行是 `Printexc.record_backtrace` 序言，钩子在 `try` 内执行入口动作；
4. `build.sh`：不在生成器内，由 `Driver.Compile.compileToDir` 用 `Driver.Split.buildScript`
   写盘；`vuna pack` 随后执行它。

`build.sh` 的内部只有一份单元表（`@` 分隔并行层，其余行 `单元 源路径 直接依赖...`，拓扑序），
编译调用、stamp 与链接顺序都从它派生。构建先把源路径映射到 `.vuna-build/<单元>.ml`（gitignore
的 scratch；根单元跳过），再在映射目录里编译/链接，因此调试信息与回溯里的文件名仍是单元名。
干净构建（无 `.cmx`）在 `JOBS<=1` 时一次 `ocamlopt`
编译全部源码，其余情况按依赖分层（`depth(u) = 1 + max(depth(dep))`，同层单元互不依赖），
层内 `&` + 层末 `wait` 并行；每单元 stamp 只含自身 `.ml/.mli` 与**直接依赖**
的 `.stamp` 内容哈希——改一个单元只重编它的（直接/传递）依赖者。链接顺序 = 拓扑序
（依赖在前）。依赖图是精确 DAG（没有「全序 open 链 / 文件顺序即依赖顺序」模型）。

命令边界：`compile` 成功静默（不写 `build-meta.json`、不调 `ocamlopt`）；`build` 默认输出到
`<PKG-DIR>/.output`（`--out DIR` 覆盖），codegen 后执行 `build.sh` 链接，`pack --no-compile`
只产源码。workspace 根是多包时 `--out DIR` 落在 `DIR/<包名>`，最终二进制是
`DIR/<包名>/bin/<包名>`（无 `--out` 时各成员仍写自己的 `<包目录>/.output`）。确定性、build meta 与增量语义见 [packages.md](packages.md) 的
「构建确定性与增量」。

文件划分只由源码顺序与名字决定，不依赖时间 / 环境（确定性）；无法归属的 `DtDef` /
`DtData` 报清晰错误，不静默丢弃。生成链的护栏（构造子字段形状单一真源、
`checkResolvedModules`、entryDecls 与归属校验、`Lowering.Program.ensureUniqueOcamlNamesIn`）见
[core.md](core.md) §7。

**零成本表示**：`Lowering.TypeRender` 对 `newtype` 产出 `IrUnboxedDecl`
（后端渲染成 OCaml 类型别名而不是变体，如 `type t_UserId = int`；字段不透明 / 函数 / 未知名字段
保持装箱，类型参数与别名实参按字段实际引用的参数渲染）。构造子应用在 Lowering 就只保留单字段
（`MkWrap 1` → `1`），构造子 `case` 与 catch-all 首分支降成 `IrLet`（判据是
`LwEnv.lwUnboxed`，不再有 IR 表示 pass）。`Bool` / `Nat` / 内建特殊族、
普通 `data` / `record`、多字段 / 多构造子族、递归候选仍走普通表示；判定在
`Elab.Representation.unboxedInfoOf`，字段形状同源（`ctorKeepFlags`），详见
[type-system.md](type-system.md) §擦除与运行时表示。`deriving via field` 的实例搜索
委托见 [records-classes.md](records-classes.md) §`deriving via field`。

## codegen 夹具基线

codegen 健康由**固定夹具**度量：`packages/vunac/test/corpus/codegen/` 是冻结的包（data/多构造子、case、
record、class/instance/deriving、as-pattern、where/let 多 clause、List 结构递归、Int 相等、
零参定义、动作/do、`prim_*` 的 `Eff` 包装、跨模块 split）。`checks.vuna-metrics` 用
`vuna pack --no-compile` 生成它，剔除标准库 / 内建模块与 runtime 产物后，
用 `nix/tools/metrics.sh` 与 `checks/data/codegen.baseline` 做**精确基线**比较
（`<metric> =<expected>`，不等即失败）。

输入固定，所以任何漂移都是 codegen 输出变化，必须复核后更新基线；剔除 base/runtime 是
因为它们的尺寸随功能增长，纳入会重新引入「移动靶」。正常语言/检查器功能提交不改基线；
有意改 codegen、夹具或 base 接口时，重跑 `sh checks/vuna-metrics.sh` 取新值并复核
diff。盲区：base/runtime 自身的 codegen 不在这条门禁里；尺寸也不等于耗时——耗时/内存看
`bench/bootstrap.sh`。

**种子尺寸不设门槛**：`seed-ocaml/` 的绝对 bytes/lines 随功能增长，没有可比性；bench 的
`sizes.seed_bytes` / `stage1_bytes` 只作参考，`nix/tools/metrics.sh` 仍可手动量任意产物。

## 相关阅读

- 子系统数据流与改动定位：[architecture.md](../architecture.md)
- Core / NbE / 精化器内部规则：[core.md](core.md)
- 内建声明面、原语语义与宿主层：[primitives.md](primitives.md)
- 包格式、build meta 与增量构建：[packages.md](packages.md)
- 种子策略与 rotation：[bootstrap.md](bootstrap.md)
- 工具链（goal / LSP / 错误码）：[tooling.md](tooling.md)

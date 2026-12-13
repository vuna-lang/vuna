# LSP server（`vuna lsp`）

本页是 `vuna lsp` 的接口契约：传输格式、已实现方法、符号解析与可见性、诊断来源、缓存与
已知边界。命令注册与 flag 见 [cli.md](cli.md)，索引与 docstring 见 [doc.md](doc.md)，
观测归因见 [observability.md](observability.md)。

## 进程与传输

`vuna lsp` 是一个 **JSON-RPC 2.0 over stdio** 的语言服务：从 stdin 读帧、向 stdout 写帧，
日志一律走 stderr。它是产品 CLI 工具链模块（`packages/tools/lsp/lib/Vuna/Lsp.vuna` + `Lsp.Protocol` /
`Lsp.Diagnostics` / `Lsp.Query` / `Lsp.Bindings` / `Lsp.Macro`），**永不进入 seed 闭包**。

启动参数只有 `--stdio`（空操作）：LSP 客户端惯例会把它加进 argv（例如
vscode-languageclient 在 `transport = stdio` 时无条件追加）。**stdout 只放协议帧**，启动日志
与参数错误都写 stderr（直接写 fd 2，stderr 是管道时也不会丢）。

### 帧格式

```text
Content-Length: <字节数>\r\n
\r\n
<JSON 正文>
```

接收端同时容忍以 `\n` 结尾的 header 行（部分客户端 / 编辑器会发裸 `\n`）。
`Content-Length` 按**字节**计，不是字符数。

**读取必须是字节级的**（`prim_readBytes` → `Vuna.Lsp.Protocol.readChunk` + 缓冲）：body
后面**没有尾随换行**，而交互式客户端（`initialize` / hover / definition 等请求）在拿到
响应之前不会再写任何字节。若用 `prim_readLine` 按行切 body，服务器会阻塞在「等 body 的
换行」，客户端阻塞在「等响应」——`initialize` 就永久挂起，编辑器表现为「LSP 进程起来了但
什么功能都没有」。回归测试见 smoke 第 18 项。

## 已实现的方法

| 方法 | 行为 |
| --- | --- |
| `initialize` | capabilities：Full 同步、hover、completion（`.` 触发）、definition、references、documentSymbol、documentFormatting、documentHighlight、foldingRange、semanticTokens（full；legend 见下）、workspaceSymbol、codeAction（`quickfix` + `refactor.rewrite`）、rename（`prepareProvider: true`）、executeCommand（`vuna.fixAllLint`）、diagnosticProvider（pull）；`serverInfo` |
| `initialized` | 通知，无响应 |
| `textDocument/didOpen` / `didChange` / `didClose` | 内存维护打开文档表（Full 同步）；声明 pull 能力的客户端只更新文档表，不触发 push |
| `textDocument/publishDiagnostics` | 包上下文解析 / DT 精化 / 覆盖性诊断 + lint 诊断（**仅**未声明 pull 能力的客户端；声明了 pull 的客户端只走 `textDocument/diagnostic`，否则客户端 push/pull 两个诊断集合会让同一条诊断显示两遍） |
| `textDocument/diagnostic` | **pull diagnostics**（LSP 3.17）：`{kind:"full", items:[...]}`，与 push 同一条诊断链与 JSON 字段；不额外发通知。pull 客户端（`initialize.params.capabilities.textDocument.diagnostic` 为对象）的唯一诊断通道 |
| `textDocument/hover` | 洞（`_` / `?name`）的目标类型与上下文（容错查询；文本里没有洞 token 时跳过精化）→ 宏调用名（`name!` 的展开结果）→ 模块引用（`import` / 导出项 `module B` / 模块头 / 限定名前缀；带模块 docstring）→ 局部绑定（参数 / λ / `let` / `where` / `case` / `do` / `as` / 模式；语法类型或精化器推断类型，单行值时同时显示值）→ 标识符签名 + `-- |` docstring（多行保留；内建原语给 primitive 签名）。普通注释不进入 hover。`range` 落在**光标 token** 上（不是符号定义位置）——客户端用它判断 hover 何时失效 |
| `textDocument/formatting` | `Vuna.Fmt.formatSourceWith` 全文替换 TextEdit（fixity 取程序级可见闭包）（解析失败返回空） |
| `textDocument/documentSymbol` | AST 声明树（data/record/class 带子节点）；每个节点带 `detail`（与 `vuna-dev api` 同源的签名文本，如 `fn : Int -> Int` / `data Wrap a`，成员节点是自己的类型），客户端大纲/面包屑据此显示签名 |
| `textDocument/semanticTokens/full` | 语义 token（delta 编码 `[deltaLine, deltaStartChar, length, tokenType, modifiers]`）：`Vuna.Lsp.Semantic` 用 `parseSourceDetailed` **一次**词法 + 语法得到的 `parsedToks` + 当前文件**声明表**（data/record/class 名 → type、构造子 → enumMember、record 字段 → property、函数/axiom → function、class 方法 → method、顶层子句参数 → parameter、模块前缀 → namespace、`name!` → macro、`?name` → variable + `hole` modifier）。字符串、注释与运算符**不产出**语义 token（会覆盖 TextMate 的插值/转义分层）。结果按 `(uri, 内容哈希)` 缓存在 `DocCache.dcTokens` |
| `textDocument/documentHighlight` | 光标符号的当前文件出现位置（`{range, kind:1}`）：局部绑定复用 `Bindings.bindingRenameOccurrences`（作用域精确，与 rename/hover 同源）；顶层符号退化为同名 `ident` token（CST 流，跳过注释/字符串）；关键字 / `_` / 软关键字回空数组 |
| `textDocument/foldingRange` | 按行首缩进的 offside 块（`Vuna.Lsp.Folding`）：缩进变深开块、回到同级/更浅关闭；空行不参与、不计入块尾；只发 ≥2 行的块（`kind: "region"`） |
| `textDocument/definition` | 宏调用名（`name!`）→ 空（内置宏没有源码定义）；模块引用 → 目标模块文件的 `module` 头名字；局部绑定 → 当前缓冲 binder 名字；否则当前文件可见符号（当前模块 → 内建原语 → open import 的导出表）→ 同文件兜底 |
| `textDocument/references` | Index：token → 当前文件可见符号；references 用 `Ref` 的精确行 / 列（内建原语 / 不可见符号回空） |
| `textDocument/prepareRename` | 光标 token 的 range + placeholder；关键字 / 内建原语 / base 标准库（`Int` 等）/ 当前文件不可见的符号 / 洞 / 非法新名 → `result: null`，不崩溃 |
| `textDocument/rename` | 局部绑定（参数 / λ / `let` / `where` / `case` / `do` / `as` / 记录字段 binder，当前文档）+ 顶层符号（函数/类型/构造子/记录字段/class 方法/axiom，含导出列表；只认当前文件可见的符号）；跨文件按 Index refs 跟进直接 import 目标模块的候选模块；返回 `WorkspaceEdit {changes}`，去重、cap 1000。边界：运算符/deriving/fixity/模块名不改，类型名在其它模块**签名**里的跨文件使用不跟进 |
| `textDocument/completion` | 关键字 + 当前缓冲顶层符号 + Index 符号；`.` 后按模块过滤；Index 项带 `detail`（签名）与 `documentation`（Markdown docstring，文本来源与 hover 一致：打开中的缓冲 > 磁盘），`label` 去重时 Index 优先 |
| `textDocument/codeAction` | 两类动作（cap 20，case split 在前、fix all 占最后一格）：<br>(1) lint finding 的 **quick fix**：只对可自动修复（`findingEdit`）且行范围与请求 range 相交的 finding 生成 `{title:"fix: <rule>", kind:"quickfix", diagnostics:[<diagnostic>], edit:{changes}}`；内嵌诊断复用 `Vuna.Lsp.Diagnostics` 的 finding→diagnostic 转换（与 `publishDiagnostics` 同一条 JSON：`range` / `severity` / `source` / `code` / `message`），客户端可按 `code` 关联到已有诊断；另给 `fix all lint findings`（**`Command` 形式**：`{kind:"quickfix", command:{command:"vuna.fixAllLint", arguments:[uri]}}`，不内嵌 edit）。<br>(2) **case split**：光标在洞（`_` / `?name`）上时，对洞上下文里**类型头可解析到非索引 data / record** 的每个 binder 生成 `{title:"case split on <name>", kind:"refactor.rewrite", edit}`：非索引 data 的 newText 为 `case <name> of` + 每构造子一行 `<Ctor> _... => _`（构造子参数用 `_` 占位；隐式构造子参数不进模式）；record 是单构造器（构造器名 = 类型名），只生成**一条** record 模式分支 `<Type> { <field> = _, ... } => _`（字段写全）。分支缩进 = 洞所在行行首缩进 + 2。构造子来源是 parse 级：当前缓冲 AST + 按包上下文模块根读依赖模块（`import qualified` 时写限定名 `Mod.Ctor` / `Mod.Type`，open import / 经 `Core` 或 `Base` 自动导入的 base 类型写短名）；类型头的应用文本按精化器 show 的左结合全括号递归剥括号（多参数 data 的 `((Base.Data.Pair.Pair Int) Bool)` 也能解析）。构造子 / record 字段来自**精化器**（`DtGoalInfo.dtGoalInfoSplits`）：非索引 data 枚举全部构造子，索引族按当前目标上下文的索引约束过滤可达构造子（`Vec a (Succ n)` 只给 `VCons`）；record 字段取自声明字段表。依赖模块的导出面仍按源码解析：只有通过 `export data T(..)` / `export type T(A, B)` 导出的构造子才可见；裸导出（`export data T`）只导出类型名，不给 case split；类型所在模块未直接 import 且不在 `Core` / `Base` 自动导入面时同样不给动作。洞在**类型位置**（签名 / 注解 / Pi / 字段类型）时不生成 `case` 表达式。<br>`context.only`：quickfix 只在未限制或含 `quickfix` 时给；case split 只在未限制或含 `refactor` / `refactor.rewrite` 时给；不含对应 kind → 空数组。 |
| `workspace/executeCommand` | `vuna.fixAllLint`（arguments = `[uri]`）：按当前缓冲重算 lint + `Lint.Fix.fixLoop`，回 `result: null` 并发一条**服务器 → 客户端**的 `workspace/applyEdit` 请求（整文档替换 `WorkspaceEdit`；客户端应用，服务器不写文件、不等响应）。无改动时只回 null；未知 command → `-32602`。 |
| `workspace/symbol` | Index 符号过滤（有上限） |
| `shutdown` / `exit` | 正常退出语义：收到 shutdown 后 exit 退 0，否则退 1 |

## 洞（`_` / `?name`）的 hover 目标

DT 里 `_` 是匿名洞，`?name` 是命名洞（`?` 与标识符紧邻）。hover 对洞返回位置、目标类型与
上下文：

- 位置是 `文件:行:列`，与所有其他诊断一致（**1-based**）。
- 目标类型是精化后 zonk（代入已解元变量）再打印的。
- 上下文是洞建立时精化上下文快照里的**全部可见绑定**（名字 : 类型，最内层在前）。
- 所有记录的洞都会列出（已解 / 未解都算 goal）。未解洞走容错查询，不让 hover 直接失败；
  `check` / `compile` / `build` 仍在严格收尾处报 `TC_UnsolvedHole`（命名洞的诊断带洞名）。
  精化中途有硬错误（未绑定名 / 类型不匹配等）时仍返回错误。

实现入口：`Vunac.Elab.Driver.goalsOfProgramTolerant`（返回 `List DtGoalInfo`，含
span、目标类型文本、上下文条目与洞名），LSP 侧在 `Vunac.Driver.Dt.Repl` 的
`dtGoalsSourceTolerant`。

## 模块名与局部绑定的解析

`hover` / `definition` 在洞与 Index 之间插了一步 `Vuna.Lsp.Bindings`（**parse 级**、不触发
索引构建；Index 查询失败或未命中就退回原路径）：

- **模块引用**：`import` 的模块名 / alias、导出项 `module B`（全名或 alias）、模块头自身、
  限定名的模块前缀（`Base.Data.List.map` 光标落在 `List` ⇒ 模块 `Base.Data.List`；落在 `map` ⇒ 不命中）。
  token 本身也作为候选（`Base.Data.Maybe Int` 这种「token 就是模块名」的类型/值写法，光标落在
  `Maybe` 也命中 `Base.Data.Maybe`）；但名字**外侧**的一格（`.` / 空格）不算模块名的一部分，
  光标落在 `.` 分隔符上时 hover / definition 回空（不把完整限定名解析成符号）。
  模块名 → 文件按**包上下文模块根**探测（`Pkg.contextForFile` 的 roots：本包 `lib/` 在前、
  依赖闭包在后，`<pkg>/tests/` 下的路径额外带 test 根与 `[test-dependencies]`；workspace 外的
  依赖包也能定位）；模块 docstring 走 `Doc.Comments.docTableOf`，
  文本来源是**打开中的缓冲 > 磁盘**——服务器把 didOpen/didChange 维护的文档表交给 Bindings，
  所以同一个模块的 docstring 在它自己的文件与引用它的文件里是同一版本；符号 hover 也按同一条
  口径覆盖 Index 的 `symDoc`（Index 本身仍是磁盘快照）。找不到路径时 hover 只给
  `module <全名>`，definition 为空。
- **局部绑定**：顶层函数参数（类型按同名签名的箭头链）、λ 参数、`let` / `where`（签名行
  `Binding.bindSig` 给出类型；值能单行打印时同时显示 `= 值`）、`case` 分支模式、`do` 绑定、`as` 模式、
  记录模式字段。模式里的子 binder 按**声明**给类型：`data` 构造子取 `ctorType` 的箭头域、
  record（含位置构造子）取字段声明、元组 / 列表模式从被匹配类型分解（`(a, b)` / `List a`）；
  跨模块的构造子没有声明可查，子 binder 不给类型（不会退回被匹配值的类型）。作用域是**顺序**的
  （之后的绑定可见前面的、不互递归，与精化器一致），最内层优先；局部名优先于同名顶层符号。
- **推断类型**：精化器在绑定点记录源码 binder 的推断类型（`Elab.Driver.DtElabInfo` 的
  `dtElabLocals`：span + 名字 + 类型），LSP 按**位置 + token 名**查询：λ 参数、`as` 模式名、
  record pun、`case` / `let` 模式子 binder 都覆盖。`as` 模式由 `Elab.Records` 展开成 let，
  绑定 span 保留整个模式，查询按 span 包含匹配；同名 binder 按 span 区分，不按名字全局匹配。
  **语法可得的类型优先**：只有语法类型为空的 binder 才跑一次容错精化（`localsForDoc` /
  `elabForDoc`），结果按 (uri, 内容) 缓存在 `DocCache.dcLocals`；精化失败或没有对应记录时
  退回原来的名字 / 值显示，不给猜测类型。Pi / 类型级 binder 仍从签名语法取类型。
- **Pi / 类型级 binder**：`walkExpr` 的 `EPi` 分支在光标落在 binder 名上时把该 binder 当
  局部绑定返回，类型取 domain 的语法类型（`renderType dom`）；binder 名位置靠文本推导（Pi 的
  span 覆盖整个表达式，不落在名字上，故从 domain 起点向左回扫跳过空格 / `:` 再比对名字，
  `piNamePos` / `piNameStart`）。匿名箭头（`A -> B`，名字是 `_`）回落到 domain/codomain 遍历。
  **可达性**：Pi 类型住在**签名 / 类型注解**里，而 `walkExpr` 只 walk 值 / 表达式位置——所以顶层
  签名由 `findDeclBind` 额外把 `DSig` 的完整签名类型（`declSigType`，区别于丢 binder 名的
  `arrowDomains`）经 `sigPiBind` 喂给 `walkExpr`，光标在签名 binder 上即命中（含带 `where` 的
  签名）。**未覆盖**：`let` / `where` 局部绑定的类型注解里的 Pi binder（走 `walkBinds` /
  `walkBindValue`，其 `arrowDomains` 不递归进 Pi binder 名），这类 hover 仍为 null。
- **`references` 识别局部名**：光标落在局部绑定上时，返回该 binder 在当前文档作用域内的
  全部出现位置（定义 + 使用，遮蔽同源，复用 rename 的 `bindingRenameOccurrences`），而不是按
  名字全局匹配（那会把同名顶层符号 / 其它作用域的同名局部混进来）；局部未命中才回落 Index refs。

## 宏调用（`name!`）

内置宏调用在语法层是 `CstMacroKind` 节点（载荷 `SemMacro name arity`），AST 里是保留名标记。
LSP 直接复用这两份事实，不另建调用表或展开模板：

- **定位**：`Vunac.Frontend.MacroMap.macroCallsOf` 给出调用点（名字 / arity / span）。
  光标必须落在名字本身（不含 `!` 与实参）才算命中；调用表按源码起点排序。
- **展开 hover**：`Loader.Expand.expandCallExpr` 用调用点 span 展开目标调用（实参先递归展开，
  同一文件里其它调用的错误不影响本次 hover），结果由 Fmt 渲染成展开文本；`range` 落在名字
  token 上。展开节点共享调用点 span 的合成身份（`Ast.synthNodeRef`），所以「调用点 →
  展开节点」仍由 `macroCallSynthId` 对齐，不需要第二套 source map。
- **definition**：内置宏由编译器展开，没有源码定义点，`textDocument/definition` 返回 `null`；
  不会退化成同名顶层符号（宏名是全局内置名，不参与模块作用域）。普通标识符、未知宏与
  `name!` 的实参同样不误报。
- **门控**：只有光标所在行含 `!` 才做宏查询，普通行仍走 parse 级 Bindings / Index 路径。
- **边界**：用户自定义宏没有 per-模板节点映射，fmt / lint / index 仍按调用形式处理。展开文本
  里的隐藏原语保留 loader 的内部 `!` 前缀（如 `!@vuna@log@on`）。宏的调用表与 source map 语义见
  [language.md](../language/language.md)「内置宏」。

## 符号解析与可见性

`hover` / `definition` / `references` / `rename` 的顶层符号解析与编译器的
`Loader.Resolve.resolveGlobal` 同序（实现集中在 `Vuna.Lsp.Scope`）：

1. **当前模块顶层**（值 / 构造子 / 类型）——跳本文件；
2. **内建原语**（`Vunac.Base.Intrinsics` 的用户可见值 + primitive 类型名）——primitive：
   `definition` 不跳转，`hover` 显示内建签名（`strAt : String -> Int -> Int` / `Int : Type`），
   `prepareRename` / `rename` 拒绝；
3. **open import 的导出表**——`modulesExportingValueIn`（值 / 构造子）→ `modulesExportingTypeIn`；
   条目 target 指向**定义模块**的 canonical 名，所以 `export module` / `export B.x` 的重导出
   跳到真正定义处；
4. 都未命中 ⇒ `definition` 回同文件缓冲兜底，`hover` 回 `null`。

候选不是「全 workspace 同名符号的第一个」：模块私有的名字与未 `import` 的模块不参与。
限定名（`Base.Data.Maybe.Nothing` / `Maybe.Nothing` / `Base.Data.Maybe.Maybe.Ctor`）按最长
可解析模块前缀（import alias → 模块表）定位。

作用域按当前文件的 import 闭包构造：模块图缓存在 `LspState.stateFixityEnv`（按包目录复用），
有效 import = 显式 import + `export module` 合成项 + 自动导入的 `Core` / `Base`
（`Vuna.Toolkit.FixityCache.effectiveImportsOf`）。包上下文加载失败时退化为「当前模块 + 原语」，跨模块
解析暂时为空——不会回落到无关的同名符号。`completion` 与 `workspace/symbol` 仍是全索引
（那是候选面，不是解析）。

## 诊断的来源与边界

- **走与 CLI 相同的包上下文**（`Pkg.contextForFile`；路径位于 `<pkg>/tests/` 下时自动切到
  测试上下文，包含 test 模块根与 `[test-dependencies]`）：包入口路径
  （`<pkg>/app/Main.vuna`）按入口语义加载（即使写了 `module Main where`；入口本身是模块
  `Main`），其它有 `module` 头的文件用 `Loader.loadModuleSource`（模块按库模块加载），
  无头文件用 `loadProjectSource`；
  随后 `Dt.dtCheckSourceIncremental`（会话/接口可用时）或 `Dt.dtCheckSourceChecked`
  做精化与 codegen 检查。**含 `import` 的文件同样做类型检查**。
- **push / pull 按客户端能力二选一**：`initialize` 里客户端声明
  `capabilities.textDocument.diagnostic` 时服务器只响应 `textDocument/diagnostic`，
  didOpen/didChange/didClose 不发 `publishDiagnostics`；未声明的客户端（含
  `capabilities: {}` 的冒烟脚本）继续走 push。`serverCapabilities` 始终声明
  `diagnosticProvider`（客户端据此决定用哪条通道）。回归测试：
  `packages/tools/cli/tests/cases/64_lsp_pull/case.toml`（pull 客户端 0 条 push）与
  `packages/tools/cli/tests/cases/44l1_lsp_inc/case.toml`（push 客户端）。
- 错误串 `<file>:<line>:<col>: message` 转成 LSP 的 0-based range；依赖模块的错误按
  `spanFile` 过滤（只发当前文件），无位置的错误归当前文件。
- lint findings 合并进同一 `publishDiagnostics`：severity 按 `vuna.toml [lint]` 的有效规则
  （error→1 / warn→2）、range 使用 finding 的起止位置（UTF-16 换算）、`code` 为 `LN_*`
  规则码、`source: "vuna"`；源码 `vuna-lint:` 抑制与 CLI 同一条 `lintSourceWithConfig` 路径。
  `codeAction` quick fix 内嵌的 `diagnostics` 复用**同一条**
  `Diag`→JSON 转换（`Vuna.Lsp.Diagnostics.findingDiagJson`），所以字段集合与已发布诊断
  一致（range / severity / source / code / message），客户端按 `code` 直接关联。
- 已知边界（模块头注释同步记录）：`didChange` 全量重新精化（大文件可能滞后，编辑器端应
  去抖）；依赖的未保存改动读盘；Index 每进程一次、不随编辑刷新；首次索引查找可能触发
  索引节点全量重建（仓库级秒级，期间请求排队）；多根 workspace 取首个文档；一次只发首个编译
  错误；`codeAction` 每次重算 fixity + lint（诊断 suggestion 按内容缓存），并产出 quickfix /
  `refactor.rewrite` case split / `vuna.fixAllLint` command；`rename` 的跨文件范围基于 Index（磁盘内容），
  未保存的其它模块改动不反映，且不跟进类型名在其它模块签名里的使用。
- semantic tokens / documentHighlight 边界：声明表按**名字**匹配，不做作用域区分（同名遮蔽、
  跨模块同名符号按名字归类；局部 binder 的精确作用域只在 documentHighlight 的
  `bindingRenameOccurrences` 路径上）；宏 `name!` 只覆盖紧邻 `!` 的调用形态；词法失败时
  返回空数组，编辑器继续用 TextMate 语法。语义 token 是**叠加**层：legend 改动必须同步
  `vscode/package.json` 的 `semanticTokenScopes`，否则非默认主题会退化成默认色。
- case split 边界：只在请求 range 的行文本里有洞 token 时才取洞目标（目标按 (uri, 文本内容)
  缓存，hover 与 codeAction 共用；同行有洞就会触发，列位置再由 goal span 精确判定）；构造子 /
  record 字段来自精化器的洞上下文（索引族按目标上下文的约束过滤可达构造子）；依赖模块的导出面
  每次读盘（未保存改动不反映）。洞在类型位置（签名 / 注解 / Pi / 字段类型）时不给动作；
  `axiom` / 函数类型 / Pi binder 没有可枚举的构造子，同样不给动作（安全降级，不报错）。**没有可展开的类型别名**：类型文本是精化器 show 的规范全名
  （`Dep.Point` / `B.Local`），`infix ... = x` 只是值层运算符别名（不产生类型声明），
  `axiom` 是不透明类型（无右侧）；`import ... as` 的模块别名也不会出现在类型文本里。
  构造子名 / record 类型名按作用域选短名 / `Mod.` 限定名，两者都不成立（类型只经函数签名
  间接可见）也不给动作；隐式构造子参数（`{a: Type} ->`）不写进模式；record 分支字段全写
  `_`；洞在**类型位置**时生成的 `case` 不是合法表达式（goal API 不区分表达式/类型位置，
  action 只是建议）。`fix all` 的 command 形式依赖客户端支持 `workspace/applyEdit`
  （不支持的客户端不会应用修正）。
- 模块 hover / 符号 hover 的 docstring 以**打开中的缓冲**为准，未打开的目标才读盘；判定仍然
  是每次请求重算（无进程内缓存）。Index 本身不随 didChange 刷新，所以「打开文件之外」的符号
  文档仍是磁盘版本；
  局部绑定的推断类型来自精化器记录（λ / `as` / record pun / 模式子 binder；语法类型为空时才查询并缓存，
  精化失败退回名字 / 值显示）；Pi binder 的类型仍取 domain 语法类型，构造子 / record / 元组 / 列表模式
  优先按声明或被匹配类型分解；
  洞查询用容错入口，跳过用量/终止性校验（只影响 hover，不影响 `check`）；同名 `?name`
  不共享求解。
- URI：`file://` + `%XX` 解码；非 file / 不存在的路径用 cwd 包上下文，不崩溃。

## 请求延迟与缓存

主循环严格串行（一次一帧），所以**任何单请求的长耗时都会被后面的请求排队放大**。目标是
把编辑器高频请求（hover / codeAction / documentSymbol 的重复触发）压到毫秒级：

- **hover 的洞门控按光标行**：只有光标所在行出现 `_` / `?name` 才取洞目标；文件别处有洞
  不触发精化。没有洞的行走 Bindings / Index（毫秒级）。
- **洞目标三级来源**（`Lsp.Diagnostics.goalsForDoc`）：
  1. 增量装配（依赖包接口 + 本包干净模块预置，`Dt.dtGoalsSourceIncremental`）——语义最完整，
     需要本机 iface 对象可用；
  2. 只精化当前 buffer（与容错查询同源）：分钟级 store 失效时仍可用，导入类型的签名
     解不开时不产出目标（hover 退化到符号查询）；
  3. 整包从源码加载（`dtGoalsSourceTolerant`）只在 **codeAction case split** 需要完整洞上下文
     时才用作最后回退。
- **内容缓存**（`LspState.DocCache`，key = uri + 文本内容哈希，上限 8）：洞目标、诊断
  suggestion 与局部 binder 推断类型各缓存一份；同一 buffer 的重复 hover / codeAction 是
  毫秒级，文本一变即失效。局部 binder 的首次 hover 才跑容错精化（会话可用时走增量装配，否则整模块
  加载），其它 hover 仍是 parse 级。
  pull 诊断另有帧缓存（`stateDiagCache`，上限 32），重复 `textDocument/diagnostic` 直接重放。
- **会话（`DiagCache`）**：诊断 / codeAction 会建立（或复用）工具会话；hover **不**主动建会话
  （建会话要算依赖接口闭包，冷 store 上秒级），已有会话时直接复用。
- **本包干净模块**（增量的预置集合）：`[export]` 为空的入口包也会写模块接口（模块面 =
  入口闭包），所以产品包不需要 `[export]` 就能复用。判定分两步：逐模块自身判据（接口自证 /
  源新鲜 / 缓存程序可用 / 无缺失依赖）→ 依赖链**定点**（本包模块的依赖必须命中依赖表或已收
  干净模块；枚举顺序不保证拓扑序，单遍会连锁误判）。缺一个模块的接口只跳过它自己，不让整组
  作废。每个请求还会对本包干净模块做 stat/内容校验，外部改同包模块后同一进程下次请求即失效。
- **会话要求 iface 与当前编译器 tag 匹配**：换了编译器二进制后旧 iface 失配，`vuna check <pkg>`
  / `vuna pack` 用同一个二进制跑一次即可恢复；失配时观测里能看到
  `vuna.tool.iface.miss.<模块>` 与 `vuna.lsp.session.unavailable`。
- **取消**：`$/cancelRequest` 记 id（上限 64），派发前发现已取消就直接回 `-32800`
  （RequestCancelled），不执行。阻塞式读 stdin 下无法打断**已开始**的精化。
- **归因**：`VUNA_OBS=1` 时每个请求一个 `lsp.<method>` 跨度，洞目标路径有
  `vuna.lsp.goals.{incremental,local,full}` 标记与 `vuna.lsp.goals.{setup,elab}` 子跨度。
  `bench/lsp-probe.py` 是可重复探针（hover 非洞行 / 洞上 / 重复、codeAction、documentSymbol、
  pull 诊断），跑法与读数口径见 [performance.md](performance.md)。

## 编辑器冒烟

LSP 冒烟分两层，都通过测试账本跑，不再有自包含脚本：

- **表驱动 case**：`packages/tools/lsp/tests/cases/<NN>_<name>/case.toml`，执行器 `Exec.Lsp`，把帧从 stdin
  喂给 `vuna lsp` 并断言 stdout 上的 JSON 转录（id 形如 `corpus/lsp/<NN>_<name>`，见各 `case.toml`
  的 `id`）。只能喂合法帧、只看 stdout，覆盖常规请求面。
- **模块 case 的传输测试**：`packages/tools/lsp/tests/Transport.vuna`（id 形如
  `lsp/Transport.vuna::<name>`），需要看 stderr、喂原始/畸形字节或直接驱动交互式会话时使用，
  子进程与帧读取分别走 `Test.Command` / `Test.Session`。

用测试账本跑这一族（`--only lsp/` 匹配所有 LSP case，`--jobs auto` 用全部可用核）：

```console
nix run .#vuna -- test packages/tools/lsp --only lsp/ --jobs auto
```

等价的全量入口是 `vuna test --all --only lsp/`。构建细节（固定二进制等）见
[testing.md](testing.md)；逐项断言以各 `case.toml` 的 `[observe]` 与 `Transport.vuna` 为准。

合起来的断言面覆盖：stdout 只含协议帧、每帧 `Content-Length` 与正文长度一致、诊断范围 0-based、
shutdown/exit 退出码、**交互式帧读取**（body 后无换行时 `initialize` 也必须立刻响应）、传输层
边界（坏 JSON 帧 / 无 `Content-Length` / 超大帧声明 / 半帧 EOF）。功能面覆盖：符号 hover 的
`range` 落点与 docstring、模块名 hover/definition（import 名字、导出项 `module B`、模块头，
同一模块在引用处与自身文件里取同一版本文档）、局部绑定 hover/definition 与遮蔽、未解 `_` 洞与
命名洞 `?goal` 的目标+上下文+range、`documentSymbol` 的 `detail`、`completion` 的
`documentation`（缓冲优先）与 `detail`、lint 诊断与 `UN_UnusedImport` 新鲜度、URI `%XX`、
formatting、definition、references、workspace symbol；`codeAction` 的 quick fix（`kind` /
`title` / `newText` / 0-based range / fix all 的 Command 形式 / `context.only` 过滤）与 **case split**
（构造子顺序、`Box _` 参数通配、隐式构造子参数不进模式、分支缩进、base 类型经自动导入解析、
多参数 data 的左结合类型文本、record 单分支、函数类型 binder 与无洞行不给动作、限定 import、
索引族只给可达构造子、裸导出类型不给动作、类型位置的洞不给动作）；rename / prepareRename（顶层
函数改名、遮蔽下的局部变量、记录字段、关键字/内建拒绝）；内置宏（`log!` / `mark!` 名字上的
展开 hover、range 落在名字 token、definition 为空）；semanticTokens/full 的 5 元组与类型覆盖
（构造子 / 函数 / 字段 / 关键字 / 宏 / 洞 modifier）、`documentHighlight` 的局部 binder 两处与
关键字回空、`foldingRange` 的 `let` 块与顶层函数体范围。legend 与 `vscode/package.json` 的
`contributes.semanticTokenScopes` 按名字对应，改 legend 顺序必须两边同步
（`packages/tools/cli/tests/cases/83_vscode_grammar/case.toml` 锁关键字表同源，`cases/26g_semantic_tokens` 锁 legend 的形状与覆盖）。

## 相关阅读

- 命令树、`vuna lsp` 的注册与退出码：[cli.md](cli.md)
- 索引 v3、docstring 语法与 `vuna-dev api`：[doc.md](doc.md)
- lint 规则与 quick fix 的判据：[lint.md](lint.md)
- 观测事件名与归因开关：[observability.md](observability.md)
- 编辑器扩展：`vscode/`（高亮 + LSP 客户端）
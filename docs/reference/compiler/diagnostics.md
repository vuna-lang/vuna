# 诊断系统

本页覆盖诊断的数据模型、结果通道、位置契约、错误码域、渲染视图、LSP 映射、`[diagnostics]`
配置、退出码与门禁。工具链命令语义（`vuna-dev errors explain`、`--error-format` 的 CLI 行为）
在 [../tooling/index.md](../tooling/index.md)；实现模块位置见 [pipeline.md](pipeline.md)。

## 设计目标

1. 诊断从产生到消费都是**结构化值**（`Diagnostic`），字符串只在最终渲染器出现。
2. 位置只放在 `Label` 里（起止 span）；禁止在错误路径拼 `file:line:col`。
3. 每条用户可见诊断有**稳定错误码**、严重度、阶段、分类、机器可读字段。
4. 一个结果通道：`Vunac.Base.Diagnostic` 的 `Check a = OkC a | ErrC Diagnostic`。
5. 三个消费视图（CLI short / human、JSON、LSP）同源；下游不反解析文本。

## 数据模型

实现：`packages/shared/compiler-base/lib/Vunac/Base/Diagnostic.vuna`（模型 + 结果通道）、
`packages/shared/compiler-base/lib/Vunac/Base/Loc.vuna`（`Pos` / `Span` / 路径工具）。

```text
Severity = SevError | SevWarning | SevNote | SevHelp
Phase    = Lex Parse Resolve Load Elab Unify Coverage Termination Usage
         | Codegen Package Driver Tool Internal
Category = Syntax Names Types Universes Coverage Termination Quantity Effects
         | Records Classes Codegen Package Tool Internal

Label      = { span : Maybe Span, text, style : Primary|Secondary|Context, provenance : Maybe Span }
DiagEdit   = { span, newText }
Suggestion = { title, applicability, edits }
Candidate  = { text, span, reason }
CallInfo   = { callee, arg, relation, span }
TraceFrame = { phase, text, span, children }
IceInfo    = { phase, function, invariant, fingerprint, hint }
NoSourceReason = Synthetic | ToolUsage | PackageGraph | Internal
Stability  = Stable | Volatile
Diagnostic = { id, severity, phase, category, code, message, labels, fields, trace,
               notes, suggestions, origin(Direct|Cascade), children, internal, ice,
               absent(Maybe NoSourceReason), stability }
```

- **位置**：行 / 列 1-based；列 = **UTF-8 字节**（与 lexer 的 `advanceChar` 一致）。
  LSP 适配器用 buffer 文本把字节列换算成 0-based UTF-16 code units。
- **无位置**必须显式：没有主 span 的诊断必须带 `absent` 理由（`Synthetic` 档，
  门禁要求逐码 allowlist）；一旦附加主 span，`withLabel` 自动清空 `absent`。
  `stability=Volatile` 的诊断（无源码位置 / 工具 / 包图）不允许作为输入摘要的纯函数落盘。
- **文本兼容层**：`diagText` 渲染 `file:line:col: [CODE] 消息`（short 视图），仍被部分工具
  用作字符串出口；新代码不得使用它构造 / 解析诊断。

## 结果通道

- `Vunac.Base.Check` 重导出 `Source` + `Diag`；`Err` 载荷是 `Diagnostic`。
- `Check.bind` / `step` / `traverse` 固定作用于 `Check`；`OkC` / `ErrC` 构造子避免与 `Base`
  门面重导出的 `Base.Data.Result` 冲突。
- `Base.Data.Result`（字符串错误）只留给 `packages/shared/base/` 标准库内部；compiler 与根工具链
  统一 `Check`。
- 构造函数：`err : String -> Check a`（工具错误，`TOOL_Error`，阶段 = Tool，无源码 span）；
  `rawAt` / `rawNoLoc`（未分类的源码裸消息，新代码不要使用）；`icFuel` / `icInternal`
  （编译器内部错误，阶段 = Internal，`diagInternal = True`）。
- 源码与清单诊断全部走域码（`TC_` / `CG_` / `RN_` / `PKG_` / `LD_` / `IC_`）；`err` 只剩
  工具 / 构建路径（`CompilerCli` / `Compile` / `Dt`，exit 2、无源码 span，码为 `TOOL_Error`），
  `rawAt` 只剩 `Elab/Types.errAt` 的记录 / 派生兜底路径。

**前端位置**：Lexer 在字符游标处、Parser 在**产生点**用当前 token 的 span 构造 `LX_` / `PS_`
诊断（`lexErrAt` / `psErrAt`；路径由 `Loader.Load` 经 `withSpanFileIfEmpty` 注入）；
Resolver 在 `EVar` / 模式 / 限定名 / 类型表达式边界 `withFallbackSpan`，Loader 的导入点用
`Import.importSpan`。确实无源码位置的码登记在 `checks/data/diag-located.allow`（只减不增），
由 `checks/lib/diag-located.sh` 守住。

## 错误码域

| 域            | 含义                                                      | 真源                                                 |
| ------------- | --------------------------------------------------------- | ---------------------------------------------------- |
| `LX_`         | 词法                                                      | `Base/ErrorCatalog/LexParse.vuna`                    |
| `PS_`         | 语法                                                      | 同上                                                 |
| `RN_`         | 名字解析（import / export / 限定名 / 构造子）与内置宏展开 | `Base/ErrorCatalog/Resolve.vuna`                     |
| `PKG_`        | `vuna.toml` 清单 / 包图                                   | `Base/ErrorCatalog/Package.vuna`                     |
| `LD_`         | 模块 / 包加载                                             | `Base/ErrorCatalog/Load.vuna`                        |
| `TC_`         | 精化 / 覆盖性 / 终止性 / 用量                             | `Base/ErrorCatalog/Elab.vuna`                        |
| `CG_`         | 代码生成 / 驱动                                           | `Base/ErrorCatalog/Codegen.vuna`                     |
| `IC_`         | 编译器内部错误                                            | `Base/ErrorCatalog/Internal.vuna`                    |
| `TOOL_`       | 工具命令失败（CLI / 插件，无源码 span）                   | `Base/ErrorCatalog/Tool.vuna`                        |
| `UN_`         | 告警（未使用 / 冗余 / 遮蔽），severity = warning          | `Base/ErrorCatalog/Usage.vuna`                       |
| `LN_` / `FX_` | lint 规则 / 修复                                          | `packages/tools/lint/lib/Vuna/Lint/Diagnostics.vuna` |

约定：符号语义稳定；一个码一种语义。**没有「诊断码只增不删」的约定**：vuna 未发布、
无兼容义务，删改码允许（同步目录、`explain` 与夹具）。`vuna-dev errors explain CODE` 与
`vuna-dev errors gen` 都从这些枚举条目读取，不维护第二份列表。

每个域另有一个**闭合码枚举**（`TcCode` / `RnCode` / `PkgCode` / `LdCode` / `LexCode` /
`PsCode` / `CgCode` / `IcCode` / `ToolCode` / `WarnCode`），`deriving (Show, Enumerate)`：构造子名就是
码文本，`allValues` 就是码集；`xxxCode` 由错误构造子映射到码，模板 / 说明按码穷尽匹配，
`xxxAll` 由 `allValues` 推导。新增错误构造子时漏接码、模板或说明都会**编译失败**。

## 告警

- `UN_ShadowedBinder` 只比较**运行时** binder（`Rig ≠ 0`）。`Rig0` 的隐式类型 / 索引 binder
  由精化器在体前插成擦除 λ，源码里没有用户可见的外层 binder，因此 `f a = a`、
  `Applicative` 实例的 `\a => \b =>` 不误报；显式 `0 x` binder 与它们同等对待。
- `UN_UnusedDefinition` 的口径是「本包定义里既不在导出面、也没有任何引用」：导出面 =
  `[export].modules` 里各模块导出条目（入口包与库包同一条规则；单模块文件的包导出面未知，
  因此不跑这条告警）；实例字典（哈希符号，靠求解器可达、不按名字引用）整体豁免；记录字段
  的 selector 在字段被 `.` 投影（`TProj`，带记录名 + 字段号）时算已使用。编译器生成的内部
  binder（do 忽略 binder `_`、class 字典字段 `_f<n>`、record 选择器的未投影字段 `_s<n>`）
  与 `@vuna@` 保留命名空间的合成 binder 不参与 `UN_UnusedBinder` / `UN_ShadowedBinder`。
- `UN_UnusedImport` 的判据是「这个 import 对本次检查单元有可见贡献」，任一条成立即算使用：
  实际引用的 canonical target（含重载构造子候选、do 链的 bind 目标）、重导出（模块头
  `module X` / `export module`、带 `B.` 前缀的条目）、**fixity**（该模块声明的运算符在本模块
  源码里出现，或本模块自己声明了它）、以及**实例**（实例搜索发生在 Elab，loader 的名字扫描
  看不到「加载实例」）。删除建议只在 import 独占一行时给出 machine-applicable 编辑。
- binder 类诊断（`UN_UnusedBinder` / `UN_ShadowedBinder` / `TC_LinearUnused` /
  `TC_LinearOverused` / `TC_ErasedBinderUsed`）的位置是 **binder 名本身**：Core `Term` 的
  `TLam` 与 `CaseAlt` 的 `Binder` 带名字 span，定义参数 / λ 参数 / `let` binder / case 字段 /
  do-binder 都由精化时填入。改名建议的编辑 span 必须恰好覆盖名字；合成 binder（字典、η、
  derive、handle 降级）用 `spanEmpty`，诊断回落到定义级位置且不提供编辑。
- warning 的**通道**没有进程内全局收集器：Elab 期 `warnAt*`（`Elab/Usage.vuna`）把诊断追加进
  显式状态 `Ec.ecWarnings`，精化出口挂到 `DtProgram.dtProgWarnings`；loader 的 unused-import
  与入口路径的 `UN_UnusedDefinition` 直接返回诊断列表。驱动层按 loader → elab → unused-def
  的顺序拼成 `CheckedPackage.checkedWarnings`；`-W` / `--deny-warnings` / LSP 在输出前用
  `Base/Diagnostic/Dedupe.vuna` 的 `dedupeWarnings` 去重（按首次出现顺序）。
- warning 不写进 iface；check 结果缓存会带上 warning，但「干净模块复用」的运行可能不完整，
  `-W` / `--deny-warnings` 因此强制本包模块重新精化以避免漏报（见 [cache.md](cache.md)）。

## 渲染视图

实现：`packages/shared/compiler-base/lib/Vunac/Base/Diagnostic/Render.vuna`。

| 视图   | 入口                       | 形态                                                                                                       |
| ------ | -------------------------- | ---------------------------------------------------------------------------------------------------------- |
| short  | `renderShort` / `diagText` | `file:line:col: [CODE] 消息`；CLI 片段由 `renderShortSnippetEff` 从 label 结构化追加                       |
| human  | `renderHuman`              | 交互终端默认：首行 + 主 / 相关 label 片段（context 标签输出 `= in ...`）+ note / 建议 / 目录说明           |
| github | `renderGithub`             | GitHub Actions annotation：`::error file=…,line=…,col=…::[CODE] 消息`                                      |
| JSON   | `renderJsonList`           | `{version,tool,diagnostics[]}`，含 labels / fields / trace / notes / suggestions / origin / internal / ice |
| SARIF  | `renderSarif`              | SARIF 2.1.0 单 run：ruleId / level / message / locations / relatedLocations                                |

CLI 开关：`--error-format=short|human|json|sarif|github`、`--with-sources`（JSON 附源文件
内容摘要）、`--json`、`--message-format=...`、`--lang en|zh`（zh 时 human 消息本地化）、
`--continue-on-error`（elab 单遍逐定义恢复，仅**入口文件**与库包；签名 / data / class /
实例头错误仍是硬错误；级联默认折叠，`--show-cascade` 显示；`--fail-fast` 只显示首条；带
`module` 头的库模块单文件检查只报首错）；包级 check 会把格式、`--lang`、`--max-errors`
透传给成员包子进程，成员包错误带 `[包名]` 前缀。

**源身份**：`--json --with-sources` 在顶层追加 `"sources"`，每项含 `file` / `package`（最近
祖先 `vuna.toml` 的包名）/ `module`（`lib|app` 前缀 + `.vuna` 去掉后按 `/` → `.`）/ `relPath` /
`digest`。不带该 flag 时输出与既有 `.diag.json` 契约逐字节一致。`--error-format=json|sarif`
的工作区检查在父进程内逐包收集诊断，stdout 恰好输出一份文档。

`vuna check <file.vuna>` 支持两类文件：入口文件（包入口路径 `<pkg>/apps/Main.vuna`，或没有
`module` 头的文件；按入口语义，含 `--continue-on-error` 恢复；包入口允许 `module Apps.Main where`，
名字必须匹配）；带 `module` 头的库模块（按 `Pkg.contextForFile` 的包上下文单模块精化，
告警只报本文件）。

JSON 字段是机器契约：`code/severity/phase/category/message/labels[]/fields[]`；`fields`
当前包含 `expected` / `found`（类型不匹配 / 解析期望）、`name` / `candidates`（覆盖性缺失
构造子）、`effect`（未处理效应）、`note`（洞目标 / 元变量归属）、`call` / `quantity` /
`module` / `span`。

## 配置（`vuna.toml [diagnostics]`）

可选 section；命令行显式 flag 优先：

| key             | 值                                      | 语义                                                                                                                    |
| --------------- | --------------------------------------- | ----------------------------------------------------------------------------------------------------------------------- |
| `format`        | `short`/`human`/`json`/`sarif`/`github` | 默认渲染格式（等价 `--error-format`）；未显式指定时按消费端选：TTY → `human`，管道 / CI → `short`（`lang=zh` 时 human） |
| `warnings`      | bool                                    | 是否默认显示 `UN_` 告警（等价 `-W`；`--deny-warnings` 仍提升退出码）                                                    |
| `max-errors`    | 正整数                                  | 一次检查最多显示 / 序列化多少条诊断（缺省 20；0 = 不限）                                                                |
| `lang`          | `en`/`zh`                               | human 视图语言；`zh` 追加目录中文说明并默认切 human（命令行 `--lang` 优先）                                             |
| `deny-warnings` | bool                                    | 等价 `--deny-warnings`：warning 提升为失败（同时显示 warning）                                                          |
| 缓存            | —                                       | 整个 `[diagnostics]` section 是**纯显示配置**，不进 check / build 的语义身份                                            |

非法值是该清单的结构诊断（`PKG_InvalidDiagFormat` / `PKG_InvalidDiagMaxErrors`）；未知 key 报
`PKG_UnknownKey`。

## `[check.rules]` 与 `vuna-check:` 抑制

只作用于默认 warning 的 `UN_` 码；错误码不可关闭 / 降级。配置从文件所在目录向上收集
manifest，外层先应用、内层覆盖：

```toml
[check.rules]
UN_CatchAllHidesCtor = "off"    # off | warn | error；缺省 = warn
```

- `off`：丢弃诊断，`--fix` 也不应用它的 suggestion；`warn`：默认；`error`：直接按 error
  计入失败（不需要 `--deny-warnings`）。
- 未知码 / 非 warning 码 / 非法级别是 `vuna.toml` 配置错误（exit 2）。
- `[check.rules]` 只影响诊断去留 / severity，不进 check / build 缓存身份；有配置时仍会强制
  本包重新精化以拿到 warning（与 `-W` 同一口径）。

源码抑制与 `vuna-lint:` 同语法，前缀改为 `vuna-check:`：

```vuna
-- vuna-check: disable-next-line UN_CatchAllHidesCtor
-- vuna-check: disable UN_CatchAllHidesCtor
-- vuna-check: enable UN_CatchAllHidesCtor
-- vuna-check: disable-line UN_CatchAllHidesCtor
-- vuna-check: ignore-file
```

只接受 `UN_` code；未知 code / 指令是配置错误。抑制在 `--fix` 之前生效，因此被抑制的
warning 不会被自动修。

## LSP 映射

实现：`packages/tools/lsp/lib/Vuna/Lsp/Diagnostics.vuna`。

- 直接消费 `Diagnostic`：不从文本扫位置；依赖文件诊断按 span 文件过滤。
- range 用完整 span（起止），UTF-16 换算；无位置诊断落到 0:0。
- 所有错误都发布（编译器 + lint 合并）；lint `Finding` 转成同一 `Diagnostic`。
- `relatedInformation` 来自 secondary / context 标签；`data` 来自 `diagFields`；`code` 直接给
  客户端；消息追加 notes / suggestions。
- lint quick fix 的内嵌诊断与发布诊断字段集合一致；诊断自带 `suggestions` 也生成 quick fix
  CodeAction（应用其 `DiagEdit`）。
- **pull**：`textDocument/diagnostic` 回 `{kind:"full", items:[...]}`，initialize 声明
  `diagnosticProvider`。**push / pull 二选一**：客户端声明
  `capabilities.textDocument.diagnostic` 时只走 pull，否则走 push（同时用会让同一诊断在
  Problems 面板重复两份）。

## 退出码

| 码  | 含义                                                                                               |
| --- | -------------------------------------------------------------------------------------------------- |
| 0   | 成功                                                                                               |
| 1   | 源码诊断错误                                                                                       |
| 2   | 用法 / 工具错误（未知命令 / flag、缺值、参数个数不对）                                             |
| 70  | 内部编译器错误（ICE）：`diagInternal = True` 的诊断；输出仍带 `internal compiler error` / ICE 载荷 |

## 测试与门禁

- LSP 冒烟 `packages/tools/lsp/tests/cases/*/case.toml`（`Exec.Lsp`）与
  `packages/tools/lsp/tests/Transport.vuna`：结构化诊断（0-based range、UTF-16、全部诊断、
  quick fix、relatedInformation）与传输层行为。
  `nix run .#vuna -- test packages/tools/lsp --only lsp/ --jobs auto` 跑这一族。
- `checks/lib/diag-raw.sh`：compiler 内源码 / 清单诊断不得走裸 `err`，
  `showSpanLoc` 只能出现在渲染器 / 目标消息组装处。
- 负例夹具双轨：结构化 `.diag.json` 期望（`--json` 聚合文档，`--bless-diag` 生成）与 `.err`
  首行片段断言并存；`--bless-diag` 在 runner 内写盘。
- `checks/lib/diag-located.sh`：结构化诊断必须有主 span，或带显式 `absent` 理由并逐码登记在
  `checks/data/diag-located.allow`（只减不增）。
- `checks/lib/diag-coverage.sh`：目录码 vs 结构化夹具覆盖门禁（allowlist 记录缺口、脚本内的
  下限常量防回退；不可达码在 `checks/data/diag-unreachable.txt` 登记原因）。
- `checks/lib/diag-style.sh`：文案规范（句号 / 大小写 / 空白 / 占位符），专有名词例外逐码
  allowlist。
- `vuna check .`、全量 suite、`nix build .#src-vunac` 必须通过。

## 边界

- 列单位是 UTF-8 字节（不是码点）；渲染宽字符按字节 / 显示字符混合处理，LSP 边界换算 UTF-16。
- `packages/shared/base/` 标准库仍用 `Base.Data.Result`（字符串错误）；不要把 `Check` 扩散进 base。
- 消息模板为英文（机器格式稳定）；`--lang zh` / `[diagnostics].lang` 的 human 视图用目录中文
  说明替代消息，并附 `= message: <英文原文>`；机器 JSON 保留英文 `message` 并附
  `localizedMessage`。
- `rawAt` / `rawNoLoc` 仍是未分类的源码裸消息出口（只剩 `Elab/Types.errAt` 的兜底路径）；
  `fields` 的构造器按语义族填充，不覆盖全部诊断族。

## 相关阅读

- 编译链分层与实现模块：[pipeline.md](pipeline.md)
- 工具链命令、退出码消费与 `explain`：[../tooling/index.md](../tooling/index.md)
- JSON / LSP 的传输层：[../tooling/lsp.md](../tooling/lsp.md)
- 诊断相关门禁清单：[../tooling/verify.md](../tooling/verify.md)

# 工具链：goal、LSP、doc、fmt 与错误码

本文覆盖 DT 路径的**工具链**：洞目标显示、LSP server、`vuna doc`、`vuna fmt`，以及
`vuna run` / REPL 的命令语义、诊断错误码与 CLI 退出码；开发循环见 §0，仓库协作脚本
（`pr.sh` / `merge-queue.sh`）见 §9。命令面（命令树、
flag 词汇、帮助与建议、退出码总表、`vuna-dev` 边界）见 [cli.md](cli.md)。
语言语义见 [language.md](language.md) / [type-system.md](type-system.md)，实现边界见
[core.md](core.md)，模块与 TCB 边界见 [architecture.md](../architecture.md)。

## 0. 树内开发循环（改工具链 / 插件时）

改 `packages/{cli,toolchain,dev,target-native,target-wasm}` 有两条循环：Nix 侧每个插件一个
派生，库包各自一个派生并接成 store 链；插件按 manifest 的直接依赖取库 store
（`nix build .#vuna` 只重建改动的插件与安装拷贝）；树内
`nix/tools/dev-loop.sh` 则不经 Nix，直接用宿主对象库。后者用当前工作树源码构建出的 stage 1
编译器增量构建指定包，再组装
`VUNA_BASE` / `VUNA_EXEC_PATH`（以及 `VUNA_WASM_RUNNER`）把命令交给
`packages/cli/.output/bin/vuna`：

```console
$ nix/tools/dev-loop.sh -p toolchain -- fmt --check packages/toolchain
$ nix/tools/dev-loop.sh -p wasm -- compile bench/programs/t1/arith/arith.vuna /tmp/out --target wasm
$ nix/tools/dev-loop.sh -p compiler -- version      # 构建工作树编译器（不切换默认编译器）
$ nix/tools/dev-loop.sh --all -- version
$ eval "$(nix/tools/dev-loop.sh --print-env)"       # 进子 shell 手工反复跑
```

- `-p/--pkg` 可重复；短名 `cli` / `toolchain` / `dev` / `web` / `native` / `wasm` / `compiler`。
- 包状态与包对象都在包/项目内（`<pkg>/.vuna`、`<项目根>/.vuna/packages`；`VUNA_PKG_STATE` 覆盖包状态）。依赖包按接口复用；`--no-build` 只组装环境。
- 构建和执行固定用同一个 stage 1 编译器（路径缓存在 `.local/dev-loop/compiler`）；要试刚
  编出的工作树编译器，用 `--compiler packages/compiler/.output/bin/vuna-compiler`。
- 换分支 / rebase 后旧编译器可能读不懂新源码：删 `.local/dev-loop/compiler` 重新取 stage 1。

读数（16 核开发机，热 store；改的是注释——接口未变，属于最乐观的一档；改签名或实现会向
冷值靠）：

| 场景 | 墙钟 |
| --- | --- |
| 无改动重建 | <1 s |
| 改 toolchain → 重建 toolchain | ~36 s |
| ↳ 下游 dev | ~5 s |
| 改 dev → 重建 dev | ~24 s |
| 改 wasm 后端 → 重建插件 | ~5 s |
| 改 compiler → 重建 compiler | ~20 s |
| 冷 store 首次构建 toolchain | 1–2 min（一次性） |

稳态数字的前提是对象库已经热过：空 store 上跑一次 `check .` 约 45 s。

Nix 侧（同一台机，`nix build .#vuna`，含安装拷贝；改的同样是注释）：

| 场景 | 墙钟 |
| --- | --- |
| 全冷（全部库包 + 插件 + 安装） | ~84 s |
| 改 wasm 后端 | ~3 s |
| 改 cli | ~4 s |
| 改 toolchain（含下游 dev） | ~46 s |
| 改 compiler（stage 1 + 预热 + 全部插件） | ~80 s |

旧的整包派生是 ~105 s，且任何改动都整包重建；现在改一个插件只重建它的派生。冷全量变快
来自两点：库包的接口由各自的派生算一次（含 `compiler` / `web-cli`），插件派生彼此独立、
可以并行构建。

## 1. `vuna-dev goal`：洞目标与上下文

DT 里 `_` 是匿名洞，`?name` 是命名洞（`?` 与标识符紧邻）。`vuna-dev goal` 列出文件里
每个洞的位置、目标类型与上下文：

```console
$ vuna-dev goal packages/compiler/test/corpus/dt/15_goal.vuna
packages/compiler/test/corpus/dt/15_goal.vuna:7:11: goal Type

$ vuna-dev goal Holes.vuna        # 未解洞同样列出（容错查询）
Holes.vuna:6:6: goal Int
  m : Int
  n : Int

$ vuna-dev goal Named.vuna        # 命名洞带名字
Named.vuna:6:6: goal ?goal : Int
  m : Int
  n : Int
```

- 位置是 `文件:行:列`，与所有其他诊断一致（**1-based**）。
- 目标类型是精化后 zonk（代入已解元变量）再打印的。
- 上下文是洞建立时精化上下文快照里的**全部可见绑定**（名字 : 类型，最内层在前）。
- 若文件里没有洞，输出 `<file>: no holes`。
- 所有记录的洞都会列出（已解 / 未解都算 goal）。**未解洞不让 `goal` 直接失败**：
  查询走容错入口 `goalsOfProgramTolerant`；`check` / `compile` / `build` 仍在严格收尾处报
  `TC_UnsolvedHole`（命名洞的诊断带洞名）。精化中途有硬错误（未绑定名 / 类型不匹配等）时
  仍返回错误。

实现入口：`Vuna.Compiler.Elab.Driver.goalsOfProgramTolerant`（返回 `List DtGoalInfo`，含
span、目标类型文本、上下文条目与洞名），CLI 侧在 `Vuna.Cli.goalArgs`。

## 2. LSP server（`vuna lsp`）

LSP 细节（帧格式、已实现方法、模块解析、诊断来源、编辑器冒烟）见
[lsp.md](lsp.md)。

## 2. `vuna doc`

`vuna doc` 生成**单文件交互 HTML**（docstring + 搜索框 + TOC）：

- 默认输出 `DIR/docs/api.html`（`DIR=.` 时 `docs/api.html`）；父目录逐级创建；
- workspace 根渲染所有成员包，单包目录只渲染该包；尊重每包的 `[export].modules`；
- `--check` 报告 `[export].modules` 内缺失 docstring 的顶层条目（exit 1，不写文件）；
- 生成每次都重新解析 + 渲染（不落对象库）：解析按包分块并行（父线程解析上下文，worker 只读文件），
  整仓 `doc --check` ~1.6–1.8 s、写 10 MB HTML ~4 s（12 核）；渲染是单遍拼接，不做平方级累加；
- docstring 语法、HTML 搜索框、类型检索与边界见 [api-docs.md](api-docs.md)。

```console
$ vuna doc <dir> [out.html]
$ vuna doc --check <dir>
$ vuna search --type "a -> a"
```

生成物只有 `docs/api.html`（gitignored）。

## 3. 错误码体系

> 诊断的数据模型、结构化通道、渲染视图、LSP 映射与能力现状见
> [diagnostics.md](diagnostics.md)；本节只保留 CLI 侧的码/退出码语义。

诊断输出带**错误码**：Elab/Codegen 为 `文件:行:列: [CODE] 消息`（Codegen 无位置则无
`行:列:`），lint 为 `路径:行:列: [CODE] 规则: 消息`。域前缀：

| 域 | 含义 | 真源 |
| --- | --- | --- |
| `TC_` | Elab 精化 / 终止性 / 覆盖性诊断 | `packages/compiler/lib/Vuna/Compiler/Base/ErrorCatalog/Elab.vuna` |
| `CG_` | Codegen / Driver / Dt 诊断 | `Base/ErrorCatalog/Codegen.vuna` |
| `LX_` | 词法诊断 | `Base/ErrorCatalog/LexParse.vuna` |
| `PS_` | 语法诊断 | 同上 |
| `RN_` | 名字解析（import/export/限定名/构造子/类型名） | `Base/ErrorCatalog/Resolve.vuna` |
| `PKG_` | `vuna.toml` 清单解析/校验、包图 | `Base/ErrorCatalog/Package.vuna` |
| `LD_` | Loader / 包 / 加载诊断 | `Base/ErrorCatalog/Load.vuna` |
| `IC_` | 编译器内部错误（不变量/燃料耗尽；internal compiler error，exit 2） | `Base/ErrorCatalog/Internal.vuna` |
| `UN_` | 告警（未使用/冗余/遮蔽；severity = warning） | `Base/ErrorCatalog/Usage.vuna` |
| `LN_` | lint 规则 | `packages/lint/lib/Vuna/Lint/Diagnostics.vuna` |
| `FX_` | 错误修复规则（从可修复 `LN_` 推导，`FX_` + 规则名去 `-`） | `packages/lint/lib/Vuna/Lint/Diagnostics.vuna` |

约定：符号**语义稳定**；同语义消息**共享**一个符号；**一个码只承载一种语义**。没有
「诊断码只增不删」约定：vuna 未发布、无兼容义务，允许删除/重命名码（同步目录
与夹具）。

内部不变量已收进 `IC_`（`icFuel`/`icInternal`）；**工具/构建/清单错误**仍用 `err`（phase = Tool，exit 2，不进目录）。**错误包装器**
（给下层错误加上下文，如 `in \`<def>\`: <inner>`、`json: <inner>`）、**工具链 CLI 错误**
（`no such symbol` / `file not found` / `json: ...` 等，不属编译器诊断）。

**真源是域枚举**：`Base.ErrorCatalog.Elab` / `Base.ErrorCatalog.Codegen` 的 `TcError` / `CgError` 是 `Nat` 索引
族（构造子 payload 是诊断的实际值），**arity 由类型索引在编译期锁定**；每个域另有闭合码枚举
（`TcCode` / `CgCode` …，`deriving (Show, Enumerate)`，构造子名就是码文本），模板与说明按码
穷尽匹配，`tcAll` / `cgAll` 由 `allValues` 推导。报错点统一用 `tcErr0/1/2`、`cgErr0/1`、
`lexErr0`、`psErr0/1` 抛出。

**完整清单**由 `vuna-dev errors gen [ROOT]` 遍历上述枚举表生成到
`ROOT/docs/.generated/errors.md` 与同源目录 JSON `ROOT/docs/.generated/errors.json`
（code/severity/phase/category/message/desc；默认 ROOT=`.`）。生成物 gitignored、
**勿手改**；重跑幂等。

### 退出码

CLI 统一使用 0 / 1 / 2 三档：

| 退出码 | 含义 | 典型来源 |
| --- | --- | --- |
| 0 | 成功 | 命令完成；`--check` 无差异；lint 无 finding；测试全过 |
| 1 | 源码 / 诊断错误 | `check` / `build` / `pack` / `compile` 的一切失败（解析、精化、覆盖性、终止性、codegen，以及入口路径不存在；**解析错误也是 1**）；`lint` 有 error finding 或 warning 超过 `max-warnings`；`fmt --check` 有需重排文件；`doc --check` 缺 docstring；`test` 有失败 |
| 2 | 用法 / 工具错误 | 未知命令或 flag、缺值、参数个数不对；工具命令的宿主操作 / 上下文错误（`lint` / `fmt` / `test` / `goal` / `doc` 的路径不存在、配置非法、非 workspace、包或依赖加载失败） |

`vuna check --explain` / `vuna pack --explain` 在文本输出前逐模块打印一行
`explain <包> <模块> hit|stale:<原因>`；当前原因取检查路径的判据（`no-iface` =
地址没读到接口，`reexport-dirty` = 重导出链上有脏模块）。依赖递归构建另打
`dep-build=<pkg>`。机器格式（json/sarif）下不打印，避免污染单文档通道。

约定之外：`vuna check` 的 warning（`UN_` 域）默认静默：`-W`/`--warnings` 打开显示，`--deny-warnings` 显示并把退出码提升为 1（源码检查本身仍成功）。`check` 默认只查 `--lib`；仓内门禁 `checks.vuna-typecheck` 与 pre-commit 跑 `vuna check --lib --app --deny-warnings .`，保持入口 + 库面的旧覆盖（测试面的编译由 suite / `vuna test` 负责）。warning 与 error 同级。`vuna check --fix` 应用 warning 的 machine-applicable suggestion，放行 `UN_UnusedImport`（删 import，独占一行时连行删除）、`UN_UnusedBinder`（binder 改名加 `_`）、`UN_RedundantCtorBranch` / `UN_RedundantLiteralBranch` / `UN_BranchAfterCatchAll`（删不可达分支）；每轮重新 check，最多 8 轮；有源码错误时不写盘。`UN_UnusedDefinition` 的删除建议不自动落盘（会改动公开面）。`vuna pack` / `vuna compile` 的入口能力告警（`UN_TargetEffectUnavailable`）走同一条显示与退出码策略；`--deny-warnings` 失败时按「编译失败不留产物」删除输出目录。warning 只报当前检查单元自己的文件（依赖包不重复刷屏）。**warning 可能不完整**：`-W` / `--deny-warnings`（以及 manifest `[diagnostics] warnings/deny-warnings`）会让**本包**模块全部重新精化（依赖包仍复用模块接口），代价是该次 check 从「接口命中 ~ms」回到「本包精化秒级」；普通 `vuna check` 不显示 warning（没有检查结果重放）。

约定之外：`vuna search` 无命中为 1（用法 / 查询解析 / 非 workspace 仍为 2）；`vuna run` 透传子进程退出
码；`vuna repl` 的启动目标既不存在也不是模块名时为 1、加载失败为 2。（ICE 的独立退出码为 70，见 [diagnostics.md](diagnostics.md) §7。）

产物运行期未捕获
异常由运行时报告器以 2 退出（见 [debugging.md](debugging.md) §2）。

### 代表性诊断

下表只列常用码；完整清单见生成物。

| code | 阶段 | 触发条件 |
| --- | --- | --- |
| `TC_HoleNoExpectedType` | 精化 | `_` 出现在推断位置 |
| `TC_UnsolvedHole` | 精化 | 洞最终未被求解（带目标） |
| `TC_UnsolvedMetavar` | 精化 | 非洞的元变量未解 |
| `TC_CannotSolveOccurs` | 精化 | 解里出现自身 |
| `TC_CannotSolveHigherOrder` | 精化 | 非 Miller pattern 的元变量应用 |
| `TC_NoInstanceFound` | 精化 | 接口字典找不到实例 |
| `TC_AmbiguousInstance` | 精化 | 多个实例头部都能统一；效应行上同一行里重复 `Named "a" Op` 也报这一条，候选文本显示条目实例名（默认名省略、显式名写 `Op@name`） |
| `TC_UnknownClass` | 精化 | instance 头 / 签名约束头能解析成名字但不是已声明接口 |
| `TC_InstanceHeadNotApp` | 精化 | instance 头形态不合法 |
| `TC_ConstraintNotDict` | 精化 | 约束项不是 class 应用或参数个数不符 |
| `TC_InstanceMissingMethod` | 精化 | 实例漏实现方法 |
| `TC_CannotProveTermination` | 终止性 | 递归调用没有结构下降（`fields.call` 附被测位置与关系原因） |
| `TC_NotExhaustive` | 覆盖性 | 漏写可达分支 |
| `TC_ImpossibleBranchIndex` | 覆盖性 | 写了索引不可达分支 |
| `TC_NotInductiveFamily` | 精化 | 对非归纳族做 case |
| `TC_UnknownConstructorInCase` | 精化 | 分支构造子不属于该族 |
| `TC_CtorDoesNotReturn` | 精化 | 构造子结果族不符 |
| `TC_MainArity` | 精化 | `main` 带参数（入口必须零参） |
| `CG_TypeLevelBindingRuntime` | codegen | 运行时用到被擦除绑定 |
| `CG_TypeUsedAtRuntime` | codegen | 运行时出现类型项 |
| `CG_AxiomAtRuntime` | codegen | 运行时使用 axiom |
| `CG_InterpCannotExecuteEffects` | codegen | 核心求值路径遇到 `main : Eff [] a`（纯求值的库内守卫） |

## 4. `vuna run` 与 REPL 调试命令

`vuna run [DIR] [--package NAME] [--no-build] [--release] [--target ocaml|wasm|native] [--out DIR]
[--cpus auto|0|N] [--mem-limit SIZE] [--timeout SECS] [-- ARGS...]`：
in-process 走与 `vuna pack` 同一条增量构建，然后执行 `<包目录>/.output/bin/<包名>`；`--out DIR`
时构建到 `DIR/` 并从该处执行（相对 DIR 按调用方 cwd 解析），`--no-build` 直接使用现有产物；
`--target wasm` 用仓库自带的 Node/V8 宿主执行 `<OUT>/main.wasm`（`wasm-host/run.mjs`，
preopen 根 = 包目录；宿主路径按 `VUNA_WASM_RUNNER` → `<vuna>/../share/vuna/wasm-host` →
仓库 `<exe>/../../wasm-host` → `<cwd>/wasm-host` 解析，Node 必须在 PATH 里），
`--target native` 与 ocaml 一样执行 `<OUT>/bin/<包名>`；
未知 target 与 `pack` 一样是用法的错（exit 2）。`--` 之后的参数原样透传，子进程退出码原样返回。目标包选择：`--package` → 可执行的 workspace 根包 → 唯一的可执行成员
（虚拟根没有根包，直接从成员里选）→ 否则列出候选并 exit 2；库包 / 缺产物 / 构建失败都给出可操作错误。实现入口
`Vuna.Toolchain.Run.runRun`。

资源限制 flag 只是**启动方式**，不进产物、不改生成的汇编：

- `--mem-limit SIZE`（`512K` / `512M` / `512G` / 字节数）与 `--cpus auto|0|N` 只对
  `--target native` 生效（其他目标报用法错），分别转成子进程的
  `VUNA_NATIVE_MEM_LIMIT` / `VUNA_NATIVE_CPUS`（语义见 [native-runtime.md](native-runtime.md) §1.1）；
- `--timeout SECS` 对**所有**目标额外包一层 coreutils `timeout -s TERM -k 5`（硬兜底），
  同时（native）设置 `VUNA_NATIVE_TIMEOUT_MS`，让产物自己报
  `vuna: runtime error: timeout exceeded` + exit 2。

REPL（`vuna repl [FILE|DIR|MODULE]`，实现入口 `Vuna.Repl.runRepl`；行编辑在
`Vuna.Repl.Edit` / 终端层在 `Vuna.Repl.Term`；server / 客户端在 `Vuna.Repl.Server` /
`Vuna.Repl.Client`。工具链模块都不进 seed 闭包）：

启动上下文按「最近的 vuna.toml」决定：包目录 → 包上下文；虚拟 workspace 根（只有
`[workspace]`）→ workspace 上下文（模块根 = 各成员的 `lib`，按各自 `[export]` 限制，
没有单一包身份）；没有 manifest → base-only。因此仓库根可以直接 `vuna repl`，`import`
解析到全部成员包。

| 命令 | 行为 |
| --- | --- |
| `:type EXPR` | 精化表达式或类型表达式并打印 zonk 后的类型（类型构造子打印 kind；不求值、不执行效果；类型文本按 token 着色） |
| `:typeinfo EXPR` | 主行只显示显式类型，隐式 binder 单独列出；工作区内附 docstring（别名 `:ti`） |
| `:info NAME` | 先查 REPL 缓冲（精化后的类型），再查 `Vuna.Toolkit.Index`：全名 / kind / 签名 / 文档 / 位置 |
| `:search [--type\|--name\|--doc] QUERY` | 复用 `vuna search` 的检索；含 `->` / `=>` 自动类型检索；最多 20 条 |
| `:load TARGET` | 见下方加载矩阵；成功才改变状态，失败保持缓冲 |
| `:reload` | 上次是文件则重读；是模块则重新校验导入；都没有给可操作提示 |
| `:browse [MODULE]` | 惰性构建 `Vuna.Toolkit.Index`（进程内，不落对象库）后打印模块接口；无参列出模块。会话内后续 `:browse`/`:info`/`:search` 直接用 `stateBrowseIndex` 的内存索引，不再逐条比较。索引覆盖 workspace 包与 `[dependencies]` 依赖闭包的 `lib/` 源码（按包目录去重；依赖包不扫 `app/`）；git / url 依赖须先 `vuna deps fetch` 物化，缺 `.complete` 时索引构建报 `PKG_NotMaterialized`，不静默跳过 |
| `:defs` | 缓冲区定义的名字 + zonk 后类型；`:load` 文件来源标 `(文件)` |
| `:imports` | 当前显式 import 行 + 隐式自动导入的 Prelude（标「隐式自动导入」；当前包 `implicit-prelude = false` 时没有这一项） |
| `:delete NAME` | 删除 REPL 内定义（含同名签名块）；文件来源报错，提示改文件后 `:reload` |
| `:set …` | `+t/-t`（求值后打印类型）、`+s/-s`（耗时）、`editing auto\|on\|off`、`color auto\|on\|off`、`prompt TEXT`（保留尾随空格）；无参列出 |
| `:history` / `:again N` | 编号列出历史 / 把第 N 条完整输入重新提交（命令与定义都可以） |
| `:! CMD` | `sh -c` 执行；非 0 打印退出码 |
| `:abandon` | 放弃当前待续输入 / `:{ ... :}` 块 |
| `:{` … `:}` | 多行块输入：原样收集、块内空行保留、提交前去掉公共缩进 |
| `:reset` / `:quit` / `:help` | `:reset` 清缓冲与加载目标（保留设置/历史）；`:quit` 同 Ctrl-D |

**名字作用域**：REPL 与普通源文件共用同一套 Loader 语义——Prelude **隐式自动导入**
（`:imports` 会标为隐式，显式 `import Prelude` 时不再重复；当前包 manifest 设
`implicit-prelude = false` 时不注入）；`:type` 直接走表达式精化，
而导入模块的类型名与本地 `data` 名一样可以作为项，所以 `:type Maybe` 打印 kind
（`Maybe : (a : Type) -> Type`）、`:type Maybe Int` 打印 `Type`；限定名需先 import
（`:load Base.Data.Maybe` 后 `:type Base.Data.Maybe.Maybe`）。裸运算符会按值形式自动补括号
（`:type +` ≡ `:type (+)`）；`>>` 是 do 派生语法、不是值，`:type >>` / `:type (>>)`
会给出提示。

**输入单元**：一次提交是一条完整表达式或一条定义。括号 / 字符串 / 块注释未闭合，或行尾
停在 `=` / `->` / `where` / `do` / `then` / `else` / `of` / `in` / `case` / `let` / `|`
/ `,` / `<-` / `=>` 时自动进入续行（`... ` 提示）；`:{` … `:}` 走显式多行块。

**定义体验**：`x = 1 + 1` / `f y = x + y` 可直接输入，缺签名时 REPL 调
`Interp.inferDefTypes` 自动推断（编译器元变量 telescope + 定义边界泛化），写回后
`checkProgram` 复查，失败回滚并提示手写签名。带模式匹配（`f 0 = …`）、class 约束
（`x == x`）、高阶参数的定义需要显式签名（消息里给提示）；宇宙级定义同样不需要先写
签名，`u = Type 1` 自动推断为 `u : Type 2`。同名 `DFun` 再次输入即重定义
（文本替换语义：后续定义重新绑定到新定义，不是 shadowing）。

**效果表达式**：顶层类型是 `Eff r a` 的表达式编译成可执行文件运行（`compileToDir` + `build.sh`
+ 产物），效果输出直接到终端、按进程退出码判定，因此需要 PATH 里有 `ocamlopt`。入口源码在
私有临时目录构建（不落对象库、无跨 run 产物缓存）。Nil 行可以直接求值；
行里带标签时要先定义成带显式签名的值（`prog : Eff [ConsoleOp] Int`，再求值 `prog`），REPL
用源码里的签名合成入口。包上下文取最近 `vuna.toml` 的本地依赖闭包（不在包内时 base-only）。

内部的 `VUNA_EFFECT_TARGET=ocaml|native`（缺省 `ocaml`）只给 steps / 排障用，产品面没有
`--target`：`native` 走私有临时目录构建 + `cc` 链接（与 `ocaml` 各自独立、不共享产物），
未知值明确报错、不静默回落。

**加载矩阵**（`:load` 与 CLI 位置参数同一套解析）：

| 目标 | 行为 | 输出片段 |
| --- | --- | --- |
| `path/to/entry.vuna` | 整段源码替换 imports/defs | `已加载 …（N 个定义）` |
| `path/to/module.vuna`（含 `module` 头） | 拒绝，提示用模块名 | `是模块文件` |
| `Base.Data.Nat`（模块名） | 立即校验后追加 `import` | `已导入模块 Base.Data.Nat` |
| `path/to/pkg`（目录） | 切换包上下文并重置缓冲/索引（保留设置/历史） | `已切换包 …` |
| `vuna repl FILE` / `vuna repl DIR` / `vuna repl MODULE` | 启动即加载 / 切换上下文 / 导入；加载失败报错退出（exit 2） | 同上 |

**行编辑（tty）**：←/→ 码点移动、Home/End、Backspace/Delete、↑/↓ 历史（多行单元
原样回填，换行显示为 `↵`）、Ctrl-R 反向增量历史搜索（再按 Ctrl-R 找更早、Enter 接受、
Esc/Ctrl-C 取消）、Ctrl-A/E/K/U/W、Ctrl-L 清屏、Ctrl-P/N/B/F、Ctrl-C 取消当前输入、
Ctrl-D 空行退出。超宽行按水平窗口只显示尾部，宽度来自 `stty size`（取不到时按 80）；
**窗口 resize** 在空闲时轮询检测（`stty min 0 time 1` 每 0.1s 醒一次、每 20 tick（≈2s）
查一次宽度，变化后按新宽度重绘当前行；不忙等。2s 是权衡：每次查询要起 `sh` + `stty`
两个进程，2s 的 resize 反应延迟可接受且常驻开销低）。若进程在编辑中被硬杀（SIGKILL），
终端可能停在 raw，执行 `stty sane` 恢复。

**Tab 补全**：普通位置补命令名与当前缓冲绑定名；`:load` 的参数位补**模块名 + 文件路径**，
`:browse` / `import` 的参数位只补模块名。模块名来自包上下文模块根（自身 `lib` + 依赖
闭包，相对路径 `/`→`.`；不按 `[export]` 过滤，越权模块在 `:load` 时被 Loader 拒绝），
文件路径按 token 最后一个 `/` 拆目录/末段后列举（目录补尾随 `/`）。候选只在按下 Tab 时
枚举（读行不做目录访问）；唯一匹配直接补全、多个匹配补最长公共前缀，语义不变。

**括号粘贴**：tty 下开启 bracketed paste（`\e[?2004h`，退出时 `\e[?2004l`）。
`\e[200~` … `\e[201~` 之间的内容**原样**进编辑缓冲（Tab 不触发补全、换行不触发提交，
`\r` 规范化为 `\n`）；按 Enter 才把整段作为一个输入单元（或按续行规则并入 pending）
提交。不支持该模式的终端不会发送这两个序列，行为与不支持时相同；非 tty 路径不进入编辑器。

**历史持久化**：`--history PATH` > `$XDG_STATE_HOME/vuna/repl_history` >
`$HOME/.vuna_repl_history`。文件格式 v2：首行 `vuna-repl-history 2`，其后每行一条单元
（单元内 `\`→`\\`、换行→`\n`），因此**多行单元也会持久化**；v1 格式（无首行头、纯文本
一行一条）仍可读，下次写入自动升级为 v2。目录不可写时静默跳过。

**非 tty / 无 stty 回退**：非交互管道、`:set editing off`、或无 POSIX `stty` 时退回
`prim_readLine`（没有方向键/Ctrl-R / 括号粘贴 / resize 重绘，其它命令语义一致；管道测试
走这条路径，pty 行为另有 `script` 伪造终端的用例）。

未知 `:命令` 给 `未知命令 ...（输入 :help 查看可用命令）` + 最近命令建议，不落到 parse
error。调试与运行时错误的整体工作流见 [debugging.md](debugging.md)。

### REPL server 与客户端（`repl serve --listen` / `repl client --addr`）

**为什么不是 stdio**：agent / 脚本的每次 bash 调用都是新 shell，进程结束时子进程会被清理，
所以「常驻 REPL」必须挂在 **OS 级端点**上。`vuna repl serve --listen ADDR` 起常驻 server
（会话状态跨连接保留），`vuna repl client --addr ADDR` 是每次调用的一发一收客户端。

**端点**（只允许本机，能连上 = 能在你的进程里执行任意 vuna 代码）：

| 形式 | 说明 |
| --- | --- |
| `unix:PATH` | Unix domain socket；关闭监听句柄时清理该路径（按 inode 判定，只删自己绑的那份；bind 前也会删除残留路径） |
| `tcp:127.0.0.1:PORT` | loopback TCP；`PORT=0` 用临时端口，就绪行给出实际地址 |

它**不是 stdio server**：协议帧走 socket，stdout 只输出一行就绪信息
`listening <ADDR>`（agent 用它/后台作业日志判断可用），诊断走 stderr（`[vuna-repl-server]`）。

**协议**：JSON-RPC 2.0 信封 + 与 LSP 相同的字节级帧
（`Content-Length: <body UTF-8 字节数>\r\n\r\n<body>`，body 后无换行；单帧/缓冲 16 MiB）。

请求：`{"jsonrpc":"2.0","id":N,"method":"eval","params":{"code":"…","close":true}}`
（`code` 必填，可多行；`close` 默认 true —— 末尾按「输入结束」收尾，等价交互式空行/Ctrl-D）。
响应载荷固定四个字段：

```json
{"jsonrpc":"2.0","id":1,"result":{"status":"ok","ok":true,"output":"42\n","error":""}}
```

| 字段 | 含义 |
| --- | --- |
| `status` | `ok` / `incomplete`（输入未闭合，可继续发 `eval`）/ `exit`（`:quit`，响应后进程退出） |
| `ok` | 本次输入是否成功（等价于 `error` 为空） |
| `output` / `error` | 普通输出 / 错误输出两个独立通道（REPL 内唯一输出汇分出） |

方法：`eval`（源码 / `:命令` / 多行单元）、`ping`（版本 + 包名，探活）、`shutdown`（回帧后 exit 0）。
协议错误用标准码：坏 JSON `-32700`（`id:null`，**连接与会话继续**）、缺 `code` `-32602`、
未知方法 `-32601`。求值失败**不是**传输错误：仍在 `result.ok=false` 里，会话继续。

**agent 驱动（跨进程、跨工具调用）**：

```console
# 1) 启动（DSH：bash 工具的 run_in_background；其它环境用 setsid/nohup/systemd/tmux）。
#    不要用普通 `&`：调用结束会被清理；/tmp 也可能每次调用隔离，socket 路径请放持久目录。
vuna repl serve --listen tcp:127.0.0.1:7878      # 就绪行：listening tcp:127.0.0.1:7878

# 2) 每次独立 bash 调用（客户端补 Content-Length，只输出响应 body）
printf '%s' '{"jsonrpc":"2.0","id":1,"method":"eval","params":{"code":"1 + 1"}}' \
  | vuna repl client --addr tcp:127.0.0.1:7878

# 3) 收尾
printf '%s' '{"jsonrpc":"2.0","id":2,"method":"shutdown"}' | vuna repl client --addr tcp:127.0.0.1:7878
```

零依赖备选：bash 内建 `exec 3<>/dev/tcp/127.0.0.1/7878` 直接收发帧（HTTP 式 `nc -U` 亦可
连 Unix socket）。会话是**单客户端串行**的：一个连接处理完（或对端关闭）才 accept 下一个；
`vuna repl client` 一发一收后立即断开，因此多次调用天然串行。阻塞的 `accept`/`recv` **无超时**，
客户端崩溃会随连接关闭自动恢复，但**不要**在同一会话上并发发请求。

**server 的限制**：server 模式下 `:!` 与效果表达式（`Eff r a` 临时编译运行；带行时用带签名的值）**拒绝执行**
（子进程会写真实 stdout，污染协议通道）；需要跑程序时用 `vuna run` / `vuna pack` 后直接
执行产物。`vuna test` 的效果测试路径不受影响。

## 5. `vuna fmt`

`vuna fmt [--check] [PATH]...` 把源码按规范形重排：PATH 可为文件或目录；省略 PATH 时
格式化 workspace 内各成员包的 `lib` / `app` / `test`。目录扫描遵守 `.gitignore`（`result-*` /
`.direnv` 等生成物不进入扫描），并跳过隐藏项、生成物与 `corpus` 夹具。`--check` 只报告差异（`would reformat: <path>`，exit 1）；不带 `--check`
时原地改写并打印 `formatted <path>`。非 workspace 且省略 PATH、路径不存在都是工具错误
（exit 2）。

**并行**：按批（每批 256 个文件）把每个文件交给一个 worker：worker 内完成读盘、
`Vuna.Fmt.formatSourceWith` 与必要的写盘，结果保序回到调用线程；调用线程只做顺序报告。
worker 用 `Base.Effect.Fs.runFsResult` 安装自己的 fs handler，父线程的 handler 栈不继承；
读 / 写不再串行经过调用线程。报告顺序始终是文件顺序，单文件失败（读 / 解析 / 写）不阻断
同批与后续批次，失败状态汇总到退出码。展开后的路径先保序去重，避免并发写同一路径；
重复的显式 PATH 只处理一次。

**基础排版**：2 空格缩进、顶层声明之间一个空行、文件末尾一个换行、无行尾空白；
`format(parse(x))` 可重新 parse，且格式化幂等（`format(format(x)) == format(x)`）。
行宽 100（按码点计）；行内放不下时在表达式内部折行，但**类型签名与字段类型不折行**
（避免 `->` 链被打断），超长字符串字面量也保持单行。

**`if` / `else`**：整段 `if` 是一个组，放得下就展平成一行；放不下时 `then` / `else`
分支各缩进一级。任一分支以块结构（`case` / `let` / `do` / 多行 `if`）开头时，`if`
本身在 `=` 后另起一行，`else` 与 `if` 同列，`else if` 保持同一行。
`corpus/fmt/check.sh` 对每个 golden 断言「非字符串字面量的行 ≤ 100 列」。

**注释**：注释来自 CST 的 token trivia。单独成行的注释成为下一条目的前置注释，写在
同一行末尾的注释成为该条目的行尾注释；多行块注释只作前置注释。前置注释之间的源码空行
保留（至多一级）。表达式内部的注释前移到最内层包含它的条目（没有则前移到下一条目；
文件末尾的注释保留在文件末尾）。

**`where` 与 `infix*`**：`where` 块的绑定按源码顺序输出，带签名的绑定先输出签名行；
`infix*` 声明打印在 imports 之后、第一个声明之前，保持源码顺序、每条一行
（`infixl 6 +` / `infixr 5 ::`）。中缀链与反引号中缀按**源码顺序**打印，源码括号
原样保留（括号层数与反引号写法来自树：`Frontend.Cst`，AST 里没有括号 / 链步构造子；
链步由「符号名作函数的 2 参应用」这一形状认出）：fmt 不重排中缀、不按优先级补括号，
因此不需要程序级 fixity 闭包，未知运算符也不会让格式化失败。

**块结构操作数**：`case` / `let` / `do` / 多行 `if` 作中缀链的**非末尾**操作数时，
fmt 补一层布局括号，链步写在闭合括号之后：

```vuna
main =
  (
    case x of
      A => "a"
      _ => "b"
  )
    ++ "!"
```

括号是语义要求：不加括号时链余项只能跟在块的末行（`case` 的最后一条分支体、`let` 的
`in` 行）之后，重新解析就成了那一行的一部分——行内可解析，但换了一棵树。块作末尾
操作数（`a ++ case x of …`）不需要括号。这类形态由 `corpus/fmt/run/08_case_operand.vuna`
（格式化前后运行输出一致）与 `corpus/fmt/check.sh` 第 4 节（格式化前后 lowering 的 IR
逐字节一致）锁定。

**模式**：括号按语法补，不照抄源码。符号名构造子的前缀模式要两层——
`((<=>) x y)`：里层是名字自身的括号，外层让它成为单个模式；缺任一层，重新解析都会
把名字当成完整模式（`PS_ExpectedPattern`）。`[a, b]` / `(a, b)` / `()` 自带定界符；
其它多余的模式括号不保留（模式语法除符号名应用外没有歧义）。

**语法糖只认 parser 保留名**：`[]`、`[a, b]`、`(a, b)`、`()`、`(e : T)`、`perform`、
`handle`、`f@name`、`name!` 都还原自 `@vuna@…` 保留名（源码不直接书写这些编码名）。裸
`Nil` / `Cons` 是**普通构造子名**，用户 `data` 里同名的构造子原样保留——按名字猜成
`[]` / `::` 会让 `Cons` / `Nil` 换族解析（`TC_UnknownConstructorInCase`），保存后
才能发现的语义漂移。

**模板字面量**按 [templates.md](templates.md) 的规范形重写：`"""` 内容逐字（不
dedent，开引号后的首个换行由 lexer 丢弃、渲染时按需补回），文本里的 `$` 紧跟 `{` 写成
`\$`，`${...}` 内的注释丢弃（词法不进 AST）。

## 6. `vuna-dev ir dump`（IR 调试）

| 命令 | 行为 |
|---|---|
| `vuna-dev ir dump [--after raw|cps|machine|anf|anf2|ocaml|repr|repr-cps] [--only ir.<pass>]... [--out FILE] DIR` | 对包做检查 + lowering，输出确定性文本（默认 stdout）。`raw` = lowering 后；`cps` = 选择性 CPS；`machine` = handler/符号/trampoline 的机器化 lowering；`anf` / `anf2` = 对定义做 1 / 2 次 ANF（用于观察 ANF 的非幂等）；`ocaml` = OCaml 后端模型渲染后的类型声明与定义；`repr` / `repr-cps` = binder 槽与值位置的运行时 kind 分布（ptr / static / scalar / unknown，未知按来源细分；缺类型的 binder 按绑定点推断），`repr-cps` 走 native 实际输入的 CPS 之后形态。`--after native.<pass>` / `--after wasm.<pass>` 同样输出后端 pass 之后（native 16 步 / wasm 5 步）。
`--only <layer>.<pass>` 可重复：**不跳过任何 pass**，整条链照常跑，只打印点名步骤之后的文本；
它是 dump 选择器、不是执行器（每步输入形状由前一步输出产生，「单跑某步」不在支持面，
幂等边界见 [ir.md](ir.md)「pass 表与观测」）；与 `--after` 互斥。 |
| `vuna-dev ir decode FILE` | 把后端插件收到的 IR 载荷（`vuna-target-*` 的 `--ir` 文件）解回同一套渲染文本：用于核对「dump 看到的 IR」与「插件实际拿到的 def 集」是否一致（插件拿的是可达子集，且 CPS 之后还在插件里跑一次）。 |

只用于 diff / 观测，不是稳定 ABI，也不写构建产物。

## 7. `vuna-dev macro`（宏调用表 / source map）

| 命令 | 行为 |
|---|---|
| `vuna-dev macro FILE [--json]` | 解析一个源文件，按源码顺序打印内置宏调用：`路径:行:列-行:列  name! arity=N synth-id=X`。`synth-id` 是该调用展开生成的 AST 节点共享的合成身份（`Ast.synthNodeIdBase + 调用点起点`），所以任何展开节点都能由 id 反查调用点。`--json` 输出 `{"file":..., "macros":[...]}`。 |

只用于调试与工具对齐，不展开、不写产物。

## 8. `vuna-dev obs`（可观测性工具链）

规范见 [observability.md](observability.md)（本页只说命令面）：

| 命令 | 语义 |
| --- | --- |
| `vuna-dev obs run [--level N] [--sample cpu|mem|both] [--interval US] [--out FILE] [--] <cmd...>` | 用 `env` 前置命令把 `VUNA_OBS*` 注入子进程后跑命令；退出码原样返回；打印 trace 路径 |
| `vuna-dev obs validate TRACE` | 结构校验（首行元数据、`ts` 必需、同 pid/tid 时序（嵌套 span 放行）、`dur`/`value`/`stack`/`text` 字段、`vuna.*` 词汇表、末行截断降级为 warning）；退出码 0/1/2 |
| `vuna-dev obs summarize [--json] [--baseline FILE] [--threshold PCT] TRACE...` | span 树折叠（自用/总用时、计数、采样热点）；`--json` 单行稳定；`--baseline` 超阈值退 1 |
| `vuna-dev obs convert --to cpuprofile|speedscope|folded|jsonl [--out PATH] TRACE` | 换到外部生态格式（确定性输出） |
| `vuna-dev obs render [--out FILE] TRACE` | 单文件 HTML（无外链、无时间戳、两次渲染逐字节一致） |
| `vuna-dev obs merge [--out FILE] TRACE...` | 多进程 trace 合并成一份 JSONL |
| `vuna-dev obs symbols [--out FILE] [OUTDIR]` | 从 split 产物的 `#line` 指令抽 `vuna-symbols.json`（OCaml 符号 → `.vuna` 位置） |
| `vuna-dev obs serve --cdp ADDR [--allow-slow] [TRACE...]` | CDP Profiler 子集（自带 HTTP 发现端点 + WebSocket 传输，经中立库 `vuna-http`；串行 accept，连接间空闲即退出；**离线**：`Profiler.stop` 由 TRACE 的 cpu 采样换算，非 live 采样；退出码 0/1/2） |

## 9. 仓库协作脚本（`scripts/github/`）

GitHub 运维脚本（开 PR、标签、issue、合并队列）位于 `scripts/github/`；其余开发工具
（`dev-loop.sh` / `test-inventory.sh` / `backend-check.sh` / `metrics.sh` / `obs.sh` /
`context-budget.sh`）仍在 `nix/tools/`。

`gh` 没有合并队列子命令，也没有查看队列位置的命令；仓库脚本把开 PR 与队列操作封装起来。
依赖 `gh`（已登录，`pull-requests: write`）与 `jq`（`nix develop` 提供）。

开 PR 的主路径是一条命令，默认守候到终态：

```console
scripts/github/pr.sh open --body-file <file> [--issue N | --no-issue]
scripts/github/pr.sh open --dry-run                   # 只校验并打印计划，不触网
scripts/github/pr.sh wait [<pr|branch>] [timeout] [interval]   # 省略目标 = 当前分支
scripts/github/pr.sh status [branch]                  # 队列位置 / 状态 / ETA
```

- `open` 依次校验副 worktree / 非 `main` / 干净工作区 / 线性历史 / 无 WIP 提交，然后
  `git push -u origin HEAD`、`gh pr create`、`merge-queue.sh arm`，最后守候；已有同 head 的
  open PR 时复用，不重复创建。`--no-wait` 只开到 PR，`--json`（需配 `--no-wait`）输出单行结果。
- `open` 的前置失败码是 `10`–`17`：`10` 不在副 worktree / 在 `main` / detached、`11` 工作区脏、
  `12` 有 merge commit 或 WIP/fixup!/squash!、`13` 相对 `origin/main` 无提交、`14` push 失败、
  `15` 创建失败、`16` `main` 红灯（`--allow-main-red` 绕过）、`17` 标题/正文不符合规范；
  守候阶段沿用下表的 `0`–`8` / `124`。
- `wait` 只读轮询，遇到无法推进的状态（冲突、检查失败、changes requested、被移出队列、
  draft、未 arm、hold 标签）立即以非 0 退出，不 rebase、不改分支；退出码 `3` 会列出失败的
  check 名，`2` 会给出解冲突命令。被取消 / 跳过的检查视为等待重跑，不单独判失败。
- 远端写只由 orchestrator 执行；phase agent 不跑（技能 `vuna-phase`）。

队列侧（`merge-queue.sh` 仍是唯一实现）：

```console
scripts/github/merge-queue.sh status [branch]        # 队列位置 / 状态 / ETA
scripts/github/merge-queue.sh arm <pr>               # 打开 auto-merge
scripts/github/merge-queue.sh disarm <pr>            # 关闭 auto-merge
scripts/github/merge-queue.sh enqueue <pr> [--jump]  # 手动入队
scripts/github/merge-queue.sh dequeue <pr>           # 移出队列
scripts/github/merge-queue.sh wait [<pr|branch>] [timeout] [interval]
                                                # 守候到合并/关闭/冲突/检查失败等；只读，不 rebase
scripts/github/merge-queue.sh sweep [--dry-run]      # 扫已 arm 且 CLEAN 的 PR 补 enqueue
```

- 正常合并靠 auto-merge 的 arm；`sweep` 在 checks 绿后补 enqueue，兜底 GitHub 回归
  （community#209348），`dequeue` / `wait` 用于人工干预。

## 10. 尚未实现（工具链自身缺口）

- `rewrite` / `with` 等证明工程 ergonomics：未实现。
- **语义索引**：Index 仍是 parse 级（签名必填 ⇒ 语法索引即语义面，不另建语义索引）。
- LSP codeAction 的剩余缺口：case split 枚举非索引 `data` 与 record（单构造器 record 模式），
  不覆盖索引族（parse 级拿不到索引约束）与不透明 `axiom`；构造子是 parse 级解析（依赖模块
  读盘）；`fix all` 的 command 形式依赖客户端支持 `workspace/applyEdit`；rename 由
  `textDocument/rename` 提供（解析级，见 lsp.md）（见 gh#77）。
- **REPL server（非目标，不是待修债务）**：无请求取消/超时、无并发连接、无断线重连；server
  模式不执行 `:!` 与效果表达式；没有 HTTP/TLS（端点只有 loopback TCP / Unix socket）。单会话
  状态机本质串行，超时/取消需要可中断求值原语；安全模型只允许 loopback，故不做并发连接与
  外部网络协议。

开放债务见 [债务清单](https://github.com/vuna-lang/vuna/issues?q=label%3Adebt)；测试入口见
[testing.md](testing.md)。

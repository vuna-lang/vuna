# 包管理与工具链命令

本文覆盖 `vuna.toml` 包格式、workspace / 依赖 DAG，以及产品 CLI 的工具链子命令。
语言语法见 [language.md](language.md)，编译器侧 CLI（`vuna-compiler`）与 seed 的关系见
[bootstrap.md](bootstrap.md)。

## 包管理与工具链

- 包元信息用 `vuna.toml`（TOML 子集）：`[package]`（`name`，可选 `implicit-prelude`）、`[workspace]`（members）、
  `[export]`（modules）、`[diagnostics]`（format / warnings / max-errors，见 [diagnostics.md](diagnostics.md) §5.1）、
  `[dependencies]`（依赖声明，见下节）、`[app-dependencies]` / `[test-dependencies]`（只作用于 app / test
  作用域，见「依赖作用域」）、`[layers]`（包内模块的依赖方向，见「层约束」）、
  `[lint]`（lint 配置；编译器只做 TOML 结构放行，schema 由 `vuna lint` 消费时校验，
  见 [lint.md](lint.md) §1.1）。
  TOML 子集支持子表、引号段名（`[releases."1.2.0"]`）、
  点键、内联表、表数组、多行字符串与 `\uXXXX` 转义；**不支持**浮点与日期时间（显式报错，
  不静默近似）。未知 section / key、以及 `[package]` 里出现 `name` / `implicit-prelude`
  之外的 key 都是错误，不静默忽略
  （`[capabilities]` / `[trust]` / `[privileged]` 均不存在，出现即未知 section/key）。
- **`[package]` 的 `implicit-prelude`**（布尔，默认 `true`；key 名沿用）：本包模块（含入口文件
  `app/Main.vuna`）是否自动注入 `Vuna.Core` 与 `Base` 两项。`false` 关闭本包全部模块的自动
  注入，显式 `import Vuna.Core` / `import Base` 仍然可用；它不影响本包的 `Base` 门面被依赖方
  注入——依赖本包的包照常自动导入它。无 manifest 的 ad-hoc 单文件按 base-only 上下文处理：
  自动获得 `Vuna.Core` 并注入 `Base`。`packages/core/vuna.toml` 与 `packages/base/vuna.toml`
  都设为 `false`（core 模块自身不注入；base 模块显式 `import Vuna.Core`，`Base` 门面供依赖方
  自动注入）。注入规则见 [stdlib.md](stdlib.md)「自动导入」。
- **workspace 根有两种形态**：根包（Cargo 风格，根 `vuna.toml` 同时含 `[workspace]` 与
  `[package]`）与虚拟根（只有 `[workspace]`，没有 `[package]`）。成员是子目录，各自有自己的
  `vuna.toml`。虚拟根只允许 `[workspace]` 与工具配置段（`[lint]` / `[diagnostics]` /
  `[registry]`）；`[package]` / `[export]` / `[layers]` / `[dependencies]` 是包语义段，出现在
  虚拟根是结构错误（不静默忽略）。虚拟根不是包：`run` / `test` / 代码生成按成员展开，
  `compile <虚拟根>` 报 `PKG_NotPackage`。REPL / LSP / 单文件检查在虚拟根上使用
  **workspace 上下文**：模块根 = 各成员包的 `lib`（每根按该成员自己的 `[export]` 限制），
  没有单一包身份（`contextPackageName` 为空串）；成员目录内的文件仍用最近的包上下文。
  workspace 上下文同样自动获得 `Vuna.Core`，依赖闭包里含 `vuna-base` 时再注入 `Base`；成员
  文件的自动注入仍由该成员自己的 `[package] implicit-prelude` 决定。
- **成员路径可以嵌套**：`members` 是相对 workspace 根的相对路径（如
  `packages/compiler`），不要求是根目录的直接子目录。本仓库的成员统一放在 `packages/`
  下（`packages/{compiler,compiler-base,ir,target-ocaml,target-native,target-wasm,plugin-web,dev,core,base,obs,cli,toolkit,json,fmt,lint,lsp,repl,test,http,web,web-cli}`）；新增包 = 在 `packages/` 下建目录并在
  `[workspace].members` 加一行。
- 每包固定三目录：`lib/`（库模块根）、`app/`（本包模块根，入口恒为 `app/Main.vuna`）、
  `test/`（测试模块）。依赖只向下流：`app`/`test` 可用本包 `lib` + 依赖包 `lib`；
  `lib/` 不能 import 本包 `app/`（`LD_ModuleNotFound`，消息只列库根）；可执行包里模块名
  `Main` 保留给入口（`LD_ReservedEntryModule`）。入口 `Main` 是普通模块：写接口、参与
  `[layers]`、可被同包 `app/` 与 `test/` import；`main` 是私有程序入口绑定，不在导出面。
  依赖包之间是 DAG（循环依赖报错）。包内容收集（`check` / 内容摘要 / 语义身份）遵守 `.gitignore`，
  并跳过生成物目录（`.output`、`.vuna`、`node_modules` 等）：被忽略的源文件不进入包内容，
  生成物与包状态不会改变包摘要。
- **包名 ≠ 模块命名空间**：模块名仍由路径决定（`packages/base/lib/Base/List.vuna` ⇔ `Base.Data.List`）；
  每个源文件按**包上下文**解析 import——向上找最近的 `vuna.toml`，可用模块根 = 本包 `lib/`
  + 依赖闭包的 `lib/`（DFS 后序、按包名去重；入口与 `app/` 模块另外加上本包 `app/`），
  跨包只认依赖包 `[export]` 列表，隐藏模块报
  `is not exported by package ...`。无 manifest 的文件只有 base 上下文（`VUNA_BASE` 覆盖，
  否则按可执行文件相对布局探测），这类 ad-hoc 单文件自动获得 `Vuna.Core` 并注入 `Base`；
  包内模块的两项自动注入可由该包 `[package]` 的 `implicit-prelude = false` 关闭（见
  [stdlib.md](stdlib.md)）。
  **目录入口**（`check/build <dir>`）只认该目录自己的 manifest，不向上找。
- **依赖图内包名唯一**：包名参与「同包永远可见」判定，因此同名不同目录是配置错误。同名同
  目录的 diamond 依赖合法；同名不同目录在加载期报 `duplicate package name ...`。
- 编译器 CLI（`packages/compiler/lib/Vuna/Compiler/Driver/CompilerCli.vuna`）：`vuna-compiler` 提供
  `compile/check/build`，入口 `packages/compiler/app/Main.vuna`；**seed 只由这个入口的闭包
  （入口 import 闭包 ∪ 本包 `[export].modules`）生成**。
  产品 CLI 分三层：入口 `vuna`（`packages/cli/lib/Vuna/Cli.vuna`）只做发现与路由；工具命令在
  `vuna-toolchain` 插件（`packages/toolchain/`）；编译器命令在 `vuna-compiler` 插件——它就是
  compiler 包自己的入口（与自举 stage-1 同一产物），在进程内调库实现 `check/build/compile`：

  - `vuna compile [--no-print] (<entry.vuna> | <package-dir>) OUTDIR`：DT 精化 → 擦除型
    OCaml，**逐模块**写到 OUTDIR（`Vuna_runtime.ml` + `Vuna_deflocs.ml` + `Main.ml` +
    `build.sh`，源码模块按包内模块路径放在子目录，如 `Base/Data/List.ml`），成功静默；
    OUTDIR 必填；
  - `vuna check (<file.vuna> | <package-dir>)`：类型检查（不生成代码）；目录是 workspace
    根时**逐个检查所有成员**（成员错误不再被根 check 忽略）；包入口（路径
    `<pkg>/app/Main.vuna`）按入口检查（`module Main where` 可写、必须匹配）；其它带
    `module` 头的文件按包上下文做**单库模块检查**（与编辑器打开该文件同一条链，告警只报
    本文件），无头时按入口文件检查（`--continue-on-error` 的恢复只支持入口）；
  - `vuna build (<file.vuna> | <package-dir>)`：构建包的**模块状态库**（检查 + 写
    `<pkg>/.vuna/modules`），不跑 codegen / 链接；库包与可执行包都可用；
  - `vuna pack [--no-compile] [--out DIR] [--package NAME] [PKG-DIR]`：默认输出到
    `<PKG-DIR>/.output`（PKG-DIR 缺省 `.`，`--out` 覆盖）；目录是 workspace 根时构建所有
    **可执行**成员（库成员只检查并打印 `skipped (library)`），`--out DIR` 时按
    `DIR/<包名>` 分目录；`--package NAME` 只构建指定包（Nix 构建产品包用）；`--no-compile`
    只生成源码目录、不调 `ocamlopt`（非 `--no-compile` 时生成的 `build.sh` 需要 PATH 里有
    `ocamlopt`）；
  - `vuna test [DIR]`：纯测试（`main : String` 空串 / `Int` 0 / `Bool` True 通过）走
    DT 核心求值；`main : Eff ...` 走 compile + 运行，退出码 0 通过（可测效果）。纯形态受
    核心求值器的原语支持面限制（List 桥接的 `strUnpack` / `strConcatMany` 等不在其中），
    这类测试改用 `Eff` 入口，见 [testing.md](testing.md) 的「包内测试」。DIR 是
    workspace 根时对每个包的 `test/` 聚合；
  - `vuna fmt [--check] [PATH]...`：`Vuna.Fmt` 格式化（2 空格缩进、幂等、可重新 parse；
    保留行注释 / 块注释，超过 100 列时在 RHS、列表字面量、函数应用参数与中缀链处折行；
    模块头显式导出列表逐项一行并按名排序，项注释随项移动；`infix*` 声明按源码顺序打印在
    imports 之后；fmt 不重排中缀，不需要 fixity 闭包，见 [operators.md](operators.md)）；省略 PATH
    时格式化 workspace 内所有包的 `lib/app/test`；
  - `vuna repl [--history PATH] [FILE|DIR|MODULE]`：REPL，定义累积、纯表达式经 DT 求值（支持 import/记录/
    class/do；缺签名的 `DFun` 自动推断并回写，失败回滚；与 CLI 同一包上下文）；未闭合
    括号 / 尾随 `=` / `where` / `do` 等自动续行，`:{ ... :}` 块输入；`Eff r a` 表达式在
    私有临时目录编译成可执行文件运行（不发布产物；需要 PATH 里有 `ocamlopt`）：
    `Nil` 行可直接求值，带行（非 `Nil`）的要先定义带显式签名的值（如
    `prog : Eff [ConsoleOp] Int`）再求值 `prog`；server 模式拒绝效果表达式（子进程会写真实
    stdout）；tty 下有行编辑（方向键、Ctrl-R、Tab 补全）与颜色，`:load` 接受文件/目录/模块名；
  - `vuna doc [--check] [--package NAME] [DIR [OUT]]`：扫描 `lib/` 生成**单文件交互 HTML**
    API 文档（默认 `DIR/docs/api.html`，gitignored；workspace 根含所有成员包）；`--check`
    报告缺失 docstring 的顶层导出项；docstring / 搜索框 / 类型检索见 [api-docs.md](api-docs.md)；
  - `vuna deps fetch [--locked] [DIR]`：把不可变源依赖（`git` + `rev`、`url`）物化到项目内 `.vuna/packages`；
    `path` 依赖只校验摘要。`--locked` 不联网、只校验已物化。`check`/`build` 永不取包，
    缺对象报 `PKG_NotMaterialized`。布局与失败模式见 [package-store.md](package-store.md)；
  - `vuna deps add <name>[@<version>] [DIR]`：查 `[registry].index`（目录 / `file://` / `http(s)://`），
    按版本解析出 `(源, hash)`，写回 `[dependencies]` 的内联表行并自动 fetch；
    `--dry-run` 只打印，`--no-fetch` 只改 manifest。索引是便利层，不是身份真源；
  - `vuna deps clean [--dry-run] [DIR]`：清空当前项目 `.vuna/packages` 的包对象族
    （`objects/pkg` + `pkgs` + `tmp`）；`vuna deps prune [--dry-run] [DIR]` 只删当前
    workspace 依赖声明之外的对象。编译器包状态 `.vuna/modules` 不受影响。见
    [cache.md](cache.md) / [package-store.md](package-store.md)；
  - `vuna-dev map` / `vuna-dev map find <Module.name>` / `vuna-dev map impact
    <Module.name>` / `vuna-dev api <Module.name>`：`Vuna.Toolkit.Index` 的源码符号索引，用于定位定义、
    引用者与建议测试标签；索引每次调用在进程内重建（不落对象库），refs 带行 / 列位置，
    没有刷新命令；
  - `vuna version` / `vuna --version`：打印 `vuna <版本>`；版本唯一真源是
    `packages/compiler/lib/Vuna/Compiler/Base/Version.vuna`。
- 示例：`examples/multi/` 是多包 workspace（根包 + 成员包 `greet` + `base` 路径依赖），
  本地用 `vuna pack examples/multi` / `vuna test examples/multi` 验证包管理路径；
  CI 侧由 `cli/steps_native/41_workspace_build` 覆盖它的 build / run / test / fmt / doc。
- 可执行入口：`vuna pack` 要求入口 `main : Eff r a`（行里的内建宿主标签由 entry 预装 handler，
  自定义效应必须先 handle 成 `Nil`；退出码用 `selfExit` / `Base.Effect.Process`）。
  没有 manifest 级能力/特权/信任门控：`prim_*`（纯原语）对任何包（用户包、ad-hoc 文件）
  都可见（直接调用即可）；效果原语是隐藏的 `@vuna@prim_eff_*` / `@vuna@host@*`（只有第一方包可引用）。
  用户面只有 `Base.Effect.Core.*` 标签 + handler 这一条路径（`consolePrint` / `fsReadFile` /
  `selfExit` …）。纯测试的核心求值不执行效果；效果程序用 `compile` + 运行产物。

## 效应边界（无 manifest 门控）

- 没有 manifest 级能力 / 特权 / 信任机制：`vuna.toml` 没有 `[capabilities]`、`[trust]`、
  `[privileged]`；`[package]` 只接受 `name` 与可选 `implicit-prelude`。
- 任何包（用户包、ad-hoc 文件）都可以直接调用 `prim_*`（纯原语）。效果原语是隐藏名
  （`@vuna@prim_eff_*` / `@vuna@host@*`，只有第一方包可引用），只由 base 的 Eff handler 与
  编译器/工具链内部使用。编译器没有包级原语白名单、宿主模块 import 门控、`unsafe` 的
  定义级审计，也没有 `REPL --privileged`。
- **用户面唯一入口**：标准库与用户代码经 `Base.Effect.Core.*` 标签 + handler 表达效果
  （`consolePrint` / `fsReadFile` / `selfExit` …；入口执行点 `runPure : Eff [] a -> a`）。
  宿主原语是 `@vuna@` 内部名，只有第一方包可引用——这条边界由名字可见性保证，不是能力位检查：
  `@vuna@` 名字只对第一方包（`vuna-base` / `vuna-compiler-base` / `vuna-compiler` /
  `vuna-obs`）放行，判据是包归属，伪造 `lib/Base/X.vuna` 不受信。
- **显式接受的损失**（无 manifest 门控）：宿主层 import 门控、
  每包原语白名单、`unsafe` 定义级审计、网络仅根包可用。仍然有效的边界决策：唯一动作类型
  是 `Eff r a`，入口 `main : Eff r a`（内建宿主标签由 entry 预装 handler），核心求值路径不执行运行时效应。
- **base 的宿主层直接使用点**：13 个真实使用点见 [effects.md](effects.md) §8.6。

## 依赖作用域（lib / app / test）

包内三个目录的可见依赖逐层累加：

| 目录 | 可见依赖 |
| --- | --- |
| `lib/` | `[dependencies]` |
| `app/` | `[dependencies]` + `[app-dependencies]` |
| `test/` | `[dependencies]` + `[app-dependencies]` + `[test-dependencies]` |

- `app/` 模块与入口额外可见本包 `app/` 根；库模块看不到 `app/` 与 `[app-dependencies]`。
- 跨包只有 `lib/` 可见；`[app-dependencies]` / `[test-dependencies]` **不传递**给依赖方，
  也不参与语义身份（`identityHash` 只算 `[dependencies]`）。
- 典型用法：包的可执行入口需要编译器/工具链，而库面（导出给下游的模块）只依赖 base——
  把前者写进 `[app-dependencies]`，依赖方就不会被拖进编译器闭包。

## 依赖声明（源 + 摘要）

`[dependencies]` 支持三种等价写法（同一别名只能一种）：

```toml
[dependencies]
greet = "../greet"                                   # 字符串 = path 简写
mathlib = { git = "https://...", rev = "<commit>", hash = "sha256:<64hex>", identity = "sha256:<64hex>" }  # 内联表

[dependencies.greet]                                 # 子表
path = "../greet"
```

规则（D12/D13）：

| 源 | 必填 | 语义 |
| --- | --- | --- |
| `path = "相对路径"` | 无 `hash`（可写，写了就校验） | 工作树共变的**可变输入**；不复制、不写 store |
| `git = url` + `rev = commit` | `hash = "sha256:<64hex>"` | 不可变源；`vuna deps fetch` 物化到项目内 `.vuna/packages` |
| `url = "..."` | `hash = ...` | URL 直指 `pkg-source 1` 对象文件（不是 tarball） |
| 任意源 | 可选 `identity = "sha256:<64hex>"` | 语义身份（`identityHash`）；fetch/check 校验，不替代内容完整性 |
| 任意源 | — | 出处：声明的源文本（`git:<url>@<rev>` / `url:<u>`）必须出现在 store 物化视图的 `.origin` 里，否则 `PKG_ProvenanceMismatch` |

- 摘要只固定**不可变源**：改 `path` 依赖的源码**不需要**改任何 manifest（新鲜度由 iface
  接口哈希链负责；回归见 `90/steps_native/67_pkg_deps`）。
- `vuna deps pin` 为 git 依赖同时写 `hash` 与 `identity`；`vuna deps add` 把 registry 条目的
  `identity` 一并写回。`identity` 只 pin 语义面，不是完整性摘要。
- 一个依赖图内包名唯一：无版本号共存；需要多版本只能改名/分叉。
- 未知 key、源字段互斥、`git` 缺 `rev`、不可变源缺 hash、identity 格式错误或与取到的包
  不符、声明的来源与 store 记录不符都在加载期报 `PKG_*` 码（`PKG_UnknownSourceKey` /
  `PKG_SourceConflict` / `PKG_GitRevRequired` / `PKG_MissingHash` /
  `PKG_IdentityMalformed` / `PKG_IdentityMismatch` / `PKG_ProvenanceMismatch`）。
- 存储布局、fetch 流程与离线边界见 [package-store.md](package-store.md)。

## 包格式速查

```toml
# 根 vuna.toml：workspace 根同时是包（可执行目标）
[package]
name = "vuna"

[workspace]
members = ["compiler", "base"]

[dependencies]
vuna-compiler = "compiler"
vuna-base = "base"
```

```toml
# 成员包（库包）：用 [export] 列出跨包可见的模块
[package]
name = "my-lib"
implicit-prelude = false   # 可选，默认 true；false = 本包模块不自动注入 Vuna.Core / Base

[export]
modules = ["My.Lib", "My.Lib.Internal"]
```

（`vuna-base` 的名单同样列出全部 `Base.*` 模块——标准库叶子模块也是公开面；见
[stdlib.md](stdlib.md)「模块」一节。`packages/core/vuna.toml` 与 `packages/base/vuna.toml`
都设 `implicit-prelude = false`：core 模块自身不注入，base 模块显式 `import Vuna.Core`，
`Base` 门面供依赖方自动注入。）

（`vuna-base` 不在 `[dependencies]` 里依赖别的包；上例的 `[dependencies]` 段从略。
成员包 manifest 以 `[package]` + `[export]` 为核心（`[package]` 里 `name` 之外只允许
可选 `implicit-prelude`；其余可选段见上文清单）：
没有能力 / 特权 / 信任 section。宿主层原语是隐藏的 `@vuna@prim_eff_*` / `@vuna@host@*`
（只有第一方包可引用，只由 base 的 handler 与编译器/工具链内部使用）；`Base.Effect` 只是效应模块的
命名空间门面，不包原语。）

`[export]` 的每个名字都是模块全名；`[dependencies]` 的值是相对该包目录的路径（lexical
规范化，不做 realpath）。路径在解析时就归一到唯一字符串（`./x`、`x/`、`a/../b` 与 `x` /
`b` 同形），因此缓存键 / 身份按字符串比较也不会因拼写分叉。manifest 只被解析与校验
（`Vuna.Compiler.Frontend.Manifest`），文件 I/O 由调用方负责。

可执行包的入口加载（`app/Main.vuna`）自动把**本包** `[export].modules` 并成入口闭包的额外根
（按 lib 语义加载，依赖包的 `[export]` 不参与），所以新增导出模块不需要改 `app/Main.vuna`；
库包（没有 `app/Main.vuna`）以 `[export].modules` 本身为加载根。

## 层约束（`[layers]`）

包内模块的依赖方向写在 manifest 里：`[layers]` 的键是**层名 = 模块前缀**，值是「该层允许
**直接**依赖的层」的字符串数组（传递闭包由 loader 计算）。表是 opt-in：**未写的层不约束**，
没有「Base 恒允许」这类特殊层。

```toml
[layers]
"Vuna.Target.Ocaml" = ["Vuna.Compiler.Frontend"]
"Vuna.Compiler.Lowering" = ["Vuna.Compiler.Core", "Vuna.Compiler.Elab", "Vuna.Target.Ocaml"]
```

语义（实现 `Vuna.Compiler.Loader.Layers`，由 `Loader.Load` 在加载完成后跑一次）：

- **键必须加引号**：写 `"Vuna.Compiler.X" = [...]`。裸 dotted key（`Vuna.Compiler.X = [...]`）
  会被 TOML 解成嵌套表，报 `PKG_LayerKeyMustBeQuoted`。
- **模块属于所有匹配它的层前缀**：`Vuna.Compiler.Base.Loc` 同时属于 `Vuna.Compiler`
  与 `Vuna.Compiler.Base`。
- **import 合法判据**：模块 `m` 可以 import `t`，当且仅当对每个匹配 `m` 的已声明层 `L`，
  `t` 落在 `L` 自己的子树，或落在 `closure(L.uses)` 中某个层的子树。
- **未写的层不约束**；不存在恒允许的特殊层。
- **依赖包的模块恒放行**：跨包方向由 `[export]` 与依赖包自己的 `[layers]` 管。
- 只看**直接 import 边**；入口 `Main` 与 app 模块是普通模块，同样参与检查（未声明匹配层时
  仍不约束）。
- 错误：manifest 侧 `PKG_LayerInvalidName`（层名不是合法模块前缀）、
  `PKG_LayerInvalidTarget`（值里的层名不是合法模块前缀）、`PKG_LayerKeyMustBeQuoted`、
  `PKG_LayerCycle`（层依赖成环）；import 越层报 `LD_LayerViolation`
  （消息带模块名、目标模块与两侧层名）。
- 与 `checks.ir-boundary` 的分工：**方向**由 `[layers]` 管；脚本只保留「必须 import 某模块」
  的正向断言与 IR 形状断言（不变量见 [ir.md](ir.md)）。

## 构建确定性与增量

- **确定性**：同一源码 + 同一编译器产出的 `.ml` / `build.sh` / `build-id` /
  `build-meta.json` 逐字节一致，产物不含绝对路径或时间戳（测试对两次 `pack --out` 做逐字节
  diff）。
- **build meta**：`build` 链接成功后写 `<out>/build-meta.json`（`compile` 与
  `pack --no-compile` 不写，避免污染 seed rotation 与快照）。字段：`schema`、`compiler`、
  `package`、`entry`、`linked`、`closure`、`manifest`、`sources`（模块名 → 内容哈希）、
  `dependencies`（依赖包名 → 闭包哈希）。`compiler` 是**二进制身份**（`cache-tag`，见
  [cache.md](cache.md#编译器身份)），同版本不同二进制不会判新鲜；`sources` / `dependencies`
  按模块名 / 包名排序，闭包摘要与 JSON 不依赖宿主目录枚举顺序。同哈希 + 二进制存在时
  `build` 直接打印 `up to date:` 跳过。
- **按模块内容哈希增量**：生成的 `build.sh` 按**直接依赖**分层（`depth(u) = 1 + max(depth(dep))`，
  层内单元互不依赖、层间串行），每个模块写 `<module>.stamp`——内容 = 自身 `.ml`/`.mli` 与
  **直接依赖的 `.stamp`** 的哈希（Merkle 式，不读 `.cmi`），命中则跳过重编。判据不用
  mtime，所以 checkout / 复制不会造成全量重编；改一个单元只重编它的直接 / 传递依赖者。
  脚本只需 POSIX sh + `sha256sum` + `ocamlopt`（Nix stdenv 与常规 coreutils 环境都有）。
- **hermetic 边界**：确定性 / 哈希 / 增量由 vuna 保证；**完全 hermetic 的固定工具链由 Nix
  构建承担**。本地 `vuna pack` 仍调用宿主 `ocamlopt`；`--no-compile` 只产源码。
- **workspace 单元**：`check` 是所有成员的检查单元；`build` 是全部可执行成员的构建单元
  （库成员 check + skip），`--package` 可只建一个包。

## 工具链命令一览

| 命令 | 说明 |
| --- | --- |
| `vuna compile [--no-print] (<entry.vuna> \| <package-dir>) OUTDIR` | 逐模块 codegen 写到目录（唯一输出模型；成功静默） |
| `vuna check (<file.vuna> \| <package-dir>)` | 类型检查（workspace 根检查所有成员；单文件带 `module` 头 = 库模块检查；不生成代码） |
| `vuna build (<file.vuna> \| <package-dir>)` | 构建包的模块状态库：检查 + 写 `<pkg>/.vuna/modules`（不跑 codegen / 链接） |
| `vuna pack [--no-compile] [--out DIR] [--package NAME] [PKG-DIR]` | 逐模块 codegen（默认 `<PKG-DIR>/.output`）+ 执行 `build.sh` → `DIR/bin/<包名>`；workspace 根建所有可执行成员 |
| `vuna lint [--fix] <file.vuna>...` | 风格检查与自动修复 |
| `vuna test [DIR]` | 纯测试走核心求值；`main : Eff ...` 走 compile+运行（退出码 0 通过） |
| `vuna fmt [--check] [PATH]...` | 格式化 |
| `vuna repl [FILE\|DIR\|MODULE]` | 交互式 REPL（自动签名、行编辑/Ctrl-R、颜色；`Eff r a` 表达式经 compile+运行） |
| `vuna doc [--check] [--package NAME] [DIR [OUT]]` | 单文件交互 HTML API 文档（docstring；尊重 `[export]`） |
| `vuna-dev map search [--type|--name|--doc] ... <query...>` | 名称 / docstring / 类型检索（Hoogle 式打分；`--json`） |
| `vuna-dev map` / `vuna-dev map find` / `vuna-dev map impact` | 源码符号索引（parse 级、每次重建；定义、引用位置、建议测试） |
| `vuna-dev api <Module.name>` | 某模块的签名面（含 docstring 与行号） |
| `vuna deps fetch [--locked] [DIR]` | 取不可变源依赖到项目内 `.vuna/packages`；`--locked` 只校验不联网 |
| `vuna deps add <name>[@<version>] [DIR]` | 查 `[registry].index` → 写回 `[dependencies]` 并取包（`--dry-run` / `--no-fetch`） |
| `vuna deps clean [--dry-run] [DIR]` | 清空项目包对象族（`objects/pkg` + `pkgs` + `tmp`） |
| `vuna deps prune [--dry-run] [DIR]` | 只删 workspace 未引用的包对象 |
| `vuna-dev errors gen [ROOT]` | 生成错误码文档（默认 `docs/.generated/errors.md`） |
| `vuna version`, `vuna --version` | 版本 |
| `vuna help`, `vuna -h` | 用法 |

每个命令都必须显式书写（没有「无子命令 = compile」的回退）。没有可选的检查器开关：
所有编译命令都走 DT 精化 + 擦除 codegen，纯测试求值总是 DT 精化 + 核心求值。包目录
入口直接作为入口文件交给 `compile` / `check`；`compile`/`build` 的产物统一是逐模块目录
（`--out` 指定 build 的输出目录），seed rotation 用 `pack --no-compile --out` +
`nix/seed/rotate.sh`。工具命令的退出码约定：0 成功、1 运行期错误、2 用法 / 参数错误；
不存在路径 / 非 workspace / 非包目录给可读错误，不泄漏宿主异常。详见
[bootstrap.md](bootstrap.md)。

## 相关阅读

- 模块系统与 import 解析：[language.md](language.md)
- `Vuna.Core`、`Base` 门面与标准库包：[stdlib.md](stdlib.md)
- 内建 / 原语的声明面与效应语义：[primitives.md](primitives.md)
- 持久包 store 与 fetch：[package-store.md](package-store.md)
- 测试命令的环境变量与 nix 入口：[testing.md](testing.md) / [testing-checks.md](testing-checks.md)

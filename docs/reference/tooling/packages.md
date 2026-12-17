# 包格式、workspace 与项目内包 store

本页是包层的参考：`vuna.toml` 子集、workspace 两种根、依赖声明与作用域、`[export]` /
`[layers]`、构建确定性与增量，以及依赖如何被固定、物化与清理（项目内包 store）。
命令面、flag 与退出码见 [cli.md](cli.md)；语言语法与模块解析见
[language.md](../language/language.md)；对象库与编译器身份见 [cache.md](../compiler/cache.md)。

## 包元信息（`vuna.toml` 子集）

包元信息用 `vuna.toml`（TOML 子集）：`[package]`（`name`）、`[workspace]`（members）、
`[export]`（modules）、`[diagnostics]`（format / warnings / max-errors / lang / deny-warnings，见
[diagnostics.md](../compiler/diagnostics.md)）、`[dependencies]`（依赖声明，见下）、
`[app-dependencies]` / `[test-dependencies]`（只作用于 app / test 作用域）、`[layers]`
（包内模块的依赖方向）、`[lint]`（lint 配置；编译器只做 TOML 结构放行，schema 由
`vuna lint` 消费时校验，见 [lint.md](lint.md)）、`[check]`（check 规则开关 / 级别；编译器只做
结构放行，schema 由 check 消费方校验，见 [diagnostics.md](../compiler/diagnostics.md)）、
`[registry]`（静态索引位置，见包 store 一节）。

TOML 子集支持子表、引号段名（`[releases."1.2.0"]`）、点键、内联表、表数组、多行字符串与
`\uXXXX` 转义；**不支持**浮点与日期时间（显式报错，不静默近似）。未知 section / key、以及
`[package]` 里出现 `name` 之外的 key 都是错误，不静默忽略（`[capabilities]` / `[trust]` /
`[privileged]` 均不存在，出现即未知 section/key）。

## 自动导入

**自动导入没有开关**：`Core` 对每个模块（含入口文件 `apps/Main.vuna` 与 ad-hoc 单文件）
恒注入且不能关闭；`Base` 不自动注入，需要标准库时必须显式 `import Base`（或具体
`Base.*` 模块）。规则见 [stdlib.md](../language/stdlib-data.md)「自动导入（Core / Base）」。

## workspace 与包的目录结构

- **workspace 根有两种形态**：根包（Cargo 风格，根 `vuna.toml` 同时含 `[workspace]` 与
  `[package]`）与虚拟根（只有 `[workspace]`，没有 `[package]`）。成员是子目录，各自有自己的
  `vuna.toml`。虚拟根只允许 `[workspace]` 与工具配置段（`[lint]` / `[check]` / `[diagnostics]` /
  `[registry]`）；`[package]` / `[export]` / `[layers]` / `[dependencies]` 是包语义段，出现在
  虚拟根是结构错误（不静默忽略）。虚拟根不是包：`run` / `test` / 代码生成按成员展开，
  `compile <虚拟根>` 报 `PKG_NotPackage`。REPL / LSP / 单文件检查在虚拟根上使用
  **workspace 上下文**：模块根 = 各成员包的 `lib`（每根按该成员自己的 `[export]` 限制），
  没有单一包身份（`contextPackageName` 为空串）；成员目录内的文件仍用最近的包上下文。
  workspace 上下文同样自动获得 `Core`；`Base` 由各文件显式 import。
- **成员路径可以嵌套**：`members` 是相对 workspace 根的相对路径（如
  `packages/compiler/vunac`），不要求是根目录的直接子目录。本仓库的成员统一放在
  `packages/<region>/<pkg>`（`region` ∈ `shared` / `compiler` / `tools`，含义见
  [architecture.md](../../architecture.md)「仓库分层」）；新增包 = 在对应区域下建目录并在
  `[workspace].members` 加一行。区域是目录事实：`packages/tools/` 永不进编译器闭包，区域依赖方向由
  `checks/lib/tool-boundary.sh` 断言，不需要另行登记。
- **每包固定三目录**：`lib/`（库模块根）、`apps/`（本包入口模块根，模块名带 `Apps.` 前缀）、
  `tests/`（测试模块）。依赖只向下流：`apps`/`test` 可用本包 `lib` + 依赖包 `lib`；
  `lib/` 不能 import 本包 `apps/` 模块（`LD_ModuleNotFound`，消息只列库根）。入口模块是
  **普通模块**：写接口、参与 `[layers]`、可被同包 `apps/` 与 `tests/` 模块 import；
  `main` 是普通顶层名（按模块名 mangle），入口绑定只是「这个模块的 `main` 被选为本包的
  可执行入口」。一个包可以有多个入口，名字与产物名由 `[apps]` 声明（见下）。
  `app/`（无前缀）是**迁移窗口内**的兼容目录，语义与 `apps/` 相同（模块名不带前缀）；
  新代码只用 `apps/`。
  依赖包之间是 DAG（循环依赖报错）。包内容收集（`check` / 内容摘要 / 语义身份）遵守
  `.gitignore`，并跳过生成物目录（`.output`、`.vuna`、`node_modules` 等）：被忽略的源文件
  不进入包内容，生成物与包状态不会改变包摘要。
- **包名 ≠ 模块命名空间**：模块名仍由路径决定（`packages/shared/base/lib/Base/Data/List.vuna` ⇔
  `Base.Data.List`）；每个源文件按**包上下文**解析 import——向上找最近的 `vuna.toml`，
  可用模块根 = 本包 `lib/` + 依赖闭包的 `lib/`（DFS 后序、按包名去重；入口与 `apps/` 模块
  另外加上本包 `apps/`），跨包只认依赖包 `[export]` 列表，隐藏模块报
  `is not exported by package ...`。无 manifest 的文件只有 base 上下文（`VUNA_BASE` 覆盖，或 vuna home 的 `lib/vuna/packages/base`，
  否则按可执行文件相对布局探测），这类 ad-hoc 单文件自动获得 `Core`，`Base` 需显式 import。
  **目录入口**（`check/build <dir>`）只认该目录自己的 manifest，不向上找。
- **依赖图内包名唯一**：包名参与「同包永远可见」判定，因此同名不同目录是配置错误。同名同
  目录的 diamond 依赖合法；同名不同目录在加载期报 `duplicate package name ...`。

## 依赖作用域（lib / app / test）

包内三个目录的可见依赖逐层累加：

| 目录     | 可见依赖                                                        |
| -------- | --------------------------------------------------------------- |
| `lib/`   | `[dependencies]`                                                |
| `apps/`  | `[dependencies]` + `[app-dependencies]`                         |
| `tests/` | `[dependencies]` + `[app-dependencies]` + `[test-dependencies]` |

- `apps/` 模块与入口额外可见本包 `apps/` 根；库模块看不到 `apps/` 与 `[app-dependencies]`。
- 跨包只有 `lib/` 可见；`[app-dependencies]` / `[test-dependencies]` **不传递**给依赖方，
  也不参与语义身份（`identityHash` 只算 `[dependencies]`）。
- 典型用法：包的可执行入口需要编译器/工具链，而库面（导出给下游的模块）只依赖 base——
  把前者写进 `[app-dependencies]`，依赖方就不会被拖进编译器闭包。

## 入口声明（`[apps]`）

每个可执行入口是一个 `[apps.<name>]` 表，`name` 就是**可执行文件名**：

```toml
[apps.default]                       # bin = 包名；entry 可省 = "Apps.Main"
[apps.vuna-native-ir]                # bin = vuna-native-ir
entry = "Apps.Debug.NativeIr"        # 入口模块名（apps/ 根下的具名模块）
```

- **没有 `[apps]`** 时只有隐式默认 app：入口模块 = `apps/Main.vuna`（`Apps.Main`），
  兼容窗口内也可以是 `app/Main.vuna`（`Main`）；产物名 = 包名。所以 hello-world 不用写
  manifest。
- `default` 是保留 app 名：产物名取包名，`entry` 可省略（省略 = `Apps.Main`）。
  其它 app 的 `entry` 必填，值必须是 `Apps.` 命名空间下的具名模块
  （`PKG_InvalidAppEntry` / `PKG_MissingAppEntry` / `PKG_AppEntryNotFound`）。
- 入口模块文件不存在、app 名非法、`[apps]` 不是子表写法、未知 key 都是清单错误；
  `[apps]` 出现在虚拟 workspace 根是结构错误。
- 产物布局：单 app 包沿用包输出目录（`bin/<产物名>`、wasm `main.wasm`）；多 app 包每个
  app 一个 `<包输出目录>/<产物名>/` 子目录（构建脚本 / 元数据 / 产物互不覆盖）。
- 选择：`check/build/pack/compile` 与 `run` 都支持 `--app-name NAME`（匹配 app 名或产物名）；
  `build`/`pack` 不带时构建全部 app，`run` 不带时用 `default` 或唯一 app，多个 app 又
  没有 default 时报错。
- `[app-dependencies]` 是**包级**的：所有 app 共享同一组 app 作用域依赖。

## 依赖声明（源 + 摘要）

`[dependencies]` 支持三种等价写法（同一别名只能一种）：

```toml
[dependencies]
greet = "../greet"                                   # 字符串 = path 简写
mathlib = { git = "https://...", rev = "<commit>", hash = "sha256:<64hex>", identity = "sha256:<64hex>" }  # 内联表

[dependencies.greet]                                 # 子表
path = "../greet"
```

| 源                           | 必填                               | 语义                                                                                                                       |
| ---------------------------- | ---------------------------------- | -------------------------------------------------------------------------------------------------------------------------- |
| `path = "相对路径"`          | 无 `hash`（可写，写了就校验）      | 工作树共变的**可变输入**；不复制、不写 store                                                                               |
| `git = url` + `rev = commit` | `hash = "sha256:<64hex>"`          | 不可变源；`vuna deps fetch` 物化到项目内 `.vuna/packages`                                                                  |
| `url = "..."`                | `hash = ...`                       | URL 直指 `pkg-source 1` 对象文件（不是 tarball）                                                                           |
| 任意源                       | 可选 `identity = "sha256:<64hex>"` | 语义身份（`identityHash`）；fetch/check 校验，不替代内容完整性                                                             |
| 任意源                       | —                                  | 出处：声明的源文本（`git:<url>@<rev>` / `url:<u>`）必须出现在 store 物化视图的 `.origin` 里，否则 `PKG_ProvenanceMismatch` |

- 摘要只固定**不可变源**：改 `path` 依赖的源码**不需要**改任何 manifest（新鲜度由 iface
  接口哈希链负责；回归见 `cli/steps_native/67_pkg_deps`）。
- `vuna deps pin` 为 git 依赖同时写 `hash` 与 `identity`；`vuna deps add` 把 registry 条目的
  `identity` 一并写回。`identity` 只 pin 语义面，不是完整性摘要。
- 一个依赖图内包名唯一：包 manifest 没有独立版本号；仓库版本只在 workspace 根的
  `[workspace] version`。需要多版本只能改名/分叉。
- 未知 key、源字段互斥、`git` 缺 `rev`、不可变源缺 hash、identity 格式错误或与取到的包
  不符、声明的来源与 store 记录不符都在加载期报 `PKG_*` 码（`PKG_UnknownSourceKey` /
  `PKG_SourceConflict` / `PKG_GitRevRequired` / `PKG_MissingHash` /
  `PKG_IdentityMalformed` / `PKG_IdentityMismatch` / `PKG_ProvenanceMismatch`）。

## `[export]` 与入口加载

`[export]` 的每个名字都是模块全名；`[dependencies]` 的值是相对该包目录的路径（lexical
规范化，不做 realpath）。路径在解析时就归一到唯一字符串（`./x`、`x/`、`a/../b` 与 `x` /
`b` 同形），因此缓存键 / 身份按字符串比较也不会因拼写分叉。manifest 只被解析与校验
（`Vunac.Frontend.Manifest`），文件 I/O 由调用方负责。

可执行包的入口加载（`[apps]` 声明的入口文件；没有 `[apps]` 时是 `apps/Main.vuna`）自动把
**本包** `[export].modules` 并成入口闭包的额外根（按 lib 语义加载，依赖包的 `[export]` 不参与），
所以新增导出模块不需要改入口文件；库包（没有任何 app）以 `[export].modules` 本身为加载根。

```toml
# 成员包（库包）：用 [export] 列出跨包可见的模块
[package]
name = "my-lib"

[export]
modules = ["My.Lib", "My.Lib.Internal"]
```

（`vuna-base` 的名单同样列出全部 `Base.*` 模块——标准库叶子模块也是公开面；见
[stdlib.md](../language/stdlib-data.md)「模块与门面」一节。`Core` 恒注入；`Base` 门面需要显式 import。）

## 层约束（`[layers]`）

包内模块的依赖方向写在 manifest 里：`[layers]` 的键是**层名 = 模块前缀**，值是「该层允许
**直接**依赖的层」的字符串数组（传递闭包由 loader 计算）。表是 opt-in：**未写的层不约束**，
没有「Base 恒允许」这类特殊层。

```toml
[layers]
"Vuna.Target.Native" = ["Vuna.Ir"]
"Vunac.Lowering" = ["Vunac.Core", "Vunac.Elab", "Vuna.Ir"]
```

语义（实现 `Vunac.Loader.Layers`，由 `Loader.Load` 在加载完成后跑一次）：

- **键必须加引号**：写 `"Vunac.X" = [...]`。裸 dotted key（`Vunac.X = [...]`）
  会被 TOML 解成嵌套表，报 `PKG_LayerKeyMustBeQuoted`。
- **模块属于所有匹配它的层前缀**：`Vunac.Base.Loc` 同时属于 `Vunac`
  与 `Vunac.Base`。
- **import 合法判据**：模块 `m` 可以 import `t`，当且仅当对每个匹配 `m` 的已声明层 `L`，
  `t` 落在 `L` 自己的子树，或落在 `closure(L.uses)` 中某个层的子树。
- **未写的层不约束**；不存在恒允许的特殊层。
- **依赖包的模块恒放行**：跨包方向由 `[export]` 与依赖包自己的 `[layers]` 管。
- 只看**直接 import 边**；入口 `Apps.Main` 与 app 模块是普通模块，同样参与检查（未声明匹配层时
  仍不约束）。
- 错误：manifest 侧 `PKG_LayerInvalidName`（层名不是合法模块前缀）、
  `PKG_LayerInvalidTarget`（值里的层名不是合法模块前缀）、`PKG_LayerKeyMustBeQuoted`、
  `PKG_LayerCycle`（层依赖成环）；import 越层报 `LD_LayerViolation`
  （消息带模块名、目标模块与两侧层名）。
- 与 `checks.ir-boundary` 的分工：**方向**由 `[layers]` 管；脚本只保留「必须 import 某模块」
  的正向断言与 IR 形状断言。

## 构建确定性与增量

- **确定性**：同一源码 + 同一编译器产出的文本产物（native 的 `.s` 文件集 / wasm 的
  `main.wat`）、`build.sh`、`build-id` 与 `build-meta.json` 逐字节一致，产物不含绝对路径
  或时间戳（测试对两次 `pack --out` 做逐字节 diff）。
- **build meta**：`build` 链接成功后写 `<out>/build-meta.json`（`compile` 与
  `pack --no-compile` 不写，避免污染自举链的产物快照与发布审计）。字段：`schema`（当前 4）、
  `compiler`、`package`、`entry`、`linked`、`target`、`opt`（`--opt` 级别）、`wasmOpt`
  （`--wasm-opt` 级别）、`closure`、`manifest`、`sources`（模块名 → 内容哈希）、
  `dependencies`（依赖包名 → 闭包哈希）。`compiler` 是**二进制身份**（`cache-tag`，见
  [cache.md](../compiler/cache.md)），同版本不同二进制不会判新鲜；`target` / `wasmOpt`
  让 native 与 wasm 共用的 `.output` 不会互相误判；`sources` / `dependencies`
  按模块名 / 包名排序，闭包摘要与 JSON 不依赖宿主目录枚举顺序。同哈希 + 二进制存在时
  `build` 直接打印 `up to date:` 跳过。
- **按内容哈希增量（在链接脚本层）**：生成的 `build.sh` 把每个 `.s` 逐文件 `cc -c` 到
  `build/`，用 `cksum` 内容哈希与上回的 `build/<单元>.hash` 比对，相同就复用
  `build/<单元>.o`，只重编变化的单元，再按生成的文件列表固定对象顺序链接。判据不用
  mtime，所以 checkout / 复制不会造成全量重编；改一个模块只重编它自己（链接总要做）。
  脚本只需 POSIX sh + `cksum` + `cc`（Nix stdenv 与常规 coreutils 环境都有）。
- **hermetic 边界**：确定性 / 哈希 / 增量由 vuna 保证；**完全 hermetic 的固定工具链由 Nix
  构建承担**。本地 `vuna pack` 仍调用宿主 `cc`；`--no-compile` 只产源码。
- **workspace 单元**：`check` 是所有成员的检查单元；`build` 是全部可执行成员的构建单元
  （库成员 check + skip），`--package` 可只建一个包。
- 每个命令都必须显式书写（没有「无子命令 = compile」的回退）；所有编译命令都走 DT 精化 +
  擦除代码生成，纯测试求值总是 DT 精化 + 核心求值。产物统一按模块切分：native 每个模块一个
  `.s`（另有运行时 `runtime.s`），wasm 是单个 `main.wat`；自举链每一跳用
  `pack --target native --out` 产出 `.s` + `build.sh` 并链接，发布审计的 `.s` 就是同一次 pack
  的产物（见 [bootstrap.md](../compiler/bootstrap.md)）。

## 效应边界（无 manifest 门控）

- 没有 manifest 级能力 / 特权 / 信任机制：`vuna.toml` 没有 `[capabilities]` / `[trust]` /
  `[privileged]`，`[package]` 只接受 `name`。任何包（含 ad-hoc 文件）都可以直接调用 `prim_*`。
- 效果原语是隐藏名 `@vuna@prim_eff_*` / `@vuna@host@*`，只由 base 的 Eff handler 与编译器 /
  工具链内部使用；`@vuna@` 名字只对第一方包放行，判据是包归属（伪造 `lib/Base/X.vuna` 不受
  信）。没有包级原语白名单、宿主模块 import 门控、`unsafe` 审计或 `REPL --privileged`。
- **用户面唯一入口**：`Base.Effect.*` 的标签 + handler（入口执行点 `runPure : Eff [] a -> a`）；
  唯一动作类型是 `Eff r a`，入口 `main : Eff r a`（内建宿主标签由 entry 预装 handler），核心
  求值路径不执行运行时效应。宿主层使用点见 [effects.md](../language/effects.md)。

## 项目内包 store

### 哈希命名与输入面

| 名称                        | 输入                                                                                                                                    | 用途                                                                                                          | 何时变                           |
| --------------------------- | --------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------- | -------------------------------- |
| **内容摘要** `contentHash`  | `vuna.toml` + `lib/**/*.vuna` + `apps/**/*.vuna`（迁移窗口内还有 `app/**/*.vuna`）+ `tests/**/*.vuna` 的 `(相对路径, 字节)`，按路径升序 | 不可变源的完整性校验（manifest 的 `hash`）、包对象地址                                                        | 任何文件字节变化（含注释、测试） |
| **语义身份** `identityHash` | 包名 + `[export]` + 各依赖的 `(别名, 摘要)` + 每个文件的 `(路径, 内容摘要)`                                                             | 分发/pin 身份：manifest `identity`、registry 条目、`vuna deps pin` 写回、fetch/check 校验；**不参与缓存失效** | 声明面或任何源码语义变化         |

规范编码在 `Vunac.Frontend.Canonical.Pkg`（codec `pkg-source 1`，原子文法同
`Base.Encoding`：`#tag;` / `i<n>;` / `s<len>:<bytes>` / `b0|b1` / `[<n>:…]`）。
roundtrip 自检：`cli/steps_native/64_infra` 的 `pkg-canon-rt` / `pkg-identity-rt`。

**`path` 依赖不写摘要**：`path` 是工作树共变的可变输入，正确性由
「源内容哈希 → 模块接口哈希 → 依赖接口哈希链」保证；把摘要写进 manifest 会让每次改
依赖源码都要改上游 manifest，把「完整性」错配到「日常开发」。`git` / `url` 是不可变源，
必须带 `hash`。依赖身份由依赖根的**源码闭包 + manifest** 现场算
（`manifest:<toml 摘要>:<根源闭包摘要>`，见 [cache.md](../compiler/cache.md)），不读独立身份对象；
依赖源码变化（含注释）会让依赖方多一次 miss，但不会假命中。

### 布局

```text
<项目根>/.vuna/packages/        # 项目根 = 最近带 [workspace] 的目录；没有则包目录自身
  objects/pkg/<64hex>           # 包对象：`pkg-source 1` 载荷 + Store framing，地址 = 内容摘要
  pkgs/<64hex>/                 # 物化视图（可删可重建）：文件树 + .origin + .complete（提交点）
  tmp/                          # 取包中转（git clone 等）
```

- **项目内物化**：git / url 依赖只落在发起项目自己的 `.vuna/packages`，没有跨项目共享根，
  也没有 `roots/` 与跨项目 GC。
- **对象是唯一真源**：内容摘要即对象地址；写用 `Base.Effect.Fs` 的 `fsWriteFileAtomic`
  （`WriteFileAtomic`；handler 内部是 `@vuna@host@tryWriteFileAtomic` + 状态槽）。
- **`.origin` = 出处记录**：物化视图里每行一个 `depSourceText`（`git:<url>@<rev>` /
  `url:<u>`），由 fetch / pin 在写 `.complete` **之前**追加。`.complete` 是提交点，
  因此「视图完整 ⇒ 出处已记录」。
- **物化视图可丢弃**：读前校验 `.complete`，缺失/不符就重建；并发重复物化幂等。
- framing 复用 `Vunac.Base.Store`，但 tag **不含编译器指纹**（`pkg-source/1`）：
  包对象只是源码字节，跨编译器版本复用。
- `.vuna/packages` 与编译器包状态 `.vuna/<core>/elab` 同级但互不影响：`deps clean` 只清
  `packages/`，从不碰精化单元。

### 获取（`vuna deps fetch`）

```console
vuna deps fetch [--locked] [DIR]
```

| 源                     | 行为                                                                                                                                                                                                                   |
| ---------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `path`                 | 不复制、不物化；声明了 `hash` 就校验（不符报 `PKG_HashMismatch`），声明了 `identity` 就校验语义身份（不符报 `PKG_IdentityMismatch`）；没写则打印当前摘要                                                               |
| `git` + `rev` + `hash` | 已物化且声明来源在 `.origin` 里 ⇒ `cached`（缓存命中也会复验 `identity`）；来源没登记 ⇒ 重新克隆并校验（摘要一致就登记出处）；否则克隆到 `tmp/` → checkout `rev` → 收集内容 → 校验摘要/身份 → 写对象 + 物化 + 登记出处 |
| `url` + `hash`         | URL 直指 **`pkg-source 1` 对象文件**（不是 tar/压缩包；vuna 没有解压原语），下载后按 framing + 内容地址校验；声明 `identity` 时物化后复验；缓存命中的出处规则同上                                                      |

- **只有 fetch 联网**：`check` / `build` / `test` 只读项目内物化视图，缺对象报
  `PKG_NotMaterialized`（消息里带 `vuna deps fetch` 提示），绝不隐式取包。
- `--locked`：不联网，只检查项目内视图是否已物化；缺失即失败。
- 传输外置给宿主：`git`（clone/checkout）与 `curl`（URL 下载）。语言内只有裸 TCP 原语，
  **不实现 TLS**；HTTPS 由宿主工具的证书栈承担。
- 摘要不符时**不写对象、不物化**：说明源被改写或声明过期，需人工确认后用正确摘要重写。
- **出处也是身份**：`hash` 只固定内容，没证明这份内容来自 manifest 写的那条来源。声明的
  `git:<url>@<rev>` / `url:<u>` 必须出现在 `.origin` 里，否则报 `PKG_ProvenanceMismatch`
  （`--locked` 不联网，所以直接失败；不带 `--locked` 的 fetch 会从声明的源重取，
  摘要一致就把来源登记进 `.origin`）。
- `vuna deps pin` 对 git 依赖同时写 `hash`（完整性）与 `identity`（语义身份）；缓存命中路径
  也复验 `identity`，所以改错身份不会因项目内已物化而被放过。

### 解析与失败模式

`Vunac.Frontend.Packages.Pkg` 的依赖定位：

```text
DepPath rel      → <包目录>/<rel>
DepGit/DepUrl    → <项目根>/.vuna/packages/pkgs/<normalizeHash hash>   （校验 .complete）
```

项目根取「最近的 `[workspace]` 目录」，没有则取包目录自身；同一 workspace 的成员共享一份
`.vuna/packages`。路径依赖如果指向 workspace 外，仍以入口项目的根为准。

- 缺失/损坏 ⇒ `PKG_NotMaterialized`；hash 不符（path 显式锁定时）⇒ `PKG_HashMismatch`；
  声明的来源不在 `.origin` 里 ⇒ `PKG_ProvenanceMismatch`（`vuna deps fetch` 可修复：
  它从声明的源取一次，内容摘要一致就登记出处）。
- **包名唯一性不变**：一个依赖图内同名包只能出现一次（无版本号）；需要多版本只能改名/分叉。
- 只读源码树（Nix 沙箱）：fetch 失败，已物化的 `.vuna/packages` 可直接 build；Nix 构建应把
  预物化目录作为源码输入的一部分，而不是在构建里联网。手工预物化的视图也要写 `.origin`
  （每行一个 `depSourceText`，见布局一节），否则 check 报 `PKG_ProvenanceMismatch`。
  包状态（精化 / IR / native 单元）跟着包目录可写性走：只读包目录默认落用户缓存
  `$XDG_CACHE_HOME/vuna/pkg-state`，沙箱里用 `VUNA_PKG_STATE` 显式固定（见
  [../compiler/cache.md](../compiler/cache.md)「包状态与项目内包对象」）。

### 清理

```console
vuna deps clean [--dry-run] [DIR]        # 清当前项目的包对象族（objects/pkg + pkgs + tmp）
vuna deps prune [--dry-run] [DIR]        # 只删当前 workspace 依赖声明之外的包对象
```

`DIR` 默认 `.`，须是包根（有 `vuna.toml`）或 workspace 根；项目根按上节规则确定。
`prune` 从项目根（含成员）收集引用集，manifest 缺失或解析失败直接报错退出，不把空
引用集当成「没有依赖」；没有跨项目 roots。删掉对象只造成一次重新取包，不影响正确性。
编译器包状态（`.vuna/elab`）不在清理范围内。

### 静态索引与 `vuna deps add`

索引是**可选**的便利层：`name [@version] → (源, hash, identity?)`。`identity` 可选，
写回 manifest 后由 fetch/check 校验语义身份（内容完整性仍只由 `hash` 负责）。

```toml
# index/<name>.toml（[releases."<version>"] 用引号段名）
[package]
name = "greet"

[releases."1.2.0"]
git = "https://..."        # 或 url = "..."（pkg-source 对象文件）
rev = "<commit>"
hash = "sha256:<64hex>"
identity = "sha256:<64hex>"   # 可选；写回依赖声明并在 fetch/check 校验
```

包 manifest 里声明索引位置：

```toml
[registry]
index = "../registry"      # 目录 / file:// / http(s)://（后者由宿主 curl 取一次）
```

```console
vuna deps add greet@1.2.0 [DIR] [--dry-run] [--no-fetch]
```

- 无版本时取索引里的**最后一个**发布；版本精确匹配；版本不存在报可读错误（退出码 2）。
- 写回 `[dependencies]` 段的内联表行：同名行替换，否则段末追加；子表形式不猜、报错让
  用户手改。
- 默认随后 `vuna deps fetch`（命中 `cached` 不重复取）；`--no-fetch` 只改 manifest，
  `--dry-run` 只打印。
- **索引不可信**：写回的永远是摘要（+ 可选身份），之后 fetch/check 只认摘要；索引里的
  `identity` 与取到的包不符时 fetch 失败（`PKG_IdentityMismatch`），不会静默写回。

### 已知边界

- **无版本号 / 无 lockfile**：manifest 即锁文件；`path` 依赖不锁定。
- **无跨项目共享**：同一 git 依赖在不同项目各存一份；删掉项目 `.vuna/packages` 即回到未物化。
- **无 registry 服务器**：静态索引（`name → version → (源, hash, identity?)`）是可选便利层，
  不是真源；包名只是本地别名，不需要全局唯一命名。
- **分发真实性是显式非目标**：不提供签名、撤销、透明日志或账户；`hash` 只保证内容
  完整，来源可信性由用户选择的 URL 决定。
- **`url` 只接受 `pkg-source 1` 对象文件**：不引入 tar/zip 解压原语；GitHub release 归档
  需先由宿主解包并重新发布为对象文件。
- **静态索引单根**：只有 `[registry].index` 一个入口；多源/优先级/镜像/撤销列表不做。
- **git/curl 由宿主提供**：缺失时是宿主错误（与 `vuna pack` 依赖 `cc` 同级）。
- **导出面**：`Frontend.Canonical.Pkg` / `Frontend.Packages.Content` 在
  `packages/compiler/vunac/vuna.toml` 的 `[export]` 列表里，跨包（如
  `cli/steps_native/64_infra` 的夹具）可直接 import。

回归由 `vuna test` 的包管理 case（`cli/steps_native/67`–`70`、`81`、`64`）覆盖，
`vuna test --all --list` 可列出全部 case。

## 命名契约

**包拥有唯一模块根**：模块名由路径决定，每个包把自己的 `[export].modules` 放在自己的根下，
跨包只经依赖包的根引用；一个模块名只属于一个包（层包可共享顶层前缀，如 `Vunac.Frontend.*`
在 `vunac-frontend`）。目录与成员清单以 `vuna.toml` 为准，不在文档里手写。

**模块命名**：模块名 = 主类型名或明确角色（`List` / `Maybe` / `Render` / `Codec` / `Load`）；
数据叶子可用 `Model` / `Types`，只放数据定义；禁止 `Common` / `Aux` / `Support` / `Util` /
`Misc`；门面取主类型或包根；模块名必须覆盖其主要导出（加载主体不叫 `Flatten`，包内容不叫
`Source`）。`Core` 恒注入，`Base` 必须显式 `import Base`。

**类型命名**：闭合集合用 enum + `deriving (Enumerate)`，消费点穷尽匹配；错误码载荷统一
`*Error`；跨包核心类型必须加限定，禁止裸 `HostOp` / `Frame` / `Project` / `Spec` / `Registry`
在不同包指不同东西（重名按所属包或领域加前缀）。

**命令插件三段式**：`<Root>.Cli`（命令分发）、`<Root>.Spec`（命令表）、`<Root>.Plugin`
（describe / dispatch 注册，插件入口的唯一名字）。产品工具链没有独立插件根，命令面在
`Vuna.Toolchain.Commands` 与 `Vuna.Toolchain.Wiring`。

改名时在同一 PR 内更新本页与目录图；模块清单与行数以 `vuna-dev map` 为准。

## 包格式速查

```toml
# 根 vuna.toml：workspace 根同时是包（可执行目标）
[package]
name = "vuna"

[workspace]
members = ["packages/compiler/vunac", "packages/shared/base"]

[dependencies]
vunac = "packages/compiler/vunac"
vuna-base = "packages/shared/base"
```

成员包 manifest 以 `[package]` + `[export]` 为核心（`[package]` 里只允许 `name`；其余可选段
见上文的清单）。`Base.Effect` 只是效应模块的命名空间门面，不包原语。

## 相关阅读

- 命令树、flag、退出码：[cli.md](cli.md)
- 模块解析、`Core` 自动导入与门面：[language.md](../language/language.md)、[stdlib.md](../language/stdlib-data.md)
- 对象库、接口哈希与编译器身份：[cache.md](../compiler/cache.md)
- 层约束与 IR 边界断言：[ir.md](../compiler/ir.md)
- 编译器闭包与自举锚点：[bootstrap.md](../compiler/bootstrap.md)
- 包管理测试与门禁：[testing.md](testing.md)、[verify.md](verify.md)

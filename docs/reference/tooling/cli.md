# CLI：命令面、`vuna run` 与 REPL

本页是 `vuna` 命令面的参考：命令树、flag 词汇、帮助与建议、插件发现与 describe 协议、
后端插件协议、`vuna run`、REPL 的完整语义、诊断码与退出码。子命令的领域语义在
[packages.md](packages.md)（包与 store）、[doc.md](doc.md)、[fmt.md](fmt.md)、[lint.md](lint.md)、
[lsp.md](lsp.md)、[testing.md](testing.md)；完整 flag 以 `vuna help` 为准。

## 命令面的分层

入口 `Vuna.Cli`（发现 / 帮助 / 路由）只带 `help` / `version`；产品命令表
`Vuna.Toolchain.Commands` 是**单一真源**（路径、分组、用法、flag 表），`Vuna.Toolchain.Wiring`
做路径 → 实现接线。`Vuna.Plugin.*`（`plugin-kit`）提供纯参数解析、近邻建议、错误出口、帮助
渲染与 describe v1；`Vuna.Toolkit.Cli.Args` 是工具侧门面。

命令实现只调 `Vuna.Toolchain.Commands.parseCmdArgs`：flag 表与未知 flag 校验不会各写一份。
新增命令 = 命令表一条 + Registry 一条，
`packages/tools/cli/tests/cases/14_cli_*/case.toml` 逐条跑 `vuna help <path>` 与分组命令，漏
接线会红。

## 插件发现

`vuna` 二进制只做发现与路由，工具实现都在 `vuna-toolchain` 进程里：

| 契约                                                  | 说明                                                                                                                                                                                                                                            |
| ----------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 搜索目录                                              | `<exeDir>` → `$VUNA_EXEC_PATH`（冒号分隔）。**不扫 `PATH`**：那里可能有别的 `vuna-*` 工具（`release-vunac` / `vunac`），不是插件                                                                                                                |
| 候选                                                  | 文件名 `vuna-<domain>`（无点、非 `vuna` 自身）                                                                                                                                                                                                  |
| `vuna-<domain> --vuna-describe`                       | 打印命令表（stdout）                                                                                                                                                                                                                            |
| `vuna-<domain> --vuna-describe FILE`                  | 把命令表写到 FILE（入口用这个形态收集，子进程 stdout/stderr 被丢弃）                                                                                                                                                                            |
| 路由                                                  | `vuna <path> ...` 原样把 argv 交给拥有该路径的插件；stdio 继承、退出码透传                                                                                                                                                                      |
| 终止信号                                              | 收到 TERM / HUP / QUIT / INT 时先转给在跑的插件子进程、再按原信号退出（INT 先发 INT，其余先发 TERM；宽限 0.5 s 后 KILL）。Ctrl-C 停掉整棵命令树（exit 130），不会让插件循环接着跑下一项。子进程不进新进程组，杀路由层不会留下仍在监听的孤儿插件 |
| `vuna-<domain> --vuna-describe` 的 `req\t<domain>` 行 | 声明的依赖域；未满足（没有提供该域的插件）时整个插件被丢弃                                                                                                                                                                                      |
| 缺失                                                  | 插件不在 → 它的命令从帮助里消失，调用报 exit 2；入口其余功能不受影响                                                                                                                                                                            |

插件集合（默认安装）：

| 插件               | 域            | 提供                                                                                                                                                                                        |
| ------------------ | ------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `vuna-toolchain`   | `toolchain`   | run / doc / deps                                                                                                                                                                            |
| `vuna-fmt`         | `fmt`         | fmt                                                                                                                                                                                         |
| `vuna-lint`        | `lint`        | lint                                                                                                                                                                                        |
| `vuna-lsp`         | `lsp`         | lsp                                                                                                                                                                                         |
| `vuna-repl`        | `repl`        | repl                                                                                                                                                                                        |
| `vuna-test`        | `test`        | test                                                                                                                                                                                        |
| `vuna-cost`        | `cost`        | cost report / analyze / frontier / check / recompute                                                                                                                                        |
| `vunac`            | `compiler`    | check / build / pack / compile；裸 flag（未知 flag 提示）也转给它（已删 flag 提示的真源）                                                                                                   |
| `vuna-dev`         | `dev`         | 仓库专用的 `vuna-dev …`（obs / errors gen / ir dump / `verify list\|validate\|plan\|run`；`map`/`api`/`errors` 共用 `Vuna.Toolchain.Inspect.*`）；独立包 `packages/tools/dev`，不随产品安装 |
| `vuna-target-wasm` | `target-wasm` | `--target wasm` 的后端：读 IR 编码、写 `main.wat` + 能力告警                                                                                                                                |

`--target native` 在 `vunac` 进程内完成（`Vuna.Target.Native.Module` + `Render.renderFiles`），
没有独立插件、也不编码 IR；native 的 IR 调试入口是 `packages/compiler/vunac/apps/Debug/NativeIr.vuna`
（构建为 `src-vuna-native-ir`，见 [debugging.md](debugging.md)）。
`vunac` 是编译器包的唯一入口；产品安装的 `bin/vunac` 是自举锚点二进制（`release-vunac`），
native 编译器（`src-vunac`）是同一个入口由锚点编当前源码得到的产物。

describe v1 是行式 TAB 分隔文本（见 `Vuna.Plugin.Describe`）：首行 `vuna-plugin 1 cli <domain>`，
其余行是 `cmd` / `flag` / `note`。`summary` 与 `synopsis` 放在最后，正文里的空格与 `|` 无需转义。

`nix` 侧把入口与工具链装进同一个 `$out/bin`，因此 `nix profile install` / `systemPackages`
合并 bin 目录后 `vuna <cmd>` 直接可用；`VUNA_EXEC_PATH` 用于 Bin 目录不共享的安装方式。

## 后端插件协议（`vuna-target-wasm`）

`--target native` 在编译器进程内完成，不走插件协议。wasm 是独立进程插件：编译器把
DT 检查 + Lowering 后的 IR 编码成字节（`Vuna.Ir.Codec.encodeProgram`），再以子进程调用：

```console
vuna-target-wasm --ir FILE --out DIR [--print] [--diag FILE] [--files FILE]
```

- `--ir`：`Vuna.Ir.Codec` 的载荷；`--out`：输出目录；
- `--diag`：诊断回传（`Vunac.Base.Diagnostic.Codec` 编码；错误与非阻塞告警都走它）；
- `--files`：产物清单（每行一个相对路径，编译器据此生成构建脚本）；
- 退出码：`0` 成功（诊断可为 warning）、`2` 后端拒绝（诊断已写回）、`3` 载荷无效。

发现规则与命令插件相同（`<exeDir>` → `$VUNA_EXEC_PATH`）：缺插件时 `--target wasm`
报 `target backend plugin ... is not installed`，不静默回落到其它后端。

产物不缓存：每次 `compile` / `pack` 都重新跑代码生成，IR 只经临时文件传给 wasm 子进程，
不落对象库；插件写出的文件表与诊断直接消费。见 [cache.md](../compiler/cache.md) 的域表。

插件调用有超时：默认 300s（`VUNA_PLUGIN_TIMEOUT_SECS` 覆盖，允许小数、`0` = 关闭；负数 / 非数字
回落默认），驱动用 `timeout -s KILL` 包住插件进程；到点插件被杀、命令以「timed out after Ns」
失败，不会静默挂住。`timeout` 不在 PATH 时退回无超时调用（与 `vuna test` 同一降级口径）。

## 命令树

```text
vuna check [--fix] [--lib|--app|--tests|--all] ...  检查（默认 --lib；--fix 应用可安全自动修复的 warning suggestion）
vuna build|compile ...              构建 Core 库 / 编译到目录（flag 由编译器包解析）
vuna pack ...                       构建可执行产物（codegen + build.sh + 链接；--app-name 选 app，--entry 指定一次性文件入口）
vuna run [--app-name NAME] [DIR] [-- ARG]...  构建并运行包入口（默认 app 或唯一 app）
vuna test [DIR]                     family + 包内模块 case（--case 选模块 case 内部 case）
vuna fmt [--check] [PATH]...
vuna lint [--fix] [--format FORMAT] [PATH]...

vuna doc [--check] [--package NAME] [DIR [OUT]]

vuna deps add <name>[@<version>] [DIR]
vuna deps fetch [--locked] [DIR]
vuna deps pin [DIR]
vuna deps clean [--dry-run] [DIR]
vuna deps prune [--dry-run] [DIR]

vuna cost report|analyze|frontier|check|recompute [...]

vuna repl [--history PATH] [FILE|DIR|MODULE]
vuna lsp [--stdio]

vuna version | -V | --version
vuna help [<command>...]
```

`version` 输出完整版本号：release 是 `<VERSION>`，local 额外带 `.local.<短 sha>[-dirty]`。
`<VERSION>` 来自仓库根 `vuna.toml` 的 `[workspace] version`（唯一真源）；版本串不编码
源码身份，产物的身份看 `build-id` 与 git 提交。

完整串写在二进制旁的 `build-version`（与 `bin/`、`build-id` 同级），由产品捆绑包与
`src-vunac` 写入；单独安装的库包/插件没有这个文件时回退编译期的版本号。

`vuna check` 的检查面：`--lib`（默认，库面）、`--app`（`apps/Main.vuna` 入口）、`--tests`
（`tests/` 下的全部模块，不只用例——`tests/Support/` 这类支持模块也算；测试上下文）、
`--all`（三者全开）；多个 flag 可叠加，例如 `--lib --app` 只查库面 + 入口。没有 `[export]`
也没有 `lib/` 的纯入口包在未给 scope flag 时回退到 `--app`。

`check --tests` 在测试文件 ≥ 20 个时先按 lib 面把接口落盘，再逐文件增量精化（更少的文件预热
反而更贵）。文件 ≥ 8 个时按 import 闭包装箱做进程分片，片数默认按核数、`VUNA_CHECK_SHARDS=N`
覆盖（`0` / `1` = 不分片）；分片只读接口、按片序拼 stdout，输出顺序与是否分片无关。

`vuna-dev`（仓库专用，默认帮助只列一行入口）：

```text
vuna-dev verify run|plan [...]        仓库门禁入口（需要 VUNA_DEV）
vuna-dev map find|impact <M>          源码符号索引；vuna-dev api <Module.name> 模块签名面
vuna-dev errors list|explain|gen      错误码查询 / 生成；vuna-dev changed 按 diff 算受影响包
vuna-dev env list                    环境变量名单（名字来自 Vunac.Base.EnvVar）
vuna-dev macro FILE | ir dump DIR | obs run|summarize|validate|convert
```

顶层只放用户在自己项目上跑的命令；conformance 词汇、自采样与错误码生成只对 vuna 仓库成立。
边界由 `checks/lib/product-boundary.sh` 守卫（产品侧不得 import `Vuna.Dev.Cli`）。

## flag 词汇

| 词汇                                                                                  | 含义                                                                                                                                                                                                                                                                                                                                                                                         |
| ------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `--check`                                                                             | 只报告不改盘（`fmt` / `doc`）                                                                                                                                                                                                                                                                                                                                                                |
| `--fix` + `--dry-run`                                                                 | 应用 / 预览自动修复（`lint`）；`check --fix` 只应用 warning 的 machine-applicable suggestion（当前：未使用 import）                                                                                                                                                                                                                                                                          |
| `--json`                                                                              | 单行 JSON 输出（`lint --format json`、`map search`、`errors`、`dev obs summarize`）                                                                                                                                                                                                                                                                                                          |
| `--format text\|json\|github\|sarif`                                                  | 诊断渲染格式（`lint`）                                                                                                                                                                                                                                                                                                                                                                       |
| `--jobs auto\|N`                                                                      | 并行度（`test`；`vuna test <pkg>` 缺省 1，`--all` 未给出时用 `[test].jobs` 再探测可用核，`auto` 强制探测）。N > 1 时起 N 个子进程（各跑一份 `--shard`，各用自己的 `--cache-dir/worker-<i>`），缺省 / `auto` 封顶 8；`VUNA_TEST_WORKERS=0` 关掉 worker。`--json` / `--list` / `--inventory` / `--explain` / `--audit` / `--fail-fast` / `--watch` / `--last-failed` / 显式 `--shard` 走单进程 |
| `--timeout SECS`                                                                      | 单个 case 预算的上限（`test`；更紧的 family `timeout` 仍生效；模块 case 只约束运行，wrapper 构建另有构建预算）                                                                                                                                                                                                                                                                               |
| `--shard i/N`                                                                         | 把选中 case 按耗时均分成 N 份、只跑第 i 份（`test`；CI 并行分片）                                                                                                                                                                                                                                                                                                                            |
| `--filter` / `--select` / `--ignore` / `--only` / `--cost` / `--matrix` / `--backend` | 可重复筛选（按命令声明）                                                                                                                                                                                                                                                                                                                                                                     |
| `--lib` / `--app` / `--tests` / `--all`                                               | `check` 的检查面（默认 `--lib`；多个可叠加，`--all` = 三者全开）                                                                                                                                                                                                                                                                                                                             |
| `--app-name NAME`                                                                     | 多入口包选 app（匹配 app 名或产物名；`check` / `build` / `pack` / `compile` / `run`）                                                                                                                                                                                                                                                                                                        |
| `--release`                                                                           | 发布构建；只对构建类命令合法                                                                                                                                                                                                                                                                                                                                                                 |
| `--explain`                                                                           | 逐模块输出 `hit` / `stale:<原因>`（`check` / `build` / `pack`；文本格式）                                                                                                                                                                                                                                                                                                                    |
| `--opt 0..3`                                                                          | vuna 侧 IR 优化级别（`compile` / `build` / `pack` / `run`；默认 2 = 既有链，见 [pipeline.md](../compiler/pipeline.md)「优化级别与作用域」）                                                                                                                                                                                                                                                  |
| `--obs-sample`                                                                        | 归因构建（`compile` / `build` / `pack`）：native 产物在分配入口按当前定义计数，退出时打印 `alloc <定义>=<次数>`；只用于 `bench/run.sh --alloc-top`，默认关                                                                                                                                                                                                                                   |
| `--wasm-opt 0..3`                                                                     | wasm 产物的 binaryen 优化级别（只对 `pack` 合法；默认 3，`0` = 只汇编不优化）                                                                                                                                                                                                                                                                                                                |

**没有第二条全局旗标通路**：每条命令在命令表里声明自己接受的 flag；不属于该命令的
flag 是 exit 2 的用法错误（附带最近候选建议）。运行时观测与日志只认环境变量
（`VUNA_OBS*` / `VUNA_LOG*`，见 [observability.md](observability.md) / [logging.md](logging.md)）。

## 帮助与建议

- `vuna help`：按分组列出顶层命令（核心循环 / 文档与导航 / 依赖与缓存 / 交互与服务 /
  帮助与版本 / 开发与维护）。
- `vuna help <command>...` 与 `vuna <command> --help`：同一条命令的完整用法
  （`usage:` / `commands:` / `options:` / `notes:`）。
- `--` 之后的 `--help` 不触发帮助（`vuna run pkg -- --help` 透传给子进程）。
- 未知命令 / flag 给最近候选：`did you mean \`check\`?`、`did you mean \`--fix\`?`。
- 已改名的旧入口给迁移提示而不是静默失败：`explain` / `gen-errors` / `fetch` / `add` /
  `pin` / `clean`，以及旧的模式 flag（`test --suite`、`map --find`、
  `map --impact`、`map --modules`、`repl --listen`、`repl --client`）。
- 编译器命令（`check` / `build` / `pack` / `compile`）的详细 flag 帮助转发编译器用法文本
  （`Vunac.Driver.CompilerCli.compilerUsageLines`），不在 CLI 层重复一份。

## `vuna run`

`vuna run [DIR] [--package NAME] [--no-build] [--release] [--opt N] [--target native|wasm] [--out DIR]
[--cpus auto|0|N] [--mem-limit SIZE] [--timeout SECS] [-- ARGS...]`：

in-process 走与 `vuna pack` 同一条增量构建，然后执行 `<包目录>/.output/bin/<包名>`；`--out DIR`
时构建到 `DIR/` 并从该处执行（相对 DIR 按调用方 cwd 解析），`--no-build` 直接使用现有产物；
`--target wasm` 用仓库自带的 Node/V8 宿主执行 `<OUT>/main.wasm`（`wasm-host/run.mjs`，
preopen 根 = 包目录；宿主路径按 `VUNA_WASM_RUNNER` → `<vuna>/../share/vuna/wasm-host` →
仓库 `<exe>/../../wasm-host` → `<cwd>/wasm-host` 解析，Node 必须在 PATH 里），
`--target native` 执行 `<OUT>/bin/<包名>`；
未知 target 与 `pack` 一样是用法的错（exit 2）。`--` 之后的参数原样透传，子进程退出码原样返回。
目标包选择：`--package` → 可执行的 workspace 根包 → 唯一的可执行成员（虚拟根没有根包，直接
从成员里选）→ 否则列出候选并 exit 2；库包 / 缺产物 / 构建失败都给出可操作错误。实现入口
`Vuna.Toolchain.Run.runRun`。

资源限制 flag 只是**启动方式**，不进产物、不改生成的汇编：

- `--mem-limit SIZE`（`512K` / `512M` / `512G` / 字节数）与 `--cpus auto|0|N` 只对
  `--target native` 生效（其他目标报用法错），分别转成子进程的
  `VUNA_NATIVE_MEM_LIMIT_BYTES` / `VUNA_NATIVE_CPUS`（语义见 [native 运行时](../backends/index.md)）；
- `--timeout SECS` 对**所有**目标额外包一层 coreutils `timeout -s TERM -k 5`（硬兜底），
  同时（native）设置 `VUNA_NATIVE_TIMEOUT_MS`，让产物自己报
  `vuna: runtime error: timeout exceeded` + exit 2。

## REPL

`vuna repl [FILE|DIR|MODULE]`，实现入口 `Vuna.Repl.runRepl`；行编辑在 `Vuna.Repl.Edit` /
终端层在 `Vuna.Repl.Term`。工具链模块都不进编译器闭包。

**启动上下文**按「最近的 `vuna.toml`」决定：包目录 → 包上下文；虚拟 workspace 根（只有
`[workspace]`）→ workspace 上下文（模块根 = 各成员的 `lib`，按各自 `[export]` 限制，
没有单一包身份）；没有 manifest → base-only。因此仓库根可以直接 `vuna repl`，`import`
解析到全部成员包。

| 命令                                    | 行为                                                                                                                                                                                                                                                                                                                                                                                      |
| --------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `:type EXPR`                            | 精化表达式或类型表达式并打印 zonk 后的类型（类型构造子打印 kind；不求值、不执行效果；类型文本按 token 着色）                                                                                                                                                                                                                                                                              |
| `:typeinfo EXPR`                        | 主行只显示显式类型，隐式 binder 单独列出；工作区内附 docstring（别名 `:ti`）                                                                                                                                                                                                                                                                                                              |
| `:info NAME`                            | 先查 REPL 缓冲（精化后的类型），再查 `Vuna.Toolkit.Index`：全名 / kind / 签名 / 文档 / 位置                                                                                                                                                                                                                                                                                               |
| `:search [--type\|--name\|--doc] QUERY` | 复用 `vuna-dev map search` 的检索；含 `->` / `=>` 自动类型检索；最多 20 条                                                                                                                                                                                                                                                                                                                |
| `:load TARGET`                          | 见下方加载矩阵；成功才改变状态，失败保持缓冲                                                                                                                                                                                                                                                                                                                                              |
| `:reload`                               | 上次是文件则重读；是模块则重新校验导入；都没有给可操作提示                                                                                                                                                                                                                                                                                                                                |
| `:browse [MODULE]`                      | 惰性构建 `Vuna.Toolkit.Index`（进程内，不落对象库）后打印模块接口；无参列出模块。会话内后续 `:browse`/`:info`/`:search` 直接用 `stateBrowseIndex` 的内存索引，不再逐条比较。索引覆盖 workspace 包与 `[dependencies]` 依赖闭包的 `lib/` 源码（按包目录去重；依赖包不扫 `apps/`）；git / url 依赖须先 `vuna deps fetch` 物化，缺 `.complete` 时索引构建报 `PKG_NotMaterialized`，不静默跳过 |
| `:defs`                                 | 缓冲区定义的名字 + zonk 后类型；`:load` 文件来源标 `(文件)`                                                                                                                                                                                                                                                                                                                               |
| `:imports`                              | 当前显式 import 行 + 恒注入的 `Core`（标「隐式自动导入」）；`Base` 需要显式 import 才会出现                                                                                                                                                                                                                                                                                               |
| `:delete NAME`                          | 删除 REPL 内定义（含同名签名块）；文件来源报错，提示改文件后 `:reload`                                                                                                                                                                                                                                                                                                                    |
| `:set …`                                | `+t/-t`（求值后打印类型）、`+s/-s`（耗时）、`editing auto\|on\|off`、`color auto\|on\|off`、`prompt TEXT`（保留尾随空格）；无参列出                                                                                                                                                                                                                                                       |
| `:history` / `:again N`                 | 编号列出历史 / 把第 N 条完整输入重新提交（命令与定义都可以）                                                                                                                                                                                                                                                                                                                              |
| `:! CMD`                                | `sh -c` 执行；非 0 打印退出码                                                                                                                                                                                                                                                                                                                                                             |
| `:abandon`                              | 放弃当前待续输入 / `:{ ... :}` 块                                                                                                                                                                                                                                                                                                                                                         |
| `:{` … `:}`                             | 多行块输入：原样收集、块内空行保留、提交前去掉公共缩进                                                                                                                                                                                                                                                                                                                                    |
| `:reset` / `:quit` / `:help`            | `:reset` 清缓冲与加载目标（保留设置/历史）；`:quit` 同 Ctrl-D                                                                                                                                                                                                                                                                                                                             |

**名字作用域**：REPL 与普通源文件共用同一套 Loader 语义——`Core` 恒自动可见
（`:imports` 会标为隐式，显式 `import Core` 时不再重复）；`Base` 必须显式 `import Base`；
`:type` 直接走表达式精化，而导入模块的类型名与本地 `data` 名一样可以作为项，所以
`:type Maybe` 打印 kind（`Maybe : (a : Type) -> Type`）、`:type Maybe Int` 打印 `Type`；
限定名需先 import（`:load Base.Data.Maybe` 后 `:type Base.Data.Maybe.Maybe`）。裸运算符会按值形式自动补括号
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

**效果表达式**：顶层类型是 `Eff r a` 的表达式编译成可执行文件运行（native 代码生成出 `.s`
文件集 + `build.sh`，链接出产物后执行），效果输出直接到终端、按进程退出码判定，因此需要
PATH 里有 `cc`。入口源码在私有临时目录构建（不落对象库、无跨 run 产物缓存）。Nil 行可以直接
求值；行里带标签时要先定义成带显式签名的值（`prog : Eff [ConsoleOp] Int`，再求值 `prog`），REPL
用源码里的签名合成入口。包上下文取最近 `vuna.toml` 的本地依赖闭包（不在包内时 base-only）。

内部的 `VUNA_EFFECT_TARGET=native`（缺省 `native`）只给夹具 / 排障用，产品面没有
`--target`：走私有临时目录构建 + `cc` 链接，未知值明确报错、不静默回落。

**加载矩阵**（`:load` 与 CLI 位置参数同一套解析）：

| 目标                                                    | 行为                                                       | 输出片段                   |
| ------------------------------------------------------- | ---------------------------------------------------------- | -------------------------- |
| `path/to/entry.vuna`                                    | 整段源码替换 imports/defs                                  | `已加载 …（N 个定义）`     |
| `path/to/module.vuna`（含 `module` 头）                 | 拒绝，提示用模块名                                         | `是模块文件`               |
| `Base.Data.Nat`（模块名）                               | 立即校验后追加 `import`                                    | `已导入模块 Base.Data.Nat` |
| `path/to/pkg`（目录）                                   | 切换包上下文并重置缓冲/索引（保留设置/历史）               | `已切换包 …`               |
| `vuna repl FILE` / `vuna repl DIR` / `vuna repl MODULE` | 启动即加载 / 切换上下文 / 导入；加载失败报错退出（exit 2） | 同上                       |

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

## 诊断码

诊断输出带**错误码**：Elab / 代码生成为 `文件:行:列: [CODE] 消息`（无位置则略），lint 为
`路径:行:列: [CODE] 规则: 消息`。域前缀：`TC_`（精化 / 终止性 / 覆盖性）、`CG_`（代码生成 /
Driver）、`LX_` / `PS_`（词法 / 语法）、`RN_`（名字解析）、`PKG_`（清单 / 包图）、`LD_`
（Loader）、`IC_`（编译器内部错误，exit 70）、`TOOL_`（工具失败，无 span，exit 2）、`UN_`
（warning）、`LN_` / `FX_`（lint 规则与修复）。逐码说明、真源与当前全集用
`vuna-dev errors list|explain` 查（生成物 `errors.md`）。

约定：符号**语义稳定**，同语义消息共享一个符号，一个码只承载一种语义。没有「只增不删」约定：
vuna 未发布，允许删除 / 重命名码（同步目录与夹具）。

### `--explain`

`vuna check --explain` / `vuna pack --explain` 在文本输出前逐模块打印一行
`explain <包> <模块> hit|stale:<原因>`；当前原因取检查路径的判据（`no-iface` =
地址没读到接口，`reexport-dirty` = 重导出链上有脏模块）。依赖递归构建另打
`dep-build=<pkg>`。机器格式（json/sarif）下不打印，避免污染单文档通道。

### warning 与 `check --fix`

`vuna check` 的 warning（`UN_` 域）默认静默：`-W`/`--warnings` 打开显示，`--deny-warnings`
显示并把退出码提升为 1（源码检查本身仍成功）。`check` 默认只查 `--lib`；仓内门禁在 merge /
bump 跑 `vuna check --lib --app --deny-warnings .`，PR 门禁按分区跑 `vuna-typecheck-compiler` /
`vuna-typecheck-tools`（见 [verify.md](verify.md)）。warning 与 error 同级。

`vuna check --fix` 应用 warning 的 machine-applicable suggestion，放行 `UN_UnusedImport`
（删 import，独占一行时连行删除）、`UN_UnusedBinder`（binder 改名加 `_`）、
`UN_RedundantCtorBranch` / `UN_RedundantLiteralBranch` / `UN_BranchAfterCatchAll`（删不可达分支）；
每轮重新 check，最多 8 轮；有源码错误时不写盘。`UN_UnusedDefinition` 的删除建议不自动落盘
（会改动公开面）。`vuna pack` / `vuna compile` 的入口能力告警（`UN_TargetEffectUnavailable`）
走同一条显示与退出码策略；`--deny-warnings` 失败时按「编译失败不留产物」删除输出目录。
warning 只报当前检查单元自己的文件（依赖包不重复刷屏）。**warning 可能不完整**：
`-W` / `--deny-warnings`（以及 manifest `[diagnostics] warnings/deny-warnings`）会让**本包**
模块全部重新精化（依赖包仍复用模块接口），代价是该次 check 从「接口命中 ~ms」回到「本包精化
秒级」；普通 `vuna check` 不显示 warning（没有检查结果重放）。

### 代表性诊断

逐码说明由 `vuna-dev errors list|explain <CODE>` 与生成的 `errors.md` 提供（真源是各
`ErrorCatalog` 的码枚举），本文只保留域前缀。未发布阶段允许删除 / 重命名码：符号语义稳定、
同语义消息共享一个符号、一个码只承载一种语义。

## 退出码

CLI 统一使用 0 / 1 / 2 三档（`vuna run` 另透传子进程退出码）：

| 退出码 | 含义                        | 典型来源                                                                                                                                                                                                                                                                                                                                                                                  |
| ------ | --------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 0      | 成功                        | 命令完成；`--check` 无差异；lint 无 finding 且 warning 未超限；测试全过                                                                                                                                                                                                                                                                                                                   |
| 1      | 源码 / 诊断错误或查询未命中 | `check` / `build` / `pack` / `compile` 的一切失败（解析、精化、覆盖性、终止性、代码生成，以及入口路径不存在；**解析错误也是 1**）；`lint` 有 error finding 或 warning 超 `max-warnings`；`fmt --check` 有需重排文件；`doc --check` 缺 docstring；`test` 有失败；`map search` 无命中；`map find` 无命中；`check --deny-warnings` 触发提升；`dev obs summarize --baseline` 超 `--threshold` |
| 2      | 用法 / 工具错误             | 未知命令或 flag、缺值、参数个数不对；工具命令的宿主操作 / 上下文错误（`lint` / `fmt` / `test` / `doc` 的路径不存在、配置非法、非 workspace、包或依赖加载失败）；`map find` 多候选                                                                                                                                                                                                         |
| 70     | 内部编译器错误（ICE）       | 不变量破坏 / fuel 耗尽，见 [diagnostics.md](../compiler/diagnostics.md)                                                                                                                                                                                                                                                                                                                   |

约定之外：`vuna repl` 的启动目标既不存在也不是模块名时 exit 1、加载失败 exit 2；
`vuna run` 透传子进程退出码；产物运行期失败（运行时 trap / `prim_fail` / `assert` …）由运行时
报告器以 2 退出
（见 [debugging.md](debugging.md)）；`vuna-dev map search` 无命中为 1（用法 / 查询解析 /
非 workspace 仍为 2）。

## 输出约定

- stdout = 结果数据；stderr = 诊断与进度。诊断文本统一 `文件:行:列: [CODE] 消息`
  （代码生成无位置时省略 `行:列:`），由 `Base.Diagnostic.Render` 渲染。
- `--json` 是逐命令的稳定形状（`map search` 的结果数组、`errors` 的条目对象、lint 的
  findings、`dev obs summarize` 的 summary）。不是「所有命令都有
  JSON」——`check` / `build` / `pack` / `run` 的机器接口是退出码与结构化诊断通道。
- 编译器 / lint / fmt 的诊断不带颜色（不写 ANSI），因此没有 `--color`；REPL 另有
  `:set color auto|on|off`。

## 相关阅读

- 包格式、依赖声明与项目内包 store：[packages.md](packages.md)
- 测试命令与筛选 flag 的领域语义：[testing.md](testing.md)、门禁：[verify.md](verify.md)
- fmt / lint / doc / lsp：[fmt.md](fmt.md)、[lint.md](lint.md)、[doc.md](doc.md)、[lsp.md](lsp.md)
- 诊断数据模型与渲染：[diagnostics.md](../compiler/diagnostics.md)
- 观测与日志开关：[observability.md](observability.md)、[logging.md](logging.md)

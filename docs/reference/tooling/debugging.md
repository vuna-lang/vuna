# 调试：诊断片段、运行时报告与调试命令

本页覆盖开发 / 调试回路的三层支持：编译期诊断的源码片段、运行期错误报告、语言级
调试构造（`log!` / `dbgShow` / `assert` / `todo`），以及 `vuna-dev` 的 IR / 宏 / 观测命令。
文本日志规范见 [logging.md](logging.md)，结构化观测见 [observability.md](observability.md)，
诊断数据模型与错误码见 [diagnostics.md](../compiler/diagnostics.md)，命令面见 [cli.md](cli.md)。

## 编译期诊断：源码片段

`vuna check` / `compile` / `build` 的错误在原有
`<file>:<line>:<col>: [CODE] <消息>` 之后追加源码片段（结构化渲染：`Vunac.Base.Diagnostic.Render`
的 `renderShortSnippetEff` / `renderHuman`，从 label 的 span 取位置，不反解析消息文本）；
列按 UTF-8 码点换算成显示列（CJK / tab 不错位）：

```console
$ vuna check --lib --app .
error: [demo] ./apps/Main.vuna:2:8: [TC_TypeMismatch] type mismatch: expected Int, got String
  --> ./apps/Main.vuna:2:8
   |
2 | main = "boom"
   |        ^^^^^^
```

约定：

- 首行保持原样（位置 + 错误码 + 消息仍是稳定输出契约，`.err` 夹具按子串断言）；片段只是追加。
- 插入符按 span 起点 token 扫描（标识符/数字/字符串字面量/单符号），clamp 到行尾；
  tab 显示成单空格。
- **无法定位 / 文件不可读 / 行越界 / 消息含换行 → 原文返回**（行为零变化）。例如
  `error: no such file: ...` 仍是单行。
- 实现位于 compiler 包的 CLI 边界（`Driver/CompilerCli` 统一出口），Elab 等纯阶段不读盘；
  LSP 诊断仍走结构化位置，不复用本渲染。

## 运行期：运行时错误报告

失败路径（运行时 trap、`prim_fail` / `assert` / `todo`、数组越界、没被 handler 接住的
effect …）统一向 **stderr** 写一行 `vuna: runtime error: <原因>`，退出码 **2**：

```console
$ ./.output/bin/demo
vuna: runtime error: division by zero
```

- 原因文案：`prim_fail m` 直接给 `m`；`assert` 失败是 `assertion failed: <msg>`，`todo` 是
  `TODO: <msg>`；trap 用固定串（`division by zero` / `out of memory` /
  `Invalid_argument("index out of bounds")` / `unhandled effect` …）。
- 首行是稳定输出契约（`.err` 夹具按子串断言）。
- **没有位置，也没有回栈**：native 产物不注入 `#line`、不产 DWARF，报告里不带 `.vuna` 文件 /
  行，也不打印调用帧（规则见 [observability.md](observability.md)「位置信息」）。定位靠
  `log!`（见下）、`vuna-obs` 的 span / 采样，或 `gdb` 的符号级栈。
- 报告覆盖的是「进程怎么死的」：失败点一到就写 stderr 并退出，没有「哪个用户定义调用到这里」
  的记录；用户函数的调用点不在报告面上。

`assert` / `todo` 走同一条路径，只是文案不同：

```console
$ ./.output/bin/demo
vuna: runtime error: assertion failed: broken invariant
```

**边界**：`gdb` / `addr2line` 的归因受 `cc` 内联影响（gh#82），符号级栈是唯一的位置线索，
且需要未 strip 的产物。

## 语言级调试构造

`log! "level" msg` 是**门控文本日志**的内置宏（不是库函数；任何包可用，不需要 import）：
`level` 必须是 `error|warn|info|debug|trace` 字面量，`VUNA_LOG` 阈值与 `VUNA_LOG_SCOPE`
过滤都放行时才求值 `msg` 并写一行。scope 是所在模块名（入口文件取文件名），由展开期烘入；
完整规范（级别、过滤、`VUNA_LOG_FORMAT`、JSONL、关闭路径成本）见 [logging.md](logging.md)。

要**结构化**事件（span / 计数 / 采样 / 可换算到 Chrome Trace），用生态包 `vuna-obs`
（模块 `Obs`）与 `mark!` 宏，见 [observability.md](observability.md)。

| 名字      | 签名                       | 行为                                                                                                                 |
| --------- | -------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `log!`    | `String -> String -> Int`  | 门控文本日志：`VUNA_LOG` 放行时写 `<epoch-us> <LEVEL> <scope> <text>`，关闭或被 scope 过滤时实参**不求值**；返回 `0` |
| `mark!`   | `String -> Int`            | 瞬时标记事件（`ph:"i"`，`VUNA_OBS >= 1`）；实参**总会求值**                                                          |
| `dbgShow` | `DebugShow a => a -> a`    | 用 `debugShow`（默认由 `show` 派生）经 `log! "debug"` 打印后返回原值                                                 |
| `assert`  | `Bool -> String -> a -> a` | `True` 返回第三个实参；`False` 以 `assertion failed: <msg>` abort                                                    |
| `todo`    | `String -> a`              | 以 `TODO: <msg>` abort（占位）                                                                                       |

`log!` 展开为隐藏 runtime 原语（`@vuna@log@on` / `@vuna@log@emit`），`mark!` 展开为
`@vuna@obs@mark`，所以源码里没有"假纯值"；核心求值路径（`vuna test` 纯测试 / REPL 的纯
表达式）不执行 tracing / 观测（都归约为 no-op），输出只发生在 compile+run 的 runtime。

`DebugShow` 在 `Base.Class.Show` 里声明，并有一个 blanket instance `Show a => DebugShow a`，
所以**所有 `Show` 实例自动获得 `debugShow`**；需要不同调试格式的类型可另写实例。
`dbgShow` 本身在 `Base.Log`（它引用文本日志 runtime，不属于 `Core`；可经 `Base` 门面或显式
`import Base.Log` 使用）。

```console
$ cat apps/Main.vuna
import Base.Log
main : Int
main = let _ = log! "debug" "starting" in dbgShow 42
$ VUNA_LOG=debug ./.output/bin/demo
42                                   # stdout：入口打印的返回值
1794470874925810 DEBUG Main starting # stderr：log!
1794470874925811 DEBUG Main 42       # stderr：dbgShow
```

**release 构建**（`--release`；CLI 边界解析成显式 Bool）拒绝 `assert` / `todo`；`log!` /
`dbgShow` 是调试输出、release 构建仍可用（开关仍是 `VUNA_LOG`）：

```console
$ vuna check --release apps/Main.vuna
error: apps/Main.vuna:4:8: [TC_DebugConstructInRelease] `assert` is only available in
debug builds; remove it before a release build (--release)
```

`workspace` 检查时该模式也会传给成员包的子进程；`assert` / `todo` 失败走上面那条报告
路径（首行之外没有位置行）。

## 调试命令

| 命令                                                                                                                            | 用途                                                                                                                                    |
| ------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------- |
| `vuna run [DIR] [-- ARGS...]`                                                                                                   | 增量 build + 执行入口，透传参数与退出码（`--no-build` / `--release` / `--package` / `--target` / `--out`；完整语义见 [cli.md](cli.md)） |
| `vuna test --filter PAT --verbose`                                                                                              | 只跑匹配的测试；`--verbose` 给每个文件的毫秒耗时与总耗时；`--fail-fast` 首个失败即停（见 [testing.md](testing.md)）                     |
| `vuna repl` 的 `:type` / `:typeinfo` / `:info` / `:search` / `:load` / `:reload` / `:browse` / `:defs` / `:history` / `:set +s` | 类型与符号查询、加载与切换上下文、已定义名字、历史重放、逐条耗时（命令表见 [cli.md](cli.md)）                                           |
| LSP `textDocument/codeAction`                                                                                                   | lint finding 的 quick fix（含 fix all，见 [lsp.md](lsp.md)）                                                                            |
| `vuna-dev ir dump`                                                                                                              | IR / 后端 pass 视图（见下）                                                                                                             |
| `vuna-dev macro FILE [--json]`                                                                                                  | 内置宏调用表与合成 id（见下）                                                                                                           |
| `vuna-dev obs run\|validate\|summarize\|convert`                                                                                | 观测 trace 的产出、校验、折叠与换算（见 [observability.md](observability.md)）                                                          |
| `vuna-dev errors list\|explain <CODE>\|gen [ROOT]`                                                                              | 错误码查询与文档生成（见 [cli.md](cli.md)「诊断码」）                                                                                   |

### `vuna-dev ir dump`（IR 调试）

| 命令                                                                                                             | 行为                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
| ---------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `vuna-dev ir dump [--after raw\|cps\|machine\|anf\|anf2\|repr\|repr-cps] [--only ir.<pass>]... [--out FILE] DIR` | 对包做检查 + lowering，输出确定性文本（默认 stdout）。`raw` = lowering 后；`cps` = 选择性 CPS；`machine` = handler/符号/trampoline 的机器化 lowering；`anf` / `anf2` = 对定义做 1 / 2 次 ANF（用于观察 ANF 的非幂等）；`repr` / `repr-cps` = binder 槽与值位置的运行时 kind 分布（ptr / static / scalar / unknown，未知按来源细分；缺类型的 binder 按绑定点推断），`repr-cps` 走 native 实际输入的 CPS 之后形态。`--after native.<pass>` / `--after wasm.<pass>` 同样输出后端 pass 之后（native 的 IR 级 19 次 pass 调用 / wasm 5 步；发射后的函数级步骤只有 span，不能 `--after`）；`native.*` / `repr` / `repr-cps` 由 `$VUNA_NATIVE_IR`（缺省按 PATH 找 `vuna-native-ir`）执行，其余模式仍在 `vuna-dev` 进程内。 |
| `--only <layer>.<pass>`                                                                                          | 可重复：**不跳过任何 pass**，整条链照常跑，只打印点名步骤之后的文本；它是 dump 选择器、不是执行器（每步输入形状由前一步输出产生，「单跑某步」不在支持面）；与 `--after` 互斥。                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |

只用于 diff / 观测，不是稳定 ABI，也不写构建产物。`--after native.<pass>` / `repr` /
`repr-cps` 由 `vuna-dev` 转发到调试入口 `vuna-native-ir`
（`packages/compiler/vunac/apps/Debug/NativeIr.vuna` 用 `vunac pack --app-name vuna-native-ir --target native` 构建）——
native 后端已内建进编译器，这些视图不跨包可见。`vuna-dev` 先读 `$VUNA_NATIVE_IR`，为空时按
`PATH` 找 `vuna-native-ir`；输出是入口的 stdout（不含 `main` 返回值的 `0` 行）。`--after` 的
其它模式仍在 `vuna-dev` 进程内。pass 名与顺序的真源是 `Vuna.Ir.PassTable.allPassNames`。

### `vuna-dev macro`（宏调用表 / source map）

| 命令                           | 行为                                                                                                                                                                                                                                                                     |
| ------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `vuna-dev macro FILE [--json]` | 解析一个源文件，按源码顺序打印内置宏调用：`路径:行:列-行:列  name! arity=N synth-id=X`。`synth-id` 是该调用展开生成的 AST 节点共享的合成身份（`Ast.synthNodeIdBase + 调用点起点`），所以任何展开节点都能由 id 反查调用点。`--json` 输出 `{"file":..., "macros":[...]}`。 |

只用于调试与工具对齐，不展开、不写产物。

### native 崩溃：`scripts/gdb/vuna.py`

native 编译器的崩溃（`rt_trap_*`）直接看堆 / 寄存器 / 栈最省事。用未 strip 的
`src-vunac-debug` 起 gdb，`-x scripts/gdb/vuna.py` 加载调试命令（加载时自动
`disable-randomization`、放行 SIGPROF / SIGALRM、在 `rt_trap_*` 上断点）：

```console
$ dbg=$(nix build .#src-vunac-debug --no-link --print-out-paths)/bin/vunac
$ gdb -x scripts/gdb/vuna.py --args "$dbg" compile src.vuna out --target native
(gdb) run
```

非交互（CI 复现）用 `gdb -batch -x scripts/gdb/vuna.py -ex run --args …`。

| 命令                        | 用途                                                                                            |
| --------------------------- | ----------------------------------------------------------------------------------------------- |
| `vuna-trap` / `vuna-untrap` | 开关 `rt_trap_*` 断点（加载时默认开；命中时打印全线程栈与 GC 状态）                             |
| `vuna-segs`                 | heap 段：块区范围与卡表                                                                         |
| `vuna-header ADDR`          | 堆块头（size / flags：mark、free、leaf、old）                                                   |
| `vuna-heap-find ADDR`       | 找堆里指向 `ADDR` 的字（所在块 / flags / 卡位）                                                 |
| `vuna-watch-free ADDR`      | 监视块头，free / promote 时打印栈                                                               |
| `vuna-fibers`               | fiber 槽的 sp / hi / state                                                                      |
| `vuna-gc`                   | GC running / 阶段 / worker ack / live / mapped / 段数，以及 `rt_gc_bad_head` 最近一次结构性损坏 |

`impossible branch` 的运行时报告本身已经不依赖未 strip 产物：`site`（定义名）、`tag`、
`obj` / `header` / `flags`、线程、PC 与 GC 快照都在 stderr；`trace` 里的返回地址用
`addr2line -e <bin> <pc>`（未 strip 产物）或 `vuna-gc` / gdb 对照。`gc.bad` 行出现即说明
本次运行里清扫已经见过非法块头或自由链损坏。

`src-vunac-debug` 与 `src-vunac` 同源，只多保留 `.symtab` / `.debug_*`；它是开发产物，
不进编译器闭包。gdb 只覆盖 native；wasm / interp 的阶段归属与性能读数仍用 obs（见
[observability.md](observability.md)）。

## 相关原语

`Vunac.Base.Intrinsics` 的调试 / 诊断内建（真源在 Intrinsics，语义见
[primitives.md](../language/primitives.md)）：

- `assert` / `todo`：语言级调试构造（由 `Loader.Resolve` 在 release 构建拒绝）；
- `@vuna@log@on` / `@vuna@log@emit`：`log!` 的隐藏 runtime 原语（`visible = False`，普通包
  不可引用；规范见 [logging.md](logging.md)）；
- `consoleEprint`（`Base.Effect.Console` 的 `EPrint`）：写 stderr 并 flush，返回 `Int`；
- `prim_fail : String -> a`：以 `vuna: runtime error: <msg>` 失败并 exit 2（失败路径不返回）。

普通程序用上面的构造即可；纯原语 `prim_*` 可直接引用（没有 manifest 门控）；效果只有
`Base.Effect.Core` 标签 + handler 一条路径（宿主原语是隐藏的 `@vuna@prim_eff_*` / `@vuna@host@*`，
只有第一方包可引用）。

编译器的性能 / 诊断探针分两层，开关独立、可以只开其一：

- **`log! "debug"`**：单条文本日志行（`VUNA_LOG=debug`，见 [logging.md](logging.md)）；
- **观测 span / 计数**（`Vunac.Base.CompilerObs` 的 `obsCheck` / `obsDefCheck` / `obsMarkEff`）：
  结构化事件（`VUNA_OBS>=1`），阶段与逐定义跨度见 [observability.md](observability.md) 的事件
  词汇表。

展开规则见 [language.md](../language/language.md)「内置宏」。

## 相关阅读

- 文本日志（`log!` / `VUNA_LOG`）：[logging.md](logging.md)
- 结构化观测与 `vuna-dev obs`：[observability.md](observability.md)
- 诊断模型、错误码与渲染通道：[diagnostics.md](../compiler/diagnostics.md)
- 命令面、`vuna run` 与 REPL 命令表：[cli.md](cli.md)
- 隐藏原语与运行时符号：[primitives.md](../language/primitives.md)

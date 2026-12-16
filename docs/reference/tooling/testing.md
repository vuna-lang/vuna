# 测试体系：cases、family 与包内测试

本页覆盖测试的**写法与运行口径**：形态怎么选、family 配置、期望文件、后端矩阵与 area、
执行模型、构建缓存与共享对象库、断言口径。门禁分组、CI 分片、后端自举
conformance 与本地 check 命令见 [testing-gates.md](testing-gates.md)；测试引擎的分层实现见
`packages/tools/test/`（模块清单用 `vuna-dev api Test.Engine` 查）。

## 选择测试形态

包内 case 只有两种产物，共用对象库与 `Test.Expect` 断言；`matrix` 不是独立形态，是
component 的后端执行模式：

| 产物 | 放哪 | 入口 | 断言 / 期望 |
| --- | --- | --- | --- |
| **case.toml** | `<pkg>/tests/` 下任意目录 | `vuna test <pkg>` | 有 `[family]` = family manifest（`family/<case>/` 按后缀读期望）；否则是单 sidecar（`run` / `exec` + `exit` / `out-equals`） |
| **模块 case** | `<pkg>/tests/` 下路径各段为大写模块名的 `.vuna` | `vuna test <pkg>` | 导出 `case_<binding> : TCase.TestFn`，docstring 的 `@name` / `@cost`（`fast` / `standard` / `slow`）/ `@area` 等给元数据 |
| **matrix** | 仍是 component 夹具，family `matrix = "pure-cross"` / `effect-*` | `vuna test --backend …` | 同一份 `.out` 在 native / wasm 逐字一致 |

发现规则：从 `<pkg>/tests/` 递归；目录里有 `case.toml` → 它是一个 case，整棵子树不再扫描；
目录里有 `vuna.toml` → 嵌套夹具包，不进入（`tests/cases/` 的共享上下文除外）；小写开头的
目录不产出模块 case，只继续往下找 `case.toml`。

真实示例：`packages/tools/obs/tests/Smoke.vuna`、`packages/shared/ir/tests/Codec.vuna`、
`packages/tools/cli/tests/fixtures/multi/tests/cases/greet/case.toml`、
`packages/tools/cli/tests/cases/48_run_cmd_args/case.toml`、
`packages/compiler/vunac/tests/cases/pure_cross_compiled/family/02_dobind_reuse/02_dobind_reuse.vuna`。

最短路径：

```console
nix run .#vuna -- test packages/tools/obs                        # 包内模块 case
nix run .#vuna -- test packages/shared/ir --filter Codec
nix develop .#check -c vuna-test --all --only vunac/run/01_arithmetic   # component（与 CI 同口径）
nix develop .#check -c vuna-test --all --only cli/steps_native/48_run_cmd_args  # sidecar
nix run .#vuna -- test packages/compiler/vunac --only run/01        # 单个 suite 文件
nix run .#vuna -- fmt <改动的文件或目录>                   # 写完格式化
```

需要起子进程的工具链用例写成模块 case（`Test.Command` + `Test.Host.hostRun`）或
sidecar。module case wrapper 注入 `VUNA` / `VUNA_SUITE_ROOT` /
`VUNA_TEST_ROOT` / `VUNA_BOOTSTRAP` / `VUNA_BUILD_JOBS`，文件准备用
`hostWriteFile` / `hostEnsureDir`，断言仍走 `Test.Observe` / `Test.Expect`。

## sidecar case（`tests/cases/<name>/case.toml`）

一个目录一个 case，`case.toml` 只写输入、动作与断言。框架只有两个动作——`exec`（起一个
子进程）与 `run`（构建并运行被测程序）；进程内的定制测试仍是模块 case 形态的普通 Vuna 代码。
两种形态在同一个 `vuna test <pkg>` 里执行。

```toml
[case]
name = "cases/greet"

[input]
fixture = "fixture"        # 递归复制到 $TMPDIR/work；cwd 与 run 目标默认指向副本

[[observe]]
run = []
exit = 0
out-equals = "hi hi hi|n2 n1"

[[observe]]
exec = ["$VUNA", "lint", "--max-warnings", "0", "$WORK/lib/Main.vuna"]
exit = 0

[cross]
of = [0, 1]                # 多个观测的输出一致

[policy]
timeout = 60
```

- **夹具落盘**：case 目录下的 `fixture/` 是入库的真实源码树（可直接编辑、走 fmt/lint），
  运行前复制到 case 私有的 `$TMPDIR/work`，`--fix` / build 不污染仓库；`$WORK` 与 `cwd`
  都指向这份副本。副本按「仓库相对路径 + 同级条目软链」摆放，夹具 manifest 里的相对依赖
  （如 `../../../../../../../packages/shared/base`）仍然指向真实仓库，但仓库根的 `vuna.toml` 不挂载，
  所以仓库级 `[lint] exclude`（`packages/*/*/tests/**`）不会让夹具目录扫描变成空操作。
  `fixture` 不能与 `[input].package` / `cwd` / `root` 组合，也不能和 `[case].executor`
  同时出现。
- 观测产出统一形状：退出码 / stdout / stderr / 超时 / 进程内值 / 会话逐轮输出 / 产物；
  断言池是 `EText` / `EBytes` / `EExit` / `EFile` / `EMultisetText` / `EValue` / `ECross` /
  `ETurn` / `EContains` / `ENotContains` / `EFileExists` / `EFileAbsent`（`Test.Expect`）。
- `run` 走 `vuna run <input> -- <args>`，执行侧剥掉构建期进度行（`compile` / `built` /
  `native-build: <n> of <m>` / `up to date:` / `skipped (library):`，只剥开头连续的那些），
  所以断言看到的是被测程序自己的 stdout。
- `exec` 的 argv 里 `$VUNA` / `$TMPDIR` / `$WORK` / `$PKG` 在执行时展开。
- `[[observe]] timeout`（秒）是单条观测的硬超时，省略时继承 `[policy].timeout`；包内 case 的
  实际超时是它与 `--timeout` / `VUNA_TEST_TIMEOUT_SECS` 的较小非零值。
- 未知键（拼错或已删除的字段）是 discovery 失败（`Broken`），不静默忽略；`--filter` / `--only`
  同时作用于模块 case 与 sidecar（sidecar 的相对 id 是 `<scope>/<[case].name>`）。
- **书写面守卫**：`checks.case-hygiene` 要求 `case.toml` ≤ 60 行、`[[observe]]` ≤ 8 条，
  并禁止 `printf` / heredoc / `sed -i` 现场生成夹具；超限就拆 case，存量列在
  `checks/data/case-hygiene.allowlist`（随迁移删行）。

## family 配置

family 的 manifest 是 `tests/cases/<family>/case.toml`，case 是 `family/<case_name>/` 目录：

```text
tests/cases/dt/
  case.toml
  vuna.toml                 # 可选：家族共享包上下文
  family/
    01_id/
      01_id.vuna
      expected.out
    34_io_do/
      34_io_do.vuna
      expected.run.out
```

```toml
[case]
name = "dt"                   # family id；最终 case 名 = <owner>/<case.name>/<case_name>
cost = "fast"
areas = ["compiler-frontend", "compiler-core"]
matrix = "pure"
tags = ["dt"]

[family]
kind = "auto"
entry = "${case_name}.vuna"
check = true

[family.policy]
timeout = 120
```

- `[case]` 是 family 内所有 case 共享的元信息；只有目录名（case_name）不同。
- `[family].entry` 支持 `${case_name}`；路径相对 case 目录。没有 `entry` 时默认
  `${case_name}.vuna`。
- `[family]` 的 `kind` / `interp` / `check` / `compile` / `run` / `exclude` / `include`
  与旧配置同义；`[family.policy].timeout` 是 case 超时（缺省取 `[test].timeout`）。
- 每个 case 目录的期望文件固定为 `expected.out` / `expected.run.out` /
  `expected.diag.json` / `expected.run.err`（fix 用 `expected.fixed.vuna`）。
- 同一 family 内的 case 必须在流程与结构上同构；期望形态、cost 或 area 不同就拆 family。
  拆分后的 family 可以用同一个 `[case].name` 保留原 case 名。
- 单 case 仍是 `tests/cases/<name>/case.toml`：顶层 `[input]` / `[policy]` / `[[observe]]`，
  不解析 `${case_name}`；一个 `case.toml` 要么是单 case，要么是 family。

`check` 默认是 `false`：`kind = "auto"` 的语言 fixture 要跑 check 阶段必须显式写
`check = true`；`check-*` / `lint` / `fix` 由 kind 决定动作，不再看这四个阶段旗标。
interp 与 run 都跑时才比较两边输出（不再有 `compare_interp` 键）。

**`.out` 的执行策略**：默认 `--exec=auto`，对 `interp = true` 的纯 case 只跑进程内解释，
不再 `compile + build + run`；需要同时验证代码生成 / runtime 时加 `--verify-compile`
（`checks.vuna-tests-verify`，当前 `deferred`，只能手动 `--check` 跑）。`.run.out` / `.run.err`
仍然只走编译执行，`effect-*` 与跨后端矩阵也不受影响。暂时不能解释的 case 逐行列在
`checks/ledger/interp-compile.txt`（case 名，不含 `.vuna`）；未登记的 interp 失败按用例失败处理，
防止把真实回归静默降级成编译。`--exec=compile` 可对单次 run 强制编译执行。

## 引擎分层与执行路径

| 层 | 位置 | 职责 |
| --- | --- | --- |
| 通用测试库 | `packages/tools/test/lib/Test/*`（只依赖 `vuna-base`） | `Case` / `Source` / `Driver` / `Meta` / `Engine` / `Expect` / `Observe` / `Exec` / `Session` / `Bundle` / `Host` / `Schedule` / `Report` / `Property` |
| 仓库测试适配器 | `packages/tools/test/app/Test/*`（插件 `vuna-test`） | 发现包内模块 case / family / sidecar，适配成 `Test.Case`，经 `Test.Driver` / `Test.Engine` 执行，维护构建桶 |

两条执行路径：**suite**（`vuna test --all` → `Test.Cli` → `Test.Run.runSuite` → `Test.Driver`，
单进程，`--jobs > 1` 且非 fail-fast 时按 LPT 分桶、桶体在 `parMapEffWith` 里顺序执行，每桶
独立 `Env`）与 **module case wrapper**（生成 wrapper 调 `Test.Harness.runCaseModule`，内部
`Test.Engine.runProjectMixed` + `Test.RealHost`，选择条件经环境注入）。报告都走 `Test.Report`。

要点：

- suite 只有一个执行器：discovery 在 `Test.App.Suite` 从 `[test.family.*]` 为每个夹具构造
  `Suite.Case`（元数据 + `caseBodyOf env`）；`Test.Run` 装成 `Test.Source`，
  **选择 / 分片 / LPT / 报告 / 退出码全部交给 `Test.Driver`**（与 family / sidecar 同一条接缝）。
- 没有持久化的 verdict 缓存：golden / error / sidecar 每次都真正执行；可复用的只有输入寻址的
  精化单元（对象库）与包内测试的二进制构建缓存——命中缓存仍会真正执行二进制。
- case 模型 `Test.Case`：`caseName`（`<owner>/<family>/<name>`）、`caseMeta`（tag / cost /
  `layer:` / `matrix:` / `backend:` 标签 / lane / isolation / 超时预算）、`caseState`
  （`Ready` / `Skipped why` / `Broken why`）、`caseBody : Eff [TestActionOp, TestEnv] Unit`
  （断言写进 `Bundle`）。`Meta` 默认 `Meta [] "fast" [] InProc Shared 0 0`。
- 过滤顺序：id → tag → cost → matrix → 子串（id 或任一 tag 含子串）。`Test.Driver.shardBy`
  是 suite / 包内测试共用的**按耗时 LPT 分片**；LPT 权重由 `Test.Driver.withCost` 注入
  （suite 用 `.local/test-suite/costs.tsv` 覆盖 `checks/ledger/costs.baseline`，包内测试用
  `metaCostHint`，缺省 1）。
- 断言与观测：family case body 的每段执行（interp / check / compile / build / run / lint / fix）
  投影成 `Test.Observe.Stage`，由 `Test.App.Pipeline.Judge` 统一记录；`Pipeline.Diag` 把诊断
  投影成 `severity|code|file|line|col` 规范行；sidecar 的 `[[observe]]` 投影成
  `Observation` 后用 `checkObservation` 判期望（`Test.Runner`）；构建桶 `.lock` 协议在
  `Test.App.Lock`。
- 宿主：`Test.Host` 定义一阶 `HostOp`；`runHostReal` 翻译成 `Base.Effect.*`（`HostRun` 经捕获
  helper 落 `procOutDir`，退出码 124/137 记超时），`runHostMock` 在 `MutRef HostMock` 上解释并
  记录调用，`runHostPure` 只允许固定时钟，`runHostClock` 只允许时钟。`TestActionOp` + `scope`
  把编译器动作切成子计算，经 `runScoped` 执行，其余效应由外层 handler 链解释。
- 当前边界：`Test.Bundle` 的 stdout / stderr / artifacts / trace 字段还没有写入者；`caseMeta`
  的 `isolation` 没有执行语义（隔离由 `store-isolated` 或显式私有目录完成）；`Lane = Process`
  没有独立硬超时 / 崩溃隔离。

## 实时进度与报告

suite、包内模块 case / sidecar 与 `vuna-dev verify run` 共用同一套逐条报告：每条 case 完成时
立即写一行（native 的 print 是单次 `write(2)`，没有用户态缓冲），不攒到结束：

```text
[23/2341] pass vunac/dt/03_lambda (123ms)
[24/2341] fail cli/foo/bar (12ms)
    expected: ...
  [2/7] pass test/Progress.vuna::progress/pretty-line (3ms)   # wrapper 内层 case
```

- `done` / `total` 是**本次 run 内**的全局完成序号与选中总数；并行桶共享一个原子计数，
  取号与写行在同一互斥内完成，因此按完成顺序输出且行本身原子。
- `--quiet`：pretty 只保留失败行与汇总。
- `--json`：JSONL，每条 case 一行，结束时一条汇总记录（三种记录用 `kind` 区分）：
  - case：`{"kind":"case","done":N,"total":M,"name":…,"status":…,"pass":…,"fail":…,"checks":…,"ms":…,"runs":…,"minMs":…,"maxMs":…,"flips":…}`
  - wrapper 内层：`{"kind":"inner","done":…,"total":…,"name":…,"status":…,"ms":…}`
  - 汇总：`{"kind":"summary","suite":…,"total":…,"failed":…,"checks":…,"skipped":…}`
- 模块 wrapper 的 inner 结果由 `Test.Harness` 每完成一条原子追加到 `inner.tsv`，并写
  `<path>.total`；外层用 `childSpawn` 启动 wrapper、轮询该文件实时转发。`--json` 下不转发
  子进程原始文本，stdout 保持纯 JSONL。

## 模块 case（`tests/**/*.vuna`）

`tests/` 下路径各段都是模块名（大写开头）的 `.vuna` 是一个普通模块（`module <Name> where`），
每条用例是一个导出的 `case_<binding> : TCase.TestFn` 声明；docstring 的 tag 是这条用例的元数据：

```vuna
module Smoke where
import Base
import Test.Case as TCase
import Test.Env
import Test.Expect

-- | @name smoke/eq
-- | @cost fast
-- | 相等断言。
export case_eq : TCase.TestFn
case_eq = check (expectEq "eq" "a" "a")
```

- `case_*` 必须导出；`@name` 必填，case 名 = `<模块名>::<@name>`；同一模块内重复是发现失败，跨模块允许重复。
- 可写的 tag：`@cost` / `@area`（可重复）/ `@tag`（可重复）/ `@timeout` / `@isolate private|shared` /
  `@matrix` / `@backend`（可重复）。模块 docstring 的同名 tag 是该模块所有 case 的默认值，
  case 自己的 tag 覆盖它；`@area` / `@tag` / `@backend` 取并集。
- 未知 tag、未知取值、`@name` 缺失或重复、声明带了测试 tag 但不是 `case_*` 前缀、
  `case_*` 未导出，都是发现失败（`Broken`），不静默跳过。
- 绑定名只用于发现；case 名不看绑定名。
- 只有模块名路径下的文件才被当作模块 case；`tests/cases/` 等小写目录里的 `.vuna` 是夹具。

`vuna test` 会为每个模块 case 生成 wrapper 入口，wrapper 只 import 模块并调用
`Test.Harness.runCaseModule`：运行目录与选择条件都在运行时从环境读（`VUNA_CASE_*`），
模块内部用 `Test.Engine.runProjectMixed` + `Test.RealHost` 逐条执行 `case_*`（wrapper 内
jobs=1；外层 `Test.Driver` 仍按 `--jobs` 在模块之间并行）。每条 inner case 完成时写一行 TSV，
外层实时转发为缩进的进度行；失败时 wrapper 额外打印一次 pretty 报告并 `exit 1`，外层把这份
输出并入失败详情。

`--list` 只到模块级（`ir/Codec.vuna`）；模块内部 case 名在运行时加上
`"<模块名>::"` 前缀（例如 `ir/Codec.vuna::ir-codec/roundtrip`），
`--case PAT` 按这个名的子串只跑匹配的 inner case。`--case` 会选中作用域里的全部模块 case；
没有命中的模块只告警、不算失败。文件级 `--filter` / `--only` 也会转发给 wrapper；
选择条件走环境变量，不改变 wrapper 源码或缓存键。

需要跑编译器进程内路径（parser / elab / check / interp）时用 `runScoped (scope …)` 包住
`Eff [FsOp, EnvOp, ProcessOp]` 的调用（示例见 `packages/compiler/vunac/tests/PackageFilesSkip.vuna`）。
模块要 import `Test.*` 时在包 manifest 里声明 test-only 依赖：

```toml
[test-dependencies]
vuna-test = "../test"
```

`[test-dependencies]` 只在 `vuna test` 的测试上下文加载（正常 build / 自举产物不加载）；示例见
`packages/tools/obs/tests/Smoke.vuna`。进编译器闭包的包加这个 section 时先确认自举锚点仍能
构建当前源码（`nix build .#vunac-native`），需要时先按 [bootstrap.md](../compiler/bootstrap.md)
发布并 pin 锚点。

`CompilerKit`（`import Support.CompilerKit`）依赖 `Vunac.*` 与 `PackageContext`，因此不能
放进只依赖 base 的 `vuna-test`，也不会被 `vuna test` 当作用例发现。组合子：`withPkg` /
`withPkgCheck`（在当前包上下文里跑 `Eff [FsOp, EnvOp, ProcessOp, ClockOp]` 动作）、`evalExpr`
（REPL 口径求值，返回 `Check String`；有依赖接口时走增量求值）、`checkSource name source`
（片段写到 `<pkg>/.case-tmp` 后检查，返回诊断列表；有依赖接口时只精化片段本身）、
`compileSource name source`（片段当入口产 native 文件集到 `.case-tmp/compile-<name>`，
返回单元数）。

## 包内测试构建缓存（`--cache-dir`）

模块 case 的 wrapper 第一次运行会在子进程里执行 `vuna compile --no-print --target native`
（DT 全量精化 + native 代码生成），再由 `build.sh` 链接；成功后把二进制放到
`<cache-dir>/pkg-test/<owner>/<key>/bin/vuna-test`。wrapper 源码落在
`<pkg>/tests/.case-tmp/<spec-id>-<tmp-hash>/Main.vuna`（已忽略），让子进程走测试上下文；
宿主进程只保留调度 / 缓存状态，不累积每次产码的编译器堆。key 由模块 case 源码、wrapper
源码、模块 case 与 wrapper 固定 import 的传递闭包、测试上下文、manifest、编译器**二进制
身份**（`cache-tag`，不是源码身份 `build-id`）与 `ffi` 摘要组成；`--filter` / `--case`
等选择条件走运行时 env，不影响 key。命中后直接执行缓存二进制，跳过精化 / 产码 / 链接；
`built` 标记只在链接成功后写入。

跨 run 的构建桶：native 文件集与 `build.sh` 留在
`<cache-dir>/build/<owner>/<serial|par-i>`（并行桶用 `par-i`，串行用 `serial`）；同一桶的
代码生成 / `build.sh` 由 `.lock` 串行化。二进制缓存 miss 时，`build.sh` 按内容哈希跳过没变的
`.s`、复用 `build/<单元>.o`，只重编入口 `Main` + 链接。

测试上下文（`packageTestContext`）的接口影子写允许按入口闭包**部分写入**：不再要求一次
覆盖全部 `[export].modules`。依赖接口热时，第一个入口写完后，后续入口只精化自己的新模块，
非入口模块从接口复用。

默认缓存根与 suite 相同（`--cache-dir` 覆盖，相对路径按项目根解析）；清空
`<cache-dir>/pkg-test` 即可回收。

### `--pkg-bundle`（冷缓存加速）

同一包的 module case 默认一模块一个二进制。`--pkg-bundle` 改为整包共用一个 bundle 二进制：
wrapper 导入包内全部 module case，运行时用 `VUNA_CASE_MODULE` 选模块；每个外层 case 仍在
独立进程里执行，inner case 名、超时与失败归因不变。缓存键是整包闭包 + wrapper
（`bundle-<hash>`），任一 module case 变化都会重建整包二进制。

冷缓存的那次编译按 `<cache-dir>/pkg-test/<owner>/<key>/.lock` **单飞**：并行桶共享同一份
产物，只有一个桶真正编译，其余等到 `built` 标记出现直接执行缓存二进制；等待上限是构建
预算（`max(case 预算, 600s)`），不是默认的 60s 抢锁轮询上限。构建失败写同目录的 `failed`
戳，同键的其余 module case 复用这条结论，不再各投一次编译。构建预算与 case 自身的运行
预算分开：模块 case 的引擎墙钟预算为 0，运行超时与构建超时分别由 runner 记 `timeout` /
`compile` / `build` 断言，冷包首个 case 不会因为「把一次性构建算进 case 墙钟」而误判超时。

取舍：冷缓存一次编译覆盖全部模块；热缓存下每次启动的二进制更大。仓库 verify 的包内切片
（每次用新的 `--cache-dir`）固定带 `--pkg-bundle`；本地 `vuna test` 默认仍按模块缓存。

## 属性测试（`Test.Property`）

`packages/tools/test/lib/Test/Property.vuna` 提供确定性生成器 `Gen a`（`genRun seed size`，配
`mapGen` / `genConst` / `genIntRange` / `genBool` / `genChar` / `genString` / `genList` /
`genMaybe` / `genPair` / `oneOfGen`）与收缩器 `Shrink a`（`shrinkRun`，配 `noShrink` /
`shrinkInt` / `shrinkList` / `shrinkString`）。

`mkProperty name gen shrink render` 默认 seed=1 / size=16 / runs=100（`withSeed` / `withSize` /
`withRuns` 调整）；`runProperty` 按 `runs` 递增种子采样，首个失败点贪心收缩，返回
`Counterexample`（seed / size / 原值 / 收缩值 / 步数 / 轮数）。断言入口：`Test.Expect.forAll`
（纯谓词）与 `Test.Env.forAllE` / `forAllEff`（effectful 谓词，失败写 `property` 事件）。

property 用例属于模块 case / 包内测试，用 `vuna test <pkg>` 跑；不进 PR 门禁，bump 的
`pkg-shard` / `suite` 组覆盖。

## 阶段矩阵：期望文件后缀

夹具的阶段参与由**期望文件后缀**表达（`<base>.<stage>.<artifact>`），family 旗标只是
各阶段的上限（关掉即不跑）。文件型夹具的 base 是 `*.vuna` 去掉扩展名；目录型夹具用
`expected.*`：

| 期望文件 | 语义 |
| --- | --- |
| `<base>.diag.json` | **负例的唯一期望载体**：结构化诊断（`check --json` 聚合文档）。断言 `(severity, code, file, line, col)` 多重集 + 条数，**不比对文案**；`--bless-diag` 生成 |
| `<base>.run.out` | 只做 compile+build+run golden |
| `<base>.run.err` | 产物运行期错误片段；退出码断言非 0 |
| `<base>.out` | **共享** golden：interp 与 compile+run 都开，断言输出一致 |
| `expected.diag.json` | 目录型夹具的负例期望（同上，路径相对夹具目录） |
| `expected.out` / `expected.run.*` | 目录型夹具的正例期望 |

一个夹具只能有一种期望文件；多个并存、family 关掉某阶段但夹具带该阶段期望、没有任何
期望文件都进入 `Broken`，不静默取优先级。「只跑 compile+run、不跑 interp」由 `run.out` /
`run.err` 表达（interp 只跑 `.out`）。负例只用结构化返回值：`warning` 由 `.diag.json` 里
`severity = "warning"` 的条目表达；「warning 让退出码变 1」是 `--deny-warnings` 的 CLI 语义，
由 sidecar / 模块 case 覆盖。

## 后端矩阵分层

两个后端的能力面不同，suite 用 family 的 `matrix` 键把用例分成
两层六类；分类决定该 case 参与哪些目标：

| matrix | 层 | 执行目标 | 内容 |
| --- | --- | --- | --- |
| `tool`（缺省） | 前端 / 工具 | native | lint / fix / type_* / term / 诊断；不产生目标代码 |
| `pure` | L1 纯 | native | 单后端语义 / 代码生成夹具 |
| `pure-cross` | L1 纯 | native + wasm | 跨后端差分精选集 |
| `effect-common` | L2 副作用 | native + wasm | Console / 值句柄可变容器（`MutOp`）/ getenv / getArgs / exit / 经标签的相对路径 FS |
| `effect-native` | L2 副作用 | native | process / sleep / mtime / 真实 cwd |
| `effect-wasm` | L2 副作用 | wasm | preopen 根、cwd=`/`、execPath=`""`、mtime=`Nothing` |

- 取值在 `[test.family.<name>]` 的 `matrix` 键；sidecar 用 `[case] matrix` 覆盖
  family 默认。未知取值是配置错误。
- 后端能力的唯一真源是 `Compiler.Base.Intrinsics.hostSupportOf`（标签 × `native` / `wasm` → `full` / `partial` / `none`）。`partial` 表示「该标签下有 op 没实现」，家族分档是
  粗粒度近似：用例只要不碰缺的那条 op 仍可进该后端（如 wasm 的 `FsOp` 缺 symlink，
  `effect-common` 的相对路径 FS 仍在 native / wasm 跑）。包内测试走 native，不提供 `--target`。
- `--backend native|wasm|all` 选执行目标：只保留 `matrixTargets` 允许该目标的 case；
  未选中是**排除**，不是 skip（不影响 `--strict-skips`）。`--matrix <分类>` 精确筛选，
  `--filter layer:pure|effect` 按层次筛选；每个 case 自动带 `layer:<层次>` 与
  `matrix:<分类>` 两个 tag。
- 跨后端 golden：夹具写进 case 私有包目录（`app/Main.vuna` + 指向 base 的 `vuna.toml`），
  对每个目标 `pack --target` 后执行；wasm 走 `node wasm-host/run.mjs ... --dir <case-dir>`
  （WASI preopen），native 直接跑静态产物，两者都以 case 私有目录为 cwd，FS 用例不污染源码树。
- 期望文件按目标覆盖：`<base>.<backend>.out` 优先，否则共享 `<base>.out`——共享期望即两后端
  差分。没有 `--backend` 时只跑 native；`effect-*` 分类始终走私有包目录。
  机制断言（trap 文本、WAT / ELF 形状、import 缺失、ABI）留在模块 case / sidecar 的单后端用例，不进差分。

## 影响面（area）

`[test.family.<name>] areas = ["compiler-frontend", ...]` 声明这个族「哪一类改动最可能被它抓到」；
每个 case 派生 `area:<名>` tag，`--area NAME` 按 tag 精确筛选（可重复，多值 OR）。
sidecar 用 `[case] areas` 声明 area tag。

- 文件型 family 可在目录里放 `areas.tsv`，逐夹具追加 area（与 family 的 `areas` 取并集）：
  `<夹具名（不含 .vuna）>\t<area>[,<area>...]`，空行与 `#` 注释忽略。行指向不存在的夹具
  会让 suite 报一个 `__areas_tsv__` 失败 case，改名后不更新表不会静默失效。
- 前端子切片按 source 子系统切：`Parser` / `Lexer` / `Ast` / `Cst` 等只跑
  `compiler-frontend-syntax`；`Frontend/Packages`、`Manifest` / `Toml`、`Macro` 跑
  `compiler-frontend-load`；`Frontend/Canonical` 与未知前端文件仍跑完整的 `compiler-frontend`。
- 这是**风险定向**，不是严格依赖图（严格算每段执行，前端改动会命中所有夹具）；漏检由 main
  push 的完整 gate 与 bump 的 `suite` 组兜底。
- suite 的 area 切片在 `[suite].areas` / family 的 `[case].areas`，只服务测试切片；PR 门禁触发词是
  `pkg:*` / `kind:*`。`audit/areas` 在全量
  运行时校验「每个 case 至少一个 area tag 且都在词表内」。切片与 `minCases` 下限见
  [testing-gates.md](testing-gates.md)。

## 声明式侧车（`tests/cases/<name>/case.toml`）

需要起子进程的工具链用例由两种形态承担：

- **侧车**：数据驱动，`[[observe]]` 的 `exec` / `run` 内建执行器 + `Test.Expect` 断言；
  一个 `[[observe]]` 就是一次执行，执行器只产出 `Observation`，判定统一走
  `Test.Observe.checkObservation`（`Test.Exec`）；
  每个 case 有独立 `TMPDIR` / `XDG_STATE_HOME`，默认 cwd 是项目根，环境注入
  `VUNA` / `VUNA_BOOTSTRAP` / `VUNA_BASE` / `VUNA_SUITE_ROOT` /
  `VUNA_TEST_ROOT` / `TMPDIR` / `VUNA_PKG_STATE` / `XDG_CACHE_HOME`。
- **模块 case**：需要宿主 API 准备文件、循环 / 条件 / 复杂断言时写普通 Vuna 代码，
  用 `Test.Host.hostRun` + `Test.Command`（见 [testing.md] 迁移指南）。

包内执行器：`[case].executor = "Exec.X"` 时，`tests/Exec/<Name>.vuna` 必须导出
`run : Test.Exec.ExecCase -> Eff [TestActionOp, TestEnv] (List Observation)`；`[[observe]]`
用 `input-argv` / `input-file` / `input-package` / `input-text` 加 `params` 描述一步，
执行器返回同序观测，框架按步骤对齐 `Test.Expect`。执行器模块只放在包内 `tests/Exec/`，
不会被模块 case 发现器当作 `case_*`。多个步骤需要 setup / 顺序 / 循环时仍写 custom
`case_*`（`Test.Command` + `Test.Host`），不要用声明式行表表达控制流。

侧车字段：

```toml
[case]
name = "steps_native/48_run_cmd_args"   # 保留的 id 前缀；owner 由包派生
matrix = "tool"
areas = ["toolchain", "tests"]
requires = ["node"]              # PATH 上必须存在；缺项 skip
requires-env = ["NODE"]          # 环境变量必须非空

[input]
root = "repo"                    # cwd = 项目根；也支持 "test"（包 tests/）
# fixture = "fixture"            # 或：复制夹具到 $TMPDIR/work（与 root/package/cwd 互斥）

[policy]
isolation = "private"            # 可选：私有 VUNA_PKG_STATE（旧 store-isolated）
timeout = 300

[[observe]]
exec = ["sh", "-c", "…"]         # 或 ["$VUNA", "check", "…"] / run = [...]
merge = true                     # stdout + stderr 合并后断言
timeout = 300                    # 可省略：继承 [policy].timeout
exit = 0                         # 或 "nonzero"
out-equals = "…"
out-equals-file = "path"         # 与文件内容比较（去尾部换行）
out-contains = ["…"]
out-not-contains = ["…"]
file-exists = ["…"]
file-absent = ["…"]
file-contains = ["<path> <fragment>"]
```

`$VUNA` / `$VUNA_BASE` / `$VUNA_SUITE_ROOT` / `$VUNA_TEST_ROOT` / `$TMPDIR` / `$WORK` / `$PKG`
在 argv、文件断言路径与 `out-equals-file` 里展开。`requires` / `requires-env` 在 discovery
阶段探针，缺项记 skip；`--strict-skips` 仍把 skip 视为失败。未知键是 discovery 失败。

## case 类型

| family `kind` | body / 语义 |
| --- | --- |
| `auto` | 按期望文件后缀推导 golden / 诊断 / 运行期错误（见阶段矩阵）；缺期望文件进入 `Broken` |
| `check-ok` / `check-error` | `Test.App.Pipeline.Check`：只跑 `vuna check`，必须 exit 0 / 必须 fail |
| `check-session` | `Test.App.Pipeline.Check`：单文件会话（`InProc.checkFileSessioned`）的诊断 vs `.diag.json`；会话不可用即失败 |
| `lint` / `fix` | `Test.App.Pipeline.Lint`：`vuna lint` 输出 vs `.out` + 期望退出码；`--fix` 后内容 vs `.expected` 并验证幂等 |
| 运行期错误（`.run.err`） | `Test.App.Pipeline.Runtime`：compile+build+run；输出片段 + 退出码非 0 |
| bootstrap | `discoverCases` 固定追加的冒烟 case（`Test.App.Pipeline.Bootstrap`），不是 family kind |
| discovery 失败 | `Case.caseState = Broken`，显式失败而不是静默跳过 |

## 执行模型

- 发现 case 后按 `--jobs`（`vuna test <pkg>` 缺省 1；`--all` 未给出时用 `[test].jobs`，
  再回落自动探测）建 N 个桶：按 `Test.Schedule` 的 LPT 把 case 分到桶里，桶体在
  `parMapEffWith` 里顺序执行；`--fail-fast` 时单桶顺序跑，失败后不再启动后续 case。
  结果按全局下标合并。
- `--jobs N` 显式；suite 未给出时用包 `[test].jobs` / workspace `[test].jobs`，再回落探测到的
  全部可用核（`VUNA_TEST_JOBS` 可覆盖）；`--jobs auto` 强制自动探测。
- `--shard i/N`：在 `--jobs` 分桶之前先按耗时把选中的 case 均分成 N 桶（每份 suite 独立分桶，
  `--all` 逐份调用，桶下标按 suite 序号轮转），只跑第 i 桶。union 覆盖全部 case（分桶数量对不上
  时注入 `audit/shard` 失败 case）。
- 每个 case 有独立临时目录与 per-case 超时；子进程输出经固定 shell helper 捕获
  （`timeout -s TERM -k 10 ... >out 2>err`，可选合并）；超时按 `timeout` 建的进程组收尾，
  sidecar 经 `sh -c` 起的孙进程一并退出。
- runner 收到 INT / TERM 时，捕获 helper 把信号转给 `timeout` 建的进程组再等它退出；
  有超时的 case 不会在 Ctrl-C 后留在后台。SIGKILL runner 时收不到信号：每次 run 在临时根写
  `runner.pid`，下次启动先清扫这些根（进程已死 ⇒ 按 `TMPDIR` 收掉残留进程再删目录；
  并发 run 的标记仍存活则跳过）。只在有 `/proc` 的平台生效。
- 单次 `build.sh` 的并行度由 `VUNA_BUILD_JOBS` 控制（测试环境默认 1）：桶已经按
  `--jobs` 并行，单个 case 再按 `NIX_BUILD_CORES` 展开会把核数乘进每一路。
- 失败行带 case 名；汇总也列出失败 case 名（`N checks, M failed case(s): <id>, ...`）；
  桶内异常记成 `row-error`（崩溃 / OOM / 被杀），不会静默少跑。sidecar 观测的退出码/超时失败
  额外附**该步命令**与**捕获输出尾部**。
- 本地没有结果缓存：每次 suite 都真正执行 golden / error / sidecar，也没有 `(cached)` 行。

超时：

| 层 | 控制 | 默认 | 行为 |
| --- | --- | --- | --- |
| case | `--timeout` / family `timeout` | 300s | 预算是「declared 与 flag 取小」：family `timeout` 声明更紧的值，`--timeout` 只能把它压得更低；未声明时回落 `[test].timeout`。超时计 FAIL 并继续其余 case；`timeout` 缺失时降级直跑 |

## 共享对象库（`VUNA_PKG_STATE`）

- 默认根：**测试专用** `~/.vuna/test-state`（runner 自身缺省；`VUNA_PKG_STATE` 可覆盖）。子进程 `TMPDIR` 仍按 worker/case 隔离，对象库共用；父进程只预热一次
  `vuna check packages/shared/base`（需要时 `check .`），桶不各自 warmIfaces。
- **case 临时根必须落在任何 `vuna.toml` 之外**（`Test.Env.tempBaseEff`：`TMPDIR` 命中 manifest
  祖先时回落 `/tmp`）。项目根 / 包对象 store（`<项目根>/.vuna/packages`）、lint 的忽略规则基准与
  `vuna test` 的陈旧 run 扫描都按「向上找 manifest」解析：临时根落在仓库里（`vuna-dev verify` 的
  `<repo>/.ci/tmp` 就是这种）会把 case 的私有目录改写成仓库根，跨 case 共享仓库 `.vuna`。
- 精化单元（`$VUNA_PKG_STATE/<core>/elab` 或各包 `.vuna/<core>/elab`）是固定路径 + 帧头输入摘要 +
  原子写：同一输入命中同一文件，不同输入覆盖同一路径、读侧按帧头拒绝。包对象布局见
  [cache.md](../compiler/cache.md)；断言缓存布局的 sidecar 用 `[policy] isolation = "private"`。
- **warning 不持久化**：共享 store 命中会跳过精化。fixture 负例走进程内全量精化
  （`InProc.checkFile`），warning 必然重算，不需要 `-W` / 私有 store。
- 会话必须真正命中：`vuna-test` 的 suite 入口与 verify 的 `[suite]` 切片都为整个 suite 导出
  `VUNA_PKG_STATE`（缺省 `$HOME/.vuna/test-state`），`check-session` 用例把「命中会话」本身也作为断言。

## family 的包上下文与 `VUNA_BASE`

每个包 `tests/cases/` 下的 `vuna.toml` 给它自己的 family case 树一个**独立包上下文**
（`name = "vuna-<owner>-cases"`，只依赖 `vuna-base`，没有 `[export]` / `[workspace]` 成员）：

- `tests/cases` 下的夹具文件**没有自己的 manifest** 时，向上找最近 manifest 即该 cases 包的
  `vuna.toml`：**单文件夹具也是该 cases 包内的 ad-hoc 入口**（包上下文，
  import 可见范围 = 本包 `lib/` + `vuna-base` 依赖闭包）；真正的 base-only 上下文只出现在
  runner 写进 `$tmp`、没有任何 manifest 祖先的临时夹具（`VUNA_BASE` 由脚本导出）；
- 需要跨模块 / 多包语义的模块夹具（`tests/cases/modules/*`、`records_*`、`classes_*`、
  `type_modules/`、`tests/cases/packages/*`）各自补 `vuna.toml`（默认只依赖 `vuna-base`）；
- 两类上下文都自动获得 `Core`；`Base` 不自动注入，夹具需要 `show` / `++` / `Maybe` /
  `List` helper 时必须显式 `import Base`（`==` / 比较 / 字面量由 `Core` 提供）；
- 夹具 manifest 只有 `[package]` / `[export]` / `[dependencies]`（没有能力 / 信任 / 特权
  section）：效果只经标签 + handler，纯原语 `prim_*` 可直接调用（正例
  `tests/cases/packages/07_prim_direct`）；`packages/tools/fmt/tests/Corpus.vuna` 与主 runner 用同一套约定
  （`VUNA_BASE` + 目录化 compile），不接受模块根参数。

## family 的组织

family 与共享 fixture 都按负责人分布在 `packages/*/*/tests/cases/`：`packages/compiler/vunac` 是语言 / 精化 / DT / IR / 后端
主体，`packages/shared/base` 是 `Base.*` / `Core` 公开面，`lint` / `fmt` / `toolchain` / `toolkit` /
`lsp` / `repl` / `cli` 各自的工具语料。case 名是 `<owner>/<family>/<相对路径>`，完整清单用
`vuna test --all --list`（或 `--inventory`）看，不在文档里手写。

分类维度：

- 语言夹具只走 DT：`interp`（DT 精化 + 核心求值）、`check`、`compile` + `cc`。
- 效果程序（`main : Eff r a`）与核心求值器不可归约的夹具（`strUnpack` / `strPack` /
  `strConcatMany` / `strSubstTemplate`）用 `<base>.run.out` 表达「只 compile+run」。
- 负例统一用 `<base>.diag.json`（结构化诊断），interp / compile 共用同一份。
- `tests/cases/pure_cross/family/` 是 native / wasm **共享语义**的唯一来源：每份程序配一个
  `.out`，`--backend all` 时对拍 native / wasm 输出；新增共享能力先加夹具，再实现两个后端（一侧缺失即失败）。
- native / wasm 的机制断言（产物形状、trap、ABI、WASM 拒绝面）留在模块 case / sidecar 的单后端用例。
- 需要跨模块 / 多包语义的目录各自带 `vuna.toml`；目录型负例把 `expected.*` 放在夹具目录里。

## 进程内断言（fixture 用例零子进程）

**fixture 用例（golden / error / check / check-session / lint / fix）不 spawn `vuna`**：
runner 直接调用编译器 / 工具链的导出函数，断言它们的**返回值**。

| 用例 | 进程内调用 | 断言 |
| --- | --- | --- |
| golden interp | `Interp.interpretFile`（或 `Dt.Eval.dtEvalFile` / 增量版） | 输出文本 == `.out` |
| golden check | `Dt.dtCheck` / `Dt.dtCheckModuleFile` | `OkC` 且无 error 级诊断（warning 允许） |
| golden compile | `Build.writeNativeToDir` | `OkC`；随后 `sh build.sh` + 跑 `prog` 仍子进程（执行产物无法替代） |
| 负例 check / compile | 同上 | `ErrC`（或 `OkC` 里的 error 级条目）→ 投影成 `.diag.json` 的键序列；compile 另断言输出目录未创建 |
| 包目录负例 | `Compile.checkPackage release True pkg` | 同上（`wantWarnings=True` 直接拿 warning） |
| 会话 check | `InProc.checkFileSessioned`（会话优先） | 诊断 == `.diag.json`；会话未命中即失败 |
| lint / fix | `Lint.Rules.lintSourceWith`（fixities 经 `FixityEnv.fixitiesForFile`）/ `Lint.Fix.fixLoop` | 文本 == `.out`；fix 后源码 == `.expected` 且再跑一遍幂等 |

**断言口径**（`packages/tools/test/app/Test/App/Expect.vuna`）：负例只比
`(severity, code, file, line, col)` 的**多重集** + 条数，不比 `message` / `fields` /
`labels.text`——文案由 `checks/lib/diag-style.sh` / `diag-raw.sh` 两个门禁守。顺序不锁
（`flushSarif` 与 `diagChildren` 的装配序不同，两列排序后逐项比）。路径归一：期望文件里的
`<ROOT>/tests/...`、`cases/...`、`./vuna.toml`、`<BASE>/lib/...` 由 `Expect.projFile` 压到
「相对 `tests/`」或 `packages/shared/base/`；无源位置的诊断投影成 `||0|0!<absent 理由>`。

**没有子进程回退**：进程内只有两条路径——增量会话（`Test/Pipeline/Session.vuna`，依赖接口 +
`AuxCache`）优先，不可用时**在同一进程内**退回全量精化；两条都不可用即用例失败（`ErrC`）。
`VUNA_ELAB_FULL=1` 是 CLI 语义，只出现在 sidecar / 模块 case 里，用于「摘要路径 vs 全量路径逐字节一致」的
对拍。进程内没有 `timeout(1)`：`elab_perf` 一族改用挂钟自测（`effTimeUs`），超
`caseTimeout` 即失败。

**子进程用例**：工具链里需要真实 CLI / 终端 / 多进程 store 的场景写成模块 case
`Test.Command` 或 sidecar（`[[observe]] exec`）；进程绑定由 suite discovery 与 sidecar 统一管理。
`requires` / `requires-env` 由 sidecar discovery 探针，缺项记 skip。

**诊断面与全量一致**：增量会话（`dtCheckSourceIncremental`）汇总 loader + `dtProgWarnings`；
无 `module` 头的入口语义文件由 `dtCheckEntrySourceIncremental` 在尾部补上 `warnUnusedDefsIn`
（只看本次精化且 span 落在该文件上的定义），带头的库模块不报未使用定义（导出面未知）。
负例的 check 仍一律走全量（`InProc.checkFile`）：错误诊断与 `.deny` 语义在全量收尾处产生。

## 增量构建桶（跨 run 持久）

golden/runtime case 的 native 代码生成产物按「生成文件集」分桶（`set-<key>`），桶放在
`--cache-dir`（默认 `.local/test-cache`）下的 `build/<编译器身份>-<base 哈希>/`（**run 级共享**）：

- 同 run 内：case 先把 `.s` 文件集与 `build.sh` 代码生成到自己私有的 staging 目录；桶名按
  staging 里 `.s` 文件的相对路径集合算（模块集相同 ⇒ 同一桶），桶里保留上回的 `build/`
  （`<单元>.o` + `<单元>.hash`）与上次链接出的 `prog`；
- 增量判据在 `build.sh` 里：每个 `.s` 用 `cksum` 内容哈希与自己上回的 `build/<单元>.hash`
  比对。base 各模块的 `.s` 跨 case 逐字节一致，全部命中、直接复用 `.o`；每个 case 只重编
  自己的模块（入口 `Main.s` 等）再按固定对象顺序重新链接；
- 桶名含编译器身份与 base 哈希，编译器/base 变了自动换桶（不会读到陈旧产物）；
- 并发：同一桶的 sync + `build.sh` 由桶内 `.lock` 串行化（跨桶 / 跨 run 都安全）；
  抢锁最多等 60s，超时后降级为不持锁运行，避免崩溃留下的锁永久阻塞。并发跑多个 suite
  时建议给其中一个传 `--cache-dir` 隔离，减少锁等待。
- `--cache-dir` 放构建桶、包内测试二进制缓存与测试临时根（对象库另在 `VUNA_PKG_STATE`）。

## 过滤、更新与重复运行

```console
vuna test --all                      # workspace 全部包（family + 包内模块 case）
vuna test --all --list | --inventory # 列出 case（id 带 owner 前缀）/ discovery JSONL
vuna test --all --pkg-tests-only --inventory  # 包内模块 case / sidecar 清单（suite 清单仍走 --inventory）
vuna test --all --names-file FILE      # 只跑文件里列出的 case 名（verify 切片执行用）
vuna-dev verify run --profile edit --host      # 仓库门禁入口（需要 VUNA_DEV）
vuna test --all --explain            # 列出每个 case 的输入、动作序列与断言来源（不执行）
vuna test --all --filter vunac/dt/03  # 按 case 名/tag 子串（跨 suite）
vuna test --all --cost fast|e2e      # 只跑 fast 层（golden/error/lint/fix）或 e2e 层（工具链 sidecar / 模块 case 用例）
vuna test --all --backend wasm | --matrix pure-cross | --area compiler-frontend
vuna test --all --shard 0/4          # 按耗时均衡切 4 份、只跑第 0 份（CI 分片）
vuna test --all --json               # 逐条 JSONL（kind=case/inner）+ 末尾 kind=summary
vuna test --all --audit-ledger       # 校验覆盖率账本与耗时基线（不执行 case）
vuna test --all --changed HEAD       # 仅跑 git diff 影响到的 case
vuna test --all --last-failed        # 重跑上次失败
vuna test --all --bless | --bless-diag   # 更新 golden .out / .diag.json
vuna test --all --watch | --audit | --timings  # 自动重跑 / 孤儿审计 / 最慢 10 个
vuna test --all --strict-skips       # 任何 skip 都算失败
vuna test --all --cache-dir DIR      # 覆盖测试对象库与构建桶根
vuna test --all --repeat 5 --seed 1  # 每个 case 重复 5 次，打印抖动表
```

- `--explain` 只做 discovery 与静态计划：family / sidecar 列出输入、由期望后缀推导的动作与期望
  文件；sidecar 列出 `run` / `exec` 与每条观测的 `Expect` 来源；模块 case 先列模块与源文件，再以
  `VUNA_CASE_EXPLAIN=1` 运行 wrapper 列出 inner case 名（不执行 inner case）。
- `--changed REV`：`git diff REV` 经 `Vuna.Toolkit.Changed` 分类。`lib/` 改动沿
  `[dependencies]` 反向闭包；`app/`、`tests/` 只影响自己包；`[app-dependencies]` /
  `[test-dependencies]` 的依赖方只影响其 app / tests。只改注释或空白判 `docs`，不跑 case；
  夹具改动仍按 `caseInputs` 精确匹配。按影响面切子集用 `--area`。
- `--last-failed`：失败 case 名写到 `.local/test-suite/last-failed`，重跑时按 id 过滤；
  空结果不会清空已有失败列表。
- `--bless`：golden 失败时把实际输出写回对应 `.out`；`--bless-diag` 用 `check/compile --json`
  的实际聚合文档写回 `.diag.json`（源码路径相对 cwd；环境路径归一化为 `<ROOT>`/`<BASE>`，
  本地与 nix 构建可比）。
- `--watch` 每 500ms 比较 suite cases / 工具链源码 mtime，变化即重跑；`--audit` 扫描 test 根下
  `cases/*/family/` 的 `.vuna`，未被 family case 或 sidecar 文本引用的夹具列出并 exit 1（`cases/codegen`
  是 metrics 固定输入，显式排除）；`--strict-skips` 把任何 skip 计为失败（`--fail-fast` 跳过与
  `# requires:` / `# requires-env:` 缺失都算；CI 使用）。
- 目录型夹具根部的 `.package-dir` 标记：check/compile 以该目录为 cwd 运行 `vuna <cmd> .`，
  用于包级诊断（`PKG_`/`LD_`），对应 family `pkg_err`（`entry = "lib/Main.vuna"`）。
- **`--repeat N --seed S`**：每个（过滤后的）case 跑 N 次。任一失败即整条失败；耗时取最慢一次；
  `jitter:` 行给出 `runs / min / max / spread / flips`，`--json` 的每个 case 增加
  `runs` / `minMs` / `maxMs` / `flips`。重复第 i 次用 `seed + i*7919`。`--repeat` 会放大墙钟，
  只在 bump / 手动用。

family discovery 对目录里每个夹具要求一个期望文件（阶段限定后缀或兼容裸后缀；目录型是
`expected.*`）；缺期望文件或矛盾组合生成 `Broken` case 并失败（防改名/放错目录静默漏跑）。
以 `.` 开头的隐藏项不算夹具：包状态目录 `.vuna` 同样以 `.vuna` 结尾，漏掉这条规则会在下次
discovery 里报 `__missing__`，也会让孤儿审计误报。

## 覆盖率账本、护栏与新增 case

- `checks/ledger/features.toml`：feature → case 选择器的账本；选择器支持 `owner/family/` 前缀、
  `owner/family/prefix*` 前缀与完整 id，`[aux]` 放刻意不认领的辅助 case。
  `vuna test --all --audit-ledger` 校验：每个 discovery case 至少被一个 feature / aux 认领；
  每个选择器至少命中一个 case（stale selector 失败）；`checks/ledger/costs.baseline` 没有已删除的
  case 名。
- 面积 / 负责人 / case 数不落盘：planner 每次直接读 `vuna test --all --inventory`（suite）与
  `--pkg-tests-only --inventory`（包内）。case 由源码文件与 `tests/cases/<name>/` 目录直接决定，
  没有可以被改掉而整族静默消失的 `[test.family.*]`。`vuna test --all --list` 是两边之和。
- inventory 每行是 `name` / `owner` / `family` / `cost` / `matrix` / `areas` / `backends` /
  `stages`。`stages` 是该 case **声明**的执行阶段（`check` / `session` / `interp` / `compile` /
  `run` / `lint` / `fix` / `exec`，闭合集合在 `Test.Stage`），由 family 旗标 + 期望文件后缀
  推导：`.out` 在 `interp` 可用时只记 `interp`，`.run.out` 记 `compile` + `run`，负例记
  `check`，sidecar 记 `exec`（带 `run` 观测的加 `compile` + `run`）。`--verify-compile` 与
  `checks/ledger/interp-compile.txt` 的退回编译是运行期选择，不进 `stages`。
  「编译执行次数」= `stages` 里含 `compile` 的 case 数，它是测试墙钟的主项：合并微程序降的是
  它，加一条进程内断言不动它。
- **默认护栏**（跑 suite 就生效，不依赖 `--audit` 开关）：
  - `audit/orphans`：已声明 family 目录里的每个夹具必须与某个 case 的 source 精确对应，
    否则注入一个失败 case。`--audit` 另有全 cases 的宽松报告，两者互不替代。
- **新增 case**：按被测对象选形态（上表），夹具放 `<pkg>/tests/cases/<family-dir>/`（正例
  `.out` / `.run.out`，负例 `.diag.json`，目录型给 `entry` + `expected.*`），用
  `vuna test <pkg> --only <family>/` 跑，`--bless` / `--bless-diag` 生成期望后人工检查；
  然后更新账本，最后 `vuna fmt` + 相关 suite 跑过。

局部运行（`--only` / `--filter` / `--area` / `--cost`）会把审计 case 一起过滤掉，符合预期；
切片按 inventory 选择，没有额外计数下限（见 [testing-gates.md](testing-gates.md)）。

## 相关阅读

- 门禁分组、CI 分片、native conformance、本地 check 命令：[testing-gates.md](testing-gates.md)
- 测试命令的 flag、退出码与 `vuna-dev` 边界：[cli.md](cli.md)
- 对象库与缓存布局：[cache.md](../compiler/cache.md)
- 自举锚点不变量与 fixed point：[bootstrap.md](../compiler/bootstrap.md)
# 测试架构（test-architecture）

本文讲测试体系的**实现结构**：执行路径、case 模型、frontend、断言与宿主解释。操作口径
（怎么写、怎么跑）见 [testing.md](testing.md)，门禁与基准见
[testing-checks.md](testing-checks.md)；对象库本身见 [cache.md](cache.md)。

## 1. 两层：通用库与仓库执行器

| 层 | 位置 | 职责 |
| --- | --- | --- |
| 通用测试库 | `packages/test/lib/Test/*`（模块 `Test.*`，只依赖 `vuna-base`） | `Case` / `Source` / `Driver` / `Meta` / `Engine` / `Expect` / `Observe` / `Action` / `Bundle` / `Host` / `Schedule` / `Report` / `Kit` |
| 仓库测试适配器 | `packages/test/app/Vuna/*`（插件 `vuna-test`） | 发现包内 typed / family / steps，适配成 `Test.Case`，经 `Test.Driver` / `Test.Engine` 执行，维护构建桶 |

`vuna test <pkg>` 的包内 typed 走 `packages/test/app/Vuna/TestRunner.vuna`：产出
`Test.Case`，由 `Test.Driver` / `Test.Engine` 选择和执行。

## 2. 执行路径

| 路径 | 入口 | 并行模型 | 超时 | 报告 |
| --- | --- | --- | --- | --- |
| **suite** | `vuna test --all` → `Test.Cli` → `Test.Run.runSuite` → `Test.Driver` | 单进程；`--jobs > 1` 且非 fail-fast 时 `Test.Driver.runIO` 按 LPT 分桶，桶体 `runTestRow` 收成 `Eff []` 后 `parMapEffWith`；每桶独立 `Env`（TMPDIR / 精化会话），steps 与普通 case 一起分桶、桶内顺序 | `Test.Engine` 协作式预算（跑完后 `applyTimeout`）；子进程 case 内部沿用 per-case 子进程超时 | `Test.Report` pretty / JSONL；耗时表 / `--timings` / `jitter` 行 |
| **typed wrapper** | `vuna test <pkg>` 的 `test/Typed/*.vuna` | 生成 wrapper 调 `Test.Harness.runTypedModule`（内部 `Test.Engine.runProjectMixed` + `Test.RealHost`）；选择条件经环境注入，外层 case 由同一 `Driver` 执行；命中输入寻址的二进制缓存时不产码 / 不链接 | `Test.Engine` 协作式预算 | 外层 `Test.Report`；inner 结果（id/status/ms）经 TSV 事件并入失败归因 |

要点：

- suite 只有一个执行器：discovery 在 `Test.App.Suite` 从包 manifest 的 `[test.family.*]` 为每个夹具构造 `Suite.Case`（元数据 +
  `caseBodyOf env`）；`Test.Run` 把 case 集装成 `Test.Source`，**选择 / 分片 / LPT / 报告 / 退出码
  全部交给 `Test.Driver`**（与 family / steps 同一条接缝）。`driverOf` 把 discovery case 绑定成可执行
  `Test.Case`：body 运行时按桶 `envTmp` 选独立的 suite `Env`（steps 走 `caseSteps` 路径），
  选择与执行用同一个对象，不再有 stub / 二次物化。`Run` 只保留 fixture 流水线、构建桶与
  suite 特有的审计/耗时表。
- 没有持久化的 verdict 缓存：golden / error / steps 每次都真正执行；内存里的
  `Test.Report.CaseResult` / `Summary` 只服务本次报告。可复用的只有输入寻址的模块状态（对象库）
  与包内测试的二进制构建缓存（`<cache-dir>/pkg-test/...`，见
  [testing.md](testing.md)「包内测试构建缓存」）——命中缓存仍会真正执行二进制。

## 3. Case 模型

`Test.Case`：

| 字段 | 语义 |
| --- | --- |
| `caseId` | 全局唯一 id（`<owner>/<family>/<name>`） |
| `caseMeta` | tag / tier / 标签（`layer:` / `matrix:` / `backend:`）/ lane / isolation / 超时预算 |
| `caseState` | `Ready` / `Skipped why` / `Broken why` |
| `caseBody` | `Eff [TestActionOp, TestEnv] Unit`，断言写进 `Bundle` |

`Meta` 默认 `Meta [] "fast" [] InProc Shared 0 0`：

- `labels : List String` 是核心唯一认识的目标描述；`--matrix` 命中 `matrix:<分类>` 或
  `layer:<层>`，`--backend` 命中 `backend:<目标>`。分类与后端的取值表在
  `Test.App.Matrix`（app 层），核心不 import 编译器 / 后端词汇。
- `isolation : Shared | Private`：**当前只是元数据**，没有执行器读取；真正的隔离由 case pipeline
  的 `store-isolated` steps 或显式私有目录完成。
- `tier` / `matrix` 是自由字符串；`area` 只以 `area:<名>` tag 存在。

选择与调度（`Test.Engine`）：

- 过滤顺序：id → tag → tier → matrix → 子串（id 或任一 tag 含子串）。
- `Test.Driver.shardBy` 是 suite / 包内测试共用的**按耗时 LPT 分片**（`--shard i/N`）；`Test.Engine.shard` 只是下标取模，保留给纯引擎用例。
- LPT 权重由 `Test.Driver.withCost` 注入；suite 用实测耗时表（`.local/test-suite/costs.tsv` 覆盖 `test/suite/costs.baseline`），
  包内测试用 case 的 `metaCostHint`（缺省 1）。

## 4. Frontend 与 case body

discovery 在 `Test.App.Suite` 从包 manifest 的 `[test.family.*]` 直接为每种夹具构造 `Case`：稳定元数据（id / tags / tier /
matrix / timeout / lane / inputs / cost hint / state）加一个 `caseBodyOf : Env -> Eff … Unit`
闭包；运行时由 `Test.Run` 的 `driverPrepare` 用桶的 `Env` 物化成 `Test.Case`。

| 夹具 | body |
| --- | --- |
| sidecar（`test/cases/<name>/case.toml`） | `Test.Runner`：`Test.Action` 的 `AExec` / `ARun` → `Test.Observe.Observation` → `Test.Expect` 数据断言 |
| golden（`.out` / `.interp.out` / `.run.out`） | `Test.App.Pipeline.Golden`：`.out` 默认只 interp，`--verify-compile` 才加 check / compile / build / run；跨后端按 matrix 分派 |
| error（`.diag.json`） | `Test.App.Pipeline.Error` + `Test.App.Pipeline.Diag`：结构化诊断、`--bless-diag` |
| `check-ok` / `check-error` | `Test.App.Pipeline.Check`：进程内 check |
| `check-session` | `Test.App.Pipeline.Check`：进程内会话优先；会话不可用即失败 |
| lint / fix | `Test.App.Pipeline.Lint`：进程内 lint / fix |
| runtime（`.run.err` / `.run.exit`） | `Test.App.Pipeline.Runtime`：compile+build+run |
| seed | `Test.App.Pipeline.Seed`：seed 编译器冒烟 |
| steps（`*.steps`） | `Run` 的 steps 执行器；`caseSteps` 非空时由 `caseBody` 选择 |

corpus body 的每一段执行（interp / check / compile / build / run / lint / fix）都投影成
`Test.Observe.Stage`（观测 + `Expect` + 名字 / 提示），由 `Test.App.Pipeline.Judge` 统一记录；
`case timeout` 也只有一处实现。控制流仍留在各 body（例如 compile 失败就不 build）。

发现失败不再是一个 case kind：`Case.caseState = Broken msg`，`Test.Engine` 直接产出失败结果。

发现规则：

- `[test.family.<name>]` 的 `dir`（相对包根）/ `kind` / `entry` / 阶段旗标 / tags / areas / matrix /
  timeout / exclude / include 决定 case 集合与元数据；`dir` 相对 suite 文件所在目录。
- 文件型 fixture 一个 `*.vuna` 一个 case；目录型（`entry`）一个子目录一个 case。
- 期望文件后缀决定阶段：`.out` / `.interp.out` / `.run.out` / `.run.err` / `.run.exit` /
  `.diag.json` / `.expected`；矛盾组合或缺失进入 `Broken`。详见
  [testing.md](testing.md) 的「阶段矩阵」。
- `steps` 一个 `*.steps` 一个 case；`# areas:` / `# tier:` / `# matrix:` 覆盖 family 默认，
  `# requires:` / `# requires-env:` 决定 skip，文本任意位置出现 `store-isolated` 用私有
  `${caseTmp}/state`。
- `compiler/seed` 在存在 `corpus/run/12_fact.vuna` 时自动追加，tier `integration`。

## 5. 断言与报告

suite body 与 steps 执行器都直接产出 `Test.Expect` 数据断言；steps 把一步的退出码 / 输出 /
文件投影成 `Observation`，再用 `checkObservation` 判期望，不再有独立的 `Assertion` 记录：

| 结构 | 位置 | 用途 |
| --- | --- | --- |
| `Test.Expect` / `Test.Bundle` | `packages/test/lib` | typed / suite；soft 断言 + 结构化事件 |
| `Test.Expect.Expect` / `Test.Observe` | `packages/test/lib` | 声明式断言池与观测投影：`checkObservation` / `checkCaseExpect` |
| `Test.Observe.Stage` | `packages/test/lib` | 一段已完成的观测 + `Expect`（+ 名字 / 提示）：`stageExpectations` / `stagesExpectations` |
| `Test.Action` | `packages/test/lib` | 只有 `AExec` 与 `ARun` 两个声明式动作 |
| `Test.App.Pipeline.Judge` | `packages/test/app/Test/App/Pipeline` | corpus 的统一判定：`Check` / 路径投影成观测、`case timeout`、`recordAll` |
| `Test.App.Pipeline.Diag` | `packages/test/app/Test/App/Pipeline` | 诊断投影：`severity|code|file|line|col` 规范行，交给核心 `EMultisetText` 比较 |
| `Test.App.Lock` | `packages/test/app/Vuna/Test/Lock` | 构建桶 `.lock` 协议（抢锁轮询 / 释放）；runner 与 `Pipeline.Build` 共用 |
| `Test.Run.StepAction` | `packages/test/app/Test/Run` | steps 的闭合动作：`SaRun` / `SaRead` / `SaCli` |

- `Test.Env.check` 是 soft：追加断言并继续；`hardFail` / `skipCase` / `exitCase` 中止当前
  case。`Test.Engine` 在 case 跑完后统一判 `Passed/Failed/Skipped` 并应用超时预算。
- 属性断言：`Test.Property` 用确定性 `Gen` / `Shrink` / `runProperty`（seed + size → 值，
  首个失败点贪心收缩）；`Test.Expect.forAll` 是纯谓词版本，`Test.Env.forAllE` /
  `forAllEff` 是 effectful 版本（失败把 `property` 事件写进 bundle）。
- `Bundle` 持有 events / stdout / stderr / expectations / artifacts / trace / skip；当前
  `Engine` 只写 events、expectations、skip（其余字段还没有写入者）。
- 诊断比较只比键：severity / code / file / line / col，投影成规范行后用 `EMultisetText` 按多重集比；消息文案由
  `checks/lib/diag-*.sh` 守。路径归一化为 `<ROOT>` / `<BASE>` / `<TMP>`，地址与时长分别
  归一化为 `<ADDR>` / `<DUR>`。
- 报告：统一走 `Test.Report`（pretty / JSONL / JUnit / list）；`Test.Run` 在结果上
  再做耗时表 / `--timings` / `jitter` / 汇总，`blessed` / `allow` 等状态仍由 pipeline 产生。
- `--explain` 不走 Engine：suite 读 discovery 记下的 `caseExplain`（corpus / steps），
  package 测试先列 typed / sidecar，再用 `VUNA_TYPED_EXPLAIN=1` 让 wrapper 只打印 inner case id。
- 重复运行：`Run.repeatBody` 在 body 层跑 N 次并写 `jitter` 事件；`finishResults` 打印
  `jitter:` 行。逐轮状态翻转数暂记 0，`resRuns` / `resMinMs` / `resMaxMs` 仍可用。

## 6. 宿主、mock 与进程内 action

- `Test.Host` 定义一阶 `HostOp`（print / eprint / read / write / exists / remove / run /
  clock / env / args）；解释器决定真实还是 mock。
- `runHostReal` 把 op 翻译成 `Base.Effect.*`；`HostRun` 经捕获 helper 落
  `procOutDir/stdout|stderr` 再读回，退出码 124/137 记超时。
- `runHostMock` 在 `MutRef HostMock` 上解释并记录调用；`runHostPure` 只允许固定时钟，
  其它宿主操作直接失败；`runHostClock` 只允许时钟。
- `TestActionOp` / `runScoped`：在引擎 handler 之外运行一段已检查子计算；suite body 用它
  调 check / interp / compile / lint / fix 等编译器动作。`CompilerKit`（compiler 包内）在
  typed case 里提供 `withPkg` / `evalExpr` / `checkSource` / `compileSource`。

## 7. 调度、状态与构建桶

suite 调度（`Test.Driver`）：

- `--jobs > 1` 且非 `--fail-fast`：`Test.Driver.runIO` 按 LPT 把 case 分到 N 个桶，桶体在
  `parMapEffWith` 里顺序执行；结果按全局下标稳定合并。每桶 `Env` 有独立 `envTmp` / 精化会话。
- `--fail-fast`：单桶顺序执行，失败后不再启动后续 case。
- `--shard i/N` 在分桶之前按耗时 LPT 分桶；`--all` 时桶下标按 suite 序号轮转，避免各
  suite 的重 case 撞在同一片。
- 耗时表：`test/suite/costs.baseline` + 本机 `.local/test-suite/costs.tsv`（同 id 覆盖、
  按 discovery 剪枝）；`--shard` 运行不写回。

构建桶与构建组：

- 构建桶为 `--cache-dir/build/<编译器身份>-<base 哈希>/set-<模块集 key>`，跨桶 / 跨
  run 共享；同一桶的 `sync + build.sh` 由 `.lock` 串行化（60s 超时降级）。
- 包内测试的构建桶是 `--cache-dir/build/<owner>/<serial|par-i>`：非入口模块的生成物与
  `.vuna-build` 跨 run 保留，同一桶的 codegen / `build.sh` 由 `.lock` 串行化；入口 `Main`
  每个 case 重写。typed wrapper 的逐模块生成都按 `<unit>.meta` 的输入键
  复用非入口 `.ml`（`VUNA_CODEGEN_REUSE=0` 关闭）。typed wrapper 也走
  `dtEvalTestEntry` + `compilePreparedTestEntry`，当前 typed 模块从源码精化、其余模块
  复用 clean 接口。
- steps 的 `build-group: <name>` 在 `<buildDir>/groups/<name>` 只执行一次，`.complete` /
  `.spec` 标记；`use-build` 注入 `VUNA_BUILD_<NAME>`。同名不同 spec 直接失败。
- 每次 run 在临时根写 `runner.pid`，下次启动清扫已死 run 根（有 `/proc` 时）。

状态：

- suite 未设置 `VUNA_PKG_STATE` 时用 `${envTmp}/store`；`vuna-run-tests` 默认
  `$HOME/.vuna/test-state`，CI 用 `mktemp` 私有根。
- 父进程只预热一次 `vuna check <base>`（e2e 由 check 脚本额外预热 base + compiler）；没有
  runner 内的 `check .`，44g 自己跑。
- 除 `store-isolated` 外，case 共享父进程状态；`--cache-dir` 只决定构建桶与测试临时根。

## 8. Observability

测试 runner **没有专门的 trace 集成**：

- `Bundle.bundleTrace` 只是字段，当前没有写入者；runner 不为 case 分配 trace 目录，也不把
  trace 关联到结果。
- 子进程继承 `VUNA_OBS` / `VUNA_OBS_*`，所以 suite 里的 `sh -c` 可以自行产 trace；
  `vuna-dev obs run|summarize|validate|convert` 是独立命令面。
- OCaml 后端生成 `#line`，诊断的 file/line/col 因此指向 `.vuna`。wasm / native 的
  `VUNA_OBS` 是 no-op 桩。
- `checks/vuna-obs-schema.sh` 是独立门禁（`VUNA_OBS=2` 的 trace 结构），不是 suite case。

## 9. CI 与测量

门禁实现见 [testing-checks.md](testing-checks.md)。与架构相关的固定点：

- `checks/registry.toml` 是 check 的唯一登记；`vuna-dev checks run` 直接跑脚本，
  `nix run .#ci -- <group>` 构建 Nix 派生，两者共享同一份 registry/groups。
- gate 4 片、e2e 8 片；每片是完整 case 集合的一部分（不采样），片内按 `--jobs` 桶并行。
- area 切片 + smoke 在 PR 上按标签选择；smoke 是 e2e 子集，完整 e2e 在计划里时去重。
- `vuna-test-ledger` 校验认领账本、`min_cases` / area 计数 / docs inventory 生成物和
  smoke 账本；`check-ledger.tsv` 给每个 check 唯一覆盖理由。
- 每个 check 打 `=== check-timing` / `=== suite-timing`，suite 另打逐 case `costs.tsv`。

## 10. 当前边界

- `Test.Bundle` 的 stdout / stderr / artifacts / trace 字段还没有写入者；报告主要读
  expectations 与 events。
- `Test.Case.metaIsolation` 没有执行语义；隔离由 case pipeline 的显式路径实现。
- `Lane = Process` 在 `Test.Engine` 里没有独立硬超时 / 崩溃隔离；它只影响纯并行分组。
- typed wrapper 内 jobs=1，`runProjectMixed` 的纯并行路径尚未在 `vuna test` 打开；外层
  `--jobs` 只并行模块。inner case 用 `--case` 选择；wrapper 把 id/status/ms 写成 TSV，外层报告能归因到具体 inner case，`--list` 仍只列模块级 id。
- `Test.Property` 支持多轮采样与 shrinking；`forAll` / `forAllE` / `forAllEff` 见
  [testing.md](testing.md)。

## 相关阅读

- 怎么写 / 怎么跑：[testing.md](testing.md)
- 门禁、shard、smoke、账本：[testing-checks.md](testing-checks.md)
- 对象库：[cache.md](cache.md)；包状态布局：[package-store.md](package-store.md)
- 性能读数与方法：[performance.md](performance.md)
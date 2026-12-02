# 测试架构（test-architecture）

本文讲测试体系的**实现结构**：执行路径、case 模型、frontend、断言与宿主解释。操作口径
（怎么写、怎么跑）见 [testing.md](testing.md)，门禁与基准见
[testing-checks.md](testing-checks.md)；对象库本身见 [cache.md](cache.md)。

## 1. 两层：通用库与仓库执行器

| 层 | 位置 | 职责 |
| --- | --- | --- |
| 通用测试库 | `packages/test/lib/Test/*`（模块 `Test.*`，只依赖 `vuna-base`） | `Case` / `Meta` / `Engine` / `Expect` / `Bundle` / `Host` / `Schedule` / `Report` / `Kit` |
| 仓库 suite 执行器 | `packages/dev/lib/Vuna/Test/*` + `Vuna.Dev.Test.*` | 发现 suite / corpus / steps，执行 legacy case，适配 `--engine next`，维护构建桶 |

`vuna test <pkg>` 的包内单测走另一条入口（`packages/toolchain/lib/Vuna/TestRunner.vuna`），
它复用 `Test.*` 做 typed wrapper，但普通 `test/*.vuna` 有自己的纯值 / `Eff` 判定。

## 2. 执行路径

| 路径 | 入口 | 并行模型 | 超时 | 报告 |
| --- | --- | --- | --- | --- |
| **legacy suite（默认，CI）** | `vuna-dev suite` → `Vuna.Cli.Suite` → `Vuna.Test.Run.runSuite` | 父进程 spawn `--worker i/N` 子进程；非 fail-fast 时动态领号（LPT 耗时队列），fail-fast 退静态 LPT 分片 | 子进程 `timeout -s TERM -k 10`；进程内 probe 跑完后 `timeoutAssert` | legacy `statusLine` / `summarize`；`--json` 单行对象；worker 通过 TSV 回传 |
| **`--engine next`** | `Run.runNext` | 单进程；`--jobs > 1` 且非 fail-fast 时按 `Test.Schedule` LPT 分桶，桶体 `runTestRow` 收成 `Eff []` 后 `parMapEffWith`；steps 与普通 case 一起分桶，桶内顺序 | `Test.Engine` 协作式预算（跑完后 `applyTimeout`）；case 体内部仍沿用 legacy 子进程超时 | `Test.Report` pretty / JSONL |
| **typed wrapper** | `vuna test <pkg>` 的 `test/Typed/*.vuna` | 生成 wrapper 调 `Test.Engine.runProjectMixed`；纯 `InProc` 组可并行、其余顺序。**wrapper 当前用 `defaultOpts`（jobs=1），实际不并行** | `Test.Engine` 协作式预算 | 失败打印 pretty 报告并 `exit 1` |
| **包内单测** | `vuna test <pkg>` 的顶层 `test/*.vuna` | `--jobs N`：每个测试文件一个子进程；默认 1 = 串行 | `VUNA_TEST_TIMEOUT`（默认 120s）；纯值测试靠核心求值 fuel | `ok` / `FAIL` + `N passed, M failed` |

要点：

- legacy 是默认引擎（`Vuna.Cli.Suite.suiteEngineOf` 缺省 `legacy`）；`--engine next` 是把
  legacy `Case` 包成 `Test.Case` 的**适配器**，case 体仍调用 legacy `runCase`，报告与计数
  交给 `Test.Engine`。`--engine next` 不支持 `--worker` 模式。
- CI 的 suite 门禁当前走 legacy（worker 进程隔离）：同一进程多桶并发写模块状态会撞
  `writeFileAtomic` 的临时文件（gh#499）。`--engine next` 保留为本地/对照入口。
- 没有持久化的 verdict 缓存：golden / error / steps 每次都真正执行；内存里的
  `CaseResult` / `Summary` 只服务本次报告。可复用的只有输入寻址的模块状态（对象库）。

## 3. Case 模型

`Test.Case`：

| 字段 | 语义 |
| --- | --- |
| `caseId` | 全局唯一 id（`<owner>/<family>/<name>`） |
| `caseMeta` | tag / tier / matrix / lane / isolation / 超时预算 |
| `caseState` | `Ready` / `Skipped why` / `Broken why` |
| `caseBody` | `Eff [TestActionOp, TestEnv] Unit`，断言写进 `Bundle` |

`Meta` 默认 `Meta [] "fast" "pure" InProc Shared 0`：

- `lane : InProc | Process`：当前只有 `runProjectMixed` 的 `matrix == "pure" && lane == InProc`
  会进入并行组；`Process` 没有独立的硬超时 / 崩溃隔离执行器，legacy 的子进程行为由
  `CaseKind` 决定，不看 lane。
- `isolation : Shared | Private`：**当前只是元数据**，没有执行器读取；真正的隔离由 legacy
  的 `store-isolated` steps 或显式私有目录完成。
- `tier` / `matrix` 是自由字符串；`area` 只以 `area:<名>` tag 存在。

选择与调度（`Test.Engine`）：

- 过滤顺序：id → tag → tier → matrix → 子串（id 或任一 tag 含子串）。
- `Test.Engine.shard` 只是**下标取模**；legacy `Run.applyShard` 才是按耗时均衡分片。
- `planJobs` 的 LPT 权重固定为 1，不接耗时表；耗时表只在 `Vuna.Test.Run` 的 legacy LPT 里用。

## 4. Frontend 与 CaseKind

仓库 suite 有九种 `CaseKind`（`Vuna.Test.Suite`）：

| kind | 形态 | 执行 |
| --- | --- | --- |
| `CGolden` | 正例：interp / check / compile / run | 进程内 check/compile；`build.sh` + 产物执行为子进程 |
| `CError` | 负例：结构化诊断 | 进程内 check/compile；比较 `.diag.json` |
| `CCheck` | `check-ok` / `check-error` | 进程内 check |
| `CSessionCheck` | 单文件会话诊断 | 进程内会话优先；会话不可用即失败 |
| `CLint` / `CFix` | lint 输出 / fix 后源码 | 进程内 lint / fix |
| `CRuntime` | compile+build+run 的退出码 / stderr | 子进程 |
| `CSeed` | seed 编译器冒烟 | 子进程（私有接口目录） |
| `CSteps` | 声明式 steps | `run:` 步 `sh -c` 子进程；`cli:` 步进程内分派产品命令；`read:` 步读文件 |
| `CBroken` | 发现失败 | 直接失败 |

发现规则：

- `[family.<name>]` 的 `dir` / `kind` / `entry` / 阶段旗标 / tags / areas / matrix /
  timeout / exclude / include 决定 case 集合与元数据；`dir` 相对 suite 文件所在目录。
- 文件型 fixture 一个 `*.vuna` 一个 case；目录型（`entry`）一个子目录一个 case。
- 期望文件后缀决定阶段：`.out` / `.interp.out` / `.run.out` / `.run.err` / `.run.exit` /
  `.diag.json` / `.expected`；矛盾组合或缺失一律 `CBroken`。详见
  [testing.md](testing.md) 的「阶段矩阵」。
- `steps` 一个 `*.steps` 一个 case；`# areas:` / `# tier:` / `# matrix:` 覆盖 family 默认，
  `# requires:` / `# requires-env:` 决定 skip，文本任意位置出现 `store-isolated` 用私有
  `${caseTmp}/state`。
- `compiler/seed` 在存在 `corpus/run/12_fact.vuna` 时自动追加，tier `integration`。

## 5. 断言与报告

当前有**三套**断言结构，统一只发生在 `--engine next` 适配层：

| 结构 | 位置 | 用途 |
| --- | --- | --- |
| `Test.Expect` / `Test.Bundle` | `packages/test/lib` | typed / next；soft 断言 + 结构化事件 |
| `Vuna.Test.Expect`（`ExpectDiff`） | `packages/dev/lib` | legacy 诊断投影：`severity|code|file|line|col` 多重集 |
| `Vuna.Test.Run.Assertion` | `packages/dev/lib` | legacy suite 内部断言（exit / contains / eq / absent / timeout） |

- `Test.Env.check` 是 soft：追加断言并继续；`hardFail` / `skipCase` / `exitCase` 中止当前
  case。`Test.Engine` 在 case 跑完后统一判 `Passed/Failed/Skipped` 并应用超时预算。
- 属性断言：`Test.Property` 用确定性 `Gen` / `Shrink` / `runProperty`（seed + size → 值，
  首个失败点贪心收缩）；`Test.Expect.forAll` 是纯谓词版本，`Test.Env.forAllE` /
  `forAllEff` 是 effectful 版本（失败把 `property` 事件写进 bundle）。
- `Bundle` 持有 events / stdout / stderr / expectations / artifacts / trace / skip；当前
  `Engine` 只写 events、expectations、skip（其余字段还没有写入者）。
- 诊断比较只比键：severity / code / file / line / col，排序后按多重集比；消息文案由
  `checks/lib/diag-*.sh` 守。路径归一化为 `<ROOT>` / `<BASE>` / `<TMP>`，地址与时长分别
  归一化为 `<ADDR>` / `<DUR>`。
- 报告：typed / next 用 `Test.Report`（pretty / JSONL / JUnit / list）；legacy 用
  `statusLine` / `summarize`，另有 `blessed` / `allow` / `cached` 等状态字符串。
- 重复运行：legacy `CaseResult` 带 `resRuns` / `resMinMs` / `resMaxMs` / `resFlips`，
  `--repeat` 聚合后 `statusLine` 显示 `(Nx min-maxms)`、`finishResults` 打印 `jitter:`
  行；next 适配层把同一信息写进 `jitter` 事件。worker TSV 额外序列化这四列（旧 6 列
  文件按 `runs=1` 读回）。

## 6. 宿主、mock 与进程内 action

- `Test.Host` 定义一阶 `HostOp`（print / eprint / read / write / exists / remove / run /
  clock / env / args）；解释器决定真实还是 mock。
- `runHostReal` 把 op 翻译成 `Base.Effect.*`；`HostRun` 经捕获 helper 落
  `procOutDir/stdout|stderr` 再读回，退出码 124/137 记超时。
- `runHostMock` 在 `MutRef HostMock` 上解释并记录调用；`runHostPure` 只允许固定时钟，
  其它宿主操作直接失败；`runHostClock` 只允许时钟。
- `TestActionOp` / `runScoped`：在引擎 handler 之外运行一段已检查子计算；legacy 适配层用
  它把 `runCase` 包成 `Test.Case`。`CompilerKit`（compiler 包内）在 typed case 里提供
  `withPkg` / `evalExpr` / `checkSource` / `compileSource`。

## 7. 调度、状态与构建桶

legacy 调度：

- 非 fail-fast：worker 从 LPT 耗时队列**动态领号**（`resultsDir/claim-<pos>` 原子目录），
  长 case（≥3s）另抢 `heavy-<i>` token，最多 `max(1, workers/4)` 个并发；抢不到轮询 30s
  后降级为不持 token。
- fail-fast：静态 LPT 分桶，失败后为剩余 case 写 skip。
- `--shard i/N` 在 worker 之前按耗时均衡分桶；`--all` 时桶下标按 suite 序号轮转，避免各
  suite 的重 case 撞在同一片。
- 耗时表：`test/suite/costs.baseline` + 本机 `.local/test-suite/costs.tsv`（同 id 覆盖、
  按 discovery 剪枝）；`--shard` 运行不写回。

构建桶与构建组：

- 构建桶为 `--cache-dir/build/<编译器身份>-<base 哈希>/set-<模块集 key>`，跨 worker / 跨
  run 共享；同一桶的 `sync + build.sh` 由 `.lock` 串行化（60s 超时降级）。
- steps 的 `build-group: <name>` 在 `<buildDir>/groups/<name>` 只执行一次，`.complete` /
  `.spec` 标记；`use-build` 注入 `VUNA_BUILD_<NAME>`。同名不同 spec 直接失败。
- 每次 run 在临时根写 `runner.pid`，下次启动清扫已死 run 根（有 `/proc` 时）。

状态：

- legacy 不设置默认 `VUNA_PKG_STATE`：未设置时各包写自己的 `.vuna`；`vuna-run-tests` 默认
  `$HOME/.vuna/test-state`，CI 用 `mktemp` 私有根。
- `--engine next` 未设置 `VUNA_PKG_STATE` 时用 `${envTmp}/store`。
- 父进程只预热一次 `vuna check <base>`（e2e 由 check 脚本额外预热 base + compiler）；没有
  runner 内的 `check .`，44g 自己跑。
- 除 `store-isolated` 外，case 共享父进程状态；`--cache-dir` 只决定构建桶与测试临时根。

## 8. Observability

测试 runner **没有专门的 trace 集成**：

- `Bundle.bundleTrace` 只是字段，当前没有写入者；runner 不为 case 分配 trace 目录，也不把
  trace 关联到结果。
- 子进程继承 `VUNA_OBS` / `VUNA_OBS_*`，所以 suite 里的 `sh -c` 可以自行产 trace；
  `vuna-dev obs run|summarize|validate|convert|render|merge|symbols|serve` 是独立命令面。
- OCaml 后端生成 `#line`，诊断的 file/line/col 因此指向 `.vuna`；`vuna-dev obs symbols`
  从 split 产物抽符号。wasm / native 的 `VUNA_OBS` 是 no-op 桩。
- `checks/vuna-obs-schema.sh` 是独立门禁（`VUNA_OBS=2` 的 trace 结构），不是 suite case。

## 9. CI 与测量

门禁实现见 [testing-checks.md](testing-checks.md)。与架构相关的固定点：

- `checks/registry.toml` 是 check 的唯一登记；`vuna-dev checks run` 直接跑脚本，
  `nix run .#ci -- <group>` 构建 Nix 派生，两者共享同一份 registry/groups。
- gate 4 片、e2e 8 片；每片是完整 case 集合的一部分（不采样），片内 legacy worker 并行。
- area 切片 + smoke 在 PR 上按标签选择；smoke 是 e2e 子集，完整 e2e 在计划里时去重。
- `vuna-test-ledger` 校验覆盖率账本、`min_cases` / area 计数 / docs inventory 生成物和
  smoke 账本；`check-ledger.tsv` 给每个 check 唯一覆盖理由。
- 每个 check 打 `=== check-timing` / `=== suite-timing`，suite 另打逐 case `costs.tsv`。

## 10. 当前边界

- `Test.Fixture`（setup/teardown）有类型定义，但没有执行者；不要把它当可用 API。
- `Test.Bundle` 的 stdout / stderr / artifacts / trace 字段还没有写入者；报告主要读
  expectations 与 events。
- `Test.Case.metaIsolation` 没有执行语义；隔离由 legacy 的显式路径实现。
- `Lane = Process` 在 `Test.Engine` 里没有独立硬超时 / 崩溃隔离；它只影响纯并行分组。
- typed wrapper 当前 jobs=1，`runProjectMixed` 的纯并行路径尚未在 `vuna test` 打开。
- `Test.Property` 只采样一个值，没有 shrinking / 多轮；`forAll` 也只检查第一个样本。
- gh#499：`--engine next` 的进程内多桶并发写模块状态会撞 `writeFileAtomic`；suite 门禁
  暂走 legacy。

## 相关阅读

- 怎么写 / 怎么跑：[testing.md](testing.md)
- 门禁、shard、smoke、账本：[testing-checks.md](testing-checks.md)
- 对象库：[cache.md](cache.md)；包状态布局：[package-store.md](package-store.md)
- 性能读数与方法：[performance.md](performance.md)
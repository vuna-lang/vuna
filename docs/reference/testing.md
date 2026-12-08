# 测试体系（testing）

本文覆盖原生 suite（`vuna test`）、corpus 分类与包上下文夹具；Nix checks 清单、
后端自举 conformance、本地开发与性能基准见 [testing-checks.md](testing-checks.md)。
种子不变量与 rotation 见 [bootstrap.md](bootstrap.md)。

## 选择测试形态

写测试前先按「被测对象」选形态；三种写作形态共用对象库与 `Test.Expect` 断言，但入口与隔离级别
不同。`matrix` 不是独立形态，是 component 的后端执行模式：

| 形态 | 放哪 | 入口 | 断言 / 期望 | 真实示例 |
| --- | --- | --- | --- | --- |
| **typed** | `<pkg>/test/Typed/<Name>.vuna`（只扫一层） | `vuna test <pkg>` | `export cases : List Test.Case.Case`，`Test.Kit` + `Test.Expect` | `packages/obs/test/Typed/Smoke.vuna`、`packages/vunac/test/Typed/Elab.vuna` |
| **sidecar** | `<pkg>/test/cases/<name>/case.toml` | `vuna test <pkg>` | 声明式 `run` / `exec` + `exit` / `out-equals` 等 `Test.Expect` | `examples/multi/test/cases/greet/case.toml` |
| **component** | `<pkg>/test/corpus/<family-dir>/` | `vuna test` | 期望文件后缀（`.out` / `.diag.json` / …） | `packages/vunac/test/corpus/run/01_arithmetic.vuna`、`corpus/dt_err/13_unknown_ctor.vuna` |
| **scenario** | `<pkg>/test/steps/*.steps` | `vuna test` | 行式 DSL（`run:` / `exit:` / `out-*` / `file-*`） | `packages/cli/test/steps/90_steps_dsl.steps`、`92_build_group.steps` |
| **matrix** | 仍是 component 夹具，family `matrix = "pure-cross"` / `effect-*` | `vuna test --backend …` | 同一份 `.out` 在三端逐字一致 | `packages/vunac/test/corpus/pure_cross/02_dobind_reuse.vuna`、`corpus/effect/common/26_eff_console.vuna` |

最短路径：

```console
# 包内 typed
nix run .#vuna -- test packages/obs
nix run .#vuna -- test packages/vunac --filter Typed/Elab

# component / scenario（推荐用 driver，和 CI 同口径）
nix run .#vuna-run-tests -- --only compiler/run/01_arithmetic
nix run .#vuna-run-tests -- --only cli/steps_native/90_steps_dsl

# 单个 suite 文件
nix run .#vuna -- test packages/vunac --only run/01

# 写完格式化
nix run .#vuna -- fmt <改动的文件或目录>
```

`typed` 需要编译器内部路径时用
`packages/vunac/test/Support/CompilerKit.vuna`（`withPkg` / `evalExpr` / `checkSource` /
`compileSource`），它在 `test/Support/`，不会被 `vuna test` 当作用例发现。

## sidecar case（`test/cases/<name>/case.toml`）

包内测试的声明式形态：一个目录一个 case，`case.toml` 只写输入、动作与断言。
框架只有两个动作——`exec`（起一个子进程）与 `run`（构建并运行被测程序）；进程内的
定制测试仍是 typed 形态的普通 Vuna 代码。两种形态在同一个 `vuna test <pkg>` 里执行。

```toml
[case]
id = "cases/greet"

[input]
package = "."              # run 的目标；省略时用所在包根

[[observe]]
run = []                   # 构建并运行程序，参数透传
exit = 0
out-equals = "hello"

[[observe]]
exec = ["sh", "-c", "printf hi"]
exit = 0
out-equals = "hi"

[cross]
of = [0, 1]                # 多个观测的输出一致
expect = "text"

[policy]
timeout = 60
```

- 观测产出统一形状：退出码 / stdout / stderr / 超时 / 进程内值 / 会话逐轮输出 / 产物；
  断言池是 `EText` / `EBytes` / `EExit` / `EFile` / `EMultisetText` / `EValue` / `ECross` /
  `ETurn` / `EContains` / `ENotContains` / `EFileExists` / `EFileAbsent`（`Test.Expect`）。
- `run` 走 `vuna run <input> -- <args>`，执行侧剥掉 `build.sh` 开头连续的 `compile` / `built` /
  `skipped (library)` 进度行，所以断言看到的是被测程序自己的 stdout。
- `exec` 的 argv 里 `$VUNA` / `$TMPDIR` / `$PKG` 在执行时展开。
- 解析失败是 discovery 失败（`Broken`），不静默跳过；`--filter` / `--only` 同时作用于 typed
  与 sidecar（sidecar 的相对 id 是 `sidecar/<目录名>`）。

## family 配置

`[test.family.<name>]` 的字段与默认值（`Test.App.Suite` 解析）：

| 字段 | 作用 | 默认 |
| --- | --- | --- |
| `dir` | 夹具目录，相对 suite 文件所在目录（即 `<pkg>/test`） | 必填 |
| `kind` | `auto` / `golden` / `error` / `check-ok` / `check-error` / `check-session` / `lint` / `fix` / `steps` | `auto` |
| `entry` | 目录型 family 的入口文件；设置后每个子目录一个 case | 无 |
| `interp` / `check` / `compile` / `run` | 各阶段上限（关掉即不跑）；`.out` 默认解释优先，编译由 `--verify-compile` 打开 | `true` / **`false`** / `true` / `true` |
| `compare_interp` | 要求 interp 与 run 输出一致（只有两者都跑时生效） | `true` |
| `tags` / `areas` | 附加 tag / 影响面（派生 `area:*`） | `[]` |
| `timeout` | case 超时秒数 | `[test].timeout`（300） |
| `exclude` / `include` | 文件名子串排除 / 白名单 | `[]` |
| `matrix` | 后端矩阵分类（`tool` / `pure` / `pure-cross` / `effect-*`） | `tool` |

注意 `check` 默认是 `false`：语言 fixture 要跑 check 阶段必须显式写 `check = true`。
`kind = "error"` 与 `auto` 走同一条「按期望文件后缀推导」的路径，只是语义提示。

**`.out` 的执行策略**：默认 `--exec=auto`，对 `interp = true` 的纯 case 只跑进程内解释，
不再 `compile + build + run`；需要同时验证 codegen / runtime 时加 `--verify-compile`
（夜间 `checks.vuna-tests-verify` / 发布前全量）。`.run.out` / `.run.err` / `.run.exit`
仍然只走编译执行，`effect-*` 与跨后端矩阵也不受影响。暂时不能解释的 case 逐行列在
`test/suite/interp-compile.txt`（case id，不含 `.vuna`）；未登记的 interp 失败按用例失败处理，
防止把真实回归静默降级成编译。`--exec=compile` 可对单次 run 强制旧行为。

## 原生测试：`vuna test`

repo 自测由 `vuna test <pkg>` 驱动（原生 Vuna 实现，不是 shell
编排）。核心分层：

- 包 `vuna.toml` 的 `[test.family.<name>]`：按目录约定把夹具展开成 golden/error case；
  `dir` 相对包根（通常写 `test/corpus/...`）；`[test]` 放包的 jobs / timeout 默认；
  case id 是 `<owner>/<family>/<相对路径>`；
- `<test 根>/steps/*.steps`（当前 `packages/*/test/steps`）：声明式步进用例（一套行式 DSL，见下）；
- 执行器在 `packages/test/app/Vuna/Test/{Suite,Run}.vuna`（插件 `vuna-test` → `vuna test`）；
  discovery 在 `Test.App.Suite` 直接构造 `Suite.Case`（元数据 + `caseBodyOf env`），`Test.Run`
  把它装成 `Test.Source`，**选择 / 分片 / 并行 / 报告 / 退出码由 `Test.Driver` 统一执行**（与 family / steps
  同一条接缝）；`Test.App.Pipeline.*` 的 body 统一写 `Test.Expect`。
  `--jobs > 1` 且非
  `--fail-fast` 时把 case 按 LPT + `parMapEffWith` 分桶：每桶独立 `Env`（TMPDIR / 精化
  `Session`；构建桶共享 run 级目录），桶体由 `Base.Effect.TestRow.runTestRow` 收成 `Eff []`；
  steps 也按耗时进桶（桶内顺序、桶间并行），结果按全局下标合并。`--jobs 1` 是 k=1 逃生口。
- 与 vuna 无关的通用层在 `packages/test`（`vuna-test`，模块 `Test.*`：Case / Expect /
  Host / Schedule / Engine / Report / Bundle / Project / Property / Env / Harness / RealHost /
  Kit / Matrix，只依赖 `vuna-base`）。
  `Test.Engine` 是唯一解释器：`TestEnv` handler 负责环境快照 + bundle 累加与宿主请求转发，
  提供 id/tag/tier/矩阵/子串过滤、`i/N` 分片、顺序执行与失败聚合；报告有 pretty / JSONL /
  JUnit / `--list` 渲染，超时按「跑完后判预算」的协作式语义处理；运行时跳过用 `skipCase`
  记录原因并中止当前 case，引擎记 `Skipped`（`--strict-skips` 时计为失败）。
  `Test.Host` 定义 case 体可见的宿主操作（console / fs / process / clock / env / args）与两套
  解释：`runHostMock` 在内存表上执行并记录调用，`Test.RealHost`（`packages/test`）用
  `Base.Effect.*` 实现 real 解释（子进程经捕获 helper 落到 `procOutDir`）；
  `runProjectWith` 接受解释器，`runProject` 是只装时钟的兼容入口。
  case 体行里另有 `TestActionOp`：适配层把进程内 action（check / interp / compile …）`scope`
  成子计算后经 `runScoped` 交给它，子计算的其余效应由引擎之外的外层 handler 链解释。
  `TestActionOp` 的 `ret` 是恒等，引擎用 `handleScopedDirect` 直接执行子计算（不嵌套
  `Effect.Deep` handler），因此 scoped 里可以跑完整包加载 / 求值；`handleScoped` 仍用于
  `ret` 会包装结果的 handler（如 `Exn.Try`）。
  调度：`Test.Schedule.lpt` 按耗时 LPT 分桶，`runPar` 用 `parMapEffWith` 每桶一个 worker、
  结果按全局下标稳定合并（`k <= 1` 顺序执行，worker 内不再嵌套并行）。
  `Test.Expect` 统一失败结构（path / expected / actual / diff / hint），soft 断言全收集、
  `hardFail` 中止；诊断投影成 `severity|code|file|line|col` 规范行后用 `EMultisetText` 比较；归一化覆盖路径
  （`<ROOT>` / `<BASE>` / `<TMP>`）、`0x...` 地址与 `us`/`ms`/`s` 时长。

### typed frontend（`test/Typed/*.vuna`）

包内 `test/Typed/<Name>.vuna` 是一个普通模块（`module Typed.<Name> where`），导出
`cases : List Test.Case.Case`：

```vuna
module Typed.Smoke where
import Base
import Test.Case
import Test.Env
import Test.Expect

import Test.Kit

export cases : List Case
cases = [caseOf "smoke/eq" (check (expectEq "eq" "a" "a"))]
```

`vuna test` 会为每个 typed 模块生成 wrapper 入口，wrapper 只 import typed 模块并调用
`Test.Harness.runTypedModule`：运行目录与选择条件都在运行时从环境读，模块内部用
`Test.Engine.runProjectMixed` + `Test.RealHost` 执行 `cases`（wrapper 内 jobs=1，纯
`InProc` 并行暂未打开；外层 `Test.Driver` 仍按 `--jobs` 在模块之间并行）。失败时
wrapper 打印一次 pretty 报告并 `exit 1`，外层把这份输出并入失败详情（非超时失败不再
实时转发，避免同一份报告出现两次）。

`--list` 仍只到模块级（`Typed/<Name>.vuna`）；模块内部 case id 在运行时加上
`"<模块 id>::"` 前缀（例如 `compiler/typed/Typed/Elab.vuna::typed/elab/arith`），
`--case PAT` 按这个 id 的子串只跑匹配的 inner case。`--case` 会选中作用域里的全部 typed
模块；没有命中的模块只告警、不算失败，配合 `--filter Typed/Elab` 可先缩到单个模块。
文件级 `--filter` / `--only` 也会转发给 wrapper；选择条件走环境变量，不改变 wrapper
源码或缓存键。

需要跑编译器进程内路径（parser / elab / check / interp）时用
`runScoped (scope …)` 包住 `Eff [FsOp, EnvOp, ProcessOp]` 的调用，示例见
`packages/vunac/test/Typed/Elab.vuna`。模块要 import `Test.*` 时在包 manifest 里
声明 test-only 依赖：

```toml
[test-dependencies]
vuna-test = "../test"
```

`[test-dependencies]` 只在 `vuna test` 的测试上下文加载（正常 build / seed 不加载）；示例见
`packages/obs/test/Typed/Smoke.vuna`。进 seed 的包加这个 section 时先确认当前 seed 仍能
构建该包（`nix build .#vunac-ocaml-seed`），需要时先按 [bootstrap.md](bootstrap.md) 轮换。

需要调编译器进程内路径时，用 compiler 包内的 `test/Support/CompilerKit.vuna`
（`import Support.CompilerKit`）：它依赖 `Vunac.*` 与 `PackageContext`，因此不能
放进只依赖 base 的 `vuna-test`，也不会被 `vuna test` 当作用例发现。组合子：

- `withPkg` / `withPkgCheck`：在当前包上下文里跑 `Eff [FsOp, EnvOp, ProcessOp]` 动作；
- `evalExpr expr`：REPL 口径求值，返回 `Check String`；
- `checkSource name source`：把片段写到 `<pkg>/.typed-tmp` 后 `dtCheck`，返回诊断列表；
- `compileSource name source`：片段当入口编译到 `.typed-tmp/compile-<name>`，返回单元数。

示例见 `packages/vunac/test/Typed/{Elab,Check,Compile}.vuna`。

### 包内测试构建缓存（`--cache-dir`）

typed 模块的 wrapper 第一次运行会走 DT 精化 → codegen → `build.sh` 链接；成功后把二进制放到
`<cache-dir>/pkg-test/<owner>/<key>/bin/vuna-test`。key 由 typed 模块源码、
wrapper 源码、typed 模块与 wrapper 固定 import 的传递闭包、测试上下文、manifest、编译器身份
与 `ffi` 摘要组成；`--filter` / `--case` 等选择条件走运行时 env，不影响 key。命中后直接执行
缓存二进制，跳过精化 / 产码 / 链接；`built` 标记只在链接成功后写入。

跨 run 的构建桶：非入口模块的生成物与 `.vuna-build` 留在
`<cache-dir>/build/<owner>/<serial|par-i>`（并行桶用 `par-i`，串行用 `serial`）；同一桶的
codegen / `build.sh` 由 `.lock` 串行化。二进制缓存 miss 时，非入口 `.cmx` 仍命中 stamp，
只重编入口 `Main` + 链接；首个 case 不再重编整条闭包。

测试上下文（`packageTestContext`）的接口影子写允许按入口闭包**部分写入**：不再要求一次
覆盖全部 `[export].modules`。依赖接口热时，第一个入口写完后，后续入口只精化自己的新模块
（`bodies-done` 的 defs 从整包降到个位），非入口模块从接口复用。

逐模块 codegen 文本复用：构建桶里的 `.codegen-reuse/<模块>.meta` 记录模块键（输入摘要
`cmAddr` + 编译器二进制身份）、输出路径与直接依赖；键命中且 `.ml` 存在时跳过该模块的
lowering / 生成，只生成入口 `Main`。typed wrapper 的冷构建走这套：
`dtEvalTestEntry` + `compilePreparedTestEntry`（当前 typed 模块从源码精化，其余模块复用
clean 接口）。`VUNA_CODEGEN_REUSE=0` 关闭复用（排障 / A-B 对拍）。

默认缓存根与 suite 相同：`<项目根>/.local/test-cache`；`--cache-dir DIR` 可覆盖（相对路径按
项目根解析）。缓存按入口内容增长，直接清空 `<cache-dir>/pkg-test` 即可回收。

### 属性测试（`Test.Property`）

`packages/test/lib/Test/Property.vuna` 提供确定性生成器与收缩器：

- `Gen a`（`genRun seed size`）+ `mapGen` / `genConst` / `genIntRange` / `genBool` /
  `genChar` / `genString` / `genList` / `genMaybe` / `genPair` / `oneOfGen`；
- `Shrink a`（`shrinkRun`）+ `noShrink` / `shrinkInt` / `shrinkList` / `shrinkString`；
- `mkProperty name gen shrink render`（默认 seed=1 / size=16 / runs=100），
  `withSeed` / `withSize` / `withRuns`；
- `runProperty`：按 `runs` 递增种子采样，首个失败点贪心收缩，返回
  `Counterexample`（seed / size / 原值 / 收缩值 / 步数 / 轮数）；
- `Test.Expect.forAll`（纯谓词）与 `Test.Env.forAllE` / `forAllEff`（effectful 谓词；
  失败写 `property` 事件 + 失败断言）。

现有属性用例：

- `packages/vunac/test/Typed/Property.vuna`：CST `roundtripOk`、checker determinism
  （同一 `module` 源码两次 `checkSource` 的规范诊断编码一致）；
- `packages/toolchain/test/Typed/Property.vuna`：`format(format(x)) == format(x)`；
- `packages/ir/test/Typed/Codec.vuna`：60 个确定性种子的 IR codec encode/decode 往返；
  `Vuna.Ir.Model` 与 `Test.*` 同模块可编译，这条同时守住该组合。

property 用例属于 typed / 包内测试，用 `vuna test <pkg>` 跑；不进 PR 门禁，nightly 的
`pkg-shard` / `suite` 组覆盖。

```console
vuna test --all                      # workspace 全部包（family + 包内 typed）
vuna test --all --list               # 列出所有 case（id 带 owner 前缀）
vuna test --all --explain            # 列出每个 case 的输入、动作序列与断言来源（不执行）
vuna test packages/vunac --only dt   # 只跑一个包的 owner/family/id 子串
vuna test --all --filter compiler/dt/03  # 按 case id/tag 子串（跨 suite）
vuna test --all --tier fast          # 只跑 fast 层（golden/error/lint/fix）
vuna test --all --tier e2e           # 只跑 e2e 层（steps）
vuna test --all --backend wasm       # 只跑 matrix 允许 wasm 的 case
vuna test --all --matrix pure-cross  # 只跑三端差分精选集
vuna test --all --filter layer:effect  # 按层次 tag 筛选
vuna test --all --area compiler-frontend  # 只跑前端影响面（PR 切片同口径）
vuna test --all --jobs 16            # 显式并行度（覆盖 auto）
vuna test --all --shard 0/4          # 按耗时均衡切 4 份、只跑第 0 份（CI 分片）
vuna test --all --timeout 240        # 每个 case 预算的上限（秒；更紧的 family 值仍生效）
vuna test --all --json               # 机器可读汇总（每个 suite 一行）
vuna test --all --inventory          # discovery JSONL（id / owner / family / tier / matrix / areas）
vuna test --all --audit-ledger       # 校验覆盖率账本与耗时基线（不执行 case）
```

### 解释 case（`--explain`）

`--explain` 只做 discovery 与静态计划，不执行 case：

- corpus / steps：输入路径 + 期望后缀推导出的动作（`interp` / `compile+run` / `check` /
  `lint` / `fix`）与期望文件；steps 逐条列出 `run:` / `read:` / `cli:` 与断言指令。
- sidecar：`run` / `exec` 动作与每条观测的 `Expect` 来源。
- typed：先列模块与源文件，再以 `VUNA_TYPED_EXPLAIN=1` 运行 wrapper 列出 inner case id
  （wrapper 不执行 inner case，因此不需要测试通过）。

```console
$ vuna test examples/multi --explain
case multi/typed/Typed/Smoke.vuna
  input: examples/multi/test/Typed/Smoke.vuna
  action: run typed module Typed.Smoke
  inner: multi/typed/Typed/Smoke.vuna::smoke/len
case multi/cases/greet
  input: examples/multi
  observe: run
    expect: text, exit
  observe: exec sh -c printf hello
    expect: text, exit
```

### 覆盖率账本（`test/coverage.toml`）

feature → case 选择器的账本；选择器支持 `owner/family/` 前缀、`owner/family/prefix*` 前缀与
完整 id，`[aux]` 放刻意不认领的辅助 case。`vuna test --all --audit-ledger` 校验：

- 每个 discovery case 至少被一个 feature / aux 认领；
- 每个选择器至少命中一个 case（stale selector 失败）；
- `test/suite/costs.baseline` 没有已删除的 case id。

`nix/tools/test-inventory.sh --write` 从 `vuna test --all --inventory` 重写 `test/ledger.toml` 的 `min_cases`、
`checks/data/area-counts.json`（area 切片下限）与本文的 inventory 块；`--check` 由
`vuna-test-ledger` 在 `pr` 组里执行，生成物漂移会直接失败。

### suite 归属

每个包在自己的 `vuna.toml` 里用 `[test.family.*]` 声明夹具；`vuna test --all` 遍历
workspace members，**逐个包**执行（共享 `VUNA_PKG_STATE`，预热由调用方做一次）：

| owner | family 配置 | 内容 |
| --- | --- | --- |
| `compiler` | `packages/vunac/vuna.toml` `[test]` | 语言 / 精化 / DT / IR / 后端 + 后端机制 steps；native 运行时符号表 `test/Typed/RuntimeTable.vuna` |
| `base` | `packages/base/vuna.toml` `[test]` | `Base.*` / `Core` 公开面语义 |
| `lint` | `packages/lint/vuna.toml` `[test]` | lint 报告 golden 与 `--fix` 产物 / 幂等 |
| `fmt` | `packages/fmt/test/corpus/fmt`（cli steps 调用 `check.sh`） | 格式化 golden、roundtrip、语义不变与 IR 逐字节比对 |
| `lsp` | `packages/lsp/test/corpus/lsp`（cli steps 调用） | LSP 冒烟与 quick fix |
| `repl` | `packages/repl/test/corpus`（cli steps 调用） | REPL 历史 / 粘贴 / resize / 依赖闭包 |
| `toolchain` | `packages/toolchain/test/corpus`（cli steps 调用） | `doc` / `map search` 自检 |
| `toolkit` | `packages/toolkit/test/corpus/index`（cli steps 调用） | 源码索引构建与查询 |
| `cli` | `packages/cli/vuna.toml` `[test]` | 包管理 / store / 参数模型 + 工具链 steps |
| `target-wasm` | `packages/target-wasm/test/Typed/RuntimeTable.vuna` | wasm 运行时符号表 ↔ `Ir.RuntimeContract` 契约：arity 一致 + 未实现符号的冻结清单 |

case id = `<owner>/<family>/<相对路径>`；`--only dt` / `--only compiler/` 都是子串匹配。
fixture 与 steps 的 `dir` 相对**包根**（通常写成 `test/...`）。
`--jobs N` 显式；未给出时用包 `[test].jobs` / workspace `[test].jobs`，再回落探测到的全部可用核
（`VUNA_TEST_JOBS` 可覆盖）；`--jobs auto` 强制自动探测。
每个子进程仍有独立 `TMPDIR`；但 `VUNA_PKG_STATE` 由父进程解析一次、所有桶/case 共享
（对象库是输入寻址的，见「共享对象库」）。

### 当前 inventory（生成）

`vuna test --all --inventory` 的汇总；由 `nix/tools/test-inventory.sh --write` 生成，
`--check` 在 `vuna-test-ledger` 里校验。`test/ledger.toml` 的 `min_cases`、area 切片下限与这里同源。

<!-- test-inventory:begin -->
| owner | 全部 case | fast + integration |
| --- | --- | --- |
| `base` | 53 | 53 |
| `cli` | 118 | 48 |
| `compiler` | 1019 | 959 |
| `lint` | 44 | 44 |
| **合计** | **1234** | **1104** |
<!-- test-inventory:end -->

### 阶段矩阵：期望文件后缀

夹具的阶段参与由**期望文件后缀**表达（`<base>.<stage>.<artifact>`），family 旗标只是
各阶段的上限（关掉即不跑）。文件型夹具的 base 是 `*.vuna` 去掉扩展名；目录型夹具用
`expected.*`：

| 期望文件 | 语义 |
| --- | --- |
| `<base>.diag.json` | **负例的唯一期望载体**：结构化诊断（`check --json` 聚合文档）。断言 `(severity, code, file, line, col)` 多重集 + 条数，**不比对文案**；`--bless-diag` 生成 |
| `<base>.interp.out` | 只跑 interp golden（无 compile/run） |
| `<base>.run.out` | 只做 compile+build+run golden |
| `<base>.run.err` | 产物运行期错误片段；退出码断言非 0 |
| `<base>.run.exit` | 期望退出码（n=0 断言恰好 0；n>0 断言恰好 n） |
| `<base>.out` | **共享** golden：interp 与 compile+run 都开，断言输出一致 |
| `expected.diag.json` | 目录型夹具的负例期望（同上，路径相对夹具目录） |
| `expected.out` / `expected.run.*` | 目录型夹具的正例期望 |

矛盾组合进入 `Broken` 状态，不静默跳过：golden（`.out`/`.interp.out`/`.run.out`）与
`.diag.json` 并存、`.run.out` 与 `.run.err`/`.run.exit` 并存、family 关掉某阶段但夹具带
该阶段期望。无任何期望文件同样进入 `Broken`。「只跑 compile+run、不跑 interp」由
「有 run 期望而无 interp 期望」表达，没有独立的旁标记文件。

负例只用结构化返回值（见下节「进程内断言」），不比对诊断文本：`warning` 由
`.diag.json` 里 `severity = "warning"` 的条目表达；「warning 让退出码变 1」是
`--deny-warnings` 的 CLI 语义，由 steps 覆盖，fixture 不表达。

### 后端矩阵分层

三个后端的能力面不同，suite 用 family 的 `matrix` 键（steps 用 `# matrix:` 头）把用例分成
两层六类；分类决定该 case 参与哪些目标，而不是靠注释约定：

| matrix | 层 | 执行目标 | 内容 |
| --- | --- | --- | --- |
| `tool`（缺省） | 前端 / 工具 | ocaml | lint / fix / type_* / term / 诊断；不产生目标代码 |
| `pure` | L1 纯 | ocaml（全量门禁） | 纯函数与纯代数效应 |
| `pure-cross` | L1 纯 | ocaml + wasm + native | 三端差分精选集 |
| `effect-common` | L2 副作用 | ocaml + wasm + native | Console / 值句柄可变容器（`MutOp`）/ getenv / getArgs / exit / 经标签的相对路径 FS |
| `effect-native` | L2 副作用 | ocaml + native | process / sleep / mtime / 真实 cwd |
| `effect-wasm` | L2 副作用 | ocaml + wasm | preopen 根、cwd=`/`、execPath=`""`、mtime=`Nothing` |
| `effect-ocaml` | L2 副作用 | ocaml | stdin（另两端没有宿主实现） |

- 取值在 `[test.family.<name>]` 的 `matrix` 键；steps 用任意位置的 `# matrix: <分类>` 覆盖 family
  默认。未知取值是配置错误（`matrix must be tool/pure/...`）。
- 后端能力的唯一真源是 `Compiler.Base.Intrinsics.hostSupportOf`（标签 × `ocaml` / `native` /
  `wasm` → `full` / `partial` / `none`，`partial` 的具体缺项写在注释里）。`partial` 表示
  「该标签下有 op 没实现」，家族分档是粗粒度近似：用例只要不碰缺的那条 op 仍可进该后端
  （如 wasm 的 `FsOp` 缺 symlink，`effect-common` 的相对路径 FS 仍在三端跑）。只有标签、
  没有 op 信息的消费者按 `full` 保守处理。`vuna test` 的包内测试固定跑 OCaml，不提供
  `--target`（跨后端覆盖由 suite 的 `matrix` 承担，见 [decisions.md](decisions.md) DEC-test-target）。`main` 行里的
  内建标签用 `Driver.Dt.Interp.mainInfoOfDefs`（同一份 `Lowering.Entry.mainRowTags`，与 entry 预装
  handler 同源）。
- `--backend ocaml|wasm|native|all` 选执行目标：只保留 `matrixTargets` 允许该目标的 case；
  未选中是**排除**，不是 skip（不影响 `--strict-skips`）。
- `--matrix <分类>` 精确筛选，`--filter layer:pure|effect` 按层次筛选；每个 case 自动带
  `layer:<层次>` 与 `matrix:<分类>` 两个 tag。
- 跨后端 golden：夹具写进 case 私有包目录（`app/Main.vuna` + 指向 base 的 `vuna.toml`），
  对每个目标 `pack --target` 后执行；wasm 走 `node wasm-host/run.mjs ... --dir <case-dir>`
  （WASI preopen），native 直接跑静态产物，三者都以 case 私有目录为 cwd，FS 用例不污染源码树。
- 期望文件按目标覆盖：`<base>.<backend>.out` 优先，否则共享 `<base>.out`——共享期望即三端
  差分。没有 `--backend` 时只跑 ocaml；`effect-*` 分类即使只跑 ocaml 也走私有包目录。
- `vuna-base` 的 `stdlib` family 也声明 `pure-cross`：40+ 个标准库夹具在三个后端上对拍。
- 机制断言（trap 文本、WAT / ELF 形状、import 缺失、ABI）留在 steps 的单后端用例，不进差分。

### 影响面（area）与 PR 切片

`[test.family.<name>] areas = ["compiler-frontend", ...]` 声明这个族「哪一类改动最可能被它抓到」；
每个 case 派生 `area:<名>` tag，`--area NAME` 按 tag 精确筛选（可重复，多值 OR）。
`*.steps` 文件任意位置出现 `# areas: a, b` 即覆盖 family 的声明（没有则沿用 family 的；
只进 e2e 全量的 steps family 声明 `areas = ["tests"]`）。

- 文件型 family 可在目录里放 `areas.tsv`，逐夹具追加 area（与 family 的 `areas` 取并集）：
  `<夹具名（不含 .vuna）>\t<area>[,<area>...]`，空行与 `#` 注释忽略。行指向不存在的夹具
  会让 suite 报一个 `__areas_tsv__` 失败 case，改名后不更新表不会静默失效。
  `compiler-frontend` 的 `syntax / load` 子切片就是这样从 `dt`、`dt_err`、
  `dt_base`、`compiler` 这些混合目录里挑 case 的。
- 前端子切片按 source 子系统切：`Parser` / `Lexer` / `Ast` / `Cst` 等只跑 `syntax`
  （收录表面语法 / 解析 / 模式 / 字面量 / 声明形状为主的夹具）；`Frontend/Packages`、
  `Manifest` / `Toml`、`Macro` 跑 `load`（包加载 / 名字解析 / manifest / 宏）；
  `Frontend/Canonical` 与未知前端文件仍跑完整的 `compiler-frontend`。
- 这是**风险定向**，不是严格依赖图：严格按「用例跑到哪些阶段」算，前端改动会命中所有夹具
  （都要解析），等于没切。漏检由 main push 的完整 gate 与 nightly 的完整 `suite` 组兜底。
- area 名与 PR 标签同一套词表（`checks/registry.toml` 的 `[plan.areas]`）；Nix 把词表注入
  `VUNA_SUITE_AREAS`，runner 的 `audit/areas` 在全量运行时校验「每个 case 至少一个 area tag
  且都在词表内」。
- PR 切片在 `checks/registry.toml` 的 `[plan.areas.<area>]`：area → check 组合，
  `VUNA_TEST_TIERS` 与 `minCases` 由 registry 行声明。过滤后 case 数低于 `minCases`
  直接失败，挡住「area 打错 → 0 个 case 全绿」。
- 主切片（frontend / core / ir / ocaml / runtime / base / toolchain）另有一条
  `vuna-tests-smoke-<切片>`：按 `checks/data/smoke-cases.tsv` 跑 10–15 个 e2e case
  （限时 60s/案）。账本行数就是 `minCases`，case 改名 / 删除直接失败；完整 e2e 仍在
  nightly `suite`。前端子切片复用同一份 frontend smoke，不另建 smoke 账本。

### 声明式步进用例（`*.steps`）

一个 `*.steps` 文件 = 一个 case，挂在 `kind = "steps"` 的 family 下
（`[test.family.steps_native] dir = "steps"`，当前 test 根是 `test/`）。行式指令，`#` 注释；
`run:` / `read:` / `cli:` 开新步，其余指令挂到当前步。每个 case 有独立 `TMPDIR` /
`XDG_STATE_HOME`（REPL 历史），对象库共享（`VUNA_PKG_STATE`），可安全并行。

```text
run: sh -c 'printf "%s\n" "main : Int" "main = 1" > "$TMPDIR/pkg/Main.vuna"'
exit: 0
file-exists: $TMPDIR/pkg/Main.vuna
file-contains: $TMPDIR/pkg/Main.vuna "main = 1"
read: $TMPDIR/pkg/Main.vuna
out-contains: main
for-each: corpus/packages/[01][0-9]_*/
  cli: check "$TMPDIR/{name}"
  exit: 0
end:
parallel:
  run: sh -c 'printf A'
  out-contains: A
  run: sh -c 'printf B'
  out-contains: B
end:
```

| 指令 | 语义 |
| --- | --- |
| `run:` | 新起一步：`sh -c <cmd>`，cwd = suite 的 test 根（当前 `test/`），注入 `VUNA` / `VUNA_SEED` / `VUNA_BASE` / `OCAMLOPT` / `VUNA_SUITE_ROOT`（仓库根）/ `VUNA_TEST_ROOT`（suite 的 test 根）/ `TMPDIR` / `VUNA_PKG_STATE` / `XDG_STATE_HOME` / `XDG_CACHE_HOME` |
| `cli:` | 进程内执行产品命令：`check` / `compile` / `build` / `pack` / `fmt` / `lint` / `doc` / `map search`；捕获 Console 与退出码，不 spawn `vuna`。行首可写 `KEY=VALUE` 覆盖环境（`TMPDIR` / `VUNA_BASE` / `VUNA_PKG_STATE` 已按 case 注入）；词法只支持空白分隔与成对引号，不支持管道 / 重定向 / glob / 命令替换 |
| `read:` | 读文件内容作为该步输出（不执行命令）；文件缺失即失败 |
| `exit:` | `0` / `nonzero` / 具体值；缺省断言 0 |
| `out-contains:` | 合并输出必须包含该片段（可多条） |
| `out-not-contains:` | 合并输出必须**不**包含该片段 |
| `out-equals:` | 合并输出（去尾部换行）逐字相等；空值 = 空串 |
| `out-equals-file:` | 合并输出（去尾部换行）与文件内容逐字相等（快照/诊断对拍） |
| `file-exists:` / `file-absent:` | 路径存在 / 不存在 |
| `file-contains:` | 文件存在且包含片段：`<path> <fragment>` 在首个空格处切分（路径不能含空格） |
| `for-each:` … `end:` | 按 shell 词列表（可 glob）逐项重复块内步骤；`{item}` = 匹配项（去尾 `/`）、`{name}` = basename、`{stem}` = 去掉结尾 `.vuna` 的匹配项；匹配为空 = 显式失败；不支持嵌套 |
| `parallel:` … `end:` | 每个 `run:` / `read:` / `cli:` 是一个独立分支，分支并发执行（上限 `Thread.parallelism`）；断言按分支收集，失败仍带该步命令 / 输出；分支共享 case `TMPDIR`，写文件的步骤要用互不相同的路径；不能与 `for-each:` 嵌套 |
| `build-group: <name>` … `end:` | 命名构建组：组内步骤在 run 级共享目录（`build/<compiler>-<base>/groups/<name>`，`$TMPDIR` 指向该目录）只执行一次；成功后写 `.complete` / `.spec`，后续同名同 spec 的 case 直接跳过。不同 spec 复用同名会失败（提示换名字） |
| `use-build: <name>` | 声明使用一个构建组：检查 `.complete` 存在，并把 `VUNA_BUILD_<NAME>`（名字大写、非字母数字转 `_`）注入该 case 的所有步骤；组名在本 run 内全局，可跨 case 复用 |
| `# requires: a, b` | 整条 case 需要 `PATH` 上的命令 a、b；缺任一项时记 `skip`（原因写进结果） |
| `# requires-env: NAME` | 同上，环境变量必须非空；与 `# requires:` 一起判，缺任一项整条 case `skip` |
| `# areas: a, b` | 覆盖 family 的 areas（只认第一个 `# areas:` 行）；派生 `area:*` tag |
| `# tier: tools\|integration\|fast` | 覆盖默认 tier（默认 `e2e`；`contains` 匹配，priority tools > integration > fast） |
| `# matrix: <分类>` | 覆盖 family 的 matrix（`contains` 匹配） |
| `store-isolated` | 文件**任意位置**出现该子串即用私有对象库 `${caseTmp}/state`（不是只认文件头） |

路径解析：`$TMPDIR` 展开成该 case 的私有临时根；相对路径按 suite 的 test 根解析（当前写
`corpus/...`，不是 `test/corpus/...`）。每步额外断言没有被 timeout（超时取 case/family
`timeout`），解析错误（未闭合 loop、指令出现在任何步骤之前等）让 case 显式失败。

环境需求只在 runner 侧探针（`command -v` / 环境变量非空），不写进 case 断言：本地缺
`node` / `wasm-tools` / `wasm-opt` 这类外部工具时该 case 记 skip 而不是失败；CI 的 e2e 工具集
（`nix/build/common.nix` 的 `e2eTools`）提供全部依赖，`--strict-skips` 于是不会让覆盖面静默缩小。

断言走统一计数器，失败信息带步骤与 item 名。

### case 类型与语义

| family `kind` | body / 语义 |
| --- | --- |
| `auto` | 按期望文件后缀推导 golden/error/runtime（见上表）；缺期望文件进入 `Broken` |
| `golden` / `error` | 与 auto 同一推导路径（kind 只剩语义提示） |
| `check-ok` | `Test.App.Pipeline.Check`：只跑 `vuna check`，必须 exit 0 |
| `check-error` | `Test.App.Pipeline.Check`：check 必须 fail（片段） |
| `check-session` | `Test.App.Pipeline.Check`：单文件会话（`InProc.checkFileSessioned`）的诊断 vs `.diag.json`；会话不可用即失败 |
| `lint` | `Test.App.Pipeline.Lint`：`vuna lint` 输出 vs `.out` + 期望退出码 |
| `fix` | `Test.App.Pipeline.Lint`：`vuna lint --fix` 后内容 vs `.expected`，并验证幂等 |
| runtime | `Test.App.Pipeline.Runtime`：compile+build+run：片段（可选）+ 退出码（`.run.err`/`.run.exit`） |
| seed | `Test.App.Pipeline.Seed`：用 `VUNA_SEED` 编译运行，验证 seed 冒烟 |
| `steps` | `Run` 的 steps 执行器：解释执行 `*.steps` 声明式用例（见上） |
| discovery 失败 | `Case.caseState = Broken`，显式失败而不是静默跳过 |

### 执行模型

- 发现 case 后按 `--jobs`（未给出时用 `[test].jobs`，再回落自动探测）建 N 个桶：
  按 `Test.Schedule` 的 LPT 把 case 分到桶里，桶体在 `parMapEffWith` 里顺序执行；
  `--fail-fast` 时单桶顺序跑，失败后不再启动后续 case。结果按全局下标合并。
- 每个 case 有独立临时目录与 per-case 超时（默认 300s；family `timeout` 声明更紧的预算，
  `--timeout` 只能再压低、不能放宽）。子进程输出经固定 shell helper 捕获（`timeout -s TERM -k 10 ... >out 2>err`，
  可选合并），不新增编译器原语；超时按 `timeout` 建的进程组收尾，steps 经 `sh -c` 起的
  孙进程一并退出。
- runner 收到 INT / TERM 时，捕获 helper 把信号转给 `timeout` 建的进程组再等它退出；
  有超时的 case（含 `sh -c` 起的孙进程）不会在 Ctrl-C 后留在后台。
- SIGKILL runner 时收不到信号：每次 run 在临时根写 `runner.pid`，下次启动先清扫这些根
  （标记进程已死 ⇒ 按 `TMPDIR` 收掉残留进程再删目录；并发 run 的标记仍存活则跳过）。
  只在有 `/proc` 的平台生效。
- family 与 `*.steps` case 都进桶并行；桶内按 LPT 顺序执行。每个
  steps case 有独立的 `TMPDIR` / `XDG_STATE_HOME`；对象库默认与 suite 共用，
  文件里出现 `store-isolated` 子串的 case 用 `${caseTmp}/state`（断言缓存布局/GC/
  冷命中的用例；需要独占仓库路径的用例在步骤里把夹具复制到 `$TMPDIR`）。
  
- `--fail-fast`：桶内失败后不启动新 case。
- `--shard i/N`：在 `--jobs` 分桶之前先按耗时把选中的 case 均分成 N 桶（每份 suite 独立
  分桶，`--all` 逐份调用），只跑第 i 桶。每桶内的 case 仍按 `--jobs` 并行；union 覆盖
  全部 case（分桶数量对不上时注入 `audit/shard` 失败 case）。CI 用它把一个 derivation
  拆成多个并行 job（见 [testing-checks.md](testing-checks.md)）。
- 单次 `build.sh` 的并行度由 `VUNA_BUILD_JOBS` 控制（测试环境默认 1）：桶已经按
  `--jobs` 并行，单个 case 再按 `NIX_BUILD_CORES` 展开会把核数乘进每一路，造成超订。
- 失败行带 case id；断言失败给步骤名 / expected / actual 片段。汇总也列出失败
  case id（`N checks, M failed case(s): <id>, ...`）；桶内异常记成 `row-error`
  （崩溃 / OOM / 被杀），不会静默少跑。
  `run:` 步的退出码/超时失败额外附**该步命令**与**捕获输出尾部**（脚本自己打印的
  `FAIL: ...` 就在里面），否则只能看到 `exit: exit 1`。
- 本地结果判定：没有。每次 suite 都真正执行 golden / error / steps，结果不落对象库，
  也没有 `(cached)` 行；`--cache-dir` 决定构建桶、测试对象库与 包内测试二进制构建缓存的位置。

### 共享对象库（`VUNA_PKG_STATE`）

- 默认根：**测试专用** `~/.vuna/test-state`（`nix run .#vuna-run-tests` 导出；
  `VUNA_PKG_STATE` 可覆盖）。子进程的 `TMPDIR` 仍按 worker/case 隔离，但对象库共用。
- 父进程只预热一次 `vuna check packages/base`（需要时 `check .`），桶不各自 warmIfaces。
- 模块状态（`$VUNA_PKG_STATE/modules` 或各包 `.vuna/modules`）是固定路径 + 帧头输入摘要 + 原子写：
  同一输入命中同一文件；不同输入覆盖同一路径，读侧按帧头拒绝。
- 包对象的写入（原子写）与布局见 [cache.md](cache.md) / [package-store.md](package-store.md)；
  断言缓存布局/裁剪/冷命中的 steps 在文件头写 `# store-isolated`，用 `${caseTmp}/store` 私有库。
- `vuna deps prune` 只按当前 workspace 的依赖声明裁包对象；包内模块状态按包清理。
- **warning 不持久化**：共享 store 命中会跳过精化。fixture 负例走进程内全量精化
  （`InProc.checkFile`），warning 必然重算，不需要 `-W` / 私有 store；`warning`
  的「让退出码变 1」语义由 steps 的 `--deny-warnings` 覆盖。

### suite 的组成

- 语言/corpus 夹具由 family 覆盖（§1–§34 的 dt/dt_err/dt_base/dt_compiler、pure_cross 与 effect/*、run/modules/
  records/classes/monad/stdlib/lint/fix/term 等）。`dt_compiler` 是编译器包 API 的函数级夹具
  （mock handler + `runPure`，不碰真实文件系统），只跑 run。
- 工具链/包/REPL/LSP/net/缓存/iface 段是 `packages/*/test/steps/*.steps` 声明式用例。
- suite 入口是 `vuna test --all`（workspace members）或单个包目录 `vuna test packages/<owner>`。

### iface 判据回归（§44m–§44q）

摘要路径的正确性除「诊断逐字节一致」的间接证据外，§44 另有一组针对判据本身的回归：

| 断言 | 覆盖的判据 |
| --- | --- |
| §44m | `exports` 进 `msIfaceHash`：依赖隐藏调用方用到的导出名 ⇒ 依赖方判脏；摘要与全量给出同一诊断 |
| §44n | `pmEnv` 包级环境指纹：改 `vuna.toml`（不进模块源哈希）⇒ `iface-reject=own-env`，重算后收敛 |
| §44o | 镜像模式内容寻址 + 孤儿 GC：实现变化产生新 token 文件，过期 token 在 60s 窗口外被删 |
| §44p | `meOrigin` 隔离：LSP 冷启动写回标 `tool`，命令行 check 拒绝（`iface-reject=tool-origin`），下一次整包写回归 `pkg` |
| §44q | 闭合判定的 binder 深度口径：含 record-update（`TRecUpd.body` 在 `tele` 之下）的最小包，冷/热缓存的 check audit 都必须 exit 0；`pack --no-compile` 另断言 `iface-audit subject=compile`（摘要 codegen vs 全量 codegen） |

基础开关：`VUNA_IFACE_AUDIT=1`（同一进程跑摘要 + 全量、逐字节比较、不一致即失败且不落盘）、
`VUNA_IFACE_SELFTEST=1`（写侧载荷自证：写前逐个模块重算 `hashOfIface` 并与记录值比对，
不一致就不写并留 `iface-hash-mismatch`；复用侧 `payloadSelfOk` 用同一口径）。两者可以
**同时**开启；注意 AUDIT 会绕过 check 图命中、强制每次重算两条路径，全量双跑成本高，不适合
放在热路径。`44q` 只覆盖 AUDIT；SELFTEST 由 `checks.vuna-iface-selftest`（base + compiler
冷跑）覆盖，不单独成 steps。

### 超时

| 层 | 控制 | 默认 | 行为 |
| --- | --- | --- | --- |
| case | `--timeout` / family `timeout` | 300s | 预算是「declared 与 flag 取小」：family `timeout` 声明更紧的值（`effect_perf` 60s、`elab_perf` 15s），`--timeout` 只能把它压得更低，不会放宽；未声明 family `timeout` 时回落 `[test].timeout`（默认 300s）。超时计 FAIL 并继续其余 case；`timeout` 缺失时降级直跑 |
| steps 单步 | case 预算的剩余秒数（至少 1s） | 300s | 单步超时即失败，失败信息带 `timed out after Ns`；多步累计不会超过 case 预算 |

### 产品化过滤与更新

```console
vuna test --all --changed HEAD   # 仅跑 git diff 影响到的 case
vuna test --all --last-failed    # 重跑上次失败
vuna test --all --bless          # 更新 golden .out（只写 golden）
vuna test --all --bless-diag     # 生成/更新 .diag.json 结构化诊断期望
vuna test --all --watch          # 改文件后自动重跑
vuna test --all --audit          # 孤儿 fixture 审计
vuna test --all --timings        # 最慢 10 个 case
vuna test --all --shard 0/4      # 只跑按耗时均衡切出的第 0 片（CI 并行）
vuna test --all --strict-skips   # 任何 skip（fail-fast / 环境需求缺失）都算失败
vuna test --all --cache-dir DIR   # 覆盖测试对象库与构建桶根
vuna test --all --repeat 5 --seed 1  # 每个 case 重复 5 次，打印抖动表
vuna test --all --explain            # 列出输入 / 动作 / 断言来源，不执行
```

- `--changed REV`：`git diff --name-only REV`；`packages/` 源码、`examples/` 或 suite 执行器配置变更跑全量，
  夹具变更只跑对应 family case，以及 steps 文件文本里提到该目录的 case；无变更时不跑 case。
  需要按影响面切子集时用 `--area`（PR 切片走这条，路径判定由 PR 标签完成）。
- `--last-failed`：失败 case id 写到 `.local/test-suite/last-failed`，重跑时按 id 过滤；
  空结果不会清空已有失败列表。
- `--bless`：golden 失败时把实际输出写回对应 `.out`，并打印 `blessed`；负例走 `--bless-diag`。
- `--bless-diag`：负例 case 用 `check/compile --json` 的实际聚合文档写回 `.diag.json`（源码路径相对 cwd；环境路径归一化为 `<ROOT>`/`<BASE>`，本地与 nix 构建可比）。
- 目录型夹具根部的 `.package-dir` 标记：check/compile 以该目录为 cwd 运行 `vuna <cmd> .`，用于包级诊断（`PKG_`/`LD_`），对应 family `pkg_err`（`entry = "lib/Main.vuna"`）。
- `checks/lib/diag-coverage.sh` 对比码集合（`.diag.json` + lint `.out` + steps 侧车
  `*.diagcodes`；缺口与不可达审计在 `checks/data/diag-coverage-allow.txt`，覆盖数不低于
  `checks/data/diag-coverage.min`）；`checks/lib/diag-style.sh` 查消息列文案规范（句号/大小写/空白/占位符，例外在 `checks/data/diag-style-allow.txt`）；LSP quick fix 集成在 `corpus/lsp/quickfix.sh`。
- `--watch`：首次跑完后每 500ms 比较 suite/corpus/工具链源码 mtime，变化即重跑。
- `--cache-dir DIR`：覆盖 `.local/test-cache`（构建桶 / last-failed / 包内测试二进制缓存）。
- `--strict-skips`：任何 `skip` 计为失败（`--fail-fast` 跳过与 `# requires:` / `# requires-env:`
  缺失都算；CI 使用）。
- `--audit`：扫描 suite 的 test 根下 `corpus/`（当前 `packages/*/test/corpus`）的 `.vuna`，未被 family case 或 steps 文件文本引用的夹具列出
  并 exit 1；`corpus/codegen` 是 metrics 固定输入，显式排除。

### 重复运行与抖动（`--repeat` / `--seed`）

`vuna test --repeat N --seed S` 让每个（过滤后的）case 跑 N 次：

- 任一失败即整条失败；耗时取最慢一次；`jitter:` 行给出
  `runs / min / max / spread / flips`，状态行显示 `(Nx min-maxms)`；
- `--json` 的每个 case 增加 `runs / minMs / maxMs / flips`；pipeline 把同一信息写进
  bundle 的 `jitter` 事件；
- 重复第 i 次用 `seed + i*7919`；`--seed` 同时以 `VUNA_TEST_SEED` 注入子进程与 `cli:`
  覆盖表（需要随机种子的用例读它；typed property 自身仍可用 `propertySeed`）；
- nightly 的 `checks.vuna-jitter` 读 `test/suite/costs.baseline` 的 top 20 慢 case，
  `--repeat 5 --seed 1` 跑一遍，把 `jitter:` 行写进 `$OUT/jitter.tsv` 与构建日志。

`--repeat` 会放大墙钟，只在 nightly / 手动用；PR 门禁不跑。

family discovery 对目录里每个夹具要求一个期望文件（阶段限定后缀或兼容裸后缀；目录型是
`expected.*`）；缺期望文件或矛盾组合生成 `Broken` case 并失败（防改名/放错目录静默
漏跑）。以 `.` 开头的隐藏项不算夹具：包状态目录 `.vuna` 同样以 `.vuna` 结尾，漏掉这条
规则会在下次 discovery 里报 `__missing__`，也会让孤儿审计误报。

**默认护栏**（不依赖 `--audit` 手动开关，跑 suite 就生效）：

- `audit/orphans`：已声明 family 目录里的每个夹具必须与某个 case 的 source 精确对应，
  否则注入一个失败 case。`--audit` 另有全 corpus 的宽松报告（steps 文件里
  提到目录名就算认领），两者互不替代。
- `audit/min-cases`：`test/ledger.toml` 的 `[min_cases]` 是每个 owner 的 case 总数下限
  （由 `nix/tools/test-inventory.sh --write` 生成）。整族从包 manifest 消失时，
  孤儿审计连目录都看不到了，只有总数骤降能兜住这类「少跑 case 却全绿」。
  新增夹具无需调整；批量删除夹具时同步下调对应 suite 的数字。

局部运行（`--only` / `--filter` / `--area` / `--tier`）会把审计 case 一起过滤掉，符合预期；
切片自己用 `checks/slices.nix` 的 `minCases` 兜底（低于下限直接失败）。

### 进程内断言（fixture 用例零子进程）

**fixture 用例（golden / error / check / check-session / lint / fix）不 spawn `vuna`**：
runner 直接调用编译器 / 工具链的导出函数，断言它们的**返回值**。

| 用例 | 进程内调用 | 断言 |
| --- | --- | --- |
| golden interp | `Interp.interpretFile`（或 `Dt.Eval.dtEvalFile` / 增量版） | 输出文本 == `.out`（语言语义，保留文本比对） |
| golden check | `Dt.dtCheck` / `Dt.dtCheckModuleFile` | `OkC` 且无 error 级诊断（warning 允许） |
| golden compile | `Compile.compileToDir` | `OkC`；随后 `sh build.sh` + 跑 `prog` 仍子进程（执行产物无法替代） |
| 负例 check | 同上 | `ErrC`（或 `OkC` 里的 error 级条目）→ 投影成 `.diag.json` 的键序列 |
| 负例 compile | `Compile.compileToDir` | 同上；额外断言输出目录未创建 |
| 包目录负例 | `Compile.checkPackage release True pkg` | 同上（`wantWarnings=True` 直接拿 warning） |
| 会话 check | `InProc.checkFileSessioned`（会话优先） | 诊断 == `.diag.json`；会话未命中即失败（全量回退会掩盖会话面回归） |
| lint | `Lint.Rules.lintSourceWith`（fixities 经 `FixityEnv.fixitiesForFile`） | `renderFinding` 文本 == `.out` |
| fix | `Lint.Fix.fixLoop` | 新源码 == `.expected`；再跑一遍验收敛（幂等） |

**断言口径**（`packages/test/app/Vuna/Test/Expect.vuna`）：负例只比 `(severity, code, file, line, col)`
的**多重集** + 条数，不比 `message` / `fields` / `labels.text`——文案由
`checks/lib/diag-style.sh` / `diag-raw.sh` 两个门禁守。顺序不锁：`--json` 的
`flushSarif` 输出序与 `ErrC` 的 `diagChildren` 装配序不同，两列排序后逐项比。

路径归一：期望文件里有 `<ROOT>/test/...`、`corpus/...`、`./vuna.toml`、`<BASE>/lib/...`
四种写法；`Expect.projFile` 把两侧都压到「相对 `test/`」或 `packages/base/`，夹具不需要改写。
无源位置的诊断投影成 `||0|0!<absent 理由>`，与 `checks/lib/diag-located.sh` 同源。

**没有子进程回退**：进程内只有两条路径——增量会话（`packages/test/app/Vuna/Test/Pipeline/Session.vuna`，依赖
接口 + `AuxCache`）优先，不可用时**在同一进程内**退回全量精化；两条都不可用即用例失败
（`ErrC`）。没有子进程、也没有绕过缓存的开关：`VUNA_ELAB_FULL=1` 是 CLI 语义，只出现在
steps 里，用于「摘要路径 vs 全量路径逐字节一致」的对拍。

**进程内没有 `timeout(1)`**：`elab_perf` 一族（15s 回归守卫）改用挂钟自测
（`effTimeUs`），超 `caseTimeout` 即失败。

**进程绑定岛**：`cli:` 覆盖 check / compile / build / pack / fmt / lint / doc / search，
以及 `map` / `api` / `errors list|explain`（与 `vuna-dev` 共用 `Vuna.Inspect.*`）；
Console 输出、退出码与 `--json` / SARIF 文档形状都在进程内捕获。steps 里仍 spawn `$VUNA`
的只限于**构造上不可进程内**的场景，按能力分为：

| 类别 | 为什么必须子进程 | 例子 |
| --- | --- | --- |
| PTY / stdio 会话 | REPL 与 LSP 的输入输出是终端或帧协议，不是一次性 argv/stdout | `repl` / `lsp` 组 |
| 产物执行 | 断言对象是编译出来的程序（`build.sh`、`prog`、`vuna run` / `vuna test`） | `105*`、`33_package_split`、`48_run_cmd`、`67_term_size_cap` |
| 另一个二进制 | `seed`、后端插件、`vuna-dev` 专用子命令（`ir dump` / `macro` / `errors gen`）、真实 socket 对端 | `103_ir_lowering`、`14b_binary_fingerprint`、`55_net` |
| 多进程 store / 包管理 | `fetch` / `add` / `pin` / `store` / `clean` 的互斥、锁与权限语义只存在于跨进程 | `59_clean`、`68_pkg_fetch`、`77_store_concurrent` |
| 调试流与 store 字节布局 | `VUNA_LOG` 走宿主 fd（`cli:` 只捕获 Console）；对象库 framing / 身份断言要读真实字节 | `44a` / `44b` / `44f` / `44q`、`52_cache_framing`、`119_pkg_state` |
| workspace 成员 argv 透传 | 文本格式的 workspace check 由编译器再 spawn 自身把 `--release` 等旗标传给成员；进程内 runner 自 spawn 的会是 test 二进制 | `63_debug_release` |
| runner 进程语义 | 断言对象是子进程的退出码、超时、信号与并发调度，进程内没有第二个进程可观察 | `47*`、`68_step_timeout_kill`、`121_sigint_exits` |
| TTY / 格式或路径敏感渲染 | 列宽、颜色、tty 探测、cwd 相对路径拼写与 shell 管道的精确计数依赖真实 CLI 环境 | `14_cli`、`17_diagnostics`、`118_lint_exclude` |

判据以 `test/suite/process-bound.txt` 为唯一真源（`文件<TAB>子命令<TAB>原因[<TAB>进程绑定组]`），
不要另建手写清单做第二处门禁。`checks/lib/steps-inproc.sh` 校验：出现 `$VUNA` 的 steps 未登记即失败、
登记文件已不再 spawn 即失败、**组数**超过 `checks/data/steps-inproc.max` 即失败（ratchet 只降）。
第 4 列按**能力**归组（`native` / `wasm-runtime` / `repl` / `lsp` / `pkg-manager` / `net` /
`runner` / `store-cache`），同一能力的多个步骤文件共用组名：只增加调度粒度、不扩大
process-bound 面。能进程内断状态的就迁：删登记行（腾出组时按组下调上限）——
`44i_visibility`、`67_pkg_deps`、`116_lint_fixity_scope`、`50b_check_scopes`
已迁入 `cli:`。

**诊断面与全量一致**：增量会话（`dtCheckSourceIncremental`）汇总 loader + `dtProgWarnings`；
无 `module` 头的入口语义文件由 `dtCheckEntrySourceIncremental` 在尾部补上
`warnUnusedDefsIn`（只看本次精化且 span 落在该文件上的定义），带头的库模块不报未使用定义
（导出面未知）。负例的 check 仍一律走全量（`InProc.checkFile`）：错误诊断与 `.deny` 语义
在全量收尾处产生。

**会话必须真正命中**：父进程读包状态目录（`<pkg>/.vuna` 或 `VUNA_PKG_STATE`）里的接口，
warmup 子进程写的是同一份目录——`nix/build/run-tests.nix` 与
`checks/vuna-tests.sh` 因此都为整个 suite 导出 `VUNA_PKG_STATE`；否则每格进程内 check
都会静默回退全量。`check-session` 用例把「命中会话」本身也作为断言。
### 增量构建桶（跨 run 持久）

golden/runtime case 的 codegen 产物按「生成模块集」分桶（`set-<key>`），桶放在
`--cache-dir`（默认 `.local/test-cache`）下的
`build/<编译器身份>-<base 哈希>/`（**run 级共享**：同 run 的桶与后续 run 共用）：

- 同 run 内：staging 里只有本次生成的 `.ml`/`.mli`（按模块路径放在子目录）；桶名按递归
  模块集计算，桶里保留上回的 `.cmx`/`.o`/`.stamp`；
- 增量判据是「本单元 `.ml`/`.mli` + 直接依赖的 `.cmx`」。程序自己的定义位置表在独立的
  `Vuna_deflocs.ml`（初始化时写进 `Vuna_runtime` 的空引用），同一 helper 集合下
  `Vuna_runtime` 与 base 各单元的 `.cmx` 因此能跨夹具复用；每个 case 只重编
  `Vuna_deflocs` + 入口单元（入口依赖的实现变了会连带重编入口，按 `.cmx` 判）；
- 桶名含编译器身份与 base 哈希，编译器/base 变了自动换桶（不会读到陈旧产物）；
- 并发：同一桶的 sync + `build.sh` 由桶内 `.lock` 串行化（跨桶 / 跨 run 都安全）；
  抢锁最多等 60s，超时后降级为不持锁运行，避免崩溃留下的锁永久阻塞。并发跑多个 suite
  时仍建议给其中一个传 `--cache-dir` 隔离，减少锁等待。
- golden 与 runtime case 都把 `build.sh` 跑在桶目录里（staging 只提供生成物），
  单次 `build.sh` 的并行度固定为 `VUNA_BUILD_JOBS`（测试环境默认 1）。

实测（本机 12 核、每次 run 新建 `--cache-dir`）：`packages/base` fast 44 case 从
`--jobs 1` 30s 降到 `--jobs 4` 9s，44 个 case 的 id/status/checks 一致；4 个桶共用
同一个顶层构建目录（不再出现 `w0..w3` 四份 base 产物）。
`--cache-dir` 放构建桶、包内测试二进制缓存与测试临时根（对象库另在 `VUNA_PKG_STATE`，
见 [test-architecture.md](test-architecture.md) 与本文「包内测试构建缓存」）。
### 包内测试（`packages/<pkg>/test/`）

`vuna test <包目录>` 逐个跑 `test/Typed/*.vuna`（只认一层），每个模块导出的 `cases` 决定
是否通过；同一个 `test/` 目录还放该包的夹具（`corpus/` / `steps/`），family 配置在包
`vuna.toml` 的 `[test.family.*]`，两者互不干扰。构建缓存与 codegen 复用见上文
「包内测试构建缓存」。包内测试只跑 OCaml 后端；跨后端覆盖由 suite 的 `matrix` 承担。

## corpus 的包上下文与 `VUNA_BASE`

每个包的 `test/corpus/vuna.toml` 给它自己的 corpus 一个**独立包上下文**
（`name = "vuna-<owner>-corpus"`，只依赖 `vuna-base`，没有 `[export]` / `[workspace]` 成员）：

- corpus 下的夹具文件**没有自己的 manifest** 时，向上找最近 manifest 即该包的
  `test/corpus/vuna.toml`：**单文件夹具也是该 corpus 包内的 ad-hoc 入口**（包上下文，
  import 可见范围 = 本包 `lib/` + `vuna-base` 依赖闭包）；真正的 base-only 上下文只出现在
  runner 写进 `$tmp`、没有任何 manifest 祖先的临时夹具；
- 需要跨模块 / 需要多包语义的模块夹具（`corpus/modules/*`、`records/`、`classes/`、
  `type_modules/`、`corpus/packages/*`）各自补 `vuna.toml`（默认只依赖 `vuna-base`）；
- `VUNA_BASE` 由脚本导出给无 manifest 的临时夹具；corpus 内的夹具通过 `vuna-base` 依赖
  获得 base；
- 两类上下文都自动获得 `Core`；`Base` 不自动注入，夹具需要 `show` / `++` / `Maybe` /
  `List` helper 时必须显式 `import Base`（`==` / 比较 / 字面量由 `Core` 提供，不需要 import）；
- 夹具 manifest 只有 `[package]`（`name`）/ `[export]` /
  `[dependencies]`（没有能力 / 信任 / 特权 section）：corpus 代码用效果也只经标签 +
  handler（`consolePrint` / `fsReadFile` …），
  纯原语 `prim_*` 可直接调用；标签正例是 `corpus/packages/07_prim_direct`（`fsFileExists`，
  没有能力 section 也照常检查）；
- `corpus/fmt/check.sh` 与主 runner 用同一套约定（`VUNA_BASE` + 目录化 compile），
  不接受模块根参数。

## corpus 分类

下面路径都相对**所属包的 `test/corpus/`**（stdlib → `packages/base`；fmt →
`packages/fmt`；lint/fix → `packages/lint`；doc/search → `packages/toolchain`；index →
`packages/toolkit`；lsp → `packages/lsp`；repl → `packages/repl`；cli/pkg_err/packages/
test-m30 → `packages/cli`；其余 → `packages/vunac`）。
包内 typed 测试在 `test/Typed/*.vuna`。

语言夹具只走 DT：`interp`（DT 精化 + 核心求值）、`check`、`compile` + ocamlopt。
「只 compile+run、不做 interp 对拍」的夹具（效果程序 `main : Eff r a`，以及核心求值器不可
归约的夹具：`strUnpack` / `strPack` / `strConcatMany` / `strSubstTemplate`）用
`<base>.run.out` 表达。负例统一用
`<base>.diag.json`（结构化诊断），interp / compile 共用同一份（绝大多数负例完全一致，少数仅 message
不同、`(code, line)` 全同）。

- `corpus/run/*.vuna`：`interp` 输出 vs `.out` golden；`compile` → ocamlopt → 运行再比对；
  `.run.out`（`10_string_pack`、`16_file_exists`、`17_file_meta`）只做 compile+run；
  `18_int_overflow` / `19_string_utf8` / `20_str_hash` 是纯值语义 golden；
- `corpus/modules/` 01–31 正例：跨模块函数 / 数据 / 嵌套 import 的 `interp` 与 `compile`
  结果（夹具是**同包多模块**：Helper 在 `lib/`；没有「多根」概念）；
  覆盖显式导出列表、重导出、抽象类型、空导出集、包门面、无头模块重导出、same-target
  去重、选择性重导出、两级门面、qualified import 重导出、多行模块头、私有类型封装、`_`
  私有构造器在定义模块内匹配；`31_type_as_term` 覆盖导入模块的类型名在值位置作为显式
  类型实参（含 `Base` 门面带来的 `Maybe`）；
- `corpus/modules/` 70–99 反例：`_` 隐私、隐藏构造器跨模块构造 / 匹配、重导出抽象性与同名
  冲突、空导出集、入口头名字不匹配、非法 / 重复 / 未知名导出、缺失模块、跨根歧义、循环
  导入、非法模块名、别名冲突、import 不传递；`114_app_modules` 覆盖 `app/` 模块根（入口与
  app 模块互相 import、无头 app 模块按路径命名）；`115_app_direction` 覆盖 `lib/` → `app/`
  的方向拒绝；`116_entry_name_reserved` 覆盖 `Main` 保留给入口；`interp` 与 `compile` 都要求错误片段、非 0
  退出、不写输出文件；歧义模块场景在 `corpus/packages/94_ambiguous_module`（必须在包
  上下文里判定）；
- `corpus/records/`：01–05、08 正例 `interp` 与 `compile` 比对 golden（record update 与
  参数化 record 由 `Elab.Records` 支持）；90–95 反例要求错误片段、非 0 退出、compile 不写
  输出；跨模块 `0*_*/`（`Point(..)` 可构造 / 匹配，`Point` 保持抽象）与 `9*_*/`（抽象
  构造器不可见）同样覆盖；`95_ambiguous_field` 覆盖歧义字段；
- `corpus/classes/`：正例 `interp` 与 `compile` 比对 golden（含泛型字典穿参、多类型
  default；`14_constrained_instance`（`instance Eq a => Eq (Box a)` +
  `mem (Box 1) [...]`）、`15_parametric_deriving`（参数化 `deriving (Show, Eq, Ord)`）、`27_deriving_hashable`（`deriving (Eq, Hashable)`，data + 记录）、
  `16_eq_ord_alias`（`==` / `(==)`、`<` / `(<)` 走同一路径，Int/String 特化 + Bool 实例）、
  `17`–`22`（显式签名约束：单 / 多约束、结构化 `Eq (Box a)`、高阶 kind `Monad m`、
  约束函数互调、未使用约束））；
  命名实例特性不存在。错误例 90–95、98 要求错误片段、非 0 退出、不写
  输出（重复实例 / 相干性、head 不符、缺 / 未知方法、显式只写 `Class` 不写 `(..)`；
  `90_orphan_default` 实际覆盖重复实例，孤儿规则不存在，见 gh#138）；
  `99_explicit_*`（约束负例：未知接口、非单参数应用、kind 不符、where / class 方法
  位置不支持）。
  `96_named_instance_removed` / `97_instance_sel_removed` 是 `as` / `@` 语法的解析负例；
- `corpus/monad/`：`do` / `>>=` / `>>` 在 Maybe/List 上的正例，含高阶 kind 泛型
  `bindPair : m a -> m b -> m (Pair a b)`；`04_kind_generic`（多隐式参数字典）check /
  interp / compile+运行三路全过；错误例覆盖 kind 不符、无 Monad、do 结尾 / 绑定模式非法；
- `corpus/stdlib/`：`Base.*` 与 do/动作正例、错误例；效果夹具 `03_do_io`、`09_io`、
  `10_package` 与 `strUnpack`/`strPack` 的 `07_string` 用 `.run.out`；另有
  `corpus/fmt/check.sh` 覆盖格式化 golden、注释保留、行宽折行、模块头导出列表排序、
  `where` 签名行与幂等；`run/`、`typed/` 另比对「格式化前后运行输出一致」与「格式化前后
  lowering 的 IR 逐字节一致」（锁住可解析但换了树的语义漂移）；
- `corpus/packages/`：`pack` / `test` 的 workspace 正例与缺依赖、依赖环、隐藏模块错误例；
  包构建走 DT，`vuna test` 走 DT 核心求值；`03_reexport` 覆盖 facade 重导出；
  `05_entry_data` 覆盖「入口文件里声明 data」的 codegen 回归（并直接断言 `Main.ml` 含入口
  data 的 OCaml 构造子名）；`06_entry_class` 覆盖入口 class 的归属与产物；
  `93_duplicate_name` 覆盖同名包显式报错；`94_ambiguous_module` 覆盖包上下文下的歧义模块；
  `95_cross_dep` 覆盖依赖方向的负例（依赖包不能 import 消费包模块）；
  `07_prim_direct`（无 manifest 门控：效果标签 `fsFileExists` 在没有能力 section 的包里照常可用）；
  `08_module_scope`（entry 顶层小写名与同包模块签名里的类型变量同名，banned 集按模块作用域
  计算后 base 模块不报 `unknown name x`）；
- `corpus/err/`、`corpus/run_err/`：解析 / 求值负例，期望载体是 `.diag.json`
  （非穷尽、if 条件类型、参数过多、clause 数不匹配、let 绑定模式等）；`15_corpus_compile_neg`
  一类 `07_main_arity` 的 compile 阶段诊断与 check 同一份期望；`03_div_zero`
  是产物运行期负例（运行断言 `division by zero`）；
- `corpus/type_ok`、`corpus/type_err`、`corpus/type_modules/`、`corpus/typed_ok`：语言夹具，
  走 `check` / `compile` + 运行断言；`typed_ok/06_where_fwd`、`07_where_mutual`、
  `08_where_self` 是 where 签名正例（局部辅助函数 / 顶层递归），fmt 黄金例见
  `corpus/fmt/05_where`、`15_where_inst`、`fmt/typed/01_where`；where 缺签名负例是
  `corpus/dt_err/35_where_no_sig`；
- `corpus/lint/`、`corpus/fix/`：`vuna lint` / `lint --fix` golden、退出码与幂等（工具链，
  与检查器无关）。规则为 AST 驱动：`literal-if-chain`、`dispatch-lift`、`list-literal`、
  `pair-sugar`、`nat-literal`；语料 05–14、15–18、19、21、22 与 fix 07–19、20、21、22 覆盖
  dispatch 提升、列表字面量归一、Pair 元组归一、Nat 字面量归一与「不报」形态，
  `pair-sugar` 另由 `steps/39_lint_cli` 的 `--select` 用例覆盖报告、修复与幂等。
  输出带错误码：
  `路径:行:列: [LN_XXX] <rule>: <message>`，错误码体系见 [tooling.md](tooling.md) 第 4 节，
  完整清单由 `vuna-dev errors gen` 生成。规则与边界见 [lint.md](lint.md)；
  `checks.vuna-lint` 对全部包源码要求零 finding；
- `corpus/lsp/smoke.sh`：`vuna lsp` 的 JSON-RPC 冒烟。走包上下文（含 import 的文件真正
  类型检查），覆盖两模块临时包、formatting、documentSymbol、definition、references、
  completion、workspace symbol、lint 诊断、`UN_UnusedImport` 发布与增量使用集新鲜度
  （open import / 只带实例的 import / didChange 来回切换）、URI `%XX` 与退出码；`--stdio`
  空操作、未知 flag 只写 stderr、stderr 为管道时日志仍可写；还覆盖模块名
  hover/definition（含模块 docstring）、局部绑定 hover/definition（语法级类型/值、遮蔽）、
  未解 `_` 洞的目标+上下文与命名洞 `?name` 的名字/目标/range；边界见
  [tooling.md](tooling.md) §2；
- `corpus/dt/*` 正例：索引族 / 依赖匹配 / 擦除 / 相等与证明 / case 矩阵 / axiom / η /
  命名空间等（清单见目录）。`54_user_bool_data`、`56_user_list_data`
  （`.run.out`）覆盖用户本地 `data Bool`/`List` 与 canonical `Base.*` 身份并存；
  `57_universe`、`58_case_matrix`/`58b_case_absurd`、`59_axiom`/`59_eta`/`59_let_where`、
  `60_erasure_unify`、`61_namespace_dual`、`60_ctor_eta`、`61_implicit_values`、
  `62_sigma_basic`、`63_dep_lookup` 覆盖现行类型规则。`corpus/dt_deep/` 是「深层嵌套
  单定义体」夹具（150 层嵌套应用）：固定 fuel 的推导路径在这里会耗尽，IR 上必须能
  编译并跑出结果（用例 `103_ir_lowering.steps`）；
  `104_ir_runtime_contract.steps` 钉住 IR 运行时符号到 OCaml 文本的代表性映射
  （入口展示 / 裸符号 / 内联 / `++` 展平 / List 桥接 / 动作 thunk）。
  `corpus/pure_cross/`（family `pure-cross`）是三端**共享语义**的唯一来源：每份程序配一个
  `.out`，`--backend all` 时对拍 OCaml / wasm / native 的输出；新增共享能力先加夹具，再
  实现两个后端（一侧缺失即失败）。`35_eff_*`–`50_eff_*` 覆盖 resume / abort / 嵌套
  handler / return 改类型 / 宿主 console / 深递归；`105*_native_*.steps` 按主题拆成多个
  case（重 case 继续按子主题拆，便于分片/并行调度），只保留 native 机制
  （`105a_native_shape` 产物形状 / label 唯一性 / 确定性 / trap 文本 / arena / 栈传参，
  `105b_native_effects` 动作入口与库机器，`105c1a`–`105c3b_native_host` 宿主效应与进程边界，
  `105d_native_gc` GC 与内存，`105e_native_tco` 尾调用 / 闭包 / 标量代码生成，
  `105f1a`–`105f3b_native_artifacts` 产物文件集 / 增量 / 宿主失败面）；
  `106_wasm_backend.steps` 只保留 wasm 机制（WAT 产物形状、`elem declare`、WAT 确定性 +
  行宽、trap、拒绝面、`--target` 校验、2000 次 perform 与能力拒绝面）；它同时探
  `wasm-opt` 是否存在，并锁 `--wasm-opt 0`（`build.sh` 不含 `wasm-opt`）与默认 `-O3`
  （含 `wasm-opt`）两种产物的尺寸关系；
  wasm 不自举（浏览器能力矩阵见 [wasm.md](wasm.md) §8）。`corpus/dt_err/*` 是对应负例
  （kind / 宇宙、冗余 / 不可达分支、axiom 运行时、命名空间、隐式参数、泛型 Σ、无 Eq 证据
  等）。`corpus/dt_base/`、`corpus/pure_cross/`、`corpus/effect/*`、`corpus/dt_pkg/`、`corpus/dt_ad_hoc/` 是 DT
  专项夹具；
- `corpus/term/` / `corpus/term_err/`：终止性正反例（HOF / where / 互递归 / SCT / fuel /
  `let` 别名），第 37 段；SCT 第三级的正例是 `09_ack`（第 0/1 位各自覆盖部分环）、
  `10_lex_mutual`（互递归字典序）与 `14_lex_unknown`（未知关系实参不制造伪环），
  `let` 别名是 `11_let_bind` 与 `15_alias_call`（别名指向组内函数），
  守卫组合是 `16_guard_conj`（`&&` 真分支 / `||` 假分支 / `n > 1` 阈值），
  HOF 元素关系是 `17_hof_fold`（foldl/foldr 的元素参数），实例方法是 `18_instance_rec`
  （结构递归的方法与派生实例），字段投影是 `19_record_proj`（记录字段与 `case <投影>`），
  转发器是 `20_forwarder`（`apply` / `flip` 按定义性归约）、`22_forwarder_arg`（回调实参是
  `n - 1` 这类形参表达式）、`23_forwarder_proj`（回调实参是投影 `tail c`）与
  `24_forwarder_partial`（`via k = apply k`：转发器被部分应用后再调用）；负例
  `14_blind_value`（回调实参是再调一次回调自己）、`15_unknown_rel`（实参无尺寸关系仍按弱边
  留图）、`16_alias_equal`（别名解析后是相等而非下降）、`17_or_then`（`||` 真分支只算共有
  结论）、`18_and_else`（`&&` 假分支只算共有结论）、`19_local_map`（本地同名 `map` 不被信任）、
  `20_instance_rec`（实例方法自递归）、`21_instance_mutual`（同名方法互递归）、
  `22_alias_proj`（newtype 的构造是恒等）、`23_forwarder_equal`（转发后仍是相等）、
  `24_forwarder_arg_equal`（回调用构造子包住形参）、`25_forwarder_partial_equal`（中转转发器
  拼平后仍是相等）与 `26_forwarder_blind`（`if` 一类非模板实参仍按盲调用计入）；
  错误码段（第 36 段）用 `vuna-dev errors gen`（真源是诊断域枚举）检查 TC/CG/LN/FX
  分区与幂等。
- **第 39 段：包上下文回归**。覆盖语义边界：无 manifest 的文件只可见 base
  （`VUNA_BASE` 生效、找不到 base 明确报错）；目录入口只认该目录自己的 manifest、不向上
  找；ad-hoc 单文件自动获得 `Core` 并注入 `Base`；依赖方向（`95_cross_dep`：依赖包不能 import 消费包
  模块）在所有入口上下文都被拒（`pack` / `check` / `compile` 三入口）；removed-hint 非 0
  退出 + 可操作提示，且 `vuna help` 不宣传不存在的路径；无 manifest 的 ad-hoc 文件直接调用
  effectful 原语也通过（`effect.vuna`；没有 `requires capability` 断言）。

## 迁移指南：corpus / steps / typed

先按「被测对象」选目标形态，再迁移；不要为了保留旧文件名把断言写进 shell。

| 旧写法 | 新写法 | 说明 |
| --- | --- | --- |
| `corpus/<dir>/x.vuna` + `x.out` | 原样保留；在 `[test.family.<name>]` 用 `dir` 声明整个目录 | 一个 `.vuna` 一个 case；正例用 `.out` / `.run.out`，负例用 `.diag.json` |
| 自己写 shell 比较 stdout | `*.steps` 的 `run:` + `out-equals:` / `exit:` | 输出快照用 `out-equals-file:`；文件断言用 `file-*` |
| 多个相似夹具手写 N 个 shell case | `steps` 的 `for-each:` 或 `parallel:` | 词表/glob 展开；分支共享 `TMPDIR`，写文件用不同路径 |
| 同一构建在多个 case 重复做 | `build-group: <name>` + `use-build: <name>` | 组在 run 级目录只构建一次；同名不同 spec 会失败 |
| 需要断言缓存布局/GC/冷命中 | steps 里写 `store-isolated` | 文件**任意位置**出现即用 `${caseTmp}/state` 私有对象库 |
| 直接调编译器 API / 解析返回值 | `test/Typed/<Name>.vuna` + `Test.Kit` + `Test.Expect` | 需要 `Vunac.*` 时用 `test/Support/CompilerKit.vuna` |
| `main` 里手写 `(String, Bool)` 结果表 | `caseTable "prefix" results` | 一条结果一条 typed case；失败标签直接成为 case id |
| `main` 里手写 `problems : List String` | `caseFailures "prefix" problems` | 每个问题一条失败 case |
| 跨后端差分 | corpus family `matrix = "pure-cross"` / `effect-*`，共享 `.out` | `--backend wasm|native` 才对拍；未选目标是排除，不是 skip |

**corpus 迁移步骤**

1. 在所属包的 `vuna.toml` 加/复用 `[test.family.<name>]`：`dir` 指向 `test/corpus/<dir>`，声明
   `matrix` / `areas` / `check` 等阶段旗标。
2. 把夹具放到 `dir` 下；正例给 `.out`（或 `.run.out`），负例给 `.diag.json`；目录型 family
   给 `entry` 和 `expected.*`。
3. 跑 `nix run .#vuna -- test <pkg> --only <family>/`；用
   `--bless` / `--bless-diag` 生成期望，再人工检查。
4. 确认没有 `audit/orphans` / `audit/min-cases` 失败；新增 case 后跑
   `nix/tools/test-inventory.sh --write` 更新 `min_cases` 与 inventory 块。

**shell → steps 迁移**

把「准备目录 → 跑命令 → 断言退出码 / 输出 / 文件」逐句翻译成步骤指令：命令本身只在
check / compile / build / pack / fmt / lint / doc / map / api / goal / search / errors 时用
`cli:`（进程内；`map` / `api` / `errors` 与 `vuna-dev` 共用 `Vuna.Inspect.*` 实现），需要真实 shell / 管道 / 重定向 / 产物执行时才用 `run:`；断言用 `exit:` /
`out-*` / `file-*`。相似夹具用 `for-each:`，互不依赖的命令用 `parallel:`，重复构建用
`build-group:` / `use-build:`。只有 PTY / stdio / 产物执行 / 另一个二进制 / 多进程 store /
`VUNA_LOG` 调试流 / workspace 成员 argv 透传 / TTY 敏感渲染等构造上不可进程内的场景才保留
`run: "$VUNA"`；这些必须在 `test/suite/process-bound.txt` 登记。

**编译器 API → typed 迁移**

用 `module Typed.<Name> where` + `export cases : List Case`；`caseOf` / `caseTagged` /
`caseWith` 组合 id、tag 与 body；断言用 `Test.Expect`。需要 `Vunac.*` 的进程内
路径时 import `Support.CompilerKit`，用 `withPkg` / `evalExpr` / `checkSource` /
`compileSource`；包 manifest 写 `[test-dependencies] vuna-test = "../test"`（在 seed 内的包
要先 rotate seed）。

steps 里构造上必须起子进程的场景也可以直接迁成 typed case：`Test.Host.hostRun` +
`ProcRequest`（typed wrapper 已注入 `VUNA` / `VUNA_SUITE_ROOT` / `VUNA_TEST_ROOT` /
`VUNA_SEED` / `OCAMLOPT` / `VUNA_BUILD_JOBS`），文件准备用 `hostWriteFile` /
`hostEnsureDir`，断言仍走 `Test.Observe` / `Test.Expect`。

**迁移检查清单**

- [ ] fixture 路径相对 `<pkg>/test`，steps 里相对路径写 `corpus/...`，不是 `test/corpus/...`
- [ ] 正例 / 负例期望文件互斥，没有 golden + `.diag.json` 并存
- [ ] `.run.exit` 的 `0` 表示「恰好 0」；只写 `.run.err` 才表示「非 0」
- [ ] 新增 / 删除 case 后 `test-inventory.sh --write` + `vuna test --all --audit-ledger` 通过
- [ ] 会 spawn `$VUNA` 的 steps 已登记 `process-bound.txt`
- [ ] `vuna -- fmt` + 相关 suite / `vuna test <pkg>` 跑过

Nix checks 清单、后端自举 conformance、Nix 命令与本地开发、手动性能基准见
[testing-checks.md](testing-checks.md)；改动定位与建议测试标签见 [architecture.md](../architecture.md)。

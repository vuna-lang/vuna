# 测试体系：cases、family 与包内测试

本页覆盖测试的**写法与运行口径**：形态怎么选、family 配置、期望文件、后端矩阵与 area、
执行模型、构建缓存与共享对象库、断言口径。门禁分组、CI 分片、后端自举
conformance 与本地 check 命令见 [verify.md](verify.md)；测试引擎的分层实现见
`packages/tools/test/`（模块清单用 `vuna-dev api Test.Engine` 查）。

## 选择测试形态

包内 case 只有两种形态；**family 是 sidecar 的属性，不是第三种形态**。它们共用对象库与
`Test.Expect` 断言；`matrix` 不是独立形态，是 component 的后端执行模式：

| 形态        | 放哪                                                             | 入口                    | 断言 / 期望                                                                                                                                              |
| ----------- | ---------------------------------------------------------------- | ----------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **sidecar** | `<pkg>/tests/` 下任意目录的 `case.toml`                          | `vuna test <pkg>`       | 目录即 case（`run` / `exec` + `exit` / `out-equals`）；带 `[family]` 的是 family sidecar（成员是子目录，期望按后缀读），没有 `[family]` 的是独立 sidecar |
| **module**  | `<pkg>/tests/` 下路径各段为大写模块名的 `.vuna`                  | `vuna test <pkg>`       | 导出 `case_<binding> : TCase.TestFn`，docstring 的 `@name` / `@cost`（`fast` / `standard` / `slow`）/ `@area` 等给元数据；没有 family                    |
| **matrix**  | 仍是 component 夹具，family `matrix = "pure-cross"` / `effect-*` | `vuna test --backend …` | 同一份 `.out` 在 native / wasm 逐字一致                                                                                                                  |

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
nix develop .#check -c vuna-test --all --only vunac-elab/run/01_arithmetic  # component（与 CI 同口径）
nix develop .#check -c vuna-test --all --only cli/steps_native/48_run_cmd_args  # sidecar
nix run .#vuna -- test packages/compiler/vunac --only run/01        # 单个 suite 文件
nix run .#vuna -- fmt <改动的文件或目录>                   # 写完格式化
```

需要起子进程的工具链用例写成模块 case（`Test.Command` + `Test.Host.hostRun`）或
sidecar。module case wrapper 注入 `VUNA` / `VUNA_SUITE_ROOT` /
`VUNA_TEST_ROOT` / `VUNA_BOOTSTRAP` / `VUNA_BUILD_JOBS`，文件准备用
`hostWriteFile` / `hostEnsureDir`，断言仍走 `Test.Observe` / `Test.Expect`。

## sidecar case（`tests/cases/<name>/case.toml`）

一个目录一个 case，`case.toml` 只写输入、动作与断言；一个 `[[observe]]` 是一次执行，执行器只产出
`Observation`，判定统一走 `Test.Observe.checkObservation`（`Test.Exec`）。框架只有两个动作——`run`
（构建并运行被测程序）与 `exec`（起一个子进程）；每个 case 有独立 `TMPDIR` / `XDG_STATE_HOME`，
默认 cwd 是项目根。

```toml
[case]
name = "steps_native/48_run_cmd_args"   # 保留的 id 前缀；owner 由包派生
matrix = "tool"
areas = ["toolchain", "tests"]
tags = ["toolchain"]             # 可选：附加 tag，`--filter` 可命中
requires = ["node"]              # PATH 上必须存在；缺项 skip
requires-env = ["NODE"]          # 环境变量必须非空
# executor = "Exec.X"            # 包内执行器，见下

[input]
fixture = "fixture"              # 或 root = "repo"；与 package / cwd / root 互斥

[policy]
isolation = "private"            # 可选：私有 VUNA_PKG_STATE（旧 store-isolated）
timeout = 300

[[observe]]
run = []                         # 或 exec = ["$VUNA", "lint", "--max-warnings", "0", "$WORK/lib/Main.vuna"]
merge = true                     # stdout + stderr 合并后断言
timeout = 300                    # 可省略：继承 [policy].timeout
exit = 0                         # 或 "nonzero"
out-equals = "hi hi hi|n2 n1"
out-equals-file = "path"         # 与文件内容比较（去尾部换行）
out-contains = ["…"]
out-not-contains = ["…"]
file-exists = ["…"]
file-absent = ["…"]
file-contains = ["<path> <fragment>"]

[cross]
of = [0, 1]                      # 多个观测的输出一致
```

- **夹具落盘**：`fixture/` 是入库的真实源码树（可直接编辑、走 fmt/lint），运行前复制到 case 私有的
  `$TMPDIR/work`，`--fix` / build 不污染仓库；`$WORK` 与 `cwd` 都指向副本。副本按「仓库相对路径 +
  同级条目软链」摆放，夹具 manifest 的相对依赖（如 `../../../../../../../packages/shared/base`）仍
  指向真实仓库，但仓库根的 `vuna.toml` 不挂载，所以仓库级 `[lint] exclude` 不会让夹具扫描变成空
  操作。
- **变量展开**：`$VUNA` / `$VUNA_BASE` / `$VUNA_SUITE_ROOT` / `$VUNA_TEST_ROOT` / `$TMPDIR` /
  `$WORK` / `$PKG` 在 argv、文件断言路径与 `out-equals-file` 里展开。
- **观测形状**：退出码 / stdout / stderr / 超时 / 进程内值 / 会话逐轮输出 / 产物；断言池是 `EText` /
  `EBytes` / `EExit` / `EFile` / `EMultisetText` / `EValue` / `ECross` / `ETurn` / `EContains` /
  `ENotContains` / `EFileExists` / `EFileAbsent`（`Test.Expect`）。
- `run` 走 `vuna run <input> -- <args>`，执行侧剥掉开头的构建期进度行（`compile` / `built` /
  `native-build: <n> of <m>` / `up to date:` / `skipped (library):`），断言看到的是被测程序自己的
  stdout。
- 超时：`[[observe]] timeout`（秒）是单条观测的硬超时，省略时继承 `[policy].timeout`；实际超时是它
  与 `--timeout` / `VUNA_TEST_TIMEOUT_SECS` 的较小非零值。
- `requires` / `requires-env` 在 discovery 阶段探针，缺项记 skip（`--strict-skips` 仍算失败）；未知键
  （拼错或已删除的字段）是 discovery 失败（`Broken`），不静默忽略；`--filter` / `--only` 同时作用于
  模块 case 与 sidecar（sidecar 的相对 id 是 `<scope>/<[case].name>`）。`[case].tags` 是 sidecar 的
  附加 tag：进 meta（`--inventory` 的 `tags`）并参与 `--filter` 匹配，与 family case 的 tag 同口径。
- **包内执行器**：`[case].executor = "Exec.X"` 时，`tests/Exec/<Name>.vuna` 必须导出
  `run : Test.Exec.ExecCase -> Eff [TestActionOp, TestEnv] (List Observation)`；`[[observe]]` 用
  `input-argv` / `input-file` / `input-package` / `input-text` 加 `params` 描述一步，执行器返回同序
  观测，框架按步骤对齐 `Test.Expect`。执行器模块只放在包内 `tests/Exec/`，不会被模块 case 发现器
  当作 `case_*`。多个步骤需要 setup / 顺序 / 循环时仍写模块 case（`Test.Command` + `Test.Host`），
  不要用声明式行表表达控制流。
- **书写面守卫**：`checks.case-hygiene` 要求 `case.toml` ≤ 60 行、`[[observe]]` ≤ 8 条，并禁止
  `printf` / heredoc / `sed -i` 现场生成夹具；超限就拆 case，存量列在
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
features = ["elaboration"]    # 该 family 全部 case 认领的 feature
interp_compile = ["26_builtin_poly"]   # 只能编译执行的 case（相对 family 的 case 名）

[family]
kind = "auto"
entry = "${case_name}.vuna"
check = true

[family.policy]
timeout = 120

[family.members.34_io_do]      # 成员级元数据：匹配键是 case 名的最后一段
tags = ["core"]                # 与 family 级 tag 取并集（去重）
```

- `[case]` 是 family 内所有 case 共享的元信息；只有目录名（case_name）不同。
- `[case].features` 声明该 family 全部 case 认领的产品 feature；`--audit-ledger` 要求每个
  discovery case 至少有一个 feature，缺省空即失败。
- `[case].interp_compile` 列出还不能解释、只能编译执行的 case（相对 family 的 case 名）；
  `--exec=auto` 对它们直接走 `compile + run`。
- `[family].entry` 支持 `${case_name}`；路径相对 case 目录。没有 `entry` 时默认
  `${case_name}.vuna`。
- `[family.members.<member>]` 是单个成员的元数据，目前只接受 `tags`。成员名的匹配键是 case 名的
  最后一段（`<owner>/<case.name>/<member>` 的 `<member>`，即 case 目录名或夹具文件名主干），
  声明只作用于它所在的 family manifest。成员的最终 tag = family 级 tag（`[case].tags` +
  `area:` + `matrix:`）∪ 该成员的 `tags`（并集去重，不是覆盖），所以成员只能加 tag，不能去掉
  family 级 tag。未知键、`[family.members]` 下直接写标量键、成员名在 discovery 里找不到（拼错）
  都是配置错误。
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
仍然只走编译执行，`effect-*` 与跨后端矩阵也不受影响。暂时不能解释的 case 在所属 family
manifest 的 `[case].interp_compile` 里登记（相对 family 的 case 名）；未登记的 interp 失败按用例
失败处理，防止把真实回归静默降级成编译。`--exec=compile` 可对单次 run 强制编译执行。

## 引擎分层与执行路径

- **通用测试库** `packages/tools/test/lib/Test/*`（只依赖 `vuna-base`）：`Case` / `Source` /
  `Driver` / `Meta` / `Engine` / `Expect` / `Observe` / `Exec` / `Session` / `Bundle` / `Host` /
  `Schedule` / `Report` / `Property`。
- **仓库适配器** `packages/tools/test/apps/Test/*`（插件 `vuna-test`）：发现包内模块 case /
  family / sidecar，适配成 `Test.Case`，经 `Test.Driver` 执行并维护构建桶。

选择 / 分片 / LPT / 报告 / 退出码只在 `Test.Driver` 一处实现，suite、family / sidecar 与包内
case 共用这条接缝。没有持久化的 verdict 缓存：golden / error / sidecar 每次都真正执行；可复用
的只有输入寻址的精化单元与包内测试的二进制构建缓存（命中后仍执行二进制）。

case 模型：`caseName`（`<owner>/<family>/<name>`）、`caseMeta`（tag / cost / `layer:` /
`matrix:` / `backend:` / lane / isolation / 超时）、`caseState`（`Ready` / `Skipped why` /
`Broken why`）、`caseBody`（断言写进 `Bundle`）。过滤顺序：id → tag → cost → matrix → 子串。

当前边界：`Test.Bundle` 的 stdout / stderr / artifacts / trace 字段还没有写入者；`caseMeta`
的 `isolation` 没有执行语义（隔离由 `store-isolated` 或私有目录完成）；`Lane = Process` 没有
独立硬超时。字段与实现清单用 `vuna-dev api Test.Engine` 查。

## 实时进度与报告

suite、包内 case 与 verify 共用同一套逐条报告：每条 case 完成时立即写一行
（`[done/total] pass|fail <id> (Nms)`，失败附带 expected / actual），行原子、按完成顺序输出。
`--quiet` 只保留失败与汇总；`--json` 输出 JSONL，记录用 `kind` 区分 `case` / `inner` /
`summary`，字段全集见 `Test.Report`。模块 wrapper 的 inner 结果由 `Test.Harness` 追加到
`inner.tsv`，外层轮询该文件实时转发。

## 模块 case（`tests/**/*.vuna`）

`tests/` 下路径各段都是模块名（大写开头）的 `.vuna` 是一个普通模块：模块名 = `Tests.<相对路径>`
（`tests/Smoke.vuna` ⇒ `Tests.Smoke`）。`module` 头可选；迁移窗口内旧的短名头
（`module Smoke where`）按 `Tests.Smoke` 接受，源码迁移完成后只认全名。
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

`--inventory` 对模块 case 每个 binding 出一行：name 是 `<owner>/<模块路径>#<@name>`，cost 与
`tags` 取该 binding 的 docstring 元数据（模块 docstring 作默认）。`--names-file` 里写这个 id
只跑该 binding，只写 `<owner>/<模块路径>`（不带 `#`）仍跑整个模块。

需要跑编译器进程内路径（parser / elab / check / interp）时用 `runScoped (scope …)` 包住
`Eff [FsOp, EnvOp, ProcessOp]` 的调用（示例见 `packages/compiler/vunac/tests/PackageFilesSkip.vuna`）。
模块要 import `Test.*` 时在包 manifest 里声明 test-only 依赖：

```toml
[test-dependencies]
vuna-test = "../test"
```

`[test-dependencies]` 只在 `vuna test` 的测试上下文加载（正常 build / 自举产物不加载）；示例见
`packages/tools/obs/tests/Smoke.vuna`。进编译器闭包的包加这个 section 时先确认自举锚点仍能
构建当前源码（`nix build .#src-vunac`），需要时先按 [bootstrap.md](../compiler/bootstrap.md)
发布并 pin 锚点。

`CompilerKit`（`import Support.CompilerKit`）依赖 `Vunac.*` 与 `PackageContext`，因此不能
放进只依赖 base 的 `vuna-test`，也不会被 `vuna test` 当作用例发现。组合子：`withPkg` /
`withPkgCheck`（在当前包上下文里跑 `Eff [FsOp, EnvOp, ProcessOp, ClockOp]` 动作）、`evalExpr`
（REPL 口径求值，返回 `Check String`；有依赖接口时走增量求值）、`checkSource name source`
（片段写到 `<pkg>/.case-tmp` 后检查，返回诊断列表；有依赖接口时只精化片段本身）、
`compileSource name source`（片段当入口产 native 文件集到 `.case-tmp/compile-<name>`，
返回单元数）。

## 包内测试构建缓存（`--cache-dir`）

模块 case 的 wrapper 首次运行会 compile + link 出 `vuna-test` 二进制，缓存在
`<cache-dir>/pkg-test/<owner>/<key>/`；key = 源码 + import 闭包 + 测试上下文 + manifest +
编译器**二进制身份**（`cache-tag`）+ `ffi` 摘要（`--filter` / `--case` 走运行时 env，不进 key）。
命中后直接执行，跳过精化 / 产码 / 链接；`built` 标记只在链接成功后写。跨 run 的构建桶在
`<cache-dir>/build/...`，同桶由 `.lock` 串行化，miss 时 `build.sh` 按内容哈希复用对象文件。
测试上下文的接口影子写按入口闭包部分写入：后续入口只精化自己的新模块。

`--pkg-bundle` 让整包共用一个 bundle 二进制（`VUNA_CASE_MODULE` 选模块），冷缓存按 `.lock`
单飞、失败写 `failed` 戳；仓库 verify 的包内切片固定带它，本地 `vuna test` 默认按模块缓存。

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

| 期望文件                          | 语义                                                                                                                                                       |
| --------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `<base>.diag.json`                | **负例的唯一期望载体**：结构化诊断（`check --json` 聚合文档）。断言 `(severity, code, file, line, col)` 多重集 + 条数，**不比对文案**；`--bless-diag` 生成 |
| `<base>.run.out`                  | 只做 compile+build+run golden                                                                                                                              |
| `<base>.run.err`                  | 产物运行期错误片段；退出码断言非 0                                                                                                                         |
| `<base>.out`                      | **共享** golden：interp 与 compile+run 都开，断言输出一致                                                                                                  |
| `expected.diag.json`              | 目录型夹具的负例期望（同上，路径相对夹具目录）                                                                                                             |
| `expected.out` / `expected.run.*` | 目录型夹具的正例期望                                                                                                                                       |

一个夹具只能有一种期望文件；多个并存、family 关掉某阶段但夹具带该阶段期望、没有任何
期望文件都进入 `Broken`，不静默取优先级。「只跑 compile+run、不跑 interp」由 `run.out` /
`run.err` 表达（interp 只跑 `.out`）。负例只用结构化返回值：`warning` 由 `.diag.json` 里
`severity = "warning"` 的条目表达；「warning 让退出码变 1」是 `--deny-warnings` 的 CLI 语义，
由 sidecar / 模块 case 覆盖。

## 后端矩阵分层

两个后端的能力面不同，suite 用 family 的 `matrix` 键把用例分成
两层六类；分类决定该 case 参与哪些目标：

| matrix          | 层          | 执行目标      | 内容                                                                               |
| --------------- | ----------- | ------------- | ---------------------------------------------------------------------------------- |
| `tool`（缺省）  | 前端 / 工具 | native        | lint / fix / type_* / term / 诊断；不产生目标代码                                  |
| `pure`          | L1 纯       | native        | 单后端语义 / 代码生成夹具                                                          |
| `pure-cross`    | L1 纯       | native + wasm | 跨后端差分精选集                                                                   |
| `effect-common` | L2 副作用   | native + wasm | Console / 值句柄可变容器（`MutOp`）/ getenv / getArgs / exit / 经标签的相对路径 FS |
| `effect-native` | L2 副作用   | native        | process / sleep / mtime / 真实 cwd                                                 |
| `effect-wasm`   | L2 副作用   | wasm          | preopen 根、cwd=`/`、execPath=`""`、mtime=`Nothing`                                |

- 取值在 `[test.family.<name>]` 的 `matrix` 键；sidecar 用 `[case] matrix` 覆盖
  family 默认。未知取值是配置错误。
- 后端能力的唯一真源是 `Compiler.Base.Intrinsics.hostSupportOf`（标签 × `native` / `wasm` → `full` / `partial` / `none`）。`partial` 表示「该标签下有 op 没实现」，家族分档是
  粗粒度近似：用例只要不碰缺的那条 op 仍可进该后端（如 wasm 的 `FsOp` 缺 symlink，
  `effect-common` 的相对路径 FS 仍在 native / wasm 跑）。包内测试走 native，不提供 `--target`。
- `--backend native|wasm|all` 选执行目标：只保留 `matrixTargets` 允许该目标的 case；
  未选中是**排除**，不是 skip（不影响 `--strict-skips`）。`--matrix <分类>` 精确筛选，
  `--filter layer:pure|effect` 按层次筛选；每个 case 自动带 `layer:<层次>` 与
  `matrix:<分类>` 两个 tag。
- 跨后端 golden：夹具写进 case 私有包目录（`apps/Main.vuna` + 指向 base 的 `vuna.toml`），
  对每个目标 `pack --target` 后执行；wasm 走 `node wasm-host/run.mjs ... --dir <case-dir>`
  （WASI preopen），native 直接跑静态产物，两者都以 case 私有目录为 cwd，FS 用例不污染源码树。
- 期望文件按目标覆盖：`<base>.<backend>.out` 优先，否则共享 `<base>.out`——共享期望即两后端
  差分。没有 `--backend` 时只跑 native；`effect-*` 分类始终走私有包目录。
  机制断言（trap 文本、WAT / ELF 形状、import 缺失、ABI）留在模块 case / sidecar 的单后端用例，不进差分。

## 影响面（area）

family manifest 的 `[case] areas = ["compiler-frontend", ...]` 声明这个族「哪一类改动最可能被
它抓到」；每个 case 派生 `area:<名>` tag，`--area NAME` 按 tag 精确筛选（可重复，多值 OR）。
sidecar 用同名字段声明 area tag。

- area 只服务**人工**筛选（`--area`），不参与自动切片：PR / 合并队列按 owner 包
  （`[sidecar].owners` / `[module].owners`）与 `--changed` 的依赖闭包选 case，见 [verify.md](verify.md)。
- 前端子切片按 source 子系统切，需要人工缩小时用：`Parser` / `Lexer` / `Ast` / `Cst` 等对应
  `compiler-frontend-syntax`；`Frontend/Packages`、`Manifest` / `Toml`、`Macro` 对应
  `compiler-frontend-load`。
- `audit/areas` 在全量运行时校验「每个 case 至少一个 area tag 且都在词表内」。

## case 类型

| family `kind`              | body / 语义                                                                                                  |
| -------------------------- | ------------------------------------------------------------------------------------------------------------ |
| `auto`                     | 按期望文件后缀推导 golden / 诊断 / 运行期错误（见阶段矩阵）；缺期望文件进入 `Broken`                         |
| `check-ok` / `check-error` | `Test.App.Pipeline.Check`：只跑 `vuna check`，必须 exit 0 / 必须 fail                                        |
| `check-session`            | `Test.App.Pipeline.Check`：单文件会话（`InProc.checkFileSessioned`）的诊断 vs `.diag.json`；会话不可用即失败 |
| `lint` / `fix`             | `Test.App.Pipeline.Lint`：`vuna lint` 输出 vs `.out` + 期望退出码；`--fix` 后内容 vs `.expected` 并验证幂等  |
| 运行期错误（`.run.err`）   | `Test.App.Pipeline.Runtime`：compile+build+run；输出片段 + 退出码非 0                                        |
| bootstrap                  | `discoverCases` 固定追加的冒烟 case（`Test.App.Pipeline.Bootstrap`），不是 family kind                       |
| discovery 失败             | `Case.caseState = Broken`，显式失败而不是静默跳过                                                            |

## 执行模型

- 并行度按 `--jobs`（`vuna test <pkg>` 缺省 1；`--all` 未给出时用 `[test].jobs`，再回落自动
  探测）。`--jobs N`（N > 1）起 **N 个子进程**：每个 worker 重跑同一条命令加 `--shard i/N
--jobs 1` 与自己的 `--cache-dir`，选择 / 分片 / 报告都由 worker 自己做，父进程只收退出码
  （任一个非零即非零）。缺省 / `auto` 时 worker 数封顶 8（每个 worker 一份编译器堆）。
- 用子进程而不是线程：native 运行时的分配经进程级堆锁串行化、GC 回收要停车所有线程，线程
  并行拿不到第二个核（实测同一份 suite `--jobs 1` 与 `--jobs 8` 墙钟相同）；独立 cache 根同时
  避开构建桶 `.lock` 的串行化（共用 cache 根时 4 worker 与 1 worker 墙钟相同）。
- worker 内部按 `--jobs 1` 顺序执行自己那份；不切 worker 的口径仍走单进程桶
  （`Test.Schedule` 的 LPT + `parMapEffWith`）：`--json` / `--list` / `--inventory` /
  `--explain` / `--audit` / `--audit-ledger` / `--fail-fast` / `--watch` / `--last-failed` /
  显式 `--shard`。
  `VUNA_TEST_WORKERS=0` 强制关掉 worker。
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

超时：

| 层   | 控制                           | 默认 | 行为                                                                                                                                                                               |
| ---- | ------------------------------ | ---- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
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
- 会话必须真正命中：`vuna-test` 的 family 入口与 verify 的 `[sidecar]` / `[module]` 切片都为整个 suite 导出
  `VUNA_PKG_STATE`（缺省 `$HOME/.vuna/test-state`），`check-session` 用例把「命中会话」本身也作为断言。

## family 的组织与包上下文

family 与共享 fixture 按负责人分布在 `packages/*/*/tests/cases/`，**owner 是用例所在的包**：

| owner                                                 | 放什么                                                                                                  |
| ----------------------------------------------------- | ------------------------------------------------------------------------------------------------------- |
| `vunac-frontend`                                      | 解析 / 词法 / 缩进与语法错误的负例                                                                      |
| `vunac-loader`                                        | 模块图、可见性、包布局、导入解析                                                                        |
| `vunac-elab`                                          | 精化、定义性相等、线性 / 效果检查、扩展性与终止性、核心求值 golden                                      |
| `src-vunac`                                           | 只走产码 + 运行的 golden / 运行期错误 / 基础程序                                                        |
| `vunac`                                               | native / wasm **共享语料**（`pure_cross` / `effect_*`）：同一份程序要在两个后端各跑一遍，没有单一被测包 |
| `base`                                                | `Base.*` / `Core` 公开面                                                                                |
| `lint` / `fmt` / `cli` / `lsp` / `repl` / `toolchain` | 各自的工具语料                                                                                          |

owner 只表达负责人（谁维护这条用例），不是被测对象。case 名是 `<owner>/<family>/<相对路径>`，
完整清单用 `vuna test --all --list`（或 `--inventory`）看，不在文档里手写。

分类维度：

- 语言夹具只走 DT：`interp`（DT 精化 + 核心求值）、`check`、`compile` + `cc`。
- 效果程序（`main : Eff r a`）与核心求值器不可归约的夹具（`strUnpack` / `strPack` /
  `strConcatMany` / `strSubstTemplate`）用 `<base>.run.out` 表达「只 compile+run」。
- 负例统一用 `<base>.diag.json`（结构化诊断），interp / compile 共用同一份。
- `tests/cases/pure_cross/family/` 是 native / wasm **共享语义**的唯一来源：每份程序配一个 `.out`，
  `--backend all` 时对拍两边输出；新增共享能力先加夹具，再实现两个后端（一侧缺失即失败）。
- native / wasm 的机制断言（产物形状、trap、ABI、WASM 拒绝面）留在模块 case / sidecar 的单后端用例。

包上下文：每个包 `tests/cases/` 下的 `vuna.toml` 给它自己的 family case 树一个**独立包上下文**
（`name = "vuna-<owner>-cases"`，只依赖 `vuna-base`，没有 `[export]` / `[workspace]` 成员）。

- 夹具文件**没有自己的 manifest** 时向上找最近的 manifest，即该 cases 包的 `vuna.toml`：**单文件夹具
  也是该 cases 包内的 ad-hoc 入口**（import 可见范围 = 本包 `lib/` + `vuna-base` 依赖闭包）。真正的
  base-only 上下文只出现在 runner 写进 `$tmp`、没有 manifest 祖先的临时夹具（`VUNA_BASE` 由脚本
  导出）。
- 需要跨模块 / 多包语义的模块夹具（`tests/cases/modules/*`、`records_*`、`classes_*`、
  `type_modules/`、`tests/cases/packages/*`）各自补 `vuna.toml`（默认只依赖 `vuna-base`）。
- 两类上下文都自动获得 `Core`；`Base` 不自动注入，夹具需要 `show` / `++` / `Maybe` / `List` helper
  时必须显式 `import Base`（`==` / 比较 / 字面量由 `Core` 提供）。
- 夹具 manifest 只有 `[package]` / `[export]` / `[dependencies]`（没有能力 / 信任 / 特权 section）：
  效果只经标签 + handler，纯原语 `prim_*` 可直接调用（正例 `tests/cases/packages/07_prim_direct`）；
  `packages/tools/fmt/tests/Corpus.vuna` 与主 runner 用同一套约定（`VUNA_BASE` + 目录化 compile），
  不接受模块根参数。

## 进程内断言（fixture 用例零子进程）

**fixture 用例（golden / error / check / check-session / lint / fix）不 spawn `vuna`**：
runner 直接调用编译器 / 工具链的导出函数，断言它们的**返回值**。

| 用例                 | 进程内调用                                                                                 | 断言                                                                                             |
| -------------------- | ------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ |
| golden interp        | `Interp.interpretFile`（或 `Dt.Eval.dtEvalFile` / 增量版）                                 | 输出文本 == `.out`                                                                               |
| golden check         | `Dt.dtCheck` / `Dt.dtCheckModuleFile`                                                      | `OkC` 且无 error 级诊断（warning 允许）                                                          |
| golden compile       | `Build.writeNativeToDir`                                                                   | `OkC`；随后 `sh build.sh` + 跑 `prog` 仍子进程（执行产物无法替代）                               |
| 负例 check / compile | 同上                                                                                       | `ErrC`（或 `OkC` 里的 error 级条目）→ 投影成 `.diag.json` 的键序列；compile 另断言输出目录未创建 |
| 包目录负例           | `Compile.checkPackage release True pkg`                                                    | 同上（`wantWarnings=True` 直接拿 warning）                                                       |
| 会话 check           | `InProc.checkFileSessioned`（会话优先）                                                    | 诊断 == `.diag.json`；会话未命中即失败                                                           |
| lint / fix           | `Lint.Rules.lintSourceWith`（fixities 经 `FixityEnv.fixitiesForFile`）/ `Lint.Fix.fixLoop` | 文本 == `.out`；fix 后源码 == `.expected` 且再跑一遍幂等                                         |

**断言口径**（`packages/tools/test/apps/Test/App/Expect.vuna`）：负例只比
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

**子进程用例**：需要真实 CLI / 终端 / 多进程 store 的场景写成模块 case `Test.Command` 或 sidecar
（`[[observe]] exec`）；进程绑定由 suite discovery 与 sidecar 统一管理。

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
  自己的模块（入口 `Apps/Main.s` 等）再按固定对象顺序重新链接；
- 桶名含编译器身份与 base 哈希，编译器/base 变了自动换桶（不会读到陈旧产物）；
- 并发：同一桶的 sync + `build.sh` 由桶内 `.lock` 串行化（跨桶 / 跨 run 都安全）；
  抢锁最多等 60s，超时后降级为不持锁运行，避免崩溃留下的锁永久阻塞。并发跑多个 suite
  时建议给其中一个传 `--cache-dir` 隔离，减少锁等待。
- `--cache-dir` 放构建桶、包内测试二进制缓存与测试临时根（对象库另在 `VUNA_PKG_STATE`）。
- 进程 worker 用 `<cache-dir>/worker-<i>`：构建桶按「模块集」分，共用 cache 根时同一 fixture
  族会排队抢同一把桶锁，worker 之间只有独立根才真正并行（base 各编一次，之后逐 run 复用）。

## 过滤、更新与重复运行

```console
vuna test --all                      # workspace 全部包（family sidecar + 独立 sidecar + 模块 case）
vuna test --all --list | --inventory # 列出 case（id 带 owner 前缀）/ 清单 JSONL
vuna test --all --cost fast|e2e      # 只跑 fast 层或 e2e 层
vuna test --all --changed HEAD       # 仅跑 git diff 影响到的 case
vuna test --all --changed HEAD --changed-scope seeds  # 只看直接改动的包（本地循环）
vuna test --all --last-failed        # 重跑上次失败
vuna test --all --bless | --bless-diag   # 更新 golden .out / .diag.json
vuna test --all --repeat 5 --seed 1  # 每个 case 重复 5 次，打印抖动表
```

flag 全集（`--filter` / `--shard` / `--area` / `--matrix` / `--backend` / `--strict-skips` /
`--cache-dir` / `--family-only` / `--no-family` / `--names-file` / `--watch` / `--timings` /
`--audit-ledger` 等）见
[cli.md](cli.md)。

- `--explain` 只做 discovery 与静态计划：family / sidecar 列出输入、由期望后缀推导的动作与期望
  文件；sidecar 列出 `run` / `exec` 与每条观测的 `Expect` 来源；模块 case 先列模块与源文件，再以
  `VUNA_CASE_EXPLAIN=1` 运行 wrapper 列出 inner case 名（不执行 inner case）。
- `--changed REV`：`git diff REV` 经 `Vuna.Toolkit.Changed` 分类。`lib/` 改动沿
  `[dependencies]` 反向闭包；`apps/`、`tests/` 只影响自己包；`[app-dependencies]` /
  `[test-dependencies]` 的依赖方只影响其 app / tests。只改注释或空白判 `docs`，不跑 case；
  夹具改动按 `caseInputs` 精确匹配（每个 case 的输入包含夹具目录，同目录的 `lib/` /
  `apps/` / `vuna.toml` 都算）。`--changed-scope seeds` 关掉反向闭包（只看直接改动的
  包，本地循环用；verify 的 `edit` / `precommit` 就是这个口径）。按影响面切子集用 `--area`。
- **模块 trace**：suite case 正常跑完会把「实际加载到的模块名」写进
  `.local/test-suite/trace/<owner>__<family>__<name>`（本机产物，不入库；首行
  `case-id<TAB>输入摘要`，其余行是模块全名）。选择面因此细化到模块：改一个 `lib/` 模块时，
  owner 在闭包里、但 trace 里没有该模块的 case 不跑。保守回退三档——没有 trace / 摘要过期
  （夹具改过）、trace 为空（语法错误等加载失败）、改动模块没有任何 trace 覆盖（编译器内部
  模块）：都退回 owner 包级匹配。一个 case 一个文件，`--jobs N` 的 worker 各写各的，不需要
  跨进程合并；摘要一致时跳过写回，夹具没变的常态运行没有额外加载。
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

## 覆盖率护栏、权重与新增 case

- feature 认领写在 family manifest 的 `[case].features`（一个 family 一个 feature，需要时
  可多值）；`vuna test --all --audit-ledger` 校验：每个 discovery case 至少认领一个 feature，
  否则点名 case 并要求补到它的 family manifest。
- `checks/ledger/costs.baseline`：`owner/family/` 行是族默认权重、完整 id 行是重 case 例外。
  同一审计校验它的 `owner/family/` 默认值至少命中一个 case、精确 id 仍在 discovery 里，且每个
  case 都有权重（精确行或 family 默认，unweighted 也会失败）。重录用
  `sh scripts/dev/test-costs.sh`（按实测表聚合族默认 + 例外，见
  [performance.md](performance.md)）。
- 面积 / 负责人 / case 数不落盘：planner 每次直接读 `vuna test --all --inventory --family-only`
  （family sidecar）与 `--no-family --inventory`（独立 sidecar + 模块 case）。case 由源码文件与
  `tests/cases/<name>/` 目录直接决定，
  没有可以被改掉而整族静默消失的 `[test.family.*]`。`vuna test --all --list` 是两边之和。
- inventory 每行是 `form` / `name` / `owner` / `family` / `cost` / `matrix` / `areas` / `backends` /
  `stages` / `inputs`。`form` 是形态（`family` / `sidecar` / `module`），`family` 只有 family
  sidecar 有。`inputs` 是 case 认领的输入路径（仓库根相对：夹具 / sidecar 目录），
  `--changed` 的测试面匹配按它做。`stages` 是该 case **声明**的执行阶段（`check` / `session` / `interp` / `compile` /
  `run` / `lint` / `fix` / `exec`，闭合集合在 `Test.Stage`），由 family 旗标 + 期望文件后缀
  推导：`.out` 在 `interp` 可用时只记 `interp`，`.run.out` 记 `compile` + `run`，负例记
  `check`，sidecar 记 `exec`（带 `run` 观测的加 `compile` + `run`）。`--verify-compile` 与
  `[case].interp_compile` 的退回编译是运行期选择，不进 `stages`。
  「编译执行次数」= `stages` 里含 `compile` 的 case 数，它是测试墙钟的主项：合并微程序降的是
  它，加一条进程内断言不动它。
- **默认护栏**（跑 suite 就生效，不依赖 `--audit` 开关）：
  - `audit/orphans`：已声明 family 目录里的每个夹具必须与某个 case 的 source 精确对应，
    否则注入一个失败 case。`--audit` 另有全 cases 的宽松报告，两者互不替代。
- **新增 case**：按被测对象选形态（上表），夹具放 `<pkg>/tests/cases/<family-dir>/`（正例
  `.out` / `.run.out`，负例 `.diag.json`，目录型给 `entry` + `expected.*`），用
  `vuna test <pkg> --only <family>/` 跑，`--bless` / `--bless-diag` 生成期望后人工检查；
  然后在新 family 的 `[case].features` 认领 feature（重 case 补 `checks/ledger/costs.baseline` 权重），
  最后 `vuna fmt` + 相关 suite 跑过。

局部运行（`--only` / `--filter` / `--area` / `--cost`）会把审计 case 一起过滤掉，符合预期；
切片按 inventory 选择，没有额外计数下限（见 [verify.md](verify.md)）。

## 相关阅读

- 门禁分组、CI 分片、native conformance、本地 check 命令：[verify.md](verify.md)
- 测试命令的 flag、退出码与 `vuna-dev` 边界：[cli.md](cli.md)
- 对象库与缓存布局：[cache.md](../compiler/cache.md)
- 自举锚点不变量与 fixed point：[bootstrap.md](../compiler/bootstrap.md)

# `checks/`：门禁的准入规则与索引

本目录是全部门禁的**登记与实现**：`checks/specs/<name>.toml` 是唯一登记，`checks/*.sh`
是入口脚本，`checks/lib/` 是脚本共享实现，`checks/data/` 放单个 check 的基线，`checks/ledger/`
放跨 check 的测试调度权重。选择与执行由 `vuna-dev verify` 完成。

本页只讲**准入规则**——一道 check 怎么进来、留在哪个 profile、怎么退出。单条 check 的语义清单在
[verify.md](../docs/reference/tooling/verify.md)，cost / profile / 预算模型在
[verify.md](../docs/reference/tooling/verify.md)，测试用例与切片的选择面在
[testing.md](../docs/reference/tooling/testing.md)，性能与读数纪律在
[performance.md](../docs/reference/tooling/performance.md)。

**登记清单以 `nix run .#vuna-dev -- verify list` 为准**，本页与参考页都不手写全量名单。

## 1. 一道 check 的构成

### `[check]` 字段

| 字段          | 必填 | 含义                                                                                                                                                                                                         |
| ------------- | ---- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `name`        | 是   | check id；解析期强制**等于文件名**（`checks/specs/<name>.toml`）                                                                                                                                             |
| `description` | 是   | 一句话判据；为空时 `verify validate` 拒绝                                                                                                                                                                    |
| `cost`        | 否   | `fast` / `standard` / `slow`；缺省：有 `[sidecar]` / `[module]` 取 `standard`，否则 `fast`                                                                                                                   |
| `weight`      | 否   | 这条检查在 CI 上的**墙钟秒数**，缺省 60。消费点：profile 预算的 `estimatedSeconds`（选中项之和 ÷ 并行度）与同一个 job 内的 LPT 装箱。估法见 [verify.md](../docs/reference/tooling/verify.md#单条-check-示例) |
| `timeout`     | 否   | 每条 `[[observe]]` 的硬超时（秒）；省略时用 `--timeout`，都没有则不设                                                                                                                                        |
| `requires`    | 否   | 执行前必须存在的能力名（取值见 `Vuna.Dev.Verify.Catalog.knownNeeds`）；nix 环境缺失即失败，`--host` 记 `skip(env)`                                                                                           |
| `env`         | 否   | `K = "V"` 形式的环境前缀，值走与 argv 相同的占位符展开                                                                                                                                                       |
| `subject`     | 否   | 检查消费的编译器输入：`anchor`（缺省，自举锚点）或 `native`（当前源码由锚点编译的 `src-vunac`）                                                                                                              |

`subject = "native"` 必须同时满足两条，`verify validate` 强制：`requires` 含 `alt-native`，
`env` 里的 `VUNAC` 只能绑到 `$VUNA_ALT_NATIVE`。`subject = "anchor"` 不得 `requires alt-native`，
也不得覆盖 `VUNAC`（runner 已把它固定成锚点）。

### `tags`

tag 同时承担三种职责：决定 check 的 `kind`、决定何时进入计划、给报告加标签。

| tag                                                                              | 含义                                                                                                                                                        |
| -------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `kind:<值>`                                                                      | **第一个** `kind:` 值是 check 的 kind（`static` / `test` / `bootstrap` / `perf` / `artifact` / `backend` / `package` / `build`）；其余 `kind:` 值只是触发词 |
| `always`                                                                         | 不看改动，任何非受限 profile 都选它                                                                                                                         |
| `pkg:<包名>`                                                                     | 该包（或经 `lib` 依赖反向闭包命中它的包）改动时进入                                                                                                         |
| `kind:test` / `kind:ci` / `kind:docs` / `kind:meta` / `kind:editor` / `kind:web` | 非包代码面改动时进入（`kind:test` 同时是测试类检查自身的 kind）                                                                                             |
| `side:compiler` / `side:tools`                                                   | 改动落在该侧时进入；两侧都写表示两侧都进                                                                                                                    |
| `bootstrap`                                                                      | `bootstrap.lock` 改动时进入                                                                                                                                 |
| `only:<profile>`                                                                 | 只在这些 profile 里跑，可重复；取值必须是存在的 profile 名或挂起标记 `deferred`                                                                             |
| `shard` / `warm:tools`                                                           | 是否可自动切分、执行前是否需要工具面预热                                                                                                                    |

触发词之间是**并集**：任一命中即进入计划。条目的成本档还要落在 profile 的 `cost` 允许集里
（见 §3），两者都满足才真正执行。当前登记里没有条目使用 `shard`，分片一律由
`[sidecar].shards` / `[module].shards` 给出。

### 执行面三选一

一个 spec 必须且只能声明一种执行面，缺了是解析错误。

- `[[observe]]`：脚本 / 命令步骤，适合静态守卫、性能、产物、后端契约类检查。

  | 键                                                                     | 含义                                                    |
  | ---------------------------------------------------------------------- | ------------------------------------------------------- |
  | `exec`                                                                 | argv（必填，数组）                                      |
  | `merge`                                                                | 是否把 stdout / stderr 合并后再断言                     |
  | `timeout`                                                              | 本步超时（秒），优先于 `[check].timeout` 与 `--timeout` |
  | `exit`                                                                 | 退出码期望：整数或 `"nonzero"`                          |
  | `out-equals` / `out-equals-file` / `out-contains` / `out-not-contains` | 文本断言                                                |
  | `file-exists` / `file-absent`                                          | 产物断言                                                |

  一条 `[[observe]]` 是一次执行；没写任何期望时默认断言 `exit = 0`。多条步骤串行执行，
  任一步失败即整条 check 失败。

- `[sidecar]`：从 `vuna test --all --family-only --inventory`（family sidecar）与
  `--no-family --inventory`（独立 sidecar）按 `owners` / `costs` / `backends` 选 case；`families`
  选哪些 sidecar（`["*"]` 全部 family（缺省）、`["none"]` 只要独立 sidecar、其余按 family 名）。
  `costs` 必填非空；`shards` 默认 1 且必须大于 0；`verify-compile` 打开 compile+run 对拍；
  `dedupe` 默认 `true`，关掉它表示切片有自己的执行语义（`env` / `verify-compile` / `backends`），
  整份运行并优先认领 case。`core = true` 改成按 case 的 `core` tag 选：忽略 `families`（集合横跨
  family 与独立 sidecar），也不受 `--changed` 过滤。
- `[module]`：从 `vuna test --all --no-family --inventory` 按 `owners` / `costs` 选包内模块 case，
  字段与 `[sidecar]` 相同（没有 `families`）；`core = true` 同样按 tag 选、不受 `--changed` 过滤。
  一个 check 只声明一种形态。

切片的进程由 runner 组装：`--names-file` 传入本桶的 case 清单，`TMPDIR` / `VUNA_PKG_STATE` /
`XDG_CACHE_HOME` 落在 `$OUT` 下，`VUNA_NATIVE_CPUS=1` 单核运行。

### 精选集合（`core`）

`core` 是 case 上的 tag：family manifest 写 `[family.members.<member>].tags`，独立 sidecar 写
`[case] tags`，模块 case 写 docstring 的 `@tag core`。集合有**硬上限 100**，由 `vuna-core-cases`
断言：逐 `(owner, family)`、逐 owner 至少一个代表、cost 只能是 `fast` / `standard`、切片 spec 声明的
`owners` 确实存在于 inventory。超过上限时按「重新挑选」处理，不是抬阈值；挑选顺序是
module binding > 只有 `exec` 观测的独立 sidecar > 带 `run` 观测的 sidecar（编译并运行被测程序）。

执行由 `vuna-tests-core-module` / `vuna-tests-core-sidecar` 两个切片承担（`core = true`，
`only:merge` / `only:main` / `only:bump`）。

### 脚本约定

- 入口脚本放 `checks/<topic>.sh`，POSIX sh，仓库根为 cwd，第一个参数是 `$OUT`（输出目录）。
  多个 check 共用逻辑时抽到 `checks/lib/<topic>.sh`，由入口脚本 `sh checks/lib/… "$OUT"` 调用。
- **顶层 `checks/*.sh` 必须被至少一个 `[[observe]]` 引用**：`verify validate` 把没有引用的
  `.sh` 报成「未被任何登记项引用」。`checks/lib/` 下的脚本不参与这条断言。
- `[sidecar]` / `[module]` 类检查不写脚本；它们通过测试引擎执行，`verify validate` 只校验选择面。

### `$OUT` 与 `VUNA_*` 来自哪里

runner（`Vuna.Dev.Verify.Run`）在执行前把下列占位符在 **argv 与 `env` 值**里做文本展开，
最长 token 优先：

| 占位符                        | 值                                                                  |
| ----------------------------- | ------------------------------------------------------------------- |
| `$ROOT`                       | 仓库根（`VUNA_REPO_ROOT`，未设时用 cwd）                            |
| `$OUT`                        | `<repo>/.ci/checks/<id>`（分片是 `<id>@i-N`），执行前已建好         |
| `$VUNA_BASE`                  | base 包目录                                                         |
| `$VUNAC` / `$VUNA_BOOTSTRAP`  | 一律覆盖成 `bootstrap.lock` 锚点（`subject = "anchor"` 时不允许改） |
| `$<能力名>`（`$VUNA_FMT` 等） | 当前环境里该变量的值                                                |

`requires` 的能力名只做「变量非空」探测，**不注入**：真正的变量由 devShell 导出、子进程继承，
所以脚本里可以直接用 `$VUNA_TOOLCHAIN` 这类变量，而 spec 里写 `$VUNA_LINT` 会被展开成绝对路径。

## 2. 准入：新增一条 check 前必须回答的问题

1. **判什么？** 判据要能落成一个退出码或一条数值比较。判「风格」或「看起来对不对」的检查不要加。
2. **为什么 PR 需要它？** 只有能拦住真实回归、且失败时修改方向明确的检查才配 `cost = "fast"` 进
   `pr`。其余一律降频（§3）。
3. **`kind` 选哪个？** 按检查性质选，不要按被检查的代码选：纯文本 / 结构断言是 `static`，
   跑测试集是 `test`，自举链是 `bootstrap`，性能与增长是 `perf`，产物尺寸是 `artifact`，
   后端矩阵与后端契约是 `backend`，装到一起后的 CLI 冒烟是 `package`。`build` 也是合法取值，
   当前没有登记项使用它。
4. **`cost` 选哪个？** 只有耗时，不表达重要性。`fast` = 秒级到几十秒、每个编辑循环都能跑；
   `standard` = 分钟级；`slow` = 需要重构建或长跑（e2e、perf、产物对比）。选完再按 CI 实测填
   `weight`，估法见 [verify.md](../docs/reference/tooling/verify.md#单条-check-示例)。
5. **哪些 profile 会跑？** 写清触发词（`always` / `pkg:*` / `kind:*` / `side:*` /
   `bootstrap`）与 `only:*`。`verify validate` 会替你把关覆盖：`bump` 必须选中所有非挂起项、
   非切片条目在 `bump` 下不得为空、`fast` 条目要能由自己的触发词在 `precommit` 被选中、
   `only:*` 取值必须存在。
6. **失败时人该做什么？** 结论写进 `description` 与脚本输出：是让作者改代码、调参数，还是补基线。
   **失败不要靠抬阈值或放宽基线「修」**——`checks/data/` 的基线只往下降（§6）。
7. **基线放哪？** 单个 check 自己的上限 / allowlist / 预算放 `checks/data/<check>.*`；跨 check
   的全局权重放 `checks/ledger/`。性能与体积读数不进仓库（§6）。
8. **长期红怎么处理？** 不改 `only:*` 去躲开它，也不要让它在计划里静默消失：标 `only:deferred`
   并在 `checks/data/release-omissions.toml` 带 issue 登记，spec 注释写清退出条件（§4）。

新增后跑一遍：

```console
nix develop .#check -c vuna-dev verify validate
nix develop .#check -c vuna-dev verify run --check <name>
nix develop .#check -c vuna-fmt <改动文件>
```

## 3. 频率：默认在哪个 profile 跑

profile 是「预算内的选择规则」，不是检查清单。预算与选择的不变量见
[verify.md](../docs/reference/tooling/verify.md)；下表是与准入相关的部分。

| profile     | 场景                       | cost 范围                    | 是否忽略触发词            | 预算  | 超预算承接  |
| ----------- | -------------------------- | ---------------------------- | ------------------------- | ----- | ----------- |
| `edit`      | 本地编辑循环               | `fast`                       | 否                        | 120 s | `precommit` |
| `precommit` | 本地提交前                 | `fast` + `standard`          | 否                        | 300 s | `pr`        |
| `pr`        | PR 门禁                    | `fast` + `standard`          | 否                        | 480 s | `merge`     |
| `merge`     | 合并队列                   | `fast` + `standard` + `slow` | 否                        | 900 s | `main`      |
| `main`      | 主分支兜底                 | `fast` + `standard`          | 是（全选，仍看 `only:*`） | 不限  | `bump`      |
| `bump`      | bump 批次 / 手动的全量门禁 | 全部                         | 是（不看 `only:*`）       | 不限  | —           |

CI 的事件到 profile 的映射由 `.github/workflows/verify.yml` 固定：`pull_request` → `pr`，
`merge_group` 命中 bump 批次 → `bump`，其余 `merge_group` → `merge`，push 到 `main` → `main`，
`workflow_dispatch` → `bump`；`release.yml` 不再重跑门禁，只校验 bump 留下的 `proof-<tree>`。

现状口径：

- **正确性优先**：`pr` 只跑 `fast` + `standard`；`merge` 再加上 `slow` 与 `only:merge` 的全量项。
- **非正确性检查降频**：性能、增长、成本模型、后端矩阵、产物与全量套件都在 `only:bump`
  或 `only:merge`；`vuna-perf-programs` / `vuna-artifacts` 是 `only:bump`。
- **perf / cost / growth 不进 PR**：所有 `kind:perf` 条目都在 `bump`；
  性能定位按 [performance.md](../docs/reference/tooling/performance.md) 的规程做，不靠门禁全量。
- **`main` 只兜底**：跑未写 `only:*` 的 `fast` + `standard` 项，不看触发词。
- **本地全量**用 `bump`（完整门禁；含 native 自举要用 `nix develop .#check-native`）。

预算裁剪只推迟「非 essential」项：`fast` 条目、`kind:bootstrap` 与 `test` 永远不会被预算挤掉。

## 4. 退出与改名

**删除**一条 check，四处都要动，`verify validate` 只兜住其中一部分：

1. `checks/specs/<name>.toml`；
2. 它引用的 `checks/<name>.sh`（留着会被报「未被任何登记项引用」）与只被它使用的
   `checks/lib/*.sh`；
3. `checks/data/` 里它的基线与 allowlist，以及 `checks/data/release-omissions.toml` 里的条目
   （validate 会报「已不再 deferred」）；
4. 文档里的点名与任何 `--check <name>` 调用（`verify validate` 不扫这些，需要自己 `rg`）。

**改名**等于「删旧名 + 加新名」：`name` 必须与文件名一致，改完跑 `verify validate`，
再把 `--check` 引用与文档同步。check id 是 `verify plan` / `--order` / `--check` 的键，
不是测试 case 名——`checks/ledger/costs.baseline` 用的是 **case 名**，改名 check 不牵动它。

**挂起**（`only:deferred`）：任何 profile 都不选它，只能 `--check` 手动跑。每一条都必须在
`checks/data/release-omissions.toml` 里按 `[[omit]]` 列名，带 `issue` 与 `reason`；
修好后必须删条目。`verify validate` 双向拒绝：挂起但未登记（静默漏检）、条目过期（已回
profile 却还挂着）。`bump` 的计划里 `omitted[]` 就是这份清单。

## 5. 本地怎么跑

```console
# 登记与一致性
nix run .#vuna-dev -- verify list                  # name / kind / cost / spec 路径
nix run .#vuna-dev -- verify validate              # 登记表 ↔ 脚本 ↔ 能力名 ↔ 覆盖

# 计划（只读）
nix develop .#check -c vuna-dev verify plan --profile pr --changed origin/main
nix run .#vuna-dev -- verify plan --profile bump --json | jq '.omitted'

# 执行
nix develop .#check -c vuna-dev verify run --profile edit --changed origin/main   # 改动面的快速验收
nix develop .#check -c vuna-dev verify run --check <name> [--check <name>@i/N]    # 单条
nix develop .#check -c vuna-dev verify run --profile pr --changed origin/main --host   # 复现 PR 计划
nix develop .#check-native -c vuna-dev verify run --profile bump                  # 本地全量
```

- `--changed REV` 用 `Vuna.Toolkit.Changed` 从 diff 派生 `pkg:*` / `kind:*` / `side:*` 标签；
  计划只由 `--changed` 与 profile 决定，没有从 PR 标签接入的输入。
- `--check` 接受 `id` 与 `id@i/N`，直接点名、不走 profile 选择（`only:*` 也不参与）——
  挂起项只能这样手动跑。
- `--host` 把缺能力降级成 `skip(env)`，结果不计 CI 口径；CI 不用它。
- **不要为自测跑全量**：PR 门禁由 CI 在开 PR 后执行，本地只做改动面必要的验收
  （口径见 [.agents/rules/verification.md](../.agents/rules/verification.md)）。单独排查某条
  检查时，直接 `verify run --check <name>` 或 `sh checks/<entry>.sh <OUT>` 比跑整个 profile 快。
- 分片、顺序是执行层参数：`verify plan` 与 `verify run` 对同一 profile 得到同一份计划，
  CI 只是把 items 切成 matrix。

## 6. 基线与数据的边界

| 位置                    | 放什么                                           | 规则                                                                                                                                                                            |
| ----------------------- | ------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `checks/data/<check>.*` | 单个 check 自己的上限、allowlist、预算、挂起清单 | 基线是**声明**：人写下的上限，不是某次运行的读数。只往下降；低于基线不自动改写（部分 ratchet 打印 WARN 提示重录）                                                               |
| `checks/ledger/`        | 跨 check 的全局权重                              | `costs.baseline` suite 调度权重（`owner/family/` 默认 + 重 case 例外，`sh scripts/dev/test-costs.sh` 重录）；feature 认领与 `interp_compile` 名单在 family manifest 的 `[case]` |
| Release 读数            | 性能、产物、成本对比的参照                       | **不进仓库**：读数随发布挂到 Release，对比参照是「最近一个带该读数的发布」；本机录制在 `~/.vuna/readings/local`                                                                 |

ratchet（只降不升）的现状：`checks/data/doc-coverage.baseline`（docstring 覆盖，按包）、
`checks/data/context.budget`（入口文档行数 / 冷启动字节 / 参考页总量）、
`checks/data/native-surface.baseline`（native 平台面逐行摊平），以及 `checks/data/diag-*` 的名单。
带 stale 检查的 allowlist（如 `checks/data/docs-lint.allow`）里条目失效会被报「过期条目」，
清理后必须删行。

因此：**一个检查报红时，先判断是代码问题还是基线该降**。要放宽只能在 spec 注释里写明 issue 与
删除条件，并优先用 `env` 显式注入临时豁免（`VUNA_ACCEPT` 这类接受通道），而不是改判定逻辑。

## 相关阅读

- 选择、预算与四层模型：[verify.md](../docs/reference/tooling/verify.md)
- 各 check 的语义与 CI 分片：[verify.md](../docs/reference/tooling/verify.md)
- 测试形态、切片与 area：[testing.md](../docs/reference/tooling/testing.md)
- 基准、读数与回退判定：[performance.md](../docs/reference/tooling/performance.md)
- PR / 合并队列 / 发布流程：[process/index.md](../docs/reference/process/index.md)

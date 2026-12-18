# 验证模型：cost、profile 与 verify

本页定义「一次验证跑什么、为什么是这些、谁来保证不漏」的统一模型：检查由
`checks/specs/<name>.toml` 定义，由 planner 按 profile 选出计划，由统一的
`Test.Driver` / `Test.Engine` 执行；CI 只在执行层加分片。用例怎么写见
[testing.md](testing.md)；本页同时给出单条 check 的语义。

## 四层模型

| 层                   | 职责                                                      | 唯一真源                           |
| -------------------- | --------------------------------------------------------- | ---------------------------------- |
| **定义**（check）    | 登记每条检查与它的轴、依赖、触发条件                      | `checks/specs/*.toml`              |
| **选择**（planner）  | 把 profile + 本次改动投影成一份确定的计划，并强制时间预算 | `vuna-dev verify plan`             |
| **执行**（executor） | 按计划逐条跑检查，汇总结果与 `skip(env)`                  | `vuna-dev verify run`              |
| **分发**（仅 CI）    | 把同一份计划切成并行 job                                  | CI 的 `--check id@i/N` + `--order` |

计划和执行共用一份真源：本地与 CI 对同一 profile 得到**同一个计划**，差别只在执行层是否分片。

## 三个轴

每条检查用三个正交的轴描述，planner 只根据轴与改动选择：

| 轴      | 取值                                                                                    | 含义                                                                                                   |
| ------- | --------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------ |
| `kind`  | `static` / `test` / `bootstrap` / `perf` / `artifact` / `backend` / `package` / `build` | 检查的性质：静态分析、测试套件、自举、性能、产物、后端矩阵、包内测试（`build` 合法但当前无登记项使用） |
| `cost`  | `fast` / `standard` / `slow`                                                            | 单条检查的耗时档；profile 预算据此裁剪                                                                 |
| `scope` | `changed` / `check` / `all`                                                             | 选择粒度：只跑改动命中（`--changed` + profile 口径）、单条检查（`--check`）、全量（无 `--changed`）    |

另外两个 tag 只影响选择与预热，不改变检查的执行：

| tag      | 取值                        | 含义                                                                                                                  |
| -------- | --------------------------- | --------------------------------------------------------------------------------------------------------------------- |
| `side:*` | `compiler` / `tools`        | 改动分区触发：`packages/tools/` 之外的包改动只进 `side:compiler`，`packages/tools/` 里的进 `side:tools`，跨区两侧都进 |
| `warm:*` | `compiler`（默认）/ `tools` | 执行前需要的预热组：`tools` 额外要产品入口与 cost / lsp / repl                                                        |

`subject` 声明检查消费的编译器输入（缺省 `anchor`）：

| 取值     | 含义                                                       | 约束                                                                         |
| -------- | ---------------------------------------------------------- | ---------------------------------------------------------------------------- |
| `anchor` | 自举锚点（runner 固定 `$VUNAC` / `$VUNA_BOOTSTRAP`）       | 不得 `requires = ["alt-native"]`，不得覆盖 `VUNAC`                           |
| `native` | 当前源码由锚点编译出的 native 编译器（`$VUNA_ALT_NATIVE`） | 必须 `requires = ["alt-native"]`；覆盖 `VUNAC` 时只能绑到 `$VUNA_ALT_NATIVE` |

`native` 的检查在 CI 里单独预热 `.#src-vunac`，并用带 native 编译器的 devShell
执行；`anchor` 检查只验证已发布套件的契约，不代表当前代码生成的回归。

`cost` 只描述耗时，不描述重要性；重要性由 profile 的选择规则与覆盖不变量保证。

## profile

profile 是一组预算内的选择规则，不是检查清单：

| profile     | 场景                                        | 包含                                               | 改动传播                    | 预算              |
| ----------- | ------------------------------------------- | -------------------------------------------------- | --------------------------- | ----------------- |
| `edit`      | 本地编辑循环                                | `fast`                                             | `seeds`（只认直接改动的包） | ≤ 2 min           |
| `precommit` | 提交前                                      | `fast` + `standard`                                | `seeds`                     | ≤ 5 min（300 s）  |
| `pr`        | PR 门禁                                     | `fast` + `standard`                                | `closure`（反向闭包）       | ≤ 8 min（480 s）  |
| `merge`     | 合并队列                                    | `pr` + 命中的 `slow`                               | `closure`                   | ≤ 15 min（900 s） |
| `main`      | 主分支推送兜底                              | `core` 精选集合 + 常态静态项                       | `all`                       | ≤ 10 min（600 s） |
| `bump`      | bump 批次（merge_group；CI 的唯一全量门禁） | 全部登记项（不受 `only:*` 限制；挂起项走显式清单） | `all`                       | 不限              |

**改动传播**是 `--changed REV` 的选择口径，计划与执行用同一份：

- `seeds`：只把**直接改动**的 `lib/` / `apps/` 包放进触发标签与 case 选择面（本地循环：
  改了 `vunac-frontend` 就只跑前端自己的用例，不跑下游包）。
- `closure`：种子沿包依赖图取**反向闭包**（PR / 合并队列：改了 `vunac-frontend` 会把
  依赖它的包与用例一起跑）。
- `all`：不做改动过滤（`main` 推送、`bump` 全量）。

测试面改动（`tests/` 与夹具）不受传播口径影响：按 case 的输入路径精确匹配，只跑改到的那条。
git 失败或改动里出现全局路径（根 `vuna.toml` / `checks/ledger/`）时不过滤。

预算由 planner 强制：选定条目累计的 `estimatedSeconds` 超出 profile 预算时，planner 把放不下的
检查移入 `deferred[]`，并标注承接它下一个 profile。`merge` 的超预算项由 `bump` 承接，`main`
的由 `bump` 承接；`bump` 覆盖全部登记项。`pr` 只跑 `fast` + `standard`，其余 `slow` 由
`merge` / `bump` 承接。

`main` 只跑 `core` 精选集合（加常态静态项），长尾回归检测交给 `bump`——这是有意的取舍：main
保持分钟级、每次 push 都能给出结论，宽覆盖由发布前的全量门禁兜底。`core` 的准入由
`vuna-core-cases` 断言，清单质量决定这条捷径是否成立。

## 单条 check 示例

case 用通用字段与 tag 声明轴、依赖与触发条件，执行步骤走 `[[observe]]`：

```toml
[check]
name = "vuna-typecheck-compiler"
cost = "fast"
weight = 46
tags = ["kind:static", "side:compiler"]
requires = ["vunac"]
description = "编译器侧包闭包自检（`vunac check`）"

[[observe]]
exec = ["$VUNA", "check", "--lib", "--app", "--deny-warnings", "."]
merge = true
exit = 0
```

- `requires`：运行前必须就绪的环境能力；nix 环境下缺失直接失败，host 环境记 skip。
- `weight`：这条检查在 CI 上的**墙钟秒数**（`ubuntu-latest`、`--jobs 4` 实测）。两个消费点：
  `estimate` / profile 预算（`estimatedSeconds` = 选中项之和 ÷ 并行度），以及同一个 job 里多条
  检查的 LPT 分桶（按 `weight` 降序放进当前负载最小的槽）——权重跑偏会让长检查开局占错槽，
  把 job 墙钟拖长。重录口径：取一轮 CI 里 `[i/N] pass <id> (…ms)` 的进度行；切片类检查用它
  整个 job 的墙钟减去约 25 s 固定开销（checkout / setup-nix / 预热命中）。
- tag：`always`、`pkg:*`、`kind:*`、`side:*`、`bootstrap` 决定何时进入计划。
  `pkg:<name>` 是 workspace 包名；`kind:*` 是 `test` / `ci` / `docs` / `meta` / `editor` /
  `web` 这类非包代码面，`kind:test` 同时是 kind:test 检查的自身 kind。
- `only:<profile>`：把这条检查限定在列出的 profile（可重复）。取值必须是 `profiles` 里存在的
  名字（`edit` / `precommit` / `pr` / `merge` / `main` / `bump`），或挂起标记
  `deferred`——后者任何 profile 都不选，只有 `--check` 能手动跑，用在「已知长期红、还没修完」
  的检查上。写错的名字不会被任何 profile 选中、检查会静默失效，`verify validate` 拒绝未知取值。
- `bump` 是**不看 `only:*`** 的全量 profile：它选择全部登记项，唯一的例外是 `deferred`，
  也是发布前在 merge_group 的 bump 批次上跑的唯一全量门禁。每一条 `deferred` 都必须在
  `checks/data/release-omissions.toml` 里带 issue 登记；漏登记（静默漏检）与修好后没删条目
  （清单过期）都会被 `verify validate` 拒绝。
- `shard` / `warm:*`：是否可切分、执行前预热组。

触发条件写在每条检查自己身上，新增检查时一并声明，不再维护一份与登记表分离的集中计划。

## plan.json 契约

`vuna-dev verify plan` 输出一份 JSON 计划，executor 与 CI 都消费它：

```json
{
  "profile": "pr",
  "side": "compiler",
  "warm": "compiler",
  "estimatedSeconds": 540,
  "items": [
    {
      "id": "vuna-hygiene",
      "cost": "fast",
      "shard": "",
      "estimate": 95,
      "subject": "anchor"
    },
    {
      "id": "vuna-typecheck-compiler",
      "cost": "fast",
      "shard": "",
      "estimate": 60,
      "subject": "anchor"
    },
    {
      "id": "vuna-tests-core",
      "cost": "standard",
      "shard": "0/3",
      "estimate": 250,
      "subject": "anchor"
    },
    {
      "id": "vuna-tests-e2e",
      "cost": "slow",
      "shard": "0/3",
      "estimate": 300,
      "subject": "anchor"
    }
  ],
  "groups": [
    {
      "name": "core",
      "refs": "vuna-hygiene vuna-typecheck-compiler",
      "jobs": 4,
      "native": false,
      "order": "..."
    },
    {
      "name": "batch-1",
      "refs": "vuna-tests-core@0/3",
      "jobs": 4,
      "native": false,
      "order": "..."
    }
  ],
  "deferred": [{ "id": "vuna-native-conformance", "owner": "bump" }],
  "omitted": []
}
```

- `profile`：生成本计划的 profile。
- `side`：本次改动落在哪一侧（`compiler` / `tools` / `both`；只有 `--changed` 时非空），供统计。
- `warm`：执行这些检查需要的预热组（由被选检查的 `warm:*` 派生），CI 用它选
  `.#prewarm-<warm>` 与 `.#check-<warm>`。
- `estimatedSeconds`：计划内条目累计耗时估计，受 profile 预算约束。
- `items[]`：实际要执行的检查；`shard` 为 `i/N` 的条目由执行层按切片选出本项 case；
  `subject` 是该条目的编译器输入（`anchor` / `native`），CI 用它决定 devShell 与 native 编译器预热。
- `groups[]`：执行 matrix 的组（`name` / `refs` / `jobs` / `native` / `order`）。`--max-jobs N`
  是组数上限：fast 项仍合成 `core`，其余按估算 LPT 装箱成至多 `N-1` 组（0 = 不装箱，每项一组）。
  每个 job 都要独立的 runner、checkout 与预热，超出并发额度只会排队，所以 CI 固定传
  `--max-jobs 12`；组内由 `jobs` 个 check 并行。
- `deferred[]`：因预算未进入本次计划、由 `owner` 指定的 profile 承接。
- `omitted[]`：`bump` 显式挂起的检查（`name` + `issue`），来自
  `checks/data/release-omissions.toml`；清单当前为空，所以只有 `bump` 会输出（也是空的）。

## 分区与预热

- **分区**：`side` 由**改动的包目录**推出（不是受影响闭包）——`packages/tools/` 里的包算
  `tools`，`packages/{shared,compiler}/` 算 `compiler`；两侧都有是 `both`，无包改动
  （docs / CI / meta）按 `compiler`。
  `side:*` 只用于选择检查，不改变包图的传播（`pkg:*` 仍按反向闭包）。
- **检查集合**：`vuna-typecheck-compiler` 查 `packages/compiler/vunac` 的闭包，`vuna-typecheck-tools`
  查 cli / lsp / repl / cost / dev / release 的闭包；`vuna-typecheck-all` 只在 merge / bump
  跑全仓 `.`。`verify validate` 会断言两个分区检查的根包闭包各自覆盖对应 side。
- **预热**：`.#prewarm-compiler` = 编译器 + fmt / lint / doc / dev / test / release / 后端 +
  每个库包的 store + 构建期版本模块与 CoreState 占位模块（这些都只在 builder 脚本里被引用，
  靠预热产物的引用进缓存）；`.#prewarm-tools` 再加产品入口与 cost / lsp / repl。CI 的 plan job
  先按编译器组预热
  （4 个 build 槽并行，`nix develop .#plan` 默认的串行建法不再走），算完计划后只在
  `warm=tools` 时补工具面增量。run job 用 `.#check-<warm>`；`subject = "native"` 的
  job 先预热 `.#src-vunac`，`warm=tools` 时用 `.#check-native`，否则用
  `.#check-native-compiler`。

## 本地与 CI

本地入口是 `vuna-dev verify run --profile <name>`；执行器与登记都在 `vuna-dev`（由 `bootstrap.lock` 锚点构建），`Vuna.Dev.Verify.*` 不得 import 当前编译器实现；`anchor` 检查用 `$VUNA_BOOTSTRAP`，`native` 检查把 `VUNAC` 绑到 `$VUNA_ALT_NATIVE`。`--jobs` 缺省取 profile 的并行度（`pr` = 4），与 `estimatedSeconds` 的口径一致。`verify plan --profile <name>` 只打印计划。
计划和执行仍由 verify 计算，`--all` 由 preset 隐含；需要 `VUNA_DEV`（devShell / CI 已设置）。

CI 仍直接调用 `vuna-dev verify`：plan 与 run 对同一 profile 产出同一计划，CI 把分片编码在
`--check <name>@i/N` 里，并用 `--order` 传入完整计划顺序；分片、顺序都是执行层参数，不改变
计划内容。

## 切片去重

产品测试切片按负责人（owner 包）/ cost / backend 选择；不同切片可以选择同一批 case。
执行层在同一份计划的范围内按 case 名去重：

- `dedupe = false` 的切片（带 `env` / `verify-compile` / 自己的后端过滤）先认领，整份执行；
- 其余切片按计划顺序认领剩余 case，同一个 case 只跑一次；
- CI 的每个 job 只拿到自己的 `--check`，但 `--order` 带着完整计划顺序，所以各 job 复算出
  同一个归属，不会跨 job 重复。

`verify validate` 要求带 `env` / `verify-compile` 的切片显式写 `dedupe = false`，反之
`dedupe = false` 必须有自己的执行语义。

切片先按 inventory 选择，再按 `--changed` 的**选择面**过滤：切片执行（`vuna test
--names-file`）之前，planner 用 profile 的传播口径（`seeds` / `closure` / `all`）把 inventory
折成「本次改动可能影响到的 case」，分配与分片都在这份集合上做。CI 的 plan job 与 run job
拿到同一个 `--changed <base sha>`，所以两边选出同一组 case；没有 `--changed`（`main` /
手动全量）时不过滤。`core = true` 的切片是例外：它永远在带 `core` tag 的完整清单上选。

模块 case 的 inventory 一行一个 binding（name 是 `<owner>/<module>#<@name>`），`tags` 字段随
meta 输出（sidecar 的 `[case] tags` 同样在 `tags` 里）；执行时 id 原样写进 `--names-file`。

登记表在组装计划前按 check 名排序：`fsReadDir` 的顺序不是契约，同一 profile + 同一改动必须
得到同一份计划（跨切片去重依赖计划顺序）。

有本机模块 trace（`.local/test-suite/trace/`，见 [testing.md](testing.md)「模块 trace」）时，
选择面在 owner 包内再按「case 是否加载过改动模块」收紧；trace 缺失 / 过期 / 覆盖不到改动
模块时退回 owner 包级。CI 从干净 checkout 起跑，没有 trace，仍是 owner 包 + 依赖闭包口径。

| 场景                       | 命令                                                       |
| -------------------------- | ---------------------------------------------------------- |
| 本地开发验收（改动面）     | `vuna-dev verify run --profile edit --changed origin/main` |
| 本地快循环                 | `vuna-dev verify run --profile edit --host`                |
| 本地提交前                 | `vuna-dev verify run --profile precommit --host`           |
| 本地预览 CI                | `vuna-dev verify plan --profile pr`                        |
| 本地复现 CI                | `vuna-dev verify run --profile pr --changed origin/main`   |
| CI PR 门禁（开 PR 后自动） | `vuna-dev verify run --profile pr --check <ref>`           |
| CI 合并队列                | `vuna-dev verify run --profile merge`                      |
| CI bump 全量               | `vuna-dev verify run --profile bump --check <ref>`         |

## 登记与分片

check 的唯一登记是 `checks/specs/<name>.toml`：`[check]` 写 `name` / `cost` / `tags` /
`requires` / `weight`（CI 实测墙钟秒数）/ `description` / 可选 `env`，`[[observe]]` 写执行步骤
（由 `Test.Exec` 执行，断言走 `Test.Expect` / `Test.Observe`）。产品切片只声明一种形态：
`[sidecar]` 或 `[module]`。两者都用 `owners` / `costs` / `backends` / `shards` / `verify-compile` /
`dedupe` 选择；`[sidecar]` 另有 `families`：

| `families`      | 选中的 sidecar                     |
| --------------- | ---------------------------------- |
| `["*"]`（缺省） | 全部 family sidecar                |
| `["none"]`      | 只要没有 `[family]` 的独立 sidecar |
| 其余取值        | 按 family 名匹配的 family sidecar  |

`core = true` 让切片改按 case 的 `core` tag 选：`[sidecar]` 忽略 `families`（精选集合横跨 family
与独立 sidecar），`[module]` 只看模块 case；两者都不受 `--changed` 的选择面过滤——core 是常态集合，
不是改动集合。精选清单的准入（上限、覆盖、cost 档）由 `vuna-core-cases` 断言，见
[`checks/README.md`](../../../checks/README.md#精选集合core)。

family 是 sidecar 的属性，module 没有 family，`[module].families` 是登记错误。选择面与 case 形态
详见 [testing.md](testing.md)。

分片是**完整集合的划分**而不是采样：`shards` 决定片数，planner 按实测权重（`checks/ledger/costs.baseline`
给 `owner/family/` 整族默认值、少量重 case 用精确 id 覆盖；本地 `.local/test-suite/costs.tsv`
的精确读数优先）做 LPT 划分（`id@i/N`），每片跑自己那份全部 case，
并集覆盖全集。分片数写在 case 里，本地与 CI 用同一份计划。

module 切片的编译单位是包（`--pkg-bundle` 一份包内测试二进制），所以装箱时先按 owner 分组、
再按组权重做 LPT：同一个包的 binding 不会被拆到两个分片里重复编译。sidecar 仍按 case 装箱。

## 各 check 的语义

- `bootstrap-selfhost`：锚点 → stage1 → stage2 → stage3，断言 `stage2 == stage3`（二进制），
  各 stage 的编译器闭包黑名单；`.s` 只做审计。改代码生成时 stage1 ≠ stage2 是正常的。
- `vuna-tests-wasm`：各包 suite 在 `--backend wasm` 下跑 `fast standard`，只覆盖 matrix 允许
  wasm 的 case（宿主 `wasm-host/run.mjs`），没有允许失败清单。
- `vuna-static`：结构守卫（诊断码 / IR 边界 / 进程绑定岛 / 隐藏效果 / 对象库域名 / suite 清单）。
- `vuna-hygiene`：workspace 书写面（treefmt / lib+app lint）。
- `vuna-workflow-lint`：`.github/workflows/*.yml` 的 actionlint 与 `scripts/{ci,github,release}/*.sh`
  的 shellcheck；`requires` 声明这两个工具，缺它们时按 skip(env) 记录。
- `vuna-cost-audit`：代价表解析与覆盖、容器度量探针、表侧重算 ratchet；
  `vuna-cost-regression` 做基线差分。
- `vuna-toolchain-smoke`：装到一起后的产品 CLI 功能冒烟（check / fmt / lint / dev / test / repl）。
- `vuna-wasm-browser-smoke`：Playwright 驱动 headless chromium 实跑。
- `vuna-tests-gate` / `vuna-tests-pkg-module` / `vuna-tests-pkg-sidecar` / `vuna-tests-e2e`：完整层，
  分别是全部 family sidecar 的 `fast standard`（`only:bump`）、包内模块 case
  （`only:bump`）、包内独立 sidecar（`only:bump`）、包内独立 sidecar 的 `slow`（`deferred`，在
  `release-omissions.toml` 登记）；`vuna-tests-e2e-module` 是模块 case 的 `slow`（`only:bump`）。
- `vuna-tests-core-module` / `vuna-tests-core-sidecar`：精选 `core` 集合，分别是模块 case 与
  sidecar；在 merge / main / bump 上跑，不受 `--changed` 过滤。
- `vuna-core-cases`：精选集合的准入断言（上限 100、逐 family / 逐 owner 覆盖、cost 档、spec 声明的
  `owners` 存在），并打印构成（module / 仅 exec / 带 run）。
- `vuna-tests-verify`：解释执行与 compile+run 的全量对拍；当前因两个编译侧缺口 `deferred`。
- `vuna-native-conformance`：`backend-check --scope all`，只在 bump；PR 与合并队列用窄档
  `vuna-native-conformance-pr`。
- `vuna-artifacts` / `vuna-perf-programs`：产物尺寸与生成程序运行时对比上一版发布的读数，
  在 bump 的全量 profile 里跑。

## 环境边界

默认按 nix devShell 的能力执行；`--host` 表示本地快循环，不强制能力检查：

| 模式     | 用途            | 行为                                      |
| -------- | --------------- | ----------------------------------------- |
| 默认     | CI / 本地可复现 | 在 devShell 能力下执行，缺 `needs` 即失败 |
| `--host` | 本地快循环      | 缺能力记 `skip(env)`，其余照常执行        |

`skip(env)` 表示「本环境不具备运行条件」，必须在报告中单列并计入跳过数，**不得显示为通过**；
CI 不得用 `--host` 把缺依赖降级为跳过。

## 四条不变量

1. **覆盖**：每个 profile 的选中集合与其声明一致；`main` 覆盖 `core` 精选集合与常态静态项
   （长尾由 `bump` 覆盖），`bump` 覆盖全部，计划不会无理由丢弃应跑的检查。
2. **预算**：计划内 `estimatedSeconds` 不超过 profile 预算，超出部分必须出现在 `deferred[]`
   且标注承接 profile。
3. **唯一性**：同一 profile + 同一改动得到同一份计划；检查 id 唯一，不重复执行。
4. **无静默漏检**：未被选中、被 `deferred` 或被 `skip(env)` 的检查都显式记录，不因过滤、
   分片或环境缺失而无声消失。

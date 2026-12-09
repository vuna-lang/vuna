# 验证模型：cost、profile 与 verify

本页定义「一次验证跑什么、为什么是这些、谁来保证不漏」的统一模型：检查由
`checks/registry.toml` 与 `checks/cases/<name>/case.toml` 定义，由 planner 按 profile
选出计划，由统一的 `Test.Driver` / `Test.Engine` 执行；CI 只在执行层加分片。用例怎么写见
[testing.md](testing.md)，单条 check 的语义见 [testing-gates.md](testing-gates.md)。

## 四层模型

| 层 | 职责 | 唯一真源 |
| --- | --- | --- |
| **定义**（registry / case） | 登记每条检查与它的轴、依赖、触发条件 | `checks/registry.toml` 与 `checks/cases/*/case.toml` |
| **选择**（planner） | 把 profile + 本次改动投影成一份确定的计划，并强制时间预算 | `vuna-dev verify plan` |
| **执行**（executor） | 按计划逐条跑检查，汇总结果与 `skip(env)` | `vuna-dev verify run` |
| **分发**（仅 CI） | 把同一份计划切成并行 job | CI 的 `--shard i/N` 参数 |

计划和执行共用一份真源：本地与 CI 对同一 profile 得到**同一个计划**，差别只在执行层是否分片。

## 三个轴

每条检查用三个正交的轴描述，planner 只根据轴与改动选择：

| 轴 | 取值 | 含义 |
| --- | --- | --- |
| `kind` | `static` / `test` / `bootstrap` / `perf` / `artifact` / `backend` / `package` | 检查的性质：静态分析、测试套件、自举、性能、产物、后端矩阵、包内测试 |
| `cost` | `fast` / `standard` / `slow` | 单条检查的耗时档；profile 预算据此裁剪 |
| `scope` | `changed` / `area` / `check` / `all` | 选择粒度：只跑改动命中、按 area、单条检查、全量 |

`cost` 只描述耗时，不描述重要性；重要性由 profile 的选择规则与覆盖不变量保证。

## profile

profile 是一组预算内的选择规则，不是检查清单：

| profile | 场景 | 包含 | 预算 |
| --- | --- | --- | --- |
| `edit` | 本地编辑循环 | `fast` | ≤ 2 min |
| `precommit` | 提交前 | `fast` + `standard` | 预算内 |
| `pr` | PR 门禁 | `fast` + `standard` + `slow` 样本 | ≤ 10 min |
| `merge` | 合并队列 | `pr` + 本次改动命中的 area | ≤ 20 min |
| `main` | 主分支推送兜底 | 全部 `fast` + `standard` | 预算内 |
| `nightly` | 定时全量 | 全部 | ≤ 60 min |

预算由 planner 强制：选定条目累计的 `estimatedSeconds` 超出 profile 预算时，planner 把放不下的
检查移入 `deferred[]`，并标注承接它下一个 profile。`main` 保底覆盖全部 `fast` + `standard`，
`nightly` 覆盖全部；`pr` 的 `slow` 只取 `sample = true` 的样本（当前 registry 未登记样本），其余 `slow` 由 `main` / `nightly` 承接。

## registry v2 单条示例

registry 条目声明自己的轴、脚本、依赖与触发条件：

```toml
[checks.vuna-typecheck]
kind = "static"
cost = "fast"
script = "vuna-typecheck.sh"
needs = ["vuna", "exec-path"]
triggers = { always = true }
```

case 条目把同一类属性放进通用字段与 tag，执行步骤走 `[[observe]]`：

```toml
[case]
id = "vuna-typecheck"
cost = "fast"
weight = 60
tags = ["area:ci", "kind:static", "always"]
requires = ["vuna", "exec-path"]
description = "`vuna check .` 自检"

[input]
root = "repo"

[[observe]]
exec = ["sh", "checks/vuna-typecheck.sh", "$OUT"]
merge = true
exit = 0
```

- `needs` / `requires`：运行前必须就绪的环境能力；nix 环境下缺失直接失败，host 环境记 skip。
- `triggers` / tag：`always`、`area:*`、`type:*`、`seed` 决定何时进入计划。
- `shard` / `sample` / `kind:*`：是否可切分、是否作为 `slow` 样本参与 `pr`、检查性质。

`triggers` 的四种形式：

| 字段 | 含义 |
| --- | --- |
| `always` | 总是进入计划（对应 `fast` 基线） |
| `areas` | 本次改动命中列出的 area 时进入（供 `merge` 定向） |
| `types` | 改动类型（`type:*` 标签 / 路径类别）命中时进入 |
| `seed` | 改动触及 seed 闭包时进入（自举相关） |

触发条件写在每条检查自己身上，新增检查时一并声明，不再维护一份与登记表分离的集中计划。

## plan.json 契约

`vuna-dev verify plan` 输出一份 JSON 计划，executor 与 CI 都消费它：

```json
{
  "profile": "pr",
  "estimatedSeconds": 540,
  "items": [
    { "id": "vuna-fmt", "cost": "fast", "shard": "", "estimate": 20 },
    { "id": "vuna-typecheck", "cost": "fast", "shard": "", "estimate": 60 },
    { "id": "vuna-tests-gate", "cost": "standard", "shard": "0/2", "estimate": 300 },
    { "id": "vuna-tests-e2e", "cost": "slow", "shard": "0/3", "estimate": 300 }
  ],
  "deferred": [
    { "id": "vuna-native-conformance", "owner": "nightly" }
  ]
}
```

- `profile`：生成本计划的 profile。
- `estimatedSeconds`：计划内条目累计耗时估计，受 profile 预算约束。
- `items[]`：实际要执行的检查；`shard` 为 `i/N` 的条目由执行层带 `VUNA_TEST_SHARD` 执行。
- `deferred[]`：因预算未进入本次计划、由 `owner` 指定的 profile 承接。

## 本地与 CI

本地与 CI 走同一条 `verify` 路径：plan 与 run 对同一 profile 产出同一计划，CI 只额外传入
`--shard i/N`；分片是执行层参数，不改变计划内容。

| 场景 | 命令 |
| --- | --- |
| 本地快循环 | `vuna-dev verify run --profile edit --host` |
| 本地提交前 | `vuna-dev verify run --profile precommit --host` |
| 本地只看计划 | `nix develop .#check -c vuna-dev verify plan --profile pr` |
| CI PR 门禁 | `vuna-dev verify run --profile pr --check <ref>` |
| CI 合并队列 | `vuna-dev verify run --profile merge` |
| CI 定时全量 | `vuna-dev verify run --profile nightly --check <ref>` |

```console
nix develop .#check -c vuna-dev verify plan --profile edit
nix develop .#check -c vuna-dev verify run --profile edit --host
nix develop .#check -c vuna-dev verify run --profile pr
```

## 环境边界

默认按 nix devShell 的能力执行；`--host` 表示本地快循环，不强制能力检查：

| 模式 | 用途 | 行为 |
| --- | --- | --- |
| 默认 | CI / 本地可复现 | 在 devShell 能力下执行，缺 `needs` 即失败 |
| `--host` | 本地快循环 | 缺能力记 `skip(env)`，其余照常执行 |

`skip(env)` 表示「本环境不具备运行条件」，必须在报告中单列并计入跳过数，**不得显示为通过**；
CI 不得用 `--host` 把缺依赖降级为跳过。

## 四条不变量

1. **覆盖**：每个 profile 的选中集合与其声明一致；`main` 覆盖全部 `fast` + `standard`，`nightly`
   覆盖全部，计划不会无理由丢弃应跑的检查。
2. **预算**：计划内 `estimatedSeconds` 不超过 profile 预算，超出部分必须出现在 `deferred[]`
   且标注承接 profile。
3. **唯一性**：同一 profile + 同一改动得到同一份计划；检查 id 唯一，不重复执行。
4. **无静默漏检**：未被选中、被 `deferred` 或被 `skip(env)` 的检查都显式记录，不因过滤、
   分片或环境缺失而无声消失。

## 词汇表

| 旧词 | 新词 | 说明 |
| --- | --- | --- |
| `tier` | `cost` | 按耗时分为 `fast` / `standard` / `slow` |
| `smoke` | `样本`（`sample`） | `pr` 中抽取的 `slow` 子集，不是独立层级 |
| `slices` | `slow` / area 选择 | 由 cost 与 `triggers.areas` 表达 |
| `gate` | `check` | 单条登记检查 |
| `suite 组` | `profile` | 选择规则与预算的集合 |
| `pr 组` | `profile pr` | 由 profile 选择，而非固定分组 |

`suite` 只保留「测试套件」这一含义，不再指门禁分组。profile 取代按固定分组枚举执行的做法。
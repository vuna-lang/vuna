# 代价分析与 `vuna cost`

`vuna cost` 是独立插件（二进制 `vuna-cost`，不进 seed），静态推断 `Base.*` 与内建原语的
渐进上界，并用基线守回归。复杂度不是类型健全性问题，因此它**不进 `check` 默认路径**；
界也不写进签名或在 iface 里传播（[decisions.md](../../decisions.md) 的 DEC-cost-opt-in /
DEC-cost-no-sig）。分析粒度是 `(pkg, module, def)`，逐定义只比较 `time` 通道；表里的
`alloc` 有条目，`live` 恒 `Top`，逐定义报告不产出这两个通道。

本文的条数与计数取自 `vuna cost report --format json`（`entries` / `unmodeled`）、
`checks/data/vuna-cost-baseline.jsonl`、`checks/data/cost-recompute-baseline.txt` 与
`checks/data/vuna-cost-{metrics,unmodeled}.tsv`。

## 口径

三条判定贯穿全部命令与门禁：

- **sound**：报出的界必须成立，报不出就返回 `⊤`。分析器可以更松（例如把 `O(n)` 报成
  `O(n²)`），**不允许更紧**（把 `O(n²)` 报成 `O(n)`）；已知偏差见 R7 接线
  （[gh#1051](https://github.com/vuna-lang/vuna/issues/1051)）。
- **class-only**：只推渐近类，系数丢弃，保留 `log` 维。界是「若干单项式的最大值」，
  不是精确函数；`O(a + b)` 与 `O(max(a, b))` 在非负量上是同一个上界。
- **differential**：`worse(old, new) = not (new ⪯ old)`；只报「相对基线变差」，
  不报「本来就超线性」。`concrete → ⊤` 算回归，`⊤ → concrete` 不算。

## `Bound` 与偏序

界由 [`Vuna.Cost.Bound`](../../../packages/tools/cost/lib/Vuna/Cost/Bound.vuna) 表示：

- `Bound = Top | Monos [Mono]`；空单项式列表是 `O(1)`，`Top` 渲染为 `O(top)`；
- 单项式是 `Π s^e · (log s)^l`，符号 `s = (origin, metric)`；`origin` 是 `Param i` /
  `Iter name` / `Fuel i`，`metric` 是 `Elem` / `Bytes` / `Nodes` / `Units`；
- 同一单项式内每个符号最多出现一次，指数与 `log` 幂次相加后合并；单项式按符号表字典序
  排序、去重，再删除被支配项；
- 规范化是确定性的；单项式数量超过 `monoCap` 时按同一顺序截断，丢弃个数记录在
  `Normalized` / `MulResult`，计数名是 `cost.bound.truncated`；截断不会退化成 `Top`。

偏序 `⪯` 按「每个单项式都被对面某个单项式支配」判定，支配逐符号比较：

- 指数更小即被支配（低阶吸收高阶的 `log` 因子）；
- 指数相等且 `>= 1` 时比较 `log` 幂次；
- 指数相等且为 `0` 时，`log` 的有无必须一致，否则**不可比**（见「已知边界」的
  `log@e=0`）；
- `Top` 只与 `Top` 互达，任何具体界都 `⪯ Top`。

渲染示例：`O(1)`、`O(n^2 log n + m)`；`Param 0/1/2` 记作 `n/m/k`，其余参数 `p<i>`，
`Iter s` 直接用 `s`，非 `Elem` 单位追加 `@bytes` / `@nodes` / `@units`。

## 求解规则

[`Vuna.Cost.Solve`](../../../packages/tools/cost/lib/Vuna/Cost/Solve.vuna) 把一条定义的递归形状
化成「每层非递归代价 `a` + 递归调用」的方程，只推渐进类：

| 规则 | 形状 | 结果 |
| --- | --- | --- |
| R1 | `C(n) = a + C(n-1)` | `n·a` |
| R2 | `C(n) = a + C(n-k)`（`k >= 1`，守卫减法已证） | `n·a` |
| R3 | `C(n) = a + C(n/2)`（只认语法上的 `n/2`） | `a·log n` |
| R4 | 累积器 `|acc_i| ≤ |acc_0| + i·g` | `n·(a + n·g)`；`g > 0` 即 `n²` |
| R5 | 树式递归 + 分割证据 `Σ n_j ≤ n-1` | `n·a` |
| R6 | 树式递归 + 重叠 / 未知 | `⊤`（`overlap-recursion`） |
| R7 | 同一路径 ≥2 个 `n/2` 调用（平衡分治） | `⊤`（`balanced-divide`） |

求解前先看事实标记：互递归、递归出现在 lambda 内、非加性度量、树形度量、增长实参、
迭代不单调都直接 `GaveUp`。分支互斥时取 max，同一路径顺序相加；递归站点的最贵路径
记录为 `branch=i.j`。链式递归没有分支路径时，报告用 `def -> callee` 作见证。

表条目里的回调单独表示为 `CtCallback i`：第 `i` 个参数是回调，调用次数由条目笔记给出；
调用方把回调代价乘上次数。`sortBy` 这类回调条目的迭代次数额外乘 `log`。
`CtFuel` 表示表达式分析预算耗尽，与「未知调用给 `⊤`」区分。

## 表的两个类别

[`Vuna.Cost.Table`](../../../packages/tools/cost/lib/Vuna/Cost/Table.vuna) 收录 `Base.*` 的公开
操作与内建原语，共 **100** 条；按来源分两类：

- **类别 1（`SrcCached`，47 条）**：界可由源码结构推导，条目带 `(key, source)` 摘要。
  重算必须与条目一致（`exact`），否则门禁失败。例：`List.length`、`List.append`、
  `ArrayCore.foldl`、`Queue.pushAll`。
- **类别 2（`SrcMeasured`，53 条）**：界依赖源码最坏情况模型之外的事实。
  - **带结构假设（41 条）**：假设进基线，改动即回归。闭合枚举
    `Assumption` 与当前条数：`balanced-avl` 11、`expected-hash` 10、`output-size` 10、
    `leftist-rank` 4、`amortized` 4、`divide-conquer` 1、`non-empty-separator` 1；
  - **纯内建 / 表示层实测（12 条）**：不进入重算基线。

没有进表、也不在 `unmodeled` 里的符号必须能被分析；`unmodeled` 当前 **66** 条，每条带
非空 reason（宿主效应原语、可变容器内部原语、`Stream` 等）。调用点先查表，再查同模块
定义：**表里有的符号在调用点不再展开分析**；`vuna cost analyze` 仍会逐定义报告定义体
自身。

覆盖与可证伪由三道表侧门禁守：

- `checks.vuna-cost-entries`：每个 `Base.*` key 能在源码找到 `export`，每个 `@vuna@prim_*`
  字面量都落在条目或 `unmodeled`；两边不重叠，条目数在脚本登记的范围；带探针的条目在
  N/2N/4N 上实测，实测大于声明（低估）失败，实测小于声明（高估）只告警。
- `checks.vuna-cost-table`：`checks/data/vuna-cost-metrics.tsv` 的 **7** 条容器 / 内建度量
  键可解析；base 的每个导出 `data` / `record` / `newtype` 要么有 `metric` 声明，要么在
  `checks/data/vuna-cost-unmodeled.tsv`（**52** 条）里带 reason；`field` / `sum` 必须带探针。
- `checks.vuna-cost-recompute`：类别 1 必须 `exact`，类别 2 必须仍带同一假设。

## 命令

```console
nix run .#vuna -- cost report [--format text|json] [PATH]
nix run .#vuna -- cost analyze [--format text|jsonl] [PATH...]
nix run .#vuna -- cost check --baseline FILE [--format text|json] [PATH...]
nix run .#vuna -- cost recompute [--format text|json] [--check FILE] [--write FILE] [PATH]
```

- `report`：代价表摘要。`text` 打印条目数与未建模数再逐条列出；`json`（缺省）输出
  `{entries, unmodeled}`。它只描述表，不跑源码分析。
- `analyze`：逐定义界。多个 `PATH` 按顺序分析后合并，输出按 `module.def` 排序；`text`
  每行 `pkg<TAB>module.def<TAB>界[<TAB>witness=...]`，`jsonl` 每行一个定义对象。同一个
  源码树连续两次运行逐字节一致。
- `check`：读 JSONL 基线并与当前分析比较，输出 `{findings, missing, stale}`；有发现或
  基线漂移时退出码 1。基线必须显式给出。
- `recompute`：把表条目按源码重算，分类 `exact` / `looser` / `tighter` / `incomparable` /
  `gap` / `measured` / `parse-error` / `missing-def`；`--check` 与 `--write` 互斥。

退出码统一为 0（成功）/ 1（语义失败：发现变差、基线漂移、解析失败）/ 2（用法或前提
不满足，例如缺少 `--baseline`、基线文件不存在）。

### JSONL 基线

`vuna cost analyze --format jsonl` 的输出就是基线格式。每行一个定义：

```json
{"pkg":"base","module":"Base.Class.Eq","def":"==","vars":[],"monos":{"time":[],"alloc":null},"witness":null}
```

- `monos.time` 是 `"top"` 或单项式数组；每个幂次是
  `[origin, metric, exponent, log]`，`origin` 取 `p<i>` / `iter:<name>` / `fuel<i>`，
  `metric` 取 `elem` / `bytes` / `nodes` / `units`；
- `witness` 是 `branch=i.j` 或 `def -> callee`，没有递归站点时为 `null`；
- 只有放弃（`GaveUp`）才带 `reason`，例如 `fuel-cap`。
- 读回时直接构造 `Bound` 再走偏序，不依赖文本解析。

### 重算基线

`vuna cost recompute` 的文本输出每行 `key<TAB>class<TAB>table<TAB>analyzed<TAB>detail`，
按 `key` 排序；`--write` 写带 `# vuna-cost-recompute v1` 头的同一格式。`detail` 是 gap
原因或假设文本。`--check` 的判据：

- 类别 1 必须仍是 `exact`；
- 类别 2 必须仍带同一 assumption；
- 基线有而本次没有 / 本次新增未分类条目失败；
- 分析器变强（例如 `gap → exact`）只给 `WARN`，提示用 `--write` 重签。

## 两道门禁

**表侧 ratchet**（标准 cost 门禁）：

- `checks.vuna-cost-entries`、`checks.vuna-cost-table` 守覆盖、键解析与探针；
- `checks.vuna-cost-recompute` 跑 `recompute --check`，基线
  `checks/data/cost-recompute-baseline.txt` 当前 **88** 条（类别 1 的 47 条全 `exact`，
  类别 2 带假设的 41 条全 `measured`）；
- `--self-test` 把一条基线 key 降级成 `looser` 或追加缺失 key，要求门禁能失败。

**差分回归**（nightly）：

- `checks.vuna-cost-regression` 对 `packages/shared/base/lib` + `packages/tools/obs/lib` 跑
  `cost check --baseline checks/data/vuna-cost-baseline.jsonl`；基线当前 **831** 个定义；
- 发现两类：`COST_INCREASE`（界变差，含 `concrete → ⊤`）与 `COST_FUEL_CAP`（当前分析
  预算耗尽而基线不是）；基线漂移分别报 `COST_MISSING` / `COST_STALE`；
- `COST_OVER_BUDGET` 保留类别，当前没有预算输入，不会产生；
- 只在 nightly 跑（case `only:nightly`、`cost = "slow"`），不进 PR 门禁；更新基线用
  `checks/vuna-cost-regression.sh OUT --write`（或重跑 `cost analyze --format jsonl` 覆盖
  `checks/data/vuna-cost-baseline.jsonl`），且与改动同提交。

## `⊤` 的含义与计数

`⊤`（`Top`）表示「没有证明出界」，不是「常数」。它始终是 sound 的结果，但不提供信息；
差分把它当最差界，所以 `concrete → ⊤` 是回归。

当前基线 `checks/data/vuna-cost-baseline.jsonl` 的 831 个定义中：

- `⊤` **601** 个，具体界 230 个；
- 601 个 `⊤` 里只有 **65** 个带 reason：`unknown-size` 26、`fuel-cap` 20、
  `growing-arg` 11、`overlap-recursion` 8；
- 其余 536 个是「未知调用 / 未建模形态」直接给 `⊤`，没有 reason。

求解器的放弃原因是稳定字符串：`mutual-recursion`、`recursion-in-lambda`、
`non-additive-metric`、`tree-metric`、`growing-arg`、`iter-non-monotone`、
`unknown-size`、`balanced-divide`、`overlap-recursion`、`accumulator-unbounded`、
`fuel-cap`。重算门禁把这些映射进闭合的 `GapReason`；差分门禁只把 `fuel-cap` 单独报成
`COST_FUEL_CAP`，其余都按 `COST_INCREASE` 计。

## 已知边界

- **R7 平衡分治**：`Solve.solveDivide` 在同一路径有 ≥2 个 `n/2` 调用且 `flagBalanced`
  为假时给 `balanced-divide`；但 `Analyze` 把任意 `n/2` 调用都置成 `flagBalanced`，
  逐定义分析因此不会产出该原因，半递归按 `log n` 层处理（接线缺口见
  [gh#1051](https://github.com/vuna-lang/vuna/issues/1051)）。`sortBy` 的 `n log n` 另由
  类别 2 的 `divide-conquer` 假设声明。
- **互递归**：`Analyze.isMutual` 用调用图可达性识别互递归，命中后整体给
  `mutual-recursion`（`⊤`）；不把 SCC 联立成方程组，也不推联合界。
- **递归事实标记**：`recursion-in-lambda` / `tree-metric` / `non-additive-metric` /
  `iter-non-monotone` 的求解规则存在，但分析器没有对应的置位路径，因此这些原因不会
  出现在 `vuna cost analyze` 的输出里。
- **`Stream`**：`Base.Data.Stream.map` / `toList` 在 `unmodeled` 里，理由是按消费步数展开。
- **多变量不完备**：偏序逐单项式支配，`n·m` 与 `{n², m²}` 双向都不可比；
  `e == 0` 时 `log` 的有无必须一致，`1` 与 `log n` 不可比，因此差分可能把「变好」
  报成 `COST_INCREASE`。这是 sound 但不完备的方向。
- **`metric` 形态**：声明有六种形态（`struct` / `field` / `sum` / `size` / `index` /
  `opaque`），但逐定义分析当前按 `Elem` 计量，只有表条目通过 `Formal` 的 `MetricDecl`
  拿到容器度量；用户声明的 `struct` / `size` / `index` 不改变 `vuna cost analyze` 的结果。
- **分析范围**：只做模块内，同模块 helper 会被内联；跨模块调用只查表或给 `⊤`，
  不建跨模块调用图。高阶函数只识别直接 lambda / 回调实参的有限形态，更深的结构给
  `⊤` 或触发 fuel。
- **通道**：逐定义只分析 `time`；`alloc` 在表侧有条目，`live` 恒 `Top`。不做空间峰值。

上述近似统一登记在 [gh#1048](https://github.com/vuna-lang/vuna/issues/1048)；
重算基线与分析器缺口以 `checks.vuna-cost-recompute` 为准。

## 相关阅读

- 尺寸度量声明：[syntax.md](../language/syntax.md)「声明」、容器度量契约：
  [stdlib.md](../language/stdlib.md)
- 门禁模型与 profile：[testing-gates.md](testing-gates.md)、[verify.md](verify.md)
- 已决取舍：[decisions.md](../../decisions.md)

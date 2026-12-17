# 代价分析与 `vuna cost`

`vuna cost` 是独立插件（二进制 `vuna-cost`，不进编译器闭包），静态推断 `Base.*` 与内建原语的
渐进上界，并用基线守回归。复杂度不是类型健全性问题，因此它**不进 `check` 默认路径**；
界也不写进签名或在 iface 里传播（[decisions.md](../../decisions.md) 的 DEC-cost-opt-in /
DEC-cost-no-sig）。分析粒度是 `(pkg, module, def)`，逐定义只比较 `time` 通道；表里的
`alloc` 有条目，`live` 恒 `Top`，逐定义报告不产出这两个通道。

本页不记具体条数：表与覆盖的计数以 `vuna cost report --format json`（`entries` /
`unmodeled`）与 `checks/data/vuna-cost-{metrics,unmodeled}.tsv` 为准；差分基线取自上一版发布的
`cost-baseline.jsonl`，表侧重算基线取自入库的 `checks/data/cost-recompute-baseline.txt`。

## 口径

三条判定贯穿全部命令与门禁：

- **sound**：报出的界必须成立，报不出就返回 `⊤`。分析器可以更松（例如把 `O(n)` 报成
  `O(n²)`），**不允许更紧**（把 `O(n²)` 报成 `O(n)`）。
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

| 规则 | 形状                                                             | 结果                       |
| ---- | ---------------------------------------------------------------- | -------------------------- |
| R1   | `C(n) = a + C(n-1)`                                              | `n·a`                      |
| R2   | `C(n) = a + C(n-k)`（`k >= 1`，守卫减法已证）                    | `n·a`                      |
| R3   | `C(n) = a + C(n/2)`（只认语法上的 `n/2`）                        | `a·log n`                  |
| R4   | 累积器 `                                                         | acc_i                      | ≤   | acc_0 | + i·g` | `n·(a + n·g)`；`g > 0` 即 `n²` |
| R5   | 树式递归 + 分割证据 `Σ n_j ≤ n-1`                                | `n·a`                      |
| R6   | 树式递归 + 重叠 / 未知                                           | `⊤`（`overlap-recursion`） |
| R7   | 同一路径 ≥2 个 `n/2` 调用且无 `splitHalves` 拆分证据（平衡分治） | `⊤`（`balanced-divide`）   |

求解前先看事实标记：互递归、递归出现在 lambda 内、非加性度量、树形度量、增长实参、
迭代不单调都直接 `GaveUp`。分支互斥时取 max，同一路径顺序相加；递归站点的最贵路径
记录为 `branch=i.j`。链式递归没有分支路径时，报告用 `def -> callee` 作见证。

表条目里的回调单独表示为 `CtCallback i`：第 `i` 个参数是回调，调用次数由条目笔记给出；
调用方把回调代价乘上次数。`sortBy` 这类回调条目的迭代次数额外乘 `log`。
`CtFuel` 表示表达式分析预算耗尽，与「未知调用给 `⊤`」区分。

## 表的两个类别

[`Vuna.Cost.Table`](../../../packages/tools/cost/lib/Vuna/Cost/Table.vuna) 收录 `Base.*` 的公开
操作与内建原语，按来源分两类：

- **类别 1（`SrcCached`）**：界可由源码结构推导，条目带 `(key, source)` 摘要。
  重算必须与条目一致（`exact`），否则门禁失败。例：`List.length`、`List.append`、
  `ArrayCore.foldl`、`Queue.pushAll`。
- **类别 2（`SrcMeasured`）**：界依赖源码最坏情况模型之外的事实。
  - **带结构假设**：假设进基线，改动即回归。闭合枚举 `Assumption`：
    `balanced-avl`、`expected-hash`、`output-size`、`leftist-rank`、`amortized`、
    `divide-conquer`、`non-empty-separator`；
  - **纯内建 / 表示层实测**：不进入重算基线。

没有进表、也不在 `unmodeled` 里的符号必须能被分析；`unmodeled` 每条带非空 reason
（宿主效应原语、可变容器内部原语、`Stream` 等）。调用点先查表，再查同模块
定义：**表里有的符号在调用点不再展开分析**；`vuna cost analyze` 仍会逐定义报告定义体
自身。

覆盖与可证伪由三道表侧门禁守：

- `checks.vuna-cost-audit`（条目）：每个 `Base.*` key 能在源码找到 `export`，每个 `@vuna@prim_*`
  字面量都落在条目或 `unmodeled`；两边不重叠，条目数在脚本登记的范围；带探针的条目在
  N/2N/4N 上实测，实测大于声明（低估）失败，实测小于声明（高估）只告警。
- `checks.vuna-cost-audit`（容器度量）：`checks/data/vuna-cost-metrics.tsv` 的容器 / 内建度量
  键可解析；base 的每个导出 `data` / `record` / `newtype` 要么有 `metric` 子句，要么在
  `checks/data/vuna-cost-unmodeled.tsv` 里带 reason；`field` / `sum` 必须带探针。
- `checks.vuna-cost-audit`（重算）：类别 1 必须 `exact`，类别 2 必须仍带同一假设。

## 跨模块摘要

`analyze` / `check` 把传入的多个 `PATH` 一起加载成一个项目：模块按 import 图拓扑序分析，
每个定义的分析结果就是它的**摘要**（界与结果尺寸都按该定义自己的形参编号表示）。调用点按
实参尺寸代入摘要，等价于把被调定义内联后再求界：

- 只在**已加载模块**之间合成。依赖包没有一起给出（`PATH` 缺它）就没有摘要，边落 `⊤`。
- 解析只走 `import` 声明：全限定名、`import … as` 的别名、以及 import 模块名末段
  （`MutDynArray.raw` 里的 `MutDynArray`）。门面重导出不解析——`import Base` 不提供
  `Base.append` 的摘要。
- 不可代入的一律 `⊤`：摘要里出现 `Iter` / `Fuel` 符号（定义内部的循环度量）、实参个数与
  形参个数不符（部分应用）、实参尺寸推不出、被调者自己放弃。
- 模块 import 成环时没有拓扑序：环里的模块按模块名顺序收尾，**先分析的一方看不到后者的
  摘要**，环上的调用因此合成成 `⊤`（sound）。
- `$` / `|>` 与嵌套应用（`(f a) b`）都按一次真实调用处理：应用头是形参、未知名字或摘要
  不可用时落 `⊤`。代价与尺寸两条路径同一口径（`f $ x` 的尺寸就是 `f x` 的尺寸，不是 `x` 的）。
- 高阶（被调者把某个形参当函数应用）没有摘要：`withMutRef` / `Array.init` 这类组合子因此
  是 `⊤`；表条目里的 `CtCallback` 是手写的替代。结果尺寸摘要不改变这一条——被调者的代价
  依赖调用方给的回调，它自己的界只能是 `⊤`。

### 结果尺寸摘要

摘要除了界还带**结果尺寸**（同一套 `Param i` 表示）。调用点按实参尺寸代入后，这个尺寸直接
当作被调结果的尺寸用，因此 `append (f xs) ys` / `reverse (go xs)` / `length (render d)` 这类
「把被调结果再喂给尺寸敏感位置」的形态不会仅仅因为「不知道 `f xs` 有多大」就落 `⊤`。
尺寸敏感位置指 `append` / `reverse` / `map` / `filter` / `length` / `toList` / 容器 `insert`
等有尺寸规则的调用，以及表条目的迭代计数。

- **键按调用点写法登记**：裸定义名、`模块.定义`、`import … as` 的别名前缀、import 模块名
  末段。裸名只在「非限定 import 的候选模块里恰好一个模块有这个定义」时登记，与调用点解析
  （`summaryTargets`）同一口径；本模块的键优先。
- **递归定义的结果尺寸**按种子 `1 + Σ|pᵢ|` 代入自递归调用后检查形状：必须是「常数 + 每个
  形参至多一次」。形参出现两次（`grow (append xs xs)`）、乘成 `n·m`、或含 `Iter` / `Fuel`
  符号都给 `⊤`——递归深度会把它们放大成超线性。非递归定义直接给计算出的体尺寸。
- 摘要按定义名顺序算两遍：第二遍能看到第一遍的全部摘要，所以「被调 helper 定义在使用者
  之后」也能拿到尺寸。两遍都只用已经算好的 sound 摘要，不会互相抬高。
- 结果尺寸只在**已加载模块之间**传播，与界同一条 import 边；没有摘要的被调者仍是 `⊤`。

## 命令

```console
nix run .#vuna -- cost report [--format text|json] [PATH]
nix run .#vuna -- cost analyze [--format text|jsonl] [PATH...]
nix run .#vuna -- cost frontier ENTRY [--format text|json] [--depth N] [PATH...]
nix run .#vuna -- cost check --baseline FILE [--format text|json] [PATH...]
nix run .#vuna -- cost recompute [--format text|json] [--check FILE] [--write FILE] [PATH]
```

- `report`：代价表摘要。`text` 打印条目数与未建模数再逐条列出；`json`（缺省）输出
  `{entries, unmodeled}`。它只描述表，不跑源码分析。
- `analyze`：逐定义界。多个 `PATH` 按顺序分析后合并，输出按 `module.def` 排序；`text`
  每行 `pkg<TAB>module.def<TAB>界[<TAB>witness=...]`，`jsonl` 每行一个定义对象。同一个
  源码树连续两次运行逐字节一致。
- `frontier`：从入口定义展开调用图，逐定义给出既有分析的界，并把会让界断掉的边分类；
  见下节。深度上限缺省 6。
- `check`：读 JSONL 基线并与当前分析比较，输出 `{findings, missing, stale}`；有发现或
  定义集合漂移时退出码 1（门禁只把 `findings` 当失败，漂移只报告）。基线必须显式给出。
- `recompute`：把表条目按源码重算，分类 `exact` / `looser` / `tighter` / `incomparable` /
  `gap` / `measured` / `parse-error` / `missing-def`；`--check` 与 `--write` 互斥。

退出码统一为 0（成功）/ 1（语义失败：发现变差、定义集合漂移、解析失败、入口找不到或歧义）/
2（用法或前提不满足，例如缺少 `--baseline`、`--depth` 不是非负整数）。

### `frontier`：成本树的断点

`frontier` 不改变任何界：它把从入口可达的定义沿调用图展开（跨模块也展开），逐定义给出
**同一个** `analyze` 界，并把每条会让父定义界断掉的边分类。`ENTRY` 是 `Module.def`，或全局唯一的裸定义名（重复即报歧义）。
`PATH` 是加载的源码根（缺省 `.`）；只有加载了的模块才能被展开，依赖的包要一并给出。

文本输出以 `entry` / `nodes` / `blockers` 三行计数开头，随后每行 `node` 或 `blocker`：

```console
entry<TAB>Vuna.Fmt.Cli.fmtRun
nodes<TAB>99
blockers<TAB>123
node<TAB>0<TAB>Vuna.Fmt.Cli.fmtRun<TAB>O(top)
node<TAB>1<TAB>Vuna.Fmt.Cli.fmtScanKeep<TAB>O(n)
blocker<TAB>cross-module<TAB>2<TAB>Vuna.Fmt.Cli.expandPath<TAB>Vuna.Toolkit.SourceScan.collectVunaFiles
blocker<TAB>size-unknown<TAB>4<TAB>Vuna.Fmt.Cli.sentinelCounts<TAB>Base.Data.String.substring<TAB>arg1=⊤(unknown-call)
```

`node` 行是 `深度 / 定义 / 界`，深度到 `--depth` 上限而未展开的定义带 `cut` 标记。
`blocker` 行是 `类别 / 调用者深度 / 调用者 / 被调名[ / 说明]`。`json` 输出
`{entry, nodes, blockers, counts}`；`counts` 覆盖全部类别（含 0）。

类别（闭合集合，`Vuna.Cost.Frontier.BlockerKind`）：

| 类别               | 含义 / 下一步                                                                    |
| ------------------ | -------------------------------------------------------------------------------- |
| `cross-module`     | 被调定义在另一个已加载模块，但没有可用摘要（自身放弃 / 形参个数不符 / 尺寸未知） |
| `cycle`            | 跨模块环：被调链能沿展开图回到调用者（SCC 未联立）                               |
| `mutual-recursion` | 与调用者同一模块内 SCC（`scc=N` 是组大小）：求解器整体给 `⊤`                     |
| `unmodeled`        | 符号在 `unmodeled` 清单里，说明列原因                                            |
| `prim`             | `@vuna@…` 运行时 / 宿主原语：没有源码级尺寸                                      |
| `size-unknown`     | 表条目依赖形参，而实参尺寸推不出（`arg<i>=⊤(原因)`）                             |
| `unloaded`         | 名字来自没加载的 import 模块：把该包加进 `PATH`                                  |
| `no-source`        | 名字没有可解析的源码定义                                                         |
| `ambiguous`        | 多个 import 模块都定义了这个名字                                                 |

判定顺序与 `Vuna.Cost.Analyze` 的调用点解析一致：局部绑定 / 自递归 → 互递归组 → 字段选择 /
构造子 / 语言内建 → 代价表 → 同模块定义 → 跨模块摘要 → 未建模 / 原语。补充口径：

- **表优先于同模块定义**（与 `lookupEntry` / `lookupDef` 的先后一致）；互递归组例外，
  组内调用单独标成 `mutual-recursion`。
- **覆盖不算断点**：字段选择（首段小写）、构造子（首字母大写且无点号）、
  `@vuna@tuple@*` / `@vuna@record@*` / `@vuna@list@*`、`isPrimitiveShape`、`isModeledPrim`
  与表条目都不进 `blockers`。
- **`size-unknown` 只看表条目**：变量实参与 lambda 实参的尺寸由调用点上下文决定，不在边上
  报（否则整份报告都是 `unbound`）。
- **无源码名字的归属**：限定名解析模块，裸名只按 `import` 的模块找；`import … qualified`
  只引入限定名，带别名的 import 同时把裸名引入作用域。
- 展开是广度优先，每个定义只展开一次（首次即最短深度）；`blockers` 按
  `(类别, 调用者, 被调名, 说明)` 去重排序，同一源码树连续两次运行逐字节一致。

### JSONL 基线

`vuna cost analyze --format jsonl` 的输出就是基线格式。每行一个定义：

```json
{
  "pkg": "base",
  "module": "Base.Class.Eq",
  "def": "==",
  "vars": [],
  "monos": { "time": [], "alloc": null },
  "witness": null
}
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

- `checks.vuna-cost-audit` 守覆盖、键解析与探针，并跑 `recompute --check`；基线是入库的
  `checks/data/cost-recompute-baseline.txt`（类别 1 全 `exact`，类别 2 带假设的全 `measured`）；
- `--self-test` 把一条基线 key 降级成 `looser` 或追加缺失 key，要求门禁能失败。

**差分回归**（bump / release）：

- 参照是**上一版发布**的 `cost-baseline.jsonl`（Release 资产
  `readings-<version>-vuna-cost-regression-cost-baseline.jsonl`，由
  `scripts/release/readings.sh` 抓取到 `$VUNA_READINGS_DIR`；没有发布读数时回退到本机录制
  `~/.vuna/readings/local/`，两者都没有就只报告）；本版读数每次重新产出并随当版发布挂成资产；
- `checks.vuna-cost-regression` 对 `packages/shared/base/lib` + `packages/tools/obs/lib` 跑
  `cost check --baseline <该读数>`；
- 只在**共同定义**上判定：界变差报 `COST_INCREASE`（含 `concrete → ⊤`），当前分析预算
  耗尽而基线不是报 `COST_FUEL_CAP`，两者都失败；定义集合漂移（新增报 `COST_MISSING`、
  删除报 `COST_STALE`）只报告，不失败；
- `COST_OVER_BUDGET` 保留类别，当前没有预算输入，不会产生；
- 只在 bump 与 release 跑（case `only:bump`、`cost = "slow"`），不进 PR 门禁；
- 接受一条回归用 `$VUNA_ACCEPT`（逗号分隔 glob，按 `module.def` / `pkg:module.def`）或
  `verify.yml` 的 `accept` 输入（在 bump 分支上重跑门禁）；接受记录体现在当版 cost 读数里，
  仓库不留「已接受」文件。

## `⊤` 的含义

`⊤`（`Top`）表示「没有证明出界」，不是「常数」。它始终是 sound 的结果，但不提供信息；
差分把它当最差界，所以 `concrete → ⊤` 是回归。

差分基线里每个定义只记 `time` 一个通道（`"top"` 或单项式数组）；`⊤` 与具体界 / 空界的
条数随源码版本变化，以当版读数
`readings-<version>-vuna-cost-regression-cost-baseline.jsonl` 为准。reason 只在重算门禁的
`GapReason` 统计里出现，基线 JSONL 不保存逐条 reason。

求解器的放弃原因是稳定字符串：`mutual-recursion`、`recursion-in-lambda`、
`non-additive-metric`、`tree-metric`、`growing-arg`、`iter-non-monotone`、
`unknown-size`、`balanced-divide`、`overlap-recursion`、`accumulator-unbounded`、
`fuel-cap`。重算门禁把这些映射进闭合的 `GapReason`；差分门禁只把 `fuel-cap` 单独报成
`COST_FUEL_CAP`，其余都按 `COST_INCREASE` 计。

## 已知边界

- **R7 平衡分治**：`Analyze` 只在「每个递归调用点的实参都能对上一个
  `case splitHalves ... of (l, r)` 分支变量」时把 `flagBalanced` 置为真；普通 `n/2`
  调用不算拆分证据。`Solve.solveDivide` 在同一路径有 ≥2 个 `n/2` 调用且该事实为假时给
  `balanced-divide`，有证据时按 `log n` 层求解。`sortBy` 的 `n log n` 另由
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
- **`metric` 形态**：子句有六种形态（`struct` / `field` / `sum` / `size` / `index` /
  `opaque`），但逐定义分析当前按 `Elem` 计量，只有表条目通过 `Formal` 的 `MetricDecl`
  拿到容器度量；用户声明的 `struct` / `size` / `index` 不改变 `vuna cost analyze` 的结果。
- **分析范围**：同模块 helper 会被内联；跨模块调用合成到**摘要**上（见「跨模块摘要」与
  「结果尺寸摘要」）。高阶函数只识别直接 lambda / 回调实参的有限形态，更深的结构给 `⊤`
  或触发 fuel；被调结果只有在有结果尺寸摘要时才能继续参与尺寸推导，其它形态仍给 `⊤`。
- **通道**：逐定义只分析 `time`；`alloc` 在表侧有条目，`live` 恒 `Top`。不做空间峰值。

上述近似统一登记在 [gh#1048](https://github.com/vuna-lang/vuna/issues/1048)；
重算基线与分析器缺口以 `checks.vuna-cost-audit` 为准。

## 相关阅读

- 尺寸度量声明：[syntax.md](../language/syntax.md)「声明」、容器度量契约：
  [stdlib-data.md](../language/stdlib-data.md)
- 门禁模型与 profile：[verify.md](verify.md)
- 已决取舍：[decisions.md](../../decisions.md)

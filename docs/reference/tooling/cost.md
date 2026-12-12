# 代价模型与 `vuna cost recompute`

`vuna cost` 报告 `Base.*` 与内建原语的渐近时间 / 分配 / 存活界。界用
[`Vuna.Cost.Bound`](../../../packages/cost/lib/Vuna/Cost/Bound.vuna) 的单项式表示：
系数丢弃、只保留指数与 `log` 因子，`Param i` 指第 `i` 个参数，`Iter "k"` 指条目笔记里的量。

## 条目分类

表的每条记录按来源分两类：

- **类别 1（`SrcCached`）**：界由源码结构推导，必须与 `vuna cost recompute` 的重算结果一致。
  重算对源码做与编译器相同的精化 / 调用图分析：递归方程、互递归 SCC、高阶函数的回调迭代、
  `String` / `Array` 表示代价与 `append` 等尺寸规则都走同一套规则。
- **类别 2（`SrcMeasured`）**：界依赖源码最坏情况模型之外的事实（内建原语、表示层、观测实测，
  或结构假设）。带结构假设的条目在 `Assumption` 里显式声明，例如 AVL 平衡、左偏堆 rank、
  摊还、哈希期望、输出量与平衡分治；假设文本进 baseline，改动即视为回归。

闭合集合用 enum 表达（`Assumption`、`RecomputeClass`、`GapReason`），新增成员必须让消费点
穷尽匹配编译失败。

## 重算命令

```console
nix run .#vuna -- cost recompute                    # 打印全部重算结果（text）
nix run .#vuna -- cost recompute --format json      # JSON
nix run .#vuna -- cost recompute --write FILE       # 重写 baseline
nix run .#vuna -- cost recompute --check FILE       # 与 baseline 比较
```

输出行是 `key<TAB>class<TAB>table<TAB>analyzed<TAB>detail`，按 `key` 排序，界用
`Bound.render`，不依赖哈希遍历序。`class` 取值 `exact` / `looser` / `tighter` /
`incomparable` / `gap` / `measured` / `parse-error` / `missing-def`；类别 1 的 `detail` 是
`-` 或分析器放弃原因，类别 2 的是假设文本。

`--check` 的判据：

- 类别 1 必须仍是 `exact`，否则失败；
- 类别 2 必须仍带同一假设，假设变化失败；
- baseline 有而本次没有（源码或条目被删）失败，本次新增条目失败；
- 分析器变强（`looser` → `exact` 等）只给 `WARN`，提示重写 baseline。

类别 1 的回归由 `checks.vuna-cost-recompute` 守：它跑 `--check`，并在 `--self-test` 里追加一条
baseline 专属 key，要求门禁能检出缺失条目。baseline 在
`checks/data/cost-recompute-baseline.txt`，只能用 `--write` 生成，不要手改。

## 分析器边界

分析器只接受结构化可证的形态；给不出界时返回闭集 `GapReason`（互递归、平衡分治、树度量、
重叠递归、增长实参、累积器无界、迭代非单调、回调未知等），重算把它渲染成 `gap` 详情。
类别 1 条目落进 `gap` 即 ratchet 失败：要么补分析规则，要么把该条目迁到类别 2 并写明闭合假设，
不能留 `⊤`。

纯原语条目（`prim_*`）与内建表示不在重算范围；类别 2 里没有结构假设的实测条目也不进入
baseline。

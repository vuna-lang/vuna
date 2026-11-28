# native GC 设计（重写计划）

本页是 native 运行时 GC 的**目标形态与分阶段落地计划**：现状读数、缺陷清单、设计取舍、
每阶段的验收口径。现状实现与边界见 [native-runtime.md](native-runtime.md) §1.2；
自举链读数见 [native-selfhost.md](native-selfhost.md) §4。

## 1. 现状读数（决定优化空间的实测）

`check packages/compiler`（12 核，全冷，`VUNA_NATIVE_GC_LOG=1`）：

| 量 | 读数 |
| --- | --- |
| 墙钟 / GC 累计 | 48 s / **27 s（56%）** |
| full 回收 | 36 次，**24.0 s（89% of GC）** |
| minor 回收 | 101 次，1.3 s（5%） |
| 单次 full 最大 | **3.4 s**（live 2.34 GB / mapped 4.6 GB） |
| 末次 live / mapped / 对象数 | 2.34 GB / 4.6 GB / 46 M |
| 平均对象 | 52 B |

36 个 full 回收点的回归（实测点，非估算）：

```
cost ≈ 0.80 ms/MB(live) + 0.23 ms/MB(mapped)
     ⇒ 标记 ≈ 64%，清扫 ≈ 36%
```

换算成字级：**每个 live 机器字 ≈ 10 ns**，每个对象 ≈ 74 ns。这个数不是指令太慢——
是**访存**：46 M 个对象散在 4.6 GB 里，每个对象的块头读一次就是一次 cache miss。

同一后端的生成程序基准（`bench/programs`）native vs vuna-OCaml 后端是 1.2–2.8×，
自举链是 5.6–7.7×：差距不在算法常数，而在**编译器这个负载的 live 曲线**（见 §2.1）。

## 2. 结论与取舍

### 2.1 live 是真活，不是垃圾

| `VUNA_NATIVE_GC_MIN` | 回收次数 | full 后 live 中位 | full 后 live 最大 |
| --- | --- | --- | --- |
| 1 MiB（缺省） | 137 | 161 MB | 2501 MB |
| 8 MiB | 79 | 440 MB | 2557 MB |
| 64 MiB | 43 | 1053 MB | 2788 MB |

三个阈值下**末次 live 都在 2.5–2.8 GB**。所以「回收太稀、垃圾被留住」不成立：末段的
2.5 GB 在最后一次整堆回收后依然存活，是编译器的中间结构（接口表、解表、项重写缓存）。

⇒ **调阈值不是答案**（实测三档墙钟都是 48–50 s）；要么降 live 体量（§5.3），要么让每次
full 更快（§5.2）。

### 2.2 保留的三个已验证取舍

1. **非移动**（不压缩）：保守根下移动是不可能的；非移动让「漏标的字」只多留垃圾，不会失效。
2. **保守根**：逐帧扫 `rbp` 链，不生成栈图。`architecture-target.md` D3 的结论仍成立。
3. **两代**：minor 只扫根集 + 脏卡片，full 重扫全堆。

### 2.3 放弃的两个取舍

1. **「寄存器不是 GC 根」**（`Runtime.vuna:833` 的注释）。见 §3.1：这条假设在代码生成里
   并不成立。
2. **清扫 ∝ mapped**。mapped/live = 2× 时清扫白扫一半；§5.2 的段级回收把这条轴压回 live。

## 3. 已确认的正确性缺陷（重设计的前置）

这两条是**先于性能**的问题：带它们做任何重设计，定位难度都会翻倍。

### 3.1 gh#296：默认阈值下 native 编译器编出错误 IR

- 现象：`36_eff_pure_entry` 反复编排时 payload 里一个整数字节不同，插件报
  `invalid IR payload`。二分：`48e7276` 10/10 通过 → `ed351eb`（终止性遍历收敛，改变
  分配形状）10/12 失败。
- 复现口径（**两者缺一，失败率就掉到 0**）：走 `backend-check --scope parity`（含
  `compile` + `cc`，与门禁同一条命令）、**共享 `VUNA_STORE` / `VUNA_PKG_STATE`**、
  输出目录名逐轮递增长度。

判决矩阵（每格 12–32 轮，`distinct=1 failed=0` 才算通过）：

| 口径 | 结果 | 说明 |
| --- | --- | --- |
| 默认 | **不通过**（多数轮失败） | 缺陷在场 |
| `GC_NOFREE=1`（清扫不回收） | 通过 | 回收侧一关就不出错 |
| `GC_NOPROMOTE=1`（存活块不晋升） | 通过 | 不产生老代就出错 |
| `GC_CARDS_ALL=1`（老代全当根） | 通过（偶有 1 轮） | 把卡片覆盖的缺口补上 |
| `GC_MIN=64 GiB` | 通过 | 集合变稀 |
| `gcMinorRunsLimit=0`（只做整堆） | 通过 | 没有年轻代回收 |

**关键负结果（本轮最重要的一条）**：任何**扰动性**改动都会让 #296 消失，包括

| 扰动（无语义作用） | 结果 |
| --- | --- |
| `gc_collect` 入口压 14 个寄存器、`span` 里扣掉这 112 字节 | 通过（32/32 × 7 轮） |
| 入口**只**压 8 字节 `rbx`、`span` 里扣掉 8 字节 | 通过（24/24 × 2 轮） |
| 入口压 14 个寄存器、`span` **不**扣（阈值被抬高） | 通过 |
| 入口压 14 个**零**（形状相同、内容不含任何指针） | 通过 |

所以「现象消失」**不是修好**：它只说明这个缺陷对**集合触发的时机**极敏感。把任何一段
栈变得可扫、或让集合稀疏一点，那个窗口就关上了。这条否掉了两种看起来像解法、实则掩盖
的改法：

1. **加固定长度的可扫栈区**（压栈 / `.bss` 快照）——形状一改就“通过”，但真正的漏根点
   未必被覆盖；用它当判据会自欺。
2. **调阈值 / 调 minor 比例**——同上是压掉触发频率。

⇒ #296 的定性：**年轻代回收在「对象只写了一半、引用还只在寄存器里」的窗口里把活对象
当死块**。三个开关各自从不同方向关上这个窗口（不回收 / 不晋升 / 老代全当根），所以它们
都能“通过”，但都只是症状层面的证据。

真正的修法要在**分配点把对象变可达**（在逐字段求值之前就把新对象登记为根，而不是依赖
「寄存器不是根」这条已被证伪的约定），下一阶段按这条做，判据用本页 §4 的探针（不是
「压栈后能过」）。

### 3.2 gh#297：`VUNA_NATIVE_GC_STRESS=1` 下必崩

`vuna-native check` 在 `GC_STRESS` 下报 `impossible branch`，与输入规模无关（`main = 42`
也崩）。判决矩阵：

| 口径 | `main = 42` 的 `check` |
| --- | --- |
| `GC_STRESS` | 崩溃 |
| `GC_STRESS` + `NOFREE` | 不崩（但极慢，120 s 内跑不完 ⇒ 不能算通过） |
| `GC_STRESS` + `NOPROMOTE` / `CARDS_ALL` | 同上，跑不完 |
| `GC_STRESS` + `GC_MIN=64 GiB` | 崩溃 |

所以这条**不在** #296 的同一个窗口里（那三条开关都能消掉 #296，但消不掉它），是独立的
标记侧漏根，需要单独定位。

## 4. 诊断开关（已落地）

| env | 语义 | 用途 |
| --- | --- | --- |
| `VUNA_NATIVE_GC_LOG=1` | 逐次回收打一行（`n/live/alloc/cards/gen/span/segs/mapped/objs/gcus`） | 成本归因 |
| `VUNA_NATIVE_GC_STRESS=1` | 每次分配前都回收 | 抓漏根（**必须保持可用**） |
| `VUNA_NATIVE_GC_NOFREE=1` | 清扫**不回收**任何块（只标记 / 晋升） | 区分「过早回收」与「漏标记」 |
| `VUNA_NATIVE_GC_NOPROMOTE=1` | 年轻代回收不晋升（存活块保持年轻代） | 判定缺陷是否依赖「老代 + 卡片覆盖」 |
| `VUNA_NATIVE_GC_CARDS_ALL=1` | 年轻代回收把每段所有卡片区间都当根扫（minor 变 O(mapped)） | 判定卡片覆盖是否漏了区间 |
| `VUNA_NATIVE_GC_MIN` / `_MEM_LIMIT` | 阈值 / 硬上限 | 形状对照 |

诊断开关的代价只在打开时付（都是回收路径上的一个 `.bss` 判读），默认关闭；三个「判决」
开关的用途是分离症状来源，**不能**当成修好的证据（见 §3.1 的负结果表）。

回归探针 `nix/tools/native-ir-stability.sh`：同一夹具、共享 store、逐轮递增的输出目录名，
要求每轮都成功且 payload 摘要唯一。用法：

```console
VUNA_ALT_NATIVE=./result-native/bin/vuna-native sh nix/tools/native-ir-stability.sh /tmp/ir
```

它现在是**红**的（在 `main` 上就红），所以先不进 CI 门禁；#296 修好后再登记为
`checks.vuna-native-ir-stability` 并进 `codegen-native` 的 PR 计划。

## 5. 目标形态

### 5.1 L1：并行标记 + 并行清扫（核心）

单线程是当前 27 s 的第一约束：机器 12 核，GC 只用一个。

- **标记**：N 个扫描线程，共享一个工作池式标记栈（原子 `or` 块头使重复入栈自然退化为
  「已标」），STW 期间所有 mutator 已停车（现有 `rt_gc_requested` / `safepoint` /
  `rt_parked` 机制已经是完整实现）。
- **清扫**：按**段**分片，每线程负责连续的段区间 ⇒ 顺序访存，同时改善局部性。
- **线程数**：`VUNA_NATIVE_GC_THREADS`，缺省 = `sched_getaffinity` 的可用核数（不封顶；
  `0` = 回到单线程，诊断用）。堆小于 `nativeGcParallelMinBytes`（缺省 64 MiB）时自动单线程，
  保住小程序的启动成本。
- **不做**：并发标记（mutator 与标记并发）。当前 `full` 的单次最大停顿是 3.4 s，若并行后
  降到 300 ms 级，并发标记的收益（延迟）就不值它引入的三色不变式与灰波处理。

预期：标记 64% × (1 - 有效并行度)，清扫 36% 同形 ⇒ GC 27 s → **5–7 s**，
`check packages/compiler` 48 s → 28 s。

约束（必须同时满足）：

- `GC_STRESS` / `NOFREE` / `GC_LOG` 下仍能跑（诊断路径固定单线程扫描，避免调试噪声）；
- 段级清扫的分片边界只在段起点，块不跨段（现有 `gc_sweep` 已按段前进，天然满足）；
- 标记栈溢出时所有线程一起扩容（同一把锁；溢出是罕见路径，不是热路径）。

### 5.2 L2：清扫与映射

| 改动 | 机制 | 预期 |
| --- | --- | --- |
| 空块 run 合并 | sweep 阶段把相邻空块合成更大的块（按段内 run，不跨段） | 块数下降 ⇒ `mapped` 与卡片遍历下降 |
| 段回收 | full 后无存活块的段 `madvise(MADV_DONTNEED)`（**保留映射**，安全）并摘出 `rt_segs` / `rt_seg_idx` | `mapped` 跟 live 走 |
| 尺寸类序号缓存进块头 | 死块回收不再用 `shl` 循环重算类序号 | sweep 常数 |
| full 触发反馈 | 用「上次 full 后 live 是否下降」代替 `promoted × 2 > threshold` | full:minor 比从 35:100 降到 ~10:120 |

### 5.3 不做（记入已否决）

| 方向 | 否决理由 |
| --- | --- |
| 精确根（按槽 kind 过滤） | `Repr` 实测 `need-clear` = 89%，上限只省 11% 的字；且 CPS 后 39% 值位置 kind 未知（gh#146） |
| 移动 / 压缩 GC | 保守根下不可行；先要精确根，而精确根的收益只有 11% |
| 并发（增量）标记 | 并行后停顿降到 ~300 ms，收益不值三色不变式 |
| 降 live 体量靠 GC | live 是编译器的中间结构（§2.1），属表示层/生命周期问题，不是 GC |

## 6. 分阶段落地

| 阶段 | 内容 | 验收 |
| --- | --- | --- |
| L0a | 分配点把新对象在**写字段之前**变可达（不是「多扫一段栈」） | §3.1 的探针 32/32 × 3；`GC_STRESS` 下 `check packages/base` 退出 0；`compiler` A/B 代价 ≤2% |
| L0b | 修 #297（`GC_STRESS` 下的独立漏根） | 同上 + `GC_STRESS` 不再 `impossible branch` |
| L1 | 并行标记 + 段分片清扫 + `GC_THREADS` | `compiler` 的 GC 27 s → ≤7 s；`bench/programs` 37 项不劣化（小程序自动单线程） |
| L2 | 空块合并 / 段回收 / 类序号缓存 / full 触发反馈 | `mapped/live` ≤1.3×；`toolchain` 87 s → ≤55 s |

每阶段独立 PR。L1 与 L2 的门禁：`checks.vuna-native-artifact`、`native-surface`、
`vuna-tests-native`、`native-conformance-pr`、`bench/programs --check`。

## 7. 与 OCaml 的距离怎么读

`native / OCaml` 的比值里含三块：前端（同一份精化，native 慢 6–7×）、codegen 检查（同）、
GC（native 独有，OCaml 侧是 `ocamlopt` 的 GC）。L1+L2 之后 compiler 包的比值预期落到
**3–4×**；要再往下就是 `bench/programs` 那条线（对象表示、闭包与字典派发），不在本页范围。

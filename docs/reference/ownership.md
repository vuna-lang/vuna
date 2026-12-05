# 所有权与确定性释放（P2）

本文是 E7（gh#637）P2 的设计口径：线性值 + move + drop、非 GC 堆、无 RC。目标是让
**不需要 GC 的值**（字节缓冲、序列化产物、宿主资源句柄）能在作用域结束时确定性回收，
普通代码继续用 GC。它不承诺完整的借用检查；那部分见
[architecture-target.md](../architecture-target.md) 的 P3 与 gh#105 / gh#97 / gh#102。

## 1. 现状

### 1.1 线性值

- `linear data` / `linear record` / `linear newtype` 把族标记成线性（[qtt.md](qtt.md) §1、§5）；
  该族的值只能被 quantity 1 的 binder 绑定，用量检查要求**恰好消费一次**；
- 线性闭包捕获受 `TC_LinearCaptureEscapes` 限制（[qtt.md](qtt.md) §6）：捕获线性值的 λ
  只能立即按 1 消费，不能作为返回值或 ω 字段逃逸；
- 运行时**不做**所有权检查：线性是静态纪律，擦除只按 `rigIsErased`（0 擦除，1/ω 保留）。
  运行时没有引用计数，也没有析构器。

当前 base 里的线性值只有三个：`Base.Container.Region`（作用域字节缓冲）、它配套的
`Snapshot`，以及 `Base.Effect.Core.Cont`（一次性续延）。编译器内建的 `LinFun a b`
也是一次性闭包类型，但它是函数值，不是待释放资源（[qtt.md](qtt.md) §6）。`MutRef` / `MutArray` /
`MutBuffer` 等是 ω 值句柄，靠 `MutOp` 行标记 + `with*` 关闭，不是所有权（[effects.md](effects.md) §8.8）。

### 1.2 三端表示与释放点

`Region` 的 payload 在三端都**不被 GC 扫描**；Native 已不由 GC 管理（`mmap` + 显式
`munmap`），OCaml / WASM 仍由 GC 分配 / 回收：

| 后端 | 句柄 | payload | 增长 | 释放 |
| --- | --- | --- | --- | --- |
| OCaml | `Obj.t ref` 指向 `{ data : bytes; len : int }` 可变记录 | `bytes`（no-pointer block，major heap） | 倍增后换 `bytes` | `@vuna@prim_mbufToString` 复制出串，旧缓冲交给 GC |
| WASM | `$buf` struct `{ data : array i8; len : i32; cap : i32 }`（WasmGC） | `array i8`（无引用，不被 tracing 扫描） | 倍增后换数组 | 同上，复制出 `$str` |
| Native | 24 字节 GC 块 `[data][len][cap]`（leaf） | `mmap` 匿名页（不在 GC 段内） | mmap 新块 + 复制 + munmap 旧块 | `finish` 复制出串后 `munmap`；`release` 直接 `munmap` |

确定性只体现在**释放点**：`finish` 是唯一把缓冲交还给运行时的位置，调用之后内容不可再读。
Native 的 region 负载在 `finish` / `release` 处立即 `munmap`；OCaml / WASM 的 payload 仍由
GC 回收，回收时机不确定（普通值同理）。

除释放点之外，还有一层现成的确定性退出机制：Eff 的 `bracket` / `bracketExn`
（`Base.Effect.Core` / `Base.Effect.ScopedError`）把 release 注册到 handler 的 cleanup 栈，
**use 里任意效应 abort 都会执行 release**。它作用于效应动作，不作用于纯值。

### 1.3 逃逸（已封印）

`withRegion : {a : Type} -> ({s : Type} -> (1 r : Region s) -> a) -> a`。body 对类型级
参数 `s` 隐式全称量化，elaborator 把隐式 lambda binder 当刚性类型变量检查，因此返回
类型 `a` 不能提到 `s`：令牌既不能直接返回，也不能经 helper / 线性包装返回
（`TC_TypeMismatch`，`expected …, got s`）。这是 ST 风格的生成性参数，用现有的依赖 Pi +
隐式 binder 实现，不需要新的类型系统原语；`s` 运行时 0 擦除。

线性再保证令牌恰好消费一次，两者合起来：`withRegion` 内的缓冲一定在 `finish` /
`release` 处被消费。回归锁 `compiler/typed/Typed/RegionSeal.vuna`。语言级 rank-2 值
多态与通用 `Base.ST` 仍未做（gh#105 / gh#97），需要时另立设计。

## 2. 设计问题

### 2.1 drop 协议

三种候选：

1. **显式 drop**：`release : (1 r : Resource) -> Unit` 一类函数，调用方负责在每个出口消费；
2. **作用域自动 drop**：`with*` 在作用域结束时释放，包括 abort 路径；
3. **隐式析构 / 仿射值**：允许 binder 不消费，由编译器插入 drop。

取舍：1 已可用，成本最低，作为协议的下界；2 在 Eff 路径上已经由 `bracket` 提供，
纯路径的「作用域结束」在封印后由线性消费保证（令牌必须被 `finish` / `release` 消费）；
3 需要给 `Rig` 增加「至多一次」（仿射）或让 drop 可从类型推导，牵动用量检查与擦除，
收益不足以先做。

**drop 不能做成类型类**：类型类实例方法的形参默认 ω，线性值传不进去（[qtt.md](qtt.md) §9、
gh#97）；擦除后也没有运行时字典可选析构。因此释放函数按具体资源类型定义。

释放的语义统一为：**内容不再可读，资源可以在这一点回收**；不承诺立即把页还给 OS
（allocator 可以缓存）。

### 2.2 非 GC 堆

Native 的 region payload 已经移出 GC 堆（P2.2，gh#709）：`data` 是 `mmap` 的匿名页，
句柄是 `alloc_leaf` 的 3 字块（不扫描 payload 指针、不写屏障）。增长时 `mmap` 新块 +
复制 + `munmap` 旧块；`finish` 复制出字符串后立即 `munmap`，`release` 直接 `munmap`。
已死 region 不再占 GC 段与分配预算。读数见 [regions.md](regions.md) §4.2。

OCaml 侧（编译器自身）保持 `bytes`：它已经是 no-pointer block，换 off-heap 会牺牲
编译器自身的可移植性，收益不成立。WASM 侧保持 WasmGC（P2.3，gh#716）：payload 数组不被
tracing 扫描，倍增垃圾只占总分配的约 0.8%，GC 暂停约 2%；主项是逐字节 boxed `Int` /
append，换 linear memory 不会消除它。读数与重新评估条件见
[regions.md](regions.md) §4.3。

### 2.3 与 Eff / 闭包 / 类型类

- 线性值可以出现在 `Eff r a` 的返回值里，行不影响线性性；但**不能**放进 handler 状态、
  cleanup 闭包或 `Eff` 的捕获环境（ω 位置），这些位置会被用量检查拒绝；
- 因此「作用域自动 drop」在 Eff 路径上的正确形态是 **cleanup 栈持有隐藏句柄**（非线性的
  `@vuna@MBuffer`），而不是把线性令牌交给 cleanup 闭包；
- 类型类见 §2.1；实例体里不要构造线性值。

### 2.4 循环引用

线性值必须恰好消费一次：用线性类型构造环，要么在某处复制（被线性规则拒绝），要么要求
无限次消费（不可能）。所以线性类型本身不产生环。可成环的是 ω 值句柄（`MutRef` 之间互指），
它们仍归 GC；region payload 只含字节、无指针，也没有环。P2 不引入环检测。

## 3. 决策

| 编号 | 决策 | 理由 |
| --- | --- | --- |
| D-own1 | drop 先做**显式**（`release`）；封印后令牌必须在 body 内消费，释放点确定 | 线性保证恰好消费一次；不需要隐式析构 |
| D-own2 | 不引入析构器 / RC；释放是具体类型的显式函数 | 类型类装不进线性值；RC 与 D3 冲突 |
| D-own3 | 封印用 phantom 参数 + 隐式 type-lambda 在库层落地；语言级 rank-2 只在需要通用 `ST` / 借用时评估 | 现有依赖 Pi 已经提供生成性检查，无需新原语 |
| D-own4 | 非 GC 堆按后端推进，先 native；OCaml 保持 `bytes` | 三端语义不变，只换存储来源 |
| D-own5 | 线性值不产生环；ω 句柄的环仍归 GC | 线性消费规则 + payload 无指针 |
| D-own6 | drop 的语义是「不可再读 + 可在该点回收」，不承诺立即归还 OS | allocator 可缓存 |
| D-own7 | wasm region 保持 WasmGC，暂缓 linear memory | payload 数组不被 tracing 扫描，增长分配约占总分配 0.8%，GC 暂停约 2%；主项是逐字节 boxed `Int` / append；等 Int 表示优化或 GB 级 region 再评估 |

## 4. 阶段

| 阶段 | 内容 | 验收 |
| --- | --- | --- |
| P2.0（本文） | 设计口径 + `Region.release` 显式 drop 点 | 文档 + 现有测试；不改变运行时语义 |
| P2.1 | 封印：`Region s` phantom + 隐式 type-lambda（gh#711） | 逃逸在类型层被拒；`RegionSeal` 回归锁 |
| P2.2 | native region payload 走 `mmap` / `munmap`，句柄改 leaf（gh#709，已完成） | native GC `top_heap` / 收集次数不再随 region 大小增长；三端输出一致 |
| P2.3 | wasm payload 评估（gh#716，已完成） | 结论：保持 WasmGC；linear memory 暂缓（读数见 [regions.md](regions.md) §4.3） |
| P2.4 | 语言级 rank-2 / 仿射值（按需） | 需要通用 `ST` / 借用时再设计 |

每阶段的收益用现有 GC 口径（`alloc_bytes` / `gc_collections` / `live` / `top_heap` /
RSS，见 [performance.md](performance.md)）说明，不新建独立基准程序。

## 5. 相关阅读

- 线性类型与用量检查：[qtt.md](qtt.md)
- region 设计与逃逸边界：[regions.md](regions.md)
- 效应与 `MutOp`：[effects.md](effects.md) §8
- 目标形态与 P3：[architecture-target.md](../architecture-target.md)
- 值句柄逃逸债务：gh#105；线性多态：gh#97；运行时所有权：gh#102

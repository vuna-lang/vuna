# Region：作用域字节缓冲与线性令牌

**现状**：v1 已落地 `Base.Container.Region`（作用域字节缓冲 + `linear newtype` 令牌），
三端（OCaml / WASM / Native）走同一组原语；只含原始字节 payload，**不承载 GC 指针对象**。
本页记录设计口径、逃逸规则、跨后端表示、读数与下一刀的位置。

## 1. 目标与边界

E7（gh#637）的终态是「生成程序与编译器自身都尽量零 GC」。P1 先做最小的
**region / arena 切片**：

- 一块作用域内有效的字节缓冲，写路径**不建逐字节 cons**，也不产生每次操作的堆对象；
- 消费令牌时整块交给运行时：`finish` 复制出快照，`release` 直接丢弃（不拷贝）；
- GC **不扫描** payload：OCaml 是 `bytes`，WASM 是 `(array i8)`，Native 是 `mmap` 的
  匿名页（`finish` / `release` 立即 `munmap`；OCaml / WASM 仍由 GC 管理，回收时机不确定）；
- 令牌用线性类型保证「写链恰好消费一次」，不能把区域带出普通数据路径。

v1 **不做**：含 GC 指针的 region 对象、注册根、作用域结束的自动 drop / RAII、borrow
checker、全语言零 GC。显式 drop 是 `release`；自动 drop 与确定性内存回收在 P2/P3 及
gh#105 里推进（口径见 [ownership.md](ownership.md)）。

## 2. API

```vuna
import Base.Container.Region as Region

build : String
build =
  Region.withRegion (
      \r =>
        let
          r1 = Region.appendByte r 104
          r2 = Region.appendString r1 "i"
        in Region.finish r2
    )
```

| 入口 | 语义 |
| --- | --- |
| `withRegion : {a : Type} -> ({s : Type} -> (1 r : Region s) -> a) -> a` | 分配空缓冲，把线性令牌交给 body；body 必须恰好消费令牌，且不能返回令牌 |
| `appendByte : (1 r : Region) -> Int -> Region` | 追加一个字节（取低 8 位），返回同一令牌 |
| `appendString : (1 r : Region) -> String -> Region` | 追加字节串 |
| `snapshot : (1 r : Region) -> Snapshot` | 取快照（`String`）并保留令牌；`MkSnapshot r s` 解构后可继续写 |
| `clear : (1 r : Region) -> Region` | 清空内容（容量保留），用于逐 token 复用 scratch |
| `finish : (1 r : Region) -> String` | 消费令牌，返回最终串 |
| `release : (1 r : Region) -> Unit` | 显式 drop：消费令牌、丢弃内容（不付 `finish` 的拷贝），缓冲在这一点交给运行时 |

上面每个入口都带隐式 `{s : Type}`（签名里省略）；`Region s` 的 `s` 是类型级 phantom，
运行时 0 擦除。表示：`Region` 是 `linear newtype` 包住隐藏的 `@vuna@MBuffer`，位置透明、
**每次写操作不分配包装对象**。
`Snapshot` 是线性对（令牌 + 非线性的 `String`），只在需要「取快照后继续写」时用。

### 2.1 写法约束

- 令牌必须作为**最后一个参数**穿过 helper：`fill : Int -> (1 r : Region) -> Region`，
  调用 `fill n r`。curried 多参数里线性参数在前会被判成线性闭包逃逸。
- 线性值不能进 `List` / `Maybe` / `(,)` 这类 ω 字段容器，也不能被普通函数返回
  （`TC_LinearOverused` / `TC_LinearCaptureEscapes`）。
- 把线性结果直接传给内建原语/通用函数时，先把结果 `let` 出来再用；
  应用位置按参数 Rig 缩放，ω 参数会把整段表达式的用量放大（见 [qtt.md](qtt.md) §6）。

## 3. 逃逸：封印

`withRegion` 的 body 对类型级 region 参数 `s` **全称量化**：

```vuna
withRegion : {a : Type} -> ({s : Type} -> (1 r : Region s) -> a) -> a
```

调用方仍写 `withRegion (\r => ...)`，elaborator 插入隐式 `\s =>`，并按**刚性类型变量**
检查 body。于是 body 的返回类型 `a` 不能提到 `s`：令牌不能直接返回，也不能经 helper /
线性包装返回；线性再保证令牌恰好消费一次。两者合起来：

- 逃逸在类型层被拒（`TC_TypeMismatch`，诊断里是 `expected …, got s`）；
- 令牌一定在 body 内被 `finish` / `release` 消费，缓冲的释放点确定。

这是 ST 风格的生成性参数，用现有的依赖 Pi + 隐式 binder 实现，**不需要新的类型系统
原语**；`s` 是运行时 0 擦除的 phantom，只在类型层存在。显式写类型时要写 `Region s`
（或让调用点推断）。回归锁：`compiler/typed/Typed/RegionSeal.vuna`（逃逸被拒 / 正常
消费通过）。

完整的 rank-2 值多态、通用 `Base.ST` 式 API 与生命周期推断仍未做（gh#105 / gh#97）。

## 4. 跨后端与零分配

三个后端都只新增**纯原语**：写操作直接返回同一个隐藏句柄，避免 `Eff` thunk 每次调用
分配，也让优化器看到「结果被后续写链使用」而不会删掉写操作。OCaml / WASM 复用已有的
`@vuna@MBuffer` 存储；Native 的 region 负载单独走 `mmap`，句柄仍是 3 字块但改成
**leaf 类**（不扫描 payload 指针、不写屏障）。

| 后端 | 存储 | region 原语实现 |
| --- | --- | --- |
| OCaml | `bytes`（payload 不被 GC 扫描） | `dtp_regionNew` / `dtp_regionFinish` / `dtp_regionRelease` 复用 `dtp_mbuf*` |
| WASM | `$buf { data: (array i8), len, cap }` | `$rt_regionNew` / `$rt_regionFinish` / `$rt_regionRelease` 复用 `$rt_mbuf*` |
| Native | 句柄 `[data][len][cap]`（leaf）；`data` 是 `mmap` 匿名页 | `region_new` / `region_append*` / `region_finish` / `region_release`；增长 = mmap 新块 + 复制 + munmap 旧块 |

Native 的 `region_finish` 在复制出字符串后立即 `munmap`，`region_release` 直接 `munmap`；
`region_clear` 只把 `len` 置 0，保留映射供 scratch 复用。这样 region 大小不进入 GC 的
`live` / `mapped` / 回收次数，确定性释放只取决于 `finish` / `release` 这两个线性消费点。

OCaml 侧同时把 `@vuna@MBuffer` 的内部表示从 `(bytes * int) ref` 改成「`ref` 指向可变记录」：
旧实现每次追加都分配一个 `(bytes, len)` pair；现在只原地改 `len`（容量增长时才换 `bytes`）。
这一条对 `Base.Container.MutBuffer` 同样生效。

### 4.1 微读数（stage1，OCaml 后端）

构造 200000 字节的串（逐字节追加）：

| 实现 | `minor_words` | `major_words` | `minor_collections` | `top_heap_words` |
| --- | --- | --- | --- | --- |
| `List Int` + `reverse` + `strPack`（词法当前写法） | 1048785 | 206 | 2 | 638976 |
| `Region`（`appendByte` 链 + `finish`） | **199** | 0 | 1 | 36864 |

region 路径的分配只剩初始 16 字节缓冲与倍增时的几次拷贝，payload 与最终串都不进年轻代扫描。

### 4.2 微读数（stage1，Native 后端）

同一个「逐字节构造 + 消费令牌」程序，Native 上分别测 `release`（只释放、不取串）与
`finish`（复制出串）：

| 程序 | region 大小 | `VUNA_NATIVE_MEM_LIMIT` | GC 诊断 | 结果 |
| --- | ---: | ---: | --- | --- |
| `fill` + `release` | 64 MiB | 16 MiB | 无回收行（收集次数 0） | exit 0 |
| `fill` + `finish` | 200000 B | 缺省 | 无回收行 | 输出 `200000` |
| `fill` + `finish` | 64 MiB | 16 MiB | 在 `finish` 复制输出串时超限 | exit 2（预期） |

`strace -e mmap,munmap` 显示 region 按倍增序列 `mmap` 到 64 MiB，`release` 时
`munmap(..., 67108864)` 立即归还。对照 P2.2 之前：payload 是 GC 段里的 `alloc_leaf` 块，
64 MiB 会进入 `gc_live` / `gc_since` 并触发回收；现在 GC 的 `mapped` 始终只有堆段本身。
`finish` 的最后一次分配仍是普通 `String`（64 MiB），所以它会正常计入 GC 预算——这是
输出值的成本，不是 region 的存储成本。

### 4.3 Wasm 评估（P2.3）

问题：WasmGC `array i8` 不被 tracing 扫描，但分配 / 增长 / 释放仍归 V8；是否值得换成
线性内存？在 Node v24.22.3 / V8 13.6 上，用逐字节 `appendByte` 构造 region，分别测
`release` 与 `finish`（stage1，compiler `0260cee`）：

| region | 程序 | 墙钟 | GC 次数（scavenge / mark-compact） | GC 暂停总/最大 | 累计分配 |
| ---: | --- | ---: | --- | ---: | ---: |
| 8 MiB | release | 218 ms | 307 / 1 | 37.6 / 3.4 ms | 1.9 GB |
| 64 MiB | release | 1354 ms | 544 / 2 | 56.1 / 3.5 ms | 15.2 GB |
| 256 MiB | release | 5378 ms | 1252 / 3 | 118.5 / 6.1 ms | 60.9 GB |
| 8 MiB | finish | 201 ms | 307 / 1 | 11.4 / 3.4 ms | 1.9 GB |
| 64 MiB | finish | 1411 ms | 544 / 2 | 44.7 / 3.8 ms | 15.3 GB |
| 256 MiB | finish | 5532 ms | 1252 / 3 | 132.3 / 13.6 ms | 61.2 GB |

强制 `gc()` 前后的 V8 堆（`process.memoryUsage().heapUsed` / RSS）：

| region | 程序 | `_start` 后 heapUsed | `gc()` 后 heapUsed | `_start` 后 RSS | `gc()` 后 RSS |
| ---: | --- | ---: | ---: | ---: | ---: |
| 64 MiB | release | 168 MB | 4.8 MB | 300 MB | 200 MB |
| 64 MiB | finish | 235 MB | 4.8 MB | 368 MB | 200 MB |
| 256 MiB | release | 473 MB | 4.6 MB | 602 MB | 199 MB |
| 256 MiB | finish | 741 MB | 4.6 MB | 870 MB | 199 MB |

口径：GC 表用 `node --trace-gc-nvp` 统计 `_start` 期间（不含测试脚本强制的回收）；
堆表用 `--expose-gc`，在 `_start` 后与两次 `global.gc()` 后各取一次
`process.memoryUsage()`。单次运行，读数用于量级判断。

读法：

- region 的倍增垃圾约为最终大小的 2 倍（8/64/256 MiB → 16/128/512 MB），只占总分配的
  约 **0.8%**；其余 ~99% 是逐字节路径上 boxed `Int` / append 的小对象。
- GC 暂停占墙钟约 **2%**（256 MiB：118–132 ms / 5.4 s），最大单次 6–14 ms；payload
  数组不被 tracing 扫描，标记成本不是问题，主要是分配体积与堆容量。
- `release` 在 wasm 上仍不是确定性释放：不取串，但 payload 要等下一次 GC；`finish`
  额外分配输出 `$str`（256 MiB 时堆峰值从 473 MB 升到 741 MB）。
- 换成 linear memory 能降低 V8 堆峰值（去掉 payload 数组与增长垃圾），但不会消除占
  99% 的逐字节小对象分配，也不会让 `release` 自动复用；按当前读数收益不足以支撑一个
  手动分配器。

**结论：保持 WasmGC，暂缓 linear memory。** 重新评估的条件：wasm 的 `Int` 表示去装箱 /
逐字节 append 开销下降，使 payload 成为可见份额；或 region 进入 GB 级、WasmGC 单对象与
堆上限成为实际约束；或某个 wasm 用例明确需要确定性释放 / 立即复用。

## 5. 第一刀落在哪里

暖 store `check packages/compiler` 的分配归因里，最大头仍是持久 `HashMap` 的 `Array.copy`
（约 11% 采样）、数组读与字符串切片；词法器按字符 cons 的部分约 3%。

实际落脚点（P1.1，gh#689）：

1. **单段切片**：标识符 / 内部名 / 数字 / 浮点 / 运算符 / 行注释 / 块注释本来都是源串里
   的连续片段；collector 只推进游标、记起点，收尾一次 `strSubstring`——不建逐字符
   `List Int`，也不经过 region。行注释的尾部空白改成按字节回扫后切一次。
2. **多段模板文本**：只有出现转义时才是多段。每段原文仍是 `strSubstring`，转义只追加
   一个解码字符，收尾一次 `String.join ""`（`strConcatMany` 单遍分配）。
3. **Store 头行解析**：`frameSplit` 在前 512 字节里按字节索引找换行，去掉 `strUnpack`
   的 cons 链。

**为什么多段文本没用 region**：`Region` 的令牌是线性值，而词法扫描器是「多分支 + 递归」
的形态。用量检查对 `if` / `case` 分支取 join，`join(0, 1) = ω`，于是任何一条不消费令牌
的路径（错误分支、EOF、fuel 守卫）都会把令牌判成「用了两次」（`TC_LinearOverused`）。
逐 token 新建 region 还多一次缓冲拷贝。真实模板里转义很少，分段切片 + 一次 join 在这条
路径上更便宜。region 适合**直线写链**（逐段 append 后一次 `finish`），不适合把令牌线程
穿过带错误分支的递归扫描器。

读数（stage1，OCaml，冷 store 的 `check packages/compiler`，230 个模块，`VUNA_OBS=1`
span 的 `args.allocWords`）：

| span | 改前 | 改后 |
| --- | ---: | ---: |
| `vuna.parse.lex` | 56.26M words | **41.72M words（−25.8%）** |
| `vuna.parse.header` | 10.17M words | **7.96M words（−21.7%）** |
| `vuna.parse.syntax` | 71.71M words | 71.71M words（token 序列不变） |

同一份源码上全仓 `vuna fmt --check .` 通过（token / 注释 / 模板文本与改动前逐字节等价）。
剩下的词法分配主要是游标记录（`Chars`）与 token 列表本身，不再是逐字符 cons。

## 6. 后续

- 词法热路径的剩余分配在 `Chars` 游标（每步一条记录）与 token 列表；再往下要改游标
  表示，不在 region 的收益面；
- region 的直线写链落点：构造大串的直线循环；多分支递归扫描器需要非线性 builder
  （当前不做）。canonical 编码器实测**不是**大头：冷 `check packages/compiler` 的
  `moduleHashes` 编码 37.4M words、`encModuleState` 35.0M words（同一轮 iface compute 里
  `cpOfModule` 修前是 216.0M words，见 [performance-hotspots.md](performance-hotspots.md) §2.1），
  所以没有为了编码去做全栈 region 迁移。
- 语言级 rank-2 / existential（gh#105）只在需要通用 `ST` / 借用时再评估；region 的封印已用 phantom 参数落地；
- P2 的所有权 / 确定性释放、P3 的 borrow checker 再往含 GC 指针的对象推进。

## 相关阅读

- 可变容器与 `MutOp`：[effects.md](effects.md) §8.8；容器清单：[stdlib.md](stdlib.md)
- 线性用量规则：[qtt.md](qtt.md)
- 原语与后端：[primitives.md](primitives.md)、[wasm.md](wasm.md)、[native-runtime.md](native-runtime.md)
- 性能与 GC 读数：[performance.md](performance.md)、[performance-hotspots.md](performance-hotspots.md)
- 目标形态与非目标：[architecture-target.md](../architecture-target.md)
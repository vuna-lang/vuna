# native 自举（native selfhost）

本页是 native 自举的**可执行口径与读数**：`vuna-native-compiler`（把编译器自身编到 native 的产物）怎么产生、
它现在通过哪些检查、成本落在哪里。门禁清单与 scope 语义在
[testing-checks.md](testing-checks.md)「后端自举 conformance」；信任锚点与 rotation 在
[bootstrap.md](bootstrap.md)；后端实现与运行时见 [native.md](native.md) / [native-runtime.md](native-runtime.md)。

## 1. 两个层次

| 层次 | 判据 | 入口 |
| --- | --- | --- |
| 产物自举 | 编译器源码由同一套 DT 检查器与 codegen 编到 native，链接出自带运行时的二进制，能启动并执行编译器命令 | `nix build .#vuna-native-compiler` |
| conformance 自举 | 该二进制能自检整个 workspace，并在对拍 / 夹具上与 OCaml 编译器给出相同结果 | `nix run .#backend-check -- --compiler native` |

产物自举只证明「编译器能被 native 目标编出来并启动」；conformance 才证明「它能承担编译器的工作」。
两者现在都通过：`selfhost` scope（逐成员 `check`，§4.1）23/23 通过、0 error，整仓 `check .`
（文本格式，成员逐进程）也 0 error。

信任锚点仍是 OCaml `seed-ocaml/`；native 链已经有独立的 `seed-native/`（`.s` 文件集）、
`vuna-native-seed` 与 `vuna-native-compiler`，`checks.seed-native-selfhost` 守
`stage1 == stage2`。锚点切换的前提与顺序见 [bootstrap.md](bootstrap.md)「锚点演进」。

## 2. 产物与平台前提

- `vuna-native-compiler` 派生（`nix/build/packages.nix`）：用 `vuna-native-seed`（stage 0，
  来自 `seed-native/`）+ `vuna-target-native` 插件把 `packages/compiler` 编到 native，产出
  `bin/vuna-compiler`；不再经过 ocaml 宿主编译器。它只装二进制与身份文件；需要同目录带 native 插件时用组装产物
  `vuna-native-compiler-with-native`，多个后端用 `VUNA_EXEC_PATH` 组合（例如 parity 的
  wasm 侧）。`build-id` 是编译器源码闭包身份，`cache-tag` 是二进制摘要。
- 编译器派生都不带 `base`：无 manifest 的单文件由调用方设 `VUNA_BASE`（runner 自己设），
  面向最终用户的 `vuna` 才按可执行文件相对布局安装 `base/`。
- 平台是 x86-64 Linux（SysV AMD64），静态链接、无 libc。构建期只需要 `cc` / `as` / `ld`；
  它们与 wasm 侧的 `wasm-tools` / `wasm-opt` 同属**构建期外部工具，不进 TCB、不进 seed**。
- 同一 IR 的 `.s` 文件集逐字节确定；ELF 字节只保证行为（依赖链接工具版本）。
- 编译器自身的 native 产物（`bench/baselines/artifacts.json` 的 `self` 用例；
  `nix run .#vuna-artifacts -- --target native --only self --check` 按基线判定尺寸漂移）：

  | 指标 | 读数（16 核，冷对象库） |
  | --- | --- |
  | `.s` 文件集 | 165 个文件 / 26.3 MB / 1,080,657 行（`bench/artifact.sh` 口径，只计 `.s`） |
  | ELF | 6.4 MB |
  | codegen（`pack --no-compile`） | 12.0 s；同机 OCaml 目标 13.0 s ⇒ **0.93×** |
  | `cc` 工具链 | 1.6 s |

  codegen 的判据是**同机比值**而不是绝对秒数：`checks.vuna-native-codegen-budget` 在同一个
  driver 二进制下各跑一次 `--target native` / `--target ocaml`，比值 ≤3 才算通过。
  逐段构成用 `VUNA_OBS=1 vuna pack --no-compile --target native packages/compiler`
  ＋ `vuna-dev obs summarize` 查看；插件的 pass 链也可以脱离整条编译命令单独重跑
  （`VUNA_KEEP_PLUGIN_IR=1` 保留载荷后直接调 `vuna-target-native`）。

## 3. 复现

```console
nix build .#vuna-native-compiler-with-native --out-link result-native
nix run .#backend-check -- --compiler native --scope selfhost
nix run .#backend-check -- --compiler native --scope selfhost-stress
nix run .#backend-check -- --compiler native --scope parity --target ocaml,native --jobs 8
nix run .#backend-check -- --compiler native --scope corpus --jobs 8
```

`selfhost` 按成员逐包检查（进程隔离，`VUNA_BACKEND_SELFHOST_JOBS` 默认 1；
单成员 `VUNA_BACKEND_SELFHOST_TIMEOUT` 默认 1200 s，`0` = 不限）。`selfhost-stress` 是整仓
单进程的**成本读数**：超时 / 无 json 记 skip，不阻塞。parity / corpus 的单条命令仍是
`VUNA_BACKEND_TIMEOUT`（默认 240 s，`0` = 不限），超时按失败计。
逐成员冷/热对照用 `bench/native-selfhost.sh`（同一份源码、native 与 OCaml 编译器各跑一遍
`check --lib --app`；每个成员独立空 `VUNA_PKG_STATE`，native 侧同时采集 GC 形状）：

```console
nix build .#vuna-native-compiler-with-native --out-link result-native
nix build .#vuna-ocaml-compiler --out-link result-compiler
sh bench/native-selfhost.sh --runs 3 --selfhost --json bench/baselines/native-selfhost.json
```

已有二进制时可以直接跑 runner，不必经 `nix run`：

```console
VUNA_ALT_NATIVE=<out>/bin/vuna-compiler \
  VUNA_EXEC_PATH=<wasm 插件目录> \
  bash nix/tools/backend-check.sh --compiler native --scope selfhost
```

codegen（后端插件）的读数不必每次重建整条链：`VUNA_KEEP_PLUGIN_IR=1` 让编译器保留
`<out>/.vuna-ir-<target>` 载荷，之后直接跑插件就能复现插件侧的全部耗时与产物：

```console
VUNA_KEEP_PLUGIN_IR=1 vuna pack --no-compile --target native packages/compiler --out OUT
VUNA_OBS=1 vuna-target-native --ir OUT/.vuna-ir-native --out OUT2 --print
vuna-dev obs summarize <VUNA_OBS_DIR>/vuna-*.jsonl
```

`VUNA_OBS=1` 下每条 `vuna.pass.native.*` 是一段：16 步变换之外，可达性收尾
（`native.reach`）、形参区间不动点（`native.params`）、作用域校验（`native.validate`）、
代码发射（`native.emit`）与入口装配（`native.init`）各占一段，所以份额能闭合到墙钟。
校验缺省只跑首末两步；`VUNA_STAGE_CHECK=all` 打开全量（每步之后都跑 scoped 校验）。
CI 的 PR 增量档（`checks.vuna-native-conformance-pr`）设 `all`：在编译器自身的 codegen 上
全量比缺省只多约 2–3 % 墙钟（`vuna.pass.native.validate` 从 ~40 ms 涨到 ~230 ms，
`VUNA_OBS=1` 下插件整段 6.11 s → 6.28 s；插件进程墙钟 8.69 s → 8.90 s），
换来每一步的形状回归都当场报出来。

内存与回收形状用运行时的诊断开关观察（[native-runtime.md](native-runtime.md) §1.1）：
`VUNA_NATIVE_GC_LOG=1` 逐次打印 `live` / `gen`，以及归因用的 `span`（本次扫的栈字节）、
`segs` / `mapped`（段数与段区总字节）、`objs`（live 对象数）、`gcus`（累计回收微秒）；
`VUNA_NATIVE_MEM_LIMIT` 显式设成硬上限（整仓实验必须设，缺省会随 live 自动抬高）。

## 4. 当前读数

口径：16 核 / 27 GiB Linux，**全冷**（每项独立 `VUNA_PKG_STATE`，
`VUNA_OBS=0`、`VUNA_LOG` 未设）；native 列取自 `.#vuna-native-compiler`
（`vuna-compiler check --lib --app <pkg>`），OCaml 列取自同源码的 `.#vuna-ocaml-compiler`
（`vuna-compiler check --lib --app <pkg>`）。两列**同一窗口交替**测量，
单独进程、无并行。绝对值随机器与源码规模变化，**跨机器只比 native / OCaml 比值**。
基线 `bench/baselines/native-selfhost.json`（2026-12-07，`--runs 3`；native /
OCaml 二进制摘要见 `meta.native_sha256` / `meta.ocaml_sha256`）。

`VUNA_PKG_STATE` 不隔离时读数会低一大截：包内的 `.vuna/modules` 留着依赖包的接口，
`check` 于是只精化本包（`toolchain` 会从几十秒落到十几秒），那是另一种口径，不要混。

**读数必须绑定当轮二进制。** `result-native` / `result-compiler` 是共享 out-link，
重标前用 `meta` 里的两个摘要核对当轮构建；换任一侧二进制后必须整轮重测，
只换一侧会把比值算错。

### 4.1 整仓

逐成员形态（`selfhost` scope，`VUNA_BACKEND_SELFHOST_JOBS` 默认 1，冷 store）：

| 运行 | 结果 | 成员合计 | 最慢成员 |
| --- | --- | --- | --- |
| native `check --lib --app <member>`（backend-check，shared store） | 23/23 通过 | **69 s** | `dev` 15608 ms |
| OCaml 同命令（同源码、shared store，顺序） | 通过 | **24 s**（wall 24 s） | `dev` 5366 ms |
| native 逐包独立冷（§4.2 之和） | — | **297 s** | `dev` 37706 ms |
| OCaml 逐包独立冷（§4.2 之和） | — | **96 s** | `dev` 12143 ms |

单进程整仓（`selfhost-stress`）仍是**单堆规模**问题：所有成员的接口与中间态留在同一个堆里，
后段 live 到 10 GB 量级（237 M 个对象，约 48 B/个），每次整堆回收都要重扫这张堆。所以门禁的
`selfhost` scope 用逐成员进程形态（与文本格式同构），单进程那一行只作成本读数保留。

### 4.2 逐包（全冷，同窗口交替）

| 包 | native ms | OCaml ms | native / OCaml | live / mapped | full / minor |
| --- | --- | --- | --- | --- | --- |
| `dev` | 37706 | 12143 | 3.1× | 892 MB / 2.03 GB | 27 / 210 |
| `test` | 30463 | 9924 | 3.1× | 751 MB / 1.96 GB | 26 / 195 |
| `repl` | 27106 | 8616 | 3.1× | 712 MB / 1.87 GB | 23 / 180 |
| `lsp` | 25759 | 8428 | 3.1× | 560 MB / 1.64 GB | 23 / 178 |
| `toolchain` | 22676 | 7511 | 3.0× | 616 MB / 1.60 GB | 22 / 177 |
| `lint` | 19981 | 6422 | 3.1× | 774 MB / 1.82 GB | 19 / 146 |
| `fmt` | 19261 | 6223 | 3.1× | 608 MB / 1.58 GB | 20 / 149 |
| `plugin-web` | 18705 | 6122 | 3.1× | 690 MB / 1.66 GB | 19 / 145 |
| `web-cli` | 17134 | 5382 | 3.2× | 555 MB / 1.47 GB | 17 / 126 |
| `toolkit` | 17016 | 5336 | 3.2× | 578 MB / 1.51 GB | 16 / 124 |
| `cli` | 16510 | 5253 | 3.1× | 653 MB / 1.50 GB | 17 / 134 |
| `compiler` | 14542 | 4552 | 3.2× | 518 MB / 1.12 GB | 14 / 110 |
| `target-native` | 9549 | 2890 | 3.3× | 264 MB / 771 MB | 12 / 96 |
| `target-wasm` | 4487 | 1590 | 2.8× | 136 MB / 430 MB | 12 / 97 |
| `target-ocaml` | 3789 | 1314 | 2.9× | 108 MB / 367 MB | 12 / 91 |
| `ir` | 3179 | 1098 | 2.9× | 68 MB / 351 MB | 10 / 81 |
| `json` | 2047 | 751 | 2.7× | 70 MB / 228 MB | 10 / 74 |
| `compiler-base` | 1778 | 620 | 2.9× | 49 MB / 188 MB | 9 / 65 |
| `web` | 1279 | 470 | 2.7× | 49 MB / 155 MB | 9 / 72 |
| `plugin-kit` | 1101 | 379 | 2.9× | 39 MB / 135 MB | 8 / 61 |
| `http` | 1072 | 382 | 2.8× | 44 MB / 145 MB | 8 / 59 |
| `obs` | 1017 | 359 | 2.8× | 45 MB / 139 MB | 8 / 58 |
| `base` | 880 | 308 | 2.9× | 33 MB / 110 MB | 7 / 53 |

冷档比值集中在 **2.7–3.3×**，热档 **2.0–2.6×**：小包是固定成本（进程启动 + 解析 + 接口摘要）
之比，大包是「同一份精化 + 同一份 codegen 检查」在 native 运行时上跑出来的比值。**指令质量
不是主因**：生成程序基准里 native 的 CPU 中位比是 0.86、几何均值 1.06（[benchmarks.md](benchmarks.md) §1），
差距在运行时——分配吞吐与 GC（§4.3）。

### 4.3 GC 形状（`VUNA_NATIVE_GC_LOG=1`）

诊断行自身的开销只剩「段表遍历 + 一次 write」（`objs` 由清扫阶段顺带计数）；`gcus` 是
`gc_collect` 内的累计时间。全冷、单进程，与 §4.2 同一轮二进制：

| 运行 | 墙钟 | 回收（full / minor） | live | mapped | live 对象 | 累计回收 | 占墙钟 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `check packages/base --lib --app` | 0.88 s | 7 / 53 | 33 MB | 110 MB | 0.81 M | 0.21 s | 24% |
| `check packages/compiler --lib --app` | 14.54 s | 14 / 110 | 518 MB | 1.12 GB | 12.83 M | 3.55 s | 24% |
| `check packages/toolchain --lib --app` | 22.68 s | 22 / 177 | 616 MB | 1.60 GB | 15.10 M | 6.12 s | 27% |

平均对象约 41 B，mapped/live 2.2–3.3×。回收成本由三项组成，都是**同一份字级常数**乘上去的：

1. **标记与扫栈**：`gc_try` 对每个候选机器字付 ~12 次内存访问 + 一次 `seg_find` 二分；
   `gc_scan_words` 又把游标放在 `.bss`（每个字多 4 次访问 + 一次 call/ret）。full 回收要
   遍历 live 的全部 payload 字，所以 `full 次数 × live` 就是这条轴的总量。
2. **清扫与卡片**：`gc_sweep` 逐段逐**块头**前进（成本 ∝ mapped），死块还要按 `shl` 循环
   重算尺寸类再前插；minor 的卡片表逐段扫 `size/512` 字节。死块留在段里不回收 ⇒ mapped 只
   增不减 ⇒ 这两项一起被放大。
3. **span 不是主因**：阈值里的 `span` 项（`max(gcMin, live/8, 栈跨度)`）会把深递归阶段的
   回收推稀，换来的是每次回收更贵。深递归 + 中等 live 的形状（如
   `92_eff_thread_mutex_cond`）仍会出现，属于这条轴的极端端。

## 7. 已知边界与优化边界



- **多线程**：`clone` + futex 与 STW GC 可用；宿主持有态按线程隔离（状态槽 / cleanup 链在 TCB，
  路径等固定缓冲在每线程 scratch），阻塞的宿主 syscall 也发布停车标记；线程体仍是
  `Eff []`，宿主效应族要在 worker 体内显式装 handler（`runFsHost`，见
  [primitives.md](primitives.md) §6.2）。
- **能力面**：FFI / extern、stdin 的 `readLine` / `readBytes`、net 不在支持面；native 目标
  没有 entry 能力检查（gh#132）。
- **优化边界**：带捕获的高阶参数、部分应用 shim、逐点 `alloc` 调用仍按慢路径走（gh#92）；
  死槽清零给 `self` 产物带来约 1.5 MB 的文本体积成本，是已接受的取舍（DEC-deadslot）。
- **oracle**：OCaml 后端退役后没有独立的语义 oracle，跨后端差分要靠 suite + wasm 交叉（gh#145）。

## 8. 相关页

- 门禁清单、scope 表与运行方式：[testing-checks.md](testing-checks.md)「后端自举 conformance」
- 种子策略、rotation、fixed point 与锚点前提：[bootstrap.md](bootstrap.md)
- 后端实现（IR 支持面、ABI、栈帧、优化 pass）：[native.md](native.md)
- 运行时（符号表、资源限制、两代 GC、已知边界）：[native-runtime.md](native-runtime.md)
- 未关闭的缺陷与缺口：[债务清单](https://github.com/vuna-lang/vuna/issues?q=label%3Adebt)

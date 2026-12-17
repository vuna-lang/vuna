# 性能：怎么量、怎么跑、怎么对比

本页是性能测量的操作参考：测量纪律、`vuna-perf` / `bench/*.sh` 的跑法与 flag、读数的位置与
取法、对比方式、CI 里守住的增长率门槛，以及已知的测量陷阱。观测装置本身（`VUNA_OBS` 级别、事件
模型、`vuna-dev obs`）见 [observability.md](observability.md)；文本日志见 [logging.md](logging.md)；
IR 视图见 [debugging.md](debugging.md)；门禁分组见 [verify.md](verify.md)。

本页**不记录读数**：数字随机器与版本变化，读数在 Release 资产里（见[读数与基线](#读数与基线)）。

## 测量纪律

- **绝对读数只在观测与日志都关闭时取**：`VUNA_OBS=0` + `VUNA_LOG=off`。观测与日志只用于归因
  与相对比较（同一次运行内的比例、阶段自用 / 总用时）。
- **冷 / 热必须分开报**。冷 = 空 `VUNA_PKG_STATE`（闭包扫描 + 精化 + 落盘）；热 = 预热过的
  对象库（扫描 + 读精化单元 + 解码 + 载荷内容地址重算）。热跑不是"免费"：固定成本按
  「模块数 × 载荷大小」增长，两个纯跨度 `vuna.cache.decode` / `vuna.cache.digest` 能直接读到它。
- **会话 memo 的预算是读数的一部分**：`VUNA_MEMO_MIB`（缺省 64）同时影响墙钟与峰值 RSS；
  对比两组读数时固定同一个预算（或都用 `VUNA_MEMO_OFF=1` 关掉），不要把预算变化当成代码变化。
- **量 vuna 自身的耗时用固定二进制**：先 `nix build .#src-vunac --out-link result-compiler`
  （或 `nix build .#vuna --out-link result`），不要用 `nix run` 的读数——flake 求值 + exec 有
  固定开销，且二进制首次进 page cache 会更慢。`result*` 是共享 out-link，可能指向旧产物，
  需要确定的路径时用 `nix build --print-out-paths --no-link`。
- **跨机器只比 ratio**（`vuna-perf` 的 `vs_c`、产物尺寸）；同机才比绝对毫秒。
  回归判断先看 CPU 行（user+sys），宿主繁忙时墙钟整体抬升。
- **增量路径必须改一行再测**：无改动的第二次 `check` 只走缓存，读数与规模无关，门槛永远绿。
- 墙钟会被并发构建、降频、page cache 污染；CI 门槛用 CPU 时间或增长率（相邻档比值），
  不用绝对墙钟。
- 每个档位用**独立空 `VUNA_PKG_STATE`**（`VUNA_PKG_STATE=$(mktemp -d)`），否则上一档的缓存会
  混进读数。
- `fmt --check` 省略 PATH 时跳过 `tests/fixtures/` 与 `tests/cases/`（夹具是故意的反例），
  只扫 workspace 各包源码目录；整仓口径由 `checks.vuna-hygiene` 兜底。

## 读数与基线

读数**不进仓库**。仓库只放「这次改动让数字变了，评审必须在 diff 里看见」的声明——allowlist、
ratchet（`checks/data/doc-coverage.baseline`、`diag-coverage.sh` 里的下限常量）、逐字节摘要
（`vuna-metrics.sha`）、预算（`context.budget`）。这些基线不手改，重录用各脚本的 `--record`：
`sh checks/doc-coverage.sh --record`、`sh checks/context-budget.sh --record`、
`sh checks/native-surface.sh --record`；按当前实测原子写回，评审看 diff。
跨版本对比用的读数属于「某次运行在某台机器上量出来的数字」，放在发布资产里：

| 读数             | 资产名                                                        | 产出者                                          | 可比口径                          |
| ---------------- | ------------------------------------------------------------- | ----------------------------------------------- | --------------------------------- |
| 生成程序运行时   | `readings-<version>-vuna-perf-programs-programs.json`         | `bench/run.sh --json`（bump 门禁）              | ratio 跨机器；绝对 ms / KB 只同机 |
| 产物尺寸         | `readings-<version>-vuna-artifacts-artifacts.json`            | `bench/artifact.sh --json`（bump 门禁）         | 尺寸跨机器；时间只同机            |
| 定义代价差分基线 | `readings-<version>-vuna-cost-regression-cost-baseline.jsonl` | `vuna cost analyze --format jsonl`（bump 门禁） | 同一分析器的差分                  |
| 代价差分判定明细 | `readings-<version>-vuna-cost-regression-cost-check.json`     | `vuna cost check --format json`                 | 同上                              |

Release 是**不可变**的：读数在 `gh release create` 之前备齐，之后不追加、不覆盖。

**参照点 = 最近一个带该读数的发布**（不是某个固定版本）：`perf` 与 `cost` 都在 bump 门禁跑，
参照是最近一次带读数的发布（日更发布下就是上一版）。
解析与抓取走一个入口：

```console
scripts/release/readings.sh latest --name programs.json        # 打印 tag
scripts/release/readings.sh fetch  --into /tmp/readings        # 逐个名字找最近的发布并校验摘要
scripts/release/readings.sh fetch  --tag v0.1.0-alpha.3 --into /tmp/old   # 指定版本做趋势对比
```

`bench/*.sh --check` 的基线按这个顺序找：

1. `$VUNA_READINGS_DIR/<file>`（CI 把上一版读数抓到这个目录；也可手工指定）；
2. `$VUNA_READINGS_LOCAL_DIR`（默认 `~/.vuna/readings/local`，`bench/record.sh` 的产出；
   同机绝对值可比，适合「和上次自己的读数比」）。

**没有基线时降级为只报告**：打印 `baseline: none` 与 `PERF-CHECK-NO-BASELINE`，退出码 0，
不会静默当通过。发布 job 另有一条断言——bump 门禁必须产出全部读数，缺任何一个都让发布失败，
所以「静默跳过」只可能发生在本地。

**接受回归**：在 bump 分支上重跑门禁，`workflow_dispatch` 的 `accept` 输入（逗号分隔 glob）把指定项
降级为 `accepted`；接受记录写进当版读数 `readings-<version>-accepted.json`，**仓库不留任何
「已接受」文件**。本地用同名环境变量：

```console
VUNA_ACCEPT='eff_foo:native,cost:Base.Map.lookup' bash bench/run.sh --target all --check
```

模式匹配 `<name>` / `<name>:<target>`（`vuna-perf`、`vuna-artifacts`）或 `module.def` /
`pkg:module.def`（cost 差分）。

## 生成程序运行时：`vuna-perf`

`nix develop .#check -c bash bench/run.sh`（逻辑在 `bench/run.sh`）测**生成程序**的运行时。每个 benchmark 是一组
同算法实现：`bench/programs/t<N>/<name>/<name>.vuna` 与同目录手写 `<name>.c`（C 对照）；
`t<N>` 是机制分层，清单与新增规则见
[`bench/programs/TIERS.md`](../../../bench/programs/TIERS.md)。先校验各侧输出与 golden 一致，
再 warmup + 多次采样。

- 三列 × 三指标：`c_ref`（手写 C）/ `native` / `wasm`，各测墙钟、CPU（user+sys）、峰值 RSS，
  三者在同一次运行里由 `bench/lib/timestat` 采出；被测后端对有 C 对照的用例给
  `vs_c` 比值（`wall` / `cpu` / `rss`）。
- 常用 flag：`--target native|wasm|all|both`、`--runs N`、`--warmup N`、`--only <name>`
  （可重复）、`--cost t<N>`、`--check`（对基线）、`--ratio-only`（墙钟与绝对毫秒只报告；
  `vs_c` 的 RSS ratio 与产物字节用普通阈值，CPU ratio 只判灾难级 2×；当前与 C 的 CPU
  都 <2ms、或 wasm 的 net <2× 地板时只报告）、`--json FILE`、`--c-ref off`、`--wasm-opt`。
- JSON 口径字段：`meta.loadavg` / `meta.nproc` / `meta.node` / `meta.wasm_host_runner` /
  `meta.node_startup_ms` / `meta.node_rss_kb` / `meta.stack_policy`；每个用例的
  `default_stack_ok`（8 MiB soft limit 下能否正常退出，探针不参与计时）、`run_ok` +
  `skip_reason`（sidecar 里 `targets=native` 的显式排除）、`gc` 对象
  （`alloc_bytes` / `collections_minor` / `gc_time_us` / `live_bytes` / `top_heap_bytes` /
  `mapped_bytes` / `memory_bytes`，不可得写 `null`）、`gc.startup.alloc_bytes` 与
  `gc.steady`（入口之后的 `alloc_bytes` / `alloc_bytes_per_op` / `collections_*` /
  `gc_time_us`；零 GC 子集的口径）、wasm 的 `net_*`（减掉 node 启动 / RSS
  地板后的净值）、`VN_PERF_STATS=1` 下的 `startup`（`read_ms` / `compile_ms` /
  `instantiate_ms` / `start_ms`）。
- 零 GC 进度：`sh bench/zero-gc.sh <report.json> [--json-out FILE]` 读 `run.sh --json` 的
  `gc.steady`，按启动后分配排序并标 `zero-gc` / `allocates` / `n/a`（wasm 不插桩）。
  native 的零 GC 子集要求入口之后不建堆（无 `gc n=` / `gcstart` 行）。
- 分配点归因：`run.sh --alloc-top` 对 native 额外做一次 `--obs-sample` 构建（不影响计时样本），
  运行后把 stderr 的 `alloc <def>=<count>` 汇总成 `alloc_top`（`[{"def","count"}]`，最多 20 条）。
  计数归属到「分配发生时所在的用户定义」；运行时 helper（字符串拼接等）的分配也归到调用它的
  定义。归因构建会在每个分配入口多一次指针检查，普通构建不受影响。
- 基线：上一版发布的 `programs.json`（全部生成程序 × native/wasm × 三指标，见
  [读数与基线](#读数与基线)）；`--check` 只比本次实际跑的 target / benchmark。
  录制本机读数：`bash bench/record.sh --only programs`（写 `~/.vuna/readings/local/`）。
- 回归判断：`--target native --check` 对 ratio、`rss_ratio`、artifact 尺寸与
  `default_stack_ok` 的变化做提示；跨机器、跨负载不可比，只作提示。

## 编译器 / 工具链墙钟与峰值 RSS：`bench/compiler.sh` 与 `bench/native.sh`

```console
bash bench/compiler.sh [--runs N] [--check] [--save-baseline] [--alloc] [--dev PATH]
bash bench/native.sh --full --growth
```

- `bench/compiler.sh` 测命令墙钟与**本进程树峰值 RSS**：`build-*` 走 `vuna pack --no-compile`，
  `map-*` 走 `vuna-dev map`（默认 PATH 里的 `vuna-dev`，或 `--dev ./result-dev/bin/vuna-dev`）。
  benchmark 名：`check-all` / `check-file` / `check-compiler` / `check-warm` / `build-all` /
  `build-compiler` / `build-warm` / `map-cold` / `map-hot` / `fmt-check`。
- 两列读数由 `bench/lib/timestat` 一次采出（`fork` + `wait4` 的 `CLOCK_MONOTONIC` 与
  `rusage`），所以 `rss_mb` 是**进程树**内单个进程的最大峰值——`check .` 并行跑成员包时不会
  把多个成员的 RSS 相加。没有 `cc` 时退回 `date` 计时，RSS 列打印 `-`。
- 基线是本机录制（`bash bench/record.sh --only compiler` → `~/.vuna/readings/local/compiler.json`；
  机器相关，只做同机回归对比）：`meta` 记 arch / nproc / 编译器版本 / `runs`，`results` 是各
  benchmark 的中位毫秒，`rss_kb` 是同一轮的中位峰值 RSS。
  `--check` 对两者都用 `--threshold`%（默认 20）打 WARN、`--fail-threshold`%（默认 50）exit 1；
  arch / nproc / 编译器版本不一致时只报告 delta，不计 WARN；基线没有 `rss_kb` 时跳过 RSS 对比。
- `bench/native.sh --full --growth` 用 native 编译器跑同一批命令与增长率探针，基线是本机录制
  （`bench/record.sh --only native`，只做同机对比）。
- 口径约束：编译器必须与被测源码同一棵树构建。Nix 派生天然满足；手工跑时先
  `nix build .#src-vunac`，不要拿旧二进制跑新源码。

## 产物规模：`bench/artifact.sh`

```console
nix develop .#check -c bash bench/artifact.sh --check          # 与上一版发布的读数比
bash bench/record.sh --only artifacts                          # 录一份本机读数
```

用固定输入测各后端产物，基线是上一版发布的 `artifacts.json`（或本机录制）。用例按规模分档：`hello`（最小
hello world）、`defs-{10,100,1000}`（单文件顶层定义数）、`mods-{10,100}`（包内模块数）、
`self`（`packages/compiler/vunac`；wasm 后端不支持编译器目标，基线里记 `skip_reason`）。

口径：

- 中间文本：`.s`（native）/ `main.wat`（wasm）的**文件树**、文件数、字节、行数；
  最终二进制：`prog`（native）与 `main.wasm` 的字节。
- 构建：`codegen` = `vuna compile`，`toolchain` = `cc` / `wasm-tools parse`，
  `postprocess` = `wasm-opt`（非 wasm 为 0），`toolchain_warm` = `build.sh` 的实际顺序；
  三段依次是 `codegen_ms` / `toolchain_cpu_ms` / `postprocess_cpu_ms`（user+sys，墙钟另记）。
  `meta` 记 `wasm_opt` / `wasm_tools` 版本。
- 生成物不含绝对路径 / 时间戳、工具链由 flake 固定，所以**尺寸与二进制大小跨机器可比**
  （5% WARN / 20% FAIL，FAIL 退 1）；**时间只同机可比**（20% / 50%，软判定：只报告，基线
  <100ms 的行不判定）。

## 效应行改动的性能预算

行表示、handler 派发、`EffLabel` 标签与 `Mut*` 表示会改变生成代码的运行时形状——类型层的
行条目 / `EffLabel` / `MutOp` 是擦除的，但把一次操作改成一次 `perform`、或改变
派发路径，直接进产物。改这些路径的 PR 在合并前跑同一组固定选择，并把 CPU 口径写进描述：

```console
nix develop .#check -c bash bench/run.sh --target both --runs 5 --warmup 2 --check \
  --only eff_linear --only eff_host --only eff_nested \
  --only micro_mut_ref --only mut_array --only mut_buffer --only mut_dyn \
  --only mut_vec --only mut_barrier
bash bench/compiler.sh --check          # 动 Core / elab / 派发时
```

- `--check` 的默认阈值（20% WARN / 50% FAIL）是底线；**表示层**改动（把一次数据操作改成
  一次 handler 派发，或反过来）按 CPU 中位数逐项复核，超过 10% 的回归先给出原因和替代方案，
  不能靠放宽阈值过。
- `mut_*` / `micro_mut_ref` 是直接原语的预算：容器操作保持隐藏原语 + 擦除标记，不按操作
  付 handler 派发。
- 行条目、`EffLabel` / `MutOp` 的类型形状属于擦除层：不改变生成代码的控制流，
  不要求重标；`--check` 有波动时按[测量纪律](#测量纪律)用同一二进制复跑，先排除负载。
- 读数只以 Release 资产与 `bench/record.sh` 的本机录制为准，本页不记录数字。

## CI 里守住的增长率

绝对读数不进 CI；CI 用**相邻档比值**（合成探针）挡复杂度回退。这些 check 的登记、分组与
跑法见 [verify.md](verify.md)。

| check                        | 守什么                                                                                                                                                          |
| ---------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `vunac-growth`               | 单文件全量 `check`：500/1000/2000/4000/8000 同形定义，墙钟相邻档 ≤2.5×；同一批运行的堆映射 `mapped` 相邻档 ≤3.0×；模块规模 100/200/400 的 `mapped` 相邻档 ≤3.0× |
| `vunac-growth-incremental`   | 包路径增量收尾：改一行后的第二次 `check`，1000/2000/4000/8000 每翻倍 ≤2.6–3.3×                                                                                  |
| `vuna-frontend-growth`       | `fmt --check` 的 CPU 相邻档 ≤2.5×；trace 的 `vuna.parse.*` 在 8000→32000 的 4x 窗口 ≤8×                                                                         |
| `vuna-lint-growth`           | `dollar-application` 的右尾应用链 1000/2000/4000/8000 条定义，相邻档 ≤3.0×；探针同时校验 finding 数                                                             |
| `vunac-growth-ctor`          | 构造子密集 + 反向依赖链的 `check` 增长率；补单形探针看不见的构造子表查找与组间定序                                                                              |
| `vuna-resolve-chain-growth`  | 单文件中缀链的 `vuna.resolve.warn` 分配字数，相邻档 ≤2.5×                                                                                                       |
| `vuna-native-codegen-growth` | native 代码生成两类探针各 100/400/800 档，相邻档墙钟 ≤6×+5 s                                                                                                    |

编译器类 check 都是 `subject = "stage1"`：`VUNAC` 绑到当前源码由锚点编译出的编译器，
度量的是本次改动；CI 只为这些 job 预热 `.#src-vunac`。`vuna-lint-growth`
直接用当前源码构建的 `$VUNA_LINT`；产物基线（`vuna-native-alloc-size` / `vuna-metrics`）也走 stage1，避免出现「拿已发布锚点测当前
代码生成」的假门禁。

bump 门禁除这些增长率 check 外还跑两条基线对比，口径见
[release.md](../process/release.md) §7.1：

| check                  | 判什么                                                                 | 硬门                                                            |
| ---------------------- | ---------------------------------------------------------------------- | --------------------------------------------------------------- |
| `vuna-artifacts`       | 中间文本 / 二进制大小 / 文件数 / 行数（对比上一版发布，跨机器可比）    | 20% FAIL；构建耗时只报告                                        |
| `vuna-perf-programs`   | `vs_c` 的 RSS ratio 与产物字节（对比上一版发布）；CPU ratio 只判灾难级 | RSS / 产物 50% FAIL；CPU 2× FAIL（<2ms 小项只报告）；墙钟只报告 |
| `vuna-cost-regression` | 共同定义上的界变差（对比上一版发布）；定义集合漂移只报告               | 任一未接受的变差（含 `concrete → ⊤` / fuel 耗尽）即失败         |

两者的参照都是**上一版发布**的读数（`readings-<version>-…`，随上一个 Release 留档）；
`meta.compiler` 不同时绝对值不判，只比 ratio 与产物尺寸。回归要接受就在发布时用 `accept`
输入显式记录，不靠改阈值或改仓库文件。

容器复杂度契约见 [stdlib.md](../language/stdlib-data.md)「成员」；效应机器语义见
[ir.md](../compiler/ir.md) 与 [effects.md](../language/effects.md)。

`vunac-growth` 的堆读数不需要额外工具：编译器自己就是 native 产物，`VUNA_NATIVE_GC_LOG=1`
会往 stderr 打 `<epoch-us> gc n=… live=… alloc=… gen=… mapped=… segs=…`（时间戳与
`VUNA_LOG` 阶段行同一时钟；字段语义见 [native-runtime.md](../backends/native-runtime.md)
「资源限制」）。口径有三条：

- `mapped` 是**已映射堆字节**的高水位。段只增不减，所以它是进程峰值堆足迹的上界
  （RSS = 已触碰栈页 + 已触碰堆页 ≤ 栈容量 + `mapped`），也是「这一档新开的段能不能被下一档
  复用」的直接读数；跨机器同样可比，所以用它做增长门禁而不是 RSS。
- `live` 只取 `gen=full`（整堆回收）的读数。年轻代回收会把老代里不可达的块也算进 `live`，
  拿它当可达量会把碎片比例算小。
- `mapped / live(full)` 是**碎片读数**：堆里空闲但不可复用的比例。它不是门禁，随
  `mods=` 行一起打印，堆回收改动按这个读数验收。

## 探针与归因

- **阶段跨度**：`VUNA_OBS=1`（或 `2`）产 Chrome Trace JSONL，用
  `vuna-dev obs summarize` 得自用 / 总用时表；`vuna-dev obs run --level N --sample cpu
--interval US --out FILE -- <cmd>` 一步到位，`vuna-dev obs convert --to folded|cpuprofile`
  接外部工具。事件名与语义见 [observability.md](observability.md)。
- **阶段边界的时间戳行**：`log! "debug" label`（`VUNA_LOG=debug`），相邻两行相减即阶段耗时；
  适合快速定位与跨进程对齐（trace 与日志是两条独立通道）。
- **按阶段分桶的堆读数**：`sh bench/compiler-phases.sh -- <vuna args...>` 同时打开
  `VUNA_LOG=info` 与 `VUNA_NATIVE_GC_LOG`，按阶段行把 `gc n=` 行归桶，打印每个阶段结束时的
  `live(full)` / `mapped` 与阶段内的分配量 / 累计 GC 时间。`gc` / `gcstart` / `gcend` 行都带
  epoch 微秒前缀；`gcend` 在 `selfExit` 退出路径也会写出，不再需要外部读行器补时间戳。
- **IR / 槽位分布**：`vuna-dev ir dump --after repr|repr-cps <带入口的包>` 给 binder 槽与值位置
  的 kind 分布（GC 根集模型与移动 / 压缩评估的输入）。分析在 `Vuna.Ir.Repr`：`missing`
  应恒为 0（CPS 合成 binder 都带类型）；剩余 `opaque` / `var` 是擦除多态与依赖符号。
  其它 pass 视图见 [debugging.md](debugging.md)。
- **LSP**：`bench/lsp-probe.py` 是可重复探针（hover 非洞行 / 洞上 / 重复、codeAction、
  documentSymbol、pull 诊断）。
- **手动 perf / gdb**：`scripts/dev/obs.sh` 给配方；`perf` / `gdb` 不在默认 devShell，
  `perf record` 需要 `perf_event_open` 权限（Nix 沙箱常拒），只做手动验证。

## 读数与账本的位置

`compiler.json` / `native.json` / `bootstrap.json` 只在本机录制（`bench/record.sh`，`meta` 记
arch / nproc / 编译器版本），只同机可比。`checks/ledger/costs.baseline` 与
`.local/test-suite/costs.tsv`、`jitter` / `--timings` 属于测试调度，不进性能判断：baseline 是
`owner/family/` 默认值 + 重 case 例外，本地表按精确 id 覆盖。CI 的每个 check 打
`=== check-timing name=<name> ms=<n>`、suite 打 `=== suite-timing`，都进 step summary；临时抖动
探测用 `vuna-test --repeat N --seed S`，不把逐次读数做成门禁。

## 已知测量陷阱

- `pack --no-compile` 的墙钟**极不稳定**：按直接依赖分层并行，且 `TMPDIR` 里的临时候选产物
  会让同一 `--out` 的第二次调用假快。只报 user+sys，或同时报 loadavg。
- wasm 基线只与同 `meta.node` + `meta.wasm_host_runner` 版本可比；换 Node 要重标。
- `wasm-opt -O3` 的内联会**掩盖**后端代码生成的收益（binaryen 把闭包调用链与装箱内联掉）。
  量后端自身的表示 / 调用形状要用 `--wasm-opt 0`（或 `-O3` 并关内联）作对照。
- wasm 的绝对毫秒含 node 启动地板（`meta.node_startup_ms`），RSS 要先减 `meta.node_rss_kb`；
  V8 默认 wasm 栈约 1 MB，非尾深递归在默认栈上 trap（sidecar 用 `targets=native` 显式
  登记，JSON 记 `run_ok=false`），这是浏览器路径的执行边界，不是测量设施限制。
- 各后端的峰值 RSS 语义不同：native 是已触碰栈页 + live 堆（自带栈未触碰的虚拟页不提交），
  C 侧是 malloc 高水位；只作量级参考，判定以 ratio 为主。
- 宿主 `cc` 的 `-O3` / `-inline` 参数只影响工具链自身；产物大小与耗时以 `cc` 实际行为为准。
- Nix 打包时插件二进制被 `strip`（去 `.symtab` / `.debug_*`，体积小约 25%）；运行时报错与
  回栈标签来自 `dt_def_locs` 与 `-g` 编进 `.data` 的 frametable，不依赖 ELF 符号表。
- 同一桶 / 同一 `--out` 的并发测量会互相干扰：构建桶有 `.lock`，测量本身没有。

## 相关阅读

- 观测装置、事件模型与 `vuna-dev obs`：[observability.md](observability.md)
- 文本日志的阶段边界行：[logging.md](logging.md)
- IR 视图、宏调用表与运行时报告：[debugging.md](debugging.md)
- CI 门禁分组与增长率 check 的登记：[verify.md](verify.md)
- 基准夹具的机制分层与新增规则：[`bench/README.md`](../../../bench/README.md)、
  [`bench/programs/TIERS.md`](../../../bench/programs/TIERS.md)

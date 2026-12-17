# bench：生成程序与工具链基准

本目录是生成程序、工具链与产物的测量设施。各脚本分工：

| 设施                       | 测什么                                                                                                                                     | 入口                                             |
| -------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------ |
| `bench/bootstrap.sh`       | 构建链（锚点 → stage1 → product / self）墙钟、`.s` 文本尺寸、codegen 计数                                                                  | `nix develop .#check -c bash bench/bootstrap.sh` |
| `bench/run.sh`             | **生成程序运行时**（native / wasm vs 手写 C）；另记每个后端的产物文件数 / 二进制大小 / 构建耗时                                            | `nix develop .#check -c bash bench/run.sh`       |
| `bench/artifact.sh`        | **产物基线**：`.s` / `.wat` 的文件树、字节、行数，最终二进制大小，分段构建时间；按 `minimal` / `hello` / `defs-N` / `mods-N` / `self` 分档 | `nix develop .#check -c bash bench/artifact.sh`  |
| `bench/compiler.sh`        | **工具链命令**墙钟（单文件 / 整包 check、build、map、fmt，冷/热）                                                                          | `bash bench/compiler.sh`                         |
| `bench/compiler-phases.sh` | 把 `VUNA_NATIVE_GC_LOG` 的 `live` / `mapped` 按 `VUNA_LOG=info` 的阶段边界分桶                                                             | `sh bench/compiler-phases.sh -- <vuna args...>`  |
| `bench/native.sh`          | 编译器编到 **native** 后的端到端（`check packages/shared/base` / `--full` 加 compiler / `--growth`）                                       | `bash bench/native.sh`（需 `result-native`）     |

## 口径

- 每个 benchmark 是一组**同算法**实现：`programs/t<N>/<name>/<name>.vuna`（vuna 源码）、
  同目录 `<name>.c`（手写 C 对照）与 `<name>.out`（golden）；`t<N>` 是机制分层，见
  [`programs/TIERS.md`](programs/TIERS.md)。没有 C 对照的用例只记绝对值。
- **三个对照列 × 三个指标**：`c_ref` / `native` / `wasm` 各自测墙钟、CPU（user+sys）、
  峰值 RSS；被测后端对有 C 对照的用例给 `vs_c` 比值，三个指标各一组。
- **GC 指标（native / wasm）**：JSON 的 `gc` 对象统一为 `alloc_bytes` /
  `alloc_bytes_per_op` / `collections_minor` / `collections_full` / `gc_time_us` /
  `gc_time_us_per_op` / `live_bytes` / `top_heap_bytes` / `mapped_bytes` / `memory_bytes`；
  不可得的字段写 `null`，不省略。native 汇总全部 `VUNA_NATIVE_GC_LOG` 行（`gcus` 末值为
  累计 GC 时间，`alloc` 之和是到末次 GC 的下界），wasm 只记 `memory_bytes`。
  另有 `gc.startup.alloc_bytes`（入口之前的初始化分配）与 `gc.steady`（入口之后到退出：
  `alloc_bytes` / `alloc_bytes_per_op` / `collections_minor` / `collections_full` /
  `gc_time_us`）。steady 是零 GC 进度的口径：native 取 `gcend total/n/gcus` 与 `gcstart`
  之差（精确累计，不是下界），wasm 为 `null`。`sh bench/zero-gc.sh <report.json>` 把结果按
  steady 分配排序成进度表；这些读数**只记录、不参与 `--check` 门禁**。
- C 对照用 `-O2` 编译，N 从 argv 读（sidecar 的 `n=`，可含多个参数），避免 GCC 把常量
  循环折成闭式；vuna 侧用字面量 N。`vuna Int` 是 **64 位**补码，输出依赖回绕的用例在 C
  侧配 `cc_flags=-fwrapv`（同为 2^64 回绕）。
- `--target native|wasm|both|all` 选择被测后端（默认 `native`）；`--no-c-ref` 关闭 C 对照。
- `--alloc-top` 对 native 额外做一次 `--obs-sample` 归因构建：运行后汇总
  `alloc <def>=<count>` 到 JSON 的 `alloc_top`（不影响计时样本），终端打印 top-5。
  （`--c-ref on` 则要求每个用例都有 `<name>.c`）。
- 超时用于**首次 golden 校验**：`timeout_x × t_ref + 200ms`，夹在 `--timeout-min-ms`
  （1000）与 `--timeout-max-ms`（30000）之间；`t_ref` 取手写 C 的实测耗时，没有 C 对照时
  取第一个可用被测后端的实测耗时。`timeout_x` 缺省按 tier（t5/t6/t10 为 5，其余 3），
  sidecar 的 `timeout_x=` / `timeout_ms=` 覆盖。超时记 `skip_reason=timeout`，是硬失败而不是慢。
  同一二进制、同一 N 通过校验之后，计时与采样跑裸程序（C 对照直接以 `n=` 作 argv，
  不经 shim；wrapper 的 fork 会污染小项与 RSS）。
- `--tier t1` 只跑某一层（可重复）；`--list` 的输出带 tier 列。
- tier 从 t0 到 t12；深栈 / 线程 / Fs / FFI 用例用 `targets=` 显式声明非 wasm 目标，
  不要让 wasm 在 golden 校验阶段静默 `run_ok=false`（清单见 [`programs/TIERS.md`](programs/TIERS.md)）。
- 三个指标由 `bench/lib/timestat.c` 在**同一次运行**里采：墙钟 `CLOCK_MONOTONIC`、
  CPU `wait4` 的 `ru_utime+ru_stime`（微秒级）、峰值 RSS `ru_maxrss`。GNU time 的 `%U/%S`
  只有 10ms 量化、bash 内建 time 是 1ms，5ms 量级的项不够用，所以自带一个 80 行的小工具；
  `nix develop .#check -c bash bench/run.sh` 的 PATH 里已有 cc。
- wasm 产物由仓库自带的宿主执行（`wasm-host/run.mjs`，Node/V8，与浏览器同一套
  `WebAssembly` API 与 host 层）。`meta` 记录 `node` / `node_startup_ms` /
  `node_startup_cpu_ms` / `node_rss_kb`（空 node 进程的固定地板）以及
  `wasm_host_runner` / `wasm_opt`。
- wasm 的 `.wasm` 有两段外部工具：`wasm-tools parse` 汇编，然后 `wasm-opt -O3` 优化。
  `--target wasm` 的构建时间分三段记录（`toolchain` / `postprocess` / `toolchain_warm`）。
  产物大小与运行时间都按优化后的 `.wasm` 口径；`main.wat` 仍是 canonical 文本。
- V8 的 wasm 栈约 1 MB 且无开关：非尾深递归的程序会以 `Maximum call stack size exceeded`
  收口，JSON 记 `"run_ok": false`（浏览器路径的真实边界，不是测量设施的限制）。
  wasm 的三个指标先减固定地板（`net_median_ms` / `net_cpu_ms` / `net_rss_kb`），
  `ratio` 一律用 net；另外仍记 wasm 线性内存 `memory_bytes`（GC 堆的真实口径）。
  wasm 的 `rss_kb` 是 node 进程量级（~55 MB 起），减地板后才是可比部分。
- `programs/<name>.out` 是 golden：**每个被测产物与手写 C 都必须输出它**，脚本会在计时前
  各校验一次，输出不一致直接失败（不会拿错误程序刷基线）。
- `programs/<name>.bench` 的 `ops=N` 声明该程序一次运行的**代表性操作数**（算术步、字节、
  分配、`perform` 等，单位写在程序头注释里）。声明后表格与 JSON 都给出
  `ns_per_op = median_ms * 1e6 / N` 与 `cpu_ns_per_op`，同一项在不同后端、不同规模之间
  就有了可比的单位；没有声明则显示 `-`。

读数与解读见 [performance.md](../docs/reference/tooling/performance.md)。

- 每项先 `--warmup` 次预热，再跑 `--runs` 个样本：墙钟与 CPU 取**中位数**，峰值 RSS 取
  **最大值**；每个样本都同时产三个指标，GC 诊断行来自同一样本。
- native 只有**直接饱和尾调用**复用栈帧（[native.md](../docs/reference/backends/native.md) §3），
  非尾深递归吃入口自带栈：`_start` 默认 mmap 512 MiB 虚拟栈（`VUNA_NATIVE_STACK_MIB`），
  与 `ulimit -s` 无关，JSON `meta.stack_policy` 记为 `self-managed`；栈页计入峰值 RSS
  （未触碰的虚拟部分不提交、不计 RSS）。
- native 每个 benchmark 另记 `default_stack_ok`：固定 8 MiB soft limit 跑一次、记录能否正常
  退出（探针不参与计时）。自带栈生效时这项应恒为 true；false 说明栈初始化回落到了进程栈。
- 跨机器只比较 ratio（`wall` / `cpu` / `rss` 各一组）；绝对 ms/KB 不可比。`--check` 默认读
  对应基线，三个指标都参与判定：超过 `--threshold`（默认 20%）打 `PERF-CHECK-WARN`
  （软告警、退出 0），超过 `--fail-threshold`（默认 50%）直接失败；同机器另比 `wall` / `cpu` /
  `rss` 的绝对值，并提示 `default_stack_ok` 的变化。wasm 的净耗时不到地板两倍时（启动成本
  主导）绝对值行只作参考。宿主负载只污染墙钟，CPU 与 RSS 的口径不受影响，机器繁忙时以
  `cpu` 行为准。
- 采样顺序按轮交替（偶数轮先跑参照、奇数轮先跑被测）：参照与被测在同一次测量里交错，
  避免宿主负载的单调漂移系统性偏向先跑的一方。
- **包状态默认隔离**：每次运行把 `VUNA_PKG_STATE` 指到 `$WORK/store` 的独立空库。热的
  包状态（包内 `.vuna`，或调用方给的 `VUNA_PKG_STATE`）可能留着旧编译器生成的模块接口，
  跨编译器改动后会被复用，读数不可比；要快速迭代用 `--shared-store`。`meta.store_mode`
  记录本次口径。
- 编译器侧基准（`check compiler` / `check .` / `compile .`）与 runtime 基准共用同一脚本与
  JSON 结构；构建链墙钟由 `bench/bootstrap.sh` 记录，`bench/run.sh` 的 runtime 段不重复测量
  编译（含 GC 读数）。

## 运行

```console
# 仓库根；nix runner 会带上 vuna / cc / jq / GNU time
nix develop .#check -c bash bench/run.sh
nix develop .#check -c bash bench/run.sh --list                          # 自动发现的基准 + sidecar（repeat/targets/c）
nix develop .#check -c bash bench/run.sh --runs 5 --only string_ops
nix develop .#check -c bash bench/run.sh --target native                 # 只测 native 后端
nix develop .#check -c bash bench/run.sh --target wasm                   # 只测 wasm（JS 宿主 / Node）
nix develop .#check -c bash bench/run.sh --target all --check            # 与上一版发布的读数比
nix develop .#check -c bash bench/run.sh --only eff_tick --only eff_deep --only eff_bracket --check  # 效应子集
nix develop .#check -c bash bench/run.sh --only micro_apply --only micro_concat --target both --runs 5  # 原语级（ns/op）
nix develop .#check -c bash bench/run.sh --check --strict                # WARN 也 exit 1
nix develop .#check -c bash bench/run.sh --shared-store --only arith     # 复用热 store（快；跨编译器改动时读数可能失真）
bash bench/record.sh --only programs                                   # 录一份本机读数（不进仓库）
nix develop .#check -c bash bench/run.sh --target all --runs 5 --warmup 2 --check --ratio-only
                                                       # 发布门禁口径：CPU ratio 只判 2×，RSS / 产物尺寸正常阈值
```

本地已有固定二进制时可直接复用（先 `nix build .#vuna --out-link result`；`result` 是共享
out-link，可能指向旧二进制或别的产物，基准读数要求同一二进制、同一口径）：

```console
VUNA=$PWD/result/bin/vuna ./bench/run.sh --runs 3
```

## 读数与基线

- 读数**不进仓库**：每次发布把当版读数挂成 Release 资产
  （`readings-<version>-<check>-<file>`，如 `readings-0.1.0-alpha.5-vuna-perf-programs-programs.json`），
  回归对比的参照是「最近一个带该读数的发布」。取法与解析顺序见
  [performance.md](../docs/reference/tooling/performance.md#读数与基线)。
- `--check` 的基线按顺序找：`$VUNA_READINGS_DIR`（CI 抓的上一版读数）→
  `~/.vuna/readings/local/`（本机录制）。一个都没有时打印 `PERF-CHECK-NO-BASELINE`
  并只报告，不会静默当通过。
- 录本机读数：`bash bench/record.sh [--only programs|bootstrap|compiler|artifacts|native]`
  （先 `nix build .#vuna --out-link result`；native 项另需 `result-native`）。
  `programs` 用 `--target all --runs 5 --warmup 2`；`--quick` 只做冒烟。录制一律用仓库
  构建的二进制（`bench/record.sh` 把 `result/bin/vuna` 传成 `--compiler`）：直接
  `bash bench/artifact.sh` 会用 PATH 上的 `vuna`，可能命中 profile 里的旧编译器。
- `--check` 只比本次实际跑的 target / benchmark（`--only eff_*` 就是效应子集）。wasm 一律比
  `net_*`（减 `meta.node_startup_{ms,cpu_ms}` 与 `meta.node_rss_kb`）。
- 基线是**软门槛**：默认 WARN；`--strict` 把 WARN 变 exit 1，`--fail-threshold`（默认 50%）
  直接失败。不为跨机器/环境差异改阈值；确认是生成质量的真实变化后，下一次发布的读数就是
  新参照，不需要单独的重标提交。宿主繁忙时墙钟会整体抬升，先看 `cpu` 行确认是否是真实回退。
- `--ratio-only` 是发布门禁的口径：墙钟在共享 runner 上只记录；`vs_c` 的 RSS ratio 与产物
  字节用普通阈值（20% WARN / 50% FAIL），CPU ratio 只判灾难级回退（`--ratio-cpu-fail-threshold`，
  默认 200%）——CPU 时间随频率与宿主负载整体漂移；当前与 C 的 CPU 都 <2ms、或 wasm 的 net
  <2× 地板时只报告。硬/软分档见
  [release.md](../docs/reference/process/release.md) §7.1。
- 每个 benchmark 可用同名 `.bench` sidecar 覆盖默认口径：`repeat=N`（一次采样内重复）、
  `targets=a,b`（限定后端）、`c=path`（参与 C 对照链接的 C 源；vuna 侧 FFI 走包根
  `ffi/*.c`）、`n=...`（C 对照的 argv）、`cc_flags=...`、`skip=1`。
- 读数不在文档里抄录会随时间漂移的表格；需要具体数字时看
  `nix develop .#check -c bash bench/run.sh --check` 的输出，或
  `scripts/release/readings.sh fetch --into /tmp/readings` 取回最近几版的读数。

## 产物基线

`bench/artifact.sh` 用固定输入测各后端产物（中间文本 + 最终二进制 + 分段构建时间），
读数与上面同一套机制（Release 资产 / 本机录制）：

```console
nix develop .#check -c bash bench/artifact.sh --list
nix develop .#check -c bash bench/artifact.sh --only hello --check
bash bench/record.sh --only artifacts                                 # 录一份本机读数
```

用例：`minimal`（最小可执行程序：纯 Int，runtime + 最小 base 闭包）、`hello`（最小效应
程序：多一层 `Base.Effect.Core` 的 handler 面）、`defs-10/100/1000`（单文件顶层定义数；入口体是直连的
左嵌套加法链，同时钉住精化入口按表达式规模派生的预算）、`mods-10/100`（包内模块数）、
`self`（`packages/compiler/vunac`；wasm 不支持该目标）。

口径：

- 中间文本：`.s`（native）/ `main.wat`（wasm）的文件树、文件数、字节、行数；
- 最终二进制：`prog`（native）与 `main.wasm`；
- 构建：`codegen_ms`（`vuna compile`）、`toolchain_ms`（cc / `wasm-tools parse`）
  与 `postprocess_ms`（`wasm-opt`；非 wasm 目标为 0），各带 `*_cpu_ms`（user+sys），
  另有 `toolchain_warm_ms`（native 为重链、wasm 为 `build.sh` 的编译+优化两段）；
  每次构建用独立空 `VUNA_PKG_STATE`（`<dir>.store`），codegen 冷热不随宿主缓存漂移；
- 生成物不含绝对路径/时间戳，工具链由 flake 固定，所以**尺寸与二进制大小跨机器可比**
  （默认 5% WARN / 20% FAIL，FAIL 退出 1）；**时间只同机可比**，负载波动时看 CPU 口径
  （20% / 50%，软判定：只报告，不影响退出码；基线 <100ms 的行不判定）。

## 编译器基准

`bench/compiler.sh` 测编译器 / 工具链自身墙钟：`check .`、`check compiler`、`pack --no-compile`
（workspace 全部 / 仅 compiler 包）、`vuna-dev map` 冷 / 热、`fmt --check`，并内置冷 / 热两种
口径（清缓存后测 vs 预热后测）。`map-*` 用 PATH 里的 `vuna-dev`，或用
`--dev ./result-dev/bin/vuna-dev` 固定二进制。**范围不同不可直接互比**：`check-all` 是 workspace 根包 +
成员并行，`build-all` 是 workspace 全部串行（≈ check 全部 + codegen），`*-compiler` 只覆盖
compiler 包。基线是本机录制（`bash bench/record.sh --only compiler`，机器相关、仅同机回归
对比）；`--check` 超 `--threshold`%（默认 20）打 WARN、超 `--fail-threshold`%（默认 50）exit 1
（硬门槛），`--save-baseline --baseline FILE` 写出一份读数，`--alloc` 额外打印冷 `check .` 的
GC 分配统计。跨机器/跨输入规模
的可比口径是 `checks/compiler-growth.sh`（合成 500/1000/2000/4000 同形定义，相邻档墙钟比
≤2.3；进 `checks` 门禁）。用法与读数见
[performance.md](../docs/reference/tooling/performance.md)。

`bench/compiler-phases.sh` 用同一份命令把堆读数归到阶段：同时打开 `VUNA_LOG=info` 与
`VUNA_NATIVE_GC_LOG`，按阶段行的时间戳给 `gc n=` 行分桶，打印每个阶段结束时的
`live(full)` / `mapped` 与阶段内的分配量 / 累计 GC 时间。它要求被执行的二进制自身带
新运行时（用当前源码重建的 `vunac` 或 `src-vunac`），拿自举锚点编译的产品二进制只会得到
最后一列。

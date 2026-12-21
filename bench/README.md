# bench：生成程序与工具链基准

本目录是生成程序、工具链与产物的测量设施。各脚本分工：

| 设施                 | 测什么                                                                                                                                 | 入口                                         |
| -------------------- | -------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------- |
| `bench/bootstrap.sh` | 构建链（锚点 → stage1 → product / self）墙钟、codegen 计数（不统计 `.s` 文本）                                                         | `nix develop -c bash bench/bootstrap.sh`     |
| `bench/run.sh`       | **生产趟**：每个 tier 示例的最终二进制大小、编译器构建 wall/CPU/RSS、程序运行 wall/CPU/RSS（native/wasm vs C）；`--obs` 是独立的观测趟 | `nix develop -c bash bench/run.sh [--obs]`   |
| `bench/compiler.sh`  | **工具链命令**墙钟（单文件 / 整包 check、build、map、fmt，冷/热）                                                                      | `bash bench/compiler.sh`                     |
| `bench/native.sh`    | 编译器编到 **native** 后的端到端（`check packages/base` / `--full` 加 compiler / `--growth`）                                          | `bash bench/native.sh`（需 `result-native`） |

## 口径

- 每个 benchmark 是一组**同算法**实现：`programs/t<N>/<name>/<name>.vuna`（vuna 源码）、
  同目录 `<name>.c`（手写 C 对照）与 `<name>.out`（golden）；`t<N>` 是机制分层，见
  [`programs/TIERS.md`](programs/TIERS.md)。没有 C 对照的用例只记绝对值。
- **三个对照列 × 三个指标**：`c_ref` / `native` / `wasm` 各自测墙钟、CPU（user+sys）、
  峰值 RSS；被测后端对有 C 对照的用例给 `vs_c` 比值，三个指标各一组。
- **编译器固定 stage2、优化级别固定 `--opt 3`**（与发布链一致；可用 `VUNA_OPT_LEVEL` 覆盖）。
  生产趟的计时样本不打开任何 GC/Obs 诊断；最终二进制大小只记 `prog` / `main.wasm`，
  不统计 `.s` / `.wat` 文本。
- **观测趟（`--obs`）**：同一 stage2、独立空 store 重新构建，打开 `VUNA_OBS`（默认 level 2，
  `--obs-level` 可调）收集编译器 `ph:"C"` counter 次数；程序另用 `VUNA_NATIVE_GC_LOG=1`
  单独跑一次，收 GC 分配/回收次数。观测 JSON 的 `benchmarks.<name>.native` 包含
  `compiler.counters`、`gc`（`alloc_bytes` / `alloc_bytes_per_op` / `collections_*` /
  `gc_time_us` / `live_bytes` / `top_heap_bytes` / `mapped_bytes` / `startup` / `steady`；
  不可得写 `null`）以及 `zero_gc`（`status` + 稳态分配/回收字段）；顶层 `summary.zero_gc`
  给出总数统计。观测趟不产时间/RSS 基线，不参与生产阈值。
- C 对照用 `-O2` 编译，N 从 argv 读（sidecar 的 `n=`，可含多个参数），避免 GCC 把常量
  循环折成闭式；vuna 侧用字面量 N。`vuna Int` 是 **64 位**补码，输出依赖回绕的用例在 C
  侧配 `cc_flags=-fwrapv`（同为 2^64 回绕）。
- `--target native|wasm|both|all` 选择被测后端（默认 `native`）；`--no-c-ref` 关闭 C 对照。
- `--c-ref on` 要求每个用例都有 `<name>.c`；`--obs` 只支持 native。
- 超时用于**首次 golden 校验**：`timeout_x × t_ref + 200ms`，夹在 `--timeout-min-ms`
  （1000）与 `--timeout-max-ms`（30000）之间；`t_ref` 取手写 C 的实测耗时，没有 C 对照时
  取第一个可用被测后端的实测耗时。`timeout_x` 缺省按 tier（t5/t6/t10 为 5，其余 3），
  sidecar 的 `timeout_x=` / `timeout_ms=` 覆盖。超时记 `skip_reason=timeout`，是硬失败而不是慢。
  同一二进制、同一 N 通过校验之后，计时与采样跑裸程序（C 对照直接以 `n=` 作 argv，
  不经 shim；wrapper 的 fork 会污染小项与 RSS）。
- `--tier t1` 只跑某一层（可重复）；`--list` 的输出带 tier 列。
- tier 从 t0 到 t12；深栈 / Fs / FFI 用例用 `targets=` 显式声明非 wasm 目标，
  不要让 wasm 在 golden 校验阶段静默 `run_ok=false`（清单见 [`programs/TIERS.md`](programs/TIERS.md)）。
- 三个指标由 `bench/lib/timestat.c` 在**同一次运行**里采：墙钟 `CLOCK_MONOTONIC`、
  CPU `wait4` 的 `ru_utime+ru_stime`（微秒级）、峰值 RSS `ru_maxrss`。GNU time 的 `%U/%S`
  只有 10ms 量化、bash 内建 time 是 1ms，5ms 量级的项不够用，所以自带一个 80 行的小工具；
  `nix develop -c bash bench/run.sh` 的 PATH 里已有 cc。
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
  `ratio` 一律用 net；wasm 的 `rss_kb` 是 node 进程量级（~55 MB 起），减地板后才是可比部分。
- `programs/<name>.out` 是 golden：**每个被测产物与手写 C 都必须输出它**，脚本会在计时前
  各校验一次，输出不一致直接失败（不会拿错误程序刷基线）。
- `programs/<name>.bench` 的 `ops=N` 声明该程序一次运行的**代表性操作数**（算术步、字节、
  分配、`perform` 等，单位写在程序头注释里）。声明后表格与 JSON 都给出
  `ns_per_op = median_ms * 1e6 / N` 与 `cpu_ns_per_op`，同一项在不同后端、不同规模之间
  就有了可比的单位；没有声明则显示 `-`。

读数与解读见 [performance.md](../docs/tooling.md)。

- 每项先 `--warmup` 次预热，再跑 `--runs` 个样本：墙钟与 CPU 取**中位数**，峰值 RSS 取
  **最大值**；每个样本都同时产三个指标。GC 分配/回收与编译器 counter 在单独的 `--obs`
  观测趟采集，不混入生产计时样本。
- native 只有**直接饱和尾调用**复用栈帧（[native.md](../docs/compiler.md) §3），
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
- 构建链墙钟由 `bench/bootstrap.sh` 记录；`bench/run.sh` 以生产/观测两趟覆盖 tier 示例的
  产物、编译器构建和程序运行，不再单独测 `.s` 文本。

## 运行

```console
# 仓库根；nix runner 会带上 vuna / cc / jq / GNU time
nix develop -c bash bench/run.sh
nix develop -c bash bench/run.sh --list                          # 自动发现的基准 + sidecar（repeat/targets/c）
nix develop -c bash bench/run.sh --runs 5 --only string_ops
nix develop -c bash bench/run.sh --target native                 # 只测 native 后端
nix develop -c bash bench/run.sh --target wasm                   # 只测 wasm（JS 宿主 / Node）
nix develop -c bash bench/run.sh --target all --check            # 与上一版发布的读数比
nix develop -c bash bench/run.sh --only eff_tick --only eff_deep --only eff_bracket --check  # 效应子集
nix develop -c bash bench/run.sh --only micro_apply --only micro_concat --target both --runs 5  # 原语级（ns/op）
nix develop -c bash bench/run.sh --check --strict                # WARN 也 exit 1
nix develop -c bash bench/run.sh --shared-store --only arith     # 复用热 store（快；跨编译器改动时读数可能失真）
bash bench/record.sh --only programs                                   # 录一份本机读数（不进仓库）
nix develop -c bash bench/run.sh --target all --runs 5 --warmup 2 --check --ratio-only
                                                       # 发布门禁口径：CPU ratio 只判 2×，RSS / 产物尺寸正常阈值
```

本地已有固定二进制时可直接复用（先 `nix build .#src-vuna-stage2 --out-link result-stage2`；
基准一律用 stage2，`.#src-vuna` 是锚点构建的不同二进制）：

```console
VUNA=$PWD/result-stage2/bin/vuna ./bench/run.sh --runs 3
VUNA=$PWD/result-stage2/bin/vuna ./bench/run.sh --obs --json /tmp/obs.json
```

## 读数与基线

- 读数**不进仓库**：发布创建后 `perf-baseline.yml` 异步跑 programs（生产趟）+ obs（观测趟，
  native），把当版读数挂成 Release 资产：`readings-<version>-programs.json`、
  `readings-<version>-obs.json`（含每个用例的 `native.zero_gc` 与 `summary.zero_gc`，
  不再单独上传 zero-gc 资产），以及记录发布物/编译器 sha256 与资产摘要的
  `readings-<version>-manifest.json`；同时在 Release 说明中写入「性能基线」摘要与
  「零 GC 进度」（相对上一版的状态 / 稳态分配变化）。旧版本没有 obs 报告时保留兼容路径：
  退回从当版 programs.json 的 `gc` 派生并上传独立的 zero-gc 资产。
  回归对比的参照是「最近一个带完整 manifest 的发布」（不可变旧 Release 的基线资产在
  专用 `perf-baselines` Release）；实现见 `scripts/release/perf-baseline.sh`，流程见
  [process.md](../docs/process.md)。
- `--check` 的基线按顺序找：`$VUNA_READINGS_DIR`（显式目录）→
  `~/.vuna/readings/local/`（本机录制）。一个都没有时打印 `PERF-CHECK-NO-BASELINE`
  并只报告，不会静默当通过。
- 录本机读数：`bash bench/record.sh [--only programs|obs|bootstrap|compiler|native]`
  （先 `nix build .#src-vuna-stage2 --out-link result-stage2`；native 项另需 `result-native`）。
  `programs` 用 `--target native --runs 5 --warmup 2`；`--quick` 只做冒烟。录制一律用
  stage2 二进制（`bench/record.sh` 把 `result-stage2/bin/vuna` 传成 `--compiler`）。
- `--check` 只比本次实际跑的 target / benchmark（`--only eff_*` 就是效应子集）。wasm 一律比
  `net_*`（减 `meta.node_startup_{ms,cpu_ms}` 与 `meta.node_rss_kb`）。
- 基线是**软门槛**：默认 WARN；`--strict` 把 WARN 变 exit 1，`--fail-threshold`（默认 50%）
  直接失败。不为跨机器/环境差异改阈值；确认是生成质量的真实变化后，下一次发布的读数就是
  新参照，不需要单独的重标提交。宿主繁忙时墙钟会整体抬升，先看 `cpu` 行确认是否是真实回退。
- `--ratio-only` 是发布门禁的口径：墙钟在共享 runner 上只记录；`vs_c` 的 RSS ratio 与产物
  字节用普通阈值（20% WARN / 50% FAIL），CPU ratio 只判灾难级回退（`--ratio-cpu-fail-threshold`，
  默认 200%）——CPU 时间随频率与宿主负载整体漂移；当前与 C 的 CPU 都 <2ms、或 wasm 的 net
  <2× 地板时只报告。硬/软分档见
  [release.md](../docs/process.md) §7.1。
- 每个 benchmark 可用同名 `.bench` sidecar 覆盖默认口径：`repeat=N`（一次采样内重复）、
  `targets=a,b`（限定后端）、`c=path`（参与 C 对照链接的 C 源；vuna 侧 FFI 走包根
  `ffi/*.c`）、`n=...`（C 对照的 argv）、`cc_flags=...`、`skip=1`。
- 读数不在文档里抄录会随时间漂移的表格；需要具体数字时看
  `nix develop -c bash bench/run.sh --check` 的输出，或
  历史发布读数。

## 产物与构建口径

产物尺寸、编译器构建时间和生成程序运行时间/空间全部合并在 `bench/run.sh` 的生产报告里，
用例就是 [`programs/`](programs/TIERS.md) 每个 tier 的 vuna 示例；不再维护独立的产物脚本、
合成用例或 `.s` 文本基线。口径：

- 最终二进制：`prog`（native）与 `main.wasm`（wasm）；只比较这个字节数；
- 编译器构建：`vuna build --emit-only --opt 3` 的 wall / CPU / 峰值 RSS（`build.codegen_*`），
  cc / wasm-tools / wasm-opt 作为外部工具链单列（`build.toolchain_*` / `postprocess_*`）；
  生产趟默认用 `$WORK/store` 独立空对象库（`--shared-store` 可复用调用方状态），
  观测趟每个 case 用独立空 store；
- 生成程序运行：干净的 `timestat` 采样 wall / CPU / 峰值 RSS，不打开 GC 诊断；
- 观测趟：`--obs` 输出的独立报告只含 counter 次数与 GC 分配/回收（见上），不比较时间/RSS；
- 生成物不含绝对路径/时间戳，工具链由 flake 固定，所以**二进制大小跨机器可比**；
  **时间/RSS 只同机可比**（CPU 口径优先，负载波动时看 CPU）。
- `self` 不再单独重编：发布编译器 stage2 == stage3 的固定点产物就是 self 的二进制尺寸参照，
  由发布基线/ manifest 记录；本机 `nix build .#src-vuna-stage2` 即可得到同一产物。

## 编译器基准

`bench/compiler.sh` 测编译器 / 工具链自身墙钟：`check .`、`check compiler`、`pack --no-compile`
（workspace 全部 / 仅 compiler 包），并内置冷 / 热两种口径（清缓存后测 vs 预热后测）。
**范围不同不可直接互比**：`check-all` 是 workspace 根包 +
成员并行，`build-all` 是 workspace 全部串行（≈ check 全部 + codegen），`*-compiler` 只覆盖
compiler 包。基线是本机录制（`bash bench/record.sh --only compiler`，机器相关、仅同机回归
对比）；`--check` 超 `--threshold`%（默认 20）打 WARN、超 `--fail-threshold`%（默认 50）exit 1
（硬门槛），`--save-baseline --baseline FILE` 写出一份读数，`--alloc` 额外打印冷 `check .` 的
GC 分配统计。跨机器/跨输入规模
的可比口径可以看 `bench/compiler-growth.sh`（手动运行，不进门禁）；用法见
[tooling.md](../docs/tooling.md)。

# 流程与门禁

本页是开发、门禁、发版与质量策略的唯一真源；硬不变量见 [AGENTS.md](../AGENTS.md)，编译器
阶段与自举链细节见 [compiler.md](compiler.md)，工具用法见 [tooling.md](tooling.md)。

## 门禁

```console
# 本地：stage0 检查全仓（分钟级）
scripts/gate.sh local

# 本地完整 PR 门禁（约 10-15 分钟；等价 CI 的 stage2 + bench 链路）
scripts/gate.sh pr

# 单阶段动作（CI 同样执行）
scripts/gate.sh stage0-check [TIMING_JSON]
scripts/gate.sh stage0-test
scripts/gate.sh build-chain DIR
scripts/gate.sh stage2-check DIR [TIMING_JSON]
scripts/gate.sh stage2-test DIR
scripts/gate.sh bench DIR OLD_VUNA NEW_VUNA

# 本地性能复现（同机计时对比，不进 CI 门禁）
scripts/gate.sh build-perf DIR
scripts/gate.sh elab-perf DIR STAGE0_JSON STAGE2_JSON
scripts/gate.sh perf-repro DIR

# 发版：stage0 → stage1 → stage2 → stage3；固定点 + stage2 检查 + 零 GC 门禁
scripts/release/bootstrap.sh bootstrap
```

- 门禁只看阶段检查；不要新增 profile、预算、ledger、spec 或大量 golden 测试。
- 零 GC / 分配回退门禁（`scripts/ci/check-alloc.sh`）已并入 `verify / bench`，只在 stage2 上
  跑一次（发布自举链也调用同一脚本）：静态用 `--alloc-report` 确认夹具路径 `GcFallback`
  为 0、`copy-sites=0`、无逃逸边界；动态消费 `bench/run.sh --obs` 的新观测报告，确认稳态
  0 GC 分配 / 0 回收，region 退出保留归零、复位有释放、峰值不超过 sidecar `region_peak_max`
  （默认 64 KiB）、提升复制读数 `rcopy=0` / `rcopyb=0`；提升复制夹具 `scoped_escape` 检查静态
  恰一个 `promote:scope:N`、`copy-sites=1` 且无 `GcFallback`，动态 `rcopy` / `rcopyb` 与
  sidecar `region_copy_count` / `region_copy_bytes` 一致、稳态 0 GC 且 region 有界；owned 夹具
  `owned_reuse_loop` 检查静态 last-use drop 事实、动态稳态 0 GC、每次分配都有释放且空闲链
  持续复用。省略 `OBS_JSON` 时脚本只为夹具自动生成一份观测报告。锚点不跑（它用的是随包
  发布的库，测不到本次改动）。
- 计时数据只留在各自 job 日志：`build-chain` 同 job 记录 stage1 / stage2 两跳构建耗时与
  峰值 RSS；`stage0-check` / `stage2-check` 记录各自 `elab .` 计时。**不做跨 runner 计时
  对比**，也不把耗时比较作为 CI 门禁；需要同机复现时本地跑
  `scripts/gate.sh perf-repro DIR`（`--rebuild` 强制重编 stage1 / stage2），再用
  `build-perf` / `elab-perf` 看同机比值。
- Bench 回归判定：`bench/run.sh` 只负责生产数据；`verify / bench` 在同一 runner 同一 job 内
  并行跑旧 `release-vuna` 与新 stage2 的**全量 obs**（`bench/run.sh --obs`，各自独立空
  store），再由 `scripts/ci/check-bench-perf.sh` 对比确定性指标并按 warn >10% / fail >20%
  判定：GC mapped / live / mapped-per-live / alloc / 回收次数 / steady、region、owned /
  drops、artifact 二进制 / `.text` 字节 / 静态反汇编指令数、动态指令数 `instructions`
  （`perf stat -e instructions:u`；GitHub hosted runner 不提供可用 PMU/perf_event，即使
  放开 sysctl 也失败，缺失时不阻断，由 `artifact.instructions` 兜底；双方都有读数时自动
  作为硬指标）以及编译器 `ph:"C"` 工作计数（`hit` / `clean` / `kept` / `reuse_count`
  越大越好，其余越小越好）。墙钟 / CPU / RSS / `gc_time_us` 不作判定项，只留在 JSON /
  job 日志 / 报告参考区；真实生产耗时由发布基线在同 job 内做旧/新二进制 A/B。旧锚点不能
  编译当前 bench 用例或任一用例 `run_ok=false` 都会直接失败，不静默跳过。
- 性能失败本地复现：`verify / bench` 失败不得靠重跑 CI 掩盖——确定性指标与指令数在同一
  runner 上可重复。先本地用 `bench/run.sh --obs` 对比旧/新编译器，或改 allocator / GC /
  一次性对象库路径后用 `scripts/gate.sh bench DIR OLD_VUNA NEW_VUNA` / 定向
  `check-alloc.sh` 自查；计时类问题用 `scripts/gate.sh perf-repro DIR` 同机复现，确认并
  修复后才能重跑。
- 项目内存预算：`budgets.toml` 的 `[memory] limit-mib`（当前 5120）由 devShell、门禁脚本与
  自举链派生导出成 `VUNA_NATIVE_MEM_LIMIT_BYTES` + `VUNA_NATIVE_INHERIT=1`。它是**每进程
  GC 堆**硬上限（live set + 单次分配，不是 RSS）；超限时运行时原地报
  `vuna: runtime error: memory limit exceeded`（exit 2）。确实需要放宽时只改这一处，并在 PR
  说明里写清原因。
- 禁止本地过度验证：本地只验证目标行为和改动包，收尾或开 PR 前跑一次 `scripts/gate.sh local`；
  不要在本地跑 `scripts/release/bootstrap.sh`、发布打包或重复全量自举链（fixed point 与发布产物
  由 release workflow / CI 验证），也不要并发跑多个全仓门禁或为“保险”反复重跑。
- 全仓本地 / PR 自检是分钟级；迭代中先检查改动的包，结束或开 PR 前再跑完整门禁。
- 本地开发循环的快速验证用 stage0：`nix develop -c stage0-vuna test <包目录>`，不用 stage1
  验证。验证优先级：类型优先；类型保证不了的用所属包 `vuna test` 单元测试；端到端暂时由自举链
  覆盖，不设常驻冒烟目录。过渡语料规则见 [tooling.md](tooling.md)。
- 改 `packages/compiler` 前先确认锚点能编译新源码。新语法先以旧语法落地。
- 格式化：`nix fmt`（treefmt，覆盖 nix / toml / shell / json / md / py）。

## 开发与 PR

1. 在副 worktree 内从 `origin/main` 切 `<type>/<slug>` 分支，保持线性提交（主工作区只读）。
2. 改动后先自行验证目标行为：本地开发循环用 stage0 做快速验证（`nix develop -c stage0-vuna test <包目录>`），
   不用 stage1 验证；收尾再跑本地门禁 `scripts/gate.sh local`（stage0 检查全仓）。
3. 按 `vuna-pr` 技能开 PR；CI 分成**正确性**与**性能**两条并列的腿，两类检查都必须：
   `verify / stage0`、`verify / stage0-test` 与 `verify / build-chain` 从第 0 秒并行：
   stage0 检查全仓并记录 `elab .` 计时（只进本 job 日志），stage0-test 用 stage0 跑
   `test --all --jobs 4`（`VUNA_TEST_JOBS` 可覆盖 worker 数），build-chain 经
   stage0→stage1→stage2 构建、记录两跳构建耗时并把 stage1 / stage2 推送到 Cachix。
   `verify / stage2-check`、`verify / stage2-test` 与 `verify / bench` 在构建完成后并行：
   前两者用 stage2 检查全仓与跑测试语料；`verify / bench` 在同一 runner 上并行跑旧
   `release-vuna` 与新 stage2 的全量 obs，判定确定性性能指标并跑零 GC / 分配回退门禁。
   `verify / gate` 聚合全部必需检查（含 `verify / bench`），分支规则集只需要这一个必需
   检查；不做跨 runner 计时对比，计时的绝对值只留在各 job 日志。
4. 按 `vuna-pr` 技能守候合并队列（rebase），由队列保持线性历史。保持轻量：不强制创建或绑定
   issue、不新增标签或额外阈值配置（性能门禁固定 warn>10% / fail>20% 口径）；关联 issue 时
   PR 正文必须用 `Closes #N`（完整完成）或 `Refs #N`（部分完成）联动，由 `vuna-pr` 校验。

提交信息：`type(scope): 中文描述`，一次提交只做一件事。分支名用 `feat/`、`fix/`、`docs/`、
`chore/`、`refactor/`、`test/`。`pre-commit` 可用 `git config core.hooksPath .githooks` 启用
（treefmt，非 Vuna 源码）。

## 发版

1. 发版前把 `vuna.toml` 的 `[workspace] version` 前进到新版本，PR 过门禁并合入 `main`。
2. 在 `main` 上手动触发 `release.yml`：读取版本与构建版本，运行
   `scripts/release/bootstrap.sh bootstrap`（stage0→stage3，断言 stage2 == stage3，stage2
   检查源码通过并跑零 GC 门禁），`scripts/release/package.sh` 打包二进制、`scripts/release/package-source.sh`
   从发布提交导出源码归档，并创建 tag / Release。带 `-` 的版本标为 prerelease；Release 已存在时
   跳过构建。
3. 发布成功后同一 workflow 的 `anchor` job 用组织级 `AUTOMERGE_TOKEN`（有 `main-pr-flow`
   ruleset bypass 的用户 PAT）调用 `scripts/release/pin-bootstrap.sh`，只提交 `bootstrap.lock`
   直推 `main`，不再另开 PR。anchor 失败时 workflow 标红；重新触发 `release.yml` 会在
   Release 已存在时跳到只补跑 anchor。
4. `release.yml` 的 `baseline` job 在发布 job 完成后同一 workflow 内运行（也可
   `workflow_dispatch` 勾选 `force_baseline` 补历史版本/重跑）：下载该版本发布物，
   用发布物里的 `vuna`（stage3 == stage2）跑 programs（生产趟）与 obs（观测趟，native），
   对比按发布时间最近一个带基线的历史 Release，把 `readings-<version>-programs.json` /
   `readings-<version>-obs.json` / `bench-binaries-<version>.tar.zst` /
   `readings-<version>-manifest.json` 挂成 Release 资产，
   并把「性能基线」Markdown 摘要写入 Release 说明与 job step summary（含 native「零 GC
   进度」的稳态分配与状态变化对比）；不再有单独的 `perf-baseline.yml` workflow。
   性能对比只用同 job A/B：上一版存档的 native bench 二进制与本版二进制在同一 runner
   上交错采样，用例源码哈希一致才比较，不调用旧编译器；benchmark 不要求提供手写 C 程序，
   CPU/RSS 相对 C 的 ratio 只是 JSON 中可选的参考属性，不参与基线对比、汇总或排序。
   新版本的零 GC 状态直接嵌在 obs 报告（`native.zero_gc` / `summary.zero_gc`，由
   `native.gc.steady` 派生），不额外跑基准、也不再单独上传 zero-gc 资产；缺少 GC 读数的
   用例记 `n/a`，不计入零 GC 状态变化或稳态分配合计。旧版本没有 obs 报告时保留兼容路径：
   从 programs 的 `gc` 派生并上传独立的 zero-gc 资产。
   说明按同 job A/B 的 CPU/RSS、产物字节与 native 稳态分配统计回退/改善，不用 `vs_c` 判定；
   旧版本没有二进制存档时不做 A/B 对比、不回退到参考指标。顶部只列 |变化| > 10% 的项
   （稳态分配另要求 |Δ| ≥ 4096 B），同一指标内按绝对变化量降序（回退 / 改善合并为紧凑表）与
   零 GC 状态切换，新增基准单列为「新增」不算跳过；稳态分配同时给出持平/增加/减少项数、合计与
   最大单项。完整数据按用例一行折叠在 `<details>` 中（产物、CPU/RSS A/B、零 GC/稳态分配），
   口径说明单独折叠；绝对耗时留在 JSON 资产。
   基线 job 失败不会撤销已创建的 Release（但会让本次 workflow 标红）；基线任务在发布 job
   之后运行，不占用发布构建时长。仓库关闭了 immutable releases 以支持发布后补挂资产；
   已存在的不可变 Release（alpha.0-20）的基线资产改存专用可变 Release `perf-baselines`，
   这些版本的 Release 说明仍会更新并链接到该存储。

## 质量策略

- 主要防线是类型系统：不变量用类型、闭合 enum 与穷尽匹配编码，让错误代码写不出来。
- 类型保证不了的用所属包 `vuna test` 单元测试；端到端暂时由自举链覆盖，不维护常驻冒烟
  或大规模 golden 用例。
- 正负语料只是过渡态，仅用于新旧语法兼容、新老编译器兼容、bug 修复验证或类型保证落地前的
  快速修复；写入时必须注明目的、后续去向与删除/改写条件，条件触发时同一改动内转换或删除
  （见 [tooling.md](tooling.md)）。
- 效应边界与单一入口由阶段检查和类型检查守住；工具链只有一个可执行入口。

# 流程与门禁

本页是开发、门禁、发版与质量策略的唯一真源；硬不变量见 [AGENTS.md](../AGENTS.md)，编译器
阶段与自举链细节见 [compiler.md](compiler.md)，工具用法见 [tooling.md](tooling.md)。

## 门禁

```console
# 本地：stage0 检查全仓（分钟级）
scripts/gate.sh local

# 本地完整 PR 门禁（约 10 分钟；等价 CI 的 stage2 链路）
scripts/gate.sh pr

# 单阶段动作（CI 同样执行）
scripts/gate.sh stage0-check
scripts/gate.sh stage0-test
scripts/gate.sh build-chain DIR
scripts/gate.sh stage2-check DIR
scripts/gate.sh stage2-test DIR
scripts/gate.sh alloc DIR
scripts/gate.sh gc-fast DIR
scripts/gate.sh build-perf DIR
scripts/gate.sh elab-perf DIR STAGE0_JSON STAGE2_JSON
scripts/gate.sh perf-repro DIR

# 发版：stage0 → stage1 → stage2 → stage3；固定点 + stage2 检查 + 零 GC 门禁
scripts/release/bootstrap.sh bootstrap
```

- 门禁只看阶段检查；不要新增 profile、预算、ledger、spec 或大量 golden 测试。
- 零 GC 长期循环夹具门禁（`scripts/ci/check-alloc.sh`）是独立阶段，只在 stage2 上跑一次：
  夹具路径静态 `GcFallback` 为 0、`copy-sites=0`、无逃逸边界，稳态 0 GC 分配 / 0 回收，且
  region 退出保留归零、复位有释放、峰值不超过 sidecar `region_peak_max`（默认 64 KiB）、
  提升复制读数 `rcopy=0` / `rcopyb=0`；提升复制夹具 `scoped_escape` 检查静态恰一个
  `promote:scope:N`、`copy-sites=1` 且无 `GcFallback`，动态 `rcopy` / `rcopyb` 与 sidecar
  `region_copy_count` / `region_copy_bytes` 一致、稳态 0 GC 且 region 有界；锚点不跑（它用
  的是随包发布的库，测不到本次改动）。
- 构建与精化性能回退：`build-chain` 在同一次运行里记录 stage1（上一版 release 编译器编译
  当前源码）与 stage2（本版编译器编译同一份源码）的构建墙钟 / CPU / 峰值 RSS，比值
  `stage2 / stage1` 超过 1.10 警告；`stage0-check` / `stage2-check` 顺带记录两边 `elab .`
  的墙钟 / CPU / 峰值 RSS，按 `stage2 / stage0` 同阈值判定。CI 只做单次被动采样，超阈值
  仅警告（`--fail 0`），不额外重复运行或插桩；硬失败判定放在本地 `perf-repro`。Cachix
  命中、没有同机计时时跳过对比。
- 快速 GC / 分配器检查：`scripts/gate.sh gc-fast DIR`（约 1 秒，用 DIR 的 stage2 编译器）
  编译并运行固定小夹具 `bench/programs/t5/gc_size_churn`，只看 GC 日志的 peak mapped/live：
  编译进程和生成程序都要求 mapped/live 分别不超过 4x / 12x（旧精确尺寸类复用在夹具上
  会超过 5x / 17x），且在 `VUNA_IFACE_WRITE_OFF=1` 下不得落 ModuleIR 产物。CI 在独立的
  `verify / perf` job 中执行；改 allocator / GC / 一次性对象库路径时可先用它快速自查，
  不必等完整性能复现。
- 性能失败本地复现：CI 的性能对比失败后不得直接重跑 CI——stage1 / stage2 已推 Cachix，重跑
  命中缓存会让 build 对比 `skipped` 而掩盖问题。必须本地用 `scripts/gate.sh perf-repro DIR`
  复现（`--rebuild` 强制重编 stage1 / stage2，再用空的包状态计时 stage0 / stage2 的
  `elab .`），确认并修复后才能重跑。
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
3. 按 `vuna-pr` 技能开 PR；CI 的 `verify / stage0`、`verify / stage0-test` 与
   `verify / build-chain` 从第 0 秒并行：stage0 检查全仓并记录 `elab .` 计时，stage0-test 用
   stage0 跑 `test --all --jobs 4`（`VUNA_TEST_JOBS` 可覆盖 worker 数），build-chain 经
   stage0→stage1→stage2 构建并记录两跳的构建耗时 / 峰值 RSS，同时把 stage1 / stage2 推送到
   Cachix。`verify / stage2-check`、`verify / stage2-test` 与 `verify / alloc` 在构建完成后
   并行：用 stage2 检查全仓（记录 `elab .` 计时）、跑测试语料与零 GC 门禁。性能判定放在
   独立的非必需 job `verify / perf`（build-perf / gc-fast / elab-perf，失败只标红本 job）；
   `verify / gate` 只聚合必需正确性检查，分支规则集只需要这一个必需检查，性能失败不阻塞合并。
4. 按 `vuna-pr` 技能守候合并队列（rebase），由队列保持线性历史。保持轻量：不强制创建或绑定
   issue、不设标签/性能阈值门禁；关联 issue 时 PR 正文必须用 `Closes #N`（完整完成）或
   `Refs #N`（部分完成）联动，由 `vuna-pr` 校验。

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
4. 创建 Release 时上传 `release-published` marker；`perf-baseline.yml` 由 `workflow_run`
   异步触发（也可以在 Actions 里 `workflow_dispatch` 补历史版本/重跑）：下载该版本发布物，
   用发布物里的 `vuna`（stage3 == stage2）跑 programs（生产趟）与 obs（观测趟，native），
   对比按发布时间最近一个带基线的历史 Release，把 `readings-<version>-programs.json` /
   `readings-<version>-obs.json` / `bench-binaries-<version>.tar.zst` /
   `readings-<version>-manifest.json` 挂成 Release 资产，
   并更新 Release 说明里的「性能基线」段（含 native「零 GC 进度」的稳态分配与状态变化对比）。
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
   基线失败不影响已发布 Release；基线任务不占用发布时长。仓库关闭了 immutable releases 以支持
   发布后补挂资产；已存在的不可变 Release（alpha.0-20）的基线资产改存专用可变 Release
   `perf-baselines`，这些版本的 Release 说明仍会更新并链接到该存储。

## 质量策略

- 主要防线是类型系统：不变量用类型、闭合 enum 与穷尽匹配编码，让错误代码写不出来。
- 类型保证不了的用所属包 `vuna test` 单元测试；端到端暂时由自举链覆盖，不维护常驻冒烟
  或大规模 golden 用例。
- 正负语料只是过渡态，仅用于新旧语法兼容、新老编译器兼容、bug 修复验证或类型保证落地前的
  快速修复；写入时必须注明目的、后续去向与删除/改写条件，条件触发时同一改动内转换或删除
  （见 [tooling.md](tooling.md)）。
- 效应边界与单一入口由阶段检查和类型检查守住；工具链只有一个可执行入口。

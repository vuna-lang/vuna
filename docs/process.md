# 流程与门禁

本页是开发、门禁、发版与质量策略的唯一真源；硬不变量见 [AGENTS.md](../AGENTS.md)，编译器
阶段与自举链细节见 [compiler.md](compiler.md)，工具用法见 [tooling.md](tooling.md)。

## 门禁

```console
# 本地：stage0 检查全仓（分钟级）
scripts/gate.sh local

# 本地完整 PR 门禁（约 10-15 分钟；等价 CI 的 stage1 + perf 链路）
scripts/gate.sh pr

# 单阶段动作（CI 同样执行）
scripts/gate.sh stage0-elab
scripts/gate.sh build-stage1 DIR
scripts/gate.sh stage1-elab DIR
scripts/gate.sh stage1-test DIR
scripts/gate.sh stage1-perf DIR
scripts/gate.sh bench DIR OLD_VUNA NEW_VUNA

# 发版：stage0 → stage1 → stage2 → stage3；固定点 + stage2 检查 / 测试 / 性能
scripts/release/bootstrap.sh bootstrap
```

- 门禁只看阶段检查；不要新增 profile、预算、ledger、spec 或大量 golden 测试。
- 分配 / GC / region / owned 没有独立门禁脚本：行为正确性由普通 `vuna test` 单元测试覆盖，
  运行期读数（`gc` / `zero_gc` / `region` / `owned` / `drops`）作为 `bench/run.sh --obs` 的普通
  确定性指标，与其它指标走同一套对比阈值；不再有静态 `--alloc-report` 断言门禁。
- 编译器自身分配审计报告：`verify / stage1-alloc-report` 用 `main` 分支 stage1 与 PR stage1
  分别对各自源码的 `packages/vuna/apps/Main.vuna` 跑 `--alloc-report`，把基线 → 当前对比
  （头部计数变化、类别 / 放置变化、按变化量排序的 unit 变化）写入 PR 评论（仅同仓 PR；按
  固定 marker 更新同一条评论）、job summary 与 `compiler-alloc-report` artifact（含两份逐点报告
  与 Markdown）；`main` stage1 复用性能基线缓存，未命中按 base SHA 回退构建。完整逐点报告
  不再进入其他基线体系。该 job 只报告、不作为分支保护必需检查。
- Bench 回归判定：`bench/run.sh` 只负责生产数据；`verify / stage1-perf`（发布前为 stage2）
  在同一 runner 同一 job 内并行跑基线编译器与目标编译器的**全量 obs**
  （`bench/run.sh --obs --isolate-store`，各自独立空 store；本地默认复用开发循环的模块
  存储）。PR 的基线是 `main` 分支 stage1：push main 保存 `vuna-main-stage1-v1-<sha>` 缓存，
  PR 按 base SHA 恢复，未命中时按 base SHA 回退构建；目标是 PR stage1。release 的基线是
  上一版发布（stage2），目标是本版 stage2。再由 `scripts/ci/check-bench-perf.sh` 对比
  确定性指标并按 warn >10% / fail >20% 判定：GC mapped / live / mapped-per-live / alloc /
  回收次数 / steady、region、owned / drops、artifact 二进制 / `.text` 字节 / 静态反汇编指令数、
  动态指令数 `instructions`（`perf stat -e instructions:u`；GitHub hosted runner 不提供可用
  PMU/perf_event，即使放开 sysctl 也失败，缺失时不阻断，由 `artifact.instructions` 兜底；
  双方都有读数时自动作为硬指标）以及编译器 `ph:"C"` 工作计数（`hit` / `clean` / `kept` /
  `reuse_count` 越大越好，其余越小越好）；派生比值 `mapped_per_live` 在 `mapped_bytes` 与
  `live_bytes` 均未回退时不计回归（live 降低导致比值上升不是内存回退）。墙钟 / CPU / RSS / `gc_time_us` 不作判定项，只留在
  JSON / job 日志 / artifact；真实生产耗时由发布基线在同 job 内做旧/新二进制 A/B。基线或目标
  编译器不能编译当前 bench 用例，或任一用例 `run_ok=false`，都会直接失败，不静默跳过。
- 性能基线报告只渲染超过阈值的变化、判定计数、零 GC 状态变化与门禁错误，不渲染完整数据；
  完整 JSON 留在 job 日志 / artifact 或 release 资产。PR 的性能基线摘要按固定 marker 更新
  同一条 PR 评论（仅同仓 PR；fork 只写 job summary）；release 基线摘要写入 Release 说明与
  job summary。
- 计时数据只留在各自 job 日志：构建阶段记录耗时与峰值 RSS，`build-stage1` / `check-stage`
  用 `VUNA_LOG=info` 与 CompilerObs trace 汇总 span 耗时与 counter（cache hit / direct defs
  等）。**不做跨 runner 计时对比**，也不把耗时比较作为 CI 门禁。
- 性能失败本地复现：`verify / stage1-perf` 失败不得靠重跑 CI 掩盖——确定性指标与指令数在
  同一 runner 上可重复。先本地用 `bench/run.sh --obs` 对比基线 / 目标编译器，或改 allocator /
  GC / 一次性对象库路径后用 `scripts/gate.sh bench DIR BASE_VUNA TARGET_VUNA` 自查，确认并
  修复后才能重跑。
- 编译缓存复用：stage0 跨 PR 稳定，PR 的 `stage0-elab` 与 `build-stage1` 通过 GitHub Actions
  缓存复用 stage0 产生的 `checked-module` / `location-table` / `module-ir` 状态；
  缓存按锚点（`bootstrap.lock` 摘要）/ 平台 / 产物种类分段，恢复取最近前缀，写入 key 带
  `sha` / `run_id` / `run_attempt` / `job` 唯一化；共享 main 缓存只由 `push main` 写入，
  merge_group 只读。`pull_request` 额外读写按 PR 编号隔离的 `-pr-<number>-` 命名空间：恢复时
  先试 PR 前缀、再回退 main 前缀，main 的前缀匹配不到 PR key，不会互相污染；`elab` 快照在
  `stage0-elab` 与 `build-stage1` 都保存，`ir` 只在 `build-stage1` 保存（stage1 缓存
  口径不变，仍只由 `push main` 预热、PR 只读）。`push main` 还保存 main 分支 stage1 二进制
  缓存 `vuna-main-stage1-v1-<sha>` 供 PR 性能基线恢复；stage1 缓存按 `cache-tag`（编译器
  源码身份 + 构建者源码身份，与帧 tag 同一口径）分段；stage0 缓存按锚点与源码语义摘要决定，
  恢复旧快照只会多出不会命中的槽位，不会错配；发布仍走冷自举链与
  `stage2 == stage3`。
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
   `verify / stage0-elab` 与 `verify / build-stage1` 从第 0 秒并行：前者用锚点 `elab .` 检查
   当前源码全仓，后者用锚点构建当前源码的 stage1（复用 stage0 状态缓存）。构建完成后
   `verify / stage1-elab`（stage1 检查全仓）、`verify / stage1-test`（stage1 跑
   `test --all`：每包一个 bundle 测试进程内串行跑 module cases，复用 stage1 状态缓存）、
   `verify / stage1-perf`（main 分支 stage1 基线 vs PR stage1 全量 obs 确定性指标对比）与
   非必需报告 `verify / stage1-alloc-report`（main stage1 与 PR stage1 各跑编译器自身
   `--alloc-report` 并对比变化，写入 PR 评论 / job summary / artifact）并行。
   `verify / gate` 聚合全部必需检查（含 `verify / stage1-perf`），分支规则集只需要这一个必需
   检查；不做跨 runner 计时对比，计时的绝对值只留在各 job 日志。PR 不构建也不验证 stage2；
   `push main` 只运行 `stage0-elab` / `build-stage1`，并在构建后预热 stage1-elab 状态缓存与
   保存 main stage1 基线缓存。
4. 按 `vuna-pr` 技能守候合并队列（rebase），由队列保持线性历史。保持轻量：不强制创建或绑定
   issue、不新增标签或额外阈值配置（性能门禁固定 warn>10% / fail>20% 口径）；关联 issue 时
   PR 正文必须用 `Closes #N`（完整完成）或 `Refs #N`（部分完成）联动，由 `vuna-pr` 校验。

提交信息：`type(scope): 中文描述`，一次提交只做一件事。分支名用 `feat/`、`fix/`、`docs/`、
`chore/`、`refactor/`、`test/`。`pre-commit` 可用 `git config core.hooksPath .githooks` 启用
（treefmt，非 Vuna 源码）。

## 发版

1. 发版前把 `vuna.toml` 的 `[workspace] version` 前进到新版本，PR 过门禁并合入 `main`。
2. 在 `main` 上手动触发 `release.yml`：读取版本与构建版本，运行
   `scripts/release/bootstrap.sh bootstrap`（stage0→stage3，断言 stage2 == stage3；stage2
   检查源码通过、跑 `test --all`，并与旧锚点跑全量 obs 确定性性能门禁），
   `scripts/release/package.sh` 打包二进制、`scripts/release/package-source.sh`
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
   并把「性能基线」+「编译器自身分配审计（stage2）」Markdown 摘要写入 Release 说明与 job step
   summary；摘要只渲染超过阈值的变化、判定计数、零 GC 状态变化与分配审计对比（上一版发布物与
   源码可用时按上一版 stage2 → 本版 stage2，否则只报告本版），不渲染完整逐用例数据（完整数据
   只在 Release 资产 JSON）；不再有单独的 `perf-baseline.yml` workflow。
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
   零 GC 状态切换，稳态分配汇总给出持平/增加/减少项数与最大单项；不再渲染完整数据表，
   绝对耗时与逐用例数据留在 JSON 资产。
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

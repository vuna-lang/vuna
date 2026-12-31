# 工具链

## CLI

- `vuna`：唯一入口（单二进制）。命令：
  - 编译器：`elab`（精化 / 检查，写接口缓存）/ `build`（复用精化缓存，lower + codegen +
    链接；`--emit-only` 只产后端文件与 `build.sh`；`--alloc-report` 只输出规划后的分配点 /
    放置 / GC 回退原因审计报告；`--identity-only DIR` 只输出该包将要写入的 `build-id` /
    `cache-tag`，供打包脚本回写身份，不构建）/ `clean`（清理本地中间产物状态目录）/
    `version` / `help`
  - 测试：`test`
  - 格式化：`fmt [--check] [PATH]...`（默认递归扫描 workspace/包根下全部 `.vuna`，包含 `bench/`
    与全部测试夹具，跳过生成物 / 缓存目录；显式 PATH 可为文件或目录；文件头连续注释块中出现
    `-- fmt: ignore` 时跳过该文件；`--check` 只报告差异并以 1 退出；`VUNA_FMT_SHARDS` 控制进程分片）
  - 命令与 flag 以 `vuna help` 与用法文本为准。
- 环境变量：编译器与 native 运行时的键只在 `Compiler.Common.EnvVar` 闭合登记，工具 / 测试协议键
  在各自工具层登记；新增变量不自动进入子进程继承面。
- `elab <file|dir>`：单文件查该文件；目录递归扫描全部 `.vuna`（跳过 `.gitignore`/生成物/
  含 `case.toml` 的夹具子树），不按包成员或入口/模块筛选。每个文件按最近 manifest 与
  `lib/`/`apps/`/`tests/`/匿名位置选择依赖上下文与检查模式；`[export].modules` 只决定跨包
  import 可见性，不是 `elab` 检查面（编译链见 [architecture.md](architecture.md) 与
  [compiler.md](compiler.md)）。

## 包

根 `vuna.toml` 声明 workspace；包内 manifest 声明 `[dependencies]` 与 `[layers]`。无 manifest
的单文件只有 ad-hoc 上下文。`Prelude` / `Base` / `Test` 是三个默认包角色，由安装目录的
`lib/vuna/default-packages.toml` 映射到实际包目录（默认三件套）；默认提供者与
`[override.dependencies]` 的整套覆盖规则见 [architecture.md](architecture.md)。
`[export].modules` 只允许公开模块：模块路径含精确 `Internal` 段的内部模块不得列入。测试上下文
（`tests/`）不受 `[export].modules` 过滤，可直接导入测试作用域内的 `lib/` / `apps/` 内部模块。

## 开发与调试

- 开发：`nix develop` 提供上一版 `stage0-vuna`、native cc、gdb / perf 与格式化；本地开发循环
  的快速验证用 stage0 跑包内测试：`nix develop -c stage0-vuna test <包目录>`（不用 stage1 验证）。
  `scripts/dev/dev-loop.sh` 增量重建当前 `vuna` 后执行目标命令。devShell 会从根
  `budgets.toml` 导出项目内存预算（`VUNA_NATIVE_MEM_LIMIT_BYTES` / `VUNA_NATIVE_INHERIT`），
  门禁与自举链派生用同一份值。门禁命令与验证纪律见 [process.md](process.md)。
- 调试：
  - 运行时错误默认向 stderr 写首行 `vuna: runtime error: <原因>`（稳定契约），随后输出
    `  at <文件>:<行>:<列>`：可能失败的运行时调用取表达式位置，其余 trap 取所在定义的
    起点位置；路径相对化（模块根 / 包目录 / 入口目录）。不打印 Vuna 调用栈，调用栈交给
    标准工具。
  - `vuna build --debug` 是显式调试构建：native 额外发射 `.file` / `.loc` 到 `.s`，并让
    `build.sh` 用 `cc -g` 生成 DWARF 行表；普通构建不产 DWARF，`.s` 仍保持逐字节确定、
    只有相对路径，调试/普通构建的模块 cache 键互不混用。
  - 标准工具直接消费行表：`gdb`（按 `.vuna` 行断点 / 单步 / `bt`，在包/入口目录下运行或
    `directory <包目录>`）、`addr2line -e <bin> <pc>`、`perf record -g -- <bin>` /
    `perf report`（需要 `--debug` 产物定位到 `.vuna` 行；未 strip 产物保留符号）。

## 观测

`Compiler.Common.CompilerObs` 只保留语言语义层的 span / mark / counter，默认关闭：不写
trace / 日志、不保留事件数据，只保留轻量级别检查与 thunk 调用；打开（`VUNA_OBS=1..2`）写
Chrome Trace Event JSONL 到 `VUNA_OBS_FILE` 或 `${VUNA_OBS_DIR}/vuna-<pid>.jsonl`，用
Perfetto / `chrome://tracing` 直接打开。CPU / 内存分析交给 `perf` 等标准工具，不再维护自研
采样器或离线转换命令。

观测埋点属于长期设施，规则如下：

- 阶段 span / counter 使用稳定名称；新增或改名时同步使用方与文档，不在临时排查后删除既有阶段埋点。
- 默认关闭路径必须无文件写入、无消息求值、不保留数据；高频点（逐定义 / 逐调用）放在
  `minLevel >= 2`，热路径计数避免拼接字符串或构造重对象。
- 只提交有长期价值的阶段 / 归因埋点；临时 debug 打印、临时计数与一次性 profile 脚本不进仓库。
- 正式计时 / 性能门禁在未开启 `VUNA_OBS` / `VUNA_LOG` 的状态下运行；观测开销由显式开启的
  obs 构建单独承担。

## 测试

类型优先；类型保证不了的写测试。本地与开发循环用 stage0 跑测试：本地用
`nix develop -c stage0-vuna test <包目录>`；PR 的 `verify / stage1-test` 用 stage1 跑
`test --all`（流程见 [process.md](process.md)）。测试有两类一等形态，按隔离性、fixture
形状与运行开销选择，不做“临时 / 过渡语料”的区分：

- **module case**：所属包 `tests/**/*.vuna` 中导出的 `case_*`；同包共享 imports、声明与
  helper，一起进入该包 module-bundle 的一次构建，每个 case 只是函数调用，执行开销最低。
  适合纯函数、布局 / IR / codec、编译器内部不变量；本地可用 `--only` / `--case` 精确过滤。
- **manifest case**：目录含 `case.toml` 即一个 case，整棵子树是该 case 的夹具；单 case 与
  family（`tests/cases/<family>/case.toml`）同等支持。每个 case 有独立入口 / 期望 / 缓存
  与调度边界，适合多文件 fixture、源码检查 / 格式化 / 诊断文本或需要隔离编译配置的场景。

family manifest 位于 `tests/cases/<family>/case.toml`，只声明 `[case].name` 与
`[family].executor` / `entry` / `expected` 模板；成员是 `family/<member>/` 目录，`${case_name}`
按成员目录名展开。`elab` executor 在进程内检查源码，正例省略 `expected`，负例用
`expected` 模板指向文本片段清单（一行一个必须出现在诊断输出中的片段）；`fmt` executor 在
进程内格式化源码，断言幂等与 100 字节行宽，并在提供 `expected` 时逐字比对规范输出。同一包的
`elab` family 成员共享一次闭包扫描与接口探测（只预热夹具 import 闭包里缺失的模块接口），每个
成员只做增量检查；快照不适用时在同一进程内退回全量检查。

## 性能

`bench/` 既是手动基准也是 PR / 发布性能门禁的数据生产者：`verify / stage1-perf` 在同一
runner / job 内并行跑 main 分支 stage1 基线（push main 缓存，未命中按 base SHA 回退构建）与
PR stage1 的全量 obs 报告，`scripts/ci/check-bench-perf.sh` 对比确定性指标（含 GC / region /
owned 等普通指标）并渲染只含超过阈值变化、零 GC 状态变化与门禁错误的 Markdown 摘要（完整
JSON 留在日志 / artifact）；不再做跨 runner 计时对比（耗时只留在各 job 日志，真实生产耗时
由发布基线做同 job A/B）。release 发布基线用同一报告结构比较上一版发布（stage2）与本版
stage2，并附编译器自身分配审计（`--alloc-report`；上一版发布物与源码可用时按上一版
stage2 → 本版 stage2 对比，否则只报告本版）；完整逐用例数据只在 Release 资产 JSON。
基准用法、obs 字段与读数口径见 [bench/README.md](../bench/README.md)。本地用
`scripts/gate.sh bench DIR BASE_VUNA TARGET_VUNA` 复现性能门禁。`nix build .#src-vuna` 构建当前
源码的 `vuna`。

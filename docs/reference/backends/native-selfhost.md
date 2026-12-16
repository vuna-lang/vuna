# native 自举：怎么跑、读数在哪

本页只给 `vunac-native`（把编译器自身编到 native 的产物）的**操作口径**与读数位置：怎么构建、
怎么跑 conformance、去哪读尺寸与耗时。门禁清单与 scope 语义在
[../tooling/testing-gates.md](../tooling/testing-gates.md)「后端自举 conformance」；自举链与
`bootstrap.lock` 在 [../compiler/bootstrap.md](../compiler/bootstrap.md)；后端实现见 [native.md](native.md)
/ [native-runtime.md](native-runtime.md)。

## 两个层次

| 层次 | 判据 | 入口 |
| --- | --- | --- |
| 产物自举 | 编译器源码由同一套 DT 检查器与 codegen 编到 native，链接出自带运行时的二进制，能启动并执行编译器命令 | `nix build .#vunac-native` |
| conformance 自举 | 该二进制能自检整个 workspace，并在对拍 / 夹具上与引导编译器（`vunac-bootstrap`）给出相同结果 | `nix develop .#check-native -c bash checks/lib/backend-check.sh --compiler native` |

产物自举只证明「编译器能被 native 目标编出来并启动」；conformance 才证明「它能承担编译器的
工作」。自举锚点是 `bootstrap.lock` 固定的已发布 stage-3 编译器（`vunac-bootstrap`，stage 0）：
`checks.bootstrap-selfhost` 从 stage1 跑到 stage3，守 `stage2 == stage3`（二进制）；`.s` 文件集只做审计。

## 构建

- `vunac-native` 派生（`nix/build/compilers.nix`）：用 `vunac-bootstrap`（stage 0，`bootstrap.lock`
  固定的已发布编译器）把 `packages/compiler/vunac` 编到 native，产出 `bin/vunac`。
  `--target native` 在编译器进程内完成，产物只装二进制与身份文件；多个后端用
  `VUNA_EXEC_PATH` 组合（例如 parity 的 wasm 侧）。
- `build-id` 是编译器源码闭包身份，`cache-tag` 是二进制摘要（见
  [../compiler/cache.md](../compiler/cache.md)）。
- 编译器派生都不带 `base`：无 manifest 的单文件由调用方设 `VUNA_BASE`（runner 自己设），
  面向最终用户的 `vuna` 才按可执行文件相对布局安装 `base/`。
- 平台是 x86-64 Linux（SysV AMD64），静态链接、无 libc。构建期只需要 `cc` / `as` / `ld`；
  它们与 wasm 侧的 `wasm-tools` / `wasm-opt` 同属**构建期外部工具，不在编译器闭包内**。
- 同一 IR 的 `.s` 文件集逐字节确定；ELF 字节只保证行为（依赖链接工具版本）。

## 跑 conformance

```console
nix build .#vunac-native --out-link result-native
nix develop .#check-native -c bash checks/lib/backend-check.sh --compiler native --scope selfhost
nix develop .#check-native -c bash checks/lib/backend-check.sh --compiler native --scope selfhost-stress
nix develop .#check-native -c bash checks/lib/backend-check.sh --compiler native --scope parity --target native,wasm --jobs 8
nix develop .#check-native -c bash checks/lib/backend-check.sh --compiler native --scope cases --jobs 8
```

- `selfhost` 按成员逐包检查（进程隔离，`VUNA_BACKEND_SELFHOST_JOBS` 默认 1；单成员
  `VUNA_BACKEND_SELFHOST_TIMEOUT_SECS` 默认 1200 s，`0` = 不限）。
- `selfhost-stress` 是整仓**单进程**的成本读数：超时 / 无 json 记 skip，不阻塞。
- parity / cases 的单条命令仍是 `VUNA_BACKEND_TIMEOUT_SECS`（默认 240 s，`0` = 不限），超时按失败
  计。
- 已有二进制时可以直接跑 runner，不必经 devShell 的 `$VUNA_ALT_NATIVE`：

  ```console
  VUNA_ALT_NATIVE=<out>/bin/vunac \
    VUNA_EXEC_PATH=<wasm 插件目录> \
    bash checks/lib/backend-check.sh --compiler native --scope selfhost
  ```

## 读数在哪

- **尺寸与产物**：`self` 用例的读数取自上一版发布的 `artifacts.json`
  （Release 资产 `readings-<version>-vuna-artifacts-artifacts.json`）；
  `nix develop .#check -c bash bench/artifact.sh --target native --only self --check` 与它比较
  判定尺寸漂移。
- **逐成员冷 / 热耗时**：`nix develop .#check-native -c bash checks/lib/backend-check.sh --compiler native --scope selfhost`
  的 JSON 输出（每个成员一个独立空 `VUNA_PKG_STATE`，冷 = 第一次 `check --lib --app`、
  热 = 同一 store 的第二次；同时采集 native 侧 GC 形状）。不维护独立基线文件。

- **codegen 每步耗时**：`--target native` 在编译器进程内完成，
  `VUNA_OBS=1 vuna pack --no-compile --target native packages/compiler/vunac` 的
  `vuna.pass.native.*` 跨度就是每步耗时：

  ```console
  VUNA_OBS=1 vuna pack --no-compile --target native packages/compiler/vunac --out OUT
  vuna-dev obs summarize <VUNA_OBS_DIR>/vuna-*.jsonl
  ```

  `VUNA_OBS=1` 下每条 `vuna.pass.native.*` 是一段：19 次 pass 调用（18 个不同名字，
  `native.devirt` 跑两遍）之外，可达性收尾
  （`native.reach`）、形参区间不动点（`native.params`）、作用域校验（`native.validate`）、代码
  发射（`native.emit`）与入口装配（`native.init`）各占一段，份额能闭合到墙钟。校验缺省只跑
  首末两步；`VUNA_STAGE_CHECK=all` 打开全量（每步之后都跑 scoped 校验）。
- **内存与回收形状**：`VUNA_NATIVE_GC_LOG=1` 逐次打印 `live` / `gen`，以及归因用的 `span`
  （本次扫的栈字节）、`segs` / `mapped`、`objs`、`gcus`；`VUNA_NATIVE_MEM_LIMIT` 显式设成硬
  上限（整仓实验必须设，缺省会随 live 自动抬高）。开关语义见 [native-runtime.md](native-runtime.md)。
- **IR 稳定性 / 重放**：`VUNA_KEEP_PLUGIN_IR=1` 会把 `<out>/.vuna-ir-native` 载荷落盘，它是
  `checks.vuna-native-ir-stability` 的重放输入；native 的 pass 链也可以脱离整条编译命令单独
  重跑（`vuna-native-ir --after native.<pass> packages/compiler/vunac`，见
  [../tooling/index.md](../tooling/index.md)）。

读数口径的通用约定（冷 / 热、二进制身份核对、`VUNA_PKG_STATE` 隔离、跨机器只比比值）见
[../tooling/performance.md](../tooling/performance.md)。

## 运行前提与边界

- 多线程：`clone` + futex 与 STW GC 可用；宿主持有态按线程隔离（状态槽 / cleanup 链在线程块，
  路径等固定缓冲在每线程 scratch）；线程体仍是 `Eff []`，宿主效应族要在 worker 体内显式装
  handler（`runFsHost`，见 [../language/primitives.md](../language/primitives.md)）。
- 能力面：stdin 的 `readLine` / `readBytes` 支持（见 [native.md](native.md) 的宿主能力表），net
  不在支持面；入口行有 `UN_TargetEffectUnavailable` 告警（`entryCapabilityWarnings`）。
- oracle：没有独立的语义 oracle，跨后端差分靠 suite 与 wasm 交叉（gh#145）。

## 相关阅读

- 门禁清单、scope 表与运行方式：[../tooling/testing-gates.md](../tooling/testing-gates.md)
  「后端自举 conformance」
- 自举链、`bootstrap.lock` 与 fixed point：[../compiler/bootstrap.md](../compiler/bootstrap.md)
- 后端实现（IR 支持面、ABI、栈帧、优化 pass）：[native.md](native.md)
- 运行时（符号表、资源限制、两代 GC）：[native-runtime.md](native-runtime.md)
- 未关闭的缺陷与缺口：[GitHub issues](https://github.com/vuna-lang/vuna/issues)
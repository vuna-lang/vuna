# native 自举：怎么跑、读数在哪

本页只给 `src-vunac`（把编译器自身编到 native 的产物）的**操作口径**与读数位置：怎么构建、
怎么跑 conformance、去哪读尺寸与耗时。门禁清单与 scope 语义在
[../tooling/verify.md](../tooling/verify.md)「后端自举 conformance」；自举链与
`bootstrap.lock` 在 [../compiler/bootstrap.md](../compiler/bootstrap.md)；后端实现见 [native.md](native.md)
/ [native-runtime.md](native-runtime.md)。

## 两个层次

| 层次             | 判据                                                                                                | 入口                                                                               |
| ---------------- | --------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------- |
| 产物自举         | 编译器源码由同一套 DT 检查器与代码生成编到 native，链接出自带运行时的二进制，能启动并执行编译器命令 | `nix build .#src-vunac`                                                            |
| conformance 自举 | 该二进制能自检整个 workspace，并在对拍 / 夹具上与自举锚点（`release-vunac`）给出相同结果            | `nix develop .#check-native -c bash checks/lib/backend-check.sh --compiler native` |

产物自举只证明「编译器能被 native 目标编出来并启动」；conformance 才证明「它能承担编译器的
工作」。自举锚点（stage0）是 `bootstrap.lock` 固定的已发布 stage3 编译器（`release-vunac`）：
`checks.bootstrap-selfhost` 从 stage1 跑到 stage3，守 `stage2 == stage3`（二进制）；`.s` 文件集只做审计。

## 构建

- `src-vunac` 派生（`nix/build/compilers.nix`）：用 `release-vunac`（自举锚点，`bootstrap.lock`
  固定的已发布编译器）把 `packages/compiler/vunac` 编到 native，产出 `bin/vunac`。
  `--target native` 在编译器进程内完成，产物只装二进制与身份文件；多个后端用
  `VUNA_EXEC_PATH` 组合（例如 parity 的 wasm 侧）。
- `build-id` 是编译器源码闭包身份，`cache-tag` 是二进制摘要（见
  [../compiler/cache.md](../compiler/cache.md)）。
- 编译器的 vuna home 带 `lib/vuna/packages/{prelude,base}`：已安装布局直接从 home 找标准库；
  构建树里的 `.output/bin/vunac` 没有 home，由调用方设 `VUNA_BASE`（runner / dev-loop 自己设）。
- 平台是 x86-64 Linux（SysV AMD64），静态链接、无 libc。构建期只需要 `cc` / `as` / `ld`；
  它们与 wasm 侧的 `wasm-tools` / `wasm-opt` 同属**构建期外部工具，不在编译器闭包内**。
- 同一 IR 的 `.s` 文件集逐字节确定；ELF 字节只保证行为（依赖链接工具版本）。

## 跑 conformance

```console
nix build .#src-vunac --out-link result-native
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

- **尺寸**：`bench/artifact.sh --target native --only self --check` 与上一版 Release 的
  `readings-<version>-vuna-artifacts-artifacts.json` 比较。
- **逐成员冷 / 热耗时**：`checks/lib/backend-check.sh --compiler native --scope selfhost` 的
  JSON 输出（每成员独立空 `VUNA_PKG_STATE`，冷 / 热各一次）；不维护独立基线。
- **每步耗时**：`VUNA_OBS=1 vuna pack --no-compile --target native packages/compiler/vunac` 的
  `vuna.pass.native.*` 跨度（IR 级 19 次调用 = 18 个名字，`native.devirt` 两遍；另有
  reach / params / validate / emit / init 各一段；发射后按函数另有一组
  `native.peephole` / `native.dead-slots` / `native.regs` / `native.cleanup` …）。
  `VUNA_STAGE_CHECK=all` 打开 IR 步的全量校验。
- **GC 形状**：`VUNA_NATIVE_GC_LOG=1` 打印 `live` / `gen` / `span` / `segs` / `mapped` /
  `objs` / `gcus`；整仓实验必须设 `VUNA_NATIVE_MEM_LIMIT_BYTES`。
- **IR 稳定性**：`VUNA_KEEP_PLUGIN_IR=1` 把 `.vuna-ir-native` 落盘，作
  `checks.vuna-native-ir-stability` 的重放输入。

口径约定（冷 / 热、二进制身份、`VUNA_PKG_STATE` 隔离、跨机器只比比值）见
[../tooling/performance.md](../tooling/performance.md)。

## 运行前提与边界

- 多线程：`clone` + futex 与 STW GC 可用；宿主持有态按线程隔离（状态槽 / cleanup 链在线程块，
  路径等固定缓冲在每线程 scratch）；线程体仍是 `Eff []`，宿主效应族要在 worker 体内显式装
  handler（`runFsHost`，见 [../language/primitives.md](../language/primitives.md)）。
- 能力面：stdin 的 `readLine` / `readBytes` 支持（见 [native.md](native.md) 的宿主能力表），net
  不在支持面；入口行有 `UN_TargetEffectUnavailable` 告警（`entryCapabilityWarnings`）。
- oracle：没有独立的语义 oracle，跨后端差分靠 suite 与 wasm 交叉（gh#145）。

## 相关阅读

- 门禁清单、scope 表与运行方式：[../tooling/verify.md](../tooling/verify.md)
  「后端自举 conformance」
- 自举链、`bootstrap.lock` 与 fixed point：[../compiler/bootstrap.md](../compiler/bootstrap.md)
- 后端实现（IR 支持面、ABI、栈帧、优化 pass）：[native.md](native.md)
- 运行时（符号表、资源限制、两代 GC）：[native-runtime.md](native-runtime.md)
- 未关闭的缺陷与缺口：[GitHub issues](https://github.com/vuna-lang/vuna/issues)

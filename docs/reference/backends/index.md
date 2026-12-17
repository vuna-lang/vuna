# 后端参考

本目录覆盖两个后端：native（x86-64 Linux，进程内）与 wasm（浏览器 / 边缘插件）。
每个后端只消费 `vuna-ir`，IR 的形状与运行时符号契约在
[../compiler/ir.md](../compiler/ir.md)；编译链与 Lowering 决策在
[../compiler/pipeline.md](../compiler/pipeline.md)。

## 页面

| 页                                       | 覆盖什么                                                                                                            |
| ---------------------------------------- | ------------------------------------------------------------------------------------------------------------------- |
| [native.md](native.md)                   | x86-64 汇编产物、值表示与 ABI、栈帧、尾调用与内联 / 特化、IR 支持面、直接风格效应与库机器回退                       |
| [native-runtime.md](native-runtime.md)   | native 运行时符号、资源限制、两代 GC、对象表示与 List 桥接；平台层（syscall / 内核布局）作为一节                    |
| [native-selfhost.md](native-selfhost.md) | `src-vunac` 怎么构建、conformance 怎么跑、读数在哪里                                                                |
| [wasm.md](wasm.md)                       | WAT 产物与 `wasm-tools` / `wasm-opt` 工具链、WasmGC 表示、IR 支持面、运行时符号、能力矩阵、引擎与宿主分层、插件形态 |

## 分工

- **native** 是唯一产品后端：`--target native` 在编译器进程内完成，随编译器进入编译器闭包
  （`packages/compiler/vunac-native`，在编译器闭包内）。
- **wasm** 是独立进程插件（`vuna-target-wasm`），不在编译器闭包内，不自举，只作为产品产物与
  native 的语义对拍目标。
- 两个后端共享同一个 IR 契约与 `Ir.TailMark` / `Ir.Kinds` 等共享部分；ANF（仅 wasm 链）与
  `Ir.Simplify`（仅 native 链）各归本链。发射指令、运行时实现与能力上限各自负责。未实现的
  运行时符号在 IR 校验阶段拒绝（`CG_RuntimeSymbolUnsupported`），不做运行期 trap 兜底。
- 语义一致性由 suite 的 `pure-cross` 分类对拍（native ↔ wasm），后端机制用例分别在
  `packages/compiler/vunac/tests/cases/105*_native_*/case.toml` 与 `106_wasm_*`。差异只在
  各自页的「已知边界」里登记。

## 相关阅读

- IR 数据模型与运行时契约：[../compiler/ir.md](../compiler/ir.md)
- 编译链与输出模型的选择：[../compiler/pipeline.md](../compiler/pipeline.md)
- 后端插件协议（`--ir` / `--out` / `--diag`）：[../tooling/cli.md](../tooling/cli.md)
- 后端基准与读数口径：[../tooling/performance.md](../tooling/performance.md)

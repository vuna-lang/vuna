# 后端参考

本目录覆盖四个后端：OCaml（参考实现与自举宿主）、wasm（浏览器 / 边缘插件）、native
（x86-64 Linux 进程内后端）与 LLVM（实验性、进程外插件）。每个后端只消费 `vuna-ir`，IR 的形状与运行时符号契约在
[../compiler/ir.md](../compiler/ir.md)；编译链与 Lowering 决策在
[../compiler/pipeline.md](../compiler/pipeline.md)。

## 页面

| 页 | 覆盖什么 |
| --- | --- |
| [ocaml.md](ocaml.md) | IR→OCaml 文本、逐模块 split 输出模型、生成的 runtime、`Driver.SplitGen` / `Target.Ocaml.*` 入口、与 native / wasm 的分工 |
| [wasm.md](wasm.md) | WAT 产物与 `wasm-tools` / `wasm-opt` 工具链、WasmGC 表示、IR 支持面、运行时符号、能力矩阵、引擎与宿主分层、插件形态 |
| [native.md](native.md) | x86-64 汇编产物、值表示与 ABI、栈帧、尾调用与内联 / 特化、IR 支持面、直接风格效应与库机器回退 |
| [llvm.md](llvm.md) | 文本 LLVM IR 产物、C 运行期、值表示、当前能力矩阵与拒绝面；`clang` 构建期工具链 |
| [native-runtime.md](native-runtime.md) | native 运行时符号、资源限制、两代 GC、对象表示与 List 桥接；平台层（syscall / 内核布局）作为一节 |
| [native-selfhost.md](native-selfhost.md) | `vunac-native` 怎么构建、conformance 怎么跑、读数在哪里 |

## 分工

- **OCaml** 是语义参考实现，也是自举链的宿主（`seed-ocaml/` 用它写出编译器自身）。
- **native** 是第二个产品后端：`--target native` 在编译器进程内完成，随编译器进 TCB
  （`seed-native/`）。
- **wasm** 是独立进程插件（`vuna-target-wasm`），不进 seed，不自举，只作为产品产物与三端
  语义对拍的目标。
- **LLVM** 是实验性进程外插件（`vuna-target-llvm`）：只发文本 LLVM IR，`clang` 汇编链接；
  不进 seed / TCB、默认不安装、不进默认矩阵，能力面见 [llvm.md](llvm.md)。
- 三个后端共享同一个 IR 契约与 `Ir.TailMark` / `Ir.Simplify` 等共享 pass；发射指令、运行时
  实现与能力上限各自负责。未实现的运行时符号在 IR 校验阶段拒绝（`WasmUnsupported` /
  `NativeUnsupported`），不做运行期 trap 兜底。
- 三端语义一致性由 suite 的 `pure-cross` 分类对拍（OCaml 是 oracle），后端机制用例分别在
  `packages/vunac/test/cases/105*_native_*/case.toml` 与 `106_wasm_backend`。差异只在
  各自页的「已知边界」里登记。

## 相关阅读

- IR 数据模型与运行时契约：[../compiler/ir.md](../compiler/ir.md)
- 编译链与输出模型的选择：[../compiler/pipeline.md](../compiler/pipeline.md)
- 后端插件协议（`--ir` / `--out` / `--diag`）：[../tooling/cli.md](../tooling/cli.md)
- 后端基准与读数口径：[../tooling/performance.md](../tooling/performance.md)
# LLVM 后端（实验性）

`--target llvm` 把擦除后的 IR 发成**文本 LLVM IR**（`main.ll`）并附一份 C 运行期
（`runtime.c`），由编译器生成的 `build.sh` 调用 `clang -Wno-override-module -O2` 汇编链接成 `<out>/bin/<name>`。
后端是独立进程插件 `vuna-target-llvm`，协议与 wasm 相同（`--ir` / `--out` / `--diag` /
`--files` / `--print`）。

> 定位：**实验性、进程外、不进 TCB**。不在 `seed-ocaml/` / `seed-native/` 闭包内，默认不随
> `vuna` 捆绑包安装，也不在默认后端矩阵里跑；能力面以本页为准，超出部分在编译期拒绝
> （`CG_RuntimeSymbolUnsupported` / `LlvmUnsupported`），不做运行期 trap 兜底。

## 产物与工具链

| 产物 | 内容 |
| --- | --- |
| `main.ll` | 程序定义、CAF 初始化、lambda 代码函数、入口 `main`；只使用 opaque pointer |
| `runtime.c` | 契约符号的 C 实现（Int / Nat / Bool / String / List 桥接 / Array / 闭包辅助） |
| `build.sh` | `clang -Wno-override-module -O2 -o bin/<name> main.ll runtime.c` |

`clang` / `llc` / `opt` 是**构建期工具**，与 wasm 的 `wasm-tools` 同层：不进 seed、不进
产品 bundle。仓库内用 `nix develop .#llvm` 或 `nix build .#vunac-ocaml-with-llvm` 获得。

## 数据表示

与 OCaml / native 契约一致，全部值用 `i64` 承载：

| 值 | 表示 |
| --- | --- |
| `Int` / `Nat` / `Bool` | 63-bit 打标整数 `(n << 1) | 1`；`Bool` false = 1、true = 3 |
| `String` | 指向 `[i64 len][bytes…]` 的指针 |
| 变体 | `[i64 tag][字段…]` 堆块（tag 是声明序，未打标） |
| record | `[字段…]` 堆块（无 tag） |
| 元组 | 单构造子、按变体布局处理（tag 0） |
| 闭包 | `[i64 code][捕获…]`；`code` 类型 `i64 (i64 env, i64 arg)` |
| `Float` | 暂未实现 |

CAF（零参定义）按 SCC 顺序在 `vuna_init` 里求值后写入 `@caf_<n>`，入口 `main` 先初始化
再求值入口展示表达式。闭包捕获当前作用域的全部可见 binder（不做自由变量裁剪），
`-O2` 由 LLVM 决定寄存器分配。

## 能力矩阵（当前）

| IR 节点 / 符号 | 状态 |
| --- | --- |
| `IrVar` / `IrInt` / `IrBool` / `IrStr` / `IrCast` / `IrLet` / `IrIf` | 支持 |
| `IrGlobal` / `IrLam` / `IrApp` / `IrTail` | 支持（统一闭包调用；CAF 初始化） |
| `IrCase` / `IrNatCase` / `IrCtor` / `IrProj` / `IrRecUpd` | 支持 |
| `IrConcatMany` / `IrEffThunk` | 支持 |
| `IrRt` / `IrRtApp`（纯子集） | 支持；未实现符号编译期拒绝 |
| Int / Nat / Bool / String 算术、位运算、比较、`show*`、`assert` / `fail` / `todo` | 支持 |
| List 桥接 `strUnpack` / `strPack` / `strConcatMany` / `arrayFromList` / `arrayToList` | 支持 |
| Array（length / get / set / insert / remove / make；函数式复制语义） | 支持 |
| 可变单元（`@vuna@prim_mref*`） | 支持 |
| `Float` | **未实现**（编译期拒绝） |
| Effect handler / CPS 机器 / 宿主副作用（Console / Fs / Env / Process / Clock） | **未实现**（入口为动作或引用 `prim_effect*` 时拒绝） |
| 观测 / 线程 / Vec / Region / log | **未实现**（编译期拒绝） |

`main` 必须是普通值入口（`Eff []` 之外的 action 入口暂不支持）；入口展示只接受内建
`show*`，自定义 `Show` 与其他后端一样在生成期拒绝。

## 已知边界

- 运行期是 `malloc` 分配、**不回收**（实验期）；长跑程序会泄漏，GC 与内存上限不在本页承诺内。
- 不承诺与 native / wasm 的逐字节产物一致，也不参与 `pure-cross` 矩阵；对拍在本地用
  `pure_cross` 夹具手工跑，未通过的夹具按符号/特性归类后显式拒绝。
- `build.sh` 固定 `clang -O2`；`clang` 不在 `PATH` 时构建失败（与 wasm 缺 `wasm-tools` 同口径）。

## 相关阅读

- IR 形状与运行时契约：[../compiler/ir.md](../compiler/ir.md)
- 后端插件协议：[../tooling/cli.md](../tooling/cli.md)
- 与另外两个后端的分工：[index.md](index.md)
# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## 0.1.0-alpha.38 之后

- 完成标准效应源码迁移：console/clock/fs/env 声明迁入隐式 Prelude，全仓调用点与 handler 子句改用无前缀新操作名与零参 `() -> R` 写法，删除 `Base.Effect.*` 中旧操作名包装（`consolePrint` / `clockNow` / `envGetEnv` / `fsReadFile` 等）与旧公开默认/错误收口实现。零参操作目前暂保留裸结果声明（`now : Int` 等），切到 `() -> R` 前需先修复 Unit 形参效应操作的 handler/direct lowering 运行时错位缺陷。移除条件：alpha.38 锚点已 pin 且编译器运行时固定注入 Base 兼容宿主模块。验收：源码无旧操作名包装与公开默认实现，入口标准效应 smoke 通过。

## 0.1.0-alpha.36 之后

- 删除 alpha.35 锚点兼容的 Base 公开实现面：`Base.Effect.Io` 过渡包装、`Base.Effect.*` 公开的 `*Default` / `runFsError` / `runProcessError` / `fsErrorDefault` / `processErrorDefault`、`Base.Effect.Kernel` 公开导出及 `EffSig` / `bracket` / `finally` / `discardLinFun` / `AbortOp`；把 `io` 收编为编译器内部效应标记并删除源码 `effect io`。移除条件：新编译器入口与契约已改用编译器注入的内部运行时实现（`Base.Effect.*.Vuna__*`）。验收：源码无上述公开引用与 `effect io` / `IoOp`，新编译器仍能检查与运行全仓，默认与 fs/process 失败路径 smoke 通过。
- 删除编译器对源码 `export effect io` 的过渡兼容（io 标记展开、io 导出名改写、Loader 对 `DEffect io` 的导出表特判）。移除条件：Prelude 不再声明 `effect io`，由编译器内部注入 io 标记。验收：源码无 `effect io` / `IoOp`，新编译器仍能检查与运行全仓。
- 删除编译器对旧标准效应声明路径的兼容回退（`LangItem.legacyContractSpec` 中 `Base.Effect.{Console,Clock,Env,Fs}` 标签路径，以及按旧 `Base.Effect.*` 模块解析默认实现目标的路径）。移除条件：源码标准效应声明已迁到最终归属模块（console/clock/fs/env 入 Prelude，process/stdin/tty 留 Base）且中转锚点已 pin。验收：源码无旧效应声明路径，编译器按效应声明所在模块动态解析默认实现，全仓 `elab` 与入口标准效应 smoke 通过。
- 删除 Prelude 核心上移后的 Base 迁移桥：`Base.Data.Maybe` / `Maybe`、`Base.Data.Result`（含暂留的 `step`，待元组族迁入 Prelude 后一并上移）、`Base.Data.Nat`、`Base.Data.String`、`Base.Data.Int`、`Base.Data.Bool`、`Base.Data.Unit` 与 `Base.Class.{Eq,Ord,Monoid,Convert,Enumerate,Foldable,Hashable,Traversable}` 的重导出桥接模块。移除条件：元组族迁入 Prelude 且全仓 import 已切到公开 Prelude 模块。验收：源码无上述 Base 旧路径 import，`vuna elab .` 通过。

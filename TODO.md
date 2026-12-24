# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## 0.1.0-alpha.38 之后

- 删除 Base.Effect.* 旧公开实现面与过渡宿主：`Base.Effect.Io`、公开 `*Default` / `runFsError` / `runProcessError` / `fsErrorDefault` / `processErrorDefault`，以及 `Base.Effect.Kernel` 公开导出与 `EffSig` / `bracket` / `finally` / `discardLinFun` / `AbortOp`。移除条件：入口与标准效应默认实现完全由编译器内部运行时提供，源码标准效应声明迁入最终归属模块。验收：全仓无上述公开引用，标准效应与失败路径 smoke 通过。
- 删除编译器对源码 `effect io` 的过渡兼容（io 标记展开、导出名改写与导出表特判）。移除条件：源码不再声明 `effect io`，由编译器内部注入标记。验收：源码无 `effect io` / `IoOp`，全仓 `vuna elab .` 通过。
- 删除旧标准效应契约路径回退（`LangItem.legacyContractSpec` 的 `Base.Effect.{Console,Clock,Env,Fs}` 路径）。移除条件：console/clock/fs/env 声明位于隐式 Prelude，process/stdin/tty 位于 Base。验收：契约解析无旧路径，入口标准效应 smoke 通过。
- 删除 Base → Prelude 重导出桥：`Base.Data.Maybe` / `Result` / `Nat` / `String` / `Int` / `Bool` / `Unit` 与 `Base.Class.{Eq,Ord,Monoid,Convert,Enumerate,Foldable,Hashable,Traversable}`。移除条件：元组族与 `Result.step` 迁入 Prelude，全仓 import 已切到公开 Prelude 模块。验收：源码无上述 Base 旧路径 import，`vuna elab .` 通过。

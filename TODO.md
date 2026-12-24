# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## 0.1.0-alpha.38 之后

- 删除 `Base.Effect.Kernel` 公开导出与过渡包装：`EffSig` / `sigFn` / `sigOf` / `performEffect` / `handleEffect` / `bracket` / `finally` / `discardLinFun` / `AbortOp`，并移除编译器的旧 `Base.Effect.Kernel.handleEffect` 兼容名。移除条件：Test 内部效应协议、可变作用域（MutRef/Array/MutDynArray）与 bench 调用方改用编译器内部运行时或公开面。验收：全仓无 `Base.Effect.Kernel` 引用，test / 可变作用域 / bracket 最小运行通过。
- 删除 Base → Prelude 重导出桥：`Base.Data.Maybe` / `Result` / `Nat` / `String` / `Int` / `Bool` / `Unit` 与 `Base.Class.{Eq,Ord,Monoid,Convert,Enumerate,Foldable,Hashable,Traversable}`。移除条件：元组族与 `Result.step` 迁入 Prelude，全仓 import 已切到公开 Prelude 模块。验收：源码无上述 Base 旧路径 import，`vuna elab .` 通过。

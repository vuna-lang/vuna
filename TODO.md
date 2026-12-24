# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## 0.1.0-alpha.38 之后

- 删除 Base → Prelude 重导出桥：`Base.Data.Maybe` / `Result` / `Nat` / `String` / `Int` / `Bool` / `Unit` 与 `Base.Class.{Eq,Ord,Monoid,Convert,Enumerate,Foldable,Hashable,Traversable}`。移除条件：元组族与 `Result.step` 迁入 Prelude，全仓 import 已切到公开 Prelude 模块。验收：源码无上述 Base 旧路径 import，`vuna elab .` 通过。

## 0.1.0-alpha.42 之后

- 删除旧锚点 Test 公开兼容壳：`Test.Host` / `Test.RealHost`、`Driver.runWith` / `runWithOn` 的 host 解释器占位参数与旧类型引用。移除条件：alpha.42 锚点已 pin，vuna 应用与 test 源码全部改用 `TestEnv` 直接宿主操作。验收：Test 包不再导出 Host/RealHost，全仓 `vuna elab .` 与最小 case 运行通过。

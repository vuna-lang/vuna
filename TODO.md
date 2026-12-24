# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## 0.1.1-alpha.1 之后

- 删除 `Prelude.Internal.Prim` 的旧锚点兼容声明 `LinFun`：`LinFun` / `discardLinFun` 的编译器支持与 bench 用例已删除，仅保留 `export axiom LinFun : Type -> Type -> Type` 供 rc.2 stage0 的公开契约检查。移除条件：0.1.1-alpha.1 锚点已 pin，stage0 不再检查 `Prelude.LinFun`。验收：全仓无 `LinFun` / `linFun` / `ILinFun` / `IFun1` / `discardLinFun` 引用，`scripts/gate.sh local` 通过。

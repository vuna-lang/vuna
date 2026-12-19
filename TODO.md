# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## 0.1.0-alpha.15

- [ ] 完成 #1157 剩余 direct-style 迁移与旧路径删除：迁移 `Base.Effect.*` / `Base.Container.Mut*` / `Base.Obs`、`Test.Engine` / `Test.Session`、`Test.App.Pipeline.Action` 与零参效应函数；删除旧 `Eff` 签名、`do`-for-Eff、`runPure` / `runX*` 样板及 `Base.Effect.Kernel` 之外的旧式 handler 调用路径。验收：`rg` 清零清单与 #1157 对齐，fixed point 与 smoke 通过。

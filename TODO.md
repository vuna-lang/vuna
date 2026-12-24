# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## 0.1.0-alpha.35 之后

- 把 `Base.Effect.Io` 的宿主原语包装移入 `Prelude.Io` 并删除 `Base.Effect.Io` 与 `Base.Effect.HostOutcome` 重导出 shim（`HostResult` / `HostRead` 类型与编译器契约路径已切到 `Prelude.Io`，需新锚点运行新契约）。验收：Prelude 持有全部宿主原语声明，`rg` 无 `Base.Effect.Io|Base.Effect.HostOutcome`，`scripts/gate.sh local` 通过。

# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## 0.1.0-alpha.33 之后

- 迁移 `Base.Effect.Fs.runFsIn` 调用方（`StateDir.pkgDirWritableEff`），删除该局部收口包装，改为显式默认 handler / 错误 handler 组合。验收：`rg` 无 `runFsIn`，`scripts/gate.sh local` 通过。
- 把 `io` 原语实现层移入 Prelude 并删除 `Base.Effect.Io` 与 `Base.Effect.HostOutcome` 过渡类型位置（需要新锚点能解析 Prelude 内 `HostResult` 契约）。验收：Prelude 持有全部宿主原语声明，Base 不再导出原语实现模块。

## 0.1.0-alpha.34 之后

- 删除旧失败收口别名 `Base.Effect.Fs.runFsErrorHost` / `Base.Effect.Process.runProcessErrorHost`（编译器契约已切到 `fsErrorDefault` / `processErrorDefault`）。验收：`rg` 无旧名，`scripts/gate.sh local` 通过。

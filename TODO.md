# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## 0.1.0-alpha.33 之后

- 删除旧锚点契约兼容导出：`Base.Effect.*` 的 `runXxxHost` 别名（`consoleDefault` 等新默认 handler 已由新编译器使用）；`Base.Effect.Kernel` 的 `EffTagged` / `performEffectTagged` / `handleEffectTagged` 占位（实例 tag 机制已从编译器与语法删除）。验收：`rg` 无这些导出，`scripts/gate.sh local` 通过。
- 把 `io` 原语实现层移入 Prelude 并删除 `Base.Effect.Io` 与 `Base.Effect.HostOutcome` 过渡类型位置（需要新锚点能解析 Prelude 内 `HostResult` 契约）。验收：Prelude 持有全部宿主原语声明，Base 不再导出原语实现模块。

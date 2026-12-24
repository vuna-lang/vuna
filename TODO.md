# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## 0.1.0-alpha.35 之后

- 把规范结果类型名改为 `IoResult` / `IoRead`，删除 `Base.Effect.HostOutcome` 重导出 shim 与旧名兼容候选；把源码里的 `@vuna@host@*` 原语名切到 `@vuna@io@*`（新锚点已支持旧名别名过渡）。验收：`Prelude.Io` 持有 `IoResult` / `IoRead`，`rg` 无 `Base.Effect.HostOutcome|HostResult|HostRead|@vuna@host@`，`scripts/gate.sh local` 通过。
- 把 `Base.Effect.Io` 的 io 原语包装收敛/迁移，并删除过渡模块；后续把 `io` 从源码 `effect` / Op 族收编为编译器内部效应标记。验收：用户面只保留标准效应默认 handler 与 handler，`io` 不生成 Op 族。

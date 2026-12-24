# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## 0.1.0-alpha.36 之后

- 删除 alpha.35 锚点兼容的 Base 公开实现面：`Base.Effect.Io` 过渡包装、`Base.Effect.*` 公开的 `*Default` / `runFsError` / `runProcessError` / `fsErrorDefault` / `processErrorDefault`、`Base.Effect.Kernel` 公开导出及 `EffSig` / `bracket` / `finally` / `discardLinFun` / `AbortOp`；把 `io` 收编为编译器内部效应标记并删除源码 `effect io`。移除条件：新编译器入口与契约已改用编译器注入的内部运行时实现（`Base.Effect.*.Vuna__*`）。验收：源码无上述公开引用与 `effect io` / `IoOp`，新编译器仍能检查与运行全仓，默认与 fs/process 失败路径 smoke 通过。
- 删除编译器对源码 `export effect io` 的过渡兼容（io 标记展开、io 导出名改写、Loader 对 `DEffect io` 的导出表特判）。移除条件：Prelude 不再声明 `effect io`，由编译器内部注入 io 标记。验收：源码无 `effect io` / `IoOp`，新编译器仍能检查与运行全仓。

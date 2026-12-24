# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## 0.1.0-alpha.35 之后

- 把 `Base.Effect.Io` 的 io 原语包装收敛/迁移并删除过渡模块；把 `io` 从源码 `effect` / `IoOp` 族收编为编译器内部效应标记。验收：Prelude 不生成 `IoOp` Op 族，用户面只保留标准效应默认 handler 与 handler。

## 0.1.0-alpha.36 之后

- 删除编译器对源码 `export effect io` 的过渡兼容（io 标记展开、io 导出名改写、Loader 对 `DEffect io` 的导出表特判）。移除条件：Prelude 不再声明 `effect io`，由编译器内部注入 io 标记。验收：源码无 `effect io` / `IoOp`，新编译器仍能检查与运行全仓。

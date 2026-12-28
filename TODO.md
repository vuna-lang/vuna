# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。
与版本或锚点绑定的兼容语料也在此登记（目的、后续去向、移除或改写条件）。

## v0.1.1-alpha.12

- `Base.Container.Borrow` / 容器元素借用（`MutArray` / `MutDynArray` / `Arena` 的
  `withBorrowAt` / `inoutAt`）的非直接调用仍走库级 `@vuna@Cell` / `st` 回退实现；新编译器
  把直接调用降为 owner block 原地借用、`mut_read_copy`、`dyn_elem_load` /
  `dyn_elem_store_free`。间接调用（函数值 / 局部别名 / 高阶传递）与直接 lowering 的视图
  表示尚未统一，需确认并收敛非直接路径的 fallback 契约（允许版本：`v0.1.1-alpha.12`；
  移除条件：间接调用测试覆盖 owner/元素借用的读写与归还且与直接路径一致；验收：
  `scripts/gate.sh local`、`vuna test packages/compiler` 与自举链通过）。

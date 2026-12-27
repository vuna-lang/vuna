# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。
与版本或锚点绑定的兼容语料也在此登记（目的、后续去向、移除或改写条件）。

## v0.1.1-alpha.12

- `Base.Container.Borrow` / `Ref` 及容器 `withBorrowAt` / `inoutAt` 保留旧锚点兼容的库级
  回退实现：当前锚点（`v0.1.1-alpha.11`）尚不识别新 contract 时通过 `@vuna@Cell` / `st`
  作用域原语执行等价语义；新编译器将直接调用降为 owner block 原地借用、`mut_read_copy`、
  `dyn_elem_load` / `dyn_elem_store_free`。待发布并钉住包含 Borrow/Ref lowering 的新锚点后，
  确认非直接调用路径的 fallback 契约并收敛旧锚点专用分支（允许版本：`v0.1.1-alpha.12`；
  移除条件：新锚点钉住且 `scripts/gate.sh local`、`vuna test packages/compiler` 与自举链通过、
  库与测试不再依赖旧锚点的 `@vuna@Cell` fallback 行为；验收：stage0 全仓检查与
  stage1/stage2 构建通过且自举 fixed point 保持一致）。
- 编译器源码直接采用 `Borrow` / `Ref` 待新锚点：stage1 构建仍用旧锚点随包 Base，尚无
  `Base.Container.Borrow` / `Ref` 模块；已先在 `Lowering.Context` 采用旧锚点可用、由新编译器
  降为 owned 缓冲区的 `MutDynArray`（单遍收集并缓存程序级布局族名）。新锚点钉住后，再把编译器
  源码热点（如 SHA-256 状态、布局/缓存遍历）迁移到 `Borrow` / `Ref` / `Mut` 并做前后性能验收
  （允许版本：`v0.1.1-alpha.12`；移除条件：新锚点含 `Borrow` / `Ref` 模块与 lowering；
  验收：`scripts/gate.sh local`、编译器源码测试与性能基准前后对比无回退）。

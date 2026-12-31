# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。
与版本或锚点绑定的兼容语料也在此登记（目的、后续去向、移除或改写条件）。

## v0.1.1-alpha.18

- `#1158` 阶段 1 已落地 `linear effect` / `linear ctl` 语法、flow 元数据、行检查与 IR 行透传，
  但默认包 `Prelude` / `Base` 的标准 effect 仍以旧 `ctl` 声明，`Loader/Load.vuna` 的默认
  handler 模板仍生成 `ctl` 子句：当前锚点（`v0.1.1-alpha.18`）不支持新语法，提前改写会使
  stage0 无法编译默认包（硬不变量 1/7）。移除条件：锚点钉住支持 `linear effect` 的版本后，
  审计并把 tail-resumptive 的标准 effect（`console` / `clock` / `env` / `fs` 与
  `process` / `stdin` / `tty`）迁移为 `export linear effect ... fun ...`，同步默认 handler
  模板并验证线性行检查；含 aborting / 不恢复操作的 effect 保持非线性或按需拆分。
  （允许版本：`v0.1.1-alpha.18`；验收：`stage0-vuna elab packages/compiler`、
  `stage0-vuna test packages/compiler` 与 `scripts/gate.sh local`）。

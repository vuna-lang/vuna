# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。
与版本或锚点绑定的兼容语料也在此登记（目的、后续去向、移除或改写条件）。

## v0.1.1-alpha.19

- `#1158` 阶段 1 已落地 `linear effect` / `linear ctl` 语法、flow 元数据、行检查与 IR 行透传；
  `v0.1.1-alpha.18` 锚点已支持新语法，但其内置默认 handler 模板仍按旧 `ctl` 子句生成，提前把
  默认包 `Prelude` / `Base` 的标准 effect 改写为 `linear effect` + `fun` 会使 stage0 无法编译
  默认包（硬不变量 1/7）。`Loader/Load.vuna` 的默认 handler 模板已改为按 effect 声明的 op kind
  生成匹配子句，待锚点钉住包含该改造的版本后，审计并把 tail-resumptive 的标准 effect
  （`console` / `clock` / `env` / `fs` / `stdin` / `tty`）迁移为 `export linear effect ... fun ...`；
  含不恢复续延操作的 `process`（`selfExit`）保持普通 `effect`。移除条件：锚点升级后完成迁移并
  验证线性行检查。（允许版本：`v0.1.1-alpha.19`；验收：`stage0-vuna elab packages/compiler`、
  `stage0-vuna test packages/compiler` 与 `scripts/gate.sh local`）。

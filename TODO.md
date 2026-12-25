# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## v0.1.1-alpha.2

- `Base.Effect.MutOp` 源码保留旧 `MutOp` 数据族 / `mut` 别名，仅用于 stage0 锚点检查
  `LiMutOpName` contract；新编译器进入模块表前丢弃并用 `EffectLabelOnly` 元数据替换。
  允许版本：v0.1.1-alpha.2；移除条件：发布并钉住不再要求该源码声明的锚点（下一条
  `scripts/release/pin-bootstrap.sh`）；验收：删除这三个源码声明后 `scripts/gate.sh pr`
  通过。

## v0.1.1-alpha.4

- 编译器为 `st` 迁移保留旧 `mut` 原语（`@vuna@prim_mref*` / `@vuna@prim_dyn*` 旧签名）、
  旧 `@vuna@scope@mut*` helper 与 `LiMutOpName` 契约 fallback；新 `st` 原语与 `st` helper
  先行落地，供下一跳锚点检查迁移后的 Base。允许版本：v0.1.1-alpha.4；移除条件：发布并钉住
  包含 `st` / `@vuna@scope@st` 的锚点后，迁移 Base / compiler / test / vuna apps 并删除旧
  `mut` 路径与 `Base.Effect.MutOp` / `Base.Container.Scope`；验收：删除旧路径后 `scripts/gate.sh pr`
  通过。
- `EListLit` 字面量在 check 位找不到结构族或 `Collection` 实例时回落到旧 List 展开，infer 位
  仍默认 List，供旧锚点检查和 List 公共面迁移前的源码使用。允许版本：v0.1.1-alpha.4；移除条件：
  发布并钉住新锚点后完成 #1676 的 List 公共面收缩与源码目标类型标注，删除回落分支并把字面量改为
  必须由目标类型定向解析；验收：删除回落后 `scripts/gate.sh local` 通过，无目标类型的字面量
  报类型错误。

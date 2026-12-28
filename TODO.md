# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。
与版本或锚点绑定的兼容语料也在此登记（目的、后续去向、移除或改写条件）。

## v0.1.1-alpha.16

- `Base.Effect.St` 保留显式 `export effect st (s : Region)` 与 `Loader.Effects.markBaseStDecls`
  兼容壳：当前锚点（`v0.1.1-alpha.15`）的内建 `st` 注入仍是裸 `s : Type`（二进制已固定，
  不随源码更新），需要源码显式声明供旧锚点跳过注入；新编译器把该声明归为 `EffectLabelOnly`。
  移除条件：锚点钉住包含本改动的版本（`v0.1.1-alpha.16`）后，从 `Base.Effect.St`
  删除显式 `effect st (s : Region)` 声明并删除 `markBaseStDecls` 转换（保留编译器注入的
  Region 参数 label-only st）。（允许版本：`v0.1.1-alpha.16`；验收：`scripts/gate.sh local`、
  `stage0-vuna test packages/compiler` 与自举固定点通过）。

## v0.1.1-alpha.13

- `Base.Container.Borrow` / `MutArray` / `MutDynArray` / `Arena` 的 Borrow 契约定义仍保留
  `prim_effectPerformId` 同签名体壳：当前锚点（`v0.1.1-alpha.12`）尚无契约声明语法，需要有体
  定义；当前编译器按 `Common.Intrinsics` 元数据把这些定义识别为契约并排除出运行时定义。
  移除条件：锚点钉住支持无体契约声明语法的版本后删除体壳（允许版本：`v0.1.1-alpha.13`；
  验收：`scripts/gate.sh local`、`vuna test packages/compiler` 与自举固定点通过）。

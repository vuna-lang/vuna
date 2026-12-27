# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。
与版本或锚点绑定的兼容语料也在此登记（目的、后续去向、移除或改写条件）。

## v0.1.1-alpha.11

- `Base.Container.Mut` 仅为旧锚点契约桥接：`Mut` 已迁到 `Base.Mut`，旧 stage0 仍按
  `Base.Container.Mut` 解析 `Mut.update/new/read` 契约；待发布并钉住新锚点后删除桥接模块、
  `packages/base/vuna.toml` 导出表条目与源码里的 `BOOTSTRAP-TODO`（允许版本：`v0.1.1-alpha.11`；
  移除条件：新锚点钉住且旧编译器不再加载当前 Base 源码；验收：`scripts/gate.sh local` 与 PR
  自举链通过，仓库无 `Base.Container.Mut` 引用）。
- `Base.Container.MutRef` 仅为旧锚点兼容桥接：实现已收进 `Base.Effect.St.STRef` / `withSTRef*`，
  但旧锚点及其 Bootstrap 源码仍引用 `Base.Container.MutRef` 的 `MutRef` / `withMutRef*`；待发布
  并钉住新锚点后把编译器/Test/应用调用点迁到 `STRef` 并删除桥接、导出表条目与源码里的
  `BOOTSTRAP-TODO`（允许版本：`v0.1.1-alpha.11`；移除条件：新锚点钉住且全仓调用点迁移完成；
  验收：`scripts/gate.sh local` 与 PR 自举链通过，仓库无 `Base.Container.MutRef` 引用）。
- `Base.Container.Map.toList` 仍保留为旧锚点兼容桥接：编译器 `Core.Term.termEnvToList`
  在旧锚点下只能用 `Map.toList`，改走 `Map.entries` 折叠会引入额外 Sequence/List 物化；待
  新锚点钉住后把该调用迁到不额外物化 List 的语义折叠并删除桥接与源码里的 `BOOTSTRAP-TODO`
  （允许版本：`v0.1.1-alpha.11`；移除条件：新锚点钉住且仓库无 `Map.toList` 引用；验收：
  `scripts/gate.sh local` 与 PR 自举链通过，`Core.Term` 不再用 `Map.toList`）。
- `Base.Container.Array` 的 `fromList` / `toList` 仍保留为旧锚点兼容桥接：Test.Session /
  Test.Engine 仍调用旧锚点提供的数组转换接口，Array 基准也以 `fromList` 为入口；待新锚点钉住后
  把 Test/bench 迁到 Array 语义构造/快照并删除桥接与源码里的 `BOOTSTRAP-TODO`（允许版本：
  `v0.1.1-alpha.11`；移除条件：新锚点钉住且仓库无 `Array.fromList` / `Array.toList` 调用；
  验收：`scripts/gate.sh local` 与 PR 自举链通过，仓库无 `Array.fromList` / `Array.toList` 引用）。

## v0.1.1-alpha.8

- `Elab.Derive.classMethodOf` 仍回退到旧库的标识符方法名（`eq`/`neq`/`lt`/`le`/`gt`/`ge`），
  `Elab.Class.canonicalMethodShort` 仍把旧方法名映射到符号方法名：当前 Prelude 已全部使用
  符号方法名，但旧锚点/旧库快照里的实例声明可能仍写标识符名；待发布并钉住新锚点后，删除
  回退分支与别名映射，实例方法只按类声明的规范方法名匹配（允许版本：`v0.1.1-alpha.8`；
  移除条件：新锚点钉住并确认库与测试无旧方法名；验收：`scripts/gate.sh local` 与 PR 自举链
  通过，`Derive`/`Class` 不再出现 `eq`/`neq`/`lt`/`le` 旧名回退表）。

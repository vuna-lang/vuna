# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## v0.1.1-alpha.4

- `EListLit` 字面量在 check 位找不到结构族或 `Collection` 实例时回落到旧 List 展开，infer 位
  仍默认 List，供旧锚点检查和 List 公共面迁移前的源码使用。允许版本：v0.1.1-alpha.4；移除条件：
  发布并钉住新锚点后完成 #1676 的 List 公共面收缩与源码目标类型标注，删除回落分支并把字面量改为
  必须由目标类型定向解析；验收：删除回落后 `scripts/gate.sh local` 通过，无目标类型的字面量
  报类型错误。

## v0.1.1-alpha.5

- 编译器与 vuna apps 暂经 `Compiler.Common.MutRef` 使用隐藏单元原语，保持上一跳锚点（`v0.1.1-alpha.4` 随包的旧 Base/Test）能编译当前源码；待包含 `Base.Container.MutRef s a` 的锚点发布并钉住后切回 `Base.Container.MutRef` 并删除该过渡模块。允许版本：v0.1.1-alpha.5；移除条件：发布并钉住携带 `Base.Container.MutRef s a` 的下一锚点；验收：删除 `Compiler.Common.MutRef` 后 `scripts/gate.sh pr` 通过。

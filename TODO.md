# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## v0.1.1-alpha.7

- `fs.readDir` 与 `Base.Effect.Process` 的参数/结果仍使用 `List String`：旧锚点内置的默认
  handler 源码按 `List String` 生成，直接改 `Array String` 会使 stage0 编译失败；本版已让
  Loader 默认 handler 按效应声明在 List/Array 间切换，待钉住新锚点后即可迁移（允许版本：
  v0.1.1-alpha.7；移除条件：发布并钉住新锚点后，把标准效应接口迁到 `Array String`，同步
  Loader 默认实现与调用点，并删除旧签名；验收：`scripts/gate.sh local` 与 PR 自举链通过，
  标准效应接口不再出现 `List String`）。
- `Prelude` 仍重导出 `Prelude.Internal.List`，且 `Show (List a)` / `Enumerate.allValues` 仍挂在
  Prelude 公共契约上：旧锚点的 LangItem 契约固定解析 `Prelude.List`；本版已把 List 契约改到
  `Prelude.ListCore`（由 `Base.Data.List` 重导出），待钉住新锚点后即可移除门面重导出
  （允许版本：v0.1.1-alpha.7；移除条件：发布并钉住新锚点后，移除 Prelude 重导出，迁移
  `Show (List a)` / `Enumerate.allValues` 边界并全仓改为显式导入；验收：
  `scripts/gate.sh local` 与 PR 自举链通过，Prelude 不再导出 `List`）。

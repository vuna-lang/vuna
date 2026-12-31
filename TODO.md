# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。
与版本或锚点绑定的兼容语料也在此登记（目的、后续去向、移除或改写条件）。

## v0.1.1-alpha.19

- `@vuna@prim_strFromBufRange` 运行时支持已落地（`Compiler.Common.RuntimeSym` /
  `Intrinsics` / `Native.Runtime`），但当前锚点尚未识别该原语，编译器源码暂不调用；
  `Session.textToString` 等边界转换仍保留 `strPack` 临时路径。移除条件：锚点钉住包含该原语
  支持后的版本后，把会话字节边界输出切换到 `strFromBufRange`，删除对应 `strPack` List 桥接
  临时路径。（允许版本：`v0.1.1-alpha.19`；验收：`stage0-vuna test packages/compiler`、
  `scripts/gate.sh local` 与自举固定点通过）。

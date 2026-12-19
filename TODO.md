# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## 0.1.0-alpha.15

- [ ] 删除 SCT 对 `Vunac.Common.Check` 的过渡识别（`Elab.Termination.Measure.hofSpecIn` 只保留新模块名）；验收：`rg -n 'Vunac.Base.Check' packages/compiler` 为 0。

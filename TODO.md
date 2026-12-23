# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## 0.1.0-alpha.27

- 删除旧 `vuna-prelude` / `vuna-base` / `vuna-test` 包名兼容：
  `Packages.Roles.roleOfPackageName` / `isLegacyBuiltinPackageName`、`Pkg` 的同角色别名匹配与
  旧名唯一性 / `workspaceContext` 豁免。移除条件：alpha.27 发布并更新 `bootstrap.lock` 后，
  三个包 manifest 已改名为 `prelude` / `base` / `test`、根 manifest 已写完整
  `[override.dependencies]`、仓库内不再有新源码依赖旧包名。验收：`rg 'vuna-(prelude|base|test)'`
  只剩无关的测试入口二进制名（`vuna-test-case`），并且 `scripts/gate.sh local` 通过。

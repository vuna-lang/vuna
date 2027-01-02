# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。
与版本或锚点绑定的兼容语料也在此登记（目的、后续去向、移除或改写条件）。

## v0.2.0-alpha.0

- `bootstrap.lock` 的 `v0.2.0-alpha.0` 锚点由迁移时一次性 clang 构建的预发布产物初始化，
  不经过 `release.yml` 自举链（用于打破“先有发布包再 pin”的循环）。允许版本：
  `v0.2.0-alpha.0`；移除/验收条件：下一次 `release.yml` 成功发布后 `pin-anchor.sh` 将
  `bootstrap.lock` 指向新版本，并验证 `nix build .#release-vuna` 与
  `scripts/vn.py check-selfhost` 通过。
- 旧 `vuna`（0.1）源码、obs/alloc 性能门禁与旧文档归档在 tag `legacy/v0.1.1-alpha.19`；
  0.2 性能基线由 `scripts/vn.py perf` 维护，后续如需自动性能门禁另行设计后登记。
- 默认包分发当前覆盖 `base` / `test` 角色（`Base.Prelude` 位于 `base` 内，0.2 语言保持
  显式 `import Base.Prelude`）；旧“隐式 Prelude 包”条款已按 0.2 语言规范改写。

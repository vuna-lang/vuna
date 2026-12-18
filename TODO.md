# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## 0.1.0-alpha.9

- [ ] 删除 vuna home 的过渡副本：bundle 根上的 `base` / `wasm-host` 符号链接，以及 anchor 产物根的 `build-id` / `cache-tag` / `build-version`。验收：`rg -n 'BOOTSTRAP-TODO\\(0.1.0-alpha.9\\)' nix/build/bundle.nix nix/anchor.nix` 为 0，且 `nix build .#vuna` 后 `result/base` / `result/wasm-host` 不再存在。
- [ ] (#1185) 删除环境变量改名的过渡双写。验收：旧环境变量名清零（枚举里的 legacy 记录除外）。
- [ ] (#984) 删除入口目录迁移窗口：`app/`（无前缀）兼容根的读取路径。验收：`Pkg.packageAppRoots` 只保留 `apps/`。

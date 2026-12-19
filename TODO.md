# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## 0.1.0-alpha.12

- [ ] 删除内置库过渡路径声明（旧锚点 alpha.11 依赖这些路径加载 base/test，新锚点直接忽略并只用随包三库）：删除 `packages/compiler/vuna.toml` / `packages/test/vuna.toml` / `packages/base/vuna.toml` 的相关依赖段，以及 `packages/vuna/vuna.toml` 的 `vuna-base` / `vuna-test` app/test 依赖；同步清理 `smoke/*/vuna.toml`、`bench/programs/vuna.toml` 与 `bench/artifact.sh` 生成的路径依赖。验收：`rg -n 'vuna-(base|test)\s*=|test\s*=\s*"\.\./test"' packages/*/vuna.toml smoke bench/programs/vuna.toml` 为 0。
- [ ] 删除旧锚点检查兼容：`scripts/ci/check-stage.sh` 恢复单条 `"$compiler/bin/vuna" check .`（新编译器已能处理工作区内置源包与随包内置库重名）。验收：脚本不再逐包循环，且 `scripts/gate.sh local` 与 `pr` 均通过。
- [ ] 收紧锚点产物的内置库校验：`nix/anchor.nix` 把 `lib/vuna/packages/test` 改为必需（去掉旧产物缺失时的静默跳过），并同步删除 `docs/compiler.md` 中“旧锚点若尚未携带 test”的说明。验收：`rg -n 'if \[ -d unpack/lib/vuna/packages/test \]|旧锚点若尚未携带 test' nix/anchor.nix docs/compiler.md` 为 0。

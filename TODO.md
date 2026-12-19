# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## 0.1.0-alpha.13

- [ ] 清理 #1155 旧锚点调用兼容：`Base.Effect.Core.scope`（`effPrim` + `runEff` 包成空行动作）与 `Test.Env.runScoped`（转发 `runAction`）只为旧锚点编译的 `packages/vuna` 调用点 `runScoped $ scope $ comp` 保留；锚点前进后把调用点改成 `runAction (dropEffHead ...)` 并删除 `scope` / `runScoped` 兼容名。验收：`rg -n 'runScoped \$ scope|export scope|export runScoped' packages/vuna packages/test packages/base` 为 0 且门禁通过。
- [ ] 删除旧 CLI 别名与旧锚点命令调用兼容（alpha.12 锚点只有 `check` / `compile` / `pack`，新编译器把它们保留为 `elab` / `build --emit-only` / `build` 的过渡别名）：删除 `packages/vuna/apps/Compiler/Cli.vuna` 中 `check` / `pack` / `compile` 分派与旧 `compileParse`，同步把 `nix/build/{builders,compilers,mk-vuna-package}.nix`、`scripts/ci/check-stage.sh`、`scripts/smoke.sh`、`bench/`、`packages/vuna/apps/Test/App/Pipeline/Bootstrap.vuna` 的旧命令调用与能力检测迁到 `elab` / `build`。验收：`rg -n '"(check|compile|pack)"' packages/vuna/apps/Compiler/Cli.vuna nix scripts smoke bench | grep -v 'compiler'` 为 0（测试阶段名与脚本自定义变量除外），且 `scripts/gate.sh local` 与 `pr` 均通过。

# 流程与门禁

## 开发与 PR

1. 在副 worktree 内从 `origin/main` 切 `<type>/<slug>` 分支，保持线性提交（主工作区只读）。
2. 改动后先自行验证目标行为，再跑本地门禁：`scripts/gate.sh local`（stage0 检查全仓）。
3. 开 PR（可用 `scripts/github/pr.sh open --body-file <file>`：push、建 PR、arm 并守候）；CI 的 `verify / gate` 运行 `scripts/gate.sh pr`（stage1 检查全仓），并把 stage1 推送到 Cachix，发版时直接复用缓存。
4. 绿灯后进入合并队列（rebase），由队列保持线性历史。`wait` 在已 arm 且 `CLEAN`/`UNSTABLE` 时会自动补调 `enqueuePullRequest`，也可手动 `scripts/github/merge-queue.sh sweep`。保持轻量：没有 issue/标签/性能阈值门禁。

提交信息：`type(scope): 中文描述`，一次提交只做一件事。

## 发版

1. 发版前把 `vuna.toml` 的 `[workspace] version` 前进到新版本，PR 过门禁并合入 `main`。
2. 在 `main` 上手动触发 `release.yml`：读取版本与构建版本，运行
   `scripts/release/bootstrap.sh bootstrap`（stage0→stage3，断言 stage2 == stage3 且 stage2
   检查源码通过），`scripts/release/package.sh` 打包并创建 tag / Release。带 `-` 的版本标为
   prerelease；Release 已存在时跳过构建。锚点更新用 `scripts/release/pin-bootstrap.sh`。

## 质量策略

- 主要防线是类型系统：不变量用类型、闭合 enum 与穷尽匹配编码，让错误代码写不出来。
- 仓库不维护大规模 golden 用例；`smoke/` 只保留极少量 runtime/codegen 冒烟程序。
- 效应边界与单一入口由阶段检查和类型检查守住；无插件、无单独工具链二进制。

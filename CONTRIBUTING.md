# 贡献

单人项目，改动走轻量 PR：

```console
nix develop
# 在副 worktree 内
git switch -c <type>/<slug> origin/main
# 改代码；本地快速验证：nix develop -c stage0-vuna test <包目录>
scripts/gate.sh local
git rebase -i origin/main
# 开 PR；CI 并行跑 stage0 check / stage0-test / stage2 check
```

- 提交信息：`type(scope): 中文描述`，一次提交做一件事。
- 分支名：`feat/`、`fix/`、`docs/`、`chore/`、`refactor/`、`test/`。
- 改动只在副 worktree 内进行，主工作区只读；不直推 `main`，合并前保持线性历史。
- `pre-commit` 可用 `git config core.hooksPath .githooks` 启用（treefmt，非 Vuna 源码）。

# 工作流红线

完整步骤只有一份：[`docs/reference/process/workflow.md`](../../docs/reference/process/workflow.md)；
GitHub 参考在 [`process/github.md`](../../docs/reference/process/github.md)，验证口径在
[`verification.md`](verification.md)，文档落点在 [`docs.md`](docs.md)。本文件只列任何时候都成立
的红线，不重复命令与故障处理。

## 红线

- **`main` 只读**：所有改动（源码、文档、`bootstrap.lock`）都经 PR 合入；本地 `main` 只用于读取
  与 `git pull --ff-only`。
- **只在副 worktree 改代码**：位置由运行时决定（`git worktree list` 识别），主工作区只读。收尾
  是 push 分支 → PR → 合并 → 拆除 worktree；**不要**把提交挑拣回主仓。
- **从 `origin/main` 切分支**：`<type>/<slug>`；分支必须线性，不产生 merge commit。
- **`BEHIND` 不 rebase**：只有冲突（`CONFLICTING` / `DIRTY`）才动分支；合并队列会在最新 `main` +
  队前 PR 上重新验证。
- **冲突按语义合并**：双方改动都保留，禁止 `-X ours` / `-X theirs`。解冲突由 PR 作者做，push /
  arm / 队列由编排者做。
- **提交聚焦，PR 完整**：一个提交只做一件事；PR 要能独立复核 / 验证 / 回滚。不要把完整工作按
  提交拆成串行小 PR，也不要给 PR 建堆叠。
- **开 PR 前 `rebase -i` 整理本分支提交**：不留 `fixup!` / `squash!` / `WIP`；`chore(bootstrap):`
  独立提交。这是整理自己的提交，不是追 `main`（`BEHIND` 仍不 rebase）。
- **不要手改 `bootstrap.lock`**：发布后由 `release.yml` 直推 main；流程之外只能用
  `scripts/release/pin-bootstrap.sh` 修，且锚点只能指向已发布的产物。
- **不要用主仓的编译器验证副 worktree**：版本不匹配会静默跑旧编译器；副 worktree 里用
  `nix develop .#check -c vunac` / `vuna-fmt` / `vuna-test` 这些原始二进制。
- **不要伪造验证**：「CI 绿了 / 这次没超时」不等于验证完成；本地能跑的检查先跑，跑不了要明说。
- **不要绕过门禁**：不手动 `gh pr merge --rebase`，不在 `main` 红灯时给无关 PR 开启自动合并，
  不无视已认领的 `main-red` issue 再开修复 PR。
- **不要把生成物提交进分支**：`result`、`.output`、`_scratch/`、`.local/`、`docs/api.html`、
  `docs/.generated/`。

## 提交信息

`type(scope): 中文描述`；一次提交只做一件事，PR 标题取主提交，正文覆盖整个 PR。细则见技能
`vuna-commits`。

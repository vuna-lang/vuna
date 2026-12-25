---
name: vuna-pr
description: 管理 vuna 仓库的 GitHub PR。
---

# vuna PR 流程

脚本随本技能存放，以下命令从仓库根执行：

- `.agents/skills/vuna-pr/scripts/pr.sh`：校验、push、建 PR、守候
- `.agents/skills/vuna-pr/scripts/merge-queue.sh`：队列状态、入队、移出、守候

## 前置

- 副 worktree 的创建与拆除按 `vuna-opencode` 技能。
- 改动只在副 worktree，`main` 只读；分支从 `origin/main` 切出，不在 `main` 上提交。
- 工作区干净；分支相对 `origin/main` 有提交，历史线性，无 merge commit、`WIP`、`fixup!`、`squash!`。
- 提交信息用 `type(scope): 中文描述`，一次提交只做一件事。
- 收尾或开 PR 前跑一次 `scripts/gate.sh local`；不要本地跑发布打包或自举链。

## 开 PR

```console
# 无关联 issue
.agents/skills/vuna-pr/scripts/pr.sh open --body-file /tmp/opencode/pr-body.md --no-issue

# 完整解决 issue：脚本在正文去重追加 Closes #N
.agents/skills/vuna-pr/scripts/pr.sh open --body-file /tmp/opencode/pr-body.md --issue 1234
```

- 正文写清改动、验证结果和影响面；标题默认取分支首个提交，需符合 Conventional Commits。
- issue 联动只认正文：完整解决用 `Closes #N`，部分完成用 `Refs #N`；无关联 issue 必须显式加 `--no-issue`。优先用 `--issue N` 让脚本补链接，避免漏写成普通叙述。
- 默认阻塞到合并或需要人工处理；只有用户明确要求不阻塞时才加 `--no-wait`。
- `--draft` 不守候；转 ready 后再 `wait`。

## 更新与守候

```console
# 修改后整理提交并更新
git fetch origin
git rebase -i origin/main
git push --force-with-lease

# 继续守候
.agents/skills/vuna-pr/scripts/pr.sh wait <pr|branch> 1800 60
```

- 门禁由 CI 跑；`BEHIND` 不用 rebase，只有冲突（`CONFLICTING` / `DIRTY`）才解冲突并 `push --force-with-lease`。
- `wait` 遇到冲突、检查失败、changes requested、draft 或被移出队列会立即退出，先处理原因再重新守候。
- 不手写 `sleep` 轮询；不改写脚本的退出码语义，详情看脚本头部。

## 队列与合并

```console
.agents/skills/vuna-pr/scripts/merge-queue.sh status
.agents/skills/vuna-pr/scripts/merge-queue.sh enqueue <pr>
.agents/skills/vuna-pr/scripts/merge-queue.sh dequeue <pr>
```

- 全绿后由 `wait` 调用 `enqueuePullRequest` 入队；不手动 `gh pr merge` 绕过队列。
- 合并后按 `vuna-opencode` 技能清理 worktree 与本地分支，不 cherry-pick。

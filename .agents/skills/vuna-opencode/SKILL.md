---
name: vuna-opencode
description: 在 OpenCode 会话中创建、切换和清理 vuna 副 worktree 工作区。
---

# vuna OpenCode 工作区

## 约束

- `main` 只读；创建和清理派生的副 worktree。
- 创建 worktree 必须用 Code Mode 的 `tools.opencode.worktree_create({ name })`，不要手动指定目录，不要用 `git worktree add ../vuna-*`。默认位置为
  `~/.local/share/opencode/worktree/<项目ID前6位>/<name>`。
- 不配置 `worktree.directory`，除非用户明确要求。
- 清理用 `tools.opencode.worktree_remove`，不要手写 `git worktree remove` 或删目录。
- 开 PR 用 `vuna-pr` 技能；worktree 清理由本技能负责。

## 创建

先在 Code Mode `execute` 中运行下面的样板，替换 `name`、`branch` 和可选的 `from`（缺省 `origin/main`；`name` 缺省取 `branch` 最后一段）：

```js
const name = "<name>";
const branch = "<type>/<slug>";
const from = "origin/main";
const q = (s) => `'${s.replaceAll("'", "'\\''")}'`;

// 先更新主 checkout，再确认新分支和起点存在。
const synced = await tools.shell({
  command: `
set -eu
main=$(dirname "$(git rev-parse --path-format=absolute --git-common-dir)")
test "$(git -C "$main" branch --show-current)" = main
test -z "$(git -C "$main" status --porcelain)"
git -C "$main" fetch origin
git -C "$main" pull --ff-only
if git -C "$main" show-ref --verify --quiet ${q("refs/heads/" + branch)}; then
  echo "branch already exists: ${branch}" >&2
  exit 1
fi
git -C "$main" rev-parse --verify --quiet ${q(from)} >/dev/null
`,
});
if (synced.exitCode !== 0) throw new Error(`workspace prepare failed: ${synced.output}`);

const wt = await tools.opencode.worktree_create({ name });
// 新 worktree 的 .envrc 第一次会被 direnv 拦截，先在已批准的目录里 allow，
// 否则后续以该目录为 workdir 的 shell 命令会在执行前就失败。
const allowed = await tools.shell({
  command: `if [ -f ${q(wt.directory + "/.envrc")} ] && command -v direnv >/dev/null 2>&1; then direnv allow ${q(wt.directory + "/.envrc")}; fi`,
});
if (allowed.exitCode !== 0) throw new Error(`direnv allow failed: ${allowed.output}`);
const branched = await tools.shell({
  command: `git switch -c ${q(branch)} ${q(from)}`,
  workdir: wt.directory,
});
if (branched.exitCode !== 0) throw new Error(`branch creation failed: ${branched.output}`);
await tools.opencode.session.move({ directory: wt.directory });
return wt.directory;
```

如果只需要查看已有 worktree，使用 `tools.opencode.worktree_list`。

## 清理

合并后在 Code Mode 中分两步执行，先把会话移回主 checkout：

```js
const found = await tools.shell({
  command:
    'main=$(dirname "$(git rev-parse --path-format=absolute --git-common-dir)"); printf "VUNA_MAIN=%s\\n" "$main"',
});
if (found.exitCode !== 0) throw new Error("cannot locate main checkout");
const marker = found.output
  .split("\n")
  .find((line) => line.startsWith("VUNA_MAIN="));
if (!marker) throw new Error("main checkout path not found");
const main = marker.slice("VUNA_MAIN=".length);
await tools.opencode.session.move({ directory: main });
return main;
```

等会话移动到主 checkout 后，再移除 worktree、更新主 checkout 并删除本地分支：

```js
const worktree = "<worktree directory>";
const branch = "<type>/<slug>";
const q = (s) => `'${s.replaceAll("'", "'\\''")}'`;

await tools.opencode.worktree_remove({ directory: worktree });
const finished = await tools.shell({
  command: `
set -eu
git fetch origin
git pull --ff-only
git branch -D ${q(branch)}
`,
});
if (finished.exitCode !== 0) throw new Error("workspace cleanup failed");
```

清理前注意：

- `worktree_remove` 默认拒绝有未提交改动的 worktree；只有用户明确确认丢弃改动时才传 `force: true`。
- 合并队列会 rebase，所以合并后的本地分支用 `git branch -D` 删除，不 cherry-pick。
- 如果 worktree 已不在当前会话目录，仍可显式传它的绝对路径给 `worktree_remove`。

---
name: vuna-issue
description: 管理 vuna 仓库的 GitHub issue。
---

# vuna 的 issue 流程

## 标题与类型

- 标题只写描述，不加 `type(scope):`、`[epic]` 等前缀。
- 分类只用 GitHub 原生 issue type：`Bug` / `Feature` / `Chore` / `Refactor` / `Perf` / `Docs` / `Test` / `Epic`。
- 标签只表达流程或属性（如 `needs-refinement`、`needs-info`、`blocked`、`breaking`、`no-issue`、`question`、`main-red`、`need-release`、`release-anchor`、`backend`），不承担类型。

导入旧 issue 时按原前缀映射，去掉整个前缀并设置类型：

| 旧前缀                                     | issue type |
| ------------------------------------------ | ---------- |
| `fix(...):`                                | `Bug`      |
| `feat(...):`                               | `Feature`  |
| `refactor(...):`                           | `Refactor` |
| `chore(...):` / `build(...):` / `ci(...):` | `Chore`    |
| `perf(...):`                               | `Perf`     |
| `docs(...):`                               | `Docs`     |
| `test(...):`                               | `Test`     |
| `[epic]`                                   | `Epic`     |

旧版 `gh` 没有 `--type` 参数，用 GraphQL 读写原生类型。查类型 ID：

```console
gh api graphql -f query='query {
  repository(owner: "vuna-lang", name: "vuna") {
    issueTypes(first: 20) { nodes { id name } }
  }
}' --jq '.data.repository.issueTypes.nodes[] | [.id, .name] | @tsv'
```

设置类型（把 `$n` 换成 issue 号，`$type` 换成类型名）：

```console
id=$(gh issue view "$n" --json id --jq .id)
type_id=$(gh api graphql -f query='query {
  repository(owner: "vuna-lang", name: "vuna") {
    issueTypes(first: 20) { nodes { id name } }
  }
}' | jq -r --arg t "$type" '.data.repository.issueTypes.nodes[] | select(.name == $t) | .id')
gh api graphql -f id="$id" -f type_id="$type_id" -f query='
  mutation($id: ID!, $type_id: ID!) {
    updateIssue(input: { id: $id, issueTypeId: $type_id }) {
      issue { number issueType { name } }
    }
  }'
```

新建 issue 后同样立即设置类型；编辑标题用 `gh issue edit <n> --title <title>`。

## 创建与查重

创建前同时查 open 和 closed，已有相同 issue 就评论补充，不重复新建：

```console
gh issue list --state all --search "<关键词> in:title,body" --limit 20
```

正文写清背景 / 问题、目标或范围、验收标准、影响面与来源（PR / issue / commit / `file:line`）。拿不准时先加 `needs-refinement`，等用户确认后再细化；缺少用户信息时加 `needs-info`。

## 领取与收尾

- 只处理被 assign、被提及或用户明确交给你的 issue。
- 开工前领取：`gh issue edit <n> --add-assignee @me`。
- PR 用 `Closes #N`（完整完成）或 `Refs #N`（部分完成）与 issue 联动；只有 `Closes` 会在合并后自动关闭。
- 未通过 PR 完成时，验证完成后再手动关闭并说明原因；重复 issue 用 `gh issue close <n> --reason duplicate` 并链接 canonical issue。
- 不在 issue 正文里写类型前缀或 `status:*` / `type:*` 标签。

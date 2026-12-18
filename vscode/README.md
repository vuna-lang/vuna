# Vuna VS Code 扩展

Vuna 语言的 VS Code 支持：TextMate 语法高亮、语言配置、代码片段，以及 `vuna` CLI 命令。

## 功能

- 语法高亮：注释、字符串与转义、模板插值、数字、关键字、洞、宏、类型/构造子/字段、运算符、模块/import 名。
- 片段：data / record / class / instance / 函数 / case / do / where / let / module / import / axiom。
- 命令：
  - `Vuna: Check File`：运行 `vuna check <file>`；
  - `Vuna: Build Package`：在终端运行 `vuna build <pkg>`；
  - `Vuna: Run Package`：在终端运行 `vuna run <pkg>`；
  - `Vuna: Show Version`：显示 `vuna` 路径、版本与 `VUNA_BASE`。

## 运行要求

- VS Code `^1.90.0`；
- 一个可执行的 `vuna`（`PATH` 或 `<workspace>/result/bin/vuna`）。

扩展按以下顺序解析 `vuna`：

1. 设置 `vuna.cliPath`（显式指定，最高优先级）；
2. `PATH` 里的 `vuna`；
3. `<workspace>/result/bin/vuna`；
4. `<workspace>/../result/bin/vuna`。

## 设置

| 设置            | 默认值 | 说明                                                |
| --------------- | ------ | --------------------------------------------------- |
| `vuna.cliPath`  | `""`   | `vuna` 可执行文件路径；空 = 按上面的顺序自动探测    |
| `vuna.basePath` | `""`   | 传给子进程的 `VUNA_BASE`；空 = 交给 `vuna` 自己探测 |

## 开发与构建

```console
cd vscode
npm install
npm run typecheck      # tsc --noEmit
npm run build          # esbuild -> dist/extension.js（CJS、external: vscode）
npm run package        # vsce package --no-dependencies -> vuna-0.1.0.vsix（可选）
```

`dist/extension.js` **构建后提交入库**：离线环境下无需 `npm install` 即可加载扩展。

## 自检脚本

```console
sh vscode/check.sh
```

校验 `package.json`、`dist/extension.js`、语法文件、语言配置、片段与语法正则编译（需要 PATH 里有 `node`）。

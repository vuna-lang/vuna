# Vuna VS Code 扩展

Vuna 语言的 VS Code 支持：TextMate 语法高亮、语言配置、代码片段，以及基于
`vuna lsp`（JSON-RPC over stdio）的 LSP 集成和 `vuna` CLI 命令。

## 功能

| 能力        | 说明                                                                                                                                                                                                                                                                                                                             |
| ----------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 语法高亮    | `source.vuna`：注释（`--` / 可嵌套 `{- -}`）、字符串与转义、模板插值、整数/浮点、全部硬/软关键字（含 `export` / `opaque` / `perform` / `handle` / `infixl` …）、洞（`_` / `?name`）、宏（`name!`）、类型/构造子/字段、运算符、模块/import 名、定义名；语言服务器另外提供语义高亮（类型 / 构造子 / 函数 / 字段 / 参数 / 洞 / 宏） |
| LSP         | 诊断、hover（DT 洞目标）、formatting、documentSymbol、definition、references、completion、documentHighlight、foldingRange、semanticTokens 全部由 `vuna lsp` 服务器提供；扩展只转发服务器在 `initialize` 中声明的能力，不硬编码 capability                                                                                        |
| 状态栏      | 显示语言服务器状态（启动中 / 运行中 + 版本 / 出错），点击运行 `Vuna: Show Version`                                                                                                                                                                                                                                               |
| 命令        | restartServer、formatDocument、lintFile、checkFile、buildPackage、showVersion                                                                                                                                                                                                                                                    |
| 保存时 lint | 保存 `.vuna` 文件时运行 `vuna lint <file>`，结果作为诊断进 Problems 面板（`vuna.diagnostics.onSave`）                                                                                                                                                                                                                            |
| 片段        | data / record / class / instance / 函数 / case / do / where / let / module / import / axiom                                                                                                                                                                                                                                      |

## 运行要求

- VS Code `^1.90.0`；
- 一个可执行的 `vuna`（`vuna lsp` 与 `vuna lint/check/fmt/build` 都由它提供）。

扩展按以下顺序解析 `vuna`：

1. 设置 `vuna.server.path`（显式指定，最高优先级）；
2. `PATH` 里的 `vuna`；
3. `<workspace>/result/bin/vuna`（本仓库 `nix build .#vuna --out-link result` 的产物；没构建过时
   它不存在或可能指向别的产物，先跑这条命令）；
4. `<workspace>/../result/bin/vuna`。

每个候选在启动前都会用 `vuna --version`（不支持时退回 `vuna version`）探测；两者都不支持
的旧构建仍会启动（LSP 本身可用），版本显示为 unknown。

## 设置

| 设置                      | 默认值  | 说明                                                                                                 |
| ------------------------- | ------- | ---------------------------------------------------------------------------------------------------- |
| `vuna.server.path`        | `""`    | `vuna` 可执行文件路径；空 = 按上面的顺序自动探测                                                     |
| `vuna.basePath`           | `""`    | 传给子进程的 `VUNA_BASE`；空 = workspace 下有 `packages/shared/base/` 时用它，否则交给服务器自己探测 |
| `vuna.trace.server`       | `"off"` | LSP 通信跟踪（`off` / `messages` / `verbose`），输出到 **Vuna Language Server Trace** 通道           |
| `vuna.diagnostics.onSave` | `true`  | 保存时运行 `vuna lint` 并发布诊断（与服务器的 parse/type 诊断相互独立；lint 太慢可关掉）             |

## 命令

| 命令                            | 行为                                                                                                                                            |
| ------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------- |
| `Vuna: Restart Language Server` | 重启 `vuna lsp`                                                                                                                                 |
| `Vuna: Format Document`         | 优先用服务器的 `textDocument/formatting`；服务器未声明该能力或返回空编辑时，回退到已保存文件的 `vuna fmt <file>`，以可撤销的 WorkspaceEdit 应用 |
| `Vuna: Lint File`               | 运行 `vuna lint <file>`，输出到 **Vuna** 通道，并把 `[LN_*]` 诊断发布到 Problems                                                                |
| `Vuna: Check File`              | 运行 `vuna check <file>`（注意：`check` 的入口语义是「入口文件或包目录」，模块文件带 `module` 头会报 `LD_ModuleHeaderInEntryFile`）             |
| `Vuna: Build Package`           | 在终端运行 `vuna pack <pkg>`，`<pkg>` 是从当前文件向上找到的最近 `vuna.toml` 所在目录                                                           |
| `Vuna: Run Package`             | 在终端运行 `vuna run <pkg>`（增量 build + 执行 `.output/bin/<pkg>`；无参数透传，需要参数时在终端自行加 `-- ...`）                               |
| `Vuna: Run Tests`               | 在终端运行 `vuna test <pkg>`；当前文件在包的 `tests/` 下时附加 `--filter <文件名>` 只跑该测试文件                                               |
| `Vuna: Show Version`            | 显示服务器路径、版本、`VUNA_BASE` 与 trace 设置，并写入 **Vuna** 通道                                                                           |

所有命令都在命令面板可用；`.vuna` 编辑器右键菜单包含 format/lint/check/build/run，资源管理器右键菜单包含 build/run/tests。

## 开发与构建

依赖安装（默认 npm cache 是只读的，显式指定可写 cache）：

```console
cd vscode
npm_config_cache=/tmp/npm-cache npm install
npm run typecheck      # tsc --noEmit
npm run build          # esbuild -> dist/extension.js（CJS、external: vscode）
npm run package        # vsce package --no-dependencies -> vuna-0.1.0.vsix（可选）
```

`dist/extension.js` **构建后提交入库**：离线环境下无需 `npm install` 即可加载扩展。
需要调试源码时用 `node scripts/build.mjs --sourcemap` 重新构建（inline sourcemap，
可打断点；不入库）。

## F5 手动调试

1. 在 VS Code 中打开 `vscode/` 目录（扩展项目根）；
2. 生成本地 launch 配置（仓库根 `.gitignore` 忽略 `.vscode/`，所以模板放在 `dev/`）：

   ```console
   mkdir -p .vscode && cp dev/launch.json .vscode/launch.json
   ```

3. 按 `F5`（Run Extension）：扩展开发宿主窗口打开仓库根目录（`${workspaceFolder}/..`），
   这样自动探测能命中 `<repo>/result/bin/vuna`（没构建过时先在仓库根跑
   `nix build .#vuna --out-link result`）；
4. 打开的宿主窗口里打开任意 `.vuna` 文件（例如 `packages/tools/lsp/lib/Vuna/Lsp.vuna`）验证高亮/诊断；
5. 输出面板选 **Vuna** 看服务器日志，选 **Vuna Language Server Trace** 看 LSP 帧
   （需把 `vuna.trace.server` 设为 `messages`）。

不依赖 launch 配置的等价方式：

```console
code --extensionDevelopmentPath="$PWD/vscode" "$PWD/.."
```

## 自检脚本

`check.sh` 是 POSIX sh，可接进 Nix check：校验 package.json 可解析与 `main` 存在、
`activationEvents`、`node --check dist/extension.js`、grammar `scopeName == source.vuna`、
**每条 TextMate 规则的正则都能编译**（`scripts/check-grammar.mjs`）、language-configuration /
snippets 可解析、dist 含 `vuna lsp` 等：

```console
sh vscode/check.sh
```

语法关键字与 lexer 的**同源校验**在 suite 里（`packages/tools/cli/tests/cases/83_vscode_grammar/case.toml`）：
它从 `packages/shared/vunac-frontend/lib/Vunac/Frontend/Lexer.vuna` 的 `isKeyword` 抽出硬关键字表喂给
`scripts/check-grammar.mjs --keywords`，并确认软关键字（`export` / `alias` / `via` …）仍有
`keyword` / `support` 作用域——词法表或语法任何一侧漂移都会失败。

退出码非 0 表示失败（需要 PATH 里有 `node`）。脚本会自己定位扩展根目录（脚本所在目录 /
当前目录 / `<cwd>/vscode`，也可用 `VUNA_VSCODE_ROOT` 显式指定），所以从树内运行和从
Nix store 拷出的脚本 + `vscode/` 工作树运行都适用；接 Nix 时把 `vscode/` 放进源集合并
在 `nativeBuildInputs` 里提供 `nodejs` 即可。

## 已知边界（与服务器实现同步）

- `vuna lsp` 声明全套能力（diagnostics / hover / formatting / documentSymbol / definition /
  references / completion / documentHighlight / foldingRange / semanticTokens / workspace
  symbol），扩展只转发服务器在 `initialize` 里声明的能力。
  某个能力没落地时表现为「命令存在但没有输出」，不是扩展错误。
- 语义高亮（semantic tokens）是 TextMate 语法之上的**叠加层**：token type 的配色由主题的
  `semanticTokenScopes` 映射决定（见 `package.json`）；字符串与运算符不产出语义 token，
  仍由 TextMate 语法着色。声明表按名字匹配，不做作用域区分（同名遮蔽按名字归类）。
- hover 的 `range` 落在光标下的 token；definition / references / completion 依赖
  `$TMPDIR/vuna-cache` 的 `index:<dir>` 节点 + 内容寻址 blob（首次查询可能触发全量重建，
  仓库级秒级）。hover / definition 还覆盖
  **模块名**（`import` / 导出项 `module B` / 模块头 / 限定名前缀；带模块 docstring，跳目标文件
  的 `module` 头）与**局部绑定**（参数 / λ / `let` / `where` / `case` / `do` / 模式；语法级类型与
  值，跳缓冲内 binder）——这两步是 parse 级、不建索引。洞（`_` / `?name`）的 hover 在洞未解时
  也会显示目标类型与可见绑定上下文。
- 局部绑定没有推断类型（只显示语法可得类型：`where`/`let` 签名、函数参数按签名箭头链）；
  Pi / 类型级 binder 不解析；`references` 不识别局部名。
- vscode-languageclient v9 把文件监听移到了 `synchronize.fileEvents`；服务器会接受客户端的
  能力注册（回 `null`）但不消费 `workspace/didChangeWatchedFiles`，打开/编辑/保存的文档
  同步走 `textDocument/didOpen|didChange`，不受影响。
- 服务器读取按 `Content-Length` 精确切字节：标准 LSP 帧的 body 后没有换行，**不能**按行读
  （按行读会在 `initialize` 就与客户端互等死锁：进程起来了但所有语言功能都不可用）。
- `Vuna: Check File` 原样运行 `vuna check <file>`；包级检查请用 `vuna check .`（终端）。

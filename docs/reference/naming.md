# 模块与类型命名契约

本页是仓库的命名约定。它约束**包 → 模块根、模块名、类型名、跨包同名**四件事；新增包或
新增公开模块前先核对本页。「现状根」列是当前代码的实际模块根，改名按包逐步迁移。

## 1. 包拥有唯一模块根

模块名由路径决定；每个包必须把所有 `[export].modules` 放在自己的根下，跨包只通过依赖包
的根引用。一个根只能属于一个包。

| 目录 | `[package] name` | 现状根 | 目标根 |
|---|---|---|---|
| `packages/base` | `vuna-base` | `Base.*` | `Base.*` |
| `packages/compiler` | `vuna-compiler` | `Vuna.Compiler.*` | `Vuna.Compiler.*` |
| `packages/compiler-base` | `vuna-compiler-base` | `Vuna.Compiler.Base.*` | `Vuna.Compiler.Base.*` |
| `packages/ir` | `vuna-ir` | `Vuna.Ir.*` | `Vuna.Ir.*` |
| `packages/target-ocaml` | `vuna-target-ocaml` | `Vuna.Target.Ocaml.*` | `Vuna.Target.Ocaml.*` |
| `packages/target-native` | `vuna-target-native` | `Vuna.Target.Native.*` | `Vuna.Target.Native.*` |
| `packages/target-wasm` | `vuna-target-wasm` | `Vuna.Target.Wasm.*` | `Vuna.Target.Wasm.*` |
| `packages/cli` | `vuna` | `Vuna.Cli.*` | `Vuna.Cli.*`（入口独占） |
| `packages/toolchain` | `vuna-toolchain` | `Vuna.Toolchain.*` | `Vuna.Toolchain.*` |
| `packages/toolkit` | `vuna-toolkit` | `Vuna.Toolkit.*` | `Vuna.Toolkit.*` |
| `packages/plugin-kit` | `vuna-plugin-kit` | `Vuna.Plugin.*` | `Vuna.Plugin.*` |
| `packages/dev` | `vuna-dev` | `Vuna.Dev.*` | `Vuna.Dev.*` |
| `packages/fmt` | `vuna-fmt` | `Vuna.Fmt.*` | `Vuna.Fmt.*`（引擎 + 命令层同包） |
| `packages/lint` | `vuna-lint` | `Vuna.Lint.*` | `Vuna.Lint.*`（命令层 `Vuna.Lint.Plugin` / `Spec`） |
| `packages/lsp` | `vuna-lsp` | `Vuna.Lsp.*` | `Vuna.Lsp.*`（命令层 `Vuna.Lsp.Plugin` / `Spec`） |
| `packages/repl` | `vuna-repl` | `Vuna.Repl.*` | `Vuna.Repl.*`（命令层 `Vuna.Repl.Cli` / `Plugin` / `Spec`） |
| `packages/test` | `vuna-test` | `Test.*` | `Test.*`（app 用 `Test.App.*` / `Test.Cli.*` / `Test.Runner`） |
| `packages/json` | `vuna-json` | `Vuna.Json.*` | `Vuna.Json.*` |
| `packages/http` | `vuna-http` | `Http.*` | `Http.*` |
| `packages/web` | `vuna-web` | `Web.*` | `Web.*` |
| `packages/web-cli` | `vuna-web-cli` | `Vuna.WebCli.*` | `Vuna.WebCli.*` |
| `packages/plugin-web` | `vuna-plugin-web` | `Vuna.WebPlugin.*` | `Vuna.WebPlugin.*` |
| `packages/obs` | `vuna-obs` | `Obs` | `Obs` |

## 2. 命令插件三段式

每个命令插件 `<Root>`（Fmt/Lint/Lsp/Repl/Dev/Test/Web）用同一组模块名：

| 模块 | 职责 |
|---|---|
| `<Root>.Cli` | 命令分发入口（有独立分发壳时才拆出） |
| `<Root>.Spec` | 命令表 |
| `<Root>.Plugin` | describe / dispatch 注册（插件入口的唯一名字） |

产品工具链没有独立插件根，命令面放在 `Vuna.Toolchain.Commands`（命令表）与
`Vuna.Toolchain.Wiring`（接线）。

## 3. 模块命名

1. 模块名 = 主类型名或明确角色：`List` / `Maybe` / `Render` / `Codec` / `Load` / `Emit`。
2. 数据叶子可以用 `Model` / `Types`，但只放数据定义；状态、上下文、求值搬到独立模块。
3. 禁止无信息模块名：`Common` / `Aux` / `Support` / `Util` / `Misc`。门面命名为主类型
   （如 `Check`）或包根门面。
4. `Prelude` 只指 `packages/base/lib/Prelude.vuna`（`implicit-prelude` 自动注入的 stdlib
   门面）与 `Elab.Prelude`（内建签名翻译）。不要再用它命名其它门面。
5. 模块名必须覆盖其主要导出，不能只覆盖其中一步或一部分：加载主体不叫 `Flatten`，
   插值 class 不叫 `Interp`，构建元数据不叫 `Meta`，包内容不叫 `Source`。

## 4. 类型命名

1. 闭合集合（符号集、码集、规则集）用 enum + `deriving (Enumerate)`，消费点穷尽匹配
   （硬不变量 #10）；名字文本只作为显式 ABI / 展示映射保留在 enum 旁。
2. 错误码载荷类型统一 `*Error`（`TcError` / `LdError` / …），模块名取语义域
   （`Elab` / `Resolve` / `Codegen` / `Load` / `Package` / `LexParse` / `Usage` / `Internal`）。
3. 跨包核心类型必须加限定，禁止裸 `HostOp` / `Frame` / `Project` / `Spec` / `Registry`
   在不同包指不同东西。重名时按所属包或领域加前缀（`TestHostOp` / `WsFrame` /
   `CaseSet` / `DescribeManifest` / `Catalog`）。
4. 类型名与模块名同时出现时，模块应说明它操作什么：`Lowering.Context` 导出 `LwEnv`/`LwSt`
   是反例；模块名应落在主类型或主职责上。

## 5. 迁移状态

- 本页规则已生效；模块根迁移尚未完成，表中「现状根」是当前实际值。
- 每次改名在同一 PR 内更新本页对应行与 `docs/reference/compiler.md` 的模块地图。
- `Vuna.Compiler.Base.Common` 暂保留原名：改名后 `Elab.Class.substInstParams*` 的终止性判据在
  自举链上回归（`TC_CannotProveTermination`）；需单独定位 seed 侧对旧模块名的依赖后再改。

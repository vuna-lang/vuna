# 工具侧编译器投影（`Vunac.Tool.*`）

工具包（`packages/tools/`，fmt / lint / lsp / repl / cost / test / toolchain / toolkit-* …）不再直接
import 编译器内部模块（`Vunac.Driver.*` / `Vunac.Elab.*` / `Vunac.Core.*` / `Vunac.Lowering.*` /
`Vunac.Native.*`）；它们只读 `packages/tools/vunac-tool-api` 的投影面 `Vunac.Tool.*`。

## 包与模块

| 模块                 | 覆盖                                                                                                                                                                                                                                                                                                                                       |
| -------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `Vunac.Tool.Session` | 检查（`dtCheck*`）、求值（`dtEval*`）、REPL 类型助手、会话缓存（`AuxCache`）、工具会话（`ToolContext` / `tool*`）、依赖起始状态（`depStartOf` / `depProgramsOf`）、`CheckTarget`                                                                                                                                                           |
| `Vunac.Tool.Build`   | 编译 / 接口 / 原生构建（`checkPackage`、`SplitInputs`、`splitInputsOf`、`ifacesForContextEff`、`ifaceModsEff`、`ensureDirPath`、`writeNativeToDir`）、内建 Core 接口（`builtinIfacesFor` / `builtinModulesFor` / `withBuiltinIfaces`）、接口访问器（`ElabUnit`、`SourceInfo`、`eu*`、`hashTextStrong`、`payloadDigest`）、`depPackageList` |
| `Vunac.Tool.Elab`    | 精化数据（`DtGoalInfo` / `DtElabInfo` / `DtLocalBindInfo`、`dtElabInfoEmpty`、`elabInfoWithPrepared`、`elabOfProgramTolerant`）、终止性访问器（`Measure.*`）与调用点（`Site` / `siteCallee` / `siteCollect`）、`DtSplit`                                                                                                                   |

投影是**显式 allowlist**：每个模块用 `export import M (names...)` 逐项列名，不做整模块
re-export，也不把 `ElabUnit` / `BuiltinState` 整体下沉。`Vunac.Tool.Build.depPackageList`
这类单名重导出会误报 `UN_UnusedImport`，因此写成同名薄包装。

## 规则

- **只有 `packages/tools/vunac-tool-api` 允许 import `Vunac.Driver.*` / `Vunac.Elab.*` /
  `Vunac.Core.*` / `Vunac.Lowering.*` / `Vunac.Native.*`**；工具包新增能力时先改投影。
- `checks/lib/tool-boundary.sh` 按区域断言：`packages/tools/` 的 lib/app 依赖只能落在
  shared ∪ tools，源码只经 `Vunac.Tool.*` 用编译器内部。扫描面是目录（`packages/tools/*/lib`
  与 `packages/tools/*/app`），新增包不需要改清单。`packages/tools/dev` 是仓库专用调试工具
  （`ir dump` 直接读 lowering / native / IR），与 `vunac-tool-api` 一起作为两个显式例外。
- 投影不是版本化 ABI：没有兼容义务，形状不适合时直接改调用点与投影，不保留旧入口。
- 数据面投影（内建 Core 的导出表 + fixity）仍走构建期生成的
  `Vuna.Toolkit.CoreSurface`；`Vunac.Tool.*` 只投影**行为**与共享类型。

## 新增一个能力

1. 在对应 `Vunac.Tool.*` 模块加一行 `export import`（或薄包装）。
2. 工具包改从投影取入口，并在 manifest 里删掉不再需要的 `vunac-*` 依赖。
3. `sh checks/lib/tool-boundary.sh` 与 `nix develop .#check -c vuna-dev verify run
--profile pr --check vuna-typecheck-tools --check vuna-static` 必须通过。
4. 新插件包放进 `packages/tools/` 即自动纳入扫描（区域是目录事实）。

# 工具侧编译器投影（`Vunac.Tool.*`）

工具包（fmt / lint / lsp / repl / cost / test / toolchain / toolkit-*）不再直接 import
编译器内部模块（`Vunac.Driver.*` / `Vunac.Elab.*` / `Vunac.Core.*` / `Vunac.Lowering.*`）；
它们只读 `packages/vunac-tool-api` 的投影面 `Vunac.Tool.*`。

## 包与模块

| 模块 | 覆盖 |
| --- | --- |
| `Vunac.Tool.Session` | 检查（`dtCheck*`）、求值（`dtEval*`）、REPL 类型助手、会话缓存（`AuxCache`）、工具会话（`ToolContext` / `tool*`）、依赖起始状态（`depStartOf` / `depProgramsOf`）、`CheckTarget` |
| `Vunac.Tool.Build` | 编译 / 接口 / 原生构建（`checkPackage`、`SplitInputs`、`splitInputsOf`、`ifacesForContextEff`、`ifaceModsEff`、`ensureDirPath`、`writeNativeToDir`）、内建 Core 接口（`builtinIfacesFor` / `builtinModulesFor` / `withBuiltinIfaces`）、接口访问器（`ElabUnit`、`SourceInfo`、`eu*`、`hashTextStrong`、`payloadDigest`）、`depPackageList` |
| `Vunac.Tool.Elab` | 精化数据（`DtGoalInfo` / `DtElabInfo` / `DtLocalBindInfo`、`dtElabInfoEmpty`、`elabInfoWithPrepared`、`elabOfProgramTolerant`）、终止性访问器（`Measure.*`）与调用点（`Site` / `siteCallee` / `siteCollect`）、`DtSplit` |

投影是**显式 allowlist**：每个模块用 `export import M (names...)` 逐项列名，不做整模块
re-export，也不把 `ElabUnit` / `BuiltinState` 整体下沉。`Vunac.Tool.Build.depPackageList`
这类单名重导出会误报 `UN_UnusedImport`，因此写成同名薄包装。

## 规则

- **只有 `packages/vunac-tool-api` 允许 import `Vunac.Driver.*` / `Vunac.Elab.*` /
  `Vunac.Core.*` / `Vunac.Lowering.*`**；工具包新增能力时先改投影。
- `checks/lib/tool-boundary.sh` 做直接 import 与 manifest 断言，覆盖
  `toolkit-core` / `toolkit-semantic` / `fmt` / `lint` / `lsp` / `repl` / `cost` /
  `test`（app）/ `toolchain`；`packages/dev` 是仓库专用调试工具（`ir dump` 直接读 IR），
  不在守卫范围。
- 投影不是版本化 ABI：没有兼容义务，形状不适合时直接改调用点与投影，不保留旧入口。
- 数据面投影（内建 Core 的导出表 + fixity）仍走构建期生成的
  `Vuna.Toolkit.CoreSurface`；`Vunac.Tool.*` 只投影**行为**与共享类型。

## 新增一个能力

1. 在对应 `Vunac.Tool.*` 模块加一行 `export import`（或薄包装）。
2. 工具包改从投影取入口，并在 manifest 里删掉不再需要的 `vunac-*` 依赖。
3. `sh checks/lib/tool-boundary.sh` 与 `nix develop .#check -c vuna-gate verify run
   --profile pr --check vuna-typecheck-tools --check vuna-static` 必须通过。
4. 该能力出现在新的工具包里时，把包名加进 `tool-boundary.sh` 的扫描面。

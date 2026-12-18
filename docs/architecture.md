# 架构

vuna 是单一依赖类型路径（DT）的编译器与工具链。检查、精化、代码生成只有一套实现。

## 编译链

```text
源文件
 → Frontend.Lexer / Parser
 → Frontend.Packages.Pkg（manifest / workspace / 依赖闭包）
 → Loader.Load / Resolve（import 图、fixity、名字解析、层约束）
 → Elab.Driver（Records/Derive 展开 → 双向精化、定义性相等、终止与覆盖率检查）
 → Lowering.Program（擦除视图 → Core → IR、表示与入口分类）
 → Native.Module 或 Wasm.Module（IR → 汇编 / WAT → cc / wasm-tools）
```

唯一装配：`compile` / `build` / `pack` 与语言夹具共用这条链；`check` 只跑精化与代码生成检查。
入口符号：`Driver.Dt.Check.dtCheck*`、`Driver.Dt.Emit.dtSplitProjectParts`、
`Driver.Dt.Eval.dtEvalFile`、`Loader.Load.loadProject*`、`Elab.Driver.elabProgramFull`、
`Lowering.Program.*`、`Vuna.Target.Native.*`。

## 包与区域

- `packages/shared/`：`base`（标准库）、`prelude`（内建层）、`compiler-base`、`ir`、
  `vunac-frontend`、`vunac-loader`、`plugin-kit`。
- `packages/compiler/`：`vunac`（薄入口）、`vunac-driver`、`vunac-core`、`vunac-elab`、
  `vunac-lowering`、`vunac-native`。
- `packages/tools/`：`cli`、`toolchain`、`toolkit-core` / `toolkit-semantic`、`fmt`、`lint`、
  `lsp`、`repl`、`test`、`cost`、`dev`、`release`、`target-wasm`、`json`、`obs`、
  `vunac-tool-api`。

编译器闭包 = `packages/compiler/vunac/apps/Main.vuna` 的 import 闭包（含 shared 依赖与内建
native 后端）。`packages/tools/` 与 wasm 后端插件永不进入；黑名单在
`scripts/release/forbidden.txt`。

## 运行时与效应

唯一动作类型 `Eff r a`，入口 `main : Eff r a`。`Eff []` 是纯；内部可变状态用 `MutOp` 标记行。
宿主原语是隐藏的 `@vuna@prim_eff_*` / `@vuna@host@*`，只有 base handler 能关闭；用户面是
`Base.Effect.*` 标签 + handler。native 运行时带单线程 fiber 调度器与 GC。

## 工具与插件

入口二进制 `vuna` 只做插件发现与路由（`<exeDir>` / `$VUNA_EXEC_PATH` 上的 `vuna-*`）。
编译器与工具之间只经 `packages/tools/vunac-tool-api` 的 `Vunac.Tool.*` 投影交互。
工具侧命令在各自插件包；`vuna-dev` 提供仓库调试命令（`map`、`api`、`obs`、`ir`、`changed`）。

## 自举

`bootstrap.lock` 指向已发布产物（stage0）。链为：

```text
stage0（release-vunac） → stage1（.#src-vunac-stage1）
  → stage2（.#src-vunac-stage2） → stage3（.#src-vunac-stage3）
```

判据是 `stage2 == stage3`。发布时 stage2 还必须 `check --lib --app .` 通过。锚点只由
`scripts/release/pin-bootstrap.sh` 更新。

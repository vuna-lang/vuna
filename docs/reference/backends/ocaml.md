# OCaml 后端

本页覆盖 OCaml 后端：IR → OCaml 文本的表示与渲染、逐模块 split 输出模型、生成的 runtime、
入口模块与与 native / wasm 的分工。IR 契约见 [../compiler/ir.md](../compiler/ir.md)；
Lowering 的擦除 / 表示决策见 [../compiler/elaboration.md](../compiler/elaboration.md)。

## 形态

- 后端是独立包 `vuna-target-ocaml`（模块 `Vuna.Target.Ocaml.*`），**在 seed 闭包内**——
  编译器用它把自己编译成 OCaml。它只 import `vuna-ir` / `vuna-base` / `vunac-base`，
  不 import `Core` / `Elab` / `Intrinsics`。
- 后端分两层：`Model` + `Render`。`Target.Ocaml.Model` 是类型面 `OTy` / `OCtor` / `ODecl`
  与项面 `OPat` / `OTerm` / `ODef`，**不含目标文本**（运行时模板与内联内建展开是显式的
  `ORaw`）；名字编码、限定与括号在 `Target.Ocaml.Render`。
- 产物是 OCaml **源码目录**，不是二进制。编译链接由调用方执行生成的 `build.sh`
  （`vuna pack` 会在 codegen 后直接执行它）。

## 入口

| 位置 | 职责 |
| --- | --- |
| `Driver.SplitGen.generateDtSplitProgram` | **唯一** codegen 生成器：逐模块 split 的声明归属表与分文件装配（每单元经 `Lowering.Program` 出 `IrUnit`）；入口 `Driver.Dt.Emit.dtSplitProjectParts`（接口路径 `dtSplitProjectWithIfaces`） |
| `Driver.Split` | 输出文件模型与构建脚本：`SplitFile`、依赖序、按内容哈希增量的 `build.sh`（`buildScript` / `writeSplitFilesIfChanged`） |
| `Target.Ocaml.Decl` | 名字编码（sanitize / 前缀 / 保留字）+ 跨单元引用限定（`Unit.name`）+ IR 类型 / 声明 → 后端模型 |
| `Target.Ocaml.Term` | IR → 后端模型 + DT 运行时模板（`bi_*` / `dtp_*` / 宿主原语桥接）+ 定义位置表 / 异常报告器 + main 钩子；`IrRt` 的文本从 `Target.Ocaml.RuntimeSym` 查表 |
| `Target.Ocaml.RuntimeSym` | 契约的 OCaml 实现：符号 → OCaml 运行时表达式（`ocamlRtText`，按 `IrRtContractSym` 穷尽匹配）+ List 桥接 helper 名单 |
| `Target.Ocaml.UnitGen` | `IrUnit` 装配：open 头 + 类型声明 + List 桥接 + 分组正文 + 直接依赖表（`genUnitParts` / `genUnitText`） |
| `Driver.Compile` | `checkPackage` / `compileToDir`：包级检查、目录式 codegen、构建脚本执行、build meta |

## 表示

擦除型 codegen 用 `Core` 的 `Term` 视图生成原生 OCaml：

- 用户 `data` 编译成 OCaml 变体（每个族一个 `type 'a t_F = ...`）；`Int` / `String` 是语言
  primitive（OCaml `int` / `string`），`Bool` / `List` 是 `Core` 的普通 data：canonical
  `Core.Bool` 精化成 OCaml `bool`（`TBool`），`List` 按完整符号生成普通变体；`case` 编译成
  OCaml `match`，构造器直接构造变体。
- `Core.Nat` 不进运行时变体：零 / 后继、字面量与 `case` 降成 OCaml `int` 与 `if` / `let`
  （表示类别来自 `Vunac.Base.Intrinsics.canonicalFamilies` 的 `FamilyRepr`；Lowering 过滤族、
  把 `TNat` / 开放 Succ 链降成整数字面量、降级 Nat case，后端只渲染），算术走 `bi_nat*`。
- 运行时表示由 `Core.rigIsErased` 判定（0 擦除，1/ω 保留）。**例外（`resIdx i o` 这类擦除
  依赖）**：运行时类型在 OCaml 里不可命名时（卡住的类型族应用）整个字段用不透明值 `Obj.t`、
  构造子实参插 `Obj.magic`（判据 `ctorOpaqueFlagsOf`）；表达式位置的 binder 使用由精化器插
  隐藏 cast `prim_erase`（求值期恒等消去）。
- **零成本表示**：`Lowering.TypeRender` 对 `newtype` 产出 `IrUnboxedDecl`（渲染成 OCaml 类型
  别名而不是变体，如 `type t_UserId = int`）；构造子应用在 Lowering 就只保留单字段
  （`MkWrap 1` → `1`），构造子 `case` 与 catch-all 首分支降成 `IrLet`。
- 代码质量要点：
  - **依赖分组**（函数级 SCC）：用 Kosaraju 求函数依赖分量（`Ir.Analysis.assembleGroupNames`，
    结果带 `irGroupIsRec`），自 / 互递归分量才用 `let rec ... and ...`；
  - **比较运算符特化**：精化期按实参类型把 `==` `/=` `<` `<=` `>` `>=` 重写为 `bi_eq_int` /
    `bi_eq_str` 等单态 helper；其它类型走 `Eq` / `Ord` 字典参数；
  - **短路**：`a && b` / `a || b` 在精化期降成 `TIf`，左侧能决定结果时不求值右侧；
  - **字符串拼接**：`++` 走 `bi_concat`（OCaml `^`）；
  - **零参定义求值一次**：零运行时参数的顶层定义直接生成 `let v_x = body`；递归组里零参
    非构造子 RHS 报 `CG_RecursiveValueDefinition`。

## 输出模型（唯一：逐模块 split）

`compile` / `build` / `pack` / seed 都走同一个 `Driver.SplitGen`。每个 `SplitFile` = 编译
单元名 + 磁盘相对路径 + 文本 + **直接依赖单元列表**（含 `Vuna_runtime`、不含自身；runtime
单元依赖为空，其余只记实际引用到的单元，不是「所有前序单元」）：

1. `Vuna_runtime.ml`：`dtRuntimeWith`（`Target.Ocaml.Term`）= 运行时常量 + `dt_def_locs` 定义
   位置表（mangled 值名 → `定义名 (相对路径:行)`，路径来自 `IrShared.irSharedDefLocs` +
   增量路径的 `extraDefLocs`，已按模块根 / 包目录归一）+ `dt_report_exn` 未捕获异常报告器
   （见 [../tooling/debugging.md](../tooling/debugging.md)）；
2. 每个源码模块一个 `.ml`，磁盘路径 = 完整模块名（`Vunac.Frontend.Parser` →
   `Vuna/Compiler/Frontend/Parser.ml`、`Base.Data.List` → `Base/Data/List.ml`；拓扑序）。
   OCaml 编译单元名是去掉包前缀后点转 `_d` 的扁平名（`Frontend_dParser` / `B_dData_dList`）。
   文件头**只** `open Vuna_runtime`，没有 open 链；跨单元引用（值 `v_*` / 构造子 `C_*` /
   类型 `t_*`）一律渲染成 OCaml 限定名 `Unit.name`（如 `B_dData_dList.C_List_Cons`），同单元
   内仍是裸名。名字只编码**本地段**：单元内的声明共享同一个模块前缀，所以 `A.B.foo` 写成
   `v_foo`；`List` 桥接放在声明 `List` 族的模块文件里；
3. `Main.ml`：入口模块 `Main` 的 datas + defs + `main` 钩子（入口文件里的 `data` 也必须发
   进来）；首行是 `Printexc.record_backtrace` 序言，钩子在 `try` 内执行入口动作；
4. `build.sh`：不在生成器内，由 `Driver.Compile.compileToDir` 用 `Driver.Split.buildScript`
   写盘；`vuna pack` 随后执行它。

**不生成 `.mli`**。文件划分只由源码顺序与名字决定，不依赖时间 / 环境（确定性）；无法归属的
`DtDef` / `DtData` 报清晰错误，不静默丢弃。

### build.sh

`build.sh` 的内部只有一份单元表（`@` 分隔并行层，其余行 `单元 源路径 直接依赖...`，拓扑序），
编译调用、stamp 与链接顺序都从它派生。构建先把源路径映射到 `.vuna-build/<单元>.ml`
（gitignore 的 scratch；根单元跳过），再在映射目录里编译 / 链接，因此调试信息与回溯里的
文件名仍是单元名。干净构建（无 `.cmx`）在 `JOBS<=1` 时一次 `ocamlopt` 编译全部源码，其余
情况按依赖分层（`depth(u) = 1 + max(depth(dep))`，同层单元互不依赖），层内 `&` + 层末
`wait` 并行；每单元 stamp 只含自身 `.ml/.mli` 与**直接依赖**的 `.stamp` 内容哈希。链接顺序
= 拓扑序。依赖图是精确 DAG（没有「全序 open 链 / 文件顺序即依赖顺序」模型）。

编译 flag 统一为 `-g -w -a+39 -warn-error +39`；`build.sh` 按文本里是否出现 `Unix.` 决定链不
链接 `unix.cmxa`。

## 生成的 runtime

运行时前导代码在 `Target.Ocaml.Term.dtRuntime` / `dtRuntimeWith`：

- `dtRuntimeWith` 按程序级旗标（`IrShared` 的 `irSharedUsesFloat` / `irSharedUsesTrace` /
  `irSharedUsesObs` / `irSharedUsesHost` / `irSharedUsesEff`）**按需追加**运行时段：不引用
  浮点 / tracing / 观测 / 宿主 / 效应机器的程序，产物里根本没有那些代码（关闭口径下产物逐
  字节不变）。调度器 runtime 不存旗标：动作入口（`dtp_sched_main`）与观测各自触发它。
- 字符串 / 数组 / 字节缓冲 helper（`dtStrRuntime` / `dtArrRuntime` / `dtBufRuntime`）另按
  **剪枝后保留单元**的文本里是否引用对应 helper 名决定：纯数值程序的 `Vuna_runtime.ml` 不带
  `bi_str*` / `dt_show_string` / `dtp_array*` / `dtp_mbuf*`，因此 `String` / `Bytes` / `List` /
  `Array` / `Char` 整串 stdlib 模块都不进产物启动路径。
- 异常报告器（`dtReporterRuntimeWith`）用字符 / 字节原语实现位置表扫描与帧名解析，同样不
  引用这些模块。
- 观测段（`dtObsRuntime`）提供 `dtp_obs_*`：级别读取、span、计数、日志、CPU 采样
  （`ITIMER_PROF` + `SIGPROF`）、内存采样（`Gc.Memprof`）与 `at_exit` flush；规范见
  [../tooling/observability.md](../tooling/observability.md)。
- 宿主原语段（`dtHostRuntime`）是唯一引用 Unix（`Unix.stat` / `gettimeofday` / `readlink`）的
  块；原语语义见 [../language/primitives.md](../language/primitives.md)。

只用 OCaml 标准库 + Unix，不依赖解释循环。

## 命令边界

| 命令 | 行为 |
| --- | --- |
| `vuna compile` | 只产源码目录，成功静默（不写 `build-meta.json`、不调 `ocamlopt`） |
| `vuna build` | 默认输出到 `<PKG-DIR>/.output`（`--out DIR` 覆盖），codegen 后执行 `build.sh` 链接 |
| `vuna pack` | codegen 后直接执行 `build.sh`；`--no-compile` 只产源码 |

workspace 根是多包时 `--out DIR` 落在 `DIR/<包名>`，最终二进制是 `DIR/<包名>/bin/<包名>`；
无 `--out` 时各成员写自己的 `<包目录>/.output`。确定性、build meta 与增量语义见
[../tooling/packages.md](../tooling/packages.md)「构建确定性与增量」。

## codegen 夹具基线

codegen 健康由**固定夹具**度量：`packages/vunac/test/corpus/codegen/` 是冻结的包（data /
多构造子、case、record、class / instance / deriving、as-pattern、where / let 多 clause、List
结构递归、Int 相等、零参定义、动作 / do、`prim_*` 的 `Eff` 包装、跨模块 split）。
`checks.vuna-metrics` 用 `vuna pack --no-compile` 生成它，剔除标准库 / 内建模块与 runtime
产物后，用 `nix/tools/metrics.sh` 与 `checks/data/codegen.baseline` 做**精确基线**比较。
输入固定，所以任何漂移都是 codegen 输出变化，必须复核后更新基线；盲区是 base / runtime
自身的 codegen。种子尺寸不设门槛（绝对 bytes / lines 随功能增长，只作参考）。

## 与 native / wasm 的分工

- OCaml 后端是语义参考实现与自举宿主；native / wasm 各自实现运行时子集，未实现的符号在 IR
  校验阶段拒绝。
- `Eff` 在 OCaml 目标层仍是 thunk，走 `Ir.Direct` 的 do 链融合与 `__direct` 双发射；
  native / wasm 走 `Ir.Cps` + 显式效应机器（native 另有 tail-resumptive 的 direct 路径，
  见 [native.md](native.md)）。
- 三个后端共享 `Ir.TailMark` / `Ir.Simplify` 等 IR pass；OCaml 不跑 `Ir.Simplify`
  （`ocamlopt` 自己做同类化简），也不发射尾调用标记以外的特殊调用约定。

## 相关阅读

- IR 数据模型、运行时契约与 codec：[../compiler/ir.md](../compiler/ir.md)
- 编译链与 Lowering 决策：[../compiler/pipeline.md](../compiler/pipeline.md)、
  [../compiler/elaboration.md](../compiler/elaboration.md)
- 调试（位置表、异常报告器）：[../tooling/debugging.md](../tooling/debugging.md)
- 观测运行时：[../tooling/observability.md](../tooling/observability.md)
- 另两个后端：[wasm.md](wasm.md)、[native.md](native.md)
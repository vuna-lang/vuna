# 编译链与层职责

本页覆盖编译器各层包（`vunac-frontend` / `vunac-core` / `vunac-loader` / `vunac-elab` / `vunac-lowering` / `vunac-native` / `vunac-driver` / `vunac`）的编译流水线：层的顺序与职责、每层入口符号、
`check` / `compile` 走哪段，以及 Core → IR → 后端的边界。逐模块签名与行数用
`vuna-dev api` / `vuna-dev map find` 查，不在这里手写。精化器内部规则见
[elaboration.md](elaboration.md)，IR 与后端契约见 [ir.md](ir.md) 与
[../backends/index.md](../backends/index.md)。

## 层的顺序

```text
源文件
 → Frontend     词法 / 无损 CST / 语法 / AST 投影 / vuna.toml / 包图 / 规范编码
 → Loader       模块图 / flatten / fixity / 宏展开 / 名字解析 / 地址与编译器身份 / 层约束
 → Core         类型论项与值、NbE、定义性相等、Core 规范编码
 → Elab         双向精化（签名、data / class / instance、定义体、终止性、用量）
 → Lowering     擦除、表示与形态决策、入口分类 → Ir；Core 侧程序级检查
 → Driver       装配 / 输出模型 / 缓存 / 后端分派 / 编译器 CLI
```

代码按**消费者边界**拆包：每层一个包，包间依赖由各包 `vuna.toml` 的 `[dependencies]`
声明、由 loader 在 import 时强制；包内方向用 `[layers]`（越层报 `LD_LayerViolation`；
语义见 [../tooling/packages.md](../tooling/packages.md)「层约束」）。各包模块全部在 `[export]` 里，
没有内部模块，消费方直接 import 具体子模块。native 后端在 `packages/compiler/vunac-native`，
wasm 后端插件在 `packages/tools/target-wasm`；两者都只消费 `vuna-ir`。

## 各层职责与入口

| 层       | 职责                                                                                                                                                                                                                               | 入口符号                                                                                                                                                                                 |
| -------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Frontend | 字符游标与 token、带 trivia 的无损 CST（`renderCst` 可逐字节还原）、offside layout parser 同时产出 AST 与建树事件、`vuna.toml` 语义模型、包图与文件级包上下文、AST / 包内容的规范编码                                              | `Frontend.Parser.parseSource` / `parseSourceDetailed` / `parseHeaderTokens`、`Frontend.Packages.Pkg.contextForFile`、`Frontend.Canonical.*`                                              |
| Loader   | 模块根与 import 边、展平（`Core` 恒可见，`Base` 必须显式 import）、内置宏展开、按可见表重排 fixity、把完全应用的 `$` / `                                                                                                           | >` 还原成普通应用、名字解析、符号选择器生成、内容地址与编译器身份、层约束检查                                                                                                            | `Loader.Load.loadProject` / `loadProjectModules` / `loadProjectSource`、`Loader.Resolve.resolveProgram`、`Loader.Expand.expandDecls`、`Frontend.Fixity.reorderProgram`、`Loader.ContentAddress.addrOf`、`Loader.CompilerId.compilerIdOf` |
| Core     | `Term` / `Value` / `Rig` / `Level` / `Sols` 的唯一数据定义；beta 求值、delta 展开、内建归约、quote / normalize；定义性相等与元变量求解；Core 规范编码                                                                              | `Core.Eval.eval` / `force` / `normalize` / `quote`、`Core.Conv.conv` / `solveMeta`                                                                                                       |
| Elab     | 签名量化与约束拆分、data / record / class / instance / deriving 精化、双向 term 检查、case 索引合一与覆盖性、实例搜索、终止性、整程序用量检查                                                                                      | `Elab.Driver.elabProgramFull` / `elabProgramFullWithAux` / `goalsOfProgram`、`Elab.Term.inferE` / `checkE`、`Elab.Case` / `Elab.Match` / `Elab.Data` / `Elab.Class` / `Elab.Termination` |
| Lowering | **Core 的唯一消费者**：擦除（binder / 实参 / 分支）、表示决策（record 字段表、newtype、构造子对齐与不透明 cast、Nat 降级）、形态判定（内建饱和内联、`++` 展平）、入口分类（动作 vs 值、展示函数、宿主 handler）；Core 侧程序级检查 | `Lowering.Program.lowerUnitOf` / `lowerProgramOf` / `lowerEntryOf`、`checkProgramOf` / `checkProgramCodegenOf`、`Lowering.ErasedView.eraseTerm`、`Lowering.Checks.*`                     |
| Driver   | 包级 check / compile 入口、逐模块输出模型、声明归属、精化单元读写、DT 路径的阶段拆分、后端分派、`vunac` 自身 CLI                                                                                                                   | `Driver.Compile.checkPackage`、`Driver.Owner.splitMetaOf`、`Driver.Iface.elabUnitOfPackage`、`Driver.Target.compileBackend`、`Driver.CompilerCli.runCompilerCli`                         |

## 编译链数据流

`check` 与 `compile` 共用同一条加载与精化链，区别只在收尾：

1. `Frontend.Packages.Pkg.contextForFile` / `contextForDir` 给出唯一 `PackageContext`
   （最近 manifest + 依赖闭包；无 manifest 为 base-only）；
2. `Loader.Load.loadProject*` 解析 import 图并展平（内部名字带模块前缀；包入口按路径
   得到普通模块 `Apps.Main`，`main` 是普通导出名；匿名 ad-hoc 单文件没有前缀），
   随后 `Loader.Expand` 在名字解析前展开内置宏；
3. `Loader.Resolve` 做名字解析；内建 arity 与签名全部来自 `Vunac.Base.Intrinsics`，
   没有 manifest 能力 / 特权检查；
4. `Elab.Driver.elabProgramFull` 产出 `DtProgram`（datas / defs / classes / insts）：
   record 声明直接精化，`deriving` 从字段表展开，多 clause 与嵌套模式经模式矩阵降级；
5. `Lowering.Program` 把本次程序的 datas / defs 降成 `Ir`（`checkProgramOf` 跑程序级检查，
   `lowerUnitOf` 出 `IrUnit`，`lowerEntryOf` 出 `IrEntry`）；`check` 只调
   `checkProgramCodegenOf`，不装配 IR、不生成代码；
6. `Lowering.Program.lowerModulesProgramOf` 按模块 lowering 后装配成 `IrProgram`：每个
   单元先得到规范化 binder 身份的 `IrUnit`，装配时重算程序级 SCC、把各定义的 binder
   编号串成互不相交的区间，再摊平成后端的单单元形状（`IrShared` + 一个 `IrUnit` +
   入口）。`VUNA_IR_ASSEMBLY=0` 保留整程序单单元 lowering 作对拍开关；`VUNA_IR_CACHE=1`
   额外读写模块级 `IrUnit`（opt-in，见 [cache.md](cache.md)）。`checks.ir-module-audit`
   同时守模块切片、native 文本与缓存一致性。native / wasm 走
   `Driver.Target.compileBackend`（native 进程内代码生成，wasm 编码 IR 后交
   `vuna-target-wasm` 插件进程）。

包级 check 的检查面由 `--lib` / `--app` / `--tests` 选择（默认 `--lib`，多个 flag 可叠加，
`--all` 打开全部）：`--lib` 以 `[export].modules` 为根，没有 `[export]` 的入口包以 `lib/`
全部模块为根；`--app` 检查 `apps/Main.vuna`；`--tests` 用测试上下文检查 `tests/` 下的全部模块
（不只用例）。未给 scope flag 时默认 `--lib`；纯入口包（没有 `[export]` 也没有 `lib/`）
回退 `--app`。

`--tests` 在测试文件足够多（≥ 20）时先按 lib 面预热（本包导出面 + 测试依赖；缓存命中时只读
对象库）：测试模块的类型来自这些接口，lib 有错就直接失败。之后每个测试文件只精化自己
（同包没有接口的模块按源码精化）；接口按该文件的 import 闭包按需补表，`AuxCache` 跨文件
传递。文件 ≥ 8 时按文件进程分片，分片只读接口、父进程按片序拼接输出（`VUNA_CHECK_SHARDS`
覆盖片数）；文件更少或预热不划算时，片内走全量单文件路径。

单文件夹具没有单独的加载路径：它按最近 `vuna.toml` 取包上下文（无 manifest 为 base-only），
之后与包内模块走同一展平 / 精化 / 代码生成——只有包上下文不同，没有第二套加载语义。

`check` / `build` 可以只精化本包声明、把依赖压成闭合的精化单元；命中判定与失效规则见
[cache.md](cache.md)。

## Core → IR → 后端的边界

| 边界           | 规则                                                                                                       |
| -------------- | ---------------------------------------------------------------------------------------------------------- |
| Core 的消费者  | 只有 `Lowering.Program`（以及 Core 侧的 `Lowering.Checks`）。擦除、表示、入口分类都在这一步决定            |
| 后端输入       | 只有 `Ir`。native 与 wasm 都只对接 IR，不 import `Core` / `Elab` / `Intrinsics`                            |
| 声明归属与装配 | `Driver.Owner` 可以 import `Elab` 的声明表；声明归属只通过 `splitMetaOf`，Lowering 仍是 Core 的唯一消费者  |
| 名字           | IR 节点里只有源码名与闭合的运行时符号；`v_` / `t_` / `C_` 前缀、转义、`Unit.` 限定、运行时表达式都属于后端 |
| 确定性         | 同一 IR 的文本产物逐字节确定；文件划分只由源码顺序与名字决定，不依赖时间 / 环境                            |

接口摘要（TTC 式精化单元）、输入摘要与编译器身份见 [cache.md](cache.md)；IR 数据形状与
运行时契约见 [ir.md](ir.md)。

## 优化级别与作用域

优化不是单独一层：级别（`--opt 0..3`）只选 **vuna 侧 IR 管线**的 pass 集合与预算；上游的
项级改写与外部工具各自的优化都不受它控制，也不承诺外部优化器的行为。

| 位置                   | 做什么                                                                                   | 粒度                           | 是否受 `--opt` 控制                               |
| ---------------------- | ---------------------------------------------------------------------------------------- | ------------------------------ | ------------------------------------------------- |
| `Elab`                 | 类型驱动的项改写：比较运算符单态化、`&&`/`                                               |                                | `降`TIf`、Nat 字面量 case 降 `bi_eq_int` 链       | 项  | 否（语义/表示需要） |
| `Lowering`             | 擦除、表示决策、内建饱和内联、`++` 展平、已知字典投影、Nat 字面量折叠、effect 路由 id 化 | 项 / 函数体                    | 否（产物形状）                                    |
| `vuna-ir` / native     | `Ir.Simplify`（known-ctor / β / 平凡 let）与 native pass 链                              | 函数体 / 调用点 / SCC / 整程序 | 是                                                |
| wasm 后端              | host-rewrite / prune / CPS / ANF / 尾标记                                                | 整程序                         | v1 接受但不改变（代码生成优化属于 `binaryen -O`） |
| 宿主 `cc` / `binaryen` | 小函数内联、常量折叠 / 传播、局部优化                                                    | 单元 / 整模块                  | 否（外部工具自己的级别）                          |

级别的集合、预算与 pass 作用域（`Vuna.Ir.PassTable` 的 `OptLevel` / `OptConfig` /
`PassSpec.psScope` / `psCache`）只在 [ir.md](ir.md) 定义；本页只保留「哪些位置受 `--opt`
控制」这一层。整程序 pass 只能随整程序产物缓存，其余才可能按模块缓存；`cache.md` 的
「Core / Ir 不建域」政策不变，`PcModule` 的 IR 缓存在接入前仍每次重算。

## 通常连带改动

| 改动                                                                   | 需要同步的位置                                                                                                                                                                                                                                               |
| ---------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| 新增语法                                                               | `Frontend.Ast`（构造子）→ `Frontend.AstWalk` 的构造子表（新增构造子漏接即编译失败）→ `Frontend.Parser` / `Frontend.Cst`（表面形状）→ `Frontend.Reserved`（合成名）→ `Loader.Resolve`（如需解析规则）→ `Elab` → 工具侧 `Toolkit.TypeRender` / `Fmt` / `Index` |
| 新增内建 / 原语                                                        | `Vunac.Base.Intrinsics`（语义真源）+ `Ir.RuntimeContract`（契约名 / 桥接标记）+ 各后端运行时表（wasm `Wasm.Runtime`、native `Native.Runtime`）；漏一处在下一次 check 报内部错                                                                                |
| 新增 IR 节点                                                           | `Ir.Model` + 全部显式遍历表（`irChildren` / `irSizeChildren` / 结果类型 / 作用域校验 / 三张收集表，均不用 `_` 兜底）+ `Ir.Validate` + `Ir.Codec` + 两个后端                                                                                                  |
| 新增诊断码                                                             | 对应 `Base.ErrorCatalog` 域枚举（构造子携带模板）→ 码映射 / 模板穷尽匹配 → 结构化夹具与 `checks/data/diag-*` 登记，见 [diagnostics.md](diagnostics.md)                                                                                                       |
| 改编译器闭包（`vunac*` / `compiler-base` / `ir` / `base` / `prelude`） | 自举锚点必须能编译新源码；锚点前进靠发布后 `scripts/release/pin-bootstrap.sh` 更新 `bootstrap.lock`，见 [bootstrap.md](bootstrap.md)                                                                                                                         |
| 改 `packages/compiler/vunac*/` 源码                                    | 先确认自举锚点能编译新源码；要用新语法时先以旧语法落地、发布并 pin 锚点、再用新语法                                                                                                                                                                          |

## 相关阅读

- 精化器内部规则：[elaboration.md](elaboration.md)
- IR 与后端契约：[ir.md](ir.md)；两个后端：[../backends/index.md](../backends/index.md)
- 精化单元与命中判定：[cache.md](cache.md)
- 自举锚点与 fixed point：[bootstrap.md](bootstrap.md)
- 子系统地图与「改一处 → 跑什么」：[../../architecture.md](../../architecture.md)

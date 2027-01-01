# 架构

vuna 是单一依赖类型路径（DT）的编译器与工具链：检查、精化与代码生成只有一套实现。
本页是架构总览；语言语义见 [language.md](language.md)，编译器与运行时实现见
[compiler.md](compiler.md)，工具使用见 [tooling.md](tooling.md)，流程与门禁见
[process.md](process.md)。

## 编译链

```text
源文件
 → Frontend.Lexer / Parser
 → Frontend.Packages.Pkg（manifest / workspace / 依赖闭包）
 → Loader.Load / Resolve（import 图、fixity、名字解析、层约束）
 → Elab.Driver（Records/Derive 展开 → 双向精化、定义性相等、终止与覆盖率检查）
 → Lowering.Program（擦除视图 → Core → IR、表示与入口分类）
 → Native.Module（IR → 汇编 → cc）
```

`elab` / `build` 与语言夹具共用这一条链、同一套精化结果；`elab` 只跑精化与代码生成检查并写
接口缓存，`build` 复用精化结果再做 lower / codegen（`--emit-only` 只产后端文件集）；lowering
按模块持久化 `ModuleIR`，装配层从模块产物重组程序 IR。`CheckedModule` / `ModuleIR`
按模块依赖闭包 / 消费事实定址，不把入口或整程序类型/摘要混入共享模块产物：
同一共享模块在不同入口、不同 app 或 elab / build / LSP 下复用同一份产物；入口壳、入口收尾
合成定义与优化派生克隆只属于最上层 Product / 装配根，不写回模块缓存。native 整程序 pass
与 ASM 生成作为 Product 层临时结果，不持久化模块级 ASM。命令选择规则见
[tooling.md](tooling.md)，各阶段实现细节见 [compiler.md](compiler.md)。

## 包与默认包角色

仓库有六个包：

- `packages/prelude/`：语言隐式内建模块 `Prelude`，随编译器安装分发并作为隐式内建层加载。
- `packages/base/`：标准库 `Base.*`，随编译器安装分发并作为显式 import 的标准库。
- `packages/compiler/`：前端、加载器、精化、降级、native 后端、编译器 API 与驱动。
- `packages/fmt/`：源码格式化器库 `Fmt`（解析表面事实 → 规范打印），只依赖 compiler。
- `packages/test/`：测试夹具库 `Test.*`，随编译器安装分发并隐式注入。
- `packages/vuna/`：唯一入口应用，无 `lib/`；编译器命令与 `test` / `fmt` 命令的实现都在
  `apps/` 下，通过 `[app-dependencies]` 组合 compiler 与 fmt（依赖方向 `vuna → fmt → compiler`）。

`Prelude`、`Base`、`Test` 是三个默认包角色（`prelude` / `base` / `test`）：默认提供者由 vuna home
的 `lib/vuna/default-packages.toml` 映射到 `lib/vuna/packages/{prelude,base,test}`，依赖拓扑固定为
`base → prelude`、`test → prelude + base`、普通包 → 三者。根 manifest（workspace 根或单包根）
可用 `[override.dependencies]` 整套覆盖三个角色；override 对整棵依赖闭包生效，成员与依赖包
自己的 override 不生效，普通 `[dependencies]` 中的角色别名不参与解析。没有 vuna home 且没有
完整 override 时，普通包加载报缺少默认包清单。用户依赖方向由 manifest 与 loader 强制，vuna
应用通过 `[app-dependencies]` 组合 compiler。

## 统一入口

只有一个可执行文件 `vuna`：编译器命令（`elab` / `build` / `help` / `version`）与 `test` /
`fmt` 同进程分发，由 `Apps.Main` 直接路由到各自实现。`Prelude` / `Base` / `Test` 源码分别随安装
分发到 vuna home 的 `lib/vuna/packages/{prelude,base,test}`，默认映射与 override 见上节。
编译器与工具运行时从源码加载它们，不再内嵌精化产物；发布产物只有 `vuna` 与 vuna home，不含 `.s`
（自举与发布链见 [compiler.md](compiler.md) 与 [process.md](process.md)）。

## region 与生命周期

`Region` 是与 `Type` 同宇宙的不透明擦除索引类型（见 [language.md](language.md)）：无构造子、
无运行时值、不得作运行时值类型；合法 region 项由作用域 / 借用包装的隐式 binder 引入，句柄
（`STRef` / `Borrow` / `MutArray` / `MutDynArray` / `Arena`）以 `s : Region` 索引携带 home
region。类型层细节与用户可见规则以 [language.md](language.md)、[ownership.md](ownership.md)
为真源；IR 与摘要实现细节以 [compiler.md](compiler.md) 为真源，本页只固定方向与边界：

- **outlives 方向**：外层 region outlives 内层 region，兄弟 region 不可比较；值从 region
  `r` 流向上下文 region `r'` 要求 `r` outlives `r'`。只通过词法作用域嵌套与跨函数摘要约束
  检查，不新增用户签名里的显式 outlives 语法，不实现完整 Rust lifetime / NLL。
- **方向规则**：嵌套类型 `Box s (Box t a)` 中 `t` outlives `s`；结果类型里出现的 region `r`
  流向调用方 active region，要求 `r` outlives 调用方 active。不可变纯值从年轻 region 逃到
  老 region 只允许经登记的提升 / 复制边界；线性 / owned / 可变句柄 / 借用视图禁止复制提升。
- **region 多态与 capability**：`{s : Region}` binder 就是全称量化的 region 索引参数，函数
  可对调用方 region 多态并在调用点实例化；访问 / 分配可变 region 要求对应 `st s` 能力行，
  不新增用户面 capability 语法。
- **跨层唯一来源**：Lowering 从 Core 定义类型派生 region 图（region 参数个数、参数与结果所在
  region、签名 outlives）并记录定义体内的借用作用域事实（`drsBorrowScopes`），写入
  `IrDefBody.defRegionSig`；分配事实与函数摘要（`iafsRegionArity` / `iafsResultRegion` /
  `iafsParamRegions` / `iafsOutlives` / `iafsCaptureRegions` / `iafsBorrowConstraints`）只消费该
  事实。借用作用域以 `IrRegionBorrow sid` 表示，闭包捕获借用视图时进入捕获 region，摘要同时
  携带借用作用域“不逃逸 + 契约种类”约束。摘要进入接口哈希、codec 与 native 缓存 key，不进入
  用户类型或定义性相等。
- **非目标**：跨 effect handler / fiber 的长寿命借用与返回借用的完整推断不属于本层。

## effect flow 与线性检查

effect 元数据显式携带独立的控制流 flow（`EffectUnrestricted` / `EffectLinear`）：`linear
effect` 与内部标签 `io` / `st` 为线性；普通 `effect` 即使只有 `fun` 操作也不自动线性。语义与
用户面规则以 [language.md](language.md) 为真源，元数据 / 行表示 / IR 透传与检查实现以
[compiler.md](compiler.md) 为真源；方向边界如下：

- **行线性单一来源**：Core 行条目按 effect 身份查 `DtEffect.dtEffectFlow`；空行线性，行拼接
  两边都线性才线性，线性行可弱化为普通行；阶段 1 开尾 / 未解行保守非线性，qualified row 留待
  阶段 2。IR 行用闭合布尔字段保留线性事实，进入 codec 与模块缓存摘要。
- **检查边界**：线性值（`Rig1` binder）在 effect / handler 调用后仍存活时，要求该调用行线性；
  跨 `handle` 时被处理 effect 与 residual row 都必须线性。默认内部 handler 模板无线性资源跨过
  时不触发拒绝。
- **非目标**：专门的 one-shot continuation 类型、`linear ctl` continuation 捕获 / 逃逸规则与
  effect 行多态（`LinRow` / qualified row）属于阶段 2；标准效应已按 tail-resumptive / aborting 拆分：
  `console` / `clock` / `env` / `fs` / `stdin` / `tty` 为 `linear effect` + `fun`，`process` 保持普通
  `effect`。

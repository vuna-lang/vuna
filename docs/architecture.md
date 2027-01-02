# 编译器架构与分层

仓库是 workspace 多包布局；标准基础库在 `packages/base`，编译器按层拆为多个包：

```text
packages/base/               标准基础库：Base.Basic / Base.Prelude（仅精选重导出）/
                             Base.Class.* / Base.Instances.* / Base.Data.* /
                             Base.Internal.*
packages/test/               通用测试框架（Test.Manifest / Types / Runner / Process / Executors）
packages/compiler-common/    Compiler.Common.Util / Ids（编译器专用公共逻辑）
packages/compiler-surface/   Compiler.Surface.*
packages/compiler-core/      Compiler.Core.*
packages/compiler-codegen/   Compiler.Codegen.*
packages/compiler/           编译器库：Compiler.Tool.Test.Driver / Runner 与编译器集成测试
packages/vuna/               单一 vuna 入口应用：apps/Main.vuna
```

## 依赖方向

```text
base                  <- 无内部包依赖
test                  -> base
compiler-common       -> base
compiler-surface      -> base, compiler-common
compiler-core         -> base, compiler-common, compiler-surface
compiler-codegen      -> base, compiler-common, compiler-core
compiler              -> base, compiler-common, compiler-surface,
                         compiler-core, compiler-codegen, test
vuna (app)            -> base, compiler-common, compiler-surface,
                         compiler-core, compiler-codegen, compiler, test
```

- `Compiler.Common.*`：编译器专用公共内容，包含通用 helper 的重导出、编译器诊断、
  fresh ID 计数、C 标识符清理、模块路径映射等；通用数据结构与工具已迁入 `packages/base`。
- `Compiler.Surface.*`：`Syntax` / `Ast` / `Fixity` / `Lexer` / `Parser` / `Loader` / `Manifest`；
  `Manifest` 解析 `vuna.toml` 包/workspace 清单与依赖图；TOML 解析器位于
  `packages/base/lib/Base/Internal/Toml.vuna`（模块 `Base.Internal.Toml`）。
- `Compiler.Core.*`：core IR、类型/效应/QTT、`Resolve/*`、`Infer`、`ModuleCheck`、
  `ModuleResolve`、`Normalize`、`Program`、`Specialize`。
- `Compiler.Codegen.*`：`Common` / `Dce` / `FreeVars` / `Lambdas` / `Rep` /
  `LlvmEmit` / `LlvmExpr` / `Llvm`（唯一后端：LLVM IR；输出单文件 `.ll`，显式 CFG 与
  drop 栈；标量 typed
  representation 在表达式/局部变量/函数与 lambda 参数上去装箱；标量函数生成 typed 核心
  加 boxed VnFn 包装并支持标量返回值，标量 case/模式匹配与常用标量 builtin 原生 lowering；
  闭元组/闭记录内联为 LLVM first-class aggregate（boxed 字段递归 retain/release，支持构造/
  投影/更新/模式与聚合 ABI），其余边界保持 boxed `Val`。发布路径使用 `clang -O1`；
  本地开发可用 `--backend llvm-tpde`，由 TPDe 快速编译（大聚合在函数边界转 boxed，
  TPDe 不可用/失败时自动回退 `clang -O0`）。
- `Compiler.Tool.Test.Driver` / `Runner`：`vuna test` 的驱动生成、编译引导与多进程调度，
  依赖 `Test` 包完成实际执行；各包测试的 executor 函数由驱动按 `case.toml [executors]`
  映射静态导入。
- `packages/vuna`：单一入口应用，`apps/Main.vuna` 路由 `check` / `run` / `build` /
  `emit-llvm` / `test` / `version`；CLI 通过 `selfExe` 定位自身 vuna home。

## 默认包与 vuna home

安装布局为 `bin/vuna` 与 `lib/vuna/`：

```text
lib/vuna/layout
lib/vuna/packages/base/               默认基础包（含 Base.Prelude）
lib/vuna/packages/test/               默认测试框架包
lib/vuna/runtime/                     vn_rt.c / vn_rt.h 运行时源码
lib/vuna/default-packages.toml        默认包角色到包目录的映射
lib/vuna/build-version
```

仓库外运行时，CLI 从 `selfExe` 推导前缀并解析标准库、运行时与默认包依赖；仓库内
`resolveStdlib` / `resolveRuntime` 优先识别 workspace 与显式 `--stdlib` / `--runtime`。
`Manifest` 在相对路径依赖缺失时，允许 `base` / `test`（以及兼容别名 `prelude`→`base`）
回退到 vuna home 的默认包目录。语言层保持显式 `import Base.Prelude`，不隐式注入 Prelude。

依赖方向由包清单的依赖声明与编译器 Loader 在解析时报错保证：跨包导入必须声明对应层级依赖、
包依赖与模块 import 均不允许成环；层间约束由上述依赖图与 code review 维持。

## 状态归属

- `Base.Internal.Util`：通用数组/Map/字符串/路径 helper（内部模块）；
- `Base.Basic`：编译器 core contract 数据定义（`@role` 绑定核心类型/构造子语义）；
- `Base.Data.Nat`：Nat 运算与 `@opaque("type.plus") @role("core.type.nat.plus") type Plus n m` 类型层加法角色；`Base.Data.Vec` 的列表/向量互转角色为 `core.vec`；
- `Base.Prim`：`@opaque` 原语类型（`Array`/`Map`）与底层 array/map/record 等内部 intrinsic 契约；String/IO/Nat/Bits/Tuple/Show 的 `@builtin` 绑定位于各自归属模块（`Base.Data.String`/`Base.IO`/`Base.Data.Nat`/`Base.Data.Bits`/`Base.Data.Tuple`/`Base.Class.Show`）；
- `Compiler.Core.Tables`：`gRoleTypes`/`gRoleCtors`/`gRoleClasses`/`gRoleMethod*` 与 `gTypeRoles` 保存源码声明到 canonical 角色（`core.*`、`role.class.*`、`role.*`、`core.type.nat.plus`）的注册表；类型检查、特化与代码生成只按角色查找核心语义；
- `Compiler.Core.Syntax`：`canonicalBinOp`/`canonicalUnOp` 将源码运算符映射为编译器内部 ID（`bin.add`/`bin.eq`/`bin.bind` 等），Resolve 之后的 Infer/Specialize/Normalize/Emit 只处理这些内部 ID；编译器生成的 panic/deriving-show 通过 `gBuiltins` 中的 intrinsic ID 绑定（`panic`、`show.value`），不依赖 Base 源码绑定名；
- `Base.Prelude` 仅做显式精选重导出；
- `Compiler.Common.Ids`：`Counters` 与 `fresh*Id`、`varCount`、`lamCount`；
- `Surface.Fixity`：`gFixities`；
- `Surface.Loader`：`RootPaths`、`gLoadOrder`、`gLoaded`、`gVisiting`、`gModuleOrigins`、
  `gPackages`、`gPkgVisiting`；包上下文按 `test > app > lib` 与依赖作用域解析导入；
- `Core.Tables` / `Core.Types` / `Core.Resolve.Scope` / `Core.Normalize` / `Core.Program` / `Core.Specialize` 等；
- `Codegen.Common`；`Codegen.Rep`（`Int/Nat`、`Float`、`Char`、`Bool`、
  `Unit` 标量表示与类型→Rep 映射）；`Codegen.LlvmEmit`（IR 状态、runtime 声明、drop 栈、
  字符串常量）与 `Codegen.LlvmExpr`（表达式/模式/尾部调用 lowering，含 typed lowering 与
  box/unbox 边界）、`Codegen.Llvm`（模块组装）；`Core.Syntax.RTypedE` 保存特殊化后的
  表达式类型标注（`rxTypedTy`），syntax accessor 透明剥离该标注；
- `Test.Process` / `Test.Runner`：测试临时目录与执行状态。

## 测试体系

- 顶层 `test` 包只提供通用基础设施：`Test.Manifest`（`case.toml`、`[executors]` 映射与
  family 展开）、`Test.Types`、`Test.Runner`、`Test.Process`、`Test.Assert`；
- 各包在 `tests/Tests/*.vuna` 中定义自己的 executor 集合，名称带包短前缀且全局唯一：
  `base-*`、`common-*`、`surface-*`、`core-*`、`codegen-*`、`compiler-*`、`test-*`；
- `base` / `compiler-common` 使用直接调用库函数的 `unit` executor；`compiler-surface` /
  `compiler-core` 主要使用 `check` / `check-error`；`compiler-codegen` 负责 `run` /
  `runtime-error`；`compiler` 负责 CLI、workspace、package 集成；
- 每个 `case.toml` 的 `[executors]` 将名称映射到 `Module.function`，
  `vuna test <包>` 生成静态 driver 并编译执行；`scripts/vn.py test` 预检 executor 前缀与跨包重名；
- 各包测试仅通过 `[test-dependencies]` 依赖 `test`；`test` 包依赖 base，基座包的测试
  依赖通过测试依赖的延迟加载避免环。

## 后续

- 版本约束、lockfile、registry/git 依赖；
- `[export].modules` 清单约束；
- 继续扩充标准基础库 (`packages/base`) API 与运行时语义；正式 `Container` / `Effect`
  模块按 0.2 路线图在 Phase 3 从零设计（旧 vuna bench 占位兼容层已移除）。

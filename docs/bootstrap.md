# Bootstrap 子集与自举编译器（B1–B6）

本仓库是 vuna 0.2 主线：前端语法沿用 vuna 写法，目标是 Koka 式效应系统 +
Idris2 式 QTT/依赖类型 + 自举 + LLVM 原生后端 + 无 tracing GC。

**B1 已完成自举，B2 已完成基础类型检查，B3 已完成效应系统，B4 已完成 QTT + 依赖类型，
B5 已完成线性所有权 + Perceus 风格 RC（无 GC），B6 进行中（已完成前端语法/标准库扩充、
编译器内部 typed ADT/record 重写与锚点切换，以及 backtick 中缀、`where` 局部绑定、
字面量扩展和更多标准库组合子）**：
`packages/vuna/apps/Main.vuna` 及其 `packages/compiler/lib/Compiler/` 下的模块
（`Base` / `Surface` / `Core` / `Codegen` / `Tool` 分层，详见 `docs/architecture.md`）是用 Bootstrap 子集本身写的完整编译器（词法 / 语法 / 模块加载 /
名字解析 / 类型/效应/QTT 检查 / 引用计数代码生成 / CLI），能编译 Bootstrap 子集
并能编译自身。B0 曾用 Python 写一次性 stage0 引导编译器；B1 自举完成后 stage0
已从仓库删除（git 历史保留），当前唯一编译器实现是 `packages/vuna/apps/Main.vuna`。

**自举锚点**：`bootstrap.lock` 指向预发布/发布产物的 `bin/vuna` 与 vuna home；
`v0.2.0-alpha.0` 由迁移时一次性 clang 构建的预发布产物初始化，后续版本由
`release.yml` 的 stage0→stage3 自举链产生并用 `scripts/release/pin-bootstrap.sh` 更新
（不得手改 `bootstrap.lock`）。自举固定点在**生成的 LLVM IR** 上（stage1 → stage2
生成的单文件 IR 逐字节一致），验证见 `scripts/vn.py check-selfhost`；发布链同时断言
stage2 与 stage3 二进制一致。C 代码生成后端已移除，`runtime/vn_rt.c` 作为运行时保留。
当前 B1–B6 编译器已实现无 tracing GC 的引用计数回收，并在 B6 开始用新特性（typed
ADT/record、依赖类型标准库、跨列索引覆盖）重写自身；完整 typed 编译器重写与更多
前端/标准库特性仍在继续。

## 目录

```text
vuna.toml                 [workspace] 成员声明
packages/base/            标准基础库（Base.Basic / Base.Prelude / Base.Class.* /
                          Base.Instances.* / Base.Data.* / Base.Internal.*）
packages/test/            顶层测试基础设施包（Test.Manifest / Types / Runner /
                          Process / Executors）
packages/compiler-common/ Compiler.Common.Util / Ids（编译器专用公共工具、ID 计数）
packages/compiler-surface/ Compiler.Surface.*（Syntax / Fixity / Lexer / Parser /
                          Loader / Manifest）
packages/compiler-core/   Compiler.Core.*（core IR / Types / Effects / Resolve /
                          Infer / ModuleCheck / ModuleResolve / Normalize / Program / Specialize）
packages/compiler-codegen/ Compiler.Codegen.*（Dce / FreeVars / Lambdas / Common /
                          Rep / LlvmEmit / LlvmExpr / Llvm）
packages/compiler/         lib/Compiler/Tool/Test/{Driver,Runner}.vuna 与编译器集成测试
packages/vuna/             apps/Main.vuna（单一 vuna CLI 入口）
runtime/                  最小 C 运行时 vn_rt.h / vn_rt.c
bootstrap.lock            自举锚点（预发布/发布产物 URL 与 sha256）
examples/                 hello 等示例
scripts/                  仓库管理 CLI vn.py、gate.sh、release/ 与共享实现 vnlib/
```

## 流水线

```text
.vuna 源文件
 → lexer（缩进布局 INDENT/DEDENT/NEWLINE，字符串插值）
 → parser（表面语法 + 类型签名 AST）
 → loader（路径推导模块名，lib/ 与 apps/ 根，import 图）
 → resolve（名字解析 / import 与 export / 模式与构造子检查 / IR）
 → typecheck（B2：ADT / 记录 / 泛型 / 穷尽匹配；B3：效应行 / 声明 / handler；
              B4：多重量 / 擦除 / 依赖 Pi / 归纳族 / 终止）
 → normalize（core `RBlock` 语句表 → `RLet` / `RStmt` / `RBind` 序列节点）
 → specialize（类型类单态化重写，`RBind` 解析到具体 `Monad` 实例方法）
 → codegen（IR → 单文件 LLVM IR；效应操作 / handle → 运行时调用）
 → clang（--cc 可覆盖）+ runtime/vn_rt.c → 原生可执行文件
```

B2 解析完整类型签名 / 构造子类型 / 记录字段类型，并在 resolve 之后对带类型
签名的定义做类型检查（详见下文“B2 类型检查”）。B0 stage0 曾为后续阶段预留
`TyFun.effect` / `multiplicity` 等类型 AST 字段；自举编译器在 B2–B4 内重新实现
完整类型 / 效应行 / QTT 表示与检查，避免迁移一次性引导实现。

## 模块与导入

- 不写 `module` 声明；模块名由路径推导：`lib/X/Y.vuna` → `X.Y`，
  `apps/Main.vuna` → `Apps.Main`。包根为最近的含 `[package]` 的 `vuna.toml` 祖先目录；
  未传 `--root` 时 CLI 会自动向上发现包根（显式 `--root` 优先）。
- 包清单支持 `[dependencies]` / `[app-dependencies]` / `[test-dependencies]` 三组本地
  path 依赖（`name = { path = "..." }` 或 `[dependencies.name] path = "..."`）。
  `lib/` 模块只能使用 `[dependencies]`；`apps/` 追加 `[app-dependencies]`；`tests/` 追加
  `[test-dependencies]`。同包内模块解析优先级为 `tests/ > apps/ > lib/`，可见范围按上下文限定；
  依赖只暴露 `lib/` 模块、只允许直接依赖；缺失路径、依赖环、同名模块歧义均报错。
- `[workspace] members = [...]` 声明成员包；`vuna check <workspace 根>` 会先校验成员
  （目录存在、包清单合法、包名唯一）再逐成员独立执行 check。
- `import Mod` 引入模块导出的值/构造子/类型，同时注册模块名末段限定符。
- `import qualified Mod as Alias` 只注册限定符 `Alias`，不引入未限定名字。
- `import Mod as Alias` 两者都注册。
- 可选选择性导入：`import Mod (Map(..), foo, Bar(Baz))`。
- `export import Mod` / `export module Mod` 重导出；可用同样的选择性列表。
- `export module Mod as Alias` 以命名空间 `Alias` 重导出 `Mod`；导入该模块的代码可用
  `Alias.member` 访问 `Mod` 的导出项。
- 不再有隐式 Prelude：需要时显式 `import Base.Prelude`（精选重导出）或按需导入 `Base.Basic` / `Base.Class.*` / `Base.Data.*` 等模块；底层原语类型（`Array`/`Map`）与 array/map/record 等内部 intrinsic 通过 `import Base.Prim`；String/IO/Nat/Bits/Tuple/Show 的 `@builtin` 绑定声明在各归属模块（如 `Base.IO`、`Base.Data.String`）。
- 声明注解：`@builtin("string.length")` 绑定 `export axiom` 声明到内部 intrinsic ID；`@opaque("array")` 声明原语类型；`@role("core.bool")`/`@role("role.class.eq")` 及构造子/类方法上的 `@role(...)` 绑定 compiler canonical 角色；`@opaque(...) @role("core.type.nat.plus") export type Plus n m` 声明类型层运算角色（见 `Base.Data.Nat`）。未知/重复属性、错误目标或普通模块使用注解都会报错；注解仅允许出现在受信任标准库模块（当前为 `packages/base/lib` 下的 Base 模块）。
- 核心角色（`@role`）：`Base.Basic` 绑定 `core.unit`/`core.bool`/`core.maybe`/`core.list`/`core.result`/`core.ordering`/`core.nat` 及全部构造子角色；`Base.Class.*` 绑定 `role.class.*` 与 `role.eq.*`/`role.ord.*`/`role.num.*`/`role.fromInt.fromInt`/`role.show.show`/`role.functor.*`/`role.applicative.*`/`role.monad.bind`；`Base.Data.Nat` 绑定 `core.type.nat.plus`；`Base.Data.Vec` 绑定 `core.vec`。编译器核心逻辑通过角色表识别核心类型、类方法与类型层运算，用户自定义同名 `Nat`/`Bool`/`Eq`/`Plus` 等不会触发内建语义。运算符在 Resolve 阶段统一映射为内部 ID（`bin.add`/`bin.eq`/`bin.bind` 等）；编译器为 guard panic 与 `deriving Show` 生成内部绑定到 `panic`/`show.value` intrinsic，不依赖具体 Base 源码名字。
- 声明前加 `export` 导出；`export data T(..)` 同时导出构造子，`export data T`
  仅导出类型；`export record R` 导出记录类型；`export newtype` 同 data。
- `newtype` 在 B0 按单构造子 data 处理，不做透明去装箱。

## 声明

- `data Name params... : Type where`（也接受 `data Name(..) : Type where`）：
  缩进块中逐行声明构造子 `Ctor : T1 -> T2 -> ... -> Name ...`。构造子的运行时
  arity 为非隐式顶层箭头的数量；前导 `{a : Type} ->` 隐式 binder 被擦除。
  `where` 前的结果 kind 被跳过（仅解析）。
- `newtype Name params... : Type where` 同上。
- `record R where`：缩进块逐行字段 `field : Type`。记录值在 B0 是结构化表示。
- 函数子句：`f pat1 pat2 = expr`，同名多子句按顺序模式匹配，arity 必须一致；
  无参数子句 `x = expr` 是顶层值（惰性 thunk，首次引用求值并缓存）。
- 类型签名：`name : Type`，与子句分开；B2 检查签名与类型，B3 检查效应行，B4 检查
  多重量、依赖索引与终止/覆盖。
- `axiom name : Type` 仅作为类型声明占位被解析，不产生运行时实体。
- `effect name`：缩进块声明效应操作，语法见下文“B3 效应系统”。
- 不支持：一等 `handler` 值（旧 B0/B1 边界；B6 第九阶段已支持）、`effect` 参数
  （B6 第九阶段已支持）等历史边界；`class` / `instance` / `deriving` 已在 B6
  第五/十五阶段支持（单参数类型类 + 单态化特化）。

## 布局与表达式

- 使用缩进布局（空格，禁止 tab）。块用于 `where`、`let ... in`、`case ... of`、
  `= / then / else / =>` 后的缩进分支。
- 顶层声明各占一行；多行表达式可以用括号包裹（括号内忽略换行与布局）。
  不在括号内时，应用/操作符不会跨逻辑行继续；构造子带参数出现在子句参数
  或构造子参数位置时必须加括号（如 `f (Just x) ys`、`f (x :: xs) ys`），
  模式或 `case` 分支里可写 `Just x`。
- 注释：行注释 `-- ...`；可嵌套块注释 `{- ... {- ... -} ... -}`（跨行会更新位置）。
- 标识符：字母/下划线开头，可包含数字和 `'`（如 `prime'`）。
- 表达式：
  - 整数字面量（支持十进制、`0x`/`0X` 十六进制、`0b`/`0B` 二进制、`0o`/`0O`
    八进制以及数字间 `_` 分隔）；字符串字面量（转义 `\n \t \r \a \b \f \v \\ \" \0`）。
  - 三引号多行字符串 `"""..."""`：允许换行；支持同样的转义与 `${expr}` 插值。
  - 字符串插值 `"a=${expr}b"` / `"""...${expr}..."""`：只支持 `String` / `Int`
    （运行时按值类型转换）。
  - 变量、构造子、限定名 `Alias.member`；字段投影 `p.field`。
  - 应用：空白并置 `f a b`；支持柯里化、部分应用、函数作为值。
  - 运算符优先级：`$` < `||` < `&&` < 比较 `== != < <= > >=` < `::` < `++` < `+ -`
    < `* / %` < backtick 中缀 ``x `f` y``（左结合，脱糖为 `f x y`）；一元 `-`。`$` 是
    低优先级右结合应用运算符，解析时直接并入应用链（`f $ x` 等价于 `f x`，
    `f $ g $ x` 等价于 `f (g x)`）；`==` / `!=` 是结构相等（Int / String / data /
    tuple / record）；有序比较支持 Int 与 String；`++` 是字符串拼接。
  - `if cond then a else b`；`case e of` 缩进分支 `pat => expr`。
  - `handle comp` 后接缩进 handler 子句（B3，见下文）。效应操作按名字直接调用
    （如 `ask 1` / `get ()`），不提供 `perform` 语法。
  - `do` 块：显式引入的函数体/分支体/表达式通用顺序块（多语句函数体或分支体必须写
    `do`）；缩进语句为表达式语句 `e`、`let x = e`、`pat <- e`，最后一条必须是表达式。
    `do` 本身不绑定 Monad：无 `<-` 时是普通顺序块，非末尾表达式丢弃结果但要求类型为
    `Unit` 或带非空效应；`pat <- e` 是唯一的 monadic 提取，同一块内 `<-` 统一到同一个
    monad `m`，块尾需显式得到 `m T`（通常 `pure ...`），效应行与 monad 相互独立。
    `let` 绑定与 monad 续延中的普通效应语句按顺序进入后续作用域。核心 IR 中 `do`
    先解析为 `RBlock` 与 `CoreStmtKind`（`CsLet` / `CsExpr` / `CsBind`）语句表并直接
    由类型检查器检查；随后 `Core.Normalize` 将语句表降低为嵌套的 `RLet` / `RStmt` /
    `RBind` 序列节点，`RBind` 再由单态化阶段解析到具体 `Monad` 实例的 `>>=` 调用。
  - `let`：块式 `let` 换行缩进绑定 `x = e`、局部函数 `f x = e`
    （非递归，等价于 lambda 值）以及模式绑定 `(a, b) = e`，最后 `in expr`；
    也支持行内 `let x = e in body`。绑定顺序求值。
  - lambda：`\x => e`、`\x y => e`、`\(x : T) => e`；参数可以是简单模式
    （复杂模式在 lambda 内部转成匹配）。
  - 列表字面量 `[]`、`[e1, e2]`、cons `e1 :: e2`（映射到作用域中的
    `Cons` / `Nil` 构造子）；元组 `(a, b, ...)`；`()`（Unit）。
  - 记录字面量 `{ x = 1, y = 2 }` 与简写 `{ x, y }`；更新 `{ p | x = 3 }`；
    投影 `p.x`。记录字段用全局字段 id 动态查表（B0 无静态类型定位）。
- 模式：
  - `_`、变量、整数字面量、字符串字面量、构造子 `C p1 p2`、元组 `(p1, p2)`、
    列表 `[]` / `[p1, p2]` / `p1 :: p2`、记录 `{ x = p, y }`、开记录
    `{ x = p, .. }`、as-pattern `name@pat`、Unit `()`。
  - 同一条子句/分支内重复绑定变量报错；构造子参数个数不匹配报错。
- 类型语法（B2–B4）：基础类型名、应用 `List a` / `Vec n a`、元组 `(a, b)`、
  记录 `{ x : T }`、`()`、箭头 `A -> B`、隐式 binder `{a : Type} -> B`、
  显式 binder `(x : A) -> B`、多重量 binder `(0 x : A) ->` / `(1 x : A) ->`、
  效应箭头 `A ->{row} B`。B4 起隐式 binder 在运行时擦除并保留为推导/索引变量，
  显式 binder 名可出现在返回类型（依赖 Pi），多重量进入使用检查；`Type 1` 级别
  解析后忽略（暂不检查宇宙层级）。
- 括号内布局块（第七阶段）：`(case ... of ...)` 与 `(let ... in ...)` 可在括号内
  按缩进跨行书写；解析器用 token 行列信息切分分支/绑定表达式（不依赖硬布局
  token）；顶层缩进规则不变。

## B2 类型检查

B2 在自举编译器内部实现了一个面向当前子集的静态类型检查器：

- **解析完整类型**：函数签名、`data` 构造子类型、`record` 字段类型和类型参数
  都保存为表面类型 AST，再解析为内部类型（类型变量、`TyFun`、`TyCon`、元组、
  结构记录、动态 `Any`）。
- **ADT 与构造子**：检查构造子返回类型必须是声明的 ADT（类型参数数量匹配）；
  构造子获得泛型 scheme，在表达式和模式中按 scheme 实例化检查；模式参数个数
  沿用名字解析期的检查。
- **记录**：`record` 声明解析为闭的结构记录模板（支持类型参数）；记录字面量、
  投影、更新、闭/开记录模式按字段集合与字段类型检查（开记录投影使用开放记录
  约束）。当前 `record` 类型按结构记录展开，不引入名义身份。
- **泛型与签名检查**：带签名定义按 Hindley–Milner 风格检查：类型签名中的类型
  变量在检查定义体时作为 rigid 变量（防止签名的类型变量被错误合并/过度泛化），
  使用多态值/构造子/导入函数时实例化为 fresh 类型变量；带 occurs check。
  局部 `let` / `lambda` 做单态推断，暂不做局部 let 泛化。
- **穷尽匹配**：对带签名函数的多子句和带签名定义体内的 `case` 做模式矩阵
  穷尽检查，覆盖 ADT（含泛型 `List` / `Maybe` 等）、`Bool` / `Unit`、
  元组、记录、嵌套构造子以及字面量配合通配兜底；缺少分支报错。
- **类型错误**：不匹配、记录缺字段/未知更新字段、非穷尽匹配、字符串插值
  非 String/Int、条件非 Bool、运算符类型错误等都会在编译期报错。负例位于
  `packages/<pkg>/tests/check_errors/`，`scripts/vn.py test` 会同时运行正例与负例。
- **Gradual 边界（B2 临时策略）**：没有类型签名的顶层定义（以及 `axiom`）在
  B2 中视为动态 `Any`，不检查其函数体（否则当前用结构化记录/数组编写的自举
  编译器自身无法通过）；`arrayGet` / `mapGet` 等动态原语也返回/接受 `Any`。
  带签名的定义中若调用未签名定义则得到 `Any`。B6 用 typed data 重写编译器源码
  后逐步去掉这条边界。
- **B2 阶段的边界**：B2 当时尚不检查效应行与多重量（效应行已在 B3 补上；多重量、
  依赖类型、终止性/覆盖以外的模式约束、类型参数擦除等留给 B4–B5）。

## B3 效应系统

B3 实现了 Koka 式的效应行多态、`effect` 声明、handler 与一次性续延运行时。

### 效应行语法

- 箭头行：`A ->{e1, e2} B`、纯箭头 `A -> B`（等价于 `{}`）、
  `A ->{io} B`、`A ->{ask | r} B`、`A ->{r} B`。
- 效应名必须是已声明的 `effect` 名或内置 `io`；未声明的全小写名字当作行变量
  （例如 `r`）；`| r` 显式写行尾变量。行变量会进入 scheme 量化，使用点以
  fresh 柔性变量实例化，带签名定义体内以 rigid 变量检查。
- 效应行按“标签集合 + 行变量集合”表示；子类型关系为 `actual ⊆ expected`
  （纯函数可用于期望任意效应的位置），柔性尾变量可吸收剩余标签/变量；handler
  从被处理计算的效果行中删除所处理 effect 的标签，剩余行与 handler 子句体效应
  合并到外层。
- 内置 IO 原语（`print` / `println` / `eprint` / `eprintln`、`readFile` /
  `writeFile` / `fileExists`、`system`、`exit`、`argCount` / `argAt`、
  `spawnProcess` / `waitProcessAny` / `selfExe` / `cpuCount`）的类型带
  `{io}`；字符串、数组、Map、`firstOf`/`secondOf` 等保持纯。入口 `main` 的签名
  效应行只允许空行或 `io`（未在入口处理的非 io 效应编译期报错）。

### `effect` 声明

```vuna
effect ask
  ctl ask : Int -> Int

effect state
  fun get : () -> Int
  linear ctl put : Int -> Unit
```

- effect 名必须全小写；操作支持 `fun`、`ctl`、`linear ctl`、`final ctl`。
- 操作签名是柯里化函数类型 `arg1 -> ... -> result`；操作名进入值作用域，直接
  按饱和应用调用（如 `ask 1`、`get ()`），调用点把所属 effect 标签加入当前效应行。
- 操作类型与普通声明一样可引用当前模块的 ADT / 记录类型；`fun` / `ctl` / 等
  kind 会与 handler 子句交叉检查。

### `handle` handler 与一次性续延

Bootstrap 子集用缩进块代替真实 vuna 的 `{ ... }`：

```vuna
runAsk : (() ->{ask} Int) -> Int
runAsk comp = handle (comp ())
  return x -> x + 1
  ctl ask n k -> k (n + 42)

runGet : (() ->{getter} Int) -> Int
runGet comp = handle (comp ())
  return x -> x
  fun get -> 7
```

- `return` 子句可选，最先出现且最多一次，把被处理计算的答案转换为 handler 答案；
  省略时等价于恒等。
- `fun op pats... -> body`：子句体求值为操作结果，然后自动恢复一次续延。
- `ctl op pats... k -> body`：显式绑定一次性续延 `k : opResult -> answer`；子句可以
  调用 `k` 恢复、直接返回结果（丢弃续延/abort），重复调用 `k` 会在运行时 panic
  `one-shot continuation resumed more than once`。
- `linear ctl` 当前按 `ctl` 同样解析/运行时处理（线性使用的静态检查留给 B4）；
  `final ctl` 子句不带续延参数，直接返回 handler 答案（abort）。
- 当操作签名只有一个 `()` 参数时，handler 子句可省略该 Unit 参数（如
  `fun get -> 7`）；其他参数模式目前限定为变量、`_` 或 `()`。
- 一个 handler 必须覆盖其处理 effect 的所有操作（缺少报错），操作 kind 与声明不一致
  会报错。`handle` 被处理的表达式是动作体，其效果行去掉被处理 effect 标签后与
  handler 子句/return 子句的效应合并。

### 运行时模型（B3 handler）

- 每个 `handle` 在堆上创建 `HandlerFrame`，用 `ucontext` 为被处理计算分配独立
  C 栈（当前 1 MiB）；操作调用 `rt_perform` 查找当前活动 handler 链上最近的
  匹配帧并切换到 handler 调度上下文。
- 续延 `k` 是一个闭包，封装 `ContObj`（保存被挂起的 `ucontext`）；一次性标志
  防止重复恢复。被处理计算正常/恢复运行完成时，调度循环执行 `return` 子句；
  嵌套 handler 通过父链与挂起栈链传播未匹配的操作。
- 仍未实现 GC / 栈回收：abort 丢弃的续延与 handler 栈按现有“无 GC”策略暂时泄漏，
  留待 B5 Perceus RC / QTT 处理。

### B3 当前边界

- 不支持 effect 参数（声明 header 中的参数暂被忽略）、跨模块 effect 导出/导入、
  一等 `handler` 值、`with`、`do`/`perform`、效应行中的参数化标签（如 `state Int`
  只按标签名处理）以及 `handle` 的 `{ ... }` 花括号语法。
- `linear ctl` 续延的“恰好使用一次”使用检查已由 B4 补上（按出现次数统计）；
  `final ctl` 更细的静态限制仍未实现；handler 子句 kind 匹配、效应覆盖与运行时
  一次性检查保持。
- 与 B2 相同：未标注签名的顶层定义不检查类型/效应（当前自举编译器源码仍走该
  gradual 边界）。

## B4 QTT + 依赖类型

B4 在自举编译器类型检查器中加入了依赖 Pi、索引归纳族、多重量/擦除检查及结构终止
检查（仍是面向 Bootstrap 子集的受限片段）。B5 进一步把多重量/所有权约定落到运行时
引用计数与代码生成作用域 drop（见下文）。

### Pi、隐式 binder 与依赖类型

- 显式 Pi binder 可命名：`(n : Nat) -> Vec n a`；binder 名在返回类型中作为第一阶
  项变量使用。检查函数定义时按子句 fresh 实例化签名，并用模式对应的项（变量 /
  构造子如 `Zero`、`Succ n`）约束 binder 变量。
- 隐式 binder `{n : Nat}` / `{a : Type}`：
  - `Type` / `Row` 类型 binder 作为类型变量；
  - 其他类型（如 `Nat`）的 binder 作为可统一索引变量，在运行时**擦除**（不占
    函数/构造子运行期 arity，调用点也不传）。
- 类型层项语言是**第一阶**的：数据构造子（`Zero`、`Succ n` 等）与变量，通过
  `tyTermCon` 节点参与统一；不支持类型层普通函数调用/算术（如 `plus n m` 仅能
  作为未解释构造子或需显式定义数据构造子，尚无定义性归约）。
- 依赖模式匹配覆盖：`vhead : {n : Nat} -> Vec (Succ n) a -> a` 只写
  `VCons x xs` 分支即可通过覆盖检查，因为 `VNil` 的索引 `Zero` 与 `Succ n`
  不相容；`vlen : {n : Nat} -> Vec n a -> Int` 则需要 `VNil` 与 `VCons` 两支。
  当前不接受“不可能的显式分支”（会按普通类型不匹配报错），没有 `impossible`
  关键字。

### 归纳族（索引数据类型）

- `data` header 的 kind 决定类型参数数量：
  ```vuna
  data Nat(..) : Type where
    Zero : Nat
    Succ : Nat -> Nat

  data Vec(..) : Nat -> Type -> Type where
    VNil  : {a : Type} -> Vec Zero a
    VCons : {n : Nat} -> {a : Type} -> a -> Vec n a -> Vec (Succ n) a
  ```
- 构造子返回类型可写任意索引项（如 `Vec (Succ n) a`）；检查构造子返回类型是声明
  的类型族且参数个数匹配，构造子 scheme 参与普通表达式/模式统一。
- 构造子运行期 arity 仍只统计非隐式箭头；隐式索引参数运行期擦除。

### 多重量与擦除

- 显式 binder 多重量语法：`(0 x : A) -> B`（擦除）、`(1 x : A) -> B`（线性）、
  `(x : A) -> B`（默认 ω 无限制）；内部 `tyFun` 保存多重量与依赖 binder 变量。
- `0` 擦除：`(0 x : A)` 绑定的模式变量不得出现在运行期表达式里（可用于类型 /
  依赖位置）；隐式 binder 的运行期擦除已在代码生成中实现。显式 `(0 ...)` 参数
  目前仍保留运行期 ABI 槽位（静态擦除检查先做；B5 仍未去掉该 ABI 槽，布局/去槽留待 B6+）。
- `1` 线性：顶层函数线性参数必须是简单变量模式，并在函数体中恰好使用一次
  （当前按语法出现次数统计；不区分分支路径的按路径线性计数）；0 次/多次报错。
- `linear ctl` handler 子句的续延参数也检查恰好使用一次（同样按出现次数）。
- 局部 lambda 的 `(1 x : T)` 语法可解析但不做使用检查；构造子字段多重量暂不检查。

### 结构终止检查

- 带签名的函数若有直接自递归调用，每个递归调用必须至少在一个参数位置传入该位置
  模式中**严格子模式的变量**（如 `VCons x xs` 的 `xs`），否则报
  `termination check failed`。
- 覆盖检查（B2 模式矩阵）结合索引相容性跳过不可能构造子；覆盖/终止检查仅对带
  签名定义生效（gradual 边界）。
- 当前未检查互递归/间接递归/高阶递归；这些留待更完整的 totality 检查。

### B4 当前边界

- 类型层不支持通用函数定义性归约（`plus n m` 等）、等式类型/重写、Sigma/依赖记录、
  依赖 `record` 字段、GADT `impossible` 分支语法、宇宙层级检查；`Type 1` 级别忽略。
- 线性使用检查是简单出现次数统计，不做分支路径敏感精细核算；显式 `0` 参数运行期
  仍占槽；构造子字段多重量未检查；lambda 多重量未检查。
- 终止检查只支持直接结构自递归；互递归、间接递归、高阶递归未验证。
- 未签名顶层定义仍走动态 `Any`（自举编译器源码目前仍全部未签名），因此编译器
  自身尚未被 QTT/依赖/终止检查覆盖。

## B5 线性所有权与 Perceus 风格 RC（无 GC）

B5 用 **owned/borrow 所有权约定 + 引用计数** 取代“只 malloc 不释放”，不引入 tracing GC。

### 所有权约定与代码生成

- 运行时所有堆对象头 `Obj` 带 `rc`；分配时 `rc = 1`。运行时提供
  `rt_retain` / `rt_release`；`rt_release` 在 rc 归零时按对象种类递归释放子对象
  （ADT/Tuple、Record、String、Closure、Array、Map）并 `free` 内存块。
- 表达式求值结果为 **owned**：
  - 变量/参数/模式读取、访问器结果在返回前 `rt_retain`；
  - 函数调用、构造子、闭包创建、`arrayGet` / `mapGet` / `firstOf` / `secondOf`
    等按统一约定返回 owned 结果；
  - 函数/闭包参数按 borrowed 传入，需要保存时由 callee/容器 `rt_retain`。
- 构造器与容器在存储子值时 retain（`rt_alloc_adt`、`rt_tuple_make`、
  `rt_alloc_rec`、`rt_rec_set`、`rt_array_push`/`set`、`rt_map_set`、
  `rt_closure` 等）；Buffer/Record/Map 释放时递归 release 子值。
- 生成 C 用 `VN_OWN`（GCC/Clang `__attribute__((cleanup(rt_cleanup_val)))`）
  标记 owned 局部临时量，在词法作用域退出/函数返回时自动 `rt_release`。
  `rLet`、`rIf`/`rCase` 临时、调用实参、模式变量、record 更新中间值、闭包捕获等
  都遵循该约定。
- 静态零参构造子 `g_ctor_*` 与顶层值 thunk 的静态 cell 是进程级根：
  `vn_init`/首次求值取得一份长期所有权；读取器返回 `rt_retain` 的 owned 拷贝。
- 这是 Perceus 风格的 owned/borrow + 作用域 drop 约定；尚未实现 Perceus 的
  块复用（reuse/free-list）优化。
- 由于带 cleanup 的生成代码会抑制 C 编译器对深递归函数（词法/解析循环）的尾调用
  优化，运行时 `rt_init()` 在 `main` 开头把 `RLIMIT_STACK` 软限制抬高到 256 MiB
  （受硬限制约束），保证自举编译器自身深递归可运行。

### 验证与性能

- 新增 `packages/compiler-codegen/tests/run/refcount.vuna` 覆盖记录更新、闭包捕获、列表/递归与临时分配；
  全部 37/37 测试在 seed1/seed2 通过。
- 额外用 ASan/UBSan 编译非 effect 测试（`ASAN_OPTIONS=detect_leaks=0`）：未发现
  use-after-free/非法访问；LeakSanitizer 只报告少量进程级静态根（零参构造子全局，
  如 7 个对象 168 B）。
- 顺序 1 次 vs 10 次分配 1024B 字符串的 churn 递归程序峰值 RSS 约 6.79 MiB vs
  6.92 MiB，说明作用域 drop 确实回收堆对象。
- B4→B5 自举基线见 [docs/performance.md](performance.md)：前端 `emit-c` RSS
  峰值约 112 MiB → 62 MiB（-44%），耗时约 0.13 s → 0.28 s；完整构建（含 cc）
  约 4.1 s → 7.2 s（生成 C 更大导致 cc 更慢）。

### B5 当前边界

- Effect handler 的 `HandlerFrame` 已带引用计数，`K_CONT` 续延对象纳入普通
  RC（含 `value` 与帧引用）：正常完成/abort 时释放 handler 栈、操作表与帧，
  一次性续延随闭包释放；`perform` 的挂起参数与结果值也已配平。仍有边界：
  每次 `handle` 仍分配并释放一块 16 MiB ucontext 栈（未池化，完整 lowering 留待
  后续阶段）；被 `final ctl` 或未使用 `ctl` 丢弃的续延栈上由 `VN_OWN` 持有的
  临时堆对象不会执行 cleanup，仍会泄漏，需要显式 drop/effect lowering 解决。
- `rt_release` 采用有界递归（深度上限 256）快速路径，超限时切换到显式工作栈
  迭代释放；常见浅对象保持原有速度，长链表/深树析构不再递归爆栈。`Map` 使用
  线性探测 + 后移删除（不积累墓碑）并在低负载时缩容，反复增删不再导致容量无限增长。
- 未实现 Perceus 块复用/空闲池；没有 tracing GC，因而也不回收可变容器形成的
  环（当前类型系统/纪律尚未禁止所有环）；B6+ 需要结合线性所有权/容器不共享纪律。
- 显式 `(0 ...)` 参数目前仍占运行期 ABI 槽位（静态擦除检查已在 B4 做）；隐式
  binder 在运行期擦除。
- 依赖 GCC/Clang 的 `cleanup` 属性与 `ucontext`（`-std=gnu11`）；可选的
  `-DVN_STATS` 编译打开运行时分配/RC/handler 统计，`./scripts/vn.py perf --only runtime`
  与 `./scripts/vn.py asan` 提供内存/泄漏回归检查。

## B6 前端语法、标准库与编译器 typed 重写（第一阶段）

### 前端语法补全

- **嵌套块注释**：支持 `{- ... -}`，可嵌套；跨行注释保持行列号正确。未闭合报
  `unterminated block comment`（负例 `packages/compiler-surface/tests/check_errors/unterminated_block_comment.vuna`）。
- **三引号多行字符串**：`"""..."""` 允许跨行，支持普通字符串的转义与 `${expr}`
  插值；未闭合报 `unterminated triple-quoted string literal`
  （负例 `packages/compiler-surface/tests/check_errors/unterminated_triple_string.vuna`）。正例见
  `packages/compiler-surface/tests/check/syntax.vuna`。
- **带 `'` 的标识符**：首字符仍为字母/下划线，后续允许 `'`（如 `prime'`）。
- **Backtick 中缀**（第二阶段）：``x `f` y`` 左结合、优先级 8（高于 `* / %`），
  脱糖为普通应用 `f x y`；支持限定名（如 ``x `Mod.f` y``）。正例
  `packages/compiler-surface/tests/check/backtick.vuna`。
- **`where` 局部绑定**（第三阶段）：函数子句体后可用缩进 `where` 块定义局部绑定
  （单行或缩进函数体均支持，绑定语义同 `let`，可引用函数参数，按顺序求值）；正例
  `packages/compiler-surface/tests/check/where.vuna`。
- **字面量扩展**（第三阶段）：整数字面量支持下划线分隔与 `0x`/`0b`/`0o` 进制前缀；
  字符转义追加 `\a \b \f \v`；正例 `packages/compiler-surface/tests/check/integer_literals.vuna`。
- **自定义符号运算符与 fixity**（第四阶段）：声明 `infixl`/`infixr`/`infix` 优先级
  （0–9，支持逗号分隔多个运算符），定义写为 `(<+>) : T` / `(<+>) a b = ...`；
  自定义运算符按声明优先级与结合性解析并脱糖为普通函数应用；未声明时默认
  `infixl 9`。正例 `packages/compiler-surface/tests/check/operators.vuna`。
- **Type class / instance / deriving**（第五阶段）：
  - `class C a where` 带缩进方法签名；`instance C T where` 带缩进方法子句；
  - 方法调用在类型检查期按第一个参数的具体类型查找 `gInstances` 中的实例，
    并将实现函数填入方法调用的 `implBox`；实例方法生成合成顶层函数并参与类型/终止/
    覆盖检查；
  - `deriving (Eq, Show)` 可写在 `data` 块后（顶格或缩进均可）；`Eq` 脱糖为
    `x == y` 结构相等，`Show` 脱糖为内建 `showValue` 结构打印；同时 Prelude 提供
    `Eq`/`Show` 类及 `Int`/`String`/`Bool`/`Unit` 实例；
  - 基础实现（第五阶段）；第十五阶段扩展了运算符方法名、多约束、父类约束、
    参数化类型构造子实例头与泛型单态化，详见第十五阶段；
  - 正例 `packages/compiler-core/tests/check/typeclasses.vuna`、`packages/compiler-core/tests/check/typeclass_monomorphism.vuna`。
- **命名字段构造子 `C@{...}`**（第六阶段）：
  - `data` 构造子声明可写 `C@{ x : T1, y : T2 } : R`，运行时仍按字段顺序存储；
  - 表达式 `C@{ y = ..., x = ... }` 按声明字段名重排为位置参数，记录类型也支持
    `R@{ x = ..., y = ... }` 构造；模式 `C@{ x = p, .. }` / `R@{ x = p, .. }`
    支持部分字段与 `..` 开模式，未给字段补通配；
  - 正例 `packages/compiler-surface/tests/check/named_fields.vuna`。
- **括号内布局块**（第七阶段）：支持 `println (case x of\n  A => ...\n  B => ...)`、
  括号内多行 `let ... in ...`；正例 `packages/compiler-surface/tests/check/paren_layout.vuna`。
- **`impossible`、pattern guards、表达式类型标注**（第八阶段）：
  - `impossible` 可作为函数子句或 `case` 分支体；类型检查验证该模式与期望类型/索引
    不相容（利用构造子返回索引的 `tyCompatible`），可达分支写 `impossible` 报
    `impossible ... branch is reachable`；不可达分支跳过常规检查与终止检查，
    代码生成落为运行时 `match_fail` 兜底；
  - 顶层函数子句支持 `| cond = expr` pattern guards（行内或缩进块，多个 guard
    脱糖为嵌套 `if`，`otherwise` 作为兜底；无匹配时调用内建 `__vn_panic`）；
    Prelude 导出 `otherwise = True`；
  - 括号表达式支持类型标注 `(expr : Type)`（新增 `EAnnot`/`RAnnot`，类型检查
    统一标注类型并返回标注类型）；
  - 正例 `packages/compiler-core/tests/check/guards_impossible.vuna`、负例
    `packages/compiler-core/tests/check_errors/impossible_reachable.vuna`。
- **effect 参数、跨模块 effect、一等 handler**（第九阶段）：
  - `effect name params...` 接受零个或多个参数（也支持括号逗号形式），参数作为类型
    变量参与操作签名；当前行标签仍按 effect 名称匹配（参数化行标签如 `state Int`
    仍按标签名合并）；
  - `export effect` 导出 effect 名称与全部操作，import 模块后未限定或限定调用
    `Effects.ask` 均可用；handler 子句也支持限定操作名；
  - 一等 handler：`handler` 表达式在缩进子句中定义 handler 值（`return`/`fun`/
    `ctl`/`linear ctl`/`final ctl`），类型为
    `(Unit ->{handled | r} a) ->{r} b`；`with h comp` 将计算 `comp` 作为 thunk 传入
    handler 值并执行；handler 值是普通闭包，可绑定/传递；
  - 新增加速器包测试 `tests/packages/effects/`（库中导出带参数的 `state a` effect，
    app 导入 `ask` 并使用 handler 字面量/with）和 `packages/compiler-core/tests/check/effects_handlers.vuna`。
- **Char / Float / 完整转义**（第十阶段）：
  - `Char`：字符字面量 `'a'`、转义 `\'`、`\n`、`\t`、`\r`、`\a`、`\b`、`\f`、`\v`、
    `\0`、`\\`、`\"`、`\xNN`、`\uXXXX`；运行时独立 `K_CHAR` 对象，支持 Char
    模式、`==`/有序比较、`showValue`/字符串插值；内建 `charToInt`、`intToChar`、
    `charToString`；
  - `Float`：十进制浮点字面量（小数点/指数/下划线）、`+ - * /`、一元 `-`、
    比较、Float 模式、`showValue`/插值；内建 `intToFloat`、`floatToInt`、
    `strFromFloat`、`strToFloat`；
  - 字符串转义扩展支持 `\xNN` 与 `\uXXXX`（UTF-8 编码）；Prelude 增加
    `Eq`/`Show` 的 `Char`/`Float` 实例；
  - 正例 `packages/compiler-codegen/tests/run/char_float.vuna`、`packages/compiler-core/tests/check/float_patterns.vuna`。
- **类型别名、Sigma、等式与类型层归约**（第十一阶段）：
  - `type Name params = Type`（支持括号参数与普通参数），别名展开在 `applyTypeInfo`
    中按参数替换；可导出/导入；
  - Sigma 语法 `(x : A) ** B`：解析为带依赖 binder 的 `StSigma`，类型检查期展开为
    二元组类型（binder 作为一阶项变量参与索引统一），因而可用普通 `(a, b)` 构造/
    模式与 `fst`/`snd`；没有独立 Sigma 投影/消除器；
  - 等式类型 `a = b` 解析为类型层项 `Eq a b`；内建 `refl ()` 产生 `Eq t t` 并在
    统一时检查定义相等（当前未实现 `rewrite`/等式消除/传输）；
  - 类型层归约：`Base.Data.Nat` 以 `@opaque("type.plus") @role("core.type.nat.plus")`
    声明类型层加法 `Plus`，编译器按该 role 在 `core.nat.zero`/`core.nat.succ`
    上做定义性归约；`tyUnify`/`tySubsume`/`tyCompatible` 先归一化；Prelude 新增
    `vappend : Vec m a -> Vec n a -> Vec (Plus m n) a`；
  - 正例 `packages/compiler-core/tests/check/alias_sigma_eq.vuna`，负例
    `packages/compiler-core/tests/check_errors/bad_refl.vuna`（`Zero = Succ Zero` 的 `refl` 被拒绝）。
- **Bench 兼容与短期 `Base` 兼容层**（第十二阶段）：
  - `handle comp { fun/ctl ... -> ... }` 花括号 handler 语法已支持；
  - 函数值绑定 `f : () ->{r} T; f = e`（包括 `main = e` 与 thunk 式定义）按
    body 是否为函数自动包装/别名，`main` 为 Int 结果时按 vuna 规范输出（无强制换行）；
  - 布局扩展：多行缩进调用实参、缩进二元运算符续行、多参数 lambda 逗号
    `\a, b => ...`；`newtype X = Ctor T`、记录位置构造 `Point 0 0`、大写记录模式
    `Borrowed { ... }`、开放记录类型 `{ id : Int | r }`、类型中的整数字面量；
  - 效应行参数 `{st s}` 解析、宿主效应 `console/clock/env/fs` 映射、`now`/`getEnv`/
    `removeFile`/位运算/浮点 `sqrt`/`abs`/`floatToIntTrunc` 等内建；
  - 运行时：Prelude `Nat` 以机器 Int 表示（`Zero=0`/`Succ n=n+1`），`natFromInt`/`natAdd`/
    `natSub`/`natMul`/`natToInt` 内建；常态小整数仍为 tagged immediate，超出 63-bit
    范围的 64 位结果自动装箱为 `K_INT`，保证完整的 64 位补码回绕与位运算语义；
  - 代码生成：自递归尾调用循环化、互递归/尾调其他顶层函数经 `rt_tail_make`/
    `rt_force` trampoline 化；`Type` 层不检查的 `Int`/`Nat` 兼容、`List` 到 `Vec`
    的 short-term 兼容；
  - 简短类型类补强：实例头支持记录类型、`Eq` 的 `==` 方法别名、少数无具体静态类型
    的方法调用退化为运行时按值类型动态派发（`classes` 用例）；
  - 新增 `Base` 标准基础库（`Base`、`Base.Data.Bits/List/Vec`、
    `Base.Container.Array/Map/Queue/Ref/Borrow/MutArray/MutDynArray/Arena`、
    `Base.Effect.St`、`Base.Mut`），用 vuna-next 语法实现 vuna `Base` 的 API 子集；
    其中 `Base.Container.*` / `Base.Effect.St` / `Base.Mut` 是旧 vuna bench 占位兼容层，
    因 0.2 起不再保留旧 vuna bench 验收，已在 Phase 0 清理；
    运行 vuna bench 时用 `--root` 指向仓库根（跨包 helper 需放入 `<root>/lib/CrossPkg/`）；
  - 当时 vuna bench 93 个程序中对 golden 通过 **91/93**；剩余 `class_num` 与
    `class_hkt` 已在第十五阶段通过单态化类型类支持补齐，现为 **93/93**；
  - 正例新增 `packages/compiler-codegen/tests/run/bench_compat.vuna`（花括号 handler、`newtype =`、
    互递归尾调用、多行调用参数、`Nat` 运行时）。
- **编译规模优化与源码渐进切分**（第十三阶段）：
  - Prelude 精简：纯 bench 兼容字符串/列表操作（`strConcatMany`/`substring`/`repeat`/
    `startsWith`/`endsWith`/`trim`/`split`/`lines`/`unlines`/`join`/`concatMap`/
    `sortBy`/`mergeSort`/`range`/`MkUnit`/`Hashable`）移至
    `packages/base/lib/Base`，各 `lib/Base*` 模块通过 `export module Base.Compat`
    重导出；无 import 旧 bench 需要的 `toInt`/`plus`/`fromIntClamp`/`parseIntOr`/
    `parseNat` 仍留在 Prelude；
  - 代码生成可达性裁剪（DCE）：从 `main` 实体出发遍历已解析 IR，只发射可达的顶层
    函数/值/lambda；动态类型类方法调用会保守标记所有匹配实例方法；编译器生成的 C
    从 110,466 行/2,678,302 B 降到 104,695 行/2,553,029 B（`fn_*` 1,966 → 1,766）；
  - 编译器源码渐进切分：新增 `packages/compiler/lib/Compiler/{Ast,Util,State,Lexer,Parser}.vuna`，
    `Main.vuna` 从 8,905 行降至 5,944 行（各模块 165/150/49/613/2,203 行）；
    后续可继续把 Loader/Resolver/TypeChecker/Codegen 拆出；
  - `scripts/vn.py update-seed` 改为两阶段引导：先由当前 seed 编译当前源码得到 stage
    编译器，再由 stage 生成 seed1 C 并检查 seed2 固定点，使代码生成行为变更也能
    正确更新提交的 seed。
- **生成 C 的粗粒度切分（第十四阶段，默认 8 组）**：
  - 项目默认 `split = 8`；`--split N`（`N >= 1`）启用粗粒度多编译单元模式，
    `--split 0` 回到单文件输出；`emit-c` 不带 `-o` 时仍打印单文件 C 到 stdout；
  - `emit-c <entry> -o <dir>`（默认 8 组）输出公共 `vn_split.h` 与 `vn_0.c` …
    `vn_7.c`；`build <entry> -o <out>` 在 `<out>.gen/` 生成这些文件，后台并行调用
    `clang -O1 -c`（默认，可用 `--cc` 覆盖），并把 `runtime/vn_rt.c` 以 `-O2` 作为并行任务编译/缓存在
    `.gen/vn_rt.o`（按 `vn_rt.c`/`vn_rt.h` 时间戳失效），最后只链接各对象；
    `--split N` 可调整组数；`--runtime-obj <path>` 可指定预编译好的 runtime 对象；
  - 分组方式：对所有可达顶层函数/值按解析顺序做数量均衡的连续分组，lambda 继承所属
    顶层函数/值所在组；构造子全局/函数、`vn_init` 与 `main` 放入 group 0；公共头文件
    提供 `extern` 构造子全局、`static inline vn_bool` 与全部非 `static` 函数原型；
- **类型类、运算符/字面量重载、HKT 与单态化（第十五阶段）**：
  - 语法：类方法支持括号运算符名（`(+)`、`(==)`、`(>>=)` 等）；`class C a => D a where`
    解析父类约束；函数签名支持逗号分隔多约束 `Num a, FromInt a => ...`，约束保存到
    scheme（`scConstraints`），检查泛型函数体时以 rigid 变量进入类型检查上下文；
  - 标准库：Prelude 提供 `Eq`（`eq`/`==`/`/=`）、`Ord`、`Num`、`FromInt`、`Show`、
    `Functor`、`Applicative`（父类 `Functor`）、`Monad`（父类 `Applicative`），以及
    `Int`/`String`/`Bool`/`Unit`/`Char`/`Float` 与 `Maybe`/`List` 的对应实例；
    `Monad` bind 的续延支持效应多态（`m a -> (a ->{e} m b) ->{e} m b`，`flatMap` 同样
    带效应行 `e`），因此普通效应语句可出现在 `<-` 续延中，`Maybe` 会跳过而 `List` 会按
    分支重复执行续延效应；
  - 内部类型新增 `TyApp` 支持高阶 kind 应用（如 `m Int`、`f a`），统一时可将
    `m Int ~ Maybe Int` 解出 `m = Maybe`（允许类型构造子部分应用作为实例头）；
  - 运算符与字面量类型定向重载：`+ - * /` 对应 `Num`，`== !=` 对应 `Eq`，
    `< <= > >=` 对应 `Ord`，`>>=` 对应 `Monad`；整数字面量在非 `Int` 具体类型上下文
    转为 `FromInt` 实例调用；`Int`/`Float` 等基础类型保留内建快路径；
  - 单态化实现：类型检查/解析完成后从 `main` 出发扫描会调用受约束泛型函数的顶层
    函数/值，按调用点推断出的具体类型替换 scheme 变量并克隆函数体（递归调用共享同一
    特化体），把类方法调用与运算符/字面量重写为具体实例函数/`fromInt` 直接调用；
    原始泛型模板不再可达，由 DCE 裁掉。`pure` 等不以参数决定实例的方法通过当前
    特化上下文/约束求解实例；
  - 当前限制：多参数类型类、条件实例头、默认方法、完整字典传递与开放世界运行时
    多态尚未实现；单态化在实例/调用点很多时会增大生成 C 体积（后续可接字典传递或
    静态字典去虚化）。
- 0.2 Phase 1 前端补充：
  - 括号内 `handle` 缩进布局（`(handle comp\n   return ...\n   fun ... -> ...)`）
    已支持，正例 `packages/compiler-surface/tests/check/paren_handle.vuna` 与
    `packages/compiler-codegen/tests/run/handle_layout.vuna`，负例
    `packages/compiler-surface/tests/check_errors/handle_clause_indent.vuna`；
  - `case` 分支 pattern guards（`pat | cond => expr` 行内链、缩进 `|` 块与括号内
    单 guard 列对齐）已支持，guard 失败回退后续分支、无分支则 `__vn_panic`；
    正例 `packages/compiler-codegen/tests/run/case_guards.vuna`，负例
    `packages/compiler-surface/tests/check_errors/case_guard_arrow.vuna`；
  - 表达式支持限定名命名字段构造/记录构造（`Mod.C@{...}`、`Mod.R { ... }`），
    正例 `packages/compiler-core/tests/packages/qualified_named/`；
  - fixity 正式化：`infix` 非结合运算符禁止同优先级链式使用，同优先级混合
    左/右结合报歧义；负例 `packages/compiler-surface/tests/check_errors/nonassoc_chain.vuna`、
    `ambiguous_fixity.vuna`；
- 仍待补充的前端特性：完整等式消除/rewrite、通用类型层函数定义与归约、
  多参数类型类/条件实例/字典传递等（见 B4 已知边界）。
- 0.2 Phase 2 起步：类型存储加入作用域化 unification trail（`tyTrailBegin`/`tyTrailEnd`），
  `case` 分支直接在分支作用域内对 scrutinee 类型做索引统一并在分支结束后回滚；
  `Specialize` 的 `case` 分支复用同一机制，记录统一改为复制字段表以避免分支外泄漏；
  正例 `packages/compiler-core/tests/check/indexed_case.vuna`，负例
  `packages/compiler-core/tests/check_errors/indexed_branch_mismatch.vuna`。
- 0.2 Phase 2 续：加入 trial unification probe（`tyProbeBegin`/`tyProbeEnd`/`tyFail`），
  在新鲜类型克隆上运行真实统一并以 trail 回滚；`impossible` 的 `case` 分支与函数子句通过
  同一模式推断探针验证整个模式序列（含嵌套模式、跨参数依赖索引），覆盖相容性
  `tyCompatible` 也改为 probe 统一。函数子句、lambda、`let`/`do` 模式统一走共享
  `peelClauseParams`/`inferPat` 精化路径；单态化函数子句按具体索引跳过不可达子句并保留
  分支局部作用域。正例新增 `packages/compiler-codegen/tests/run/indexed_patterns.vuna`，
  负例新增 `impossible_indexed_reachable.vuna`、`impossible_nested_case.vuna`。
- 覆盖矩阵扩展为同时携带列类型与依赖项表示（`tyCloneFreshState`）：构造子分支统一
  返回索引并把显式依赖 Pi binder 绑定到构造子项，后续依赖列继续传播（支持
  `(n : Nat2) -> Vec2 n Int` 的 `Z2`/`S2 m` 覆盖）；负例
  `indexed_binder_coverage.vuna`。
- 局部多子句函数：`let`/`where`/`do let` 中连续同名子句合并为一个 lambda，主体用合成
  `case` 对参数元组匹配，复用统一模式矩阵做覆盖与分支精化；新增 `local_clauses.vuna`
  正例/运行时测试与 `local_nonexhaustive.vuna` 负例；lambda 参数模式经合成 `case`
  共用同一覆盖检查，lambda 内递归调用的结构终止检查已有覆盖。
- QTT 线性路径敏感化：`useRangeExpr` 返回每条路径使用次数的 min/max 区间，顺序组合累加、
  `if`/`case` 分支取区间并集，线性参数与 `linear ctl` 续延均要求区间恰为 `[1,1]`；
  正例 `qtt_linear_paths.vuna`、运行时 `linear_paths.vuna`，负例
  `linear_branch_unused.vuna`、`linear_branch_twice.vuna`。
- 效应行清理：删除旧宿主效应别名 `console`/`clock`/`env`/`fs` 到 `io` 的临时映射，
  未声明小写名称统一按行变量处理。
- 记录形式化：支持位置记录模式 `R p1 p2`、限定名位置构造 `Mod.R e1 e2`，以及结构字段
  选择器函数 `R.field` / `Mod.R.field`（解析为投影 lambda）；新增位置/选择器正负例与
  运行时 `record_selector.vuna`。
- `So` 谓词索引：`Base.Basic` 加入 `So : Bool -> Type` / `Oh : So True`，支持按 Bool
  构造子精化分支与不可达 `So False` 分支；正例 `so.vuna`、运行时 `so_pred.vuna`，负例
  `so_false_pattern.vuna`。
- 等式类型内置：新增 `logic.transport` / `logic.eqSym` / `logic.eqTrans`（证明运行期擦除），
  支持类型级等式传输/对称/传递；正例 `equality_transport.vuna` 与运行时
  `equality_transport.vuna`。
- 类型层索引表达式：解析非负整数字面量为 `Nat` 构造子项，类型位置中的顶层函数按饱和
  应用解析为未解释项并检查 arity；顶层函数符号在 data 构造子签名解析前预声明；正例
  `type_level_indices.vuna` 与运行时测试，负例 `type_level_index_mismatch.vuna`、
  `type_level_function_arity.vuna`。
- 开记录尾变量：`NTyRecord` 增加尾变量字段，解析 `{ x : T | r }` 并参与记录统一；
  支持尾变量绑定剩余字段/共享尾变量一致性检查；修复 `{ x : T | r } -> ...` 与隐式 binder
  的解析歧义；正例 `record_open_tail.vuna`、运行时测试，负例
  `record_open_tail_mismatch.vuna`；修复 `headResolvable` 的 Bool 比较问题。
- 跨模块 fixity：fixity 表改为模块作用域（可保存/恢复），加载器先扫描并递归加载
  `import`/`export module` 依赖，再合并导出 fixity 与本地声明；支持 `export` fixity、
  导入列表过滤、本地覆盖、冲突报错与 `export module` 再导出（正例/运行时
  `fixity_import`，负例 `fixity_conflict`、`fixity_unexported`）。
- 参数化效应标签：`EffRow` 保留标签类型参数，行标签映射值为参数载荷类型；行统一、
  克隆、自由变量、occurs、子效应与显示均包含载荷；校验标签参数个数；操作调用把
  effect 参数变量纳入 scheme 实例化并写入行标签，使参数类型与操作签名/返回值联动；
  handler 行标签使用柔性载荷变量（正例 `effect_row_params.vuna`、运行时测试，负例
  `effect_row_param_mismatch.vuna`、`effect_row_param_arity.vuna`、
  `effect_row_param_op_mismatch.vuna`）。
- Lambda 多重量与类型标注：解析 `\(x : T) =>`、`\(0 x : T) =>`、`\(1 x : T) =>`，
  core lambda 保存参数多重量与标注；推断/单态化应用标注并检查擦除/线性使用（正例
  `lambda_mult.vuna`、运行时测试，负例 `lambda_erased_used.vuna`、
  `lambda_linear_unused.vuna`、`lambda_linear_twice.vuna`、
  `lambda_annotation_mismatch.vuna`）。

### 标准库扩充（`packages/base/lib/Base/`）

- 依赖类型：`Nat`（`Zero`/`Succ`）、`Fin`（`FZero`/`FSucc`）、
  `Vec`（`VNil`/`VCons`），以及通过 B4 类型/覆盖/终止检查的：
  `natToInt`、`addNat`、`finToInt`、`vhead`、`vtail`、`vlen`、`vmap`、
  `vzipWith`、`vfoldr`、`replicate`、`index`。
- 列表工具：`concat`、`find`、`take`、`drop`（与已有 `map`/`filter`/`foldl`/
  `foldr`/`length`/`reverse`/`mem`/`head`/`tail`/`fst`/`snd` 一起隐式导入）。
- 第二阶段追加：`fromMaybe`、`isJust`、`isNothing`、`mapMaybe`、`bindMaybe`、
  `mapResult`、`bindResult`、`zip`、`zipWith`、`flatMap`、`takeWhile`、`dropWhile`、
  `last`、`init`、`finToNat`、`vtoList`、`vfoldl`、`vzip`（正例
  `packages/compiler-core/tests/check/stdlib_vec_fin.vuna`）。
- 第三阶段追加：`all`、`any`、`sum`、`product`、`lookup`（正例
  `packages/compiler-core/tests/check/stdlib_more.vuna`）。
- 模块内本地声明仍会遮蔽 Prelude 同名声明（例如 `packages/compiler-core/tests/check/qtt_vec.vuna`
  自己定义 `Nat`/`Vec` 仍可编译）。
- 正例 `packages/compiler-core/tests/check/stdlib_list_maybe.vuna` 覆盖上述标准库（包括 `index`/`vzipWith`）。
- **跨列索引覆盖检查**：穷尽检查为每个构造子分支克隆全部剩余列类型，再统一构造子
  返回索引与第 0 列；索引约束会传播到后续依赖列（如 `Fin n` 与 `Vec n a` 共享
  `n`），因此 `index` 与 `vzipWith` 的依赖模式匹配能通过覆盖检查。

### 编译器源码 typed 重写与锚点切换

- `packages/vuna/apps/Main.vuna` 内部使用 typed ADT 表示各类 kind 标签：`TokenKind`、
  `ExprKind`、`SurfaceTypeKind`、`InternalTypeKind`、`PatternKind`、`DeclKind`、
  `ExportKind`、`BuiltinResultKind`、`ResolvedKind`；第二阶段继续把 `HandlerKind`
  （`HkFun`/`HkCtl`/`HkLinearCtl`/`HkFinalCtl`）改为 typed ADT，并在代码生成边界
  通过 `handlerKindToInt` 映射到运行时 ABI。token 表示为 `record Token`
  （`tk : TokenKind`, `tv : Any`, `tl : Int`, `tc : Int`），并给 `mkToken` /
  `lpushTok` / `isContentTokenKind` / `lemit` / `handlerKindToInt` 加上类型签名。
- 后续 typed 化：Core 内部类型节点从槽位数组改为 `TyNode` ADT（`NTyVar`/`NTyCon`/
  `NTyFun`/`NTyRecord`/`NTyRow` 等），并新增 typed `Scheme`/`Constraint`/`EffFrame`/
  `FlatRow`/`AppliedType`/`SplitArrows` 与 `ClassInfo`/`MethodInfo`；`Types`、`Schemes`、
  `Effects`、`SurfaceTypes`、`Exhaustiveness`、`Infer`、`ModuleCheck`、`Specialize`、
  `Program` 与代码生成边界改为通过节点访问器/模式匹配读取类型负载。
- 后续进一步将 Core 符号信息与效果表 typed 化：`BuiltinInfo`、`CtorInfo`、`TypeInfo`/
  `TypeTemplate`（`tiAliasAst` 改为 `Maybe SurfaceType`）、`OpInfo` 与 `EffectInfo`
  ADT；模块解析、内置表、类型实例化与效果检查同步改用 typed 记录。
- 随后完成 Core 实体/模块信息与解析结果 typed 化：`RExpr` ADT 及其 `RClause`/
  `RAlt`/`RField`/`RBlockStmt`/`RHandleClause`/`RInterpPart` 辅助节点，`FuncInfo`/
  `ValInfo`/`InstanceInfo`/`ModuleInfo`/`ExportEntry`/`ScopeEntry`/`InstantiatedScheme`
  与 `ValueRef`/`ExportTarget`/`LocalRaw`；`ResolveState`、`ProgMeta`、`Codegen`
  的 `CgState`/`LambdaJob` 改为 typed record，Core 检查、归一化、特化与代码生成
  全部通过节点访问器与模式匹配访问解析结果。
- 这是编译器源码向 typed data/record 重写的第一步；大量 AST 节点仍以动态记录/
  数组/Map 表示、多数函数仍未签名，后续 B6 继续逐步消除 gradual `Any` 边界。
- 检查器与终止检查首批修复：`case` 每个分支克隆 scrutinee 类型（未知类型变量仍从
  分支统一），使索引类型的分支局部精化不再泄漏到其他分支；模块内函数调用图按 SCC
  检查互递归终止（每个递归调用必须结构减小），并移除把 `n + 1` 误判为减小的规则。
  编译器状态 `State.vuna` 的计数器与 `Main.vuna` 的 root 配置改为 typed record，
  替换魔法下标数组。
- 容器与字面量：内建 `Array a` / `Map String v` 获得泛型 scheme（`arrayNew` /
  `arrayPush` / `arrayGet` / `arraySet` / `mapSet` / `mapGet` / `mapKeys` 等），
  `Array` / `Map` 表面类型可带参数；类型检查阶段的整数字面量改为柔性字面量变量，
  与期望类型统一时按 `FromInt`（或 `Int`/`Nat`/`Float` 内建类型）校验并在定义末尾
  默认回退到 `Int`，修复 `FromInt a => a` 等上下文的字面量检查。带约束的顶层无参值
  按使用点具体类型做单态化克隆（`RValPoly` → `RTopVal` clone），测试增至 71/71；
  性能观察见 `docs/performance.md` 第十七阶段。
- 自举锚点 `seed/c/` 已切换到新编译器生成的 C 固定点。由于新覆盖检查
  允许 Prelude 中的 `index`/`vzipWith`，更新锚点时先用新编译器的前一阶段产物生成
  完整 C，再由其编译自身验证固定点；之后 `scripts/vn.py check-selfhost` 的 C 固定点与
  seed1/seed2 两轮测试均通过（第三阶段后为 46 个测试）。

## 内置原语（builtins）

内置名字在所有模块可见；**必须直接饱和应用**，不能裸作值（需要函数值时包一层
lambda）。零参原语按 vuna 习惯写 `()` 作为唯一实参。

| 名字                                                           | 参数                                   | 结果                     | 说明                                                                  |
| -------------------------------------------------------------- | -------------------------------------- | ------------------------ | --------------------------------------------------------------------- |
| `strLength`                                                    | `String`                               | `Int`                    | UTF-8 字节长度                                                        |
| `strAt`                                                        | `String, Int`                          | `Int`                    | 字节值（越界 panic）                                                  |
| `strSubstring`                                                 | `Int, Int, String`                     | `String`                 | `start, len, s`                                                       |
| `strFromInt`                                                   | `Int`                                  | `String`                 | 十进制                                                                |
| `strToInt`                                                     | `String`                               | `Int`                    | 非法输入 panic                                                        |
| `strFromCode`                                                  | `Int`                                  | `String`                 | 0..255 单字节字符串                                                   |
| `strConcat`                                                    | `String, String`                       | `String`                 | 同 `++`                                                               |
| `strConcatArray`                                               | `Array`                                | `String`                 | 依次拼接数组中的字符串                                                |
| `strEq`                                                        | `String, String`                       | `Bool`                   |                                                                       |
| `print` / `println`                                            | `String`                               | `Unit`                   | stdout                                                                |
| `eprint` / `eprintln`                                          | `String`                               | `Unit`                   | stderr                                                                |
| `readFile`                                                     | `String`                               | `String`                 | 失败 panic                                                            |
| `writeFile`                                                    | `String, String`                       | `Unit`                   | 失败 panic                                                            |
| `fileExists`                                                   | `String`                               | `Bool`                   |                                                                       |
| `system`                                                       | `String`                               | `Int`                    | `/bin/sh -c`，返回退出码                                              |
| `exit`                                                         | `Int`                                  | `Unit`                   | 进程退出                                                              |
| `argCount`                                                     | `()`                                   | `Int`                    | 不含 argv[0]                                                          |
| `argAt`                                                        | `Int`                                  | `String`                 | 0 起，越界 panic                                                      |
| `spawnProcess`                                                 | `Array String, String, String, String` | `Int`                    | `io`：fork+exec argv，支持 cwd、stdout/stderr 重定向，返回 pid        |
| `waitProcessAny`                                               | `()`                                   | `(Int, Int)`             | `io`：waitpid 任意子进程，返回 pid 与归一化退出码（信号为 `128+sig`） |
| `selfExe`                                                      | `()`                                   | `String`                 | `io`：当前可执行文件绝对路径（`/proc/self/exe`）                      |
| `cpuCount`                                                     | `()`                                   | `Int`                    | `io`：在线 CPU 数                                                     |
| `arrayNew`                                                     | `()`                                   | `Array`                  | 可变数组原语（B0 临时）                                               |
| `arrayPush`                                                    | `Array, a`                             | `Unit`                   |                                                                       |
| `arrayGet`                                                     | `Array, Int`                           | `a`                      |                                                                       |
| `arraySet`                                                     | `Array, Int, a`                        | `Unit`                   |                                                                       |
| `arrayLength`                                                  | `Array`                                | `Int`                    |                                                                       |
| `arraySetRaw` / `arrayClear`                                   | `Array, ...` / `Array`                 | `Unit`                   | 兼容层内部可变数组原语                                                |
| `natFromInt` / `natToInt` / `natAdd` / `natSub` / `natMul`     | `Int` / `Nat`                          | `Int` / `Nat`            | Nat 机器整数表示                                                      |
| `bitAnd` / `bitOr` / `bitXor` / `bitNot` / `bitShl` / `bitShr` | `Int...`                               | `Int`                    | 64 位位运算                                                           |
| `sqrt` / `abs` / `floatToIntTrunc`                             | 数值                                   | 数值/`Int`               | 浮点兼容内建                                                          |
| `now` / `getEnv` / `removeFile`                                | `()` / `String`                        | `Int` / `String` / `Int` | host 兼容内建（io 行）                                                |
| `recReplaceValue`                                              | 记录/旧值/新值                         | 记录                     | 兼容层借用字段替换                                                    |
| `mapNew`                                                       | `()`                                   | `Map`                    | 可变字符串键 Map（B0 临时）                                           |
| `mapSet`                                                       | `Map, String, a`                       | `Unit`                   |                                                                       |
| `mapGet`                                                       | `Map, String, a`                       | `a`                      | 缺失返回默认值                                                        |
| `mapHas`                                                       | `Map, String`                          | `Bool`                   |                                                                       |
| `mapRemove`                                                    | `Map, String`                          | `Unit`                   |                                                                       |
| `mapKeys`                                                      | `Map`                                  | `Array`                  | 返回当前所有键（无序）                                                |
| `firstOf` / `secondOf`                                         | `(a, b)`                               | `a` / `b`                | 元组投影                                                              |

`Array` / `Map` 是 B0 为写编译器提供的可变原语，按线性/不共享的纪律使用；
后续由 vuna-next 的 QTT / Perceus RC 与标准容器替换。B3 起 IO 原语（print 系列、
文件、system/exit、argv）带 `io` 效应，其余原语纯；详见“B3 效应系统”。

## 运行时模型（B5 RC）

- 值表示 `uintptr_t Val`：低位 1 为小整数（`int64` 左移一位标记），低位 0 为
  堆对象指针。堆对象：ADT（构造子 id + 字段）、Pair/Tuple、Record
  （字段 id/值对）、String、Closure、Array、Map；对象头含 `rc` 引用计数。
- 闭包包含函数指针、arity、捕获环境与已绑定参数；`rt_apply` 支持部分应用
  与过应用；环境/绑定值按所有权约定 retain/release。
- **无 tracing GC**：B5 用 Perceus 风格 owned/borrow 约定 + 作用域 drop
  （LLVM 后端的 drop 栈释放）+ 递归 `rt_release` 回收；进程级静态根与
  effect handler 运行时帧例外，详见“B5 当前边界”。
- 运行时错误（类型不匹配、越界、未穷尽匹配、文件失败、一次性续延重复恢复等）
  向 stderr 报 `vuna runtime error: ...` 并 exit(1)。

## CLI

```console
./scripts/vn.py anchor           # 解析 bootstrap.lock 锚点编译器路径
./scripts/vn.py check-selfhost   # 自举：LLVM IR 固定点 + stage1/stage2 跑全部测试
./scripts/vn.py test             # 用锚点跑整仓测试（预编译 runtime、默认并行）
./scripts/vn.py test --compiler <path>
./scripts/vn.py test --jobs 4    # 指定并行测试 worker 数

nix develop -c stage0-vuna test . --jobs 4      # workspace 全量测试
nix develop -c stage0-vuna test packages/base   # 包目录测试
nix develop -c stage0-vuna test tests --list    # 列出发现的用例
nix develop -c stage0-vuna check examples/hello.vuna
nix develop -c stage0-vuna run examples/hello.vuna
nix develop -c stage0-vuna build examples/hello.vuna -o /tmp/hello
nix develop -c stage0-vuna build examples/hello.vuna -o /tmp/hello-dev --backend llvm-tpde
```

自举编译器 CLI（`packages/vuna/apps/Main.vuna` 编译出来的单一 `vuna` 二进制）：
`check <file|dir|workspace> [--root dir] [--stdlib dir]`、
`run <entry> [-- args...] [build options]`、
`build <entry> -o <out> [--emit-llvm path] [--root dir] [--stdlib dir] [--runtime dir] [--runtime-obj path] [--cc clang] [--backend llvm|llvm-tpde] [--tpde-llc path]`、
`emit-llvm <entry> [-o path] [--root dir] [--stdlib dir] [--backend llvm|llvm-tpde]`、
`test <workspace|dir|case.toml> [--jobs N] [--only substr] [--name id] [--list] [--timeout secs] [--compiler path] [build options]`，
以及 `--version` / `--help`。安装后的二进制从自身 vuna home 解析默认包、标准库与运行时。
从仓库根目录运行，
默认标准库根 `packages/base/lib` 与 `runtime`，模块从 `<root>/lib/...` 读取；标准库模块不自动注入。
运行时 C 代码使用 `clang` 编译（脚本侧可用 `CC` 环境变量覆盖，编译器 CLI 可用 `--cc` 覆盖）。
`test` 扫描目录下的 `case.toml`（单 case 或 `[family]` 模板）并执行声明式用例：
`check` / `check-error` 只做类型/效应检查（负例不生成 IR、不调用 C 编译器），
`build-error` 检查构建期失败，`run` / `package` 构建并运行比对
stdout，`runtime-error` 构建成功后检查运行期错误；`--list` 只列出用例名，
`--only` 按子串过滤，`--name` 精确匹配（供并行 runner 分片）。
`case.toml` 支持 `[case]` 单用例与 `[family]` 模板（`${case_name}` 展开），
`[family].overrides` 可按成员名覆盖执行器；清单解析复用 `Compiler.Surface.Toml`。
`check` 是类似 lint 的文件级检查：单文件只检查该文件，目录递归扫描所有 `.vuna` 文件；
不区分入口/包，不要求 `main` 或 `vuna.toml`，只跑了 load / resolve /
类型效应 QTT 检查，不生成 IR、不调用 C 编译器。被 import 的依赖模块也会加载并一起检查，
诊断按文件路径报告；成功时打印 `check ok: N file(s), M module(s)`。
`run` 将入口编译到临时路径后执行，`--` 之后的参数原样传给程序并透传退出码，结束后
清理临时产物。
`build` 将程序编译为单文件 LLVM IR 后用 `clang`（`--cc` 可覆盖）`-O1 -Wno-override-module`
编译，runtime 固定用 `-O2` 并缓存为 `<out>.vn_rt.o`，最后链接（若给出 `--runtime-obj`
则直接链接该预编译对象）。`--backend llvm` 为发布路径；`--backend llvm-tpde` 为本地快速
开发路径（TPDe 编译 IR，超过 16 字节的聚合在函数边界退回 boxed；TPDe 不可用或失败时
回退 `clang -O0` 并打印 warning）。`emit-llvm`/`check` 不涉及 C 编译；`bootstrap.lock` 指向已发布的
`bin/vuna` + vuna home 作为自举锚点，`scripts/vn.py check-selfhost` 校验 LLVM IR 固定点。

`test` 的并行调度完全由编译器原生实现：`test <workspace>` 读取 workspace manifest
发现带测试的成员包，校验 executor 前缀与跨包重名，并行构建各包测试 driver（`--build-driver`
为内部子命令），预编译一次 `runtime/vn_rt.c` 为 `vn_rt.o` 复用于 driver 构建与用例执行，
通过 `spawnProcess` / `waitProcessAny` 以最多 `--jobs N`（默认 `min(8, cpuCount)`）个
子进程执行 `--list` 与 `--name` 用例 worker，并按发现顺序汇总输出；driver 以
`--no-summary` 只输出结果正文，汇总由父调度器统一完成。`scripts/vn.py test` 现在仅负责
解析 `bootstrap.lock` 锚点并转发到 native `vuna test <repo-root> --jobs N`。

## B4 已知边界

- 类型/效应/QTT 检查是渐进的：只有带类型签名的顶层定义会检查体，未签名顶层定义走
  动态 `Any`；自举编译器源码仍未补签名。多重量/依赖类型/终止检查仅覆盖受限片段，
  详见“B4 当前边界”。
- 效应系统边界见“B3 当前边界”：无 effect 参数、无跨模块 effect 导出/导入、无
  一等 handler、无花括号 handle 语法。
- 不支持 `Region` 运行时语义、依赖记录字段、命名参数构造子、GADT impossible
  分支语法等；穷尽检查不含默认不可达/冗余分支警告。
- 布局限制：括号内支持 `case`/`let` 布局块与 `handle` 缩进 handler 子句，其他括号内缩进块仍受限；
  跨行应用/运算符续行仅支持缩进布局；构造子多参数模式在子句参数表里需要括号。
- 无自定义运算符/中缀反引号；无 `deriving` / class / instance；无命名字段构造子
  `C@{...}`；字符串插值仅 String/Int；builtin 不能裸作值。

## 后续路线

| 阶段                               | 内容                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
| ---------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| B1（已完成，stage0 已删除）        | 用 Bootstrap 子集重写编译器（`packages/vuna/apps/Main.vuna`）；LLVM 后端切换后自举锚点经 `bootstrap.lock` 固定，校验 LLVM IR 固定点                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
| B2（已完成）                       | 自举后实现基础类型检查：完整类型 AST、带签名定义检查、ADT / 记录 / 泛型、穷尽匹配；负例测试在 `packages/<pkg>/tests/check_errors/`                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |
| B3（已完成）                       | Koka 式效应系统：效应行与行多态、`effect` 声明、`handle` handler、一次性续延运行时；正负例与运行时错误测试                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| B4（已完成）                       | Idris2 式 QTT + 依赖类型：多重量/擦除检查、依赖 Pi、归纳族、索引覆盖、结构终止检查；正负例测试在 `packages/compiler-core/tests/check/qtt_vec.vuna` 与 `packages/<pkg>/tests/check_errors/17..23`                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| B5（已完成）                       | 无 GC 内存：owned/borrow 引用计数、作用域 drop（Perceus 风格 RC）、`rt_init` 栈空间、B4/B5 性能基线 `docs/performance.md`；ASan 验证无 UAF                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| B6（进行中，1–8 语法补齐全部完成） | 第一阶段：嵌套块注释/三引号多行字符串/`'` 标识符，Prelude `Nat`/`Fin`/`Vec` 与列表工具、跨列索引覆盖，编译器 kind/token typed ADT/record 重写，seed 锚点切到新 C 固定点；第二阶段：backtick 中缀、更多列表/Maybe/Result/Fin/Vec 组合子、`HandlerKind` typed ADT；第三阶段：`where` 局部绑定、整数字面量进制/下划线、`all`/`any`/`sum`/`product`/`lookup`、B6 编译性能基线；第四阶段：自定义符号运算符与 fixity 声明；第五阶段：`class`/`instance`/`deriving`、内建 `showValue` 与 Prelude `Eq`/`Show`；第六阶段：`C@{...}` 命名字段构造子/模式与记录命名构造；第七阶段：括号内 `case`/`let` 布局块；第八阶段：`impossible`、pattern guards、`(e : T)` 类型标注；第九阶段：effect 参数、跨模块 effect 导出/导入、一等 handler 与 `with`、限定操作名；第十阶段：Char/Float 类型与字面量、完整转义、`strToFloat`/字符浮点内建与实例；第十一阶段：类型别名、Sigma 展开、等式类型/`refl`、`Plus` 定义性归约与 `vappend`、B6 最终性能基线；第十二阶段：花括号 handler、Unit 函数值绑定、跨行续行、Nat 64-bit 运行时、互递归 trampoline、短期 `Base` 兼容层，bench 91/93；第十三阶段：Base 兼容 helper 移出 Prelude、代码生成可达性裁剪（DCE）、编译器源码渐进拆分为 Ast/Util/State/Lexer/Parser 模块；第十四阶段：生成 C 按少量粗粒度组切分并行编译（`--split N`，项目默认 8 组，`--split 0` 单文件），4 组编译编译器 wall 11.5 s → 4.07 s；第十五阶段：类型类约束/父类、运算符与整数字面量重载、HKT `TyApp`、单态化特化，Prelude 补齐 `Num`/`Ord`/`FromInt`/`Functor`/`Applicative`/`Monad` 及 `Maybe`/`List` 实例，bench 93/93、测试 60/60；第十六阶段开始 0.2 正式化：加入 `$` 应用链、`do` 块与 `export module ... as`，并支持单态定义中类方法/`>>=` 的单态化重写，测试 62/62；后续第十六阶段把 `do` 升级为通用顺序块、引入完整核心 `CoreBlock`（`RBlock` / `CoreStmtKind` + `Core.Normalize`）与 `RBind` 核心节点，测试 96/96。后续：完整 rewrite/等式消除、通用类型层函数、完整类型类字典/运算符重载/HKT 与更多前端/标准库细节、继续拆分 Loader/Resolver/TypeChecker/Codegen 与生成 C 按模块切分、编译器完整 typed 重写 |

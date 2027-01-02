# Vuna Next 语言参考（0.2 Phase 1 初稿）

> **文档状态：Phase 1 初稿。**
> 本文档是 Vuna Next 0.2 正式语言参考的起点，内容依据当前仓库中的实现整理：
> `packages/compiler-surface/lib/Compiler/Surface/{Lexer,Parser,Ast,Syntax,Loader,Manifest,Fixity}.vuna`、
> `docs/bootstrap.md` 中 B1–B6 的约定，以及 `packages/compiler-surface/tests/check/`、
> `packages/compiler-core/tests/check/` 等正负例测试。
> 规范尚未最终固化：Phase 1 及后续阶段会继续改写/补全规则，本文中的“当前实现”描述可能随实现调整。
>
> 阅读约定：
>
> - “支持/接受”描述当前前端与检查器**实际接受**的语法与规则；
> - “待补充/当前限制”明确列出尚未实现或仍是临时兼容的行为，**不要把未列在支持范围内的特性当作已支持**；
> - 文中示例均按仓库当前语法书写，示例省略的 `import` 请按实际依赖补齐（Vuna Next 没有隐式 Prelude）。

---

## 1. 源文件、包与模块

### 1.1 源文件与模块名

- 源文件扩展名为 `.vuna`，内容为 UTF-8 文本（词法按字节扫描，字符串转义可生成 UTF-8 字节）。
- **没有 `module` 声明**。模块名由文件路径推导：
  - `lib/X/Y.vuna` → 模块 `X.Y`；
  - `apps/Main.vuna` → 应用模块（`check apps/Main.vuna` 时模块名为 `Apps.Main`）；
  - `tests/...` 下的测试模块按其相对 `tests/` 的路径/导入名解析。
- 模块是编译与导入的最小单位；一个模块文件顶层由若干声明顺序组成（见第 4 节）。
- 名字约定（部分由实现强制）：
  - 类型、构造子、类、记录通常以大写字母开头；
  - 变量、函数、效应名通常以小写字母开头；`effect` 名称必须小写；
  - 类型头中的参数名、记录/数据参数通常为小写标识符。

### 1.2 包与工作区布局

包根是最近的、其 `vuna.toml` 含 `[package]` 节的祖先目录（CLI 可用 `--root` 显式指定）。标准包目录结构：

```text
<package>/
  vuna.toml
  lib/       # 库模块（对外依赖只暴露 lib/）
  apps/      # 应用模块（入口/可执行程序）
  tests/     # 测试模块（仅测试上下文可见）
```

包清单 `vuna.toml` 支持：

```toml
[package]
name = "my-package"

[dependencies]
base = { path = "../base" }

[dependencies.other]      # 等价的表形式
path = "../other"

[app-dependencies]
helper = { path = "../helper" }

[test-dependencies]
test = { path = "../test" }
```

规则与错误（均由 `Manifest.vuna` / `Loader.vuna` 实现）：

- `[package]` 必须有 `name = "..."`；`[package]` 下不允许其他键。
- 只允许 `dependencies`、`app-dependencies`、`test-dependencies` 三种依赖节；未知节报错。
- 依赖项只能有 `path` 字段（相对当前包目录）；缺少 `path`、未知键、同一别名指向不同路径、依赖路径缺少 `vuna.toml`、依赖环都会报错。
- 依赖只暴露其 `lib/` 模块；只允许**直接依赖**，未声明的传递依赖不可见。
- 同一依赖别名在不同节中若指向不同路径会报错。

工作区清单（仓库根 `vuna.toml` 等）：

```toml
[workspace]
members = ["packages/base", "packages/test", "packages/compiler", "packages/vuna"]
```

- 只允许 `[workspace] members`；成员为相对工作区目录的路径。
- `check <workspace 根>` 先校验成员目录/包清单/包名唯一性，再逐成员独立执行检查。
- 标准库根查找顺序：显式 `--stdlib` → 工作区中名为 `base` 且含 `lib/Base/Prelude.vuna` 的成员 → 向上查找 `packages/base/lib` 等默认位置。当前仓库标准库在 `packages/base/lib`。
- **没有隐式 Prelude**；要使用 `Int/String/List/Maybe/Eq/...` 等需显式 `import Base.Prelude` 或按需导入模块。

### 1.3 模块搜索与优先级

导入模块名解析顺序（`Loader.vuna::resolveImportPath`）：

1. **本包**，按当前模块上下文决定可搜索的根：
   - `lib/` 上下文：只查 `lib/`；
   - `apps/` 上下文：先查 `apps/`，再查 `lib/`；
   - `tests/` 上下文：先查 `tests/`，再查 `apps/`，最后查 `lib/`。
   - 即测试可见 `tests/ > apps/ > lib/`，应用可见 `apps/ > lib/`，库只见 `lib/`。
   - 以 `Apps.` 开头的模块名（如 `Apps.Foo`）显式指向本包 `apps/Foo.vuna`，不进入上述回退与依赖查找。
2. **直接依赖**（仅查各依赖包的 `lib/`），按上下文依次为：
   - `tests/` 上下文：`test-dependencies` → `app-dependencies` → `dependencies`；
   - `apps/` 上下文：`app-dependencies` → `dependencies`；
   - `lib/` 上下文：`dependencies`。
3. **标准库根** `Base.*` 所在目录。

错误条件：

- 依赖层中多个包同时提供同名模块 → `ambiguous module ...`；
- 模块名对应到不同文件（重复加载同名模块）→ `module name ... resolves to multiple files`；
- 循环导入 → `import cycle involving ...`；
- 找不到模块 → `module ... not found ...`（错误会说明上下文类别）。

### 1.4 `import` / `export` 与重导出

支持的导入形式：

```vuna
import Mod                          -- 引入导出名，并注册模块限定符
import Mod as Alias                 -- 引入未限定名，同时可用 Alias.member
import qualified Mod                -- 不引入未限定名，只以限定符使用
import qualified Mod as Alias       -- 不引入未限定名，以 Alias 限定使用
import Mod (foo, Bar(Baz))          -- 选择性导入：值/类型/指定构造子
import Mod (T(..))                  -- 导入类型 T 及其所有导出构造子
```

语义（`ModuleResolve.vuna::handleOneImport`）：

- 无选择性列表时，`selectEntries` 取目标模块的全部导出项（值、构造子、类型、效应、效应操作）。
- `qualified` **只影响未限定名字是否进入当前作用域**；模块名/别名仍会注册为限定符。
- 每次导入都会注册限定符：显式 `as Alias`（若有）、完整模块名、模块名末段（若未已被占用），以及该模块通过 `export module ... as` 暴露的子命名空间。
- 未限定和限定访问都支持值、构造子、类型、效应及效应操作（handler 子句中的操作也可写限定名）。
- 导入不传递：`A` 导入 `B` 并不会让 `C` 自动看到 `B` 的导出；需要重导出时必须显式 `export import` / `export module`。
- 选择性导入按导出项类别处理：`T(..)` 只在目标模块确实导出了 `T` 的构造子时加入这些构造子；`T(C1, C2)` 逐个校验构造子归属；不存在的名字报错。

支持的导出/重导出形式：

```vuna
export import Mod                         -- 平坦重导出 Mod 的全部导出
export import Mod (foo, Color(..))       -- 平坦重导出选定项
export module Mod                         -- 平坦重导出 Mod 的全部导出
export module Mod as Namespace            -- 以 Namespace 命名空间重导出 Mod
```

- `export module Mod as Alias`：被导入该模块的代码可通过 `Alias.member` 访问 `Mod` 的导出；实现上使用 `miExpModsOf` 记录子命名空间，而**不**把条目平坦加入当前模块导出（正例：`packages/compiler-surface/tests/packages/reexport/`）。
- 本地声明的导出：在声明前加 `export`。
  - 函数：签名前或任一条子句前写 `export` 都会导出该函数（`clauseExported` 检查签名导出或任一子句导出）。
  - `export data T(..)`：导出类型及全部构造子；`export data T`：仅导出类型（不导出构造子）。
  - `export newtype` 与 `data` 规则相同；`export record R` 导出记录类型；`export type` 导出类型别名；`export class` 同时导出类方法；`export effect` 导出效应名称及其全部操作；`export axiom` 导出值绑定（通常配 `@builtin`）。
  - `export instance` 语法可解析；实例注册在当前编译器的全局实例表中（见 7.4），没有单独的实例导出表语义。

### 1.5 入口 `main`

- 构建/运行入口模块必须定义 `main`。
- `main` 可以是零参函数、单参（`Unit`）函数，或无参值（当前实现允许 `main : () ->{io} ()` 与 `main : () ->{io} Int` 等）。
- 带签名时：`main` 的效果行只能为空或仅含 `io`，不允许行变量（`main has unresolved effect row`），不允许其他未处理效应；返回 `Int` 时运行时按约定输出主结果（`mainSchemePrintsInt`），通常写：

```vuna
main : () ->{io} ()
main () = println "Hello, vuna-next!"
```

- 无签名的顶层定义当前走 gradual `Any` 边界（见 7.8），不建议依赖其检查行为。

---

## 2. 词法

标记种类：标识符、整数、浮点、字符、字符串、符号、`Newline`、`Indent`、`Dedent`、`EOF`；每个 token 携带行列号（`Syntax.vuna`）。

### 2.1 注释

- 行注释：`--` 到行尾。
- 块注释：`{- ... -}`，**可嵌套**（`{- {- ... -} ... -}`）。
  - 跨行时仍正确更新行列号；
  - 未闭合报错 `unterminated block comment`；
  - 位于行首的块注释若跨行，会按新行重新处理缩进布局。
- 注释可出现在任意记号之间，包括 `let`/绑定前等位置。

### 2.2 标识符与关键字

- 标识符：首字符为 ASCII 字母或 `_`；后续允许字母、数字、`_` 和 `'`。例如 `prime'`、`x_1`。
  - `_` 在模式中表示通配符；也可作为普通标识符开头（实现未禁止 `_foo`）。
  - 标识符末尾支持 `'`，但不支持以 `'` 开头（`'a'` 是字符字面量）。
- 关键字/保留字（作为标识符出现于表达式/模式起始位置时被识别）：

```text
if then else let in case of where deriving as qualified
data newtype record type axiom class instance effect
handler handle with return fun ctl linear final do
impossible forall infixl infixr infix
import export module
```

- `forall` 目前是保留字，但**没有对应的表面语法**（通用量化通过隐式 binder `{a : Type} ->` 表达；见 7.2）。
- `then else in of where deriving as qualified` 等在表达式解析中作为停止关键字；`module` 只能出现在 `export` 之后（`export module ...`）。
- 关键字大小写敏感；`effect` 名必须全小写（解析器检查 `nameHasUpper`）。

### 2.3 字面量

#### 整数字面量

- 十进制，以及 `0x`/`0X`（十六进制）、`0b`/`0B`（二进制）、`0o`/`0O`（八进制）前缀；
- 允许数字间下划线 `_`（解析时忽略），例如 `1_000`、`0xFF`、`0b101`、`0o10`；
- 非法数字/前缀后无有效数字报错 `invalid integer literal: ...`；
- 无负数字面量；负数写成一元 `-` 或 `0 - n`；
- 字面量类型在当前实现中通过 `FromInt`/内建数值类型约束检查，见 7.4。

#### 浮点字面量

- 十进制数字 + 小数点（`.` 后必须紧跟数字）形成小数，或直接带指数 `e`/`E`（可带 `+`/`-`）；
- 支持下划线分隔；指数后至少一位数字，否则报 `invalid float literal exponent`；
- 不支持十六进制浮点；无浮点后缀；
- token 以去下划线的文本保存（`TkFloatLit`/`TvFloat`）。

#### 字符字面量

- 单引号括起的单个字符：`'a'`；
- 支持转义：`\'`、`\n`、`\t`、`\r`、`\a`、`\b`、`\f`、`\v`、`\0`、`\\`、`\"`、`\xNN`、`\uXXXX`；
- 空字符、未闭合、跨行或含多于一个字符报错 `invalid character literal` / `unterminated character literal`；
- 字符值按 Unicode 码位保存（运行时 `K_CHAR`）；`\uXXXX` 只处理 4 位十六进制（BMP 范围，UTF-8 编码见字符串部分）。

#### 字符串字面量

- 普通字符串 `"..."`：不能跨行（换行或 EOF 报 `unterminated string literal`）；
- 三引号多行字符串 `"""..."""`：可跨行（含换行），未闭合报 `unterminated triple-quoted string literal`；支持与普通字符串相同的转义和插值；
- 转义序列：`\n`、`\t`、`\r`、`\a`、`\b`、`\f`、`\v`、`\\`、`\"`、`\'`、`\0`、`\xNN`（单字节）、`\uXXXX`（UTF-8 编码，最多 3 字节 BMP 范围）；不支持的转义报 `unsupported escape \x`；`\x`/`\u` 后非法十六进制报 `invalid hex escape`；
- 插值：`${expr}`，可出现在普通与三引号字符串中：
  - 扫描器平衡花括号并正确处理内部字符串和转义；插值表达式内不允许换行（普通/三引号均如此，报 `newline in string interpolation` / `newline in interpolation string`）；
  - 模式中的字符串不允许插值（报 `string interpolation is not allowed in patterns`）；
  - 插值表达式必须是 `String`、`Int`、`Float` 或 `Char`（未定类型变量当前统一为 `String`；其他具体类型报错，见 `tyRequireStringable`）。

### 2.4 符号与运算符

- 单字符符号集合：`()[]{},:=.|\+-*/%<>@\``（共 22 个）。
- 固定的多字符符号：`->`、`=>`、`==`、`!=`、`<=`、`>=`、`&&`、`||`、`::`、`++`、`..`。
- 自定义运算符字符集合：`!$%&*+-./:<=>?@^|~`；词法对连续运算符字符做最长匹配，形成一个 `TkSym`（例如 `<-`、`**`、`<+>` 都按运算符符号扫描）。
- 括号 `()[]{}` 由词法器跟踪嵌套深度，用于抑制括号内布局（见第 3 节）；多余的右括号报 `unmatched bracket`。
- 保留运算符（不能作为普通二元表达式运算符）：`(` `)` `[` `]` `{` `}` `,` `.` `:` `=` `|` `@` `\` `->` `=>` `..` `` ` ``。
- 反引号中缀 ``x `f` y`` 使用独立语法（见 5.3 / 4.9）。
- `.` 既用于限定名 `Mod.member`，也用于字段投影 `e.field`；解析上先形成投影链，再由名字解析区分“限定名”与“字段投影”（见 5.2）。

---

## 3. 布局与续行

### 3.1 布局记号（`Newline` / `Indent` / `Dedent`）

词法器基于缩进生成布局 token（`Lexer.vuna`）：

- 行首缩进只允许**空格**；行首出现制表符报错 `tabs are not allowed for indentation`（行内空白中的 tab 当前仍按空白跳过，见第 8 节）。
- 维护缩进栈（初始为 `0`）：
  - 行首缩进增加 → 生成 `TkIndent` 并压栈；
  - 减少 → 逐级生成 `TkDedent`；
  - 若减少后的缩进不等于栈中任何已有层级 → `inconsistent indentation`。
- 逻辑行结束且该行含内容 token 时生成 `TkNewline`。
- 空行、纯注释行不参与布局；行首块注释跨行时重新按行首处理缩进。
- `EOF` 时补发未完成的 `TkNewline`，弹出所有未闭合缩进（`TkDedent`），再发 `TkEof`。

> 该规则下，顶层声明约定从第 0 列开始；缩进块内部按相对缩进组织。

### 3.2 括号与布局抑制

- 只要括号深度 > 0（`(`/`[`/`{` 尚未闭合），词法器**不生成** `Newline`、`Indent`、`Dedent` 记号；换行仅更新行列号。
- 因此括号内表达式的多行书写不受布局 token 约束；但需要布局块的分支/绑定/分支体要由专门的“括号内布局”规则解析（3.4）。
- 未匹配右括号报 `unmatched bracket`（按词法跟踪深度）。

### 3.3 需要布局块的结构

下列结构通常需要 `Newline` + `Indent` 的缩进块（括号外）：

- 声明块：`data ... where`、`newtype ... where`、`record R where`、`effect ...`（操作块）、`class ... where`（方法签名）、`instance ... where`（方法子句）；
- 表达式/绑定块：
  - `case ... of` 后换行的分支列表；
  - `let` 后换行的绑定块（最后 `in`）；
  - `do` 后换行缩进的语句块（**必须换行缩进**，不能写成 `do expr`）；
  - `handle` 的缩进 handler 子句（也支持花括号和括号内列对齐形式，见 5.6）；
  - `handler` 字面量的缩进子句（必须换行缩进）；
  - `if` / 分支体 / 子句右侧表达式可以换行缩进为单个表达式（`parseBranch` / `parseIndentedExpr`）；
  - 函数子句的 `where` 块（见 4.3）；
  - 模式 guarded 子句的缩进 `|` 块（见 4.3）。

### 3.4 括号内的布局块（列对齐）

由于括号内不产生布局 token，解析器对以下三类括号内构造使用 token 的行/列信息切分（`Parser.vuna` 的 `parseSliceExpr` / `findLayoutExprEnd`）：

1. **`case` 分支**：`(case e of` 之后的下一行起，各分支必须从同一列开始：

```vuna
(case Just 2 of
   Just x => x + 1
   Nothing => 0)
```

分支体从 `=>` 后到“下一行同列或更左 token / 闭括号”为止。

2. **`let` 绑定**：`(let` 之后换行的绑定按列对齐，各绑定位于同一列，`in` 位于更左/同层位置，`in` 后体按其列切分：

```vuna
(let
   x = 10
   y = x + 5
 in x + y)
```

3. **`handle` 子句**：括号内 `handle comp` 之后，若下一 token 是子句关键字（`return`/`fun`/`ctl`/`linear`/`final`），按列对齐解析：

```vuna
(handle (comp ())
   return x -> x
   fun emit n -> n + 1)
```

- 这些规则由 token 行列驱动；分支/绑定列不一致会报 `inconsistent indentation in case alternatives` 等错误。
- 其他括号内缩进块（例如括号内 `if`/`do` 的多行分支）尚未按同样方式全面支持，属于当前限制（见第 8 节）。

### 3.5 多行调用与运算符续行

**多行应用实参**（`pIndentedAppArgs`）：函数或其已有参数后换行，下一行缩进并以参数起始 token 开头时，后续缩进行视为追加参数，直到 `Dedent`：

```vuna
v = applyTwice
      (\x => x + 1)
      10
      20
```

也允许先写部分参数再换行追加：

```vuna
f a
  b
```

**运算符续行**（`pExprLoop`）：二元表达式在行尾遇到换行时，若下一行是运算符符号（可带缩进层级），则继续解析二元表达式：

```vuna
x = a
  + b
  * c
```

- 实现同时接受“换行后缩进 + 运算符”和“换行后直接运算符”两种形式，并用内部续行深度计数匹配对应的 `Dedent`；
- 续行规则只在 `<` 一元表达式/应用/运算符解析层生效；不构成隐式语句序列。

### 3.6 禁止隐式语句序列

- 函数/分支体默认是**单个表达式**；不能靠换行并置多条表达式：

```vuna
-- 错误：函数体被解析为两个表达式
f () =
  1
  2
```

- 多语句顺序执行必须显式写 `do` 块（见 5.5）。负例：`packages/compiler-surface/tests/check_errors/implicit_body_sequence.vuna`。
- 不在括号内时，词法器的 `Newline` 会阻止应用/运算符跨逻辑行自动延续；需要多行时按 3.5 的显式续行规则书写（或加括号）。

---

## 4. 声明

### 4.1 顶层结构与属性

顶层每个声明占一行（或一个缩进块），顺序书写；可选结构为：

```text
<attribute>* [export] <declaration>
```

- 属性在 `export` 之前，每个属性单独一行（可连续多个）。
- 属性语法 `@name` 或 `@name("string")`；识别三种：`builtin`、`opaque`、`role`。
  - 未知属性报 `unknown attribute '@name'`；同名属性重复报 `duplicate attribute`;
  - 目标检查：`@builtin` 只能用于 `axiom`；`@opaque` 只能用于 `type`；`@role` 只能用于 `data`/`newtype`/`class` 以及 `@opaque` 类型；构造子/类方法行上也可写 `@role`；
  - **属性只能出现在受信任标准库模块**（当前为 `packages/base/lib` 下的模块）；普通模块使用会报 `... is only allowed in trusted standard library modules`；
  - `@builtin("id")` 的 id 必须是已知内部 intrinsic，否则报 `unknown intrinsic '...'`。
- 角色（`@role`）把构造子/类方法/类型绑定到编译器规范角色（如 `core.bool`、`role.class.eq`、`core.type.nat.plus`）。编译器内部逻辑按角色表工作，用户自定义同名类型（如自己的 `Nat`/`Eq`）不会触发内建语义。
- 作用域内重名声明/重复签名/重复构造子会在解析或名字解析阶段报错。

### 4.2 声明类别总览

| 声明                 | 语法入口                                     | 说明                      |
| -------------------- | -------------------------------------------- | ------------------------- |
| 导入/导出            | `import` / `export import` / `export module` | 见 1.4                    |
| 类型签名             | `name : Type`                                | 与函数子句分离            |
| 函数子句             | `f p1 p2 = expr`                             | 同名多子句按顺序匹配      |
| `data` / `newtype`   | `data T ... where` / `data T = C ...`        | ADT / 归纳族 / 单构造子   |
| `record`             | `record R ... where`                         | 结构记录                  |
| 类型别名             | `type T ... = Type`                          | 类型展开                  |
| 不透明类型           | `@opaque("id") type T ...`                   | 仅受信任标准库            |
| `axiom`              | `axiom name : Type`                          | 类型占位；可绑定 builtin  |
| `effect`             | `effect name ...`                            | 效应及操作声明            |
| fixity               | `infixl/infixr/infix p ops...`               | 自定义运算符优先级/结合性 |
| `class` / `instance` | `class C a where` / `instance C T where`     | 单参数类型类              |
| `where`（子句内）    | 函数子句后的局部绑定块                       | 等同 `let`，见 4.3        |
| `deriving`           | `deriving (Eq, Show)`                        | 附在 `data` 上            |

### 4.3 类型签名、函数子句、`where` 与 pattern guards

**类型签名**：

```vuna
f : Int -> Int
```

- 同一名字只允许一个签名（重复报告 `duplicate type signature for '...'`）。
- 签名可以与子句分开放置；有签名的顶层定义接受完整类型/效应/QTT/覆盖/终止检查；无签名定义当前走 `Any` 边界（7.8）。

**函数子句**：

```vuna
sum : Int -> Int -> Int
sum 0 y = y
sum x y = x + sum (x - 1) y
```

- 子句 `f p1 ... pn = expr` 中每个参数是**模式原子**（复杂模式需加括号，如 `f (Just x) (y :: ys) = ...`）。
- 同名子句按出现顺序组成匹配链；所有子句 arity 必须一致（否则报 `clauses of '...' have different arity`）。
- 零参子句 `x = expr` 是顶层值；零参值不允许多个子句（`value '...' has multiple defining clauses`）。
- 子句右端可以是：
  - 同一行表达式；
  - 换行缩进的单个表达式块；
  - `do` 块（多语句必须用 `do`）；
  - `impossible`（见 7.7）。

**`where` 局部绑定**（正例 `packages/compiler-surface/tests/check/where.vuna`）：

```vuna
double : Int -> Int
double x = y + y
  where
    y = x * 2

triple : Int -> Int
triple x = helper x + offset
  where
    helper n = n * 3
    offset = 1
```

- 形式：`where` 写在子句右端之后的缩进行（或在换行缩进的子句体块内），绑定位于更深缩进块中；
- 绑定形式同 `let`：`x = e`、局部函数 `f x = e`（含连续同名多子句）、模式绑定 `(a, b) = e` 等；
- 语义与 `let` 相同：非递归、顺序求值，可引用函数参数；局部函数等价于 lambda 值；
- 当前仅顶层函数子句支持 `where`；`case` 分支、instance 方法、guarded 子句不解析 `where`（见第 8 节）。

**Pattern guards**（顶层函数子句与 `case` 分支；正例 `packages/compiler-core/tests/check/guards_impossible.vuna`、`packages/compiler-codegen/tests/run/case_guards.vuna`）：

```vuna
classify : Int -> String
classify n
  | n < 0 = "neg"
  | n == 0 = "zero"
  | otherwise = "pos"

absolute : Int -> Int
absolute n | n >= 0 = n | otherwise = 0 - n
```

- 顶层函数子句支持行内 `| cond = expr | ...` 与换行缩进的 `|` 块；
- `case` 分支支持 `pat | cond => expr` 的行内链、缩进 `|` 块以及括号内列对齐形式（括号内每个分支目前只支持单个行内 guard）；guard 条件失败时会回退到后续 `case` 分支（解析器将整个 `case` 绑定到临时变量并脱糖为嵌套分支），若已无后续分支则生成对内建 `__vn_panic` 的调用；
- 多个 guard 脱糖为嵌套 `if`；`otherwise` 作为兜底分支（Prelude 导出 `otherwise = True`）；守卫条件不满足且无兜底时生成对内建 `__vn_panic` 的调用；
- `otherwise` 当前由解析器特殊识别，遇到它后不再继续生成后续 guard 分支，应放在最后；
- instance 方法 guards 或局部 `let` 绑定 guards 仍不支持；带 guards 的顶层子句不解析 `where`；`case` 分支也不解析 `where`。

### 4.4 `data` / `newtype` / `deriving`

**一般形式**：

```vuna
data Tree a(..) : Type where
  Leaf : Tree a
  Node : Tree a -> a -> Tree a -> Tree a

-- 等价的无参/单构造子写法
data Color : Type where
  Red : Color
  Green : Color

newtype Mod = MkMod Int

-- 单构造子简写（带类型参数/索引时也可用 where 形式）
data Box a = MkBox a
```

规则：

- 头部：`data Name [header] [: Kind] where`：
  - `Name` 后、`:`/`where` 前可写参数列表；小写标识符作为类型参数被收集；`(..)` 设置“导出全部构造子”模式（只有在 `export data` 时生效）；其他括号/花括号组被跳过；
  - 可选 kind 签名（如 `Nat -> Type -> Type`）解析并用于确定类型参数数量（参数少时补合成参数）；当前 kind 本身不做完整 kind 检查；
  - `data Name = Ctor T1 T2` / `newtype Name = Ctor T` 是单构造子、单行形式，无 kind/`where` 块，不收集参数。
- 构造子（`where` 缩进块中逐行）：
  - `Ctor : T1 -> T2 -> ... -> Ret`
  - `Ctor@{ f1 : T1, f2 : T2 } : Ret`（命名字段构造子，见 4.5 / 5.9）；
  - 构造子的**运行期 arity** = 非隐式顶层箭头数量（或命名字段数量）；前导 `{a : Type} ->` 隐式 binder 运行期擦除；
  - 构造子返回类型必须是声明的类型族且参数个数匹配；索引类型可返回任意索引项（如 `Vec (Succ n) a`）；
  - 同一模块内构造子重名报 `duplicate constructor`。
- 布尔谓词索引：`Base.Basic` 提供 `So : Bool -> Type` 与唯一构造子 `Oh : So True`；`So b` 可按 `b` 精化（`refine Oh` 在分支内得 `b = True`），`So False` 的 `Oh` 分支不可达（正例 `so.vuna`，负例 `so_false_pattern.vuna`）；
- 索引归纳族示例（B4）：

```vuna
data Nat(..) : Type where
  Zero : Nat
  Succ : Nat -> Nat

data Vec(..) : Nat -> Type -> Type where
  VNil  : {a : Type} -> Vec Zero a
  VCons : {n : Nat} -> {a : Type} -> a -> Vec n a -> Vec (Succ n) a
```

- `newtype` 当前按单构造子 `data` 处理，**不做透明去装箱**。
- `deriving` 可写在 `data` 构造子块之后（缩进块内或块外紧跟一行）：

```vuna
data A where
  A : A
  deriving (Eq, Show)     -- 写在构造子块内

data B where
  B : B
deriving (Eq, Show)       -- 或写在块外紧跟一行
```

- 当前 `deriving` 只支持标准角色类 `Eq` 与 `Show`（其他类报 `deriving '...' is not supported`）：
  - `Eq`：生成 `==` 与 `/=`（结构相等 / 不等）；
  - `Show`：生成 `show`（转到内建 `showValue` 结构打印）。
- `deriving` 当前只在 `data`（含 `newtype` 的 `where` 形式）解析路径中读取；`record` 声明不支持 `deriving`。

### 4.5 `record`

```vuna
record Box a where
  value : a
  tag : String
```

- 语法：`record Name [params] where` + 缩进字段行 `field : Type`；参数收集规则同 `data` 头（小写标识符；括号组跳过）。
- 记录类型在类型系统中按**结构记录**展开，不引入名义身份（两个字段集合/类型兼容的记录类型可互相约束）。
- 值的构造与使用：
  - 位置构造：`Point 1 2`（按声明字段顺序；参数个数不符报错）；
  - 命名字段构造：`Point@{ y = 2, x = 1 }`（按声明字段重排；也支持大写记录名的 `Point { x = 1, y = 2 }` 形式）；
  - 记录字面量结构形式（也可用于匿名记录）：`{ x = 1, y = 2 }`、简写 `{ x, y }`、空记录 `{}`；
  - 投影：`p.x`（链式 `p.q.r`）；字段名解析为全局字段 id；
  - 更新：`{ p | x = 3 }`（要求基础值为记录、字段存在且类型匹配；缺字段/未知字段报错）。
- 模式：
  - `{ x = p, y = q }`（闭记录模式，字段集合/类型需匹配）；
  - `Point@{ x = p, .. }`（命名记录模式，开模式用 `..`；闭模式要求覆盖全部字段）；
  - `Point p1 p2`（位置记录模式，按声明字段顺序展开为闭记录模式）；
  - 开记录类型 `{ x : Int | r }`：尾变量 `r` 参与记录统一；同一签名中共享同一尾变量会约束两处剩余字段一致（例如 `type OpenRow r = { x : Int | r }`，`sameRow : OpenRow r -> OpenRow r -> Int` 对 `{x,y}` 与 `{x}` 参数报错）；`{ x : Int | r } -> T` 与隐式 binder `{x : Int} -> T` 按花括号内 `|`/冒号后逗号区分。
- 导出：`export record R` 导出记录类型；字段通过类型结构参与检查。
- 选择器函数：`R.field` / `Mod.R.field` 解析为投影 lambda（类型为包含该字段的开放结构记录到字段类型）；不生成未限定的顶层字段名函数，避免不同记录同名字段冲突。

### 4.6 `type` 别名与 `@opaque`

**类型别名**：

```vuna
type Pair a b = (a, b)
type NatList = List Nat
```

- 语法：`type Name [params] = Type`；参数可写空白分隔 `type Pair a b = ...`，或括号内逗号分隔 `type Pair (a, b) = ...`；
- 别名在类型应用时按参数替换展开；可 `export`/`import`；
- 别名展开递归深度/循环别名当前没有专门终止检查（见第 8 节）。

**不透明原语类型**（仅受信任标准库）：

```vuna
@opaque("array")
export type Array a

@opaque("type.plus")
@role("core.type.nat.plus")
export type Plus n m
```

- 语法：`@opaque("id") type Name params`（**没有** `=`）；参数规则同类型别名；
- 绑定到内部 intrinsic 类型；`@opaque` 形式不带 `=`；带 `=` 的 `type` 是普通别名声明，`@opaque` 与 `=` 混用会报错。

### 4.7 `axiom`

```vuna
@builtin("io.println")
export axiom println : String ->{io} Unit
```

- 语法：`axiom name : Type`，只解析为类型占位，不产生运行时实体；可作为导入/导出类型声明的一部分。
- 与 `@builtin("id")` 结合时绑定到内部 intrinsic（仅受信任标准库可用；id 未知报错）。
- 无 `@builtin` 的普通 `axiom` 当前仅作为占位；不能当作可调用的运行时函数。

### 4.8 `effect`

```vuna
effect ask
  ctl ask : Int -> Int

effect state
  fun get : () -> Int
  linear ctl put : Int -> Unit

export effect state a
  fun get : () -> a
  linear ctl put : a -> Unit
```

- 名称必须全小写（解析器拒绝含大写字母的名字）。
- 头部可带参数：`effect name p1 p2 ...` 或 `effect name (p1, p2)`；参数作为类型变量可出现在操作签名中，也是效应行标签的类型参数：`{state Int}` 与 `{state Bool}` 是不同标签（统一时比较并统一参数类型），标签参数个数必须与 `effect` 声明的参数个数一致；未声明的全小写名称仍作为行变量处理。
- 缩进块中每个操作一行，kind 关键字：
  - `fun op : T`：普通函数式操作；
  - `ctl op : T`：带显式一次性续延的操作（handler 子句中最后一个参数是续延）；
  - `linear ctl op : T`：`ctl` 的线性续延版本（续延参数必须恰好使用一次，检查按语法出现次数统计）；
  - `final ctl op : T`：无续延的终止操作（handler 直接返回答案）。
- 操作签名是柯里化函数类型 `arg1 -> ... -> result`；操作 arity = 显式顶层箭头数量（解析器 `arrowChainArity`）；操作名进入作用域，调用必须**直接饱和应用**（如 `ask 1`、`get ()`），不支持裸值或 `perform` 语法；调用点把所属 effect 标签（带实例化后的 effect 参数类型）加入当前效应行，effect 参数与操作签名中的同一参数类型变量共享实例化，例如 `get : () -> a` 在 `{state Bool}` 上下文中返回 `Bool`，不能同时当作 `Int` 使用。
- `export effect` 导出效应名称及全部操作；未限定及限定（`Effects.ask`）调用均可；handler 子句也支持限定操作名。
- 重复操作名报 `duplicate effect operation`。
- 解析器还接受 `linear effect ...` 前缀（设置 `deIsLinear`），但当前没有额外的线性效应检查语义，属于待补充。

### 4.9 fixity 与自定义运算符

```vuna
infixl 6 <+>
infixl 7 <*>, <**>      -- 逗号分隔多个运算符
infixr 8 **
infix 4 =~

(<+>) : Int -> Int -> Int
(<+>) a b = a + b
```

- 声明形式：`infixl`（左结合）/ `infixr`（右结合）/ `infix`（非结合意图），后接优先级整数（约定 0–9）和逗号分隔的运算符名（符号或标识符）。
- 解析器在解析模块前**预扫描** fixity 声明（`prescanFixities`），因此声明可出现在模块任意位置，对全模块运算符解析生效。
- 默认 fixity：未声明的自定义运算符按 `infixl 9`（左结合，最高）。
- 优先级数值与内建表在同一数值刻度上（数值越大结合越紧）：内建 `$` 为 0，`||`/`>>=` 为 1，`&&` 为 2，比较为 3，`::` 为 4，`++` 为 5，`+ -` 为 6，`* / %` 为 7，反引号中缀为 8，未声明自定义为 9。因此 `infixl 6 <+>` 与 `+` 同优先级。
- 自定义运算符定义：
  - 顶层/实例/类的方法名可写为 `(<op>)`，如 `(<+>) a b = ...`；
  - 运算符在表达式中作为中缀使用（或反引号中缀）；
  - 未声明 fixity 时默认为左结合 9。
- `infix`（非结合）规则：同优先级链式使用报 `non-associative operator chain at precedence N`；同优先级混用不同结合性（如 `infixl` 与 `infixr`）报 `ambiguous associativity at precedence N`；
- 跨模块 fixity：
  - fixity 声明按模块作用域生效；只有带 `export` 的 fixity 声明才进入模块导出表（`export infixl 6 <+>`）；
  - 加载器在解析模块前先加载其 `import` / `export module` 依赖，因此被导入模块导出的 fixity 在导入模块解析前已可见；未导出的 fixity 不向外传播；
  - `import` 列表会按列出的名字过滤可见 fixity；限定导入（`qualified`）仍为语法解析提供运算符 fixity；
  - 模块内本地 fixity 声明覆盖导入的 fixity；多个导入模块对同一运算符导出不同 fixity 时报 `conflicting fixity for operator ... between ...`；
  - `export module M` 会把 `M` 导出的 fixity 一并再导出；
- 当前限制：不支持运算符 section（如 `(+ 1)`）或把 `(+)` 当表达式值；不支持把运算符直接放在括号中作为函数值引用（声明/方法名位置除外）。

### 4.10 `class` / `instance`

```vuna
class Describe a where
  describe : a -> String

class Functor f => Applicative f where
  pure : a -> f a
  ap : f (a -> b) -> f a -> f b

instance Describe Bool where
  describe b = if b then "yes" else "no"

instance Num Mod where
  (+) (MkMod a) (MkMod b) = MkMod (a + b)
```

- **类声明**：`class [ParentConstraints =>] C a where` + 缩进方法签名：
  - 必须且只能有**一个**类型参数（否则 `class declarations require exactly one type parameter`）；
  - 可选父类约束（可逗号分隔多个）：`class C a => D a where`；父类必须已声明（`lookupClassInfo`）；
  - 方法行：`name : Type` 或 `(op) : Type`（括号运算符方法名）；方法类型可为多态/带约束；
  - 方法行可带 `@role(...)`（仅标准库）；方法名进入值作用域；`export class` 同时导出方法。
- **实例声明**：`instance C T where` + 缩进方法子句：
  - 实例头 `T` 必须是**具体类型**（不能含未实例化类型变量）；可写类型构造子（如 `Maybe`、`List`）、`Mod`、记录类型等；同一类对同一实例头的重复实例报错（`duplicate instance for class ... and type ...`），含未定变量的实例头报错（`instance head ... must be a concrete type`）；
  - 必须实现类的**全部**方法（缺方法报 `instance for class '...' is missing method '...'`）；方法子句 arity 必须等于所实现方法的声明 arity，可写多子句（arity 须一致）；
  - 方法子句 `name pats... = expr` / `(op) pats... = expr`；方法子句内**不接受**方法签名、`where` 或 guards（当前解析器只解析模式子句体）；
  - 实例方法在解析期生成带方法签名的合成顶层函数（`fiCheck = 1`）并接受类型/覆盖/终止等检查；实例按类名 + 实例头类型键登记。
- **约束**：类型前可写 `C a, D b => T`（见 7.1/7.4）；带约束函数体检查时约束中的类型变量作为 rigid 变量进入上下文；调用点按具体类型实例化。
- **派生**：仅 `data` 上的 `deriving (Eq, Show)`，见 4.4。
- **当前限制**：多参数类型类、功能依赖、条件实例头、默认方法、完整字典传递/开放世界运行时多态均未实现；实例声明头必须具体（不能写 `instance C (Maybe a)` 这类带变量的实例头）；类方法调用按第一个实参的具体类型查实例，无具体类型时走当前实现的动态/延迟路径（见 7.4 与第 8 节）。

---

## 5. 表达式

### 5.1 概览

当前支持的主要表达式构造：

- 字面量：整数、浮点、字符、字符串（含插值与三引号）；
- 变量、构造子、限定名、字段投影；
- 函数应用（并置）、运算符表达式（内建与自定义）、一元负号、`$`、反引号中缀；
- `if ... then ... else ...`；
- `let ... in ...`（行内、缩进块、括号内列对齐）；
- `case ... of ...`（缩进块、括号内列对齐）；
- `do` 通用顺序/单子块；
- `handle`、`handler`、`with`；
- lambda `\params => expr`；
- 列表 `[]` / `[e, ...]`、`::`、元组、`()`、括号分组 `(e)`、表达式类型标注 `(e : T)`；
- 记录字面量/更新、命名字段构造 `C@{...}` / `R@{...}`；
- `impossible`。

### 5.2 字面量、标识符、限定名、应用与投影

- 字面量同 2.3；字符串插值生成字符串表达式，插值部分的类型限制见 2.3。
- 标识符为变量/构造子/函数引用；大小写区分解析用途（构造子/记录由解析与名字解析阶段区分）。
- 限定名：`Mod.member`、`A.B.member`（点链）；解析时：
  - 若点链头是当前作用域内的值/构造子，则按字段投影 `e.f` 解析；
  - 否则尝试把最长前缀匹配为已注册的模块限定符，再取成员（值、构造子、效应操作等）。
- 应用：空白并置 `f a b`，左结合；支持柯里化、部分应用、函数作为值；构造子应用；记录位置构造 `R e1 e2`（当首标识符是记录类型名时解析为记录构造）。
- 投影：`e.field`，可链式 `e.a.b`，作为后缀绑定紧于应用（`f e.x` 是 `f (e.x)`）。
- 不支持“操作符 section”、裸运算符值；函数参数若需要负数字面量需加括号（如 `f (-1)`）。

### 5.3 运算符表达式与 `$`

内建与自定义运算符按 fixity 优先级解析（数值越大越紧；具体表见 4.9）。语义速查：

| 形式                               | 优先级/结合性 | 说明                                                                                                          |
| ---------------------------------- | ------------- | ------------------------------------------------------------------------------------------------------------- |
| `$`                                | 0 / 右        | 低优先级应用：`f $ x` → `f x`；`f $ g $ x` → `f (g x)`；已有多参应用 `f a $ b` 会把 `b` 追加为参数            |
| `>>=`                              | 1 / 右        | `Monad` bind；也支持作为方法调用（`>>=` 角色/实例）                                                           |
| `                                  |               | `                                                                                                             | 1 / 左 | `Bool` 逻辑或 |
| `&&`                               | 2 / 左        | `Bool` 逻辑与                                                                                                 |
| `==` `!=` `/=` `<` `<=` `>` `>=`   | 3 / 左        | 相等/比较；`/=` 归一化为 `!=`；`==/!=` 对内建类型结构相等或走 `Eq`；有序比较 `Int/String/Float/Char` 或 `Ord` |
| `::`                               | 4 / 右        | cons，脱糖为 `Cons`（列表）                                                                                   |
| `++`                               | 5 / 左        | `String` 拼接                                                                                                 |
| `+` `-`                            | 6 / 左        | 数值运算（`Num` 重载 / 内建快路径）                                                                           |
| `*` `/` `%`                        | 7 / 左        | `* /` 数值；`%` 当前只接受 `Int`                                                                              |
| ``x `f` y``                        | 8 / 左        | 脱糖为 `f x y`；`f` 可为限定名                                                                                |
| 未声明自定义运算符                 | 9 / 左        | 脱糖为二元函数应用                                                                                            |
| 自定义固定 `infixl/infixr/infix p` | `p`（0–9）    | 按声明优先级；`infixr` 右结合；`infix` 为非结合（同优先级链式/混用结合性报错）                                |

补充：

- 一元 `-`：`-x`，应用于 `Int`/`Float`（`EUnary "-"`）；结合为 `- f x` = `-(f x)`；
- 自定义运算符表达式 `a <+> b` 脱糖为 `(<+>) a b` 形式的应用（解析器构造 `EApp (EApp (EVar op) [lhs]) [rhs]`，再交给名字解析映射到函数/方法）；
- 用户不能重定义保留运算符的语法形式（`->`、`::` 等由语法固定）；内建运算符在 `Num`/`Eq`/`Ord`/`Monad` 等类型类上下文可按实例分派（见 7.4）；
- `$` 的解析直接并入应用链，不是普通二元函数调用。

### 5.4 `if`、`let`、`case`

**`if`**：

```vuna
if cond then a else b
```

- 条件必须是 `Bool`；两个分支类型统一；分支可为换行缩进块（`then`/`else` 后换行缩进）；
- 分支体若含多条语句需写 `do`；
- 效果取分支效果的合并（类型检查阶段处理）。

**`let`**：

```vuna
-- 行内单绑定
let x = e in body

-- 缩进块（多个绑定）
let
  double x = x * 2
  (a, b) = (n, n + 1)
in double a + b

-- 括号内列对齐（见 3.4）
(let
   x = 10
   y = x + 5
 in x + y)
```

- 绑定形式：
  - `x = e`；
  - 局部函数 `f x y = e`（必须为变量名作为函数名）；连续同名的多子句局部函数 `f p1 = e1; f p2 = e2` 会合并为一个 lambda 值，各子句参数个数必须一致，并按统一模式矩阵做覆盖/精化检查；
  - 模式绑定 `pat = e`（如 `(a, b) = e`）；
- 绑定**顺序、非递归**；后续绑定/函数体可引用前面绑定，绑定不可自引用；`where` 块和 `do` 块中的 `let` 同样支持连续多子句局部函数；
- 局部 `let`/lambda 当前按单态推断，不做局部 let 泛化；
- 模式绑定会做覆盖检查（不可驳模式报错）；局部多子句函数与 lambda 模式通过合成 `case` 接入同一穷尽检查。

**`case`**：

```vuna
case expr of
  Just x => x + 1
  Nothing => 0
```

- 缩进块形式：`of` 后换行缩进，分支 `pat => expr`；分支体可为缩进块（含 `do`）；
- 分支可带 guards：`pat | cond => expr`，支持行内链、缩进 `|` 块（见 4.3）；括号内列对齐形式见 3.4；
- 分支模式与类型/索引统一（分支内局部精化）：每个分支在独立作用域内进行模式统一，分支体内可见 scrutinee 与上下文类型的索引细化（例如 `Vec n Int` 的 `VNil` 分支内 `n = Zero`），离开分支后回滚这些细化，不泄漏到其他分支；带签名定义的 `case` 做穷尽检查（索引构造子按相容性跳过不可能分支）；
- 分支体可为 `impossible`（见 7.7）；
- 仍不支持在分支体后直接写 `where`。

### 5.5 `do` 块

```vuna
step : Int ->{io} Int
step x = do
  let y = x + 1
  println "step"
  if y > 0 then do
    y
  else
    0
```

语法与解析规则（`parseDo`）：

- 必须写成 `do` 后换行 + 缩进块；块不能为空；最后一条语句必须是表达式（`do block must end with an expression`）。
- 语句形式：
  1. 表达式语句 `e`；
  2. `let` 绑定：`let x = e` / `let f x = e` / `let pat = e`（**不写 `in`**；局部函数/模式绑定同 `let`）；
  3. 单子绑定：`pat <- e`（`<-` 必须在语句顶层，括号内的 `<-` 不算语句绑定）。
- 语句由换行分隔，块尾 `Dedent` 结束。

语义（类型检查在 `Infer.vuna::inferBlockStmts` / 核心 `RBlock`）：

- **无 `<-` 时是普通顺序块**：语句按顺序执行；非末尾表达式语句丢弃其结果，但要求其类型为 `Unit` 或带非空效应（否则报错 `statement discards a pure value ...`）；块结果为最后表达式类型/效应。`let` 绑定依次进入后续作用域。
- **有 `<-` 时是单子块**：同一块内所有 `<-` 必须统一到同一个 monad `m`（`bind` 类型为 `m a -> (a ->{e} m b) ->{e} m b`）；块尾结果必须是 `m T`（通常用 `pure` 构造）；中间普通效应语句仍进入效应行（monad 与效应行相互独立）。
- 若混合不同 monad（如 `Maybe` 与 `List`）报类型错误；`bind` 非 monad 类型报错；
- 纯值表达式的非末尾丢弃报错（见负例 `discard_pure_stmt.vuna`、`mixed_monad_bind.vuna`、`bind_not_monad.vuna`）。
- `do` 本身不提供 `return` 关键字；单子返回使用 `pure` 或实例方法。

### 5.6 `handle`、`handler` 与 `with`

**`handle` 表达式**（正例 `packages/compiler-core/tests/check/effects.vuna`、`effects_handlers.vuna`、`packages/compiler-codegen/tests/run/handle_layout.vuna`）：

```vuna
runAsk : (() ->{ask} Int) -> Int
runAsk comp = handle (comp ())
  return x -> x + 1
  ctl ask n k -> k (n + 42)
```

- 三种子句布局：
  1. 缩进块：`handle comp` 后换行缩进 `return`/`fun`/`ctl`/`linear ctl`/`final ctl` 子句；
  2. 括号内列对齐：见 3.4；
  3. 花括号：`handle comp { fun op args -> body ... }`（子句按关键字在括号深度 0 切分）。
- 子句形式：
  - `return pat -> body`：可选、至多一次（重复报 `duplicate return clause`）；`pat` 当前要求为变量或 `_`；省略时等价于恒等；
  - `fun op p1 ... pn -> body`：操作结果求值后自动恢复一次续延；
  - `ctl op p1 ... pn k -> body`：绑定一次性续延 `k : opResult -> answer`；可调用 `k` 恢复、直接返回（abort）丢弃续延；重复恢复运行时 panic `one-shot continuation resumed more than once`；
  - `linear ctl op ... k -> body`：同 `ctl`，另要求续延 `k` 在子句体中按语法出现次数恰好使用一次（0 次/多次报错）；
  - `final ctl op p1 ... pn -> body`：无续延参数，直接返回 handler 答案。
- 子句覆盖与匹配：
  - handler 必须覆盖被处理 effect 的全部操作（缺操作报错 `handler for effect '...' is missing operation '...'`）；操作 kind 必须与声明一致（错误如 `handler clause kind mismatch`）；
  - `fun` / `final ctl` 子句的 pattern 数量 = 操作 arity；`ctl` / `linear ctl` = arity + 1（最后为续延）；
  - 操作唯一参数是 `Unit` 时可省略该 `()` 模式（如 `fun get -> 7`）；当前 handler 子句的每个 pattern 只允许变量、`_` 或 `()`（其他报 `B3 handler clause patterns must be variables, _ or ()`）；
  - handler 子句操作名可为限定名。
- 类型/效应：被处理计算 `comp` 的效果行去掉被处理 effect 标签，剩余行与 `return`/handler 子句体（及 continuation 使用处）的效应合并；答案类型为 handler 子句/return 的统一类型。`handle` 内层未匹配的操作继续向外传播（运行时通过 handler 链）。
- `comp` 通常需是饱和调用（如 `(comp ())`）；`handle` 接受表达式作为被处理动作。

**`handler` 字面量（一等 handler）**：

```vuna
h = handler
      return x -> x * 2
      ctl ask n k -> k (n + 1)

with h (ask 7)
```

- `handler` 后必须换行缩进子句；子句语法与 `handle` 相同；
- 类型为 `(Unit ->{handled | r} a) ->{r} b`（把处理后的计算 thunk 映射到答案，剩余效应行为 `r`）；
- handler 值是普通闭包，可绑定、传递、在 `with` 中使用。

**`with` 表达式**：

```vuna
with h comp
```

- 解析为 `h (\__with_comp -> comp)`（`h` 取后缀/原子表达式，`comp` 取一元表达式；复合表达式请加括号）；
- 将 `comp` 作为 thunk 传给 handler 值执行；被处理计算的效应行应符合 handler 的处理范围。

### 5.7 Lambda

```vuna
\x => x + 1
\x y => x + y
\x, y => x + y            -- 逗号与空格等价
\() => 0
\(a, b) => a + b
\x => do
  ...
```

- 语法：`\` + 参数 + `=>` + 分支体（体可换行缩进为单个表达式或 `do` 等）；
- 参数是模式原子（复杂模式加括号）；逗号可选、被忽略；
- `\(x : T) => e` 的参数类型标注参与检查（当前按独立的新类型变量环境解析，闭合具体类型可精确约束，外层类型变量暂不关联）；`\(0 x : T) => e` 擦除参数禁止在 lambda 体内运行期使用，`\(1 x : T) => e` 线性参数要求在每条路径上恰好使用一次；违反分别报 `erased (0) lambda variable ...` / `linear lambda variable ...`（正例 `lambda_mult.vuna`，负例 `lambda_erased_used.vuna`、`lambda_linear_unused.vuna`、`lambda_linear_twice.vuna`、`lambda_annotation_mismatch.vuna`）；
- lambda 体当前不做局部泛化；嵌套 lambda 可引用外层绑定；无 `where` 语法。

### 5.8 列表、元组、括号、类型标注与 `impossible`

- 列表：`[]`、`[e1, e2, ...]`；脱糖为列表构造子 `Nil` / `Cons`（通过核心角色查找）；`e1 :: e2` 同样脱糖为 `Cons`。要求当前作用域导入的 `List` 构造子存在（无隐式 Prelude）。
- 元组：`(a, b, ...)`（至少 2 元）；`()` 是 `Unit`。
- 括号分组：`(e)`；访问聚合/投影。
- 类型标注：`(e : T)`（`EAnnot`/`RAnnot`），检查 `e` 是否可子类型/统一到 `T`，表达式类型取标注类型；
- `impossible`：可作为函数子句体或 `case` 分支体（可出现在括号内），表示该分支不可达；类型检查用与分支体相同的模式推断/统一探针验证整个模式序列与期望类型/索引不相容（包括嵌套模式和函数子句多个参数间的依赖精化；可达时报 `impossible ... branch is reachable`）；不可达分支跳过常规检查与终止检查，代码生成落为运行时兜底失败（`match_fail`）。`impossible` 不是模式关键字。
- 负例：字面量在 `impossible` 可达分支、`bad_refl.vuna` 等见 `tests/check_errors/`。

### 5.9 记录与命名字段构造

- 记录字面量 `{ x = 1, y = 2 }`；简写 `{ x, y }`（等价于 `x = x`）；空 `{}` 解析为空记录；
- 记录更新 `{ p | x = 3 }`：按基础表达式后是否有 `|` 区分字面量与更新；更新字段必须存在；可同时更新多个字段；
- 字段投影 `p.x`；
- 命名字段构造（构造子）：
  - 声明：`C@{ x : T, y : U } : Ret`；
  - 表达式：`C@{ y = ..., x = ... }`（按声明字段名重排为位置参数）；必须给出全部声明字段（缺字段/未知字段/重复字段报错），简写 `C@{ x }` 等价 `x = x`；
  - 记录命名构造：`R@{ x = ..., y = ... }` 或 `R { x = ..., y = ... }`（大写记录名）；同样必须给出全部字段；
  - 记录位置构造：`R e1 e2`（按字段声明顺序；字段数必须匹配）；
  - 模式：`C@{ x = p, .. }` / `R@{ x = p, .. }` / 大写 `R { x = p, .. }`；`..` 表示开模式，缺省字段补通配；无 `..` 时必须覆盖全部字段（缺字段/未知字段/重复字段报错）；记录位置模式 `R p1 p2` 按字段声明顺序匹配；
  - 字段选择器函数：`R.field`（或限定名 `Mod.R.field`）是结构选择器函数 `\r => r.field`，可用于高阶/部分应用，也可写成 `R.field r`；
- 记录类型（7.1）：闭合 `{ x : Int, y : Int }`、开放 `{ x : Int | r }`；
- 限定名形态的命名字段构造表达式、记录位置构造与记录构造均支持（`Mod.C@{...}`、`Mod.R@{...}`、`Mod.R { ... }`、`Mod.R e1 e2`）；限定名中的模块别名需已通过 `import qualified ... as ...` 或普通 `import` 注册。

---

## 6. 模式

模式出现在函数子句参数、`case` 分支、handler 子句、`let`/`where` 绑定、lambda 参数中；函数子句参数位置是“模式原子”，复杂模式需加括号。

支持的模式种类（`Ast.vuna::Pattern`）：

| 模式                   | 示例                            | 说明                                                  |
| ---------------------- | ------------------------------- | ----------------------------------------------------- |
| 通配符                 | `_`                             | 不绑定                                                |
| 变量                   | `x`                             | 小写标识符（非保留字）；同名重复绑定报错              |
| 整数字面量             | `0`, `0xFF`, `1_000`            | 需与期望类型匹配；负数需通过 `0 - n` 计算或 guard     |
| 浮点/字符/字符串字面量 | `1.5`, `'a'`, `"hi"`            | 字符串不能插值                                        |
| 构造子                 | `Just x`, `Node l v r`          | 构造子 arity 必须匹配；参数是模式原子，复杂参数加括号 |
| 单元                   | `()`                            | `Unit` 构造子                                         |
| 元组                   | `(a, b)`                        | 对应元组类型                                          |
| 列表                   | `[]`, `[p1, p2]`                | 脱糖为 `Nil`/`Cons`                                   |
| cons                   | `x :: xs`                       | 右结合；`p :: q`                                      |
| 记录                   | `{ x = p, y }`, `{ x = p, .. }` | 闭/开记录模式；字段简写绑定同名变量                   |
| 记录位置模式           | `Point px py`                   | 按字段声明顺序匹配记录                                |
| 命名构造子/记录模式    | `C@{ x = p, .. }`, `R@{ ... }`  | `..` 开模式；闭模式必须全字段                         |
| as 模式                | `xs@(x :: _)`                   | 变量 `@` 模式原子；`_@pat` 也接受                     |
| 原子及嵌套             | `(Just (Just x))`               | 括号内可递归模式                                      |

规则与限制：

- 同一子句/分支/绑定内重复绑定变量报 `duplicate pattern variable '...'`；构造子 arity 不匹配报错；构造子名未定义报错；
- 字符串模式中的插值报错；
- 模式绑定（`let`/do `let`）在检查阶段做不可驳/穷尽检查；`case` 和带签名多子句的穷尽检查见 7.7；
- 当前模式中的负整数字面量不直接作为语法支持；
- handler 子句模式额外受限为变量/`_`/`()`（见 5.6）。

---

## 7. 类型、效应与检查

### 7.1 类型语法

表面类型（`Ast.vuna::SurfaceType`）：

```text
Type          -- 名字/限定名；支持 Type、Type 1（级别暂不检查）
A -> B        -- 纯函数
A ->{row} B   -- 带效应行函数
(x : A) -> B  -- 显式依赖 Pi binder
(0 x : A) -> B / (1 x : A) -> B -- 带多重量显式 binder
{a : Type} -> B / {a, b : Type} -> B -- 隐式 binder
{n : Nat} -> B -- 隐式依赖/索引 binder（运行期擦除）
(a, b)        -- 元组类型
{ x : T, y : U } -- 闭合记录类型
{ x : T | r } -- 开放记录类型（尾变量参与剩余字段统一）
a = b         -- 等式类型（写成类型层项）
(x : A) ** B  -- Sigma（依赖对）
C a, D b => T -- 类型类约束（多个约束逗号分隔）
```

- 类型应用：并置 `List a`、`Vec n a`、`Either e a`；高阶应用 `m Int`、`f a` 在内部以 `TyApp` 表示并参与统一（支持部分应用的类型构造子作为类实例头/约束参数）。
- 原子类型：`()` 等价 `Unit`；类型名支持限定名；类型位置的非负整数字面量解析为 `Nat` 一元构造子项（`0` = `Zero`，`2` = `Succ (Succ Zero)`），可与 `Plus` 归约配合（负数字面量报错）。
- `[...]` 解析为 `StRow` 占位（当前不做行类型检查）。
- `Type` 后的整数字面量（如 `Type 1`）被解析后忽略，当前**不检查宇宙层级**。
- 依赖 Sigma 展开：`(x : A) ** B` 检查时展开为二元组类型（binder 作为一阶项变量参与索引统一）；没有独立的 Sigma 投影/消除器，使用普通元组 `(a, b)`、模式与 `fst`/`snd`。
- 等式类型：`a = b` 表示为类型层项 `Eq a b`；构造 `refl ()` 产生 `Eq t t`，统一时检查定义相等（`refl` 要求一个 `Unit` 实参）；提供类型级等式内置 `transport : {a b : Type} -> (a = b) -> a -> b`、`eqSym`、`eqTrans`（证明运行期擦除，`transport` 返回原值）；仍不支持依赖 motive 推导的项索引 `rewrite`/`J` 消除；负例 `bad_refl.vuna`（`Zero = Succ Zero` 的 `refl` 被拒绝），正例 `equality_transport.vuna`。
- 类型别名展开：`type Name params = T` 在类型应用时替换参数展开；可跨模块导出/导入。
- 记录类型为结构类型；开记录类型尾变量参与剩余字段约束，字段投影在未知/开放记录上添加字段约束。
- 类型层项语言是**第一阶**的：构造子（`Zero`、`Succ n`、`Plus m n` 等）、变量与非负 `Nat` 字面量；作用域内的顶层函数可出现在类型索引位置，按饱和应用解析为未解释项 `Module.fn args`（检查 arity，不做通用归约）；类型层算术只在 `Plus` 上有定义性归约（见 7.5），**不支持通用类型层函数定义与归约**。

### 7.2 函数类型、隐式 binder 与多重量

- 函数类型右结合：`A -> B -> C` = `A -> (B -> C)`；每个箭头可独立带效应行 `A ->{e1} B ->{e2} C`。
- 显式命名 binder `(x : A) -> B`：`x` 可在返回类型 `B` 中作为一阶项变量出现；定义检查时按子句模式对应的项约束 binder 变量（依赖 Pi）。
- 隐式 binder：
  - `{a : Type}`（以及 `Row`）中的 binder 作为类型变量；`{a, b : Type}` 等价于连续两个隐式 binder；
  - 其他类型（如 `{n : Nat}`）的 binder 作为可统一索引变量，**运行期擦除**：不占函数/构造子运行期 arity，调用点不传，也不占 ABI 槽；
  - 隐式 binder 在调用处由类型/索引统一推导，不需要显式传参。
- 多重量：
  - `(0 x : A)`：擦除参数；绑定的模式变量不得出现在运行期表达式（静态检查），但显式 `(0 ...)` 参数**当前仍保留运行期 ABI 槽位**（见第 8 节）；
  - `(1 x : A)`：线性使用，见 7.6；
  - 省略多重量（`(x : A) ->`）默认为无限制（ω）；
  - 多重量语法写在显式 binder 的括号内，位于变量名之前；lambda 中的 `(1 x : T)`/`(0 x : T)` 同样做线性/擦除使用检查（5.7）。
- 隐式 binder 的运行期擦除已实现；函数/构造子 arity 计算忽略隐式箭头。

### 7.3 效应行

语法：

```vuna
A -> B                  -- 纯函数（等价于 {}）
A ->{} B
A ->{ask} B             -- 单个效应标签
A ->{io} B
A ->{ask, extra} B      -- 多个标签
A ->{ask | r} B         -- 标签 + 行尾变量
A ->{r} B               -- 仅行变量
```

- 效应标签：必须是已声明的 `effect` 名称或内建 `io`；标签可带类型参数（如 `{state Int}`），参数个数必须与 `effect` 声明一致（否则报 `effect '...' expects N type argument(s)`），参数类型参与行统一（`{state Int}` 与 `{state Bool}` 不可统一）；全小写未声明且无参数名称视为**行变量**；大写未知名称报 `unknown effect '...'`；
- 行尾语法 `{e1, ..., | r}` 需要一个前导标签（不支持只有尾变量的 `{| r}`）；
- 效应行进 scheme 量化（行变量与类型变量一起）；带签名定义体内行变量按 rigid 检查，使用点以 fresh 柔性行/类型变量实例化；
- 子类型/子效应关系：`actual ⊆ expected`（纯函数可用于期望任意效应的位置）；柔性行尾可吸收剩余标签；
- 效应操作的调用把所属 effect 标签（带该操作实例化的 effect 参数类型）加入当前效应行；
- `handle` 的处理：从被处理计算的效果行中删除所处理 effect 的标签（按 effect 名称匹配；一个效应名在一个行中只有一个标签实例），剩余行与 `return`/handler 子句体的效应合并到外层（`Infer.vuna::inferHandle`）；
- 日志/IO 原语（`print` 系列、文件、进程、argv、时间等，见 `Base.IO`）带 `{io}`；字符串/数组/Map 等纯操作保持纯；
- 入口 `main` 的效果行只允许空行或 `io`，且不允许未解析行变量（见 1.5）；
- 效应参数：`effect state a` 的参数既作为操作签名的类型变量，也作为行标签的类型参数；调用操作时两者共享同一组实例化变量，因此行标签参数与操作参数/返回值类型保持一致（正例 `effect_row_params.vuna`，运行时 `effect_row_params.vuna`，负例 `effect_row_param_mismatch.vuna`、`effect_row_param_arity.vuna`、`effect_row_param_op_mismatch.vuna`）。

### 7.4 类型类、约束、HKT 与单态化

- **声明与实例**：见 4.10。当前类型类均为**单参数**（`class C a`），可声明父类约束（如 `Functor f => Applicative f`、`Applicative m => Monad m`）。
- **约束语法**：类型前 `C a, D b => T`；约束可出现在函数签名、方法签名等类型位置；多约束逗号分隔。
- **检查**：
  - 带约束的泛型函数体检查时，约束中的变量进入 rigid 上下文并满足相应类（`scConstraints` 保存在 scheme 上）；
  - 使用多态函数时实例化 scheme 为 fresh 变量；
  - 实例解析主要依据方法调用**第一个实参的具体类型**做键查找（`class|typeKey`），也使用当前特化上下文/约束求解；部分无具体静态类型的方法调用当前退化为运行时按值类型动态派发（实现边界）；
  - 支持 HKT：内部类型 `TyApp` 表示高阶 kind 应用（如 `m Int`、`f a`）；统一时可解 `m Int ~ Maybe Int` 得 `m = Maybe`；约束/类型应用位置可使用类型构造子部分应用；但实例声明头本身要求具体类型（如 `Maybe`、`List`、`Mod`），不能带未实例化类型变量；
  - 运算符/字面量重载：
    - `+ - * /` 关联 `Num`；`== != /=` 关联 `Eq`；`< <= > >=` 关联 `Ord`；`>>=` 关联 `Monad`；`Int`/`Float` 等基础类型走内建快路径；
    - 整数字面量在非 `Int` 具体类型上下文中按 `FromInt` 实例转换（或 `Int`/`Float`/`Nat` 兼容类型），无约束时默认回退 `Int`；不可用类型报错（`literal_no_fromint.vuna`）；
    - 字符串插值要求 String/Int/Float/Char，不是 `Show` 重载；
- **单态化**：类型检查/解析后从入口 `main` 出发扫描受约束泛型函数/值调用点，按具体类型替换 scheme 变量并克隆函数体（递归调用共享特化体），将类方法/重载运算符/字面量重写为具体实例调用或内建；带约束的顶层无参值按使用点类型 clone；泛型模板本身由 DCE 裁掉（当前实现，见 `docs/bootstrap.md` B6 第十五阶段/第 16 阶段）。
- **派生 Eq/Show**：见 4.4。
- **当前限制**：多参数类型类、功能依赖、条件实例头、默认方法、完整字典传递与开放世界运行时多态均未实现；实例/调用点很多时单态化会增大生成 C 体积；`export instance` 无独立语义。

### 7.5 依赖类型、等式与类型层归约

- 依赖 Pi：见 7.2；模式匹配可把模式对应的项（变量、构造子如 `Zero`/`Succ n`）约束显式/隐式 binder 变量。
- 索引归纳族：见 4.4；构造子返回类型可写任意索引项；覆盖检查按索引相容性跳过不可能构造子（例如 `vhead : {n : Nat} -> Vec (Succ n) a -> a` 只写 `VCons` 分支即可）；
- 分支局部精化：`case` 分支、函数子句、lambda 参数和 `let`/`do` 模式绑定都使用作用域化统一（unification trail）在分支内临时统一模式返回索引与期望类型，分支体检查完成后恢复分支外类型；只影响当前分支的类型检查，不改变其他分支或后续上下文（正例 `indexed_case.vuna`，负例 `indexed_branch_mismatch.vuna`）；函数子句的显式依赖 binder 按模式对应项约束，单态化克隆对具体索引实例跳过不可达子句并保留可达子句的局部精化；
- 共享可行性判断：不可达分支（`impossible`）、分支体检查与覆盖相容性共用同一套模式推断/统一器；在试运行探针（trial unification probe）中于新鲜类型克隆上执行真实统一，失败只记录标志并由 trail 回滚，因此可识别嵌套模式矛盾、跨参数共享索引矛盾（正例 `indexed_case.vuna`，负例 `impossible_indexed_reachable.vuna`、`impossible_nested_case.vuna`）；
- 跨列索引覆盖：穷尽检查为每个构造子分支克隆剩余列类型与依赖项表示，并同时统一构造子返回索引和显式依赖 binder 对应的项（如 `(n : Nat2) -> Vec2 n Int` 中模式 `Z2`/`S2 m` 精化后续列），允许共享索引变量在后续依赖列传播（支持 `index`/`vzipWith` 等标准库定义）；
- 布尔谓词 `So` 索引已支持；等式类型：`a = b`，`refl ()` 产生 `Eq t t`；统一时检查定义相等；类型级 `transport`/`eqSym`/`eqTrans` 已支持；不实现依赖 motive 的项索引 `rewrite`/`J` 消除；
- 类型层归约：`Plus`（`Base.Data.Nat` 通过 `@opaque("type.plus") @role("core.type.nat.plus")` 声明）在 `core.nat.zero`/`core.nat.succ` 上做定义性归约；`tyUnify`/`tySubsume`/`tyCompatible` 先归一化；标准库 `vappend : Vec m a -> Vec n a -> Vec (Plus m n) a` 可检查；
- 不做类型层普通函数定义/归约（如用户自定义 `addN n m` 作为未解释项参与统一，不会归约为 `natAdd`），不支持 GADT 之外的通用类型函数、依赖记录字段、Sigma 投影消除器等；
- `impossible` 负责显式标记不可达分支（见 7.7）。

### 7.6 QTT：线性与擦除

- `(0 x : A)` 擦除参数：
  - 模式变量不得出现在运行期表达式（可用于类型或依赖位置）；违反报 `erased_used.vuna` 类错误；
  - 隐式 binder 在运行期完全擦除（不占 arity/ABI）；
  - 显式 `(0 ...)` 参数静态擦除检查已做，但**运行期 ABI 槽位当前仍保留**（留待后续）。
- `(1 x : A)` 线性参数：
  - 顶层函数线性参数必须是简单变量模式；
  - 函数体中必须**在每条路径上恰好使用一次**：顺序组合累加，`if`/`case` 分支取各分支使用次数的区间（min/max），要求 min == max == 1；某分支漏用或用多次报错（`linear_unused.vuna`、`linear_twice.vuna`、`linear_branch_unused.vuna`、`linear_branch_twice.vuna`）；
  - `linear ctl` handler 续延同样按路径使用次数检查恰好一次（`linear_continuation.vuna`）；
- lambda 参数多重量：`\(0 x : T) => e` 检查 `x` 不在运行期表达式出现；`\(1 x : T) => e` 检查 `x` 在每条路径上恰好使用一次（正例 `lambda_mult.vuna`、运行时 `lambda_mult.vuna`，负例 `lambda_erased_used.vuna`、`lambda_linear_unused.vuna`、`lambda_linear_twice.vuna`）；
- 默认多重量无限制；构造子字段多重量当前不检查；
- handler 主体/return/子句仍按保守顺序组合统计；线性使用检查尚未覆盖高阶闭包捕获与构造子字段多重量（见第 8 节）。

### 7.7 模式覆盖、`impossible` 与终止

- **穷尽覆盖**（`Exhaustiveness.vuna`）：
  - 对带签名的多子句函数、带签名定义体内的 `case`、局部多子句函数与 lambda 模式做统一模式矩阵覆盖检查；
  - 覆盖 ADT（含泛型 `List`/`Maybe`/`Vec` 等）、`Bool`/`Unit`、元组、记录、嵌套构造子、字面量（需通配兜底）；
  - 索引构造子按索引相容性跳过不可能分支；相容性使用与分支体相同的 trial unification，跨列索引约束与显式依赖 binder 项传播（见 7.5）；缺少分支报错（`nonexhaustive_case.vuna`、`nonexhaustive_function.vuna`、`indexed_coverage.vuna`、`indexed_binder_coverage.vuna`）；
  - 仅带签名定义受检（无签名走 gradual `Any`，见 7.8）。
- **`impossible`**：
  - 可作为函数子句体或 `case` 分支体；类型检查验证整个模式序列不可达（模式与期望类型/索引不相容，支持嵌套与跨参数依赖精化）；
  - 可达时写 `impossible` 报 `impossible ... branch is reachable`（负例 `impossible_reachable.vuna`）；
  - 不可达分支跳过常规检查与终止检查，代码生成落为运行时 `match_fail` 兜底；
  - 注意：`impossible` 是表达式而非模式关键字。
- **结构终止检查**：
  - 带签名的自递归函数：每个递归调用必须至少在一个参数位置传入该位置模式中的**严格子模式变量**（如 `VCons x xs` 的 `xs`），否则报 `termination check failed`（`termination.vuna`）；
  - 模块级调用图按 SCC 做互递归终止检查（消除旧的“`n + 1` 误判为减小”规则，负例 `plus_termination.vuna`、`mutual_termination.vuna`）；
  - 不检查高阶/间接递归（如通过函数值调用），lambda 内递归/遍历调用的完善留待后续规范；
  - 覆盖/终止检查仅对带签名定义生效。

### 7.8 类型检查边界（gradual `Any`）

当前仍是渐进类型系统的临时边界（Phase 2 目标之一）：

- **有类型签名的顶层定义**：检查类型、约束、效应行、QTT 多重量、覆盖与终止（受限片段）。
- **无签名的顶层定义**：在类型检查阶段视为动态 `Any`，不检查其体（因此当前自举编译器源码中大量无签名定义仍走此边界）。
- `axiom`（无 `@builtin`）同理作为占位；动态原语（`arrayGet`/`mapGet` 等 `Any` 相关）也在边界上。
- 局部 `let`/lambda 当前单态推断，不做局部泛化；局部多子句函数为非递归定义，按连续同名子句合并；无局部签名的索引类型多子句推断受单子句类型提交限制，复杂索引局部函数建议提升为顶层函数。
- 带签名定义中调用未签名定义得到 `Any`；`Any` 与具体类型统一时按当前实现宽松处理。
- 这是已知的临时兼容边界，**不应视为最终类型系统规则**；Phase 2 将原则化并逐步移除。

---

## 8. 当前限制与待补充

以下为截至 Phase 1 初稿、根据当前实现确认的边界；后续规范固化时会逐项更新。

### 8.1 词法、语法与布局

- 行首缩进禁止 tab；行内空白中的 tab 当前仍被当作空白跳过（未严格报错）。
- 字符串插值只允许 `String`/`Int`/`Float`/`Char`（不是通用 `Show`）；插值表达式不能跨行；模式中禁止插值。
- 普通字符串不能跨行；三引号字符串支持跨行但插值表达式仍不能跨行。
- `forall` 是保留字但没有表面语法；显式全称量化只能通过隐式 binder `{a : Type} ->` 等表达。
- `infix` 非结合声明已禁止同优先级链式使用与同优先级结合性混用；跨模块 fixity 已通过 `export` fixity 声明与依赖先加载正式传递（本地声明覆盖导入、冲突报错）。
- 不支持运算符 section、括号运算符值引用（`(+)` 只能用于声明/类方法/实例方法名）。
- `where` 仅支持顶层函数子句；`case` 分支、`instance` 方法不解析 `where`；带 pattern guards 的子句不解析 `where`；局部 `let`、`instance` 方法不支持 guards；括号内 `case` 分支每个分支目前只支持单个行内 guard。
- `do` 必须换行缩进，不支持行内 `do` 或花括号形式；不支持 `return` 语句；单子块要求同一 `m`。
- 括号内布局目前只正式支持 `case`/`let`/`handle`（以及 `handler` 是缩进块）；其他括号内缩进块、括号内 `if`/`do` 的多行布局仍受限。
- 记录：未生成未限定的顶层字段名函数（使用 `R.field` / `Mod.R.field` 选择器）；单字段闭合记录类型紧跟 `->` 时仍按隐式 binder 解析（需用类型别名或加括号/使用具名记录）。
- 类型层普通函数仅作为未解释索引项（检查 arity，不归约）；`[row]` 仅占位；`Type n` 级别忽略；类型层归约仅内建 `Plus` 角色。
- 构造子多参数模式在函数子句参数表中必须加括号；`case` 分支中写 `Just x` 不需要括号。
- 负整数字面量不是独立语法；模式中的负数需通过其他写法/guard。
- handler 子句模式限定为变量/`_`/`()`；`return` 子句模式限定为变量/`_`；省略 `Unit` 参数仅对单 `()` 参数操作有效。
- 无 `perform` 语法；效应操作必须直接饱和应用。
- 无隐式 Prelude；所有 `Base.*` 需显式导入；数组/Map 等由 `@builtin`/`@opaque` 提供，属于受信任标准库机制。

### 8.2 类型、效应、QTT 与类型类

- 渐进边界：无签名顶层定义不检查；`Any` 相关行为是临时策略；局部 let/lambda 不做泛化；局部多子句函数为非递归定义且无局部签名。
- 类型层仅第一阶项（含非负 `Nat` 字面量与饱和函数索引项）+ `Plus` 定义性归约；无通用类型层函数归约；无依赖 motive 的项索引等式消除/`rewrite`/`J`（类型级 `transport`/`eqSym`/`eqTrans` 已提供）；无依赖记录字段；Sigma 无独立投影/消除器；无宇宙层级检查；无 `impossible` 之外的 GADT 特殊控制（`impossible` 已支持）。
- 效应行：参数化标签（`state Int` 等）按名称+参数类型参与统一（同效应名在一行中只有一个实例）；未声明的小写名称按行变量处理（不再有旧宿主效应别名）；不支持 `{| r}` 纯尾形式；`linear effect` 无额外语义；handler 运行时帧/续延尚未纳入 RC 生命周期（B5 已知边界）。
- QTT：线性使用对 `if`/`case` 分支路径敏感，但 handler 组合仍保守统计，未覆盖高阶闭包捕获；显式 `(0 ...)` 运行期 ABI 槽仍保留；构造子字段多重量不检查，lambda 多重量已检查；lambda 参数类型标注按独立新类型变量环境解析（外层类型变量暂不关联）；终止检查只覆盖直接自递归与模块级 SCC 互递归，不覆盖高阶/间接递归。
- 类型类：仅单参数类；无多参数类/功能依赖/条件实例/默认方法/完整字典传递/开放世界多态；实例解析与单态化有实现特化细节（动态回退、C 体积增长）；`deriving` 仅 `Eq`/`Show`；实例方法不支持 `where`/guards/方法内签名。
- 记录为结构类型（无名义身份）；开记录尾变量已参与剩余字段统一。
- 模块级 `export instance` 无独立语义；实例全局注册。

### 8.3 模块、包与工具链

- 入口/`check` 的模块命名规则存在上下文差异（`Apps.*`、`__Entry`、`__CheckN`）；模块名解析要求导入名与路径一致，不能依赖隐式模块别名。
- 依赖只支持本地 `path`；无版本解析/远程包；依赖冲突只做“同层多候选报歧义”。
- `vuna.toml` 只支持 `[package]` 与三个依赖节、`[workspace] members`；未知键/节报错。
- 标准库模块受信任属性机制绑定；普通模块不能使用 `@builtin/@opaque/@role`。
- 空括号、布局、注释等具体诊断文案可能随 Phase 1/2 调整；当前错误文本以 `path:line:col: message` 与 `rFail`/`fail` 形式为主。

---

## 9. 综合示例

```vuna
import Base.Data.String
import Base.IO
import Base.Prim
import Base.Prelude
import Base.Data.Vec

-- 类型类与实例
class Describe a where
  describe : a -> String

instance Describe Bool where
  describe b = if b then "yes" else "no"

-- ADT + 命名字段 + deriving
data Point where
  Point@{ x : Int, y : Int } : Point
deriving (Eq, Show)

-- 效应声明
effect ask
  ctl ask : Int -> Int

-- 依赖索引函数
vheadI : {n : Nat} -> {a : Type} -> Vec (Succ n) a -> a
vheadI VNil = impossible
vheadI (VCons x xs) = x

runAsk : (() ->{ask} Int) -> Int
runAsk comp = handle (comp ())
  return x -> x + 1
  ctl ask n k -> k (n + 42)

main : () ->{io} ()
main () = do
  let p = Point@{ y = 2, x = 1 }
  let h = handler
            return x -> x * 2
            ctl ask n k -> k (n + 1)
  let v = vheadI (VCons 9 VNil)
  let r = runAsk (\() => ask 10)
  let w = with h (ask 7)
  println (describe True ++ "|" ++ show p ++ "|" ++ strFromInt v ++ "|" ++ strFromInt (r + w))
```

---

_本文档为 Vuna Next 0.2 Phase 1 语言参考初稿，后续随语言规范与实现固化持续更新。_

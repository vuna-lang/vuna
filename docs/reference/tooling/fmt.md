# `vuna fmt`：规范形与操作方式

本文是 `vuna fmt` 的唯一规范页：命令行语义、执行与扫描规则、以及各语法构造的规范形。
同类工具见 [lint.md](lint.md)，命令面与退出码总表见 [cli.md](cli.md)，中缀运算符语义见
[operators.md](../language/operators.md)。

## 命令

`vuna fmt [--check] [PATH]...` 把源码按规范形重排：PATH 可为文件或目录；省略 PATH 时
格式化 workspace 内各成员包的 `lib` / `app` / `test`。目录扫描遵守 `.gitignore`
（`result-*` / `.direnv` 等生成物不进入扫描），并跳过隐藏项、生成物与 `cases` 夹具。
`--check` 只报告差异（`would reformat: <path>`，exit 1）；不带 `--check` 时原地改写并
打印 `formatted <path>`。非 workspace 且省略 PATH、路径不存在都是工具错误（exit 2）。

## 执行与扫描

按批（每批 256 个文件）顺序完成每个文件的读盘、`Vuna.Fmt.formatSourceWith` 与必要的写盘，
结果按文件顺序报告。每个文件用 `Base.Effect.Fs.runFsResult` 把 fs 失败收成 `Result`；
单文件失败（读 / 解析 / 写）不阻断同批与后续批次，失败状态汇总到退出码。展开后的路径
先保序去重，重复的显式 PATH 只处理一次。

格式化是分配密集型工作，native 运行时的分配经进程级堆锁串行化：按文件开 worker 线程
只会叠加锁与调度开销，实测比单线程慢数倍，因此批次在调用线程内顺序执行。工具链的进程内
线程并行默认关，`VUNA_PAR_THREADS` 只作为实验 / 回切开关（见 gh#1227）。

## 基础排版

2 空格缩进、顶层声明之间一个空行、文件末尾一个换行、无行尾空白；
`format(parse(x))` 可重新 parse，且格式化幂等（`format(format(x)) == format(x)`）。

行宽 100（按码点计）；行内放不下时在表达式内部折行，但**类型签名与字段类型不折行**
（避免 `->` 链被打断），超长字符串字面量也保持单行。

## `if` / `else`

整段 `if` 是一个组，放得下就展平成一行；放不下时 `then` / `else` 分支各缩进一级。
任一分支以块结构（`case` / `let` / `do` / 多行 `if`）开头时，`if` 本身在 `=` 后另起一行，
`else` 与 `if` 同列，`else if` 保持同一行。
`packages/tools/fmt/tests/Corpus.vuna` 对每个 golden 断言「非字符串字面量的行 ≤ 100 列」。

## 注释

注释来自 CST 的 token trivia。单独成行的注释成为下一条目的前置注释，写在同一行末尾的注释
成为该条目的行尾注释；多行块注释只作前置注释。前置注释之间的源码空行保留（至多一级）。
表达式内部的注释前移到最内层包含它的条目（没有则前移到下一条目；文件末尾的注释保留在
文件末尾）。

## `where` 与 `infix*`

`where` 块的绑定按源码顺序输出，带签名的绑定先输出签名行；`infix*` 声明打印在 imports
之后、第一个声明之前，保持源码顺序、每条一行（`infixl 6 +` / `infixr 5 ::`）。

中缀链与反引号中缀按**源码顺序**打印，源码括号原样保留（括号层数与反引号写法来自树：
`Frontend.Cst`，AST 里没有括号 / 链步构造子；链步由「符号名作函数的 2 参应用」这一形状
认出）：fmt 不重排中缀、不按优先级补括号，因此不需要程序级 fixity 闭包，未知运算符也不会
让格式化失败。

## 块结构操作数

`case` / `let` / `do` / 多行 `if` 作中缀链的**非末尾**操作数时，fmt 补一层布局括号，
链步写在闭合括号之后：

```vuna
main =
  (
    case x of
      A => "a"
      _ => "b"
  )
    ++ "!"
```

括号是语义要求：不加括号时链余项只能跟在块的末行（`case` 的最后一条分支体、`let` 的
`in` 行）之后，重新解析就成了那一行的一部分——行内可解析，但换了一棵树。块作末尾
操作数（`a ++ case x of …`）不需要括号。这类形态由 `cases/fmt/run/08_case_operand.vuna`
（格式化前后运行输出一致）与 `packages/tools/fmt/tests/Corpus.vuna` 的 IR 断言（格式化前后 lowering 的 IR
逐字节一致）锁定。

## 模式

括号按语法补，不照抄源码。符号名构造子的前缀模式要两层——
`((<=>) x y)`：里层是名字自身的括号，外层让它成为单个模式；缺任一层，重新解析都会
把名字当成完整模式（`PS_ExpectedPattern`）。`[a, b]` / `(a, b)` / `()` 自带定界符；
其它多余的模式括号不保留（模式语法除符号名应用外没有歧义）。

## 语法糖只认 parser 保留名

`[]`、`[a, b]`、`(a, b)`、`()`、`(e : T)`、`perform`、`handle`、`name!` 都还原自
`@vuna@…` 保留名（源码不直接书写这些编码名）。裸 `Nil` / `Cons` 是**普通构造子名**，
用户 `data` 里同名的构造子原样保留——按名字猜成 `[]` / `::` 会让 `Cons` / `Nil` 换族解析
（`TC_UnknownConstructorInCase`），保存后才能发现的语义漂移。

## 模板字面量

按 [syntax.md](../language/syntax.md) 的规范形重写：`"""` 内容逐字（不 dedent，开引号后的首个
换行由 lexer 丢弃、渲染时按需补回），文本里的 `$` 紧跟 `{` 写成 `\$`，`${...}` 内的注释
丢弃（词法不进 AST）。

## 相关阅读

- lint 规则与自动修复：[lint.md](lint.md)
- 命令面、退出码与 flag 词汇：[cli.md](cli.md)
- 中缀运算符与 fixity：[operators.md](../language/operators.md)
- 模板字面量：[syntax.md](../language/syntax.md)
- 格式化前后的语义不变性由 IR 逐字节比对锁定：[ir.md](../compiler/ir.md)
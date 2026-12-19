# 语言要点

- **依赖类型 + 双向精化**：类型层与值层分两个命名空间；类型位置只查类型表，值位置依次查
  值表与构造子。统一用 `Core` 求值器做定义性相等检查。
- **效应显式化**：唯一动作类型 `Eff r a`，入口 `main : Eff r a`。未处理的效应是类型错误；
  宿主行只能由 `Base.Effect.Host` 关闭。用户代码通过 `Base.Effect.*` 标签与 handler 组合。
  `effect name(params)` 可声明 `fun` / `ctl` / `val` / `final ctl` 操作并生成结果索引操作族与 sender；带箭头
  效应行的函数体按 direct style 检查：`let` 右值与纯表达式严格子位置（函数/构造子实参、`if` / `case` /
  记录字段等）里的效应动作自动按求值顺序绑定，纯表达式自动提升到当前行；局部无签名 λ 也会按体推断
  结果类型与箭头效应行。过渡期内箭头行函数与旧式 `A -> Eff r B` 函数值按余域比较、可直接互传。
- **纯度**：`Eff [] a` 是纯计算；`runPure` 只用于关闭纯行。可变状态用 `MutOp` 行标记，
  句柄不能逃逸出 `with*` 作用域。
- **闭合集合**：符号集、错误码、规则集用 enum；需要遍历时 `deriving (Enumerate)` 并用
  穷尽匹配消费。不要用字符串表达闭合集合。
- **定义与值**：`[package]` manifest 声明包；入口恒为 `apps/Main.vuna`；ad-hoc 单文件只有
  base 上下文并自动获得 `Core`，`Base` 需显式 import。记录、class / 实例、参数化 `deriving`、
  模式匹配与效应 handler 的完整规则以编译器类型检查和 `packages/compiler/lib` 源码为准。
- **类型错误优先**：能用类型、枚举、穷尽匹配表达的不变量，不写成运行时测试或文档约定。

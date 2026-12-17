# 语言参考

vuna 只有一个检查器（依赖类型的双向精化 + NbE 定义性相等），语言、类型、效应是同一套
语义的不同切面。本目录按域组织：每页只写当前成立的规则，页面之间用相对链接分工，
不重复叙述同一件事。

| 页                               | 覆盖                                                                                                                                                            |
| -------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [syntax.md](syntax.md)           | 表面写法与降级目标：词法、表达式、模式、类型表达式、声明、导入导出、洞与宏、模板字符串；工具面（Fmt / Lint / Index / Lsp）约定与已决边界。                      |
| [language.md](language.md)       | 语言语义与模块系统：绑定块、`axiom` / `opaque` / `abstract`、η 收缩、子句块、洞与宏语义、`case` 匹配、模块解析与导出、三个命名空间。                            |
| [types.md](types.md)             | 类型规则：宇宙与 kind、索引归纳族、依赖模式匹配、相等与证据、擦除；QTT 四值 quantity、线性数据类型、一次性闭包、线性值的显式释放与非 GC 堆。                    |
| [effects.md](effects.md)         | `Eff r a` 动作、handler、行与标签、`perform` / `handle` 降级、运行时续延、效应标签、值句柄可变数据与宿主失败收口。                                              |
| [records.md](records.md)         | 记录与字段选择器、`newtype` 零成本表示、`deriving` / `deriving via field`、`HasField`、class / 实例 / 约束前缀、`do` 与 Monad / Functor 族。                    |
| [operators.md](operators.md)     | 运算符即名字：fixity 声明与可见闭包、`Eq` / `Ord` / `Num` 的唯一真源、算术特化、section / 反引号、实例落点规则。                                                |
| [primitives.md](primitives.md)   | 原语语义：`Int` / `String` / `Nat` 表示、位运算、`strShow` 与 `main` 展示、容器与线程原语、宿主层原语、核心求值归约边界。                                       |
| [stdlib-data.md](stdlib-data.md) | 标准库与服务契约：门面与自动导入、度量用 `Nat`、容器四轴与决策树、成员表示 / 复杂度 / 禁用、类型类矩阵、构建期冻结、`Float`、字面量转换与 `Convert`、`Region`。 |

## 相关阅读

- 编译器实现（流水线、精化器、IR）：[../compiler/index.md](../compiler/index.md)
- 后端与运行时：[../backends/index.md](../backends/index.md)
- 工具链与命令：[../tooling/index.md](../tooling/index.md)

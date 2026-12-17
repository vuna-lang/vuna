# 编译器参考

本目录是编译器实现的分域参考：编译链与层职责、类型论与精化器、擦除后 IR、诊断、缓存与自举。
每个主题只在一页里完整说明，其他页一句带过并链接过来。模块清单、签名与行数**不手写**——
用 `vuna-dev api` / `vuna-dev map find <Module.name>` / `vuna-dev map impact` 查。

## 页面

| 页                               | 覆盖什么                                                                                                                   |
| -------------------------------- | -------------------------------------------------------------------------------------------------------------------------- |
| [pipeline.md](pipeline.md)       | 编译链 `Frontend → Loader → Core → Elab → Lowering → Driver`：每层职责、入口符号、Core→IR→后端边界、通常连带改动           |
| [elaboration.md](elaboration.md) | Core 类型论表示、NbE / 定义性相等、元变量求解、双向精化规则、擦除判据、case 可达性、代码生成侧护栏                         |
| [ir.md](ir.md)                   | `vuna-ir` 数据模型、binder 身份与类型槽、运行时契约、SCC 分组、CPS / 尾标记 / 化简、效应机器的 IR 与运行时契约、跨进程编码 |
| [diagnostics.md](diagnostics.md) | `Diagnostic` 模型与结果通道、错误码域、渲染视图、LSP 映射、退出码、门禁                                                    |
| [cache.md](cache.md)             | 精化单元（`<pkg>/.vuna/elab`）、输入摘要与命中判定、编译器身份（`cache-tag`）、查询图边界                                  |
| [bootstrap.md](bootstrap.md)     | `bootstrap.lock` 自举锚点、自举链、fixed point、编译器闭包边界                                                             |

## 与其他域的分工

- 后端产物（native 的汇编文件集、wasm 的模块文本、运行时、ABI）在 [../backends/](../backends/index.md)。
- 语言 / 类型 / 效应的**用户可见**规则在 [../language/index.md](../language/index.md)
  （[language.md](../language/language.md) / [types.md](../language/types.md) /
  [effects.md](../language/effects.md)）；本目录只写实现怎么落地这些规则。
- 包格式、层约束、构建产物落盘在 [../tooling/packages.md](../tooling/packages.md)；
  工具链命令、退出码语义与 `vuna-dev` 在 [../tooling/index.md](../tooling/index.md)。
- 子系统地图与「改一处 → 跑什么」见 [../../architecture.md](../../architecture.md)。

## 相关阅读

- 语言 / 类型 / 效应：[../language/index.md](../language/index.md)
- 后端：[../backends/index.md](../backends/index.md)
- 工具链 / 测试 / 观测 / 性能：[../tooling/index.md](../tooling/index.md)
- 仓库总览与不变量：[../../architecture.md](../../architecture.md)

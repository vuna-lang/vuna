# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。
与版本或锚点绑定的兼容语料也在此登记（目的、后续去向、移除或改写条件）。

## v0.1.1-alpha.16

- 旧锚点测试 runner 仍通过单文件 `VUNA_CASE_RESULTS` 读取 inner case 结果；`Test.Harness` 在
  路径不以 `/` 结尾时保留整文件重写协议，新 runner 改为结果目录逐 case 文件。移除条件：锚点
  钉住包含结果目录协议的版本（`v0.1.1-alpha.16`）后，删除 `Test.Harness` 的单文件分支与
  `Runner.reportInnerResults` 之外的旧兼容路径。（允许版本：`v0.1.1-alpha.16`；验收：
  `scripts/gate.sh local`、`stage0-vuna test packages/compiler` 与自举固定点通过）。
- 旧锚点生成的 module wrapper 仍以 `Case "<name>" (Meta [tags] "fast" [...] InProc Shared <timeout> 0) Ready body`
  构造 `Test.Case`；`Test.Case` 暂保留 `Meta` / `Lane` / `Isolation` ABI 壳字段（引擎不再消费，
  只读 `metaTimeoutSecs`），wrapper 生成侧已改用 `Test.Case.mkCase`。移除条件：锚点钉住包含
  `mkCase` wrapper 的版本（`v0.1.1-alpha.16`）后，删除 `Test.Case` 的 `Meta` 旧字段 /
  `Lane` / `Isolation` 与 `defaultMeta`，把 `mkCase` 收成最小 `Case` 字段实现。（允许版本：
  `v0.1.1-alpha.16`；验收：`scripts/gate.sh local`、`stage0-vuna test packages/compiler` 与自举
  固定点通过）。

## v0.1.1-alpha.13

- `Base.Container.Borrow` / `MutArray` / `MutDynArray` / `Arena` 的 Borrow 契约定义仍保留
  `prim_effectPerformId` 同签名体壳：当前锚点（`v0.1.1-alpha.12`）尚无契约声明语法，需要有体
  定义；当前编译器按 `Common.Intrinsics` 元数据把这些定义识别为契约并排除出运行时定义。
  移除条件：锚点钉住支持无体契约声明语法的版本后删除体壳（允许版本：`v0.1.1-alpha.13`；
  验收：`scripts/gate.sh local`、`vuna test packages/compiler` 与自举固定点通过）。

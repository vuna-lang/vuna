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
  构造 `Test.Case`，并调用 `Test.Harness.runCaseModule` / 带 `VUNA_CASE_MODULE` 选择器的
  `runCaseBundle`；`Test.Case` 暂保留 `Meta` / `Lane` / `Isolation` ABI 壳字段（引擎不再消费，
  只读 `metaTimeoutSecs`），`Test.Harness` 暂保留旧锚点入口与单文件结果协议，新 runner 只生成
  整包 bundle wrapper 并在单进程内串行执行全部模块（`runCaseBundle` + 空选择器）。移除条件：
  锚点钉住包含 `mkCase` wrapper 与 bundle-only runner 的版本（`v0.1.1-alpha.16`）后，删除
  `Test.Case` 的 `Meta` 旧字段 / `Lane` / `Isolation` 与 `defaultMeta`，删除
  `Test.Harness.runCaseModule` / `bundleEntryOf` / 单文件结果分支，把 `mkCase` 收成最小
  `Case` 字段实现。（允许版本：`v0.1.1-alpha.16`；验收：`scripts/gate.sh local`、
  `stage0-vuna test packages/compiler` 与自举固定点通过）。

- `#1779` 普通 record / data 与 `Float` 的 flat 值 ABI 首版覆盖闭合静态可确定布局；多态 /
  开行 / 递归 / 闭包字段 / 擦除包装 / 预算耗尽等显式回退到单字箱化路径，跨箱化容器、泛型 /
  内联边界把 flat 聚合递归转换为规范箱化树，无 sret 的动态返回边界保留堆上 flat payload
  （Float 保持 raw binary64，不改变数组元素布局与 Float 数值语义）。移除条件：`#1776` /
  `#1807` / `#1809` 收口多态与聚合布局 / 所有权后扩展 flat 覆盖，或保留显式回退并同步更新本
  说明（允许版本：`v0.1.1-alpha.16`；验收：`stage0-vuna test packages/compiler`、
  `scripts/ci/check-alloc.sh` 与 `scripts/gate.sh local`）。
- 跨 region 提升复制首版只覆盖“当前 `st` 作用域体直接为叶无指针不可变构造子（字段运行时 kind
  是立即数标量 / 纯枚举）且存在直接外层本地作用域”的形状；`#1779` 之后闭合 flat record / sum
  构造零分配、不再产生提升复制点，仍按箱化回退路径分配的叶构造子（如递归家族的标量叶构造子）
  保持该路径。无外层本地作用域、作用域体经 let / cast 间接返回、字段含指针 / 句柄 / 借用视图、
  运行时字符串 / 数组 / 闭包以及线性 / owned / 可变句柄仍保持显式
  `GcFallback(escapes-scope)` 或按原语义拒绝，不做隐式复制。移除条件：`#1807` / `#1810` 收口前
  扩展覆盖或改为稳定编译期拒绝并删除过渡回退（允许版本：`v0.1.1-alpha.16`；验收：
  `stage0-vuna test packages/compiler`、`scripts/ci/check-alloc.sh` 与 `scripts/gate.sh local`）。
- `NativeUnitCache` / `ModuleASM` 的模块 key 已收窄到本单元可达闭包的定义摘要、实际消费类型
  声明 / 分配摘要与形参事实，不再携带整程序 `ugFamDigest` / `ugSummaryDigest`；但同进程
  whole-program native passes 仍从当前入口种子可达闭包裁剪并先对整程序优化再按模块缓存，
  同一共享模块在不同入口下保留定义集可能不同，入口根单元不写模块缓存。后续把 native pass
  输入显式化到模块依赖闭包 / Product 根时移除该近似并恢复跨入口共享模块缓存一致性（允许版本：
  `v0.1.1-alpha.16`；验收：切换 app 入口 / 入口模块与库模块检查时共享模块 `ModuleASM` 重算数
  为 0、产物字节一致，`scripts/gate.sh local` 与 `stage0-vuna test packages/compiler` 通过）。

## v0.1.1-alpha.13

- `Base.Container.Borrow` / `MutArray` / `MutDynArray` / `Arena` 的 Borrow 契约定义仍保留
  `prim_effectPerformId` 同签名体壳：当前锚点（`v0.1.1-alpha.12`）尚无契约声明语法，需要有体
  定义；当前编译器按 `Common.Intrinsics` 元数据把这些定义识别为契约并排除出运行时定义。
  移除条件：锚点钉住支持无体契约声明语法的版本后删除体壳（允许版本：`v0.1.1-alpha.13`；
  验收：`scripts/gate.sh local`、`vuna test packages/compiler` 与自举固定点通过）。

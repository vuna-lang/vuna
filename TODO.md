# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。
与版本或锚点绑定的兼容语料也在此登记（目的、后续去向、移除或改写条件）。

## v0.1.1-alpha.13

- `Base.Container.Borrow` / `MutArray` / `MutDynArray` / `Arena` 的 Borrow 契约定义仍保留
  `prim_effectPerformId` 同签名体壳：当前锚点（`v0.1.1-alpha.12`）尚无契约声明语法，需要有体
  定义；当前编译器按 `Common.Intrinsics` 元数据把这些定义识别为契约并排除出运行时定义。
  移除条件：锚点钉住支持无体契约声明语法的版本后删除体壳（允许版本：`v0.1.1-alpha.13`；
  验收：`scripts/gate.sh local`、`vuna test packages/compiler` 与自举固定点通过）。

## v0.1.1-alpha.14

- `scripts/ci/check-alloc.sh` 在锚点缺少 `build --alloc-report` 时跳过静态 `GcFallback`
  报告检查（仍执行动态零 GC 夹具检查）：当前锚点（`v0.1.1-alpha.13`）尚未包含本报告入口。
  移除条件：锚点钉住包含 `--alloc-report` 的版本后删除 capability 探测分支，静态计数必须为 0
  （允许版本：`v0.1.1-alpha.14`；验收：`scripts/gate.sh local`、`scripts/gate.sh stage2-check`）。

# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## 0.1.0-alpha.28

- **宿主结构化结果过渡包装与运行时状态槽清理**：当前 `Base/Effect/Fs/Process/Stdin` 已改走
  `Base.Effect.HostOutcome` 的 `HostResult` / `HostRead` 闭合结果，新编译器在 `Intrinsics.hostOutcomeBridges`
  把包装函数规范名降级到 `host_outcome_*` 运行时 stub（同一次调用内读取 `rt_host_status` 并构造结果）。
  为让 0.1.0-alpha.27 锚点继续编译当前源码，`HostOutcome.vuna` 仍保留包装函数体（旧 `try*` 原语 +
  强制求值探测）与旧运行时 `try*`/状态槽实现。移除条件：锚点升级到包含本变更的版本后，把
  `HostOutcome` 包装函数体改成 `axiom`（或直接改为新隐藏原语），删除 `HostOutcomeBridge` 表、
  `Base` 侧强制求值探测、旧 `try*` / `@vuna@prim_eff_hostStatus` 原语与 `rt_host_status` 槽，改为
  运行时原语直接返回结构化结果。验收：`scripts/gate.sh local`、stage2 == stage3 与 smoke / Fs、
  Process、Stdin 冒烟通过。
- 移除 `Compiler.Common.LangItem.fallbackLangNames` / `legacyLangText` 与 `Core.Eval` 展示/旧名单回退：
  Prelude 拆分并升级锚点后，`LangNames` 只从已加载公开模块的导出表解析，缺失契约项改为显式
  编译期错误；诊断显示改走公开名映射不再依赖旧 canonical 文本。验收：全仓门禁通过且源码中
  不再出现 `fallbackLangNames`。
- 把 `Compiler.Common.Intrinsics.builtinEffectOf`、`Compiler.Ir.Evidence` 与
  `Compiler.Target.Native.DirectEffect` 中写死的 Base 效应 canonical 名迁到 `LangItem` /
  `LangNames`（Base 拆分成 `Base.Internal.*` 之前完成）。验收：编译器中不再出现手写
  `Base.Effect.*` canonical 全名字面量。

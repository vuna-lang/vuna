# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## 0.1.0-alpha.28

- **宿主结构化结果过渡包装与运行时状态槽清理**：`HostOutcome` 包装函数已改为 `axiom`、Base 侧强制求值探测与
  `hostProbe*` 已删除，`@vuna@prim_eff_hostStatus` 源级原语也已移除；为让 0.1.0-alpha.29 锚点继续编译当前源码，
  包装函数仍保留规范名与 `HostOp` 占位行，新编译器仍通过 `Intrinsics.hostOutcomeBridges`
  把包装函数降级到 `host_outcome_*` 运行时 stub（同一次调用内读取 `rt_host_status` 并构造结果），
  运行时 `try*` 原语仍写状态槽。移除条件：锚点升级到包含直接结构化宿主原语签名的版本后，把 Fs/Process/Stdin
  改为直接调用新隐藏原语，删除 `HostOutcome` 包装函数、`HostOutcomeBridge` 表、旧 `try*` 原语与
  `rt_host_status` 槽，由运行时原语直接返回结构化结果。验收：`scripts/gate.sh local`、
  stage2 == stage3 与 smoke / Fs、Process、Stdin 冒烟通过。
- 移除 `Compiler.Common.LangItem.fallbackLangNames` / `legacyLangText` 与 `Core.Eval` 展示/旧名单回退：
  Prelude 拆分并升级锚点后，`LangNames` 只从已加载公开模块的导出表解析，缺失契约项改为显式
  编译期错误；诊断显示改走公开名映射不再依赖旧 canonical 文本。验收：全仓门禁通过且源码中
  不再出现 `fallbackLangNames`。
- 把 `Compiler.Common.Intrinsics.builtinEffectOf`、`Compiler.Ir.Evidence` 与
  `Compiler.Target.Native.DirectEffect` 中写死的 Base 效应 canonical 名迁到 `LangItem` /
  `LangNames`（Base 拆分成 `Base.Internal.*` 之前完成）。验收：编译器中不再出现手写
  `Base.Effect.*` canonical 全名字面量。
- **宿主能力效应与旧 Base handler 清理**：Console / Clock / Env / Tty / Stdin 已改为空能力标记 + 直接能力包装，
  旧 `effect` 操作族与私有 handler 已删除（保留锚点入口需要的 `runXHost` 擦行包装）；`Base.Effect.Host` 的
  `runHost` / `hostSync` 已删除。为让 0.1.0-alpha.29 锚点继续编译当前源码（尤其测试包与生成用例入口），
  `Prelude.HostOp` 及其 `LangItem` / `rowRestrict` 特判、测试 case 体的 `HostOp` 行、Fs / Process 旧 `effect`
  操作族 / 私有 handler 与 `handleEffectRaw` 仍暂时保留。移除条件：先发布包含入口/能力错误行新布局与测试
  行迁移的版本后，删除 `Prelude.HostOp` 及其特判、测试 `HostOp` 行、Fs / Process 旧操作族 / 私有 handler /
  最终 `runXHost` 占位与 `handleEffectRaw`，并把 Fs / Process 公开函数改为直接能力包装。
  验收：`scripts/gate.sh local`、stage2 == stage3 以及 smoke / Fs、Process、Stdin、Console 冒烟通过。

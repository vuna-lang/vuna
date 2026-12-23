# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## 0.1.0-alpha.28

- **宿主结构化结果过渡包装与运行时状态槽清理**：`HostOutcome` 包装函数已改为 `axiom`、Base 侧强制求值探测与
  `hostProbe*` 已删除，`@vuna@prim_eff_hostStatus` 源级原语也已移除；包装函数暂保留规范名与纯动作占位行，
  新编译器仍通过 `Intrinsics.hostOutcomeBridges` 把包装函数降级到 `host_outcome_*` 运行时 stub（同一次调用内
  读取 `rt_host_status` 并构造结果），运行时 `try*` 原语仍写状态槽；过渡桥已不再经契约项解析，0.1.0-alpha.31
  锚点不再要求这些包装导出。移除条件：0.1.0-alpha.31 锚点升级后，把 Fs/Process/Stdin 改为直接调用新隐藏原语，
  删除 `HostOutcome` 包装函数、`HostOutcomeBridge` 表、旧 `try*` 原语与 `rt_host_status` 槽，由运行时原语
  直接返回结构化结果。验收：`scripts/gate.sh local`、stage2 == stage3 与 smoke / Fs、Process、Stdin 冒烟通过。
- **宿主能力效应与旧 Base handler 清理**：Console / Clock / Env / Tty / Stdin / Fs / Process 都已改为空能力标记 +
  直接能力包装，旧 `effect` 操作族与私有 handler 已删除；Fs/Process 公开函数直接执行结构化宿主原语并经
  `FsErrorOp` / `ProcessErrorOp` 抛出，entry 只保留 `runXHost` 擦行与 `runXErrorHost` 收口包装。测试 case 体、
  生成 wrapper 与 Test 库已迁到具体宿主能力行；编译器移除了 `HostOp` 的 `LangItem` / `rowRestrict` 特判、
  `handleEffectRaw` 的契约项与 direct-effect 旧 answer-row 路径，`handleEffectRaw` 过渡 stub 仅保留导出。
  为让 0.1.0-alpha.30 锚点按契约名解析当前源码，`Prelude.HostOp` 与 `Base.Effect.Kernel.handleEffectRaw`
  暂留导出占位（当前源码已无调用方）。移除条件：0.1.0-alpha.31 锚点升级后删除这两个占位导出。
  验收：`scripts/gate.sh local`、stage2 == stage3 以及 smoke / Fs、Process、Stdin、Console 冒烟通过。

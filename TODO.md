# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## 0.1.0-alpha.32

- **宿主结果包装与桥接表清理**：新编译器已把宿主文件 / 进程 / 标准输入原语改为直接返回
  `HostResult` / `HostRead` 的结构化结果并删除 `rt_host_status` 状态槽与旧 `try*` 原语，但
  `Base.Effect.HostOutcome` 的包装 `axiom` 与 `Intrinsics.hostOutcomeBridges` 暂留，以便
  0.1.0-alpha.31 锚点检查当前 Base 源码（锚点编译器只认旧隐藏原语名与旧签名）。移除条件：
  0.1.0-alpha.32 锚点升级后删除 `HostOutcome` 包装函数与桥接表，让 Base 能力模块直接调用
  `@vuna@host@*` 结构化原语。验收：`scripts/gate.sh local`、stage2 == stage3 与
  smoke / Fs、Process、Stdin 冒烟通过。

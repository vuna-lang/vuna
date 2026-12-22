# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## 0.1.0-alpha.21

（暂无）

## 0.1.0-alpha.22

（暂无）

## 0.1.0-alpha.23

（暂无）

## 0.1.0-alpha.24

- **`prim_effectHandleId` 的旧锚点 thunk 协议**（#1528）：0.1.0-alpha.23 锚点仍把
  `prim_effectHandleId` 的 `comp` 参数定义为 `u -> a` 并要求额外的 `u` 实参；当前
  `Base.Effect.Kernel` 以 `\_ => P.runMain comp` 与 `MkUnit` 包装，使同一份源码同时通过旧锚点
  与新编译器。移除条件：锚点升级到包含 #1528 的版本后，把该内建签名改成直接接收零参动作
  `() ->{r} a` 并去掉 `u` 实参与包装。验收：`scripts/gate.sh local`、stage2 == stage3 与
  smoke / `eff_*` 通过。
- **`record` 关键字与旧 `newtype ... where` 兼容**（#1527）：统一族声明已把名义记录收敛到
  `DFamily.FamilyRecord`，`newtype` 只表示透明单字段包装；但 0.1.0-alpha.23 锚点不认识
  `record` 关键字，因此 parser 暂时继续接受 `newtype Name ... where` 并映射到记录形态。
  移除条件：锚点升级到包含 #1527 的版本后，把仓库源码中的 `newtype ... where` 迁成
  `record ... where`，删除 parser 的旧分支与对应 `-- BOOTSTRAP-TODO`。验收：
  `scripts/gate.sh local`、stage2 == stage3 与 record / tuple smoke 通过。
- **`TestActionOp` 空行标记**（#1526 / #1529）：阶段 3 会用行级标记替换空操作族；
  `Test.Env` 暂时保留 `TestActionOp` 与 `runAction` 供现有测试动作行签名使用，不在阶段 0
  强行删除。移除条件：阶段 3（#1529）完成空标记效应替换后删除该族并迁移调用点。验收：
  `scripts/gate.sh local` 与测试 runner 用例通过。

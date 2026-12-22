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

- **`Base.Data.Sort` 兼容门面**：排序实现已并入 `Base.Data.List`，但 0.1.0-alpha.23 锚点自带的
  `Base.Data.List` 没有 `sortBy` / `mergeSort`，编译器源码暂时仍 `import Base.Data.Sort`。
  移除条件：锚点升级到包含本次合并的版本后，把调用点改成 `Base.Data.List`，删除
  `packages/base/lib/Base/Data/Sort.vuna` 与门面/manifest 中的 `Sort` 别名。验收：
  `scripts/gate.sh local`、stage2 == stage3。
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
- **旧 handler / perform API 兼容层**（#1529）：0.1.0-alpha.23 锚点的 `effect` 展开仍
  生成 `sendEffect`，且 `Test.Env` / `Test.Engine` 仍调用 `sendEffectId` / `handleEffectAtId`；
  `Base.Effect.Kernel` 暂时保留这三个旧入口包装（底层走同一 `prim_effect*` 原语），
  `Test.Env` 保留 `TestActionOp = HostOp` 过渡别名。移除条件：锚点升级到包含 #1529 的版本后，
  把 Test 源码迁到 `performEffect` / `handleEffectRaw`、vuna 调用点迁到 `HostOp`，
  删除旧入口与 `TestActionOp` 别名。验收：`scripts/gate.sh local`、stage2 == stage3 与
  effect smoke / 测试 runner 用例通过。

## 0.1.0-alpha.25

- **编译器自身观测的锚点兼容关闭**：0.1.0-alpha.24 锚点的 `firstPartyPackages` 仍只登记旧编译器
  包名，包名迁为 `compiler` 后 stage0 不能编译直接引用 `@vuna@obs@*` 的
  `Compiler.Common.CompilerObs`；本版把 `CompilerObs` 暂退化为 no-op。移除条件：锚点升级到
  包含 `compiler` 第一方包名的版本后，恢复直调 `@vuna@obs@*`（含逐定义 span 的 `spanLab`
  label）并删除兼容块与对应 `-- BOOTSTRAP-TODO`。验收：`scripts/gate.sh local`、
  stage2 == stage3、`VUNA_OBS` trace 非空。

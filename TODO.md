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

（暂无）

## 0.1.0-alpha.25

- **`Base.Effect.Cursor` 兼容门面**：游标实现已并入 `Base.Effect.Fs`，但 0.1.0-alpha.24
  锚点自带的 `Base.Effect.Fs` 没有游标入口，benchmark 暂时仍 `import Base.Effect.Cursor`。
  移除条件：锚点升级到包含本次合并的版本后，把调用点改成 `Base.Effect.Fs`，删除
  `packages/base/lib/Base/Effect/Cursor.vuna` 与门面/manifest 中的 `Cursor` 别名。
  验收：`scripts/gate.sh local`、stage2 == stage3。
- **`Base.Data.Fin` 兼容门面**：`Fin` 辅助与转换实例已并入 `Base.Data.Nat`，但
  0.1.0-alpha.24 锚点自带的 `Base.Data.Nat` 没有这些入口，编译器与 benchmark 暂时仍
  `import Base.Data.Fin`。移除条件：锚点升级到包含本次合并的版本后，把调用点改成
  `Base.Data.Nat`，删除 `packages/base/lib/Base/Data/Fin.vuna` 与门面/manifest 中的
  `Fin` 别名。验收：`scripts/gate.sh local`、stage2 == stage3。
- **编译器自身观测的锚点兼容关闭**：0.1.0-alpha.24 锚点的 `firstPartyPackages` 仍只登记旧编译器
  包名，包名迁为 `compiler` 后 stage0 不能编译直接引用 `@vuna@obs@*` 的
  `Compiler.Common.CompilerObs`；本版把 `CompilerObs` 暂退化为 no-op。移除条件：锚点升级到
  包含 `compiler` 第一方包名的版本后，恢复直调 `@vuna@obs@*`（含逐定义 span 的 `spanLab`
  label）并删除兼容块与对应 `-- BOOTSTRAP-TODO`。验收：`scripts/gate.sh local`、
  stage2 == stage3、`VUNA_OBS` trace 非空。

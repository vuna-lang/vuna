# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## 0.1.0-alpha.21

（暂无）

## 0.1.0-alpha.22

（暂无）

## 0.1.0-alpha.23

- **效应核心表示与 effect 名行的锚点过渡**（#1514）：为让 0.1.0-alpha.22 锚点继续编译当前
  源码，保留三条过渡路径：① `Loader.Load` 向 `Prelude` 注入内建动作壳
  `Action` / `ActionUnit` / `MkAction`（不对外导出；对外只导出 `effUnit` / `runMain`），
  `Base.Effect.Kernel` 通过编译器构造子 intrinsic 构造/解构动作并保留旧 Eff 组合子门面；②
  Base 源码继续写展开族名（`ConsoleOp` 等）而不是 effect 名（`{console}`）；③ 非空零参箭头
  `() ->{r} a` 在 Elab 内部仍用 `Action r a` 表示，并由 `tryRowSubsume` / `tryPiRowSubsume`
  做闭行提升。移除条件：锚点升级到包含 #1514 的版本后，Base/Test/compiler 调用点改用统一
  箭头行与 effect 名，删除内建动作注入与旧组合子门面，并把零参箭头的内部表示并入 TPi。
  验收：`scripts/gate.sh local`、stage2 == stage3 与 smoke / `eff_*` 通过。

## 0.1.0-alpha.24

- **`record` 关键字与旧 `newtype ... where` 兼容**（#1527）：统一族声明已把名义记录收敛到
  `DFamily.FamilyRecord`，`newtype` 只表示透明单字段包装；但 0.1.0-alpha.23 锚点不认识
  `record` 关键字，因此 parser 暂时继续接受 `newtype Name ... where` 并映射到记录形态。
  移除条件：锚点升级到包含 #1527 的版本后，把仓库源码中的 `newtype ... where` 迁成
  `record ... where`，删除 parser 的旧分支与对应 `-- BOOTSTRAP-TODO`。验收：
  `scripts/gate.sh local`、stage2 == stage3 与 record / tuple smoke 通过。

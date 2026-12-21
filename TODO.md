# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## 0.1.0-alpha.21

（暂无）

## 0.1.0-alpha.22

- **效应动作源码内核表示**（#1497）：IR / Lowering / Evidence / DirectEffect 已不再以
  `Action` / `MkAction` 数据包装作为动作协议；`Prelude` 暂时保留 `Action` / `ActionUnit` /
  `MkAction` 及 `effPrim` / `runThunk` / `runEff` / `joinEff` / `dropEffHead` / `weakenRow` /
  `raise` / `weaken` 供旧锚点（0.1.0-alpha.21）编译。移除条件：锚点升级后把 Elab 的动作类型与
  构造完全内建（或在 Base 内部迁移），删除 `Prelude` 中的旧声明与组合子并同步 Base 调用点。
  验收：`scripts/gate.sh local`、stage2 == stage3 与 smoke / `eff_*` 通过。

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
- **本地门禁临时改用当前源码编译器**：0.1.0-alpha.21 锚点早于 #1449 的箭头动作表面：
  解析器只接受点号名行条目 / 行尾，不认识当前 Base/Test 里的 `->{ | ...}` 复杂行尾；而且
  `() ->{r} a` 在该锚点里仍按普通函数 `Unit -> a` 检查，不是动作值。只把 Base/Test 改成旧
  语法不足以让 stage0 通过（除非重新引入已删除的 `Eff` 表面），因此 `scripts/gate.sh local`
  暂时用 stage0 构建 `.#src-vuna` 后再检查全仓；PR 门禁仍是 stage0 编出 stage1 再检查。
  允许版本：0.1.0-alpha.22。移除条件：锚点升级到 0.1.0-alpha.22 或之后版本，审查后把
  Base/Test 的 `->{ | ...}` 行尾改为锚点可解析的写法（如可行），恢复 `scripts/gate.sh local`
  直接使用 `.#release-vuna` 并删除 `gate.sh` 里的过渡注释。验收：`scripts/gate.sh local`
  的版本输出为锚点版本且全仓通过。

# 版本待办

条目按允许版本分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的条目必须已完成。
源码里的迁移项写成 `-- BOOTSTRAP-TODO(<version>): …`。

## 0.1.0-alpha.21

- [ ] 完成 #1449 阶段二：迁移 base / test / tools / compiler 剩余 `Eff` 表面到箭头行与 `() ->{r} a` 动作值边界，删除 `Prelude.Eff` / `MkEff` / 旧动作组合子及编译器内过渡兼容路径（见源码 `-- BOOTSTRAP-TODO(0.1.0-alpha.21)`：旧式 `Eff` Pi 余域与行为比较、零参箭头行 `Eff` 余域、内核 `Eff` 动作 thunk 协议、IR 动作标记过渡名、宿主原语 `IEff` 签名与缓存版本）。验收：全仓 `Eff` / `MkEff` / `irEff*` / `LiEff*` 清零，`Evidence` 使用最终 IR 动作边界，文档同步，fixed point 与 smoke 通过。

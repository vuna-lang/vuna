# 版本待办

条目按**允许版本**分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版（alpha / beta / rc）发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的
条目必须已完成并从本文件删除（允许版本等于 R 的条目要等 R 发布后才放开）。被跳过的
中间版本不改变这条比较。

源码里「等某个版本发布之后才能做」的改动写成 `-- BOOTSTRAP-TODO(<version>): …`，与这里
的条目一起被门禁检查；允许版本的语义相同（只有正式版按 `<` 拦截）。

跨多个版本的 issue 打 `need-release` 标签，并在这里用 `(#N)` 带上 issue 号。

## 0.1.0-alpha.4

- [ ] (#1185) 锚点前进后统一编译器 / native 运行时的变量命名（单位后缀、默认开开关改 `*_OFF`、`VUNAC_TAG` → `VUNA_COMPILER_SRC_TAG`、IFACE 三开关合并成 `VUNA_IFACE_MODE`）；旧名 `rg` 清零
- [ ] (#1152) 删除效应行旧写法：`Member`（第一项）、`HasEff` 糖、`memberLookup`、`tryEffLift`、`ctxMemberWeaken`、`Member` 版 `perform` / `handle` 入口；`rowRem` / `rowAppend` 迁移到 `rowRestrict` / `rowExtend`；`rg '\bMember\b' packages` 清零。删除后源码改用结构化行签名（`Eff (EffLabel FsOp :: r)`），需要 alpha.4 锚点里的 fresh 共享尾行合一

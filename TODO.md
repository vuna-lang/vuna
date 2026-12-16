# 版本待办

条目按**允许版本**分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版（alpha / beta / rc）发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的
条目必须已完成并从本文件删除（允许版本等于 R 的条目要等 R 发布后才放开）。被跳过的
中间版本不改变这条比较。

源码里「等某个版本发布之后才能做」的改动写成 `-- BOOTSTRAP-TODO(<version>): …`，与这里
的条目一起被门禁检查；允许版本的语义相同（只有正式版按 `<` 拦截）。

跨多个版本的 issue 打 `need-release` 标签，并在这里用 `(#N)` 带上 issue 号。

## 0.1.0-alpha.6

- [ ] (#1185) 统一编译器 / native 运行时的变量命名（单位后缀、默认开开关改 `*_OFF`、`VUNAC_TAG` → `VUNA_COMPILER_SRC_TAG`、IFACE 开关合并成 `VUNA_IFACE_MODE`）；需要先把名字收进 `Vunac.Base.EnvVar` 闭合枚举，旧名 `rg` 清零

## 0.1.0-alpha.8

- [ ] (#1240) 删除 `checks/specs/vuna-perf-programs.toml` 里 `treeset` 的过渡 acceptance（`VUNA_ACCEPT`）；先修发布 job 里 C 参考稳定慢 6× 的问题（验收：两次发布读数的 treeset C 参考在 7 ms 量级）。验收：`rg -n 'VUNA_ACCEPT' checks/specs/vuna-perf-programs.toml` 为 0。

## 0.1.0-alpha.9

- [ ] (#984) 删除入口目录迁移窗口：`app/`（无前缀）兼容根的读取路径。验收：`Pkg.packageAppRoots` 只保留 `apps/`、`Content.packageFilesEff` 不再收集 `app/`、`CompilerCli.moduleOfRel` / `Toolkit.Changed.Model` / `isUnderAppDir` / `implicitAppModule` 的 `app/` 分支全部删除；`rg -n '"app/"|/app/|app/Main\.vuna' packages docs checks bench --glob '!**/tests/cases/**'` 只剩迁移说明，且 `BOOTSTRAP-TODO(0.1.0-alpha.8)` 清零

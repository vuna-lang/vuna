# 版本待办

条目按**允许版本**分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版（alpha / beta / rc）发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的
条目必须已完成并从本文件删除（允许版本等于 R 的条目要等 R 发布后才放开）。被跳过的
中间版本不改变这条比较。

源码里「等某个版本发布之后才能做」的改动写成 `-- BOOTSTRAP-TODO(<version>): …`，与这里
的条目一起被门禁检查；允许版本的语义相同（只有正式版按 `<` 拦截）。

跨多个版本的 issue 打 `need-release` 标签，并在这里用 `(#N)` 带上 issue 号。

## 0.1.0-alpha.6

- [ ] (#1233) 删除读数迁移的过渡回退：`bench/lib/readings.sh` 的第三级（`bench/baselines/` 与 `checks/data/vuna-cost-baseline.jsonl`）、`scripts/release/readings.sh` 的 `perf-*` 旧资产名匹配；随后删除 `bench/baselines/*.json` 与 `checks/data/vuna-cost-baseline.jsonl`。验收：`rg -n 'bench/baselines' --glob '!docs/**'` 与 `rg -n 'vuna-cost-baseline' checks/ bench/` 为 0，且 `bench/*.sh --check` 在没有发布读数时只打印 `PERF-CHECK-NO-BASELINE`
- [ ] (#1185) 统一编译器 / native 运行时的变量命名（单位后缀、默认开开关改 `*_OFF`、`VUNAC_TAG` → `VUNA_COMPILER_SRC_TAG`、IFACE 开关合并成 `VUNA_IFACE_MODE`）；需要先把名字收进 `Vunac.Base.EnvVar` 闭合枚举，旧名 `rg` 清零
- [ ] (#1240) 删除 `checks/specs/vuna-perf-programs.toml` 里 `treeset` 的过渡 acceptance（`VUNA_ACCEPT`）；0.1.0-alpha.6 的发布读数替换基线后，treeset 的 C 参考应与当前 run 一致。验收：`rg -n 'VUNA_ACCEPT' checks/specs/vuna-perf-programs.toml` 为 0，且 `vuna-perf-programs` 在 reference 读数稳定的前提下不误报。


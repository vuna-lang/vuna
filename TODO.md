# 版本待办

条目按**目标版本**分组。目标版本 = 这条待办必须在这次发布完成（比较用 `≤`，中文
「以下」含边界）；发布门禁 `vuna-release check` 要求目标版本 `≤` 本次发布版本的条目
全部完成并从本文件删除。跳过中间版本发布时，被跳过版本的目标同样生效。

源码里「等下一次发布才能做」的改动写成 `-- BOOTSTRAP-TODO(<version>): …`，与这里的
条目一起被门禁检查；目标版本的语义相同。

跨多个版本的 issue 打 `need-release` 标签，并在这里用 `(#N)` 带上 issue 号。

## 0.1.0-alpha.6

- [ ] (#1233) 删除读数迁移的过渡回退：`bench/lib/readings.sh` 的第三级（`bench/baselines/` 与 `checks/data/vuna-cost-baseline.jsonl`）、`scripts/release/readings.sh` 的 `perf-*` 旧资产名匹配；随后删除 `bench/baselines/*.json` 与 `checks/data/vuna-cost-baseline.jsonl`。验收：`rg -n 'bench/baselines' --glob '!docs/**'` 与 `rg -n 'vuna-cost-baseline' checks/ bench/` 为 0，且 `bench/*.sh --check` 在没有发布读数时只打印 `PERF-CHECK-NO-BASELINE`
- [ ] (#1185) 统一编译器 / native 运行时的变量命名（单位后缀、默认开开关改 `*_OFF`、`VUNAC_TAG` → `VUNA_COMPILER_SRC_TAG`、IFACE 开关合并成 `VUNA_IFACE_MODE`）；需要先把名字收进 `Vunac.Base.EnvVar` 闭合枚举，旧名 `rg` 清零

## 0.1.0-alpha.7

- [ ] (#1240) 删除 `checks/specs/vuna-perf-programs.toml` 里 `treeset` 的过渡 acceptance（`VUNA_ACCEPT`）；alpha.6 的发布读数替换基线后，treeset 的 C 参考应与当前 run 一致。验收：`rg -n 'VUNA_ACCEPT' checks/specs/vuna-perf-programs.toml` 为 0，且 `vuna-perf-programs` 在 reference 读数稳定的前提下不误报。


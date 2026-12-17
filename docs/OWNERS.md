# 文档所有权

每个域只有一个负责人，负责该域参考页的现状准确性。改动下表「代码路径」时必须复核对应
「参考页」；复核时先看这一列，而不是靠记忆判断哪些页会过期。

负责人的机器可读版本在 [`.github/CODEOWNERS`](../.github/CODEOWNERS)。新增域或换负责人时
两处一起改。

| 域          | 代码路径                                                                                                                                          | 参考页                                                                                 | 负责人         |
| ----------- | ------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------- | -------------- |
| 语言与类型  | `packages/shared/prelude/`、`packages/shared/base/`                                                                                                  | [`reference/language/`](reference/language/index.md)                                   | @running-grass |
| 编译器与 IR | `packages/compiler/`、`packages/shared/compiler-base/`、`packages/shared/ir/`、`packages/shared/vunac-frontend/`、`packages/shared/vunac-loader/` | [`reference/compiler/`](reference/compiler/index.md)                                   | @running-grass |
| 后端        | `packages/tools/target-wasm/`、`packages/compiler/vunac-native/`                                                                                  | [`reference/backends/`](reference/backends/index.md)                                   | @running-grass |
| 工具链      | `packages/tools/`、`packages/shared/plugin-kit/`                                                                                                  | [`reference/tooling/`](reference/tooling/index.md)                                     | @running-grass |
| 流程与门禁  | `checks/`、`nix/`、`scripts/`、`.github/`、`.agents/`                                                                                             | [`reference/process/`](reference/process/index.md)、[CONTRIBUTING](../CONTRIBUTING.md) | @running-grass |
| 仓库地图    | 全部包的入口闭包                                                                                                                                  | [`architecture.md`](architecture.md)                                                   | @running-grass |

## 复核触发

- 改包的 `[export]` / `[layers]` / 入口形态：更新 `architecture.md` 与对应域参考页。
- 改命令表、flag、退出码：只改 `reference/tooling/cli.md`；其他页只留链接。
- 改编译器闭包、自举锚点流程：更新 `reference/compiler/bootstrap.md` 与 `CONTRIBUTING.md`。
- 改诊断码或门禁登记：更新 `reference/compiler/diagnostics.md` 与 [`reference/process/`](reference/process/index.md)。
- 改 flake 导出、安装布局或三方构建入口：更新 [`reference/tooling/nix.md`](reference/tooling/nix.md)
  （构建图本身在 `nix/`）。
- 新增/删除参考页：同时改域 `index.md`、[`reference/README.md`](reference/README.md)、
  [`README.md`](../README.md) 与 [`AGENTS.md`](../AGENTS.md) 的导航入口。

## 禁止事项

- 不在两处写同一份完整说明；第二处只留一句 + 链接。
- 不把设计过程、迁移阶段、未来计划写进 `reference/`；已决取舍进 [`decisions.md`](decisions.md)，
  未完成项开 issue。
- 不手写模块清单、命令清单、测试清单、基准数字；用 `vuna-dev map` / `vuna help` /
  `vuna test --list` 与发布资产（`readings-<version>-…`）作为真源。

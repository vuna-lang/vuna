# vuna

vuna 是以 **依赖类型 + 显式效应** 为核心函数的编程语言，本仓库包含编译器、标准库与测试引擎。

**项目尚未发布正式版**：当前为 alpha 预览，没有外部用户与历史包袱，所有接口、命令和实现都可以被推翻。
编译器和工具链用 vuna 自己编写；`bootstrap.lock` 固定上一版自举产物（stage0）。

核心取向：**让错误的代码写不出来**。能用类型、闭合 enum 和穷尽匹配表达的不变量，不靠测试兜底。

## 上手

```console
nix develop                              # 开发 shell：stage0-vuna + native cc + 格式化
nix develop -c stage0-vuna test <包目录> # 本地快速验证：stage0 跑包内测试
nix run .# -- --version                  # 默认 package 是 bootstrap.lock 钉住的 stage0 vuna
scripts/gate.sh local                    # 本地门禁：stage0 检查整个仓库
```

## 门禁

| 场景 | 命令                                     | 要求                                                                             |
| ---- | ---------------------------------------- | -------------------------------------------------------------------------------- |
| 本地 | `scripts/gate.sh local`                  | stage0（`bootstrap.lock` 锚点）`elab .` 通过                                     |
| PR   | `scripts/gate.sh pr`（CI 自动）          | stage0 测试与 stage0 / stage2 `elab .` 通过；stage2 经 stage0→stage1→stage2 构建 |
| 发版 | `scripts/release/bootstrap.sh bootstrap` | stage2 == stage3，且 stage2 `elab .` 通过                                        |

本地开发循环用 stage0 做快速验证（`nix develop -c stage0-vuna test <包目录>`），不用 stage1 验证；
收尾以本地门禁为准。能由类型保证的不写测试；类型保证不了的用所属包 `vuna test` 单元测试；
端到端暂时由自举链覆盖，不维护常驻冒烟目录。正负语料仅作短期过渡，需注明去向与删除条件
（见 `docs/tooling.md`）。
PR 只走轻量检查，绿灯后进入合并队列，由队列保持线性历史。

## 目录

```text
packages/prelude/    Prelude 隐式内建模块
packages/base/       标准库
packages/compiler/   编译器库
packages/test/       测试夹具库
packages/vuna/       单一 vuna 入口应用
bench/               手动性能基准
vscode/              编辑器扩展
docs/                精简后的架构、语言、编译器、工具与流程说明
scripts/             门禁、发布与开发脚本
nix/                 flake 构建图
```

`vuna` 是单一可执行入口，编译器命令与 `vuna test` 都在其中；`Prelude`、`Base`、`Test`
三个默认包随编译器安装分发到 vuna home，默认位置由 home 的 `default-packages.toml` 给出，
根 manifest 可用 `[override.dependencies]` 整套替换三者；二进制不内嵌精化产物。
详细地图见 `docs/architecture.md`。

## 许可

MIT，见 [LICENSE](LICENSE)。

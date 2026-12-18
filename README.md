# vuna

vuna 是以 **依赖类型 + 显式效应** 为核心函数的编程语言，本仓库包含编译器、标准库与工具链。

**项目尚未发布正式版**：当前为 alpha 预览，没有外部用户与历史包袱，所有接口、命令和实现都可以被推翻。
编译器和工具链用 vuna 自己编写；`bootstrap.lock` 固定上一版自举产物（stage0）。

核心取向：**让错误的代码写不出来**。能用类型、闭合 enum 和穷尽匹配表达的不变量，不靠测试兜底。

## 上手

```console
nix develop .#check                 # 开发 shell：锚点编译器与插件
nix run .#vuna -- help              # 产品 CLI
nix run .#vuna -- check hello.vuna  # 单文件类型检查
scripts/gate.sh local               # 本地门禁：stage0 检查整个仓库
```

## 门禁

| 场景 | 命令                                     | 要求                                                      |
| ---- | ---------------------------------------- | --------------------------------------------------------- |
| 本地 | `scripts/gate.sh local`                  | stage0（`bootstrap.lock` 锚点）`check --lib --app .` 通过 |
| PR   | `scripts/gate.sh pr`（CI 自动）          | 用 stage0 编出 stage1，stage1 `check --lib --app .` 通过  |
| 发版 | `scripts/release/bootstrap.sh bootstrap` | stage2 == stage3，且 stage2 `check --lib --app .` 通过    |

日常开发在改完并用 `smoke/` 或目标命令手动验证后，以本地门禁为准；类型系统无法覆盖的
运行时/codegen 行为用 `smoke/` 极少量冒烟（`scripts/smoke.sh`）或 `vuna test` 回归。
PR 只走轻量检查，绿灯后进入合并队列，由队列保持线性历史。

## 目录

```text
packages/shared/     base / prelude / ir / frontend / loader / compiler-base / plugin-kit
packages/compiler/   vunac / driver / core / elab / lowering / native
packages/tools/      cli / toolchain / toolkit-core / toolkit-semantic / test / json / obs / vunac-tool-api
bench/               手动性能基准
vscode/              编辑器扩展
docs/                精简后的架构、语言、编译器、工具与流程说明
smoke/               极少量 runtime/codegen 冒烟程序
scripts/             门禁、发布与开发脚本
nix/                 flake 构建图
```

`packages/shared` 与 `packages/compiler` 属于编译器闭包，`packages/tools` 永不进入编译器闭包。
详细地图见 `docs/architecture.md`，语言与编译链见 `docs/`。

## 许可

MIT，见 [LICENSE](LICENSE)。

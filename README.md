# vuna

vuna 是以 **依赖类型 + 显式效应** 为核心的函数式编程语言，本仓库包含编译器、标准库与测试引擎。

**项目尚未发布正式版**：当前为 alpha 预览，没有外部用户与历史包袱，所有接口、命令和实现都可以被推翻。
编译器和工具链用 vuna 自己编写；`bootstrap.lock` 固定上一版自举产物（stage0）。

核心取向：**让错误的代码写不出来**。能用类型、闭合 enum 和穷尽匹配表达的不变量，不靠测试兜底。

## 上手

```console
nix develop                              # 开发 shell：stage0-vuna + native cc + 格式化
nix develop -c stage0-vuna test <包目录> # 本地快速验证：stage0 跑包内测试
nix run .# -- --version                  # 默认 package 是 bootstrap.lock 钉住的 stage0 vuna
scripts/gate.sh local                    # 本地门禁：stage0 检查整个仓库
scripts/gate.sh pr                       # 完整 PR 门禁：构建并验证 stage1（检查 / 测试 / 性能）
```

门禁、验证纪律与质量策略见 [docs/process.md](docs/process.md)。

## 文档

- [AGENTS.md](AGENTS.md)：agent 唯一必读入口与硬不变量
- [docs/language.md](docs/language.md)：语言语义与用户面
- [docs/ownership.md](docs/ownership.md)：所有权、借用与内联可变存储
- [docs/architecture.md](docs/architecture.md)：架构总览
- [docs/compiler.md](docs/compiler.md)：编译器实现、运行时与自举
- [docs/tooling.md](docs/tooling.md)：CLI、包、调试、观测与测试
- [docs/process.md](docs/process.md)：开发、门禁、发版与质量策略
- [CONTRIBUTING.md](CONTRIBUTING.md)、[TODO.md](TODO.md)、[CHANGELOG.md](CHANGELOG.md)

## 目录

```text
packages/prelude/    Prelude 隐式内建模块
packages/base/       标准库
packages/compiler/   编译器库
packages/fmt/        源码格式化器库
packages/test/       测试夹具库
packages/vuna/       单一 vuna 入口应用
bench/               手动性能基准
budgets.toml         项目资源预算（内存上限，devShell / 门禁 / 自举链共用）
vscode/              编辑器扩展
docs/                语言、架构、编译器、工具与流程文档
scripts/             门禁、发布与开发脚本
nix/                 flake 构建图
```

`vuna` 是单一可执行入口，编译器命令与 `vuna test` / `vuna fmt` 都在其中；`Prelude`、`Base`、
`Test` 三个默认包随编译器安装分发到 vuna home（细则见
[docs/architecture.md](docs/architecture.md)）。

## 许可

MIT，见 [LICENSE](LICENSE)。

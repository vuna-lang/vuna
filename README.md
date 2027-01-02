# vuna

vuna 是以 **依赖类型 + 显式效应** 为核心的函数式编程语言。0.2 主线源码位于本仓库：
编译器、标准基础库、运行时与测试引擎均以 vuna 自身编写，最终自举，使用 LLVM IR 后端与
最小 C 运行时（引用计数作用域回收，无 tracing GC）。

**项目尚未发布正式版**：当前为 alpha 预览，接口、命令和实现均可推翻。
`bootstrap.lock` 固定上一版自举产物（`v0.2.0-alpha.0`，由迁移时一次性手动构建的预发布产物
初始化）。

核心取向：**让错误的代码写不出来**。能用类型、闭合 enum 和穷尽匹配表达的不变量，不靠测试兜底。

## 上手

```console
nix develop                              # 开发 shell：stage0-vuna + clang + python3 + 格式化
nix develop -c stage0-vuna test packages/base   # 快速验证单个包
nix run .# -- --version                  # 默认 package 是 bootstrap.lock 钉住的锚点 vuna
scripts/gate.sh local                    # 本地门禁：锚点检查 + 整仓测试
scripts/gate.sh pr                       # 完整门禁：检查/测试 + 自举固定点 + ASan

./scripts/vn.py test                     # 用锚点跑整仓测试（可用 VUNA_COMPILER 指定编译器）
./scripts/vn.py check-selfhost           # 自举 LLVM IR 固定点 + stage1/stage2 两轮测试
./scripts/vn.py asan                     # 运行时 ASan/UBSan/LSan 压力
./scripts/vn.py perf                     # 编译/运行性能基线
```

门禁、验证纪律与质量策略见 [docs/process.md](docs/process.md)。

### 本地构建与手动锚点

```console
# 用锚点构建当前源码的单一 vuna 二进制（含 vuna home）
nix build .#src-vuna

# 离线/手工验证锚点产物（不联网下载 bootstrap.lock 的 URL）
VUNA_ANCHOR_ARTIFACT=/path/to/vuna-0.2.0-alpha.0-x86_64-linux.tar.zst \
  nix build --impure .#release-vuna
```

`vuna` 从自身的 vuna home 解析标准库、默认包与运行时：产物布局为
`bin/vuna` 与 `lib/vuna/{packages/{base,test},runtime,default-packages.toml}`。

### CLI 与包布局

`vuna` 是单一可执行入口：

```console
vuna check <文件|目录|workspace 根>
vuna run <入口.vuna> [-- args...]
vuna build <入口.vuna> -o <可执行文件> [--backend llvm|llvm-tpde]
vuna emit-llvm <入口.vuna> -o <输出.ll>
vuna test <包目录|case.toml|workspace 根>
vuna --version
```

仓库是 workspace 多包布局：

```text
vuna.toml                         [workspace] 版本与成员声明
packages/base/                    标准基础库：Base.Basic / Base.Prelude（显式精选重导出）/
                                  Base.Class.* / Base.Instances.* / Base.Data.* / Base.Internal.*
packages/test/                    顶层测试基础设施包：Test.Manifest / Types / Runner / Process / Assert
packages/compiler-common/         编译器公共层：Compiler.Common.Util / Ids
packages/compiler-surface/        表面语言：Syntax / Ast / Fixity / Lexer / Parser / Loader / Manifest
packages/compiler-core/           核心语言：core IR / Types / Effects / QTT / Resolve / Infer /
                                  ModuleCheck / ModuleResolve / Normalize / Program / Specialize
packages/compiler-codegen/        core IR -> LLVM IR：Common / Dce / FreeVars / Lambdas / Rep /
                                  LlvmEmit / LlvmExpr / Llvm
packages/compiler/                编译器库：Compiler.Tool.Test.Driver / Runner 与编译器集成测试
packages/vuna/                    单一 vuna 入口应用：apps/Main.vuna
runtime/                          最小 C 运行时 vn_rt.h / vn_rt.c
bootstrap.lock                    自举锚点：预发布产物 URL 与 sha256
benchmarks/                       性能基准程序
examples/                         示例
scripts/                          vn.py 仓库 CLI 与 gate / release 脚本
docs/                             语言、架构、自举、性能、路线图与流程文档
nix/                              flake 构建图
vscode/                           编辑器扩展
```

模块名由路径推导：`lib/X/Y.vuna` → `X.Y`，`apps/Main.vuna` → `Apps.Main`。
`vuna.toml` 支持 `[package]`、`[workspace]`（`version` / `members`）以及
`[dependencies]` / `[app-dependencies]` / `[test-dependencies]` 三组本地 path 依赖；
测试用 `case.toml` 的 `[executors]` 映射到 executor 函数。

## 文档

- [AGENTS.md](AGENTS.md)：agent 唯一必读入口与硬不变量
- [docs/language.md](docs/language.md)：语言语义与用户面
- [docs/architecture.md](docs/architecture.md)：架构、分层与状态归属
- [docs/bootstrap.md](docs/bootstrap.md)：Bootstrap 子集、自举与编译器实现
- [docs/performance.md](docs/performance.md)：性能与内存基线
- [docs/roadmap-0.2.md](docs/roadmap-0.2.md)：0.2 路线图
- [docs/process.md](docs/process.md)：开发、门禁、发版与质量策略
- [CHANGELOG.md](CHANGELOG.md)、[TODO.md](TODO.md)

## 许可

MIT，见 [LICENSE](LICENSE)。

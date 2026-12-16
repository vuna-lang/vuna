# vuna

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/assets/logo/vuna-wordmark-reversed.svg">
    <img src="docs/assets/logo/vuna-wordmark.svg" alt="vuna" width="240">
  </picture>
</p>

vuna 是一个函数式编程语言，本仓库是它的编译器与工具链。

> **vuna 尚未发布任何版本**：没有外部用户、下游生态与历史包袱，全部源码都在本仓库内，
> **任何设计、接口、命令、实现、哲学都允许被推翻**。终态是**单一依赖类型路径**（唯一
> 检查器与 codegen）。

编译器完全用 vuna 自己写：编译器驱动 `packages/compiler/vunac-driver/`（`vunac-driver`）+
薄入口 `packages/compiler/vunac/`（`vunac`）+ 按层拆开的 `packages/shared/vunac-frontend/`、`vunac-core/`、
`vunac-loader/`、`vunac-elab/`、`vunac-lowering/`、`vunac-native/`（模块 `Vunac.*` /
`Vuna.Target.Native.*`）
+ 成员包 `packages/tools/cli/`（产品 CLI 与工具链 fmt/lint/repl/doc/test/lsp，包名 `vuna`）
+ 成员包 `packages/shared/plugin-kit/`（命令面协议与纯参数解析，包名 `vuna-plugin-kit`）
+ 成员包 `packages/tools/toolchain/`（产品工具链实现与命令接线表，二进制 `vuna-toolchain`）+ 语言内建层
`packages/shared/core/`（`core`，源码 `Core`）+ 成员包 `packages/shared/base/`（`vuna-base`）。
`bootstrap.lock` 指向上一版发布的自举产物（打包好的 stage3 编译器）——**自举锚点与产品工具链
明确分开**；仓库不提交编译器源码的生成物，也不依赖外部编译器。

> **AI agent 请先读 [AGENTS.md](AGENTS.md)**；架构与改动定位见
> [docs/architecture.md](docs/architecture.md)。本 README 只保留定位、上手、目录、
> 硬约束与文档导航。

## 30 秒上手

```console
nix develop .#check                            # cc / 插件二进制 + VUNA_*（门禁与本地循环）
nix run .#vuna -- help                         # 产品 CLI（编译期用自举锚点，插件按当前源码构建）

# ad-hoc 单文件：无 manifest 时只有 base 上下文，自动获得 Core 并注入 Base
cat > hello.vuna <<'EOF'
main : Int
main = 1 + 2 * 3
EOF
nix run .#vuna -- check hello.vuna               # 类型检查
nix run .#vuna -- compile hello.vuna hello-out   # 逐模块 .s + build.sh 写到 hello-out/
sh hello-out/build.sh prog && ./hello-out/prog   # -> 7

# 包模式：包根放 vuna.toml，入口是 app/Main.vuna（main : Eff r a）
mkdir -p hello-pkg/app
cat > hello-pkg/vuna.toml <<'EOF'
[package]
name = "hello-pkg"
EOF
cat > hello-pkg/app/Main.vuna <<'EOF'
main : Int
main = 1 + 2 * 3
EOF
nix run .#vuna -- check hello-pkg                  # 包级类型检查
nix run .#vuna -- pack hello-pkg --out hello-out   # 单包产物：hello-out/bin/hello-pkg
./hello-out/bin/hello-pkg                          # -> 7

# 测试 / 格式化 / 文档
nix develop .#check -c vuna-test --all             # 原生 suite（vuna test --all）
nix develop .#check -c vuna-test --all --list      # 列出章节/case（--only <章节>/--filter PAT）
nix develop .#check-native -c bash checks/lib/backend-check.sh --compiler native --scope parity  # 自举编译器跑 parity（CI 同款；见 `docs/reference/tooling/testing-gates.md`）
nix run .#vuna -- fmt --check hello-pkg        # 格式化检查（也可逐个给文件/目录）
nix run .#vuna -- lint packages/compiler/vunac-elab/lib/Vunac/Elab/Term.vuna   # 风格检查（文件或目录）
nix run .#vuna -- doc                          # 生成 docs/api.html（gitignored）
```

自己新建包：`vuna.toml` + `app/Main.vuna`，入口 `main : Eff r a`，效果 API 是 `Base.Effect.*` 的标签 + handler（宿主原语是隐藏名，只有第一方包可引用）。
格式（manifest、workspace、`[export]`）见 [packages.md](docs/reference/tooling/packages.md)。

编译器选取：默认 `nix run .#vuna -- <subcommand>`（编译期用自举锚点 + 当前源码构建的插件）；
需要固定二进制时先 `nix build .#vuna --out-link result`，再用 `./result/bin/vuna`（`result` 是
共享 out-link，可能指向别的产物或旧二进制）。安装与三方用法（`nix profile install`、flake input、
`lib.mkVunaPackage`）见 [nix.md](docs/reference/tooling/nix.md)；
`nix run vuna -- <subcommand>` 是注册表别名，需要先
`nix registry add vuna github:vuna-lang/vuna`。
改工具链 / 插件自身：`nix build .#vuna` 只重建改动的插件派生；不想经 Nix、直接用宿主对象库
时用 `scripts/dev/dev-loop.sh -p <pkg> -- <cmd>`（口径见 [tooling.md §0](docs/reference/tooling/index.md)）。

提交门禁：`pre-commit` 只对 staged 的 `.vuna` / `.nix` 跑 fmt / lint / nixfmt——全仓口径由 CI 独占
（`vuna-fmt` / `vuna-lint` / `vuna-typecheck-*`，gh#1094），本地需要时手动跑
`nix develop .#check -c vuna-fmt --check .` 与 `vuna-lint --max-warnings 0 .`；
`pre-push` 仍拒绝 merge commit 与直推 `main`。
`nix develop` / direnv 进入仓库时会把 `core.hooksPath` 指向 `.githooks`，没走 devShell 的环境手动
`git config core.hooksPath .githooks` 启用。

贡献流程走 GitHub PR：从 `origin/main` 切 `<type>/<slug>` 分支，开 PR 前用
`git rebase -i origin/main` 整理提交；`main` 只接受 rebase merge。完整口径见
[CONTRIBUTING.md](CONTRIBUTING.md) 与技能 `vuna-pr`。

## 工具与自举链

| 工具 | 作用 |
| --- | --- |
| `vunac-bootstrap` | stage 0：`bootstrap.lock` 指向的已发布二进制（nix 解包 + sha256 校验） |
| `vunac-native` | stage 1 编译器（自举 conformance 用）：`compile/check/build/pack` |
| `vunac-native-with-<backend>` | 编译器 + 选定后端插件（native 后端在进程内） |
| `vuna` | 面向最终用户的完整捆绑包：工具链 + 编译器 + wasm 后端插件（native 后端在进程内）+ base / wasm-host |

自举链：`bootstrap.lock` →（nix 解包 + sha256 校验）→ `vunac-bootstrap`（stage 0）→（`pack --target native`）
→ stage1（`vunac-native`）→（同一份源码再编两跳）→ stage2 == stage3（二进制逐字节相等；`.s` 只做审计）；
stage1 的 `vunac pack .` 产出 `.output/bin/vuna`。流程见 [bootstrap.md](docs/reference/compiler/bootstrap.md)。

命令一览（每个命令都必须显式书写，不再支持“无子命令 = compile”的旧式回退）：

```console
vuna compile [--no-print] (<entry.vuna> | <package-dir>) OUTDIR  # 逐模块 codegen 到目录；成功静默
vuna check (<entry.vuna> | <package-dir>)
vuna build [--release] [--continue-on-error] (<entry.vuna> | <package-dir>)  # 构建包的模块状态库（写接口 / 闭合载荷），不跑 codegen / 链接
vuna pack [--no-compile] [--out DIR] [PKG-DIR]  # 默认 `<PKG-DIR>/.output`；跑 build.sh → 输出目录/bin/<包名>
vuna lint [--fix] [--format text|json|github|sarif] [PATH]...
vuna test [DIR] [--list|--filter PAT|--verbose|--fail-fast]  # 运行 tests/*.vuna
vuna run [DIR] [--package NAME] [--no-build] [--release] [-- ARGS...]    # 增量 build + 执行 .output/bin/<包名>
vuna fmt [--check] [PATH]...
vuna repl [FILE|DIR|MODULE]               # 自动签名 / 行编辑（方向键/Ctrl-R）/ 颜色 / :load 文件|目录|模块
vuna doc [--check] [--package NAME] [DIR [OUT]]  # 默认 DIR/docs/api.html
vuna-dev map [...] | vuna-dev map search <query>... | vuna-dev api <Module.name>
                                            # 模块总览 / 定位符号 / 改动影响面 / 名称检索 / 签名面
vuna help, -h
```

`vunac` 是同一套编译器命令的独立 CLI（自举链的产物），参数与 `vuna` 的同名命令一致。
`vuna` 的编译命令直接调用 `Vunac.Driver.CompilerCli` 的库实现（in-process 调库，不
fork `vunac`）；`vuna pack` 在 codegen 后执行生成的 `build.sh`（经受限进程执行内建
`Process.runIn` → 内部 `@vuna@prim_eff_runIn` 调 `cc`）产出 `DIR/bin/<包名>`，无额外运行时依赖。

**包上下文是唯一的加载语义**：每个源文件向上找最近的 `vuna.toml`（该包 + 依赖闭包解析
import）；无 manifest 时只有 base 上下文（`VUNA_BASE` 覆盖，否则按可执行文件相对布局
探测），ad-hoc 单文件自动获得 `Core` 并注入 `Base`。目录入口（`check/build <dir>`）只认该目录自己的
manifest，不向上找。命令语义与包格式
见 [packages.md](docs/reference/tooling/packages.md)，语言语义见
[language/index.md](docs/reference/language/index.md)。

## 目录结构

```text
.
├── packages/  # workspace 成员包，按区域分目录（完整清单见 vuna.toml）
│   ├── shared/         # 编译器与工具都直接消费的基础层（只依赖自身）
│   │   ├── core/       # 语言内建层 core（构建期生成 CoreState 与工具侧 CoreSurface，不入库）
│   │   ├── base/       # 标准库包 vuna-base：lib/Base.* + Base 门面
│   │   ├── compiler-base/  # Vunac.Base.*：位置 / 诊断 / 编码 / 摘要 / 落盘
│   │   ├── ir/         # vuna-ir：擦除后的 IR 与跨进程 codec
│   │   ├── plugin-kit/ # 命令面数据模型与 describe 协议
│   │   ├── vunac-frontend/ # 词法 / 语法 / TOML / manifest / 包图
│   │   └── vunac-loader/   # 模块图 / 名字解析 / flatten
│   ├── compiler/       # 编译流水线 + 驱动 + 入口（= 编译器闭包）
│   │   ├── vunac/      # 编译器包 vunac：app/Main.vuna + lib/Vunac/
│   │   ├── vunac-driver/ vunac-core/ vunac-elab/ vunac-lowering/
│   │   └── vunac-native/   # native 后端（随编译器进闭包）
│   └── tools/          # 插件、产品入口与工具库（永不进编译器闭包）
│       ├── cli/        # 入口包 vuna：只做插件发现与路由
│       ├── toolchain/  # 产品工具链实现与命令接线表
│       ├── toolkit-core/ toolkit-semantic/  # 共享工具库
│       ├── fmt/ lint/ lsp/ repl/ cost/  # 命令插件
│       ├── test/       # 测试引擎通用层
│       ├── dev/        # vuna-dev：测试账本 / obs / 错误码 / IR dump
│       ├── vunac-tool-api/  # 工具侧编译器投影 Vunac.Tool.*
│       ├── target-wasm/     # wasm 后端插件
│       ├── json/ obs/
│       └── release/  # 发布检查
├── bootstrap.lock    # 自举锚点：上一版发布产物的版本 / 地址 / sha256（由 pin-bootstrap.sh 生成）
├── wasm-host/ # wasm 产物的 WASI preview1 宿主（Node / 浏览器共用）+ Node loader
├── checks/ledger/ # 测试账本与 suite 全局名单（各包 tests/ 有自己的 suite）
├── bench/     # 生成程序与编译器基准（bash bench/bootstrap.sh / run.sh / artifact.sh，在 .#check 里跑）
├── .agents/   # AI 规则（rules/）与场景技能（skills/）
├── vscode/    # VSCode 扩展（语法高亮 + LSP 客户端 + lint/fmt/check/build；提交 dist/）
├── nix/       # 构建图（build/）+ 自举编译器闭包断言（bootstrap/）；仓库脚本在 checks/ 与 scripts/
├── docs/      # 分层文档（见 AGENTS.md 导航）
├── vuna.toml  # workspace 根（只有 [workspace] + 工具配置）；members 见文件
└── flake.nix  # 输入与 outputs 委托（构建图在 nix/）
```

逐模块职责见 [docs/architecture.md](docs/architecture.md)，成员清单以 `vuna.toml` 的
`[workspace].members` 为准。仓库本身是一个 workspace（虚拟根：根目录只有 `[workspace]`，
不是包）。区域是目录事实：`packages/shared/` 与 `packages/compiler/` 属于编译器闭包，
`packages/tools/` 永不进入；依赖方向由 `checks/lib/tool-boundary.sh` 断言。这些都是 vuna 模块根；`packages/tools/cli/app/`、
`packages/compiler/vunac/app/` 是入口目录
（`app/` 是本包模块根，入口恒为 `app/Main.vuna`）。仓库里没有任何外部构建系统的项目
描述，native 产物只用 `cc` 链接生成的 `.s` 文件集。

## 硬约束（改坏了 CI 会失败）

1. **自举锚点必须能编译当前源码**：stage 0 是 `bootstrap.lock` 指向的已发布二进制，只由
   `scripts/release/pin-bootstrap.sh` 更新；
2. **锚点只含 vunac 包入口闭包**：工具链不进编译器闭包（`nix/bootstrap/forbidden.txt`）；
   自举链 fixed point：stage2 == stage3（二进制；`.s` 只做审计）；
3. **效果原语返回 `Eff []` 动作**：`prim_*`（纯原语）没有 manifest
   门控——任何包都可直接调用；宿主效应原语是隐藏名（只有第一方包可引用），用户面只有 `Base.Effect.*` +
   handler 这一条路径。动作只在 `main` 执行（唯一动作类型 `Eff r a`，
   入口 `main : Eff r a`，内建宿主标签由 entry 预装 handler）；
4. **唯一路径**：语言夹具、纯测试求值、包构建与自举产物全部走 DT；没有第二套
   checker/codegen；
5. 编译器自检通过（`vuna check .`）。

完整不变量、纪律与自举锚点流程见 [AGENTS.md](AGENTS.md) 与
[docs/reference/compiler/bootstrap.md](docs/reference/compiler/bootstrap.md)。

## 文档导航

| 文档 | 内容 |
| --- | --- |
| [AGENTS.md](AGENTS.md) | AI agent 唯一固定入口：阅读顺序、不变量、纪律红线、命令速查 |
| [docs/architecture.md](docs/architecture.md) | 现状子系统地图、改一处 → 跑什么、边界（不变量与非目标） |
| [docs/decisions.md](docs/decisions.md) | 已决取舍：不再作为待办的设计决策 |
| [docs/OWNERS.md](docs/OWNERS.md) | 文档 / 代码所有权与复核触发 |
| [docs/reference/README.md](docs/reference/README.md) | 参考页域索引 |
| [docs/reference/language/](docs/reference/language/index.md) | 语法、模块、类型/QTT、效应、记录/类、运算符、原语、标准库、数据容器 |
| [docs/reference/compiler/](docs/reference/compiler/index.md) | 编译流水线、精化、IR、诊断、缓存、自举 |
| [docs/reference/backends/](docs/reference/backends/index.md) | wasm / native 后端与运行时 |
| [docs/reference/tooling/](docs/reference/tooling/index.md) | CLI、包管理、doc/fmt/lint/lsp、测试、观测、性能 |
| [docs/reference/process/](docs/reference/process/index.md) | 贡献流程、GitHub 标签/门禁/合并队列 |
| [CONTRIBUTING.md](CONTRIBUTING.md) | 人类贡献入口：最短路径 + 口径链接 |
| [.agents/README.md](.agents/README.md) | AI 规则与场景技能索引 |
| [债务清单](https://github.com/vuna-lang/vuna/issues?q=label%3Adebt) | 唯一债务清单：未关闭的缺陷、能力缺口与实现债（按 `gh#N` 引用） |

文档分层规则：README 只保留定位/上手/目录/硬约束/导航；细节在 `docs/reference/` 的域目录；
历史与里程碑在 git 历史；已决取舍在 `docs/decisions.md`；未关闭的缺陷与缺口归 `label:debt`。

## 许可

MIT（见 [LICENSE](LICENSE)）。

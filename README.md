# vuna

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/assets/logo/vuna-wordmark-reversed.svg">
    <img src="docs/assets/logo/vuna-wordmark.svg" alt="vuna" width="240">
  </picture>
</p>

vuna 是一个函数式编程语言，本仓库是它的编译器与工具链。

> **vuna 尚未发布任何版本**：没有外部用户、下游生态与历史包袱，全部源码都在本仓库内，
> **任何设计、接口、命令、实现都允许被推翻**。终态是**单一依赖类型路径**（唯一检查器与代码生成）。

编译器完全用 vuna 自己写（驱动 + 薄入口 + 按层拆开的 `vunac-frontend` / `vunac-core` /
`vunac-loader` / `vunac-elab` / `vunac-lowering` / `vunac-native`）；工具链、语言内建层与标准库
在同一 workspace 里。`bootstrap.lock` 指向上一版发布的自举产物，**自举锚点与产品工具链明确分开**；
仓库不提交编译器源码的生成物，也不依赖外部编译器。

> **AI agent 请先读 [AGENTS.md](AGENTS.md)**；架构与改动定位见
> [docs/architecture.md](docs/architecture.md)。本 README 只保留定位、上手、目录、硬约束与导航。

## 30 秒上手

```console
nix develop .#check                            # cc / 插件二进制 + VUNA_*（门禁与本地循环）
nix run .#vuna -- help                         # 产品 CLI（编译期用自举锚点，插件按当前源码构建）

# ad-hoc 单文件：无 manifest 时只有 base 上下文，自动获得 Core（`Base` 需显式 import）
cat > hello.vuna <<'EOF'
main : Int
main = 1 + 2 * 3
EOF
nix run .#vuna -- check hello.vuna               # 类型检查
nix run .#vuna -- compile hello.vuna hello-out   # 逐模块 .s + build.sh 写到 hello-out/
sh hello-out/build.sh prog && ./hello-out/prog   # -> 7

# 包模式：包根放 vuna.toml，入口是 apps/Main.vuna
mkdir -p hello-pkg/apps
cat > hello-pkg/vuna.toml <<'EOF'
[package]
name = "hello-pkg"
EOF
cat > hello-pkg/apps/Main.vuna <<'EOF'
main : Int
main = 1 + 2 * 3
EOF
nix run .#vuna -- check hello-pkg                  # 包级类型检查
nix run .#vuna -- pack hello-pkg --out hello-out   # 单包产物：hello-out/bin/hello-pkg
./hello-out/bin/hello-pkg                          # -> 7

# 测试 / 格式化
nix develop .#check -c vuna-test --all             # suite（--list 看 owner/family）
nix run .#vuna -- fmt --check hello-pkg
```

新建包只要 `vuna.toml` + `apps/Main.vuna`（入口 `main : Eff r a`，效果 API 是 `Base.Effect.*`
的标签 + handler）。manifest、workspace 与 `[export]` 见
[packages.md](docs/reference/tooling/packages.md)。

编译器选取：默认 `nix run .#vuna -- <subcommand>`（编译期用自举锚点 + 当前源码构建的插件）；
需要固定二进制时先 `nix build .#vuna --out-link result`，再用 `./result/bin/vuna`（`result` 是
共享 out-link，可能指向旧二进制）。安装与三方用法（`nix profile install`、flake input、
`lib.mkVunaPackage`）见 [nix.md](docs/reference/tooling/nix.md)。改工具链 / 插件自身用
`nix build .#vuna`（只重建改动的插件）或 `scripts/dev/dev-loop.sh`（口径见
[tooling/index.md](docs/reference/tooling/index.md)）。

提交门禁：`pre-commit` 对 staged 文件跑统一格式化（`treefmt`，配置见根 `treefmt.toml`）与 lint，
全仓口径由 CI 独占；`core.hooksPath` 不会自动设置，用 `git config core.hooksPath .githooks`
一次性启用。
贡献流程见 [CONTRIBUTING.md](CONTRIBUTING.md)（从 `origin/main` 切分支、开 PR 前 `rebase -i`、
`main` 只接受 rebase merge）。

## 工具与自举链

| 工具             | 作用                                                                          |
| ---------------- | ----------------------------------------------------------------------------- |
| `release-vunac`  | 自举锚点（stage0）：`bootstrap.lock` 指向的已发布二进制（解包 + sha256 校验） |
| `src-vunac`      | 锚点编当前源码得到的 native 编译器（自举 conformance 用）                     |
| `src-vunac-wasm` | 上面的编译器 + wasm 后端插件（native 后端在进程内）                           |
| `vuna`           | 面向最终用户的完整捆绑包：工具链 + 编译器 + wasm 后端插件 + base / wasm-host  |

自举链：`bootstrap.lock` → `release-vunac`（自举锚点，stage0）→ stage1（`.#src-vunac-stage1`）
→ 同一份源码再编两跳 → `stage2 == stage3`（二进制逐字节相等；`.s` 只做审计）。流程见
[bootstrap.md](docs/reference/compiler/bootstrap.md)。

命令与 flag 以 `vuna help` 和 `vunac` 的用法文本为准；本文不手抄命令清单。`vuna` 的编译命令
直接调用 `Vunac.Driver.CompilerCli`（进程内），`vuna pack` 在代码生成后执行生成的 `build.sh`
产出 `DIR/bin/<包名>`。**包上下文是唯一的加载语义**：每个源文件向上找最近的 `vuna.toml`；
无 manifest 时只有 base 上下文，ad-hoc 单文件自动获得 `Core`，标准库要显式 `import Base`；
目录入口只认该目录自己的 manifest。

## 目录结构

```text
.
├── packages/
│   ├── shared/     # base / prelude / compiler-base / ir / plugin-kit / vunac-frontend / vunac-loader
│   ├── compiler/   # vunac / vunac-driver / vunac-core / vunac-elab / vunac-lowering / vunac-native
│   └── tools/      # cli / toolchain / toolkit-* / fmt / lint / lsp / repl / cost / test / dev /
│                   # vunac-tool-api / target-wasm / json / obs / release
├── bootstrap.lock  # 自举锚点：上一版发布产物的版本 / 地址 / sha256
├── wasm-host/      # wasm 产物的 WASI preview1 宿主（Node / 浏览器）+ Node 加载器
├── checks/         # 门禁登记（specs/）、入口脚本、基线、测试账本
├── bench/          # 生成程序与编译器基准
├── nix/            # flake 构建图
├── scripts/        # 开发与发布脚本
├── .agents/        # AI 规则与场景技能
├── vscode/         # 编辑器扩展（高亮 + LSP + lint/fmt/check/build）
├── docs/           # 文档
├── vuna.toml       # workspace 根（members 见文件）
└── flake.nix       # 输入与 outputs 委托
```

区域是目录事实：`packages/shared/` 与 `packages/compiler/` 属于编译器闭包，`packages/tools/`
永不进入（`checks/lib/tool-boundary.sh` 断言方向）。三者都是 vuna 模块根；入口恒为
`apps/Main.vuna`。逐包职责见 [docs/architecture.md](docs/architecture.md)，成员清单以
`vuna.toml` 的 `[workspace].members` 为准。

## 硬约束（改坏了 CI 会失败）

1. **自举锚点必须能编译当前源码**：stage0 是 `bootstrap.lock` 指向的已发布二进制，只由
   `scripts/release/pin-bootstrap.sh` 更新；
2. **锚点只含编译器入口闭包**，工具链永不进入（`checks/data/forbidden.txt`）；自举链
   fixed point：stage2 == stage3（`.s` 只做审计）；
3. **动作只在 `main` 执行**：唯一动作类型 `Eff r a`；`prim_*` 没有 manifest 门控，宿主原语是
   隐藏名，用户面只有 `Base.Effect.*` + handler；
4. **唯一路径**：夹具、纯测试求值、包构建与自举产物全部走 DT；没有第二套检查器 / 代码生成；
5. 编译器自检通过（`vuna check --lib --app .`）。

完整不变量、纪律与锚点流程见 [AGENTS.md](AGENTS.md) 与
[bootstrap.md](docs/reference/compiler/bootstrap.md)。

## 文档

- 现状地图与验证矩阵：[docs/architecture.md](docs/architecture.md)
- 已决取舍：[docs/decisions.md](docs/decisions.md)；所有权：[docs/OWNERS.md](docs/OWNERS.md)
- 参考页域索引：[docs/reference/README.md](docs/reference/README.md)
- 贡献入口：[CONTRIBUTING.md](CONTRIBUTING.md)；AI 规则与技能：[.agents/README.md](.agents/README.md)
- 未关闭项：[GitHub issues](https://github.com/vuna-lang/vuna/issues)

## 许可

MIT（见 [LICENSE](LICENSE)）。

# probe

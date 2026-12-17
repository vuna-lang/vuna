# AGENTS.md — vuna 仓库的 AI agent 入口

本文件是**唯一固定的必读入口**：用最少上下文定位到该改的地方。规则细则与场景技能见
[`.agents/README.md`](.agents/README.md)（按场景取用，不要通读）。

## 前提

vuna 尚未发布任何版本：没有外部用户、下游生态与历史包袱，全部源码都在本仓库内。因此
**任何设计、接口、命令、实现都允许被推翻**；评估一个遗留物只看「它在终态里还成立吗」。
推翻旧决策时在提交信息与对应主题页说明。当前路线：**单一 DT 路径**（唯一检查器与代码生成）。

自举链（`bootstrap.lock` → stage1 → stage2 → stage3，`stage2 == stage3` 的 fixed point）与
编译器自检（`vuna check --lib --app .`）都已工作，编译器自身用 vuna 写成；读数口径见 [performance.md](docs/reference/tooling/performance.md)，
未关闭项见 [GitHub issues](https://github.com/vuna-lang/vuna/issues)。

## 阅读顺序

1. 本文件：前提、不变量、纪律红线、高频命令；
2. [`.agents/README.md`](.agents/README.md)：规则与技能索引；
3. [`docs/architecture.md`](docs/architecture.md)：子系统地图、入口符号、连带改动、「改一处 → 跑什么」；
4. 需要时下钻 [`docs/reference/`](docs/reference/README.md) 与 GitHub issues。

人类贡献者从 [CONTRIBUTING.md](CONTRIBUTING.md) 开始。定位符号用 `vuna-dev map find` /
`vuna-dev map impact` / `vuna-dev api`（技能 `repo-navigation`）；不要通读全仓，不要读生成物
`docs/api.html`。

### 按任务选读

根 `.ignore` 把包内测试语料排除在 `rg` 默认搜索面之外；需要时显式
`rg --no-ignore <PAT> packages/<region>/<pkg>/tests/cases`。构建产物（`.vuna` / `result*` /
`.output` / `docs/api.html`）已由 `.gitignore` 排除。

| 任务                      | 先读                                                                                           | 默认跳过                                                                     |
| ------------------------- | ---------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------- |
| 语言 / 类型 / 编译器 / IR | `packages/compiler/vunac-*`、`packages/shared/`、`docs/reference/{language,compiler,backends}` | `fmt` / `lint` / `cost` / `lsp` / `repl` / `dev` / `toolchain` / `toolkit-*` |
| 工具链 / 插件             | 目标包 + `Vunac.Tool.*` 投影面（[tool-api.md](docs/reference/tooling/tool-api.md)）            | 编译器内部实现（按符号下钻）                                                 |
| 门禁 / CI                 | `checks/`、`.github/workflows/`、`nix/`、`docs/reference/process/`                             | 语言与编译器实现                                                             |
| 文档 / 流程               | `docs/reference/`、`.agents/`                                                                  | 源码                                                                         |
| 测试语料                  | `packages/<region>/<pkg>/tests/cases`（`rg --no-ignore`）                                      | 其他包                                                                       |

## 命令选取

1. **门禁与本地循环用原始二进制**（`nix develop .#check` 注入 `VUNA_*`）：`vunac`、`vuna-fmt`、
   `vuna-lint`、`vuna-test`、`vuna-toolchain`、`vuna-cost`、`vuna-lsp`、`vuna-repl`、`vuna-dev`。
   单命令插件可省略命令名：`vuna-fmt --check .` ≡ `vuna-fmt fmt --check .`。
2. **产品面 `vuna` 只用于产品行为**（安装布局、插件发现、产品面测试、e2e），不写进门禁脚本与
   本地循环。`./result/bin/vuna` 只在刚 `nix build .#vuna --out-link result` 后可用（`result` 是
   共享 out-link，可能指向旧二进制）。
3. 测试：`nix develop .#check -c vuna-test --all`；`--list` / `--only <owner/family>` 过滤，
   `--jobs auto` 用全部可用核，包状态在 `~/.vuna/test-state`。
4. 改工具链 / 插件：`nix build .#vuna` 只重建改动的插件；绕开 Nix 用
   `scripts/dev/dev-loop.sh`（口径见 [tooling/index.md](docs/reference/tooling/index.md)）。
5. `release-vunac` 是自举锚点（stage0，来自 `bootstrap.lock`）；链上三跳是
   `.#src-vunac-stage1/2/3`；`src-vunac` 是锚点编出的 native 编译器（不参与自举链）；
   `cc` 由 `.#check` 提供。
   Nix 派生不依赖 `vuna` 捆绑包；`VUNA_EXEC_PATH` 只给后端插件与产品面路由。

## 硬不变量（改坏了必须自己发现）

1. **锚点能编译当前源码**：stage0 是 `bootstrap.lock` 指向的已发布二进制，只由
   `scripts/release/pin-bootstrap.sh` 更新（[bootstrap.md](docs/reference/compiler/bootstrap.md)）。
2. **自举链 fixed point**：stage2 与 stage3 的二进制逐字节一致（`checks.bootstrap-selfhost`）；
   stage1 与 stage2 在改代码生成时不同是正常的；`.s` 文件集只做审计。
3. **锚点只含编译器入口闭包**（`packages/compiler/vunac/apps/Main.vuna` 的 import 闭包，含
   `vuna-ir` / `vunac-base` 与内建 native 后端；`vuna-target-wasm` 不在锚点）。
   **编译器闭包 ⊆ `packages/{shared,compiler}`**，`packages/tools` 永不进入。
4. **工具链不进编译器闭包**：整个 `packages/tools/` 永不进入；黑名单与路径断言见
   `checks/data/forbidden.txt` 与 `checks/lib/tool-boundary.sh`。
5. **动作与宿主层**：唯一动作类型是 `Eff r a`，入口 `main : Eff r a`（内建宿主标签由 entry 预装
   handler；未处理效应是类型错误）。执行入口是 `Base.Effect.Core.runPure : Eff [] a -> a` 与
   `runMain`。**`Eff []` 就是纯**；确定的内部可变状态用 `Base.Effect.MutOp` 标记行（`with*` 在
   作用域结束时关闭），所以 `Eff []` 读不到可变句柄；调度器原语不占行。宿主原语是隐藏的
   `@vuna@prim_eff_*` / `@vuna@host@*`（只有第一方包可引用，只由 base handler 与编译器 / 工具链
   内部使用），类型固定 `Eff [HostOp] a`，只有 `Base.Effect.Host` 的 `runHost` / `hostSync` 能关，
   `rowRestrict` 不对 `HostOp` 归约；用户面只有 `Base.Effect.Core.*` 标签 + handler。
   Int/Nat 归一化只在 handler 的结果索引。**无 manifest 门控**：`prim_*` 任何包（含 ad-hoc）可直调。
   **守卫**：不得用 `runPure` 隐藏 Eff 执行，也不得在 base 之外用 `runHost` / `hostSync` /
   `dropEffHead` / 宿主原语关闭宿主行（探测补正常效应族，如 `Base.Effect.Tty`）；
   `checks.eff-boundary` 零容忍，无基线、无例外；tracing 走隐藏 runtime 原语。
6. **唯一路径**：夹具、纯测试求值、包构建与自举产物全部走 DT（精化 + 擦除代码生成，
   `vuna check --lib --app .` 也是 DT 自检）；没有第二套检查器 / 代码生成。
7. **编译器自检**：`vuna check --lib --app .` 必须能检查自身；PR 门禁按 `side` 跑
   `vuna-typecheck-compiler` / `vuna-typecheck-tools`，`checks.vuna-typecheck-all` 只在 merge / bump。
8. **包依赖方向**：包间由 `[dependencies]`、包内由 `[layers]` 声明，loader 在 import 时强制
   （越层报 `LD_LayerViolation`，见 [packages.md](docs/reference/tooling/packages.md)「层约束」）；
   `checks.ir-boundary` 只留正向断言与 IR 形状断言。
9. **闭合集合用闭合类型**：符号集 / 码集 / 规则集必须是 enum（需要遍历时
   `deriving (Enumerate)`），消费点穷尽匹配；名字文本只作 ABI / 展示映射留在 enum 旁边。
   新增成员漏接必须编译失败；跨包集合放最低层（`compiler-base`）。

## 纪律红线

细则见 `.agents/rules/`；下面每条在对应文件里有完整口径。

- **`main` 只读，改动都走 PR**：从 `origin/main` 切 `<type>/<slug>`；开 PR 前 `git rebase -i`
  整理本分支提交（`BEHIND` 不追 `main`）；`main` 只接受 rebase merge，绿后进队列；守候用
  `scripts/github/pr.sh open` / `wait`，不要手写 `sleep` 轮询
  （[workflow.md](.agents/rules/workflow.md)、技能 `vuna-pr`）。
- **改动只在副 worktree**：主工作区只读（`git pull --ff-only`）；收尾 push → PR → 合并 → 拆除
  worktree，不 cherry-pick 回主仓。
- **大任务拆阶段用串行 PR**：2 个开发槽、远端写归编排者、不建 stack（技能 `vuna-phase`）。
- **禁止手改 `bootstrap.lock`**：发布后由 `release.yml` 直推 main；修复用
  `scripts/release/pin-bootstrap.sh`。
- **删除与迁移排进版本**：`TODO.md` 的 `## <version>` 条目 + 代码点
  `-- BOOTSTRAP-TODO(<version>): …`；窗口期新代码不用旧写法，实现 PR 与删除 PR 分开；正式版
  发布时 `vuna-release check` 按允许版本强制清零（[release.md §5](docs/reference/process/release.md)）。
- **改完代码跑 `nix develop .#check -c vuna-fmt <路径>`**；验证按改动面选，别为自测跑全量
  `nix build` / `checks`（[verification.md](.agents/rules/verification.md)）。
- **改 `packages/compiler/vunac/` 后先验证「锚点能编译新源码」**（`nix build .#src-vunac-stage1
.#src-vunac-stage2 .#src-vunac-stage3` 或 `checks.bootstrap-selfhost`）；新语法先以旧语法落地，等锚点
  前进后再用。
- **探索按场景选工具**：要改的模块整篇读；只引用的查 `vuna-dev map` / `vuna-dev api`，不要
  grep；结论落盘（技能 `repo-navigation` + [docs.md](.agents/rules/docs.md)）。
- **组合统一入口**：有实例时用 `do` / `>>=` / `pure` / `fmap` / `liftA2` / `ap` / `foldMap` /
  `mapM`，不新增 `pureX` / `bindX` / `andThen`；长 do 链边界见
  [performance.md](docs/reference/tooling/performance.md)「效应行改动的性能预算」。
- **注释只写当下**：不写阶段编号、实现史与未来计划（[comments.md](.agents/rules/comments.md)）。
- **跨后端原语 / 运行时变更两端同步**：Native →（必要时发布并 pin 锚点）→ WASM，同一轮验收。
- **提交信息** `type(scope): 中文描述`，一次提交一件事，PR 是完整交付单元（技能 `vuna-commits`）。
- **提交前门禁**：`.githooks/pre-commit` 对 staged 文件跑统一格式化（`treefmt`，配置见根
  `treefmt.toml`）与 lint（只选 `packages/<region>/<pkg>/{lib,app}` 的包源码）；全仓口径由 CI 的
  `vuna-hygiene` 兜底；`VUNA_SKIP_HOOKS=1` 可跳过；`pre-push` 拒绝 merge commit 与直推 `main`。
- 允许 `git add` / `commit`；`checkout` / `reset` 会丢工作树改动，执行前先确认。

## 高频命令

```console
nix develop .#check -c vunac check --lib --app .   # 包级自检；check <pkg> 只查该包闭包
nix fmt                                            # 全仓统一格式化（配置见 treefmt.toml）
nix develop .#check -c vuna-fmt <改动文件/目录>    # 只格式化 vuna 源码；--check 只检查
nix develop .#check -c vuna-toolchain run <pkg> -- ARGS... # 增量 build + 执行入口
nix develop .#check -c vuna-test --all --only <owner/family>  # suite（--list 看 id）
nix develop .#check -c vuna-test --all --area compiler-frontend --cost fast
nix develop .#check -c vuna-test --all --backend wasm
scripts/dev/dev-loop.sh -p toolchain -- fmt --check .   # 树内增量循环（改工具 / 插件）
nix build .#src-vunac --out-link result-compiler        # 构建用编译器
nix build .#src-vunac-stage2 .#src-vunac-stage3          # 自举链（stage2 == stage3）
scripts/release/pin-bootstrap.sh                        # 把锚点指到最近一次发布
nix develop .#check -c vuna-dev verify run --profile pr --changed origin/main --host
nix develop .#check-native -c vuna-dev verify run --profile bump
nix run .#vuna-dev -- verify list                       # 门禁登记
nix run .#vuna-dev -- map find <Module.name>            # 另有 map impact / api
git switch -c <type>/<slug> origin/main                 # 副 worktree 内
scripts/github/pr.sh open --body-file <file> [--issue N | --no-issue]
scripts/github/merge-queue.sh status                    # 队列位置 / 状态 / ETA
```

产品 CLI 的 flag 以 `nix run .#vuna -- help` 为准，编译器 flag 以 `vunac` 的用法文本为准；
编译后端用 `compile/pack/run --target native|wasm`。

## 目录

三个区域是**目录事实**（`checks/lib/tool-boundary.sh` 断言依赖方向）：

| 区域                 | 含义                                                      |
| -------------------- | --------------------------------------------------------- |
| `packages/shared/`   | 编译器与工具都直接消费的基础层（只依赖自身）              |
| `packages/compiler/` | 编译流水线、驱动与入口（`side=compiler`，属于编译器闭包） |
| `packages/tools/`    | 插件、产品入口与工具库（`side=tools`，永不进编译器闭包）  |

方向：`shared` 只依赖 `shared`；`compiler` 依赖 `shared ∪ compiler`；`tools` 依赖 `shared ∪ tools`。
`tools` 只经 `Vunac.Tool.*` 投影使用编译器内部（`vunac-tool-api` 是桥，`dev` 是仓库调试）。
逐包职责、入口闭包与模块清单见 [`docs/architecture.md`](docs/architecture.md) 与
`vuna-dev api`；成员清单以 `vuna.toml` 的 `[workspace].members` 为准。

根目录另有：`bootstrap.lock`（自举锚点）、`wasm-host/`（WASI 宿主与 Node 加载器）、
`checks/`（specs / 脚本 / 基线 / 测试权重）、`bench/`（生成程序与编译器基准）、`nix/`（flake
构建图）、`scripts/`（开发与发布脚本）、`.agents/`（规则与技能）、`vscode/`（扩展）与 `docs/`。

## 文档

- 现状地图与验证矩阵：[`docs/architecture.md`](docs/architecture.md)
- 已决取舍：[`docs/decisions.md`](docs/decisions.md)；所有权与复核触发：[`docs/OWNERS.md`](docs/OWNERS.md)
- 参考页域索引：[`docs/reference/README.md`](docs/reference/README.md)
- 人类贡献入口：[`CONTRIBUTING.md`](CONTRIBUTING.md)；AI 规则与技能：[`.agents/README.md`](.agents/README.md)
- 未关闭项：[GitHub issues](https://github.com/vuna-lang/vuna/issues)（只含开放项、带证据，引用写 `gh#N`）

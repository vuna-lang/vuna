# AGENTS.md — vuna 仓库的 AI agent 入口

本文件是仓库里**唯一固定的必读入口**。目标：用最少上下文定位到该改的地方，而不是通读全仓。
规则细则与场景技能见 [`.agents/README.md`](.agents/README.md)（规则 `rules/`、技能 `skills/`）。

## 项目前提：没有兼容义务

**vuna 尚未发布任何版本**：没有外部用户、下游生态与历史包袱，全部源码都在本仓库内。
因此**任何设计、接口、命令、实现、哲学都允许被推翻**（包括本文件写下的决策）；
「保留兼容层」「以后可能有人依赖」不构成保留理由——评估一个遗留物只看一条：
**它在终态里还成立吗**。推翻旧决策时在提交信息与对应主题页说明，不静默改写；已完成阶段
与历史细节在 git 历史。当前路线：**单一 DT 路径**（唯一检查器与 codegen）。

当前基线：自举链（`bootstrap.lock` → stage1 → stage2 → stage3，stage2 == stage3）与编译器自检都已工作，
编译器自身用 vuna 写成；性能的度量方式与读数位置见 [performance.md](docs/reference/tooling/performance.md)，未关闭项见 [GitHub issues](https://github.com/vuna-lang/vuna/issues)。

## 阅读顺序

1. `AGENTS.md`（本文件）——前提、不变量、纪律红线、高频命令；
2. [`.agents/README.md`](.agents/README.md)——规则与技能索引（**按场景取用**，不要通读）；
3. [`docs/architecture.md`](docs/architecture.md)——子系统地图：哪条链路、入口符号、连带改动、测试标签，以及「改一处 → 跑什么」；
4. 需要时下钻 `docs/reference/`（语言 / 类型 / Core / 编译器 / 包 / 工具 / 测试参考页）与
   [GitHub issues](https://github.com/vuna-lang/vuna/issues)。

人类贡献者从 [CONTRIBUTING.md](CONTRIBUTING.md) 开始：分支、提交整理、PR 标签门禁与合并方式。

**定位符号**用 `vuna-dev map find` / `vuna-dev map impact` / `vuna-dev api`（规程见技能 `repo-navigation`）；
**不要做的事**：通读全仓、读 `docs/api.html`（生成物）。

### 按任务选读（默认搜索面）

根 `.ignore` 把包内测试语料排除在 `rg` 默认搜索面之外；需要语料时显式
`rg --no-ignore <PAT> packages/<region>/<pkg>/tests/cases`。构建产物（`.vuna` / `result*` / `.output` /
`docs/api.html`）已由 `.gitignore` 排除。

| 任务 | 先读 | 默认跳过 |
| --- | --- | --- |
| 语言 / 类型 / 编译器 / IR | `packages/compiler/vunac-*`、`packages/shared/`、`docs/reference/{language,compiler,backends}` | `fmt` / `lint` / `cost` / `lsp` / `repl` / `dev` / `toolchain` / `toolkit-*` |
| 工具链 / 插件 | 目标包 + `Vunac.Tool.*` 投影面（[tool-api.md](docs/reference/tooling/tool-api.md)） | 编译器内部实现（按符号下钻，不通读） |
| 门禁 / CI | `checks/`、`.github/workflows/`、`nix/`、`docs/reference/process/` | 语言与编译器实现 |
| 文档 / 流程 | `docs/reference/`、`.agents/` | 源码 |
| 测试语料 | `packages/<region>/<pkg>/tests/cases`（`rg --no-ignore`） | 其他包 |

## 命令选取规则

1. **门禁与本地循环用原始二进制**（`nix develop .#check` 注入 `VUNA_*` 环境）：
   `vunac`（check / build / compile / pack）、`vuna-fmt`、`vuna-lint`、`vuna-test`、
   `vuna-toolchain`（doc / run / deps）、`vuna-cost`、`vuna-lsp`、
   `vuna-repl`、`vuna-dev`（obs / errors / ir / map）。单命令插件可省略命令名：
   `vuna-fmt --check .` ≡ `vuna-fmt fmt --check .`。
2. **产品面 `vuna` 只用于产品行为**：安装布局、CLI 路由 / 插件发现、产品面测试
   （`packages/tools/cli/tests`、`checks/toolchain-smoke.sh` 的组装冒烟、e2e）。不写进门禁脚本与
   本地循环。
3. `./result/bin/vuna` 只在刚跑过 `nix build .#vuna --out-link result` 之后用；`result` 是共享
   out-link，可能指向别的产物或旧二进制，需要固定二进制时先显式重建；`nix run vuna -- <subcommand>`
   是注册表别名（先 `nix registry add vuna github:vuna-lang/vuna`）。安装与三方用法见
   [nix.md](docs/reference/tooling/nix.md)。
4. 测试：`nix develop .#check -c vuna-test --all`（`--list` / `--only <owner/family>` 过滤，
   `--jobs auto` 用全部可用核；包状态用 `~/.vuna/test-state`）。
5. 改**工具链 / 插件**（`packages/tools/`）时有两种循环：`nix build .#vuna`
   已按插件拆分派生（只重建改动的插件 + 安装拷贝）；要绕开 Nix、直接用宿主对象库时用
   `scripts/dev/dev-loop.sh`。口径与读数见 [tooling/index.md](docs/reference/tooling/index.md)。

`vunac-bootstrap`（stage 0）来自 `bootstrap.lock` 指向的发布产物（`nix build .#vunac-bootstrap`），
stage1 派生是 `.#vunac-stage1`；`vunac-native` 是由 stage 0 编出的宿主编译器（不参与自举链）。
需要同目录带后端插件时用 `vunac-native-with-<backend>`。
`cc` 由 `nix develop .#check` 提供（`default` shell 不注入任何工具或变量）。

Nix 派生与自动化**不依赖 `vuna` 捆绑包**（那是面向最终用户的完整安装）：构建 Vuna 代码用
`vunac-native*`，门禁直接调各插件二进制（`VUNA_*` 由 devShell 注入）；`VUNA_EXEC_PATH` 只给
后端插件（`vuna-target-*`）与产品面路由使用（组合见 `nix/build/plugin-policy.nix` 的
`automation` 字段）。

## 硬不变量（改坏了必须自己发现）

1. **自举锚点必须能编译当前源码**——stage 0 是 `bootstrap.lock` 指向的已发布二进制（仓库根，
   只由 `scripts/release/pin-bootstrap.sh` 更新，见 [bootstrap.md](docs/reference/compiler/bootstrap.md)）；
2. **自举链 fixed point**：stage2 与 stage3 的二进制逐字节一致（门禁
   `checks.bootstrap-selfhost`；stage1 与 stage2 在改 codegen 时不同是正常的）。
   `.s` 文件集只做审计：二进制不一致时用它定位；
3. **锚点只含编译器入口闭包**（`packages/compiler/vunac/app/Main.vuna` 的 import 闭包，
   含它依赖的 `vuna-ir` / `vunac-base` 与内建的 native 后端；`vuna-target-wasm` 插件不在锚点）。
   路径口径：**编译器闭包 ⊆ `packages/{shared,compiler}`**，`packages/tools` 永不进入；
4. **工具链不进编译器闭包**：整个 `packages/tools/` 永不进入编译器闭包（fmt/lint/repl/doc/test/Index/LSP/
   obs/package manager 等都在 `packages/tools/`）；黑名单与路径断言见 `checks/data/forbidden.txt` 与
   `checks/lib/tool-boundary.sh`；
5. **动作入口与宿主层**：唯一动作类型是 `Eff r a`；用户面入口是 `main : Eff r a`（行里的内建宿主标签由
   entry 预装 handler；自定义效应必须在入口前 handle 成 `Nil`，未处理效应是类型错误）。
   执行入口两个：`Base.Effect.Core.runPure : Eff [] a -> a`（纯动作）与 `runMain`
   （entry 折完 handler、行里带 `HostOp` 的动作）。
   **`Eff []` 就是纯**（不观察也不改变外部世界；发散与不变式破坏不计）。确定性的内部可变状态经
   `Base.Effect.MutOp.MutOp` 标记行表达（空 data、无操作 / 无 handler，`with*` 在作用域结束时
   关闭），所以 `Eff []` 里读不到任何可变句柄；调度器原语不占行。
   宿主层原语是隐藏的 `@vuna@prim_eff_*` / `@vuna@host@*`（只有第一方包可引用，只由 base 的 handler 与
   编译器/工具链内部使用），类型固定为 `Eff [HostOp] a`；关闭它的只有 `Base.Effect.Host` 的
   `runHost` / `hostSync`，`rowRestrict` 不对 `HostOp` 归约。用户面只有 `Base.Effect.Core.*`
   标签 + handler 这一条路径（`consolePrint` / `fsReadFile` / `envGetEnv` / `selfExit` …）。
   Int/Nat 归一化只在 handler 的结果索引（`Print`/`WriteFile`/`FileSize` 返回 `Nat`）。
   可变单元的隐藏原语（`@vuna@prim_mref*` 等）实现全是 `Eff []`。
   **无 manifest 门控**：没有能力/特权/信任机制；`prim_*`（纯原语）任何包（含 ad-hoc 文件）都可直调。
   **隐藏效果守卫**：编译器/工具链不得用 `runPure` 在纯签名里隐藏 Eff 执行，也不得在 base
   之外用 `runHost` / `hostSync` / `dropEffHead` / 宿主原语就地关闭宿主行（宿主探测要补成
   正常效应族，如 `Base.Effect.Tty`）；`checks.eff-boundary` 零容忍——扫到任何违规即失败，
   没有基线文件，也没有例外清单；tracing 走隐藏 runtime 原语。
6. **唯一路径**：语言夹具、纯测试求值、包构建与自举产物全部走 DT（精化 + 擦除
   codegen，`vuna check --lib --app .` 也是 DT 自检）；没有可切换的检查器，也没有第二套 codegen；
7. 编译器自检通过：`vuna check --lib --app .` 必须能检查自身源码——PR 门禁按 `side` 跑
   `vuna-typecheck-compiler` / `vuna-typecheck-tools`（各自包闭包），全仓
   `checks.vuna-typecheck-all` 只在 merge / bump。
8. **包依赖方向**：层与层的依赖由各包 `vuna.toml` 的 `[dependencies]` 声明、由 loader
   在 import 时强制；包内方向由 `[layers]` 声明（越层报 `LD_LayerViolation`，语义见
   [packages.md](docs/reference/tooling/packages.md)「层约束」）；`checks.ir-boundary` 只保留
   「必须 import 某模块」的正向断言与 IR 形状断言。
9. **闭合集合用闭合类型**：符号集 / 码集 / 规则集这类**闭合清单**必须是 enum（需要遍历时
   `deriving (Enumerate)`），消费点按构造子穷尽匹配；名字文本只作为显式 ABI / 展示映射保留在
   该 enum 旁边。禁止用「字符串键 + 手写清单 + check 期一致性门禁」维持集合完整：新增成员
   漏接必须**编译失败**。跨包共享的集合放在能同时被上下游引用的最低层（`compiler-base`），
   上层用派生类型 / 重导出组合。

## 纪律红线

细则见 `.agents/rules/`；下面每条都在对应文件里有完整口径。

- **`main` 只读，所有改动走 PR**：issue 可选（PR-only 改动加 `no-issue` 标签；需要追踪的
  复杂工作再按技能 `vuna-issue` 建/领）；`git fetch origin` → 从 `origin/main` 切
  `<type>/<slug>` 分支；开 PR 前用
  `git rebase -i origin/main` 整理提交；`main` 只接受 **rebase merge**，默认全绿后进合并队列。
  守候 PR 用 `scripts/github/pr.sh open`（默认守候）/ `pr.sh wait`，**不要**手写 `sleep` + `gh pr view` 循环。
  禁止直推 `main` / `master`，禁止对 `main` force push
  （[workflow.md](.agents/rules/workflow.md)、技能 `vuna-pr`）。
- **改动只在副 worktree 进行**：所有源码 / 文档改动都在独立 worktree 内完成（位置由运行时决定，
  用 `git worktree list` 识别），主工作区只用于读取与 `git pull --ff-only`；收尾走
  push 分支 → 开 PR → 合并 → teardown，**不 cherry-pick 回主仓**
  （[workflow.md](.agents/rules/workflow.md)）。
- **大任务拆 phase 用串行 PR**：2 dev 槽、远端写归 orchestrator；有硬代码依赖的 phase 等
  上一层合并进 `main` 再从 `origin/main` 切分支，无依赖的 phase 并行；不要给 PR 建 stack。
  细节见技能 `vuna-phase`。
- **禁止手改 `bootstrap.lock`**：它在发布之后由 `release.yml` 直推 main 前进；发布流程之外
  修复用 `scripts/release/pin-bootstrap.sh [VERSION]`
  （[workflow.md](.agents/rules/workflow.md)）。
- **删除与迁移必须排进版本**：任何「要等一次发布之后才能做」的改动（旧写法删除、双轨清理、
  锚点前进后才能用的语法）都要写两处：`TODO.md` 对应 `## <version>` 的条目（`<version>` 是
  允许版本，该版本发布之后才可以开始做；带 `(#N)`，正文写清删除验收，通常是 `rg` 清零断言），
  以及代码点的 `-- BOOTSTRAP-TODO(<version>): …`。
  **不允许用长期双轨代替删除**：窗口期内新代码不得使用旧写法（lint / `rg` 断言守），实现 PR 与
  删除 PR 分开；正式版发版时 `vuna-release check` 按 `允许版本 < 发布版本` 强制清零，
  预览版不拦截（[release.md §5](docs/reference/process/release.md)）。
- **改完代码跑 `nix develop .#check -c vuna-fmt <改动的文件/目录>`**（或 `nix run .#vuna-fmt -- …`）；
  验证按改动面选，别为自测跑全量
  `nix build` / `checks` 门禁（[verification.md](.agents/rules/verification.md)）。
- **改 `packages/compiler/vunac/` 后先验证「锚点能编译新源码」**（`nix build .#vunac-stage1
  .#vunac-stage2 .#vunac-stage3` 或 CI 的 `checks.bootstrap-selfhost`）；要用的新语法先以旧语法落地 → 发布、锚点前进 → 再用新语法
  （[verification.md](.agents/rules/verification.md)）。
- **探索按场景选工具**：要改的模块整篇 `read`；只引用的用 `vuna-dev map` / `vuna-dev api`，
  **不要 grep**；探索完把结论落盘（技能 `repo-navigation` + [docs.md](.agents/rules/docs.md)）。
- **Monad/Functor 组合**：类型有实例时统一用 `do` / `>>=` / `bind` / `pure` / `fmap` /
  `liftA2` / `ap` / `foldMap` / `mapM`（`pure` 在 `Base.Class.Applicative`，`Base.Class.Monad` 重导出），
  不新增 `pureX` / `bindX` / `andThen` 这类重复入口；例外与长 do 链性能边界见
  [records.md](docs/reference/language/records.md)、[performance.md](docs/reference/tooling/performance.md)「效应行改动的性能预算」。
- **注释与说明文字只写当下**：源码 / 夹具 / 脚本 / 主题页的注释不写阶段编号、里程碑、
  实现史（「旧实现如何」）与未来计划；能靠测试锁行为就不靠注释叙述
  （[comments.md](.agents/rules/comments.md)）。
- **跨后端原语/运行时变更必须两端同步**：新增或修改 `prim_*` / 运行时语义时，按
  **Native →（需要时）发布并 pin 自举锚点 → WASM** 的顺序在同一轮内全部实现并验收；
  不允许只落一个后端再留 TODO（[verification.md](.agents/rules/verification.md)）。
- **提交信息**用 `type(scope): 中文描述`（技能 `vuna-commits`）；一次提交只做一件事，
  PR 是完整交付单元（通常多个提交），别把一件事拆成串行小 PR
  （[workflow.md §3](.agents/rules/workflow.md)）。
- **提交前门禁**：`.githooks/pre-commit` 只对 staged 的 `.vuna` / `.nix` 跑 fmt / lint / nixfmt；
  全仓口径由 CI 的 `vuna-hygiene` 保留兜底。`VUNA_SKIP_HOOKS=1` 可显式跳过；
  `pre-push` 的线性历史与「禁止直推 `main`」规则不变。
- 允许 `git add` / `git commit`；`git checkout` / `git reset` 会丢工作树改动，执行前先确认。

## 高频命令

```console
nix develop .#check -c vunac check --lib --app .   # 包级类型检查（自检）；check <pkg> 只查该包闭包
nix develop .#check -c vuna-fmt <改动文件/目录>    # 格式化；--check 只检查
nix develop .#check -c vuna-toolchain run <pkg> -- ARGS... # 增量 build + 执行入口（透传参数/退出码）
scripts/dev/dev-loop.sh -p toolchain -- fmt --check . # 树内增量循环（改工具/插件；tooling/index.md）
nix develop .#check -c vuna-test --all --only <owner/family> # 按 owner/family 跑 suite（--list 看 id；用 ~/.vuna/test-state）
nix develop .#check -c vuna-test --all --area compiler-frontend --cost fast # 只跑一个 area 影响面（PR 切片同口径）
nix develop .#check -c vuna-test --all --backend wasm # 后端矩阵：只跑 matrix 允许 wasm 的 case
nix build .#vuna --out-link result        # 产品捆绑包（面向用户）；需要固定二进制时才构建
nix build .#vunac-native --out-link result-compiler  # 构建用编译器
nix build .#vunac-stage2 .#vunac-stage3                # 自举链第二、三跳（stage2 == stage3）
scripts/release/pin-bootstrap.sh                        # 把 bootstrap.lock 指到最近一个已发布产物
nix develop .#check -c vuna-toolchain deps prune --dry-run # 只报项目内未引用的包对象（不带 --dry-run 才真删）
                                          # 另有 deps clean 清整族；编译器包状态在 <pkg>/.vuna
nix develop .#check -c vuna-dev verify run --profile pr --changed origin/main --host  # 复现 CI 的 PR 门禁；本地只做改动面验收，stage1 检查需 .#check-native
nix develop .#check-native -c vuna-dev verify run --profile bump     # 本地完整便宜门禁（含 native 自举）
nix run .#vuna-dev -- verify list        # 门禁登记：名字 / kind / cost
nix develop .#check -c vuna-dev verify validate        # 登记表 ↔ 脚本 ↔ 能力名一致性
git config core.hooksPath .githooks       # 启用 pre-commit / pre-push（一次性；default shell 不再自动设）
git switch -c <type>/<slug> origin/main   # 从 main 切分支（副 worktree 内）
gh issue list --search 'status:todo'       # 可开工 issue；流程见技能 vuna-issue
scripts/github/pr.sh open --body-file <file> [--issue N | --no-issue]
                                          # 校验 → push → 建 PR → arm → 守候到终态
scripts/github/pr.sh wait [<pr|branch>]         # 单独守候已有 PR（省略 = 当前分支）
scripts/github/merge-queue.sh status           # 队列位置 / 状态 / ETA
scripts/github/merge-queue.sh sweep            # 给已 arm 且 CLEAN 的 PR 补入队
gh pr merge <n> --rebase                  # 仅 break-glass
git pull --ff-only                        # 主仓同步
scripts/github/github-branch-protection.sh     # 应用 main 的 ruleset（幂等；见技能 vuna-pr）
nix run .#vuna-dev -- map find <Module.name> # 定位符号；另有 map impact / api
```

产品 CLI 的 flag 以 `nix run .#vuna -- help` 为准；编译器 flag 以 `vunac` 的用法文本为准。
完整清单见 [README.md](README.md) 的「工具与自举链」、[tooling.md](docs/reference/tooling/index.md)、
[packages.md](docs/reference/tooling/packages.md)。编译后端用 `compile/pack/run --target native|wasm`。

## 目录速览

三个区域是**目录事实**（`checks/lib/tool-boundary.sh` 断言依赖方向与源码面）：

| 区域 | 含义 | 成员 |
| --- | --- | --- |
| `packages/shared/` | 编译器与工具都直接消费的基础层 | `base` `core` `compiler-base` `ir` `plugin-kit` `vunac-frontend` `vunac-loader` |
| `packages/compiler/` | 编译流水线、驱动与入口（`side=compiler` 的编译器闭包） | `vunac` `vunac-core` `vunac-driver` `vunac-elab` `vunac-lowering` `vunac-native` |
| `packages/tools/` | 插件、产品入口与工具库（`side=tools`，永不进编译器闭包） | `vunac-tool-api` `fmt` `lint` `lsp` `repl` `cost` `test` `toolchain` `toolkit-core` `toolkit-semantic` `dev` `cli` `json` `obs` `target-wasm` `release` |

方向：`shared` 只依赖 `shared`；`compiler` 依赖 `shared ∪ compiler`；`tools` 依赖 `shared ∪ tools`。
`tools` 的源码只经 `Vunac.Tool.*` 投影使用编译器内部（`vunac-tool-api` 是桥、`dev` 是仓库调试，
两者除外）。CI 的 `side` 直接取包目录：`packages/tools/` = tools，其余 = compiler。

`packages/compiler/vunac/` = 薄入口（`app/Main.vuna` + debug 入口，无 lib 导出，**进编译器闭包**）；
`packages/compiler/vunac-driver/` = 编译器驱动 / 构建缓存 / CLI（`Vunac.Driver.*`，**进编译器闭包**）；
`packages/shared/vunac-frontend/` = 词法 / 语法 / TOML / manifest / 包图；`packages/compiler/vunac-core/` =
Core 项与求值；`packages/shared/vunac-loader/` = 模块图 / 名字解析 / flatten；`packages/compiler/vunac-elab/` =
双向精化；`packages/compiler/vunac-lowering/` = Core → IR；这些包与编译器驱动一起**进编译器闭包**。
`packages/shared/compiler-base/` =
编译器与 IR 共用的最低层（`Vunac.Base.*`：位置 / 诊断 / 编码原语 / 摘要 / 落盘 / 内建符号表，
`Vunac.Builtin` 名字表，**进编译器闭包**）；
`packages/shared/ir/` = 擦除后 IR 库 `vuna-ir`（`Vuna.Ir.*`：形状 / SCC / 运行时契约 / 校验 / 表示 / 变换 / **跨进程 codec**，
**进编译器闭包**；编译器与后端插件都依赖它）；`packages/compiler/vunac-native/` = native 后端（`Vuna.Target.Native.*`，**进编译器闭包**：
`--target native` 在进程内完成，不再有单独的后端插件）；`packages/tools/target-wasm/` = wasm 后端插件
（`Vuna.Target.Wasm.*`，**不进编译器闭包**：编译器按 `--target wasm` 把 IR 编码后起子进程，
见 [cli.md](docs/reference/tooling/cli.md)「后端插件协议」）；`packages/tools/vunac-tool-api/` = 工具侧编译器投影 `Vunac.Tool.*`（唯一允许工具包 import
驱动 / 精化的包，**不进编译器闭包**）；`packages/tools/dev/` = 开发/维护插件
（二进制 `vuna-dev`，提供 `vuna-dev …`；测试账本 / obs / 错误码文档 / IR dump / `verify` 门禁执行，**不进编译器闭包**）；`packages/shared/core/` =
语言内建层 `core`（源码 `lib/Core.vuna`，构建期生成编译器内嵌的
`Vunac.Builtin.CoreState` 与工具侧的 `Vuna.Toolkit.CoreSurface`（导出表 + fixity；都是
构建输出、不入库）；CoreState **进编译器闭包**）；`packages/shared/base/` =
标准库 `vuna-base`（`Base.*`，**进编译器闭包**；跨包可见全部 `Base.*` 模块，
门面 `Base` / `Base.Data` / `Base.Class` / `Base.Container` / `Base.Effect(.Core/.Pure)`
是推荐入口，需要时显式 `import Base`）；`packages/tools/obs/` = 应用面观测库 `vuna-obs`（模块 `Obs`，生态包，
**不进编译器闭包**，显式依赖后使用）；`packages/tools/test/` = 测试引擎通用层 `vuna-test`（模块 `Test.*`：Case / Expect /
Host / Schedule / Engine / Report / Bundle / Project / Property，lib 只依赖 base；`test` 命令在 `app/`（用 `[app-dependencies]`）；**不进编译器闭包**）；`packages/tools/cli/` = 入口包 `vuna`（`Vuna.Cli` / `Vuna.Cli.Discover`，只做发现与路由；**不进编译器闭包**）；
`packages/tools/toolkit-core/` = 工具链共享库 `vuna-toolkit-core`（SourceScan/FixityCache/Changed/EffectExec/Cli 参数）；
`packages/tools/toolkit-semantic/` = `vuna-toolkit-semantic`（Index/Interp/TypeRender）；
`packages/tools/json/` = `vuna-json`（Json + Frame/Rpc/Server）；`packages/tools/{fmt,lint,lsp,repl}/` = 对应命令插件（`vuna-{fmt,lint,lsp,repl}`）；
`packages/tools/toolchain/` = 产品工具链实现与命令接线表（二进制 `vuna-toolchain`）；
`packages/shared/plugin-kit/` = 命令面数据模型、纯参数解析与 describe 协议（编译器与产品入口共用，只依赖 base）；
`packages/compiler/vunac/app/Main.vuna` 同时是 `vunac` 插件入口（与自举 stage-1 同一产物，`--vuna-describe` 供入口收集命令面）；
`bootstrap.lock`（仓库根）= 自举锚点：上一版发布产物（`vunac-<version>-x86_64-linux.tar.zst`）的
版本 / 地址 / sha256，nix 解包后当 stage 0；`wasm-host/` = wasm 产物的
WASI preview1 宿主（Node / 浏览器共用）与 Node loader；`checks/` = 门禁登记（`specs/`）、
入口脚本（POSIX sh）、共享实现（`lib/`）与基线（`data/`）与测试账本（`ledger/`：`features.toml`、`costs.baseline` 等全局名单）；
各包 `tests/` = 夹具与 `vuna test` 单元测试；family manifest 在
`tests/cases/<family>/case.toml`（case 在其 `family/<case>/`）；`bench/`（仓库根）= 生成程序与编译器基准；
`.agents/` = AI 规则与技能；`vscode/` = VSCode 扩展（高亮 + LSP +
lint/fmt/check/build，`dist/` 提交）；`nix/` = flake 的构建图（入口 `nix/outputs.nix`；导出面在 `flake.nix`，
自举闭包断言在 `checks/{data,lib}`），仓库脚本不在这里（门禁在 `checks/`，开发工具在
`scripts/dev/`）；`docs/` = 分层文档。

## 文档导航

- 现状地图与验证矩阵：[`docs/architecture.md`](docs/architecture.md)（含边界：不变量与非目标）
- 已决取舍：[`docs/decisions.md`](docs/decisions.md)
- 文档 / 代码所有权：[`docs/OWNERS.md`](docs/OWNERS.md)
- 参考页域索引：[`docs/reference/README.md`](docs/reference/README.md)
  - 语言 / 类型 / 效应：[`docs/reference/language/`](docs/reference/language/index.md)
  - 编译器 / IR / 自举：[`docs/reference/compiler/`](docs/reference/compiler/index.md)
  - 后端：[`docs/reference/backends/`](docs/reference/backends/index.md)
  - 工具链 / 测试 / 观测 / 性能：[`docs/reference/tooling/`](docs/reference/tooling/index.md)
  - 流程 / GitHub：[`docs/reference/process/`](docs/reference/process/index.md)
- 人类贡献入口：[`CONTRIBUTING.md`](CONTRIBUTING.md)
- AI 规则与技能：[`.agents/README.md`](.agents/README.md)（规则 `rules/`、技能 `skills/`）
- 未关闭项：[GitHub issues](https://github.com/vuna-lang/vuna/issues)（唯一清单，只含开放项、带证据；文档引用写 `gh#N`）

> 文档分层规则：`README.md` 只保留定位/上手/目录/硬约束/导航；细节在 `docs/reference/` 的域目录；
> 已决取舍在 `docs/decisions.md`；历史在 git 历史；未关闭项开 issue 跟踪。

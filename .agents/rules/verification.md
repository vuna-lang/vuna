# 验证：本地口径与 CI 口径

**本地只跑便宜且相关的检查；CI 口径留给合并前 / Lead / CI。** 汇报时必须写清「跑过什么、
没跑什么」，没跑完不是通过。

## 本地口径

```console
nix run .#vuna -- check --lib --app .                        # 自检（DT 单路径）
nix run .#vuna -- check <pkg>                    # 只查该包入口 import 闭包
nix run .#vuna -- fmt <改动的文件/目录>           # 代码改动后必跑
nix develop .#check -c vuna-test --all --only <owner/family>   # 按 owner/family 跑原生 suite（--list 看 id）
```

- 默认用 `nix run .#vuna -- <subcommand>`：按当前 worktree 的源码构建，永远对应当前代码。
- 需要固定二进制（反复调用、传给脚本、性能读数）时先 `nix build .#vuna --out-link result`
  （缓存命中约 10–15s），再用 `./result/bin/vuna`；`result` 是共享 out-link，可能指向别的
  产物（例如 `vuna-wasm-browser-smoke`）或旧二进制，用之前确认刚构建过。
- **改完源码要验证 `nix build` 真的重建了**：机器级 eval cache 会在副 worktree / 未提交
  改动下返回旧求值（`Output paths:` 里是同一个 store 路径、也没有 `building ...` 行）。
  加 `--option eval-cache false`；判据是产物里能看到刚加的字符串（或 store 路径变了）。
- **新文件先 `git add`**：`nix run .#vuna` 的源码树只含 git 已跟踪文件；新增 `.vuna` /
  夹具没进 index 时，loader 报 `LD_ModuleNotFound`（模块确实不存在于构建输入），看到的
  也仍是旧文件集。新增文件后先 `git add` 再跑验证。
- **后端产物不缓存**：`pack --target <t>` 每次重跑都重新做 codegen；wasm 走
  `vuna-target-wasm` 插件进程，native 在编译器进程内。改
  `packages/compiler/vunac-native/lib/Vuna/Target/Native/` / `packages/tools/target-wasm/` 后直接
  重跑即可确认 `runtime.s` / `.wat` 这类文本真的变了；`vuna test` 每个 case 自带
  独立 store，是可靠口径。
- 测试别为验证一处改动跑全量：先 `--only <owner/family>`，必要时再 `--filter PAT`。
- **PR 前不跑本地全集**：完整门禁交给 `scripts/github/pr.sh open` 之后的 CI（`verify`
  工作流）；本地只跑到「自检 + fmt + 受影响 family」为止。只有 CI 排队不可用、CI 自身故障，
  或要单独排查某个检查时，才在本地跑 `vuna-dev verify run` 的全集。
- **长跑命令把输出重定向到文件**，不要接 `| tail -n`：`tail` 要等 EOF 才输出，进度与
  中途失败都会被吞掉，长跑时无法判断是卡住还是在推进。用
  `CMD > /tmp/opencode/<name>.log 2>&1`（后台）或 `CMD 2>&1 | tee <log>`；看进度读日志末尾 /
  mtime。
- 只有纯 `Int`/`String`/`Bool` 的夹具能走核心求值（进程内 interp 阶段）；`main : Eff [] a` 走
  `compile`/`pack` + 运行产物。

## 按改动面选验证

完整矩阵在 [`docs/architecture.md`](../../docs/architecture.md) 的「改一处 → 跑什么」，
按其所在链路选 case（--list 看 owner/family/id）。常用对应关系：

| 你改了什么 | 至少跑 |
| --- | --- |
| `packages/tools/cli/`（工具链）/ `docs`/`nix` | 相关 family + `vunac check --lib --app .` |
| `packages/shared/base/`（含效应 monad、`dbgShow`/`assert`） | `--only dt` / `dt_base` / `dt_err` + `vunac check --lib --app .` |
| `packages/compiler/vunac*/`（语法 / 类型 / 精化 / 擦除 / 后端） | 相关 family + `vunac check --lib --app .`；合并前 `checks.bootstrap-selfhost` |
| codegen / 运行时 / `#line` / 观测 | 相关 family + `checks.vuna-obs-*` + `vunac check --lib --app .` |
| CLI（`run`/`test`/REPL/LSP） | `--only cli/steps_native/14_cli` 这类具体 case（`42_repl` / `47_*` / `48_run_cmd` / `49_repl_debug` / `54_*` 同理）+ `vuna-test packages/tools/lsp --only lsp/` |

## 硬门禁（改到相关面时必须确认）

- **自举锚点**：改编译器闭包后先确认「锚点能编译新源码」——本地 `nix build .#vunac-native`
  或 `checks.bootstrap-selfhost`（stage2 == stage3）；要用的新语法先以旧语法落地 → 发布、锚点
  前进 → 再用新语法。
- **隐藏效果守卫**：`sh checks/lib/eff-boundary.sh`（基线 `checks/data/eff-boundary.allowlist` 为空，
  只允许减少、不允许新增）；编译器/工具链不得用 `runPure` 在纯签名里隐藏 Eff 执行。
- **格式化**：`vuna-fmt --check <PATH>`；省略 PATH 时扫 workspace 各包 `lib/app/test`
  （`tests/cases/` 夹具跳过）。
- **包方向**：包间依赖由各包 `vuna.toml` 的 `[dependencies]`、包内方向由 `[layers]` 声明，loader 在
  `vunac check --lib --app .` 时强制（越层报 `LD_LayerViolation`）；`checks.ir-boundary` 只留正向断言
  与 IR 形状断言。
- **编译器闭包边界**：锚点只含 compiler 包入口闭包；工具链（整个 `packages/tools/`）不进编译器闭包，
  黑名单见 `nix/bootstrap/forbidden.txt`。

## 跨后端变更（原语 / 运行时）

- **顺序**：Native →（需要时）发布并 pin 自举锚点（`scripts/release/pin-bootstrap.sh`，独立
  `chore(bootstrap)`；命令见 [bootstrap.md](../../docs/reference/compiler/bootstrap.md)）→ WASM；
  两端在同一轮内验收。
- **验收**：native / wasm 各自的 effect/run 章节 + 对拍；只落一个后端不算完成。
- 原语登记点：`Base/Intrinsics.vuna`、`Ir/RuntimeContract.vuna`、`Wasm/Runtime.vuna`
  （`rtImplOf`）、`Native/Runtime.vuna`（`nativeRtTarget` / `nativeRtValueArity`）。

## CI 口径（PR）

完整 PR 门禁由 CI 在开 PR 后执行；本地开发**不要求**先跑 `profile pr`，只做改动面必要的验收
（fmt / lint / 编译面自检 / 目标 suite）。需要预览或复现 CI 时：

```console
nix run .#vuna-dev -- verify plan --profile pr --changed origin/main  # 预览 CI 会选的增量检查（只读）
nix develop .#check -c vuna-dev verify run --profile pr --changed origin/main  # 复现 CI 的 PR 门禁
nix develop .#check-native -c vuna-dev verify run --profile bump               # 完整门禁（全部登记项 + bootstrap-selfhost，本地完整验收用）
nix develop .#check -c vuna-test --all             # 全量 suite（本地 runner）
nix run .#vuna-dev -- verify list    # 查看登记与分组
```

- 本地验收按改动面选（[`docs/architecture.md`](../../docs/architecture.md) 的「改一处 → 跑什么」）；
  **不要用全量 PR 门禁代替 CI**，也不要为自测跑全量 `nix build` / `checks`。

- GitHub 上 PR 的**必需检查是 `verify / gate`**；`gates` 按 `type` 与 `--changed` 的包图
  自动选择检查（计划里的完整 gate / e2e 由 `suite` matrix 按 shard 并行，
  `verify / gate` 收齐结论），展示标签由 `pr-triage` 维护（技能 `vuna-pr`）。
- 需要强制整组时用 `--profile main` / `--profile bump`（或 `gh workflow run verify.yml --ref <branch>`），
  没有 profile 标签；`backends` / `native` 不进 PR 门禁——wasm 矩阵在合并队列与 bump 跑，
  native conformance 只在 bump（本地用 `nix develop .#check -c vuna-dev verify run --check vuna-tests-wasm` /
  `nix run .#vuna-dev -- verify run --check vuna-native-conformance` 单跑）。
- 清单、分组与选择规则见
  [`docs/reference/tooling/testing-gates.md`](../../docs/reference/tooling/testing-gates.md) 与
  [`docs/reference/process/github.md`](../../docs/reference/process/github.md)。
- PR 跑 `pr`；push 到 `main` 跑 `main`（全部 `fast` + `standard`）；完整门禁是 bump
  （`release/*` 的 PR 用 `--profile bump`，在本版 stage2 上跑全部登记项）。
- 性能问题不要用 CI 全量做定位——按技能 `perf-debug` 的增长率规程走。

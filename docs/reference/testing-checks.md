# 测试门禁与基准（checks runner / 后端自举 / 本地开发）

本页是 [testing.md](testing.md) 的另一半：那里讲 suite 与 corpus（用例怎么发现、怎么写、
怎么分类），这里讲**门禁怎么跑**——`checks/registry.toml` 的登记与各 check 的语义、
native 自举 conformance、本地开发、手动性能基准，以及 effect 测试的执行。

## 门禁登记与 runner

`checks/registry.toml` 是唯一登记：名字、脚本（`checks/<script>`）、门禁分组、需要的环境能力。
CI 与本地都用 `devShells.check` / `check-native` 里的 `vuna-dev checks run` 执行脚本；Nix 只
提供工具链、`vunac-lib` 包状态与产品产物，不再为 check 建派生。每个 check 的唯一
覆盖理由记录在 `checks/data/check-ledger.tsv`，`nix/build/outputs.nix` 在求值期校验
「非 shard check ↔ 账本」一一对应。

门禁分组在 `checks/groups.nix`（从 registry 派生），PR 增量计划在
`checks/registry.toml` 的 `[plan]`；`vuna-dev checks plan` 只做计划，执行走
`nix develop .#check -c vuna-dev checks run`。`.github/workflows/gates.yml` 负责 PR /
merge_group（`prepare` 建一次工具链，`pr` 与 `suite` 并行），`ci.yml` 只跑 main push /
定时 / 手动的固定分组；`_check.yml` 是共用的 setup → 运行 → 汇总流程：

| group | 内容 | 何时跑 |
| --- | --- | --- |
| `pr` | `vuna-fmt` / `vuna-lint` / `vuna-typecheck` / `vuna-test-ledger` / `vuna-doc-coverage` | main push（`ci.yml`）、所有 PR / merge_group（`gates.yml`；`pr / run`）；CI 已在 `devShells.check` 里用 `vuna-dev checks run --group pr`，不建 `checks.*` 派生 |
| `gate` | `vuna-tests-gate`（完整 fast+integration）+ `vuna-tests-pkg-shard-0..3` | 本地全量；CI main push 另用 `gate-shard-*` 与 `pkg-shard-*` |
| `slices` | 7 个 `vuna-tests-*` area 切片 | 合并队列按本次 diff 的 area 选，作为独立 matrix job；本地 `vuna-dev checks run --group slices` |
| `smoke` | 7 个 `vuna-tests-smoke-*` e2e 小批 | PR / 合并队列按 area 选；本地 `vuna-dev checks run --group smoke` |
| `deep` | `pr` + 全部便宜门禁（静态 / 诊断 / 增长 / obs / metrics / 后端产物与自举基线 / `seed-selfhost`）+ `vuna-tests-verify`（纯 case 的 interp / compile 对拍，较慢） | nightly、手动、`deep` 标签 |
| `suite` | `vuna-tests-gate` + `vuna-tests-pkg-shard-0..3` + `vuna-tests-e2e` + `vuna-jitter`（未分片） | 本地全量；CI 定时/手动改跑下面 3 组分片 |
| `gate-shard-0..3` | `vuna-tests-gate-shard-i`（`--shard i/4`） | CI main push / nightly / 手动；PR 与合并队列不跑 |
| `e2e-shard-0..7` | `vuna-tests-e2e-shard-i`（`--shard i/8`） | CI nightly / 手动；PR 与合并队列不跑 |
| `pkg-shard-0..3` | `vuna-tests-pkg-shard-i`（各包 `vuna test --pkg-tests-only --shard i/4`） | CI main push / nightly / 手动 |
| `backends` | `vuna-tests-wasm` + `vuna-tests-native` | CI nightly / 手动；`area:codegen-native` 在合并队列只跑 `vuna-tests-native` |
| `native` | `vuna-native-conformance`（package：selfhost + parity + corpus） | CI nightly / 手动；本地 `nix run .#ci -- native`；合并队列按 native area 跑窄档 `vuna-native-conformance-pr`（selfhost + parity） |
| `browser` | `vuna-wasm-browser-smoke`（package） | nightly、手动、`browser` 标签 |

每条 check 还有 `tier`（`fast` / `smoke` / `area` / `nightly`），供
`vuna-dev checks plan --profile` 裁剪：

- `--profile pr`：`fast` + `smoke`；
- `--profile merge`：`fast` + `smoke` + 本次 diff 命中的 `area`；
- `--profile nightly`：全部。

完整 gate / e2e / growth / native / backends / browser / verify 都是 `nightly` tier，只由 main push
与定时任务实跑；PR 与合并队列不再跑它们。纯 `.out` case 在 PR / main push 默认只解释；
`vuna-tests-verify` 在 nightly / 发布前把 interp 与 compile+run 全量对拍。

`vuna-jitter` 只在 nightly / 手动的 `suite` 组跑：读 `test/suite/costs.baseline` 的 top 20
慢 case，`--repeat 5 --seed 1` 重跑，把 `jitter:` 行（runs / min / max / spread / flips）
写进构建日志与 `$OUT/jitter.tsv`；不进 PR 门禁。

CI 里除 `native` / `browser`（package，构建即运行）外，各组都由 `devShells.check` 里的
`vuna-dev checks run` 执行；`deep` 用 `devShells.check-native`（需要 `VUNA_ALT_NATIVE`）。

CI 的 `ci.yml` 把 gate 拆成 4 个、e2e 拆成 8 个、包内测试拆成 4 个 matrix job：每个 shard 是一个独立 job
（`VUNA_TEST_SHARD=i/4`），所有 job 共用同一份 `nix-deps-<os>-` store cache（只含跨 commit
稳定的第三方工具闭包，键取 `flake.lock` + 工具集定义）；写入者只有 main push 的 `pr` job 与
定时 / 手动的 `deep` job，分片一律只读（同键并发 save 会互相覆盖）。分片是**完整 case
集合的划分**而不是采样：`--shard i/N` 在 runner 内按耗时均分，每片仍执行自己那部分全部
case；gate / e2e 每片带 `VUNA_TEST_MIN_CASES` 下限（150 / 6）挡住分片过滤后骤降。包内测试
独立成 4 个 `pkg-tests` shard job（`--pkg-tests-only --shard i/4`），不随 suite shard 重复。

gate / e2e 分片、area 切片与 smoke 都走同一个 suite 执行器（`Test.Engine` 进程内 LPT
分桶）；`vuna-tests-wasm` / `vuna-tests-native` 只是加 `--backend` 过滤，不再有引擎切换。

e2e 分片不在沙箱里重跑 `vuna check` 预热：`vunaCheck` 的 `pkgState` 把 `vunac-lib`
的包状态（base / compiler-base / ir / target-ocaml 的接口闭包）拷进本片的私有
`VUNA_PKG_STATE`，与 stage-1 共用同一个 `cache-tag` 命名空间，只付一次拷贝。

PR 的必需检查是 `pr / run` 与 `gates / run`。`pr`、suite matrix（area 切片 / smoke）与
`gates` 汇总都在 `devShells.check` 里用 `vuna-dev checks run` 执行；native 自举窄档在
`check-native` 里由 runner 执行；`native` / `browser` package 组仍走 Nix 派生。
`gates.yml` 的 `labels` / `plan` 从 PR 的 `type:*` + `pkg:*` / `area:*` 计算检查子集；PR 用
`--profile pr`（fast + smoke），`merge_group` 用 `--profile merge`（再加 area 切片），
完整 gate / e2e / growth 不再进入 PR 或队列。`pkg:*` / `area:*` 只由改动路径派生，关联
issue 的包/area 标签不参与（issue 的 area 是问题面，不是本次改动面），需要扩大范围时
手动给 PR 加 `area:*`。`checks plan --matrix` 把重件切成 matrix：命中的 area 切片、
smoke 与 native 窄档各自一个 job，计划里剩下的轻量检查（static / diag / single-pass …）
合成一个 `core` 项与它们并行；`plan` 生成 matrix 后自校验「计划里每项都进了 matrix」，
漏项直接失败。`gates / run` 不再跑检查，只聚合各 matrix 项与前置 job 的结论，作为
required check 的名字保持不变。`deep` / `suite` / `browser` 标签仍可手动强制整组
（加标签后 `gh workflow run gates.yml --ref <branch>`）。

拆成 `labels`（纯 gh 读，不装 Nix）与 `plan`（`needs: build`）两段是为了让
`nix run .#vuna-dev` 命中缓存：它的 drvPath 随源码变化，新 commit 只有在 `build`
推完工具链之后才可 substitute，否则每个 commit 都要在计划阶段现编整条链条
（约 2 分钟，实测 plan 步 120–123 s）。

PR 计划的增删只改 `checks/registry.toml` 的 `[plan]`；`vuna-dev checks validate` 校验 area 词表、
引用与 fallback 的一致性。

**改 native / IR 就走 native 门禁**：`area:codegen-native`
（`packages/vunac/app/Vuna/Target/Native/`）与 `area:ir` 的计划里带
`vuna-native-conformance-pr` 与 `vuna-tests-native`，PR 上就会跑
「逐成员 native 编译器 `check` + `pure_cross` 三端对拍」与 native 后端矩阵；`codegen-native`
另带 `vuna-native-surface` / `-artifact` / `-codegen-growth` / `-codegen-budget`。
native 窄档由 `checks plan --matrix` 放进 PR 的 matrix 并行，不和 growth / 静态检查串在汇总 job。
完整 `--scope all`（含 900+ 夹具的 `corpus`）留在 `native` 组，定时 / 手动跑；本地一次性
跑全轮用 `nix run .#ci -- native`（见 [github-workflow.md](github-workflow.md)）。

### PR 的 area 切片

每个切片是一个独立 check，PR / 合并队列只跑本次 diff 命中的那些。
用例侧的影响面在包 manifest 的 `[test.family.<name>] areas` 与 `*.steps` 的 `# areas:` 里
声明（语义与 `--area` 见 [testing.md](testing.md)「影响面（area）与 PR 切片」）：

| 切片 | area | tier | backend |
| --- | --- | --- | --- |
| `vuna-tests-frontend` | `compiler-frontend` | fast+integration | ocaml |
| `vuna-tests-frontend-syntax` | `compiler-frontend-syntax` | fast+integration | ocaml |
| `vuna-tests-frontend-load` | `compiler-frontend-load` | fast+integration | ocaml |
| `vuna-tests-core-0` / `-1` | `compiler-core` | fast+integration | ocaml |
| `vuna-tests-ir` | `ir` | fast+integration | ocaml |
| `vuna-tests-ocaml` | `codegen-ocaml` | fast+integration | ocaml |
| `vuna-tests-runtime` | `runtime` | fast+integration | ocaml |
| `vuna-tests-base` | `base` | fast+integration | ocaml |
| `vuna-tests-toolchain` | `toolchain` | fast+integration | ocaml |

前端按 source 子系统拆成两个窄切片：`Parser` / `Lexer` / `Ast` / `Cst` / `Reserved`
等只跑 `compiler-frontend-syntax`（表面语法 / 解析 / 模式 / 字面量为主的夹具）；
`Frontend/Packages`、`Manifest` / `Toml`、`Macro` 跑 `compiler-frontend-load`
（包加载 / 名字解析 / manifest / 宏）；`Frontend/Canonical` 与未知前端文件仍落到
完整的 `compiler-frontend`（763 case）兜底。
子切片由 `test/corpus/*/areas.tsv` 的逐夹具 area 覆盖产生（见 testing.md），
`--area` 仍是 OR 语义；多个前端文件同时改动时计划会取并集。

`compiler-core` 是全仓最大的单片（956 case，runner 上约 250 s），按耗时均分成两片并行
（`--shard i/2` 是划分不是采样，覆盖不变），单片墙钟减半。包内测试不随切片走：
它们统一由 `vuna-tests-pkg-shard-0..3`（`--pkg-tests-only --shard i/4`，划分不是采样）跑完，不按 area 重复。

切片下限来自 `checks/data/area-counts.json`（`nix/tools/test-inventory.sh --write` 生成），`registry.toml` 的 `VUNA_TEST_MIN_CASES` 同源同步。每个切片还有一条独立的 `vuna-tests-smoke-<切片>`：按 `checks/data/smoke-cases.tsv`
（`area<TAB>case-id`）挑 10–15 个 e2e case，限时 60s/案，PR 命中 area 时与切片并行跑。
账本行数就是 `VUNA_TEST_MIN_CASES` 下限，case 改名 / 删除会直接失败；完整 e2e 仍在
nightly 的 `suite` 组。本机实测（冷 store，4 核）各 smoke 的 warmup+case 墙钟：frontend
40s、core 25s、ir 28s、ocaml 28s、base 35s、runtime 24s、toolchain 41s。

选择是**风险定向**的：它回答「这类改动最可能被哪些用例抓到」，不是严格依赖图（严格依赖会
让前端改动命中所有夹具）。完整覆盖由 nightly 的 `suite` 组（gate + e2e）兜底；切片保留
`minCases` 下限，过滤后 case 数骤降直接失败。`codegen-wasm` / `codegen-native` 不进 PR
切片（PR 计划里不按这两个 area 选检查；nightly 的 `backends` 组跑完整矩阵），它们的 area
标签只服务本地 `--area` 局部筛选。

**合并队列与 main 基线**：auto-merge 负责 arm，`merge-queue-sweep.yml` 在 required checks
变绿后补一次 enqueue（GitHub 回归 community#209348）；队列在最新 main + 队前 PR 的组合 head
上重跑 `pr / run` 与 `gates / run`：`gates` 的 matrix 跑命中的 area 切片 + `core`
轻量项 + 命中的 native 窄档，`pr / run` 另跑 fmt / lint / 自检；`gates / run` 只聚合
结论，绿后 rebase 落 main。
main push 仍跑完整 gate 作为合并后兜底，定时 `suite` 继续覆盖 e2e。
`AUTOMERGE_TOKEN` 仍用于人工 / break-glass 推送触发 push 门禁。

每组有独立的 Nix store cache 前缀（`nix-<group>-<os>-<sha>`），只恢复自己组（冷启动回退
`deep` → `pr`），只在 main push 与定时 / 手动 dispatch 上写；`purge-created: 0` 让每组只留一代。
缓存内容是工具链与依赖闭包；check 不再是派生，runner 每次实跑脚本，所以没有 check 级
substitute。restore / save 是独立 action，门禁失败也照常保存。

`_check.yml` 的 `jobs` 是**本 job 内同时跑几个 check**（`vuna-dev checks run --jobs`），
由 `gates.yml` 的 matrix 每项自己带：area 切片 / smoke 各 `1`，合成后的 `core` 项 `4`。
单个 check 内部的 suite 并发是另一套旋钮：`checks/vuna-tests.sh` 自己取
`VUNA_TEST_JOBS` > `NIX_BUILD_CORES` > 1，与 workflow 无关。

`prewarm: true` 的 job（`pr` / shard / `pkg-shard` / 切片 / smoke）先按 4 并发预热工具链；
汇总的 `core` 项不预热——它的检查大多是静态 / growth，纯文档 / CI 改动不该为整条链付
完整预热。

### 门禁关键路径读数

merge 队列上的实测（GitHub ubuntu-latest，2026-12）对比：

| 阶段 | 拆分前 | 现在 |
| --- | --- | --- |
| `labels`（原 `detect` 的标签计算） | 139 s（含 plan） | 10 s |
| `build`（工具链，缓存命中） | 26 s | 29 s |
| `plan`（`checks plan`） | 同上 139 s 内 | 26 s |
| `suite` 最慢片 | 284 s（`compiler-core` 单片 252 s） | 165 s（`core-0` 155 s / `core-1` 165 s） |
| `gates`（汇总） | 94 s（串在 suite 后跑 9 个检查） | 4 s（只聚合） |
| **关键路径合计** | **555 s** | **~271 s** |

上表是「命中 area 切片」的重改动（`merge_group`）口径。纯 CI / 文档改动没有切片，
matrix 只有 `core` 一项，整次 run 实测 101 s（`labels` 7 s / `build` 28 s / `plan` 24 s /
`core` 24 s / `gates` 2 s）。

`labels` 与 `plan` 现在折在 `build` 的同一个 runner 里（`_build.yml` 的 `plan: true`）：
标签在 checkout 后、装 Nix 前算，计划在 prewarm 后直接复用本 job 的工具链，不再单独
占两个 job 的 setup 与 plan 墙钟。main push 的 `pkg-tests` 是 4 个 shard job
（`--pkg-tests-only --shard i/4`），单片墙钟约为原来的四分之一。

根因与改法：

* `detect` 曾是「一个装 Nix 的 job 里既算标签又算计划」；它用裸 `install-nix-action`，
  没有 vuna-lang substituter，而 `vuna-dev` 的 drvPath 随源码变化——于是每次 push 都在
  runner 上现编 19 个派生（120–123 s）。拆成 `labels`（纯 git/gh，不装 Nix）→
  `build`（无条件建并推缓存）→ `plan`（`needs: build`，命中即秒级，日志可见
  `-vuna-dev-0.1.0 from vuna-lang.cachix.org`）。
* `gates / run` 曾把 9 个轻量检查（static / diag / single-pass / nix-fmt / inventory /
  context-budget / seed-selfhost / wasm-browser / iface-selftest）串在 suite 之后跑
  （62–94 s）。现在它们是 matrix 里的一个 `core` 项，与切片同批并行；`gates / run`
  用 `setup: false` 只做 precondition 聚合，required check 名字不变。
* `vuna test` 的包内 case 曾在判 `main` 类别时精化一次、产码时再加载精化一次。现在
  `dtEvalTestEntry` 一次精化同时给出类别 / 纯值与装配好的整包（`PreparedTestEntry`），
  `Eff` case 的 codegen 直接复用（`compilePreparedTestEntry`），同一入口只加载、只精化一次。
* 同一执行桶的包内 case 共用 `.vuna-build` 编译目录：公共闭包只编一次，每个 case 只有
  入口单元 `Main.ml` 变化，`build.sh` 按内容哈希跳过其余单元。

`compiler-core` 是全仓最大单片，按 `--shard i/2` 拆两片（覆盖不变：两片并为 956）。
单片墙钟 252 s → 155/165 s；没有精确对半是因为两片在同一次 run 的并发窗口里互相争核，
不是分片不均（按 `test/suite/costs.baseline` 权重两片是 654 s vs 652 s）。

每个 check 的脚本墙钟在构建日志里打一行 `=== check-timing name=<name> ms=<n>`（`mkCheck`
在调脚本前后取时间），suite 另有 `=== suite-timing`；`_check.yml` 的「门禁耗时读数」步把
两类行写进 step summary，`=== suite-costs` 的逐 case 大表只留在步骤日志。`预热工具链`
也把自己的耗时写成 `=== prewarm ms=<n>`。这样不开构建日志也能看到每个 check 的实际成本。

保存前还有一个 `Drop builder lock files` 步：Nix 在 store 里留下 `<out>.lock`
（root 0600），非 root 的 tar 读不动会让整次保存失败。

语义项：

- `seed-native-selfhost`：`seed-native` → stage0 → stage1 → stage2 的 native fixed point、TCB、allowlist、滞后报告；
- `seed-selfhost`：seed→stage0→stage1→stage2 逐字节一致、TCB 黑名单、seed 完整 allowlist、闭包数量、增量构建、
  行为抽查与 seed 滞后报告（不阻塞；改动 seed 闭包的 PR 由流程要求两个种子滞后都为 0）；
- `vuna-tests-wasm` / `vuna-tests-native`：各包 suite 在 `--backend wasm|native` 下跑
  `fast integration`，只覆盖 matrix 允许该目标的 case（`pure-cross` + 对应 `effect-*`）；
  wasm 的执行宿主是 Node/V8（`wasm-host/run.mjs`），即「浏览器可跑面」的行为门禁。
  `test/suite/wasm-allow-fail.txt` 是允许失败清单（当前为空），命中且失败按 `allow` 计
  （不算 skip，`--strict-skips` 不抓），见 [wasm.md](wasm.md) §8.5。
  ocaml 的完整门禁仍由 `vuna-tests-gate` 逐份调用各包 suite 承担。
- `vuna-static`：结构守卫（诊断码 / IR 边界 / 进程绑定岛 / 隐藏效果 / 对象库域名 / **suite 清单**）——
  family 配置随包 manifest（`[test.family.*]`），`test/ledger.toml` 必须给出 `[min_cases]`，且每个 family
  带 `owner` 与正的 `min_cases`。对象库域名与 `checks/data/store-domains.txt` 比对（见
  [cache.md](cache.md)「域与准入」），扫描为空同样失败。
- `vuna-lint`：`closed-adt-catch-all` 在 `recommended` 里，`--max-warnings 0` 已经覆盖；
  「它必须留在 recommended」的收口断言由 `packages/toolchain/test/Typed/ClosedAdtCatchAll.vuna`
  承担（toolchain 切片包含 `packages/toolchain`），不再对整个 workspace 跑第二遍 `--select`。
- `vuna-wasm-browser`：产物在**默认 wasm 特性**下必须 validate 通过——纯程序、内建宿主效应、
  宿主效应 + 用户 handler 三种形态都走显式效应机器，不含 `cont` / `$eff`，**都不需要 stack
  switching**（门禁按 `--features=-stack-switching` validate 三份产物）。Chromium 实跑那一档
  也跑 `mixed` 产物并期望 `done4`。默认不跑浏览器（保持 `checks` 门禁 秒级）。
- `vuna-wasm-browser-smoke`（**package，不在 `checks` 门禁 里**）：用 Playwright 驱动
  `pkgs.playwright-driver` 的 chromium（revision 与 `pkgs.playwright` 对齐，约 356 MB）做
  headless 实跑，跑法与本地一致：
  ```console
  nix build .#vuna-wasm-browser-smoke
  ```
  注意构建里必须给可写的 `HOME` / `XDG_*`：浏览器崩溃上报器（crashpad）没有 database 目录会
  `SIGTRAP`。本地单跑一条产物：
  ```console
  VUNA_PLAYWRIGHT=$(nix pack --impure --no-link --print-out-paths \
    --expr 'let f = builtins.getFlake (toString ./.); in f.inputs.nixpkgs.legacyPackages.x86_64-linux.playwright')
  VUNA_CHROMIUM=$(nix build nixpkgs#playwright-driver.browsers-chromium --no-link --print-out-paths)/chromium-*/chrome-linux64/chrome
  VUNA_PLAYWRIGHT=$VUNA_PLAYWRIGHT VUNA_CHROMIUM=$VUNA_CHROMIUM \
    node test/suite/fixtures/wasm_js_host/browser.mjs <main.wasm> --expect 'hi2<换行>'
  ```

- `vuna-fmt`：workspace 全包与 `examples/`；
- `vuna-nix-fmt`：`flake.nix` 与 `nix/` 下的 Nix 文件必须与 `nixfmt` 输出一致；
- `vuna-checks-inventory`：顶层 `checks/*.sh` 与 `checks/registry.toml` 的 `script =` 登记一一对应
  （`checks/lib/` 是共享实现，不入登记面），防止 orphan 脚本；
- `vunac-growth`：合成 500/1000/2000/4000 同形定义，相邻档墙钟比 ≤2.3（增长率
  门槛，跨机器有效）；
- `vunac-growth-incremental`：合成可执行包（N 个同形 def + `app/Main.vuna`），
  先落依赖接口、再以独立进程计时**第二次 check**（包路径增量收尾），1000/2000/4000/8000
  相邻档 ≤2.6；单文件探针走全量精化，覆盖不到 `dedup*`/`anyOwn`/写接口这类收尾热点
  （见 [performance.md](performance.md) §5.2）；
- `vuna-frontend-growth`：合成 2000/4000/8000 个同形定义，`fmt --check` 的 CPU 时间相邻档
  ≤2.5×；trace 的 `vuna.parse.lex` / `vuna.parse.syntax` 的 `totalUs`（按同一进程窗口的
  CPU / 墙钟比折算）聚合了整个 base 闭包的解析、且会跨过 minor heap 回收台阶，因此只断言
  2000→8000 的 4x 窗口 ≤8×，相邻档仅作诊断。与 `vunac-growth` 互补（整条 check 里
  前端只占几个百分点，n² 会被精化成本掩盖）。读数见 [performance.md](performance.md) §6.1；
- `vuna-resolve-chain-growth`：合成 `g = 1 + 1 + …`（2000/4000/8000 项）的单文件中缀链，
  断言 trace 里 `vuna.resolve.warn` 各次 span 的 `allocWords` 之和相邻档 ≤2.5×（线性 ≈2、
  逐层 `append (左子结果) …` ≈4）；墙钟只打进报告作诊断——探针 AST 在 2k→4k 会被提升出
  8 MB 年轻代，首次遍历付一次冷页 / TLB 成本（同一份遍历连做两遍实测 2000 项之外，
  4000 项首次 1.1–1.7 ms、第二遍 0.30–0.50 ms），span 时间在那里没有可比性。重排后的左结合链是左嵌套，真实源码链短、别的探针看不见它；
- `vuna-container-growth`：HashMap / Queue / TreeMap / PriorityQueue / Sort 各三档合成探针
  （N / 2N / 4N），先编译成 OCaml 后端产物、只测**运行** CPU 时间（user+sys，编译不计），
  相邻档 ≤3.0×；
  线性路径 ≈2、n² 退化 ≈4。容器契约见 [stdlib.md](stdlib.md)「容器复杂度契约」；
- `vuna-effect-machine-growth`：效应机器两个深度探针，都只测运行 CPU（user+sys，编译不计；墙钟会算进 runner 的调度 / 降频）——
  ① `frames`（OCaml 后端）：每层装一个 handler、内层返回后在本层非尾 `perform`，层数
  100k / 200k / 400k，每档 30s 硬上限 + 相邻档 ≤3.0×（本机 CPU 2.5–2.7×），挡 `MSt.msUsed` /
  handler 帧链按活续延数二次退化；② `answer-row`（native 后端）：handler 的 clause 先
  `perform` 一次外层效应再 resume，N=40000 单档 10s 硬上限（本机 CPU 约 0.2 s）——这条路径的
  退化只在 native 上可见，比值门槛分不清，用数量级余量的绝对上限抓。夹具侧的小尺寸版本是
  `effect/perf/51_eff_nested`，复杂度契约见 [effect-machine.md](effect-machine.md)；
- `vuna-metrics`：冻结夹具（`corpus/codegen`）的 codegen 产物对
  `checks/data/codegen.baseline` 的精确基线；种子尺寸不设门槛（见 [compiler.md](compiler.md)
  §codegen 夹具基线）；
- `vuna-native-surface`：native 平台面（syscall 站点、`.bss` 宿主缓冲上限、内核路径）
  对 `checks/data/native-surface.baseline`；平台知识只能经这条基线变化
  （见 [native-platform.md](native-platform.md)）；
- `vuna-toolchain-native-build`：`vunac/cli/toolchain/fmt/lint/lsp/repl/test/dev` 每个包用
  native 编译器 `pack`，组装后只用 native 二进制跑功能冒烟（check / fmt / lint / dev checks /
  test --list / repl），覆盖「工具链包 × native 构建 + 功能」矩阵；
- `vuna-native-artifact`：最小程序的 `runtime.s` / `Main.s` 逐字节基线。`runtime.s` 与
  程序无关、覆盖全部运行时函数，因此纯重构必须保持它不变（见 [native-runtime.md](native-runtime.md) §2）；
- `vuna-native-codegen-growth`：native codegen 的两类探针——右深标量链
  `1 + (2 + (… + x))` 与 N 个顶层闭包 `g0 … gN`——各 100/400/800 档，每档在 120 s 硬上限内
  完成、相邻档墙钟 ≤6×+5 s（线性 ≈2×）。这两类形状分别对应标量链回溯与跳转目标枚举的
  指数级退化，每档独立空 `VUNA_PKG_STATE`；
- `context-budget`：入口文档字节数与单模块行数对 `checks/data/context.budget`。入口文档按实测
  ×1.5 留余量；单篇参考页与单模块上限按「可通读」区间固定，不随实测继续上浮（超过预算失败，
  达到 70% 只打印 `WARN`。`WARN` 在本机跑 check 时可见，nix 只在
  失败时打印 builder 日志，所以 CI 成功时不显示）；
- `vscode-ext`：提交的 `vscode/dist/extension.js` 与清单 / 语法文件的离线自检，不跑
  `npm install`。

### docstring 覆盖（`vuna-doc-coverage`）

`check:vuna-doc-coverage` 是整仓 docstring 覆盖的 ratchet（`pr` / `deep` 组，脚本
`checks/doc-coverage.sh`）。它跑 `vuna doc --check .`，把缺失行按源码路径归到
`packages/<包>`，与 `checks/data/doc-coverage.baseline` 的逐包计数比对：

- **范围**：仓库根 `vuna.toml` 的全部 workspace 成员包；每包只检查 `[export].modules`
  列出的模块（未声明导出面时为全部模块）。
- **计数**：这些模块内的**顶层条目**（不论符号是否导出）；成员（构造子 / record 字段 /
  class 方法）不计，`_` 前缀私有名跳过。
- **判定**：任一包超过基线即失败；低于基线只打印 `WARN`（提示人工下调，不自动改）。
  基线只允许下降——新增条目应补 docstring，而不是抬基线。完整口径与格式见基线文件头部。
- **复现当前计数**：`sh checks/doc-coverage.sh /tmp/doc-cov`，逐包结果写入
  `/tmp/doc-cov/doc-coverage.tsv`。
- `vuna doc --check` 本身（docstring 语法 / 关联规则 / HTML）见 [api-docs.md](api-docs.md) §2。

它没有并进 `vuna-static`：后者是**不依赖 `vuna` 二进制**的结构守卫（`needs = []`），
而 doc 覆盖需要产品 CLI 提供的 `doc` 插件，因此单独登记。

## 后端自举 conformance（native 编译器）

`vunac-native` 把「编译器编译自己」固化成可执行入口（宿主 native），CI 用它跑与
OCaml 版同规格的检查。wasm 不自举（浏览器/边缘受限后端的契约见 [wasm.md](wasm.md)），
因此没有 wasm 宿主的自举产物与 runner。conformance 派生 **不进 `checks` 门禁**：
整轮成本远高于日常门禁。
CI 里由 `ci.yml` 的 `native` job（定时 / 手动）构建 `vuna-native-conformance`（构建即运行
`backend-check --scope all`）；PR 上由 `vuna-native-conformance-pr` 跑窄档
（`selfhost` + `parity`，约 2.5 分钟），所以改 native 后端的 PR 不必等整轮。本地手动入口是
`nix run .#ci -- native`（全轮）与 `nix develop .#check-native -c vuna-dev checks run vuna-native-conformance-pr`
（窄档）。fast+integration 的 native / wasm 矩阵由 `backends` job 与 PR 计划里的
`vuna-tests-native` 覆盖。

| 包 | 产物 | 说明 |
| --- | --- | --- |
| `vunac-native` | `bin/vunac`（宿主 native） | 用 `vunac-native-seed` 编出；`build-id` = 编译器源码闭包身份，`cache-tag` = 二进制摘要 |
| `vunac-native-with-native` | 与 `vunac-native` 相同 | 宿主别名（native 后端已内建）；parity 的 wasm 侧由 runner 的 `VUNA_EXEC_PATH` 补 |

编译器产物都不带 `base`；wasm 后端仍由 `vunac-ocaml-with-wasm` 组装，native 已内建。
`vuna` 只作为面向最终用户的完整捆绑包。

runner 是 `nix run .#backend-check -- --compiler native`，四个 scope：

| scope | 断言 |
| --- | --- |
| `selfhost` | workspace 的每个成员包各跑一次 `check --lib --app <member> --error-format json`（`check` 默认只查库面，conformance 要覆盖入口）：零 error 诊断且 exit 0。成员清单取根 `vuna.toml` 的 `members`；每个成员独立进程，默认串行（native 单包峰值 RSS 5–6 GiB；`VUNA_BACKEND_SELFHOST_JOBS` 可调大） |
| `selfhost-stress` | 整仓单进程 `check --lib --app . --error-format json`：**成本读数**。报错算失败；超时 / 无 json 记 skip，不阻塞（整仓单堆的形状见 [native-selfhost.md](native-selfhost.md) §4.1） |
| `parity` | `corpus/pure_cross/*.vuna` 每个夹具在 `ocaml` / `wasm` / `native` 三个输出目标上 `pack --target` + 宿主执行，输出与 `.out`（或仅 run 的 `.run.out`）逐字相等（与 suite 的 `pure-cross` 分类同源） |
| `corpus` | `test/corpus` 的每个夹具各一条断言：有 `*.diag.json`（目录夹具是 `expected.diag.json`）的比 `(severity, code, file, line, col)` 多重集（`file` 只比 basename）；其余有 `.out` / `.run.out` / `expected.out` 的要求零 error 诊断；无期望文件的不计入。工具链家族（`fmt` / `lint` / `fix` / `doc` / `cli` / `repl` / `search` / `lsp` / `codegen` / `cst`）的 `.out` 是工具输出、`packages` 是多包/workspace 语义，这两类跳过并计数 |

`--scope all` = `selfhost,parity,corpus`（不含 `selfhost-stress`），默认 `selfhost,parity`
（PR 档 `vuna-native-conformance-pr` 就是这个缺省组合，`--target` 收窄到 `ocaml,native`）。
`--jobs N` 控制 parity / corpus 的并行度，`--filter PAT` 只跑匹配的夹具，`--target` 收窄
parity 的输出目标。selfhost 的并行度独立：`VUNA_BACKEND_SELFHOST_JOBS`（默认 `1`；内存允许时调大，单成员峰值 5–6 GiB；CI 设 `2`）。

每条外部命令（编译器、`cc`、`node`、生成的程序）默认 240 s 上限
（`VUNA_BACKEND_TIMEOUT=<秒>`，`0` = 不限）；selfhost 的每个成员是单独一条命令，默认
1200 s（`VUNA_BACKEND_SELFHOST_TIMEOUT=<秒>`，`0` = 不限）。超时的夹具按失败计入清单，
其余夹具继续跑：单条命令挂住时按超时计入失败，没有超时整轮会被拖到 job 级 timeout 而丢掉
失败面。失败达到 `VUNA_BACKEND_MAX_FAILS`（默认 `0` = 不限；CI 设 20）后停止派发剩余
夹具，其余记为 skip——编译器整体坏掉时清单已经很说明问题。

```console
nix run .#backend-check -- --compiler native --scope parity --jobs 8
nix run .#backend-check -- --compiler native --scope all --jobs 8
nix run .#backend-check -- --compiler native --scope selfhost
nix run .#backend-check -- --compiler native --scope selfhost-stress
```

CI 里 native 组的 job 就是 `vuna-native-conformance` 派生的构建结果：失败即 job 红
（边界见 [native-runtime.md](native-runtime.md) §4）。三个 scope 的当前读数、逐包耗时、
单进程整仓检查的成本形状与已知边界见 [native-selfhost.md](native-selfhost.md)；
本页只保留门禁语义与运行方式。

**口径约束**：编译器必须与被测源码同一棵树构建——Nix 派生天然满足；手工跑时先
`nix build .#vunac-native-with-native`，不要拿旧二进制去跑新源码（诊断会指向编译器的
能力差异，而不是夹具问题）。

## 登记表与本地 runner

`checks/registry.toml` 是门禁的**唯一登记**：每个 check 的名字、脚本（`checks/<script>`）、
门禁分组与需要的环境能力。Nix 只提供 `devShells.check` / `check-native` 的工具与
`VUNA_PKG_STATE_SEED`；`nix/build/outputs.nix` 在求值期校验登记表、分组计划与 workflow
一致，`vuna-dev checks validate` 校验登记表、脚本文件与能力名。

本地跑门禁用 `devShells.check`：它把产品 CLI、`vuna-dev`、seed 与后端插件放进 PATH，并导出
`VUNA*` 环境变量（不需要先构建 `vuna` 捆绑包）：

```console
nix develop .#check
vuna-dev checks plan --list
vuna-dev checks validate
vuna-dev checks plan --group pr
vuna-dev checks run --group pr --jobs 4
vuna-dev checks run vuna-fmt vuna-lint --timeout 600
```

`checks run` 在仓库根执行 `sh checks/<script> <out>`，输出目录是 `.ci/checks/<name>/`；失败时
追加该 check 的日志尾部。`--jobs N` 用进程内并行（`Base.Thread.Par`）跑互不依赖的检查。
脚本仍只依赖 POSIX sh 与 devShell 提供的工具，不读 Nix sandbox。需要 native 自举编译器
（`VUNA_ALT_NATIVE`）的检查用 `nix develop .#check-native`；它的闭包更大，`pr` 档不构建。

## Nix 命令与本地开发

```console
nix build                   # 默认 = vuna（面向最终用户的完整捆绑包）
nix develop .#check -c vuna-dev checks run --group pr   # 纯脚本 runner（不建 Nix 派生）
nix run .#vuna-dev -- checks plan --list                       # 登记表：名字 / 脚本 / 分组
nix develop .#check -c vuna-dev checks validate         # 登记表 ↔ 脚本 ↔ 分组
nix develop .#check-native -c vuna-dev checks run --group deep  # 含 native 自举的完整便宜门禁
nix run .#vuna-dev -- checks plan type:perf area:base      # 预览 PR 增量检查
nix develop                # 全量开发环境（工具链 + VUNA_BASE）；.#ocaml 只有 OCaml 工具链
nix build .#vuna --out-link result-vuna      # 产品 CLI（完整捆绑包）
nix build .#vunac-ocaml --out-link result-compiler       # 编译器（宿主 ocaml）
nix build .#vunac-native-with-native --out-link result-native  # 编译器（宿主 native；后端在进程内）
nix build .#vunac-ocaml-seed --out-link result-seed # stage 0 种子编译器
nix run .#vuna-run-tests -- --jobs auto      # suite（CLI + VUNA_EXEC_PATH 组合，不需要 vuna 捆绑包）
```

自动化 / Nix 派生只依赖具体产物：库包、插件与开发 / 测试的 `VUNA_EXEC_PATH` 都用
`vunac-ocaml-seed`（产品 bundle 也是），三处的 `build-id` / `cache-tag` 因此同源；
`vunac-ocaml` / `vunac-native` 只用于 `seed-selfhost`、seed rotation 与 native
宿主编译器构建（`-with-native` 是别名），native 自举用 `vunac-native-with-native`；`vuna` 只在用户安装时构建。
开发/测试脚本用 CLI + `VUNA_EXEC_PATH`（见 `nix/build/packages.nix` 的 `automationPlugins`）。

**`result*` 可能过期**：out-link 只是手工指到某次构建，源码 / seed 变了不会自动更新。需要
确定的产物路径时用 `nix build --print-out-paths --no-link .#vuna`（不建软链），或先重建对应的
`nix build ... --out-link`。

`devShells.default` = 工具链 + `VUNA_BASE`（指向当前仓库的 `packages/base`）；不带
`vunac-seed`，需要时 `nix shell .#vunac-ocaml-seed`。`devShells.ocaml` 只有工具链，种子重建或损坏时用它。
`VUNA_SEED` 只需要一个能 `pack --no-compile --out`（或 `compile`）的编译器。

## 性能基准（手动）

`nix run .#vuna-bench` 是**手动**基准（不是 CI check，结果依赖机器）：默认测 `vuna`，
`--compiler seed` 改测 `vunac-seed`；`--quick` 快速冒烟，`--runs N --save F` 存档，
`--baseline F` 与历史对比（JSON 用 `jq` 解析），`--with-tests` 额外跑全部 checks，`--json`
输出机器可读报告。入库基线 `bench/baselines/bootstrap.json`、`--check`（默认读基线，超
`--threshold N`（默认 20%）只打印 `WARN`、退出 0）、`--strict`（同机 + 同 compiler 的
WARN 变失败）。基准不进 CI（结果依赖机器）；需要时本地手动跑。
跨机器 / 不同口径只做软告警。

报告包含三级构建（seed → vunac → vuna 的 ocamlopt 时间）、编译性能（自编译
compiler 闭包、corpus 批量、tiny 程序、DT 精化 + 擦除 codegen）、吞吐、产物
bytes/lines/最长行/行尾空白、codegen 健康度计数（`let rec`、`String.concat ""`、
`bi_eq_int/_str/_bool`、零参定义）以及 fixed point / seed 一致性与可选 tests 状态。中间
产物写入临时目录（`TMPDIR` 可覆盖），不写入仓库。基线在空闲机器上重跑：
`nix run .#vuna-bench -- --quick --json bench/baselines/bootstrap.json`（或默认 runs=3 更稳）。

所有构建口径都是逐模块 split（`compile`/`pack`/seed 同一种产物），没有「单文件
`main.ml` vs 多模块」两种读数需要区分。

产物本身另有一份基线：`nix run .#vuna-artifacts`（`bench/artifact.sh`）测三端的
`.ml` / `.s` / `.wat` 文件树与字节/行数、最终 `prog` / `main.wasm` 大小、以及
`vuna compile` 与外部工具链的分段构建时间（含 user+sys CPU），按 `hello` /
`defs-N` / `mods-N` / `self` 分档。基线 `bench/baselines/artifacts.json`；
`--check` 的尺寸阈值默认 5% / 20%（跨机器可比），耗时 20% / 50%（同机、软判定）。
读数见 [performance.md §产物规模](performance.md)。

## effect 测试的执行

`vuna test` 的 effect 测试（`main : Eff ...`）在私有临时目录 `compile` + `build.sh` 后运行，
产物不落对象库、没有跨 run 的二进制缓存。纯 `.out` 默认只走进程内 `interp`；`--verify-compile`
（夜间 `checks.vuna-tests-verify` / 发布前）才同时编译运行并断言两者逐字一致。没有
coreutils `timeout` 时同一路径不加外部超时。REPL 的动作表达式同样在私有临时目录编译运行。

## 相关阅读

- suite 与 corpus 怎么写、怎么分类：[testing.md](testing.md)；测试体系设计（共享对象库 /
  store-isolated）：[test-architecture.md](test-architecture.md)
- 种子不变量与 rotation：[bootstrap.md](bootstrap.md)；编译器模块职责：[compiler.md](compiler.md)
- 改动定位与建议测试标签：[architecture.md](../architecture.md)
- lint 规则：[lint.md](lint.md)；错误码：[tooling.md](tooling.md)
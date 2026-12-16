# 测试门禁：verify 执行器与 check 语义

本页是门禁的操作参考：登记、计划、执行、分片与各 check 的语义。**准入规则（一道 check 怎么
进入 / 留在 / 退出门禁、脚本与基线放哪、本地怎么跑）见 [`checks/README.md`](../../../checks/README.md)**；
验证模型（cost / profile / 四层）见 [verify.md](verify.md)；用例怎么写、怎么分层见
[testing.md](testing.md)；基准与读数纪律见 [performance.md](performance.md)；PR / 队列流程见
[../process/index.md](../process/index.md)。

## 当前范围

required check 覆盖两侧：编译器闭包（前端 / Core / IR / lowering / native / wasm / base /
runtime / bootstrap）与工具包（fmt / lint / lsp / repl / test / dev / toolchain）。PR 按
`side` 跑对应的类型检查与测试切片；全仓检查留在 merge / bump。

## 登记、计划与执行

check 的唯一登记是 `checks/specs/<name>.toml`。suite / family 的 area 切片写在各自的
`[suite].areas` / `[case].areas`（测试切片，不是 PR 门禁触发词）。

- `[check]`：`name` / `cost` / `tags` / `requires` / `weight`（CI 实测墙钟秒数，见
  [verify.md](verify.md#单条-check-示例)）/ `description` / 可选 `env`。
  `always` / `pkg:*` / `kind:*` / `type:*` / `bootstrap` tag 派生触发条件；`kind:*` / `sample` / `shard`
  tag 保留门禁语义。
- `[[observe]]`：脚本 / `nix build` 等执行步骤，由 `Test.Exec` 执行，断言走
  `Test.Expect` / `Test.Observe`。
- `[suite]`：family 切片，`areas` / `costs` / `backends` / `shards` / `verify-compile` / `dedupe` 选择 `vuna test --all --no-pkg-tests --inventory` 的 case；`dedupe = false` 表示切片带自己的执行语义（`env` / `verify-compile` / 后端过滤），整份运行并优先认领；
  plan 产生 `id@i/N`，执行时把桶内 id 写进 `ids.txt`，调用
  `vuna test --all --no-pkg-tests --names-file`。
- `[pkg]`：包内模块 case / sidecar 切片，`owners` / `areas` / `costs` / `shards`
  选择 `vuna test --all --pkg-tests-only --inventory` 的 case；执行走同一 `ids.txt` 与
  `--pkg-tests-only --names-file`。

门禁与测试共用 `Test.Case` / `Test.Driver` / `Test.Report` 的调度与报告；verify 只保留
profile / 预算 / 触发选择与环境适配。`checks/specs` 覆盖全部静态 / 性能 / backend / suite /
包内切片条目。

- 编译器输入由 `subject` 显式声明：`anchor`（缺省）由 runner 把 `$VUNAC` / `$VUNA_BOOTSTRAP`
  覆盖成 `bootstrap.lock` 锚点，`stage1` 把 `VUNAC` 绑到 `$VUNA_ALT_NATIVE`（当前源码由锚点
  编译）。回归类 / 产物类 / 观测类检查都是 `stage1`，不再用锚点冒充当前 codegen 的门禁；
  `verify validate` 断言 `stage1 ⇒ requires alt-native`、`anchor` 不得覆盖 `VUNAC`。
  **bump PR 的两档都跑在本版编译器上**：`release/*` 分支的 PR 由 `_verify.yml` 的
  `compiler-artifact: stage2` 把 `VUNA_BOOTSTRAP` / `VUNA_ALT_NATIVE` / `VUNA_EXEC_PATH` 指到
  这一版的 stage2（与 stage3 逐字节相同），所以发布门禁测的是要发货的编译器，而不是上一版
  锚点；发布流水线（`release.yml`）不再跑门禁，只校验 bump 留下的 proof。PR / merge / main
  不传 `stage2`，仍是锚点 + stage1。
- 计划：`vuna-dev verify plan --profile <name> --label <l>...` 输出 `plan.json`；
  含切片时在 devShell 里执行（`vuna test --inventory` 提供对应 case 清单）；
- 执行：`vuna-dev verify run` 用同一份选择在本地跑；CI 把 items 切成 matrix；
- 校验：`vuna-dev verify validate` 检查脚本存在、能力名、kind/cost、trigger 覆盖；
  这条校验本身是门禁检查 `vuna-verify-validate`（`fast` + `always`，~0.1 s）。

CI 的 `.github/workflows/verify.yml` 只做事件 → profile、plan → matrix、结论汇总三件事；
required check 是 **`verify / gate`**。main push 用 `main` profile，PR 用 `pr`（`release/*` 的
bump PR 用 `bump`），合并队列用 `merge`，手动全量用 `bump`。`release` profile 只用于本地复现
全量；版本发布不重跑门禁（`release.yml` 只校验 bump 留下的 proof）。`bump` 与 `release`
都**不看 `only:*`**（全部登记项）且
`deferred` 必须在 `checks/data/release-omissions.toml` 里带 issue 登记；`verify validate`
拒绝未登记的挂起与修好后没删的过期条目。

## 分片

`[suite]` / `[pkg]` 的 `shards` 决定分片数，planner 按实测权重（`checks/ledger/costs.baseline`，
本地 `.local/test-suite/costs.tsv` 覆盖）做 LPT 划分（`id@i/N`），缺权重时回落 cost 层。
分片是**完整集合的划分**而不是采样：每片跑自己那份全部 case，union 覆盖全集。
分片数写在 case 里，不再按估算或预算漂移；本地执行同一份计划，因此本地与 CI 的覆盖一致。

切片只按 inventory 选择；`vuna-test-ledger` 用 `--audit-ledger` 校验认领账本与 discovery 一致。

## 各 check 的语义

- `bootstrap-selfhost`：自举锚点 → stage1 → stage2 → stage3，`stage2 == stage3`（二进制 sha256）、
  各 stage 的编译器闭包黑名单（`nix/bootstrap/forbidden.txt` 施加在 `.s` 输出上）；`.s` 文件集只做
  审计，二进制不一致时用差异定位；`stage1 != stage2` 在改 codegen 时是正常的；
- `vuna-tests-wasm`：各包 suite 在 `--backend wasm` 下跑 `fast standard`，只覆盖 matrix 允许 wasm 的 case；wasm 的执行宿主是 Node/V8
  （`wasm-host/run.mjs`）；没有允许失败清单。
- `vuna-static`：结构守卫（诊断码 / IR 边界 / 进程绑定岛 / 隐藏效果 / 对象库域名 / suite 清单）；
- `vuna-hygiene`：workspace 书写面（fmt / lib+app lint / nixfmt）；`vuna-cost-audit`：代价表
  条目解析与覆盖、容器度量探针、类别 1 重算 ratchet（纯表形状在 `Vuna.Cost.Table` 单测）；
- `vuna-toolchain-smoke`：装到一起后的产品 CLI 功能冒烟（check / fmt / lint / dev / test / repl），
  native 构建本身由 Nix 派生负责，不再重复 `pack`；
- `vuna-wasm-browser-smoke`：`checks/wasm-browser-smoke.sh`，Playwright 驱动 headless chromium 实跑；
- `vuna-tests-gate` / `vuna-tests-pkg` / `vuna-tests-e2e`：完整层，分别是全部 suite 的
  `fast standard`（`only:main` + `only:bump`）、包内模块 case / sidecar 的 `fast standard`
  （`only:bump`）、包内 `slow`（`deferred`，在 `release-omissions.toml` 里登记）；
- `vuna-tests-verify`：解释执行与 compile+run 的全量对拍；两个编译侧缺口（`--opt 2` 编译不收敛
  卡死 `@0/4` 的 gh#1214、`main : 非内建类型` 被后端拒绝的 gh#1215）使它当前 `deferred`
  （分片侧跟踪 gh#1128），修好后回 bump；
- `vuna-native-conformance`：`checks/native-conformance.sh` 跑 `backend-check --scope all`，只在 bump 运行；
  合并队列与 PR 用窄档 `vuna-native-conformance-pr`（同一脚本，spec 里换 scope 与并发）。
- `vuna-artifacts`：产物尺寸 / 行数 / 二进制大小，对比上一版发布的读数（跨机器可比，20% FAIL；
  构建耗时只报告），在 bump / release 的全量 profile 里跑；
- `vuna-perf-programs`：生成程序运行时的 `vs_c` RSS ratio 与产物字节（50% FAIL）、CPU ratio
  的灾难级回退（2×；<2ms 小项与墙钟只报告），同样在 bump / release 跑。

## 本地命令

```console
# 提交前：changed 的 fast 检查（本地验收，不是完整 PR 门禁）
nix develop .#check -c vuna-dev verify run --profile edit --changed origin/main

# 预览 / 复现 CI 的 PR 计划（完整 PR 门禁由 CI 在开 PR 后执行）
nix develop .#check -c vuna-dev verify plan --profile pr --changed origin/main
nix develop .#check -c vuna-dev verify run --profile pr --changed origin/main --host --jobs 4

# 复现 main / bump
nix develop .#check -c vuna-dev verify run --profile main
nix develop .#check -c vuna-dev verify run --profile bump --check vuna-tests-e2e@3/8
```

`vuna-dev verify run --profile` 是 verify 的本地入口；`vuna-dev verify plan` 只看计划；CI 仍直接调用
`vuna-dev verify`。`--check` 接受 `id` 或 `id@i/N`。`--changed REV` 用
`Vuna.Toolkit.Changed` 分类 diff：受影响包派生 `pkg:*`，非代码面派生 `kind:*`，`lib` 改动再沿依赖图反向闭包；
有 `--changed` 时 `--label` 只接受 `type:*` / `bootstrap` 等非路径维度（label 只做展示）。
`--host` 标记 host 环境，结果不计入 CI 口径。
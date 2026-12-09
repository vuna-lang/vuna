# 测试门禁：verify 执行器与 check 语义

本页是门禁的操作参考：登记、计划、执行、分片与各 check 的语义。验证模型（cost / profile /
四层）见 [verify.md](verify.md)；用例怎么写、怎么分层见 [testing.md](testing.md)；基准与读数
纪律见 [performance.md](performance.md)；PR / 队列流程见 [../process/index.md](../process/index.md)。

## 登记、计划与执行

check 有两个登记来源，`vuna-dev verify` 合并读取：

- `checks/registry.toml`：`kind` / `cost` / `script`（或 `package`）/ `needs` / `triggers`；
  `areas` / `only` / `shard` / `sample` 是选择与执行的修饰。
- `checks/cases/<name>/case.toml`：通用的 work item 声明（`id` / `cost` / `tags` / `requires` /
  `weight` / `[[observe]]`）。`always` / `area:*` / `type:*` / `seed` tag 派生触发条件；
  `kind:*` / `sample` / `shard` tag 保留门禁语义；`description` 取代该条目的 ledger 理由。
  case 的 `[[observe]]` 由 `Test.Exec` 执行，断言走 `Test.Expect` / `Test.Observe`。
  带 `[suite]` 的 case 是产品测试切片：`areas` / `costs` / `min-cases` / `shards` 选择
  `vuna test --all --inventory` 的 suite case，plan 产生 `id@i/N`；执行时 verify 把该桶的
  case id 写进 `ids.txt`，调用 `vuna test --all --no-pkg-tests --ids-file` 由 Test 引擎跑。

门禁与测试共用 `Test.Case` / `Test.Driver` / `Test.Report` 的调度与报告；verify 只保留
profile / 预算 / 触发选择与环境适配。`checks/cases` 承载 3 个静态 check 与全部 suite 切片
（`vuna-tests-frontend` / `-frontend-syntax` / `-frontend-load` / `-core` / `-ir` / `-ocaml` /
`-runtime` / `-base` / `-toolchain` / `-wasm` / `-native` / `-gate` / `-verify`）；`-pkg` / `-e2e`
与其余静态 / 性能条目仍在 registry。

- 计划：`vuna-dev verify plan --profile <name> --label <l>...` 输出 `plan.json`；
  含 `[suite]` 切片时在 devShell 里执行（`vuna test --all --inventory` 提供 case 清单）；
- 执行：`vuna-dev verify run` 用同一份选择在本地跑；CI 把 items 切成 matrix；
- 校验：`vuna-dev verify validate` 检查脚本存在、能力名、kind/cost、trigger 覆盖。

CI 的 `.github/workflows/verify.yml` 只做事件 → profile、plan → matrix、结论汇总三件事；
required check 是 **`verify / gate`**。main push 用 `main` profile，nightly 用 `nightly`，
PR 用 `pr`，合并队列用 `merge`。

## 分片

`shard = true` 的 check 由 planner 按估算耗时划分执行项（`id@i/N`）。分片是**完整集合的划分**
而不是采样：每片跑自己那份全部 case，union 覆盖全集。分片数随估算与预算变化，不再写死成
registry 条目；本地执行同一份计划，因此本地与 CI 的覆盖一致。

`VUNA_TEST_MIN_CASES` 是切片的下限；分片时由执行器按片缩小，挡住「area 名打错 / family
掉出切片」变成 0 个 case 的全绿。

## 各 check 的语义

- `seed-selfhost`：seed→stage0→stage1→stage2 逐字节一致、TCB 黑名单、seed 完整 allowlist、闭包数量、增量构建、行为抽查与 seed 滞后报告；
- `seed-native-selfhost`：`seed-native` → stage1 == stage2 的 native fixed point、TCB、allowlist、滞后报告；
- `vuna-tests-wasm` / `vuna-tests-native`：各包 suite 在 `--backend wasm|native` 下跑
  `fast standard`，只覆盖 matrix 允许该目标的 case；wasm 的执行宿主是 Node/V8
  （`wasm-host/run.mjs`）。`test/suite/wasm-allow-fail.txt` 是允许失败清单。
- `vuna-static`：结构守卫（诊断码 / IR 边界 / 进程绑定岛 / 隐藏效果 / 对象库域名 / suite 清单）；
- `vuna-lint`：workspace 各包 `--max-warnings 0`；
- `vuna-wasm-browser`：默认 wasm 特性下的产物 validate（纯程序、内建宿主效应、用户 handler 三种形态）；
- `vuna-wasm-browser-smoke`（package）：Playwright 驱动 headless chromium 实跑；
- `vuna-tests-gate` / `vuna-tests-e2e` / `vuna-tests-pkg` / `vuna-tests-pkg-e2e`：
  完整层，分别承担 `fast standard` suite、`slow` suite、包内测试与包内 `slow` 测试，只在
  `main` / `nightly` profile 运行；
- `vuna-tests-verify`：解释执行与 compile+run 的全量对拍，只在 nightly 运行；
- `vuna-native-conformance`（package）：`backend-check --scope all`，只在 nightly 运行；
  合并队列与 PR 用窄档 `vuna-native-conformance-pr`。

## 本地命令

```console
# 提交前：changed 的 fast 检查
nix develop .#check -c vuna-dev verify run --profile edit --changed origin/main

# 与 CI 的 PR 计划一致
nix develop .#check -c vuna-dev verify plan --profile pr --changed origin/main
nix develop .#check -c vuna-dev verify run --profile pr --changed origin/main

# 复现 main / nightly
nix develop .#check -c vuna-dev verify run --profile main
nix develop .#check -c vuna-dev verify run --profile nightly --check vuna-tests-e2e@3/8
```

`--check` 接受 `id` 或 `id@i/N`；`--label` 直接给计划标签，`--changed REV` 通过
`scripts/github/pr-labels.sh` 从 diff 派生。`--host` 标记 host 环境，结果不计入 CI 口径。
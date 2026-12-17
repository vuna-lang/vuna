# 验证：本地口径与 CI 口径

**本地只跑便宜且相关的检查；完整门禁留给 CI。** 汇报时必须写清「跑过什么、没跑什么」，
没跑完不算通过。

## 本地口径

```console
nix develop .#check -c vunac check --lib --app .   # 自检（DT 单路径）；check <pkg> 只查该包闭包
nix develop .#check -c vuna-fmt <改动的文件/目录>  # 代码改动后必跑
nix develop .#check -c vuna-test --all --only <owner/family>   # 按 owner/family 跑 suite
```

- 门禁与本地循环用 devShell 注入的原始二进制（`vunac` / `vuna-fmt` / `vuna-test` / `vuna-dev` …），
  它们直接读当前工作树；产品面 `vuna` 只用于产品行为。
- 需要固定二进制（反复调用、传给脚本、性能读数）时先 `nix build .#vuna --out-link result`，再用
  `./result/bin/vuna`；`result` 是共享 out-link，可能指向别的产物或旧二进制，用前确认刚构建过。
- 走 `nix build` 的验证要确认真的重建了：机器级 eval cache 会在副 worktree / 未提交改动下返回
  旧求值（`Output paths:` 里是同一个 store 路径、没有 `building ...` 行）。加
  `--option eval-cache false`，判据是产物里能看到刚加的字符串或 store 路径变了。`nix build`
  只含 git 已跟踪文件，新增文件先 `git add`。
- **后端产物不缓存**：`pack --target <t>` 每次都重做代码生成；改 native / wasm 后端后直接重跑
  即可确认 `runtime.s` / `.wat` 变了。`vuna test` 每个 case 自带独立对象库，是可靠口径。
- 别为验证一处改动跑全量：先 `--only <owner/family>`，必要时再 `--filter PAT`。
- **PR 前不跑本地全集**：完整门禁由 CI 在开 PR 后执行；只有 CI 排队不可用或要单独排查某个检查
  时，才本地跑 `vuna-dev verify run`。
- **长跑命令把输出重定向到文件**，不要接 `| tail -n`（`tail` 等 EOF，会吞掉进度与中途失败）：
  用 `CMD > /tmp/opencode/<name>.log 2>&1` 或 `CMD 2>&1 | tee <log>`，看进度读日志末尾。
- 只有纯 `Int`/`String`/`Bool` 的夹具能走核心求值（进程内解释）；`main : Eff [] a` 走
  `compile`/`pack` + 运行产物。

## 按改动面选验证

完整矩阵在 [`docs/architecture.md`](../../docs/architecture.md)「改一处 → 跑什么」；按改动所在
链路选 case（`--list` 看负责人/family/id）。

## 硬门禁（改到相关面时必须确认）

- **自举锚点**：改编译器闭包后确认「锚点能编译新源码」——`nix build .#src-vunac` 或
  `checks.bootstrap-selfhost`（stage2 == stage3）；新语法先以旧语法落地，锚点前进后再用。
- **隐藏效果守卫**：`sh checks/lib/eff-boundary.sh`（零容忍，无基线、无例外）；编译器 / 工具链
  不得用 `runPure` 在纯签名里隐藏 Eff 执行。
- **格式化**：`nix fmt`（全仓，配置见根 `treefmt.toml`）；只改 vuna 源码时
  `vuna-fmt --check <PATH>`，省略 PATH 时扫 workspace 各包源码，跳过 `tests/cases/` 与
  `tests/fixtures/`。
- **包方向**：`[dependencies]` / `[layers]` 由 loader 在 `vunac check --lib --app .` 时强制
  （越层报 `LD_LayerViolation`）；`checks.ir-boundary` 只留正向断言与 IR 形状断言。
- **编译器闭包边界**：工具链（整个 `packages/tools/`）不进编译器闭包，黑名单见
  `checks/data/forbidden.txt`。
- **运行期生成器**：改 `Native.Gc` / `Native.Runtime` 发射的运行期机器码后，验证要走到
  `nix build .#src-vunac-stage2`——`src-vunac` 与 `stage1` 自己二进制里的运行期来自锚点
  （[native-runtime.md](../../docs/reference/backends/native-runtime.md)）。

## 跨后端变更（原语 / 运行时）

- **顺序**：Native →（需要时）发布并 pin 自举锚点（`scripts/release/pin-bootstrap.sh`，独立
  `chore(bootstrap)` 提交）→ WASM；两端在同一轮内验收。只落一个后端不算完成。
- **验收**：native / wasm 各自的 effect / run 章节 + 对拍。原语登记点：
  `packages/shared/compiler-base/lib/Vunac/Base/Intrinsics.vuna`、`Vuna/Ir/RuntimeContract.vuna`、
  `Wasm/Runtime.vuna`（`rtImplOf`）、`Native/Runtime.vuna`（`nativeRtTarget` / `nativeRtValueArity`）。

## CI 口径（PR）

完整 PR 门禁由 CI 在开 PR 后执行；本地开发不要求先跑 `profile pr`。需要预览或复现：

```console
nix run .#vuna-dev -- verify plan --profile pr --changed origin/main   # 只读预览
nix develop .#check -c vuna-dev verify run --profile pr --changed origin/main
nix develop .#check-native -c vuna-dev verify run --profile bump       # 本地完整验收
```

- PR 的**必需检查是 `verify / gate`**：计划器按 `--changed` 的包图与 profile 选切片，matrix 按分片
  并行，`verify / gate` 收齐结论。
- 本地要跑完整层用 `--profile main` / `--profile bump`（手动 `gh workflow run verify.yml` 等价于
  `bump`），没有 profile 标签。`backends` / `native` 不进 PR 门禁：wasm 矩阵在合并队列与 bump 跑，
  native conformance 只在 bump。
- 分组与选择规则见 [`docs/reference/tooling/verify.md`](../../docs/reference/tooling/verify.md)
  与 [`docs/reference/process/github.md`](../../docs/reference/process/github.md)；性能问题按技能
  `perf-debug` 的增长率规程定位，不要用 CI 全量。

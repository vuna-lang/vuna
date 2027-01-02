# 流程与门禁

本页是开发、门禁、发版与质量策略的唯一真源；硬不变量见 [AGENTS.md](../AGENTS.md)，
架构见 [architecture.md](architecture.md)，自举与编译器细节见 [bootstrap.md](bootstrap.md)。

## 门禁

```console
# 本地：用 bootstrap.lock 锚点检查并测试整仓
scripts/gate.sh local

# 本地完整 PR 门禁：检查/测试 + 自举固定点（stage1/stage2）+ ASan 压力
scripts/gate.sh pr

# 单阶段动作（CI / 排障复用）
scripts/gate.sh anchor
scripts/gate.sh build-stage1 DIR
scripts/gate.sh stage1-elab DIR
scripts/gate.sh stage1-test DIR
scripts/gate.sh selfhost
scripts/gate.sh asan
scripts/gate.sh perf [ARGS...]
```

- 锚点解析顺序：`VUNA_COMPILER` 环境变量 → `.local/anchor/vuna` 缓存 →
  `nix build .#release-vuna`（消费 `bootstrap.lock`）。devShell 把 `VUNA_COMPILER` 指向
  `stage0-vuna`。
- 在仓库内测试时可用 `--stdlib packages/base/lib --runtime runtime` 覆盖安装布局；
  仓库外的安装产物从自身 vuna home（`<prefix>/lib/vuna/`）解析默认包、运行时与标准库。
- `scripts/vn.py test` 默认解析锚点；`--compiler` 可指定任意编译器。
- `scripts/vn.py check-selfhost` 用锚点编译当前编译器得到 stage1，再由 stage1 生成 stage2，
  断言两者产出的 LLVM IR 逐字节一致，并用 stage1/stage2 各跑一轮整仓测试。
- `scripts/vn.py asan` 用 ASan/UBSan/LSan 运行运行时压力程序。
- `scripts/vn.py perf` 记录 check / emit / build / 测试 / 自举 / 运行时的耗时与 RSS；
  性能数据是基线报告，不作为硬门禁（0.1 的 obs 门禁已随迁移归档）。
- 本地只验证目标行为和改动包，收尾或开 PR 前跑一次 `scripts/gate.sh local`；完整 `pr`
  由 CI 执行，不要在本地反复重跑全量自举链。
- 改 `packages/vuna` / 编译器源码前先确认锚点能编译新源码。快速验证：
  `VUNA_COMPILER=<anchor> ./scripts/vn.py test` 或
  `nix develop -c stage0-vuna test <包目录>`。
- 格式化：`nix fmt`（treefmt，覆盖 nix / toml / shell / json / md / py）。

## 开发与 PR

1. 在副 worktree 内从 `origin/main` 切 `<type>/<slug>` 分支，保持线性提交（主工作区只读）。
2. 改动后先验证目标行为，收尾跑 `scripts/gate.sh local`。
3. 按 `vuna-pr` 技能开 PR；CI 的 `verify / gate` 在 `nix develop` 中运行
   `scripts/gate.sh pr`，覆盖检查、整仓测试、自举固定点与 ASan。
4. 提交信息：`type(scope): 中文描述`，一次提交只做一件事。分支名用 `feat/`、`fix/`、
   `docs/`、`chore/`、`refactor/`、`test/`。`pre-commit` 可用
   `git config core.hooksPath .githooks` 启用（treefmt）。

## 发版与锚点

1. 发版前在 PR 中把 `vuna.toml` 的 `[workspace] version` 前进到新版本并合入 `main`。
2. 在 `main` 上手动触发 `release.yml`：读取版本与构建版本，运行
   `scripts/release/bootstrap.sh bootstrap`（stage0→stage3，断言 stage2 == stage3；stage2
   检查源码并跑整仓测试），`package.sh` 打包二进制、`package-source.sh` 导出源码归档，
   创建 tag / Release（带 `-` 的版本为 prerelease）。
3. 发布成功后同一 workflow 的 `anchor` job 调用 `scripts/release/pin-anchor.sh`，只提交
   `bootstrap.lock` 直推 `main`。
4. 迁移初始化：`v0.2.0-alpha.0` 的锚点产物是一次性用 clang 手动构建并作为 prerelease
   资产上传的，不经过 `release.yml`；以它初始化 `bootstrap.lock` 后，后续版本走上述自动链。
   手工构建/打包口径见 `scripts/release/package.sh` 的产物检查与
   `scripts/release/install-home.sh`。

## 质量策略

- 主要防线是类型系统：不变量用类型、闭合 enum 与穷尽匹配编码，让错误代码写不出来。
- 类型保证不了的写所属包 `vuna test` 测试：module case 与 `case.toml` 单 case / family
  均为一等形态，按隔离性、fixture 形状与开销选择。
- 端到端由现有测试、自举固定点与 ASan 压力覆盖，不另设常驻冒烟或大规模 golden 用例。
- 效应边界与单一入口由阶段检查和类型检查守住；工具链只有一个可执行入口。

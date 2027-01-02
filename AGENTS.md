# AGENTS.md — vuna 仓库入口

本文件是唯一必读入口。先读它和 `docs/architecture.md`，不要通读全仓。

## 项目定位

vuna 是以 **依赖类型 + 显式效应** 为核心的函数式编程语言。0.2 主线由单一源码树
`packages/vuna` 实现，使用 LLVM IR 后端与 C 运行时；编译器与工具链用 vuna 自己编写。
**目标：让错误的代码写不出来。** 不变量优先用类型、闭合 enum、穷尽匹配和新类型表达；
类型系统能保证的东西不写测试用例。项目未发布正式版，允许推翻旧实现。

文档只有一个真源：本文件记录硬不变量与工作约束；`README.md` 是首页与目录地图；`docs/`
下各页分别负责语言、架构、自举、性能、路线图与流程。

## 硬不变量

1. 锚点（`bootstrap.lock` 指向的预发布/发布产物，stage0）必须能编译当前源码；
   **不得手改 `bootstrap.lock` 的 sha256/url**，只用 `scripts/release/pin-bootstrap.sh` 更新。
   `v0.2.0-alpha.0` 是迁移时一次性手动 clang 构建的预发布锚点；之后走发布自动化。
2. 自举固定点：`scripts/vn.py check-selfhost` 验证 LLVM IR 逐字节固定点；发布链
   `scripts/release/bootstrap.sh` 断言 stage2 与 stage3 二进制一致。
3. 唯一编译路径：检查、精化与代码生成只有一套实现；唯一后端为 LLVM IR
   （`llvm-tpde` 只是本地加速路径，失败回退 `clang`），不新增第二套检查器/后端。
4. 单一 `vuna` 入口：`packages/vuna/apps/Main.vuna` 承载 `check` / `build` / `run` /
   `emit-llvm` / `test`；`base`、`test` 默认包源码、LLVM 运行时源码与
   `default-packages.toml` 随安装分发到 vuna home（`<prefix>/lib/vuna/`）。
   编译器在仓库外运行时从自身的 vuna home 解析标准库、默认包与运行时；仓库内可用
   `--stdlib` / `--runtime` 覆盖。语言层保持显式 `import Base.Prelude`，不隐式注入 Prelude。
5. 闭合集合用闭合 enum（需要遍历时 `deriving (Enumerate)`），消费点穷尽匹配；名字文本只作
   ABI/展示映射。
6. 跨层表示必须保留下游需要的语义信息；相关但不等价的表示不得折叠；表示变更时构造子、模式匹配、
   校验、codec 与所有消费方同步迁移；派生事实由单一来源维护。
7. 编译器自检必须通过（门禁命令与验证纪律见 `docs/process.md`）。
8. 过渡兼容必须登记在 `TODO.md`，写明允许版本、移除条件与验收方式；锚点升级后清理。
9. 正负语料只是过渡态：每个语料必须写明目的、后续去向与删除/改写条件；条件触发时在同一
   改动内转成类型保证或单元测试，或删除。

## 工作约束

- 开发流程、门禁命令、验证纪律与质量策略统一见 `docs/process.md`；开 PR 按 `vuna-pr` 技能。
- `main` 只读；改动都在副 worktree 内进行，从 `origin/main` 切 `<type>/<slug>` 分支，
  保持线性提交。
- 提交信息：`type(scope): 中文描述`，一次提交只做一件事。
- 改 `packages/vuna/apps/Main.vuna` 或编译器源码前先确认锚点能编译新源码；新语法先以旧语法落地。
- 快速验证：`VUNA_COMPILER=<anchor> ./scripts/vn.py test` 或
  `nix develop -c stage0-vuna test <包目录>`；收尾跑 `scripts/gate.sh local`。
- 格式化：`nix fmt`（treefmt，覆盖 nix / toml / shell / json / md / py）。

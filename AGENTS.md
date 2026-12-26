# AGENTS.md — vuna 仓库入口

本文件是唯一必读入口。先读它和 `docs/architecture.md`，不要通读全仓。

## 项目定位

vuna 是依赖类型 + 显式效应的函数式语言，编译器与工具链自举，单一 `vuna` 二进制。
**目标：让错误的代码写不出来。** 不变量优先用类型、闭合 enum、穷尽匹配和新类型表达；
类型系统能保证的东西不写测试用例。项目未发布，允许推翻旧实现。

## 目录

- `packages/prelude/`：Prelude 隐式内建模块；`packages/base/`：标准库
- `packages/compiler/`：编译器库；`packages/test/`：测试夹具库
- `packages/vuna/`：单一 `vuna` 应用入口（无 lib）
- `bench/` 手动性能工具；`vscode/` 编辑器扩展
- `docs/` 精简文档；`scripts/` 门禁与发布；`nix/` 构建图

Prelude / Base / Test 是三个默认包角色（包名 `prelude` / `base` / `test`）。默认提供者由 vuna home
的 `lib/vuna/default-packages.toml` 给出；根 manifest 可用 `[override.dependencies]` 整套覆盖
三个角色。用户依赖方向由 manifest 与 loader 强制，vuna 应用通过 `[app-dependencies]` 组合 compiler。

## 硬不变量

1. 锚点（`bootstrap.lock`，stage0）必须能编译当前源码；**不得手改 `bootstrap.lock`**，只用
   `scripts/release/pin-bootstrap.sh` 更新。
2. 自举链 fixed point：stage2 与 stage3 二进制逐字节一致；发布前必须用 stage2 检查源码通过。
3. 唯一动作类型是箭头行 `() ->{r} a`（动作值边界），入口 `main : () ->{r} a`；`() ->{} a` 就是纯。
   `io` 是编译器内部原语效应标记，不可被 handler 消去，只在入口执行；标准效应是普通效应：
   `console` / `clock` / `env` / `fs` 声明在 Prelude，`process` / `stdin` / `tty` 声明在 Base；
   默认实现由编译器内部运行时提供并在入口安装。不得在源码隐藏执行动作，不得在 Base 之外
   关闭宿主行；普通用户面只有标准效应 + handler，io 原语与默认实现不可见。
4. 唯一路径：检查、精化与代码生成只有一套 DT 路径，没有第二套检查器/后端。
5. 闭合集合用闭合 enum（需要遍历时 `deriving (Enumerate)`），消费点穷尽匹配；名字文本只作
   ABI/展示映射。
6. 单一 `vuna` 入口：编译器命令与 `test` 在一个二进制内；Prelude / Base / Test 默认源码随安装
   分发到 vuna home，编译器运行时从默认包清单加载，二进制不内嵌位置或精化产物；发布产物只有
   `vuna` 与 vuna home，不含 `.s`。
7. 编译器自检必须通过（见下节）。
8. 过渡兼容必须登记：为旧锚点 / 旧产物保留的路径依赖、环境兼容、行为分支或检查绕过，必须在
   `TODO.md` 写明允许版本、移除条件与验收方式；锚点升级后清理。
9. 跨层表示必须保留下游需要的语义信息：降级、转换、优化不得丢掉后续阶段仍需要的事实
   （如效应行、动作边界、arity、求值方式）；下游也不得靠类型形状、空行、默认值或 lambda
   角色反推补全。相关但不等价的表示不得折叠（如 `A -> (() ->{r} B)` 与 `A ->{r} B`）。
   表示变更时，构造子、模式匹配、校验、codec 与所有消费方必须同步迁移；派生事实由单一
   来源维护，不在消费点重建猜测。
10. 正负语料只是过渡态：每个语料必须写明目的、后续去向与删除/改写条件；条件触发时在同一
    改动内转成类型保证或单元测试，或删除。与锚点 / 版本绑定的兼容语料同时按第 8 条登记
    `TODO.md`。

## 门禁

```console
# 本地：stage0 检查全仓
scripts/gate.sh local

# PR：stage0 检查 + stage0 测试 + stage0 → stage1 → stage2 构建 + stage2 检查
# （CI 并行跑 stage0 / stage0-test / stage2 job，verify / gate 聚合）
scripts/gate.sh pr

# 发版：stage0 → stage1 → stage2 → stage3；固定点 + stage2 检查通过
scripts/release/bootstrap.sh bootstrap
```

- 门禁只看阶段检查；不要新增 profile、预算、ledger、spec 或大量 golden 测试。
- 禁止本地过度验证：本地只验证目标行为和改动包，收尾或开 PR 前跑一次 `scripts/gate.sh local`；
  不要在本地跑 `scripts/release/bootstrap.sh`、发布打包或重复全量自举链（fixed point 与发布产物由
  release workflow / CI 验证），也不要并发跑多个全仓门禁或为“保险”反复重跑。
- 全仓本地 / PR 自检是分钟级；迭代中先检查改动的包，结束或开 PR 前再跑完整门禁。
- 本地开发循环的快速验证用 stage0：`nix develop -c stage0-vuna test <包目录>`，不用 stage1
  验证。验证优先级：类型优先；类型保证不了的用所属包 `vuna test` 单元测试；端到端暂时由自举链
  覆盖，不设常驻冒烟目录。过渡语料规则见 `docs/tooling.md`。
- 改 `packages/compiler` 前先确认锚点能编译新源码。新语法先以旧语法落地。
- 格式化：`nix fmt`（treefmt，覆盖 nix / toml / shell / json / md / py）。

## 流程

- `main` 只读；改动都在副 worktree 内进行（主工作区只读），从 `origin/main` 切 `<type>/<slug>`
  分支，保持线性提交，开轻量 PR，绿灯后进合并队列；合并后拆除 worktree。
- 开 PR 按 `vuna-pr` 技能。
- 提交信息：`type(scope): 中文描述`，一次提交只做一件事。
- 要修改的模块整篇读；定位文本可用 `rg`，不要通读全仓。
- 文档只保留一个真源：`README.md`、`AGENTS.md`、`docs/` 下少量页面；改行为时同步精简文档，
  不复制实现细节与历史。

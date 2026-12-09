# 自举与种子

本页覆盖信任锚点 `seed-ocaml/` / `seed-native/`、自举链、rotation 流程、fixed point 与 TCB
边界。编译器分层见 [pipeline.md](pipeline.md)，测试与 CI 门禁清单见
[../tooling/testing.md](../tooling/testing.md) / [../tooling/testing-gates.md](../tooling/testing-gates.md)。

## 自举链

```text
seed-ocaml/（提交入库的多文件 OCaml 信任锚点：compiler 入口闭包，不含工具链）
  │  seed-ocaml/build.sh + ocamlopt
  ▼
vunac-seed（stage 0 编译器，来自 seed-ocaml/）
  │  vunac-seed pack --no-compile --out s1 compiler   （DT 逐模块 codegen：.ml + build.sh）
  │  sh s1/build.sh ./vuna-stage1                     （ocamlopt 链接 stage 1）
  ▼
stage 1 编译器
  │  ./vuna-stage1 pack --no-compile --out s2 compiler
  ▼
s1 == s2（文件集合逐字节）即 fixed point
  └ 另外：vunac pack .  （同一种逐模块 codegen → .output/，产品 CLI）
```

`nix/seed/rotate.sh` 用当前产品 CLI 生成临时种子后，也会用该种子构建出的编译器重新
`pack --no-compile --out` 并与种子 `diff -r`，要求逐字节一致后才替换 `seed-ocaml/`。

seed 与 `compile` / `pack` 的目录产物都由**同一个** DT split codegen 生成
（`Driver.SplitGen.generateDtSplitProgram`；输出模型见 [../backends/ocaml.md](../backends/ocaml.md)）：
每个源码模块一个 `.ml`，另有共享 runtime 模块、`Main.ml`、`build.sh` 与 `build-id`；
**不生成 `.mli`**。没有第二套输出模型或 `--split` 开关。

Nix 侧：`packages.vunac-ocaml-seed` / `packages.vunac-ocaml` 分别构建 stage 0 / stage 1
（宿主 native 的编译器是 `packages.vunac-native`）；**产品包默认由 stage 0 seed 构建**：
每个库包一个派生（`base` → `{obs, compiler-base, plugin-kit}` → `ir` → `target-ocaml` →
`compiler`），每个派生接上直接依赖的包状态并只 check 自己；每个插件派生按 manifest 的直接
依赖拷对应的库 store，只构建自己的包，`packages.vuna` 把产物拷进同一个 `bin/`，编译器插件也
用 seed 二进制。stage 1 只在编译器测试面（`seed-selfhost`、stage1 自检）使用，不参与产品包
构建；改 compiler 源码不会让产品包失效，新特性 / 性能通过 seed rotation 进入产品。
`checks.seed-selfhost` 守整条链。

## 种子策略

种子（`seed-ocaml/`）**提交入库**，是构建输入而不是构建产物。种子是**多文件文件集**：每个
vuna 模块对应一个 OCaml 模块（`.ml`），外加共享 runtime 模块、`build.sh` 与 `build-id`
（编译器身份，见 [cache.md](cache.md)）。种子**只覆盖 vunac 包**
（`packages/vunac/app/Main.vuna` 的 import 闭包 ∪ 本包 `[export].modules`），跨
`vuna-base` / `vunac-base` / `vuna-ir` / `vuna-target-ocaml`，并含内建的 native 后端
（`packages/vunac/lib/Vuna/Target/Native/`）；工具链（fmt / lint / repl / doc / test / lsp）
由编译器编译出来，不在信任锚点里。闭包规模以 `seed-ocaml/` 实际内容与 `nix/seed/files.txt`
为准。

硬性不变量：

> **当前入库的种子必须能编译当前的 vuna 源码，并且与当前源码同步。**

第二条由 PR 流程保证：改动 seed 闭包的 PR 必须在同一 PR 内轮换 `seed-ocaml/` 与
`seed-native/`，两个种子都不能落后。seed 闭包指 `packages/vunac/`、`packages/base/`、
`packages/compiler-base/`、`packages/ir/`、`packages/target-ocaml/` 的源码，以及
`packages/vunac/lib/Vuna/Target/Native/`（`seed-native/` 把它落成 `.s`）。
只改工具链（`packages/cli/`、`packages/toolkit/`、`packages/{fmt,lint,lsp,repl,dev,test}/`
等）、文档或测试夹具时不轮换。

`seed-selfhost` 的滞后报告只报告不失败（它守的是 `stage1 == stage2` 与「旧 seed 能编译当前
源码」），但 PR 策略要求 seed 闭包改动的 PR 滞后为 0：两个种子的 `diff` 都干净。CI 的滞后
报告与 `nix/seed/rotation.txt` / `nix/seed/rotation-native.txt` 元数据只用于审计。

轮换顺序与约束：

- 先轮换 `seed-ocaml/`（`nix/seed/rotate.sh`），再轮换 `seed-native/`
  （`nix/seed/rotate-native.sh`）；native rotation 用 OCaml 宿主（`vunac-ocaml`，native 后端
  已内建）；
- 如果新特性需要旧 seed 无法编译的新语法，先把特性实现成旧语法可编译的形式并轮换两个种子，
  再在同一 PR 内改用新语法（需要时再轮换一次）；不允许用「旧 seed 编译不了」作为跳过轮换的
  理由；
- **旧 seed 编不动当前源码**时先修好这一点：`nix build .#vunac-ocaml` / `.#vunac-native`
  必须能从旧种子构建出当前源码；
- 两个种子都在同一个 PR 内提交，各自（或合并成一条）独立成 `chore(seed): ...` 提交，不与
  特性提交混合；含 seed 的 PR 加 `seed` 标签并优先合并。`seed-ocaml/` 冲突不手选两侧：
  abort 后先 rebase 非 seed 提交，再重新 rotation；
- 种子只通过 **seed rotation** 更新；`seed-ocaml/` 与 `seed-native/` 下所有文件都是生成物，
  禁止手改。

## 种子轮换流程

```console
# 前提：当前 seed 能编译当前源码（否则先按「旧种子能编译新源码」规则把源码落到旧语法）
nix build .#vunac-ocaml --out-link result-compiler  # 固定二进制：out-link 可能指向旧产物
sh nix/seed/rotate.sh ./result-compiler/bin/vunac   # 生成 → TCB + fixed point 校验 → 替换 seed-ocaml/
nix develop .#check -c vuna-dev verify run seed-selfhost
git diff seed-ocaml/                            # 确认变化可解释（文件集 + 路径/代码变化）

# 同一 PR 继续轮换 native 种子
nix build .#vunac-ocaml-with-native --out-link result-compiler
sh nix/seed/rotate-native.sh ./result-compiler/bin/vunac
nix develop .#check-native -c vuna-dev verify run seed-native-selfhost
git diff seed-native/

git add seed-ocaml/ nix/seed/files.txt nix/seed/rotation.txt \
        seed-native/ nix/seed/files-native.txt nix/seed/rotation-native.txt
git commit -m 'chore(seed): 轮换 ocaml 与 native seed'
```

`nix/seed/rotate.sh` 在临时目录完成全部生成与校验：`vuna pack --no-compile --out "$tmp/seed"
compiler` → 按 `nix/seed/forbidden.txt` 断言 TCB → 用该种子构建并验证自生成 fixed point →
全部通过后才替换 `seed-ocaml/` 并写入 `nix/seed/rotation.txt`，因此中间失败不会破坏当前
信任锚点。TCB 黑名单只有 `nix/seed/forbidden.txt` 一份（由 `nix/seed/tcb-check.sh` 断言），
新增工具模块时追加到那里。替换步骤先把新种子复制到同目录临时路径，再用 rename 换入。

`checks.seed-native-selfhost` 验证 `seed-native → stage0 → stage1 → stage2` 的 fixed point；
rotation 本身只负责生成与 TCB，不运行 seed 二进制。

注意：种子必须从仓库根、以 `compiler` 为包目录生成（脚本已固定这一点），这样产物里嵌入的
源码路径保持一致。如果改的是**现有语法的语义**（而非新增语法），种子会按旧语义编译新编译
器，因此需要确认没有 seed 语义偏差；必要时先 rotate，再让编译器源码依赖新语义。

CI 用 `checks.seed-selfhost` 守不变量，并在同一次运行里报告滞后规模（不失败）：按
`nix/seed/tcb-check.sh` / `nix/seed/forbidden.txt` 断言 seed-ocaml / stage1 / stage2 都不含
工具模块，按 `nix/seed/tcb-allowlist.sh` / `nix/seed/files.txt` 断言 seed 文件集逐项一致，
并检查增量构建与行为抽查。

## 种子文件集

`seed-ocaml/` 由 `vuna pack --no-compile --out <tmp>/seed compiler` 产出，文件按包内模块路径
放在子目录，`seed-ocaml/build.sh` 的单元表列出全部编译单元。最终清单与数量以 `seed-ocaml/`
实际内容与 `nix/seed/files.txt` 为准，结构是：

```text
Vuna_runtime.ml                                   （运行时）
Vuna_deflocs.ml                                   （程序定义位置表；初始化时写进 runtime）
Base/Data/*.ml ... Base/Data/String.ml            （vuna-base 模块，依赖序）
Core.ml                                           （语言内建层 Core）
Vunac/Builtin/CoreState.ml                        （Core 内嵌精化产物，不透明数据）
Vunac/Base/Intrinsics.ml                          （编译器内置层）
Vunac/Elab/BuiltinEnv.ml ... Vunac/Driver/CompilerCli.ml   （编译器模块，依赖序）
Main.ml
```

- `Vunac/Builtin/CoreState.ml` 是 `Core` 的**精化产物**（`ModuleState` 规范编码 + 源摘要 +
  docstring），由 `vuna-dev builtin-artifact` 生成并入库（`checks.vuna-builtin-artifact` 守
  同步）；它在 seed 里是不透明数据，编译器启动时解码一次，不再 parse / resolve / elab
  `Core.vuna`。
- `Vuna_runtime`：`Target.Ocaml.Term.dtRuntime`（`bi_*` / `dtp_*` 等运行时），只留位置表的空
  引用与 `dt_set_locs`；`Vuna_deflocs`：`Target.Ocaml.Term.dtDefLocsUnit`（程序自己的位置表，
  初始化时调用 `Vuna_runtime.dt_set_locs`）。两者分开，程序的表变化不会改变 runtime 的
  `.cmx`。
- 每个源码模块一个 `.ml` 文件，路径是**完整模块名**（`Base.Data.List` → `Base/Data/List.ml`，
  `Vunac.Base.Intrinsics` → `Vunac/Base/Intrinsics.ml`）；OCaml 编译单元名是去掉包前缀后点转
  `_d` 的扁平名（`B_dData_dList` / `Base_dIntrinsics`），跨单元引用写 `Unit.name`。文件头
  **只** `open Vuna_runtime`。`List` 桥接（`dtp_unpack/pack`）放在声明 `List` 族的模块文件里；
  `Vunac/Base/Intrinsics.ml` 是内建声明的唯一真源。
- `Main.ml`：entry decls 的 datas + defs 与 `main` 钩子（入口文件里声明的 `data` 也必须发进
  `Main.ml`）。**不生成 `.mli`**。没有只为形状稳定而保留的空编译单元。

`seed-ocaml/build.sh` 由 codegen 生成，内部只有一份单元表（`@` 分隔并行层，其余行
`单元 源路径 直接依赖...`）。构建时先把源路径映射到 `.vuna-build/<单元>.ml`（gitignore 的
scratch），再在映射目录里编译 / 链接；调试信息与回溯里的文件名仍是单元名。干净构建一次
`ocamlopt` 编译全部 `.ml` 并链接；增量构建按内容哈希**按直接依赖分层**重编。编译 flag 统一
为 `-g -w -a+39 -warn-error +39`（warning 39 = unused rec，设 warn-error），并链接 `unix.cmxa`
——runtime 无条件依赖 Unix（`Unix.stat` / `gettimeofday` / `readlink` 等；语义与分类见
[../language/primitives.md](../language/primitives.md)）。

## 效应边界（无 manifest 门控）

`seed-ocaml/` 里没有工具链模块，但编译器自身需要文件读写。这条边界**不由 manifest 门控**：
没有 `[capabilities]` / `[trust]` / `[privileged]`，也没有宿主模块 import 门控；宿主原语的
可见性由 `@vuna@` 内部名规则给出——放行按**包归属**（第一方包清单，
`Frontend.Name.allowsInternalNames`），伪造 `lib/Base/X.vuna` 不受信。

- **seed 闭包不变**：seed 只含 vunac 包入口闭包；编译器与 base 的 Eff handler 直调隐藏
  宿主原语 `@vuna@prim_eff_*` / `@vuna@host@*`（`Eff []` 叶子）。动作类型是唯一的
  `Eff r a`，入口 `main : Eff r a`（行里的内建宿主标签由 entry 预装 handler，自定义效应必须
  先 handle 成 `Nil`），执行入口 `Core.runPure`。
- **任何包都可见纯原语面**：用户包、`test/corpus` 夹具、ad-hoc 文件都可以直接调用 `prim_*`
  （纯原语）；效果原语是隐藏名（`@vuna@prim_eff_*` / `@vuna@host@*`），只有第一方包可引用，
  只由 base 的 handler 与编译器 / 工具链内部使用。没有每包原语白名单、`unsafe` 定义级审计，
  也没有 REPL `--privileged`。
- **用户面唯一入口（不是门控）**：用户面经 `Base.Effect.Core.*` 标签 + handler 使用效果
  （`consolePrint` / `fsReadFile` / `selfExit` …）；宿主层细节留在隐藏原语与
  `Base.Effect.Core*` handler 内部（没有宿主别名模块）。见 [../language/effects.md](../language/effects.md) 与
  [../language/primitives.md](../language/primitives.md)。
- `Driver.CompilerCli.runIn`（`@vuna@prim_eff_runIn`）是唯一的进程执行入口（代码内部约定，
  不是能力检查）。

## 硬不变量

1. **当前 seed 必须能编译当前源码**——`checks.seed-selfhost` 守；
2. **stage1 == stage2**（文件集逐字节），即 fixed point；每次 CI 与 rotation 后都检查；
3. **`seed-ocaml/` 只含 vunac 包入口闭包**：工具链（fmt / lint / repl / doc / test / lsp /
   index）与 package manager 都不进 TCB。**入口闭包 = `app/Main.vuna` 的 import 闭包 ∪ 本包
   `[export].modules`**（loader 在入口就是包入口时把导出面当额外根、按 lib 语义加载），所以
   新增导出模块不需要改 `app/Main.vuna`；写侧完整性按导出面判，入口闭包一遍就写全，
   `checks.vuna-single-pass` 守。只服务工具链的模块一律放对应的工具链包（`packages/{cli,toolchain,toolkit,fmt,lint,lsp,repl,test,dev}`），不要为了工具链把
   它们加进 `[export]`；
4. 编译器自检：当前编译器必须能类型检查自己的源码（`checks.vuna-typecheck`，`vuna check .`
   走 DT）；
5. **唯一路径**：语言夹具、纯测试求值、包构建与 seed 全部走 DT（精化 + 擦除 codegen），
   没有可切换的检查器，也没有第二套 codegen。

## 相关阅读

- 编译链分层与各层入口：[pipeline.md](pipeline.md)
- 内建声明面、原语语义与宿主层：[../language/primitives.md](../language/primitives.md)
- 模块状态与编译器身份：[cache.md](cache.md)
- 测试体系：[../tooling/testing.md](../tooling/testing.md)；CI 门禁清单：[../tooling/testing-gates.md](../tooling/testing-gates.md)
- 子系统地图：[../../architecture.md](../../architecture.md)
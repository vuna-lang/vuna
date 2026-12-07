# 自举与种子（bootstrap）

本文覆盖信任锚点 `seed-ocaml/`、自举链、seed rotation 流程与 fixed point 的含义。编译器模块职责
见 [compiler.md](compiler.md)，测试与 CI 门槛见 [testing.md](testing.md) / [testing-checks.md](testing-checks.md)。

## 自举链

```text
seed-ocaml/（提交入库的多文件 OCaml 信任锚点：**compiler 包**入口的闭包，不含工具链）
  │  seed-ocaml/build.sh + ocamlopt（ocamlopt -c 逐模块 + 链接）
  ▼
vunac-seed（stage 0 编译器，来自 seed-ocaml/）
  │  vunac-seed pack --no-compile --out s1 compiler   （DT 逐模块 codegen：.ml + build.sh）
  │  sh s1/build.sh ./vuna-stage1                     （ocamlopt 链接 stage 1）
  ▼
stage 1 编译器
  │  ./vuna-stage1 pack --no-compile --out s2 compiler   （再生成一级文件集）
  ▼
s1 == s2（文件集合逐字节）即 fixed point
  └ 另外：vunac pack .   （同一种逐模块 codegen → .output/，
                                  ──build.sh/ocamlopt──▶ .output/bin/vuna，产品 CLI）
```

`nix/seed/rotate.sh` 用当前产品 CLI 生成临时种子后，也会用该种子构建出的编译器重新
`pack --no-compile --out` 并与种子 `diff -r`，同样要求逐字节一致后才替换 `seed-ocaml/`。

seed 与 `compile` / `pack` 的目录产物都由**同一个** DT split codegen 生成
（`Driver.SplitGen.generateDtSplitProgram`，入口 `Driver.Dt.Emit.dtSplitProjectParts`（接口路径 `dtSplitProjectWithIfaces`）；输出模型是
`Driver.Split.SplitFile` + `Driver.Split.buildScript`）：每个源码模块一个 `.ml`，另有共享
runtime 模块、`Main.ml`、`build.sh` 与 `build-id`（编译器身份）；**不生成 `.mli`**。
没有第二套输出模型或 `--split` 开关。

Nix 侧的对应关系：`packages.vunac-ocaml-seed`、`packages.vunac-ocaml` 分别构建 stage 0 / stage 1
（宿主 native 的编译器是 `packages.vunac-native`）；
**产品包默认由 stage 0 seed 构建**：每个库包一个派生（`base` → `{obs, compiler-base, plugin-kit, http}` → `ir` →
`target-ocaml` → `compiler` → `web` → `web-cli`），每个派生接上直接依赖的包状态并只 check
自己；每个插件派生按 manifest 的直接依赖拷对应的库 store，只构建自己的包
（`vuna-cli` / `vuna-toolchain` / `vuna-target-*` / `vuna-plugin-web` / `vuna-dev`），
`packages.vuna` 把产物拷进同一个 `bin/`，编译器插件也用 seed 二进制。stage 1 只在
编译器测试面（`seed-selfhost`、stage1 自检）使用，不参与产品包构建；改 compiler 源码
不会让产品包失效，新特性/性能通过 seed rotation 进入产品。`checks.seed-selfhost` 守整条链。

## 种子策略

种子（`seed-ocaml/`）**提交入库**，是构建输入而不是构建产物。种子是**多文件文件集**：每个 vuna
模块对应一个 OCaml 模块（`.ml`），外加共享 runtime 模块、`build.sh` 与 `build-id`（编译器身份，
见 [cache.md](cache.md)「编译器身份」）。种子**只覆盖 compiler 包**
（`packages/vunac/app/Main.vuna` 的 import 闭包 ∪ 本包 `[export].modules`）：工具链
（fmt/lint/repl/doc/test/lsp）由编译器编译出来，不在信任锚点里。当前闭包规模以
`seed-ocaml/` 实际内容与 `nix/seed/files.txt` 为准。

硬性不变量：

> **当前入库的种子必须能编译当前的 vuna 源码，并且与当前源码同步。**

第二条由 PR 流程保证：改动 seed 闭包的 PR 必须在同一 PR 内轮换 `seed-ocaml/` 与
`seed-native/`，两个种子都不能落后。

种子**必须**与当前源码保持一致：**任何改动 seed 闭包的 PR 都要在同一 PR 内轮换两个种子**
（`seed-ocaml/` 与 `seed-native/`），不把 rotation 推到后续 PR。seed 闭包指
`packages/vunac/`、`packages/base/`、`packages/compiler-base/`、`packages/ir/`、
`packages/target-ocaml/` 的源码；`seed-native/` 还包含 `packages/target-native/` 的运行时。
改动只有 target-native 时仍需跑两个 rotation，但 `seed-ocaml/` 的结果应与当前提交一致
（无 diff，作为确认）。只改工具链（`packages/cli/`、`packages/toolkit/`、
`packages/{fmt,lint,lsp,repl,dev,test}/` 等）、文档或测试夹具时不轮换。

`seed-selfhost` 的滞后报告仍只报告不失败（它守的是 `stage1 == stage2` 与「旧 seed 能编译当前
源码」），但 PR 策略要求 seed 闭包改动的 PR 滞后为 0：两个种子的 `diff` 都干净。CI 的
滞后报告与 `nix/seed/rotation.txt` / `nix/seed/rotation-native.txt` 元数据只用于审计。

轮换顺序与约束：

- 先轮换 `seed-ocaml/`（`nix/seed/rotate.sh`），再轮换 `seed-native/`（`nix/seed/rotate-native.sh`）；
  native rotation 用带 native 插件的 OCaml 宿主，见下面的「native 种子轮换流程」；
- 如果新特性需要旧 seed 无法编译的新语法，先把特性实现成旧语法可编译的形式并轮换两个种子，
  再在同一 PR 内改用新语法（需要时再轮换一次）；不允许用「旧 seed 编译不了」作为跳过轮换的理由；
- **旧 seed 编不动当前源码**时先修好这一点：`nix build .#vunac-ocaml` / `.#vunac-native`
  必须能从旧种子构建出当前源码；
- 两个种子都在同一个 PR 内提交，各自（或合并成一条）独立成 `chore(seed): ...` 提交，不与特性
  提交混合；含 seed 的 PR 加 `seed` 标签并优先合并。

走 PR 流程时，含 `seed-ocaml/` 的轮换 PR 加 `seed` 标签并优先合并；其他打开的 PR 在它合并后
rebase。`seed-ocaml/` 冲突不手选两侧：abort 后先 rebase 非 seed 提交，再重新 rotation。

- 种子只通过 **seed rotation** 更新：用当前产品 CLI 对 compiler 包做 DT split codegen，
  在临时目录完成 TCB、完整 allowlist、闭包数量与 fixed point 校验后才替换 `seed-ocaml/`，并写入
  `nix/seed/rotation.txt`（`nix/seed/rotate.sh`，失败不破坏工作树）；
- 模块状态缓存放在包状态目录（`<pkg>/.vuna/modules` 或 `VUNA_PKG_STATE`），两遍编译共用
  对象库，位置表路径由包上下文归一，fixed point 比较的是生成文件集；
- CI 用 `checks.seed-selfhost` 守不变量 1/2：`seed-ocaml/` 由 `packages.vunac-ocaml-seed` 构建；种子对
  **compiler 包**做 DT split 得到 stage1 文件集并构建；stage1 再生成 stage2 文件集，
  `diff -r` 逐字节一致；同时报告 seed 与当前源码生成结果的滞后规模（不失败），按
  `nix/seed/tcb-check.sh` / `nix/seed/forbidden.txt` 断言 seed-ocaml/stage1/stage2 都不含工具模块，按
  `nix/seed/tcb-allowlist.sh` / `nix/seed/files.txt` 断言 seed 文件集逐项一致，按
  `nix/seed/files.txt` 断言闭包清单与 `.ml` 数量，并检查增量构建与行为抽查；
- 如果新特性会让源码超出旧种子能编译的语法子集，必须先把特性实现成旧语法可编译的形式，
  rotate 种子后再在编译器源码里使用；
- `seed-ocaml/` 下所有文件都是生成物，禁止手改。

### 滞后报告与元数据

- `checks.seed-selfhost` 用 `LC_ALL=C diff -rq seed s1` 统计差异文件数，写入
  `$OUT/seed-lag.txt` 与 CI 日志，**不失败**；`checks.seed-native-selfhost` 同样输出滞后报告。
  门禁不因滞后失败，但改动 seed 闭包的 PR 必须把两个滞后都轮换到 0；
- `nix/seed/rotation.txt` / `nix/seed/rotation-native.txt` 记录上次 rotation 的时间、
  seed 闭包源码指纹、文件数、闭包数量与 git commit（两个 rotate 脚本写入）；只用于审计，
  不参与失败判定；
- 两个种子的 rotation 都独立成 `chore(seed): ...` 提交，不与特性提交混合；同一次 PR 的两个
  种子可以合并成一条提交。

## native 种子轮换流程

```console
# 前提：当前 OCaml 链能编译当前源码（checks.seed-selfhost）
nix build .#vunac-ocaml-with-native --out-link result-compiler
sh nix/seed/rotate-native.sh ./result-compiler/bin/vunac
# 脚本会跑 TCB + 更新 nix/seed/files-native.txt / rotation-native.txt
nix develop .#check-native -c vuna-dev checks run seed-native-selfhost
git diff seed-native/   # 逐文件确认 native 产物变化
```

`checks.seed-native-selfhost` 验证 `seed-native → stage0 → stage1 → stage2` 的 fixed point；
rotation 本身只负责生成与 TCB，不运行 seed 二进制。

## 种子轮换流程

```console
# 前提：当前 seed 能编译当前源码（否则先按「旧种子能编译新源码」规则把源码落到旧语法）
nix build .#vunac-ocaml --out-link result-compiler  # 固定二进制：out-link 可能指向旧产物
sh nix/seed/rotate.sh ./result-compiler/bin/vunac   # 生成 → TCB + fixed point 校验 → 替换 seed-ocaml/ 并写元数据
nix develop .#check -c vuna-dev checks run seed-selfhost  # fixed point 通过
git diff seed-ocaml/                            # 确认变化可解释（文件集 + 路径/代码变化）

# 同一 PR 继续轮换 native 种子（见上一节）
nix build .#vunac-ocaml-with-native --out-link result-compiler
sh nix/seed/rotate-native.sh ./result-compiler/bin/vunac
nix develop .#check-native -c vuna-dev checks run seed-native-selfhost

git add seed-ocaml/ nix/seed/files.txt nix/seed/rotation.txt seed-native/ nix/seed/files-native.txt nix/seed/rotation-native.txt
git commit -m 'chore(seed): 轮换 ocaml 与 native seed'
```

`nix/seed/rotate.sh` 在临时目录完成全部生成与校验：`vuna pack --no-compile --out
"$tmp/seed" compiler` → 按 `nix/seed/forbidden.txt` 断言 TCB → 用该种子构建并验证自生成
fixed point → 全部通过后才替换 `seed-ocaml/` 并写入 `nix/seed/rotation.txt`，因此中间失败不会破坏
当前信任锚点。TCB 黑名单只有 `nix/seed/forbidden.txt` 一份（由 `nix/seed/tcb-check.sh` 断言），
新增工具模块时追加到那里。替换步骤先把新种子复制到同目录临时路径，再用 rename 换入，
失败时保留原 `seed-ocaml/`。

注意：种子必须从仓库根、以 `compiler` 为包目录生成（脚本已固定这一点），这样产物里嵌入的
源码路径保持一致。如果改的是**现有语法的语义**（而非新增语法），种子会按旧语义编译新
编译器，因此需要确认没有 seed 语义偏差；必要时先 rotate，再让编译器源码依赖新语义。

## 锚点演进（中远期）

OCaml 种子是**当前唯一**锚点。方向是让 native 自举成熟后，用 native 后端的产物
（`vuna pack --no-compile --target native` 写出的 `.s` 文件集）承担下一段信任链；OCaml
后端在 native 自举稳定后可以作为远期退役目标。两者都不是当前行为，切换前必须先满足下面
的前提，并把代价写清楚。

**为什么是 `.s` 文件集。** 它只需要 `cc` / `as` / `ld`，不再需要 `ocamlopt`；同一 IR 的
输出逐字节确定（两次构建 `diff -r` 一致）；形状与现在的多文件种子同构（`runtime.s` +
每模块一个 `.s`），rotation diff 可以按模块审。`.L` / `.Llit_` 是文件局部符号、编号在模块
内累加，改一个模块不会让其它模块重编号。

**前提（未满足就不能切换）：**

1. native 自举通过：native 产物能编译编译器自身并通过行为验收（`backend-check --compiler
   native --scope selfhost`，读数与成本形状见 [native-selfhost.md](native-selfhost.md)）；
2. `stage1 == stage2` 的判据改写：两个 stage 都由同一 codegen 产生，固定点从此只证明
   **自洽回归**，不再有「两条独立实现互证」的成分；
3. 自举链的平台锁定被显式接受：`.s` 是 x86-64 Linux SysV 汇编，其它平台要么用发布的
   二进制锚点，要么不参与从零构建；
4. 若同时退役 OCaml 后端，跨后端语义差分只剩 suite + wasm 交叉 + Core 语义，oracle 缺口
   必须作为开放债务登记（[债务清单](https://github.com/vuna-lang/vuna/issues?q=label%3Adebt)）。

**规模边界。** 编译器自身的 `.s` 文件集实测约 143 个文件 / 45 MB / 189 万行（其中 lambda
体约 89 万行）；同口径 OCaml 种子是 158 个文件 / 9.5 MB / 5.4 万行。因此 `.s` 种子适合作为
**发布资产 + 哈希 pin**（或独立目录），不适合逐次提交进工作树；把它当「可读信任根」也不
成立，它买到的是「只依赖 cc 的可重建性」，不是可审计性。

**OCaml 后退的收尾。** 最后一份 OCaml 种子归档到 tag / release（对应
[architecture-target.md](../architecture-target.md) 不变量 8 的「历史源码级信任根保留归档」），
工作树里的 `seed-ocaml/` 由 `.s` 文件集替代；`seed-ocaml/` 的 TCB 黑名单、闭包断言与 rotation 脚本
随之改成对 `.s` 文件集的检查。

## 硬不变量

1. **当前 seed 必须能编译当前源码**——`checks.seed-selfhost` 守；不要求与源码逐字节同步；
2. **stage1 == stage2**（文件集逐字节），即 fixed point；每次 CI 与 rotation 后都检查；
3. **`seed-ocaml/` 只含 compiler 包入口闭包**：工具链（fmt/lint/repl/doc/test/lsp/index）与
   package manager 都不进 TCB。**入口闭包 = `app/Main.vuna` 的 import 闭包 ∪ 本包 `[export].modules`**
   （loader 在入口就是包入口时把导出面当额外根、按 lib 语义加载），所以新增导出模块不需要改
   `app/Main.vuna`；写侧完整性按导出面判，入口闭包一遍就写全，`checks.vuna-single-pass` 守。
   只服务工具链的模块一律放 `packages/cli/`（例：`Vuna.Dev.Ir.Dump`），不要为了工具链把它们
   加进 `[export]`——它们会随导出面进入 seed，越过「工具链不进 TCB」；
4. 编译器自检：当前编译器必须能类型检查自己的源码（`checks.vuna-typecheck`，`vuna check .`
   走 DT）；
5. **唯一路径**：语言夹具、纯测试求值、包构建与 seed 全部走 DT（精化 + 擦除 codegen），
   没有可切换的检查器，也没有第二套 codegen。

## 效应边界（无 manifest 门控）

`seed-ocaml/` 里没有工具链模块，但编译器自身需要文件读写。这条边界**不由 manifest 门控**：
没有 `[capabilities]` / `[trust]` / `[privileged]`，也没有宿主模块 import 门控；宿主原语的
可见性由 `@vuna@` 内部名规则给出（只有第一方包可引用）——放行按**包归属**（第一方包清单，
`Frontend.Name.allowsInternalNames`），伪造 `lib/Base/X.vuna` 不受信；同样不是 manifest 门控。

- **seed 闭包不变**：seed 只含 compiler 包入口闭包；编译器与 base 的 Eff handler 直调
  隐藏宿主原语 `@vuna@prim_eff_*` / `@vuna@host@*`（`Eff []` 叶子）。动作类型是唯一的
  `Eff r a`，入口 `main : Eff r a`（行里的内建宿主标签由 entry 预装 handler，自定义效应必须
  先 handle 成 `Nil`），执行入口 `Core.runPure`。
- **任何包都可见纯原语面**：用户包、`test/corpus` 夹具、ad-hoc 文件都可以直接调用
  `prim_*`（纯原语）；效果原语是隐藏名（`@vuna@prim_eff_*` / `@vuna@host@*`），只有第一方包可引用，
  只由 base 的 handler 与编译器/工具链内部使用。没有每包原语白名单、`unsafe` 定义级审计，
  也没有 REPL `--privileged`。编译器不检查内建的能力位。
- **用户面唯一入口（不是门控）**：用户面经 `Base.Effect.Core.*` 标签 + handler 使用效果
  （`consolePrint` / `fsReadFile` / `selfExit` …）；宿主层细节留在隐藏原语与
  `Base.Effect.Core*` handler 内部（没有宿主别名模块）。见 [effects.md](effects.md) §8.6 与
  [primitives.md](primitives.md) §7。
- **显式接受的损失**：宿主层 import 门控、每包原语白名单、`unsafe` 定义级审计、网络仅
  根包可用。
- `Driver.CompilerCli.runIn`（`@vuna@prim_eff_runIn`）是唯一的进程执行入口（代码内部约定，
  不是能力检查）。

## 种子文件集（当前）

`seed-ocaml/` 由 `vuna pack --no-compile --out <tmp>/seed compiler`（`nix/seed/rotate.sh` 在临时
目录执行，校验通过后替换 `seed-ocaml/`）产出，文件按包内模块路径放在子目录，`seed-ocaml/build.sh`
的单元表列出全部编译单元。最终清单与数量以 `seed-ocaml/` 实际内容与 `nix/seed/files.txt` 为准：

```text
Vuna_runtime.ml                                   （运行时）
Vuna_deflocs.ml                                   （程序定义位置表；初始化时写进 runtime）
Base/Data/Pair.ml ... Base/Data/String.ml         （vuna-base 模块，依赖序）
Core.ml                                           （语言内建层 Core）
Vunac/Builtin/CoreState.ml                        （Core 内嵌精化产物，不透明数据）
Vunac/Base/Intrinsics.ml                          （编译器内置层）
Vunac/Elab/BuiltinEnv.ml
  ... Vunac/Elab/Term.ml ...
  ... Vunac/Driver/CompilerCli.ml                 （编译器模块，依赖序）
Main.ml
```

- `Vunac/Builtin/CoreState.ml` 是 `Core` 的**精化产物**（`ModuleState` 规范编码 + 源摘要 +
  docstring），由 `vuna-dev builtin-artifact` 生成并入库（`checks.vuna-builtin-artifact` 守同步）；
  它在 seed 里是不透明数据，编译器启动时解码一次，不再 parse / resolve / elab `Core.vuna`。

- `Vuna_runtime`：`Target.Ocaml.Term.dtRuntime`（`bi_*` / `dtp_*` 等运行时），只留位置表的
  空引用与 `dt_set_locs`；`Vuna_deflocs`：`Target.Ocaml.Term.dtDefLocsUnit`（程序自己的
  位置表，初始化时调用 `Vuna_runtime.dt_set_locs`）。两者分开，程序的表变化不会改变
  runtime 的 `.cmx`。
- 每个源码模块一个 `.ml` 文件，路径是**完整模块名**（`Base.Data.List` → `Base/Data/List.ml`，
  `Vunac.Base.Intrinsics` → `Vunac/Base/Intrinsics.ml`）；OCaml 编译单元名仍是
  去掉包前缀后点转 `_d` 的扁平名（`B_dData_dList` / `Base_dIntrinsics`），跨单元引用写
  `Unit.name`。文件头**只** `open Vuna_runtime`（没有 open 链）。
  `List` 桥接（`dtp_unpack/pack`）放在声明 `List` 族的模块文件里；
  `Vunac/Base/Intrinsics.ml` 是内建声明的唯一真源。
- `Main.ml`：entry decls 的 datas + defs 与 `main` 钩子（入口文件里声明的 `data` 也必须发进
  `Main.ml`）。**不生成 `.mli`**。
- 没有只为形状稳定而保留的空编译单元。

`seed-ocaml/build.sh` 由 codegen 生成，内部只有一份单元表（`@` 分隔并行层，其余行
`单元 源路径 直接依赖...`）。构建时先把源路径映射到 `.vuna-build/<单元>.ml`（`.vuna-build`
是 gitignore 的构建 scratch），再在映射目录里编译/链接；因此调试信息与回溯里的文件名仍是
单元名。干净构建一次 `ocamlopt` 编译全部 `.ml` 并链接；增量构建按内容哈希**按直接依赖分层**
重编（层内并行，每模块 stamp 只含直接依赖的 `.stamp`）。编译 flag 统一为
`-g -w -a+39 -warn-error +39`（warning 39 = unused rec，设 warn-error），并链接 `unix.cmxa`
——runtime 仍无条件依赖 Unix（`Unix.stat` / `gettimeofday` / `readlink` 等；语义与分类见
[primitives.md](primitives.md)）。

## 相关阅读

- 编译器模块职责：[compiler.md](compiler.md)
- 内建声明面、原语语义与宿主层：[primitives.md](primitives.md)
- 子系统数据流与改动定位：[architecture.md](../architecture.md)
- 测试体系与 corpus：[testing.md](testing.md)；CI 门槛与 checks 清单：[testing-checks.md](testing-checks.md)
- 开放债务：[债务清单](https://github.com/vuna-lang/vuna/issues?q=label%3Adebt)

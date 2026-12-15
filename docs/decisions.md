# 已决取舍

本页记录**已决定、不再作为待办**的设计取舍。它们不是债务；改动这些取舍需要新的设计
决策，而不是修一个 issue。

债务与未实现能力在 GitHub issues 跟踪（查询 `label:debt`，文档引用写 `gh#N`）。

| ID | 取舍 | 位置 |
| --- | --- | --- |
| DEC-rig | 定义性相等不比 `rig`（擦除格子不参与类型相等） | [elaboration.md](reference/compiler/elaboration.md) §3 |
| DEC-nat | Nat 算术饱和到 `max_int`（因此 `Succ max = max`）；字面量按整数精确相等，不再有链长上限 | [elaboration.md](reference/compiler/elaboration.md) §2、[primitives.md](reference/language/primitives.md) §3.1 |
| 前端不支持清单 | guard / `\case` / 类型层 lambda / 模式宏与声明宏等已决边界；表达式模板宏已落地 | [syntax.md](reference/language/syntax.md) §11 |
| 无 manifest 能力门控 | `prim_*`（纯原语）任意包可直调；宿主效应原语是隐藏名；`@vuna@` 内部名只对第一方包（`vuna-base` / `vunac-base` / `vunac` / `vuna-obs`）放行，判据是包归属而非模块名前缀 | [effects.md](reference/language/effects.md) §8.6 |
| CPS 机器节点类型 | 机器级类型（`Control` / 续延 / `Step`）不进 `IrTy`；节点类型槽按表示落 `IrTyBoxed`（确定是堆对象）或 `IrTyOpaque`（连同类型面一起不可命名）。续延 binder 记 `IrTyFun dom ans`；空槽由 `Ir.Validate` 拒绝 | [ir.md](reference/compiler/ir.md)「已知边界」 |
| native 线程表固定 4096 槽 | 表容量与并发解耦（GC 按 `rt_thread_hi` 扫、槽在 join 时 CAS 复用）；上限显式 trap `too many threads`，不做动态扩容——真正的上限是内核 task 数 / 地址空间 | [primitives.md](reference/language/primitives.md) §6.2 |
| native 子进程 pid 表进程级 64 槽 | 语义正确的一侧（SIGALRM 要看到全进程的子进程）；写者一把 futex 锁、读者（信号处理器）不拿锁；槽满时收掉新子进程并报 `ProcessTooManyChildren` | [native-runtime.md](reference/backends/native-runtime.md) §4 |
| DEC-stack | 不用 stacked PR：phase 串行推进，有硬代码依赖时等前一 phase 合并进 `main` 再从 `origin/main` 切分支，每个 PR 一律 `--base main`；stack 在本仓库的合并队列里按独立 entry 处理，eject 与 retarget 的成本高于收益 | [github.md](reference/process/github.md)「合并队列」、技能 `vuna-phase` |
| DEC-phase-concurrency | 2 个 dev 槽（通用并发上限）；远端写归 orchestrator | 技能 `vuna-phase` |
| DEC-phase-remote | 远端写（push / PR / label / arm / enqueue / merge / teardown）只由 orchestrator 执行；phase agent 只改代码、跑验证、commit | 技能 `vuna-phase` |
| DEC-release-bundle | 发布分三段：bump PR（只改 `vuna.toml`，可审核发布说明）→ 合并后 `release.yml` 在**这个合并提交**上构建（自举链 → 打包 `vunac-<version>` → 用 `VUNA_BOOTSTRAP_LOCAL` 重建 `.#vuna`，保证编译器/插件/库包 store 同源）、把 tag 打在该提交上、建 Release → 自动开只改 `bootstrap.lock` 的锚点 PR 并 arm。构建失败只消耗一个版本号 | [release.md](reference/process/release.md) §7、[bootstrap.md](reference/compiler/bootstrap.md) |
| DEC-release-tag | tag 指向上面的构建提交，而不是构建期间可能前进后的 main HEAD；因为锚点 PR 在 tag 之后才合，tag 上的 `bootstrap.lock` 仍是上一版，故在 tag 上重建得到的代码与版本串相同、二进制字节不同（发布资产由本版 stage3 构建）。需要逐字节复现时以 Release 里的 `vunac-<version>` 作 stage 0 | [release.md](reference/process/release.md) §7.1 |
| DEC-release-platform | 发布产物只做 `x86_64-linux` 单平台：`vuna-` / `vunac-` 资产名带平台后缀，但不生成多平台矩阵；跨平台需求出现时先定产物命名、构建矩阵与缓存口径，再扩 | [release.md](reference/process/release.md) §7 |
| DEC-phase-bootstrap | 自举锚点只随发布前进：改动编译器闭包的 phase 不更新锚点，硬要求是锚点仍能编译该 phase 的源码；锚点更新是发布 PR 里的一次 `chore(bootstrap)` 提交（`scripts/release/pin-bootstrap.sh` 改写 `bootstrap.lock`），后续 phase 从新的 `origin/main` 切分支 | [bootstrap.md](reference/compiler/bootstrap.md)「自举锚点」 |
| DEC-deadslot | native 死槽清零保留：递归 / 带回边函数在指针槽最后一次读后写 0，让已死对象当轮可回收；`self` 产物约 +1.5 MB 文本是接受的代价。不做按槽 kind 的逐帧精确扫（保守根见 D3） | [native.md](reference/backends/native.md) §3 / §5.3 |
| DEC-nocompact | 不做移动 / 压缩 GC：精确根按槽 kind 过滤只省约 11% 的字。CPS 合成 binder 的 kind 已补（`IrTyBoxed` 区分「确定堆值」与「表示未知」），但剩余未知来自擦除多态（`IrTyVar` / 泛型 `IrTyOpaque`）与依赖符号，不是补 binder 注解能消掉的；移动 GC 还需要对象字段 pointer map 与逐 safepoint 栈图，留待表示层决策 | [native.md](reference/backends/native.md) §3 / §5.3 |
| DEC-native-eff | native 的无限制 one-shot handler 用**栈式续延（fiber / 栈段）**承载，不用 CPS 的堆闭包；`perform` 捕获或切换栈段，`resume` 恢复。理由：`Ir.Direct` 的 bind 融合只在 direct-style 调用约定下成立，堆续延每 op 0.2–2 KB 也无法靠 IR pass 消掉。代价：栈段表示与 token 显式性由 gh#637 的 P0 gate 定；wasm v1 保留 CPS | [native.md](reference/backends/native.md)、[ir.md](reference/compiler/ir.md) |
| DEC-wasmstack | wasm 不追浏览器默认 1 MB 栈：非尾深程序在 `.bench` 里显式 `targets=ocaml,native` 排除，不为了凑 wasm 覆盖改程序机制；`--stack-size` 只用于本地诊断 | [wasm.md](reference/backends/wasm.md) §8、[TIERS.md](../bench/programs/TIERS.md)「目标矩阵」 |
| DEC-opt | 优化级别只选 vuna 侧 IR 管线的集合与预算（`O2` = 既有链，产物逐字节不变）；OCaml / wasm 的 codegen 优化仍由 `cc` / `binaryen` 决定。`psScope` / `psCache` 声明可缓存性，但「中间表示不建域」政策不变，模块 IR 缓存在接入前不启用 | [pipeline.md](reference/compiler/pipeline.md)「优化级别与作用域」、[ir.md](reference/compiler/ir.md)「pass 表与观测」 |
| DEC-class-keyword | 类型约束声明关键字用 `class`：与 `instance` / `deriving` 组成 Haskell/Lean 同形三件套；不接受 `typeclass` / `interface` / `trait` 作别名 | [records.md](reference/language/records.md)、[syntax.md](reference/language/syntax.md) |
| DEC-log-ambient | 日志 / 观测开关保持 ambient 运行时配置（`VUNA_LOG*` / `VUNA_OBS*` / 原始 argv），不作为显式参数穿过 `Elab` / `Conv` / codegen 纯函数 | [observability.md](reference/tooling/observability.md) §1 O8/O13、[logging.md](reference/tooling/logging.md) |
| DEC-entry-module | 包入口 `app/Main.vuna` 是普通模块 `Main`：写接口、参与 `[layers]`、可被同包 app/test import；`main` 是私有程序入口绑定，永不出现在导出面，只有入口钩子执行它。匿名入口（ad-hoc / REPL）仍没有模块名、不写接口 | [packages.md](reference/tooling/packages.md)、[language.md](reference/language/language.md) |
| DEC-test-form | 包内测试只有两种产物：`case.toml`（family / sidecar）与导出 `case_*` 的模块（`<pkg>/tests/` 下，路径各段必须是模块名）；`case.toml` 目录剪断整棵子树，小写目录只继续找 `case.toml`、不产出模块 case；模块发现期静态解析，不执行 | [testing.md](reference/tooling/testing.md) §1 |
| DEC-test-target | 包内测试固定跑 native，不给 `vuna test` 加 `--target`；跨后端覆盖由 suite 的 `matrix` 承担 | [testing.md](reference/tooling/testing.md) §3 |
| DEC-builtin-artifact | 内建 `Core` 以**精化产物**（`ElabUnit` 规范编码 + 源摘要 + docstring）随编译器分发，不再内嵌源码；同一次精化另生成工具侧**表面投影**（导出表 + fixity）给 `toolkit-core`，工具不读完整 `ElabUnit`；产物都是**构建输出**（`vuna-core-state` 派生 / devShell 生成，不入库），真源只有 `Core.vuna`；产物不是缓存（没有运行时 fallback，坏了就是编译器坏了），身份 = codec 版本 + 源摘要，生成器自举占位由 `vuna-builtin-artifact` 打破，可重复性与载荷卫生由 `checks.vuna-builtin-artifact` 守 | [cache.md](reference/compiler/cache.md)、[pipeline.md](reference/compiler/pipeline.md) |
| DEC-closed-linear | 线性值是**封闭子集**：线性性按类型结构传播；非线性类型构造子不允许线性实参（`List Token` / `Eff r Token` 是类型错误），非线性族不允许 rig-1 字段；不做 multiplicity 多态（触发条件见 gh#97） | [types.md](reference/language/types.md) §5 / §9 |
| DEC-qty-affine | 仿射档写成 `(? x : A)`：运行时**至多一次**（0 次或 1 次都合法），`Rig` 是四值格 `0 / 1 / ≤1 / ω`；`rigJoin 0∨1 = ≤1`，声明 1 时由 `rigFits` 拒绝「只在部分路径消费」（`TC_LinearPartialUse`）。仿射 binder 不能绑定线性类型（允许不消费 ⇒ 令牌泄漏），也不引入 multiplicity 多态 | [types.md](reference/language/types.md)「QTT」 |
| DEC-mut-scope | 局部可变保留两档：`Mut*` 是可逃逸的 GC 所有权、操作在 `Eff r` + `MutOp` 下（长生命周期共享状态 / 与其它效应组合）；`Scoped*` 是纯的线性句柄，`Scope s` 的刚性 phantom 封印生命周期，闭包捕获被线性规则拒绝。不把 `Mut*` 整体改成线性：线性值进不了 `Eff` 的捕获环境，会切断 effectful 路径；`Scoped*` 是零 GC 友好的纯子集 | [effects.md](reference/language/effects.md)「可变数据」、[data.md](reference/language/data.md)「作用域句柄」 |
| DEC-llvm-exp | LLVM 后端曾作为实验性进程外插件存在，现已删除；不把 LLVM / MLIR 作为后端基础设施。 | git 历史、[architecture.md](architecture.md)「边界」 |
| DEC-core-apply | `$` / `|>` 是全局可见的核心应用算子：定义与 fixity 都在 `Core`；`++` 的 fixity 也在 `Core`，不再保留 `Base.Internal.Operator`。Loader 在名字解析前把完全应用还原成普通应用，保证与括号写法同等参与消歧 / 隐式提升 / 终止性分析 | [operators.md](reference/language/operators.md) |
| DEC-dollar-style | `recommended` 的 `dollar-application` 把右尾嵌套应用统一写成 `$` 链（每层都是最后一个实参，至少 2 个 `$`）；中缀操作数位置保持括号 | [lint.md](reference/tooling/lint.md) |
| DEC-cost-opt-in | `vuna cost` 是独立插件，**不进 `check` 默认路径**：复杂度不是类型健全性问题，代价分析只经显式命令与 nightly 基线门禁运行，不改变 `check` 的行为与耗时 | [cost.md](reference/tooling/cost.md) |
| DEC-cost-no-sig | 不把界写进签名、不做签名内验证、不在 iface 里存界：界是分析产物与差分基线，不是类型系统的一部分；`metric` 子句只描述尺寸度量 | [cost.md](reference/tooling/cost.md) |
| DEC-int64 | `Int` 固定 64 位二进制补码（`max_int = 2^63-1`，`min_int = -2^63`），`+ - *` 按 2^64 回绕；`Nat` 仍是 `0..max_int` 饱和，不扩到无符号全域。位运算 / 移位按 64 位定义（计数越界 = 0）。派生键（`Hash.digestInt` / `hashStr` / 预哈希）固定掩到 `2^62-1`，使哈希与缓存键跨编译器宽度稳定。64 位常量用 `Int.maxInt/minInt` 或目标级指令序列表达，源码不写 `2^63-1` 字面量 | [primitives.md](reference/language/primitives.md)「Int / Nat / 位运算」、[backends/native.md](reference/backends/native.md)、[compiler/bootstrap.md](reference/compiler/bootstrap.md) |
| DEC-regions | 包目录按区域分 `packages/{shared,compiler,tools}`：**shared** 是编译器与工具都直接消费的基础层（base / core / compiler-base / ir / plugin-kit / frontend / loader），**compiler** 是流水线、驱动与入口（= 编译器闭包），**tools** 是插件、产品入口与工具库（永不进编译器闭包）。区域是目录事实：依赖方向与源码面由 `checks/lib/tool-boundary.sh` 按目录断言，不维护包清单；CI 的 `side` 直接取包目录。不做拆仓（gh#805）：工具大量直接依赖 frontend / loader，`Vunac.Tool.*` 投影已把 Driver / Elab 的耦合收成一条可执行规则，拆仓只会把一次改动拆成两个仓的两次 | [architecture.md](architecture.md)「仓库分层」、[tool-api.md](reference/tooling/tool-api.md)、[verify.md](reference/tooling/verify.md) |
| DEC-manifest-identity | 依赖**路径**不进缓存身份：manifest 语义投影把 `path` 依赖的来源归一为 `path`，git / url 保留 `url@rev`；依赖根身份同样只哈希归一后的 manifest 文本。同源换目录不换接口地址与 `build-id`，也不触发自举锚点更新 | [cache.md](reference/compiler/cache.md)、[packages.md](reference/tooling/packages.md) |
| DEC-eff-row | 行条目是 `EffLabel f`，只放**有操作与 handler 的效应族**；`MutOp` / `HostOp` 是能力标记（擦除），不是用户可解释的效应族。每族一个实例、派发只按 key，行里没有实例名；需要多实例时用类型级 tag，不用 String。签名糖是 `HasEff e r =>`，显式证明写 `{w : Member e r}`。handler 的 opH 执行期间同族 send 跳过当前帧去找外层（self-masking），resume 清掩码、非尾 resume 在子句余下部分重新屏蔽；`handleScoped` / `handleSelf` 重入当前帧。`Eff []` 保持纯；本地可变保持值层直接原语 / `Scoped*`，不改成 handler（性能预算见 [performance.md](reference/tooling/performance.md)「效应行改动的性能预算」） | [effects.md](reference/language/effects.md)、[performance.md](reference/tooling/performance.md) |
| DEC-graph-values | 查询图扩展为「调度形状 + 生命周期元数据」：`Driver.Graph` 仍只做节点 / 边 / 分层与依赖方计数，值放会话级 `Driver.Compile.UnitMemo`（按输入摘要 62-bit 派生键），有字节预算（`VUNA_MEMO_MB`，缺省 64）与依赖计数 / 代际 / LRU 淘汰；I/O 与失效判定仍归对象库，命中语义不变。这是对 gh#159「图不保存状态」的修订：只把**可复算的值**放进内存，并从「不保存状态」收紧为「不保存 I/O 策略与失效判定」；预算与峰值 live 是显式交换，不是免费缓存（gh#1078） | [cache.md](reference/compiler/cache.md)「查询图的边界」、[performance.md](reference/tooling/performance.md) |

# 已决取舍

本页记录**已决定、不再作为待办**的设计取舍。它们不是债务；改动这些取舍需要新的设计
决策，而不是修一个 issue。

债务与未实现能力在 GitHub issues 跟踪（查询 `label:debt`，文档引用写 `gh#N`）。

| ID | 取舍 | 位置 |
| --- | --- | --- |
| DEC-rig | 定义性相等不比 `rig`（擦除格子不参与类型相等） | [core.md](core.md) §3 |
| DEC-nat | 超过 `natChainMaxValue` 的 Nat 链饱和成相等（预算 `convFuelBase + 4*depth`、`convFuelMax` 封顶） | [core.md](core.md) §3 |
| 前端不支持清单 | guard / `\case` / 类型层 lambda / 用户宏等已决边界 | [frontend-syntax.md](frontend-syntax.md) §11 |
| 无 manifest 能力门控 | `prim_*`（纯原语）任意包可直调；宿主效应原语是隐藏名（剩余缺口见 gh#104） | [effects.md](effects.md) §8.6 |
| CPS 机器节点类型 | 机器级类型（`Control` / 续延 / `Step`）不进 `IrTy`，机器 pass 的节点类型槽统一 `IrTyOpaque`；空槽由 `Ir.Validate` 拒绝 | [ir.md](ir.md)「已知边界」 |
| native 线程表固定 4096 槽 | 表容量与并发解耦（GC 按 `rt_thread_hi` 扫、槽在 join 时 CAS 复用）；上限显式 trap `too many threads`，不做动态扩容——真正的上限是内核 task 数 / 地址空间 | [primitives.md](primitives.md) §6.2 |
| native 子进程 pid 表进程级 64 槽 | 语义正确的一侧（SIGALRM 要看到全进程的子进程）；写者一把 futex 锁、读者（信号处理器）不拿锁；槽满时收掉新子进程并报 `ProcessTooManyChildren` | [native-runtime.md](native-runtime.md) §4 |
| DEC-stack | 不用 stacked PR：phase 串行推进，有硬代码依赖时等前一 phase 合并进 `main` 再从 `origin/main` 切分支，每个 PR 一律 `--base main`；stack 在本仓库的合并队列里按独立 entry 处理，eject 与 retarget 的成本高于收益 | [github-workflow.md](github-workflow.md)「合并队列」、技能 `vuna-phase` |
| DEC-phase-concurrency | 2 个 dev 槽（通用并发上限）；远端写归 orchestrator | 技能 `vuna-phase` |
| DEC-phase-remote | 远端写（push / PR / label / arm / enqueue / merge / teardown）只由 orchestrator 执行；phase agent 只改代码、跑验证、commit | 技能 `vuna-phase` |
| DEC-phase-seed | seed rotation 跟随真正改变 codegen 的 phase；每个 phase 独立满足「当前 seed 编译当前源码」，不假设后续 phase 补齐 | [github-workflow.md](github-workflow.md)「合并队列」 |

# 关键取舍

- **单一 DT 路径**：只保留一套检查器与代码生成路径。
- **单一入口**：`vuna` 一个二进制承载编译器与测试；工具命令收敛为 `elab/build/test`
  （`build --emit-only` 保留只产后端文件的路径）。
- **三库是默认包角色**：二进制不内嵌位置或精化产物；vuna home 的
  `lib/vuna/default-packages.toml` 提供 Prelude / Base / Test 默认源码。根 manifest 的
  `[override.dependencies]` 可整套覆盖三个角色（不通过普通 `[dependencies]`，不允许混用）。
- **发布极简**：发布只包含 `vuna` 与 vuna home，不产 `.s`；默认 app 是 pin 的上一版二进制。
- **效应显式化**：`() ->{r} a` 是唯一动作类型，未处理效应是类型错误；宿主行只在 Base 关闭。
  `Base.Effect.Kernel` 的 `performEffect` / `handleEffect` 包装层统一落到同一组底层原语
  （`keyId` 与 `EffSig` 由 lowering 填充）；空操作失败效应统一复用该模块的 `AbortOp`，
  `Error` / `ScopedError` / `Fs` / `Process` 不再各自维护 `data ...Op` 与 handler 记录；
  本地可变状态是 `mut` 空效应族；内部可变状态由 `with*` 关闭。Base 宿主原语挂各自能力效应行
  （`console` / `fs` / `env` / `clock` / `process` / `stdin` / `tty`，集合缩写 `host`），
  handler 子句共享残余效应行；测试宿主动作行暂保留 `HostOp` 过渡。
- **行式记录**：`Struct` 是唯一积表示（字段按 label 规范排序，行擦除）；名义记录用 `record`
  字段语法包住 `Struct`，运行时即 `Struct` 值；闭形字段访问静态定位，开行投影由调用点计算
  offset 证据，不再有 `HasField`。
- **统一族表示**：`data` / `record` / `newtype` 共用统一族声明与 `DtDataShape`；构造子应用只
  有饱和 `TCon`，记录类型应用是普通 `TGlobal`/`TApp` 脊，记录操作只保留 `TProj` / `TRecUpd` /
  `TProjAt`；字段元数据只从统一族声明派生一次（接口不再单独保存 `RecordMeta`）。
- **`if` / `case` 分工**：`if` 是 Bool 专用惰性条件快速路径（保留 IR switch / 标量优化），
  `case` 是通用穷尽模式匹配；两者都保留并在各遍历点显式接线，不互相展开。
- **自举锚点固定二进制**：`bootstrap.lock` 指向发布产物；stage2 == stage3 作为 fixed point。
- **门禁极简**：本地 stage0 构建的当前源码编译器 elab，PR stage1 elab，发版 stage2==stage3 + stage2 elab。
- **质量靠类型而非大语料**：不维护大规模 golden 测试，仅留极少量运行时冒烟。
- **调试信息接标准工具**：默认构建不产 DWARF，`.s` 保持逐字节确定、只含相对路径；显式
  `build --debug` 发射 DWARF 行表（只做行表，不做 Vuna 类型 / 变量 DWARF，也不另造 JSON
  Source Map）交给 gdb / addr2line / perf。运行时错误默认带 `file:line:col`，调用栈不自研。
- **观测收敛**：编译器观测只保留语言语义层的 span / mark / counter 与 Chrome Trace JSONL；
  CPU / 内存分析用 `perf` 等标准工具，不再维护自研采样器、分配归因与离线转换工具。
- **仓库为 agent 开发优化**：文档、规则和流程各保留一个真源，控制仓库总字节数。

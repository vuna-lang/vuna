# 关键取舍

- **单一 DT 路径**：只保留一套检查器与代码生成路径。
- **单一入口**：`vuna` 一个二进制承载编译器与测试；工具命令收敛为 `elab/build/test`
  （`build --emit-only` 保留只产后端文件的路径）。
- **三库是默认包角色**：二进制不内嵌位置或精化产物；vuna home 的
  `lib/vuna/default-packages.toml` 提供 Prelude / Base / Test 默认源码。根 manifest 的
  `[override.dependencies]` 可整套覆盖三个角色（不通过普通 `[dependencies]`，不允许混用）。
- **发布极简**：发布只包含 `vuna` 与 vuna home，不产 `.s`；默认 app 是 pin 的上一版二进制。
- **效应显式化**：`() ->{r} a` 是唯一动作类型，未处理效应是类型错误。`io` 是编译器内部
  原语效应标记，普通源码不可命名且不能被 handler 消去，只在入口执行；`console` / `clock` /
  `env` / `fs` 声明在隐式 Prelude，`process` / `stdin` / `tty` 声明在 Base。入口自动安装
  编译器注入的内部默认实现把剩余标准效应转成 `{io}`，用户 handler 可先拦截并产生纯结果。
  实例 tag / `mask @tag` 已删除；本地可变状态是编译器注入的 label-only 效应 `st s`，
  由内部作用域 helper 在 `withST` / `withSTPure`（以及 `withMut*` 包装）边界只关闭匹配的
  `st s`，句柄携带 `s` 且不能逃逸。
- **行式记录**：`Struct` 是唯一积表示（字段按 label 规范排序，行擦除）；名义记录用 `record`
  字段语法包住 `Struct`，运行时即 `Struct` 值；闭形字段访问静态定位，开行投影由调用点计算
  offset 证据，不再有 `HasField`。
- **ADT 字段标签是元数据**：构造子 `@{ ... }` 只记录显式字段的标签与位置索引，用于按名构造 /
  模式并降级到位置构造子与 `PCon`；不改 Core、运行时表示、覆盖算法，也不引入 ADT 投影/更新。
  显式字段 >= 4 的源码 `data` 构造子必须声明命名字段，且已声明命名字段的构造子在构造和模式处
  必须按名写（`C@{ ... }` / `C@{ .. }`）；降级后的位置构造子与 `PCon` 仍是按 0 起始声明索引的
  规范路径。
- **统一族表示**：`data` / `record` / `newtype` 共用统一族声明与 `DtDataShape`；构造子应用只
  有饱和 `TCon`，记录类型应用是普通 `TGlobal`/`TApp` 脊，记录操作只保留 `TProj` / `TRecUpd` /
  `TProjAt`；字段元数据只从统一族声明派生一次（接口不再单独保存 `RecordMeta`）。
- **`if` / `case` 分工**：`if` 是 Bool 专用惰性条件快速路径（保留 IR switch / 标量优化），
  `case` 是通用穷尽模式匹配；两者都保留并在各遍历点显式接线，不互相展开。
- **自举锚点固定二进制**：`bootstrap.lock` 指向发布产物；stage2 == stage3 作为 fixed point。
- **门禁极简**：本地 stage0 elab；PR 并行跑 stage0 elab、stage0 测试与 stage0→stage1→stage2 构建后的 stage2 elab；发版 stage2==stage3 + stage2 elab。
- **质量靠类型而非大语料**：类型优先；类型保证不了的用包内单元测试，端到端暂时由自举覆盖；
  正负语料只作有去向与删除条件的短期过渡态，不维护常驻冒烟或大规模 golden 目录。
- **调试信息接标准工具**：默认构建不产 DWARF，`.s` 保持逐字节确定、只含相对路径；显式
  `build --debug` 发射 DWARF 行表（只做行表，不做 Vuna 类型 / 变量 DWARF，也不另造 JSON
  Source Map）交给 gdb / addr2line / perf。运行时错误默认带 `file:line:col`，调用栈不自研。
- **观测收敛**：编译器观测只保留语言语义层的 span / mark / counter 与 Chrome Trace JSONL；
  CPU / 内存分析用 `perf` 等标准工具，不再维护自研采样器、分配归因与离线转换工具。
- **仓库为 agent 开发优化**：文档、规则和流程各保留一个真源，控制仓库总字节数。

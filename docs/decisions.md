# 关键取舍

- **单一 DT 路径**：只保留一套检查器与代码生成路径。
- **单一入口**：`vuna` 一个二进制承载编译器与测试；工具命令收敛为 `elab/build/test`
  （`build --emit-only` 保留只产后端文件的路径）。
- **三库随编译器分发**：二进制不内嵌精化产物，运行时只从 vuna home 加载随附的
  Prelude / Base / Test 源码；不可用环境变量或项目依赖覆盖。
- **发布极简**：发布只包含 `vuna` 与 vuna home，不产 `.s`；默认 app 是 pin 的上一版二进制。
- **效应显式化**：`() ->{r} a` 是唯一动作类型，未处理效应是类型错误；宿主行只在 Base 关闭。
- **行式记录**：`Struct` 是唯一积表示（字段按 label 规范排序，行擦除）；名义记录用 `newtype`
  字段语法包住 `Struct`，运行时即 `Struct` 值；闭形字段访问静态定位，开行投影由调用点计算
  offset 证据，不再有 `HasField`。
- **自举锚点固定二进制**：`bootstrap.lock` 指向发布产物；stage2 == stage3 作为 fixed point。
- **门禁极简**：本地 stage0 elab，PR stage1 elab，发版 stage2==stage3 + stage2 elab。
- **质量靠类型而非大语料**：不维护大规模 golden 测试，仅留极少量运行时冒烟。
- **仓库为 agent 开发优化**：文档、规则和流程各保留一个真源，控制仓库总字节数。

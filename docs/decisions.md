# 关键取舍

- **单一 DT 路径**：只保留一套检查器与代码生成路径。
- **效应显式化**：`Eff r a` 是唯一动作类型，未处理效应是类型错误；宿主行只在 base 关闭。
- **自举锚点固定二进制**：`bootstrap.lock` 指向发布产物；stage2 == stage3 作为 fixed point。
- **门禁极简**：本地 stage0 check，PR stage1 check，发版 stage2==stage3 + stage2 check。
- **质量靠类型而非大语料**：不维护大规模 golden 测试，仅留极少量运行时冒烟。
- **仓库为 agent 开发优化**：文档、规则和流程各保留一个真源，控制仓库总字节数。

# vuna 0.2 路线图

## 定位

本仓库是 vuna 0.2 编译器主线（2027-01 由 vuna-next 源码整体迁移而来）：

- 语言规范以本仓库自己的设计为准，规则见 `docs/language.md`；
- 标准库、运行时、CLI、诊断、测试都以本仓库为真源；
- 旧 vuna（0.1）源码归档在 tag `legacy/v0.1.1-alpha.19`，只作历史参考；
- 旧 vuna bench 不再作为验收门禁，使用自有测试、`scripts/vn.py perf` 与 ASan 压力。

## 0.2 验收标准

1. 语言规范、语法/类型规则、标准库文档完整；
2. 编译器自举固定点稳定（`scripts/vn.py check-selfhost`）；
3. 正负例测试、运行时测试、性能基线全部通过，且新增 0.2 特性测试；
4. 示例程序可编译、链接、运行，核心路径不依赖占位实现；
5. CLI 提供完整的 build/run/test 等基本工作流；
6. 仓库中不再混入“仅为旧仓库闭包而写”的兼容代码；
7. 版本号、changelog、迁移说明明确。

## 当前进度

已完成：

- **Phase 0：基线清理** — 删除旧 vuna bench 专用的 `Base.Container.*` / `Base.Effect.*` /
  `Base.Mut` 占位兼容层，移除 bench 验收门禁，确认 `seed/c/` 8 组 split-C 自举锚点；
- **Phase 1：正式前端与语法规范** — 建立语言参考初稿 `docs/language.md`；补充括号内
  `handle` 布局、`case` 分支 guards、限定名命名字段构造、`infix` 非结合/同优先级歧义
  检查，并补齐对应正负例；
- **Phase 2 起步：分支局部精化** — 类型存储加入作用域化 unification trail，`case` 分支
  在分支内统一索引约束并在结束时回滚（`Types.vuna` / `Infer.vuna` / `Specialize.vuna`），
  替换旧的 `scrutTy` 克隆方案。

当前验证：测试 **158/158 passed**，`scripts/vn.py check-selfhost` LLVM IR 固定点通过；
锚点为 `bootstrap.lock` 指向的 `v0.2.0-alpha.0` 预发布产物。已知语言边界统一记录在
`docs/language.md` 第 8 节。

## 后续计划

### Phase 2：类型系统与检查器原则化（进行中）

已完成：

- 依赖/索引类型 `case` 分支局部索引精化（正例 `indexed_case.vuna`，负例
  `indexed_branch_mismatch.vuna`）；
- 分支精化扩展到函数子句、lambda、`let`/`do` 模式绑定；`impossible`、覆盖相容性与
  分支体共享 trial unification + 模式推断探针（支持嵌套及跨参数索引矛盾；单态化对具体
  索引实例跳过不可达子句）。正例 `indexed_case.vuna`、`indexed_patterns.vuna`，负例
  `impossible_indexed_reachable.vuna`、`impossible_nested_case.vuna`；
- 覆盖矩阵携带依赖项表示，显式依赖 Pi binder 的参数模式精化会传播到后续依赖列（正例
  `indexed_case.vuna` 的 `explicitDependent`，负例 `indexed_binder_coverage.vuna`）；
- 局部多子句函数（`let`/`where`/`do let`）与 lambda 模式通过合成 `case` 接入统一模式
  矩阵；lambda 内递归调用纳入结构终止检查（正例 `local_clauses.vuna`、运行时
  `local_clauses.vuna`，负例 `local_nonexhaustive.vuna`）；
- QTT 线性使用路径敏感化：`if`/`case` 分支按 min/max 区间检查每条路径恰好使用一次
  （正例 `qtt_linear_paths.vuna`、运行时 `linear_paths.vuna`，负例
  `linear_branch_unused.vuna`、`linear_branch_twice.vuna`）；
- 记录形式化：位置记录模式/限定名位置构造、结构字段选择器函数 `R.field` / `Mod.R.field`
  已支持（运行时 `record_selector.vuna`，负例 `record_positional_arity.vuna`、
  `record_selector_missing.vuna`）；
- `So` 谓词索引：`Base.Basic` 提供 `So : Bool -> Type` / `Oh : So True`，支持按 Bool
  索引精化分支与不可达 `So False` 分支（正例 `so.vuna`、运行时 `so_pred.vuna`，负例
  `so_false_pattern.vuna`）；
- 类型级等式内置 `transport` / `eqSym` / `eqTrans`（正例 `equality_transport.vuna`）；
- 类型位置非负整数字面量解析为 `Nat` 构造子项，作用域内顶层函数索引表达式按饱和应用
  解析为未解释项并检查 arity（正例 `type_level_indices.vuna`，负例
  `type_level_index_mismatch.vuna`、`type_level_function_arity.vuna`）；
- 开记录类型尾变量参与剩余字段统一，修复 `{ x : T | r } -> ...` 解析歧义（正例
  `record_open_tail.vuna`、运行时测试，负例 `record_open_tail_mismatch.vuna`）；
- 跨模块 fixity 传递：模块作用域 fixity 表、`export` fixity、依赖先加载、导入过滤、
  本地覆盖、冲突报错与 `export module` 再导出（正例/运行时 `fixity_import`，负例
  `fixity_conflict`、`fixity_unexported`）；
- 参数化效应标签参与行统一：标签类型参数进入载荷类型并参与统一/克隆/自由变量/子效应，
  校验参数个数，操作实例化参数与行标签联动（正例 `effect_row_params.vuna`、运行时测试，
  负例 `effect_row_param_mismatch.vuna`、`effect_row_param_arity.vuna`、
  `effect_row_param_op_mismatch.vuna`）；
- lambda 多重量与类型标注：`\(0 x : T) =>` 擦除检查、`\(1 x : T) =>` 线性路径检查与
  参数类型标注约束（正例 `lambda_mult.vuna`、运行时测试，负例
  `lambda_erased_used.vuna`、`lambda_linear_unused.vuna`、
  `lambda_linear_twice.vuna`、`lambda_annotation_mismatch.vuna`）。

剩余工作按优先级：

1. **依赖类型与模式匹配完善**
   - 类型位置普通值常量索引与通用类型层函数归约（字面量与饱和函数索引项已支持）；
   - 等式类型推进到依赖 motive 的项索引 `rewrite`/替换/`J` 消除（类型级 `transport`/`eqSym`/`eqTrans` 已支持）。
2. **约束求解与字面量重载完整化**
   - 推理期统一收集约束再求解/泛化/特化，去掉 Infer/Specialize 中的形状特判与动态回退；
   - 支持多参数类型类、默认方法、条件实例等正式设计项，并控制单态化生成 C 体积。
3. **效应行与 QTT 补强**
   - 构造子字段多重量纳入检查，显式 `(0 ...)` 参数不占运行期 ABI；
   - handler 运行时帧/续延纳入引用计数生命周期。
4. **渐进边界与诊断**
   - 收敛无签名定义 `Any`、局部 let/lambda 单态推断等渐进边界并写入规范；
   - 明确错误码/错误类别与负例测试；清理前端遗留项（lambda 标注外部类型变量关联等）。

### Phase 3：标准库与运行时

- 从零设计 Vuna Next 正式标准库（`Prelude` + 模块化 `Data`/`Container`/`Effect`/`IO`），
  不继承已删除的 `Any` 占位兼容层；
- 补齐真实运行时语义：IO、文件系统、进程、环境、时间、字符串/数组/容器；
- 增补运行时正负例测试与 ASan/RC 验证。

### Phase 4：工具链与代码生成

- LLVM 后端（含 `llvm-tpde` 开发路径）、DCE、typed 去装箱与错误恢复；
- CLI：build/run/test 及可选的 fmt/lint；
- 包/模块加载、依赖、增量缓存按需要完善；
- 自举固定点、性能/RSS 基线（`docs/performance.md`）持续跟踪；
- 发布脚本与可复现构建。

### Phase 5：0.2 发布

- 验证 `bootstrap.lock` 锚点与新一版发布产物；
- 全量测试/自举固定点/性能基线；
- 完善 README、语言规范、标准库文档、changelog、迁移文档；
- 打 0.2 tag 并记录与旧 vuna 的差异。

## 剩余兼容债

- 类型中的整数字面量/`[row]` 等仍是占位解析，类型层仅内建 `Plus` 归约；
- 无签名顶层定义与部分导入/导出路径仍保留历史渐进/兼容逻辑，随 Phase 2 清理；
- 旧 WIP 兼容分类与快照已归档到 git 历史，不再作为 0.2 主线待办。

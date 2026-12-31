# 基准用例的机制分层

每个用例放在某个 `t<N>/` 层下，`t<N>` 就是它的 tier。tier 是**累积**的：一个用例
所需的最高机制决定它的层级，所以诊断从 T0 往上走，第一个不达标的 tier 就是问题
所在。每个用例本身是 `t<N>/<name>/` 子目录；目录名同时是用例名与基线 JSON 的键，
tier 取它的父目录名。

```
bench/programs/
  vuna.toml            # 全部用例共用的独立包上下文（只依赖默认 base 包）
  t0/ ... t10/ t12/    # 每层一个目录；层内每个用例一个 <name>/ 子目录
  t0/startup/          # <name>.vuna / .out / .bench + 手写 C 对照 <name>.c
```

## 层级

| tier | 机制                                         | C 对照                            | 用例                                                                                                                                                                                                                                                      |
| ---- | -------------------------------------------- | --------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| t0   | 地板与入口                                   | 裸 syscall                        | `startup`                                                                                                                                                                                                                                                 |
| t1   | 标量算术与循环                               | `-O2` C                           | `arith` `nat_bits` `float_math` `scalar_xor` `scalar_muladd` `scalar_divconst` `scalar_idiv` `scalar_divsigned` `scalar_cmp` `scalar_bit` `scalar_ilp`                                                                                                    |
| t2   | 控制流与尾调用                               | `-O2` C                           | `micro_tco` `tco_mutual` `tco_wide` `tco_args` `tco_unrotated` `tco_arity6` `tco_narrow_wide` `tco_nat` `state_machine`                                                                                                                                   |
| t3   | 调用约定与闭包                               | `-O2` C                           | `closures` `micro_apply` `micro_apply_dyn` `micro_capture` `micro_partial` `micro_curried_def` `micro_overapply` `micro_args8` `micro_closure8` `micro_record_dispatch` `closure_pipeline`                                                                |
| t4   | 数据表示（record / variant / array / Vec）   | `-O2` C                           | `records` `array` `micro_alias_record` `micro_boxed_record` `variants_payload` `micro_variant_wide` `micro_vec`                                                                                                                                           |
| t5   | 分配与 GC（年轻代 / 晋升 / 大对象 / 存活集） | `-O2` C（`gc_large_live` 无对照） | `gc_low_live` `gc_pressure` `gc_retain` `gc_array_churn` `gc_promote` `gc_large_obj` `gc_large_live` `gc_size_churn` `scoped_region` `scoped_string` `scoped_array` `scoped_closure` `scoped_cross_pkg` `scoped_escape` `borrow_read_loop` `service_loop` |
| t6   | 容器与算法                                   | `-O2` C                           | `list_recursion` `list_hof` `hashmap` `hashmap_remove` `hashmap_collide` `queue` `sorting` `sort_lib`                                                                                                                                                     |
| t7   | 文本（扫描 / 切分 / 解析 / 编码 / 插值）     | `-O2` C                           | `micro_concat` `string_ops` `text_scan` `text_split` `text_parse` `micro_interp`                                                                                                                                                                          |
| t8   | 效应运行时                                   | `-O2` C                           | `eff_tick` `eff_deep` `eff_deepseq` `eff_bracket` `eff_nested` `eff_host` `eff_install` `eff_entry_host` `eff_payload`                                                                                                                                    |
| t9   | 类型类与多态                                 | `-O2` C / 单态对照                | `classes` `class_hkt` `class_num` `class_hasfield`                                                                                                                                                                                                        |
| t10  | 可变状态与原地容器                           | `-O2` C                           | `micro_mut_ref` `mut_dyn` `mut_point_update` `mut_borrow_update` `mut_array_update` `arena_chain` `ref_read`                                                                                                                                              |
| t12  | 宿主边界（IO）                               | C syscall                         | `host_clock` `host_env` `fs_roundtrip`                                                                                                                                                                                                                    |

## 机制覆盖矩阵

每个机制至少有一个用例；`micro_*` 只激活本层机制的最小形状，用于算**本层相对上一层**
的增量；其余是真实程序，也压到下层机制，用于验收。

| tier | 机制                                       | 用例                                         |
| ---- | ------------------------------------------ | -------------------------------------------- |
| t3   | 定义返回 λ / 柯里化 arity 展开             | `micro_curried_def`                          |
| t4   | 多字段 record / 更新 / 投影                | `records`                                    |
| t4   | `alias` / 自动去装箱 / `boxed` 表示档位    | `micro_alias_record` `micro_boxed_record`    |
| t4   | 带 payload 的递归 variant / tag 分派       | `variants_payload` `micro_variant_wide`      |
| t4   | 不可变 Array（COW set / get / length）     | `array`                                      |
| t4   | `Vec` / `Fin`（索引运行时擦除）            | `micro_vec`                                  |
| t5   | 低存活集、年轻代分配                       | `gc_low_live` `gc_pressure`                  |
| t5   | 高存活集 / major 回收                      | `gc_retain`                                  |
| t5   | 大对象 churn                               | `gc_array_churn` `gc_large_obj`              |
| t5   | 晋升 / 老化                                | `gc_promote`                                 |
| t5   | 登记逃逸边界与 region 生命周期读数         | `scoped_escape`                              |
| t5   | 借用只读字读 / 零 GC 长期循环              | `borrow_read_loop`                           |
| t5   | 请求级 region 重置 / 动态容器与 owned 复用 | `service_loop`                               |
| t6   | List 递归与高阶组合                        | `list_recursion` `list_hof`                  |
| t6   | Map / 哈希碰撞                             | `hashmap` `hashmap_remove` `hashmap_collide` |
| t6   | Queue                                      | `queue`                                      |
| t6   | 排序                                       | `sorting` `sort_lib`                         |
| t7   | 拼接 / repeat / substring                  | `micro_concat` `string_ops`                  |
| t7   | 逐字节扫描                                 | `text_scan`                                  |
| t7   | split / join / lines / trim / search       | `text_split`                                 |
| t7   | parseInt / parseNat / strFromInt           | `text_parse`                                 |
| t7   | 模板插值降级                               | `micro_interp`                               |
| t8   | 浅续延 perform / resume                    | `eff_tick`                                   |
| t8   | 深续延捕获 / 顺序 perform                  | `eff_deep` `eff_deepseq`                     |
| t8   | bracket / cleanup                          | `eff_bracket`                                |
| t8   | handler 嵌套 / answer row / 入口宿主       | `eff_nested` `eff_host` `eff_entry_host`     |
| t8   | 每轮安装 handler                           | `eff_install`                                |
| t8   | 带 payload 的 op                           | `eff_payload`                                |
| t9   | 约束多态 / 多方法字典                      | `classes`                                    |
| t9   | HKT / 父类约束 / 单子管线                  | `class_hkt`                                  |
| t9   | 自定义 `Num` / `FromInt`                   | `class_num`                                  |
| t9   | 开行结构泛型字段访问                       | `class_hasfield`                             |
| t10  | `STRef`                                    | `micro_mut_ref`                              |
| t10  | `MutDynArray` 容量增长                     | `mut_dyn`                                    |
| t10  | `Mut` owned 内联字段原地更新               | `mut_point_update`                           |
| t10  | `Borrow`/`BorrowMut` 作用域借用原地更新    | `mut_borrow_update`                          |
| t10  | `MutArray` 定长内联数组原地读写            | `mut_array_update`                           |
| t10  | typed `Arena` 稳定 `NodeId` 扩容/遍历      | `arena_chain`                                |
| t10  | `Ref` 共享不可变间接只读                   | `ref_read`                                   |
| t12  | Clock 宿主效应                             | `host_clock`                                 |
| t12  | Env 宿主效应                               | `host_env`                                   |
| t12  | Fs 读写 / 删除                             | `fs_roundtrip`                               |

## 目标

所有用例只在 native 目标上运行。`Base.Container.MutDynArray` / `Arena` 的扩容在容量足够时早退；
内联容器与 arena 默认使用 owned 缓冲区（非 GC 堆），其扩张与遍历不产生 GC 分配。

## 用例类型

- `micro_*`：只激活本层机制的最小形状，用于算**本层相对上一层**的增量。
- 其余：真实程序，也压到下层机制，用于验收。
- 判定：先看 micro 的增量定位机制，再看 real 的绝对值判定整体。

## 新增用例

一个用例需要一个 `t<N>/<name>/` 目录，目录内放：

| 文件              | 作用                                                     | 必需 |
| ----------------- | -------------------------------------------------------- | ---- |
| `<name>.vuna`     | vuna 实现                                                | 是   |
| `<name>.c`        | 手写 C 对照（N 从 argv 读，sidecar 写 `n=`）             | 是   |
| `<name>.out`      | golden（各端输出必须逐字节一致）                         | 是   |
| `<name>.bench`    | `ops=` / `n=` / `repeat=` 等 sidecar 元数据              | 是   |
| `<name>.bench` 键 | 作用                                                     | 必需 |
| `ops=N`           | 每操作数（报 wall/cpu 的 ns/op）                         | 否   |
| `n=N`             | 传给 C 对照的 argv（可含多个参数）                       | 是   |
| `repeat=N`        | 单次采样内重复次数（小项用）                             | 否   |
| `timeout_x=N`     | 超时 = N × 参照耗时（C 对照；没有 C 时取第一个被测后端） | 否   |
| `timeout_ms=N`    | 绝对超时（优先于 `timeout_x`）                           | 否   |
| `cc_flags=...`    | 额外 cc 参数（如 `-fwrapv`、T0 的 `-nostdlib`）          | 否   |
| `c=path`          | 额外参与 C 对照链接的 C 源（相对用例目录）               | 否   |

约束：

1. 一个屏幕能读完；2. 有 `ops=` 单位；3. 各端输出与同一份 golden 逐字节一致；
2. 计时必须随 N 增长（不能被常量折叠成空循环）；5. `n=` 必须让 C 对照产生同样的工作量，
   且 `vuna Int` 是 64 位补码——输出依赖回绕时 C 侧配 `cc_flags=-fwrapv`（同为 2^64 回绕）。

附加约束（本分层新增）：

6. **派生 / 哈希类用例不要输出原始 hash 值**，只输出 `HashSet.size`、比较次数、
   `show` 长度这类稳定量，避免后端实现细节污染 golden。
7. **宿主用例**：Fs 路径放 `${TMPDIR:-/tmp}`，不写仓库；宿主 IO 只比 CPU 行，
   墙钟受 OS 调度影响。
8. **每个新增用例都要有 `<name>.c`**（效应用例的 C 对照做等价循环 / 内联 handler）；
   `bash bench/lib/verify-c-refs.sh` 必须通过。

`--check` 对墙钟、CPU、RSS 三个指标都判定；宿主繁忙时墙钟会整体抬升，先看 CPU 行。
每个 `micro_*` 的「本层增量」对三个指标同样成立：先看 micro 的增量定位机制，再看 real 的
绝对值判定整体。

加用例不需要改 `bench/run.sh`：发现逻辑按 `t*/*/<name>.vuna` 自动收集（文件名 stem
必须与用例目录名一致；目录里的其他文件不参与发现），同名用例出现在两个目录下会直接
报错（会撞基线键）。写完 C 对照后先跑 `bash bench/lib/verify-c-refs.sh`：它按 `run.sh`
同样的口径（`-O2` + sidecar 的 `cc_flags`、`n=` 作 argv）全量编译并比对 golden。

## 已知未覆盖（有意）

- **Process / Stdin / Tty / Net / Exit**：耗时或输出由 OS / 终端 / 网络环境决定，runner
  没有 per-case stdin/env 隔离；Console 已由 t8 覆盖。

# DEC-koka-effects：Koka 式统一效应系统

> 状态：**已决定，未实现**。当前实现仍是 `Eff r a` 动作 monad（[effects.md](../reference/language/effects.md)）。
> 落地拆分与依赖见 epic gh#1122 的子 issue；本页只记录已定的模型、理由与回退条件。
> 索引在 [decisions.md](../decisions.md)。

## 1. 结论

效应是**箭头类型的一部分**（`a ->{r} b`）：行可推断、可多态，纯函数是空行。用户面不存在
`Eff` 包装、`do` / `<-` / `pure`（`HasEff` / `Member` 证明已删除）。`effect` 声明是「name + 每操作
签名」，handler 是一等值，`with` 作用域是主形态。

消失的只有 `Eff` 这个动作 monad；`Monad` 这个类保留（见 §5）。

## 2. 行模型

- **行 = 唯一 entry 的集合 + 尾**：`Row` 是擦除索引；`[A,B] ≡ [B,A]`，重复折叠。
  内核是 `Vunac.Core.Row`，与记录共用同一套集合代数（contains / subset / delete / union /
  prepend）；`DEC-row-set` 是这一层的决策。
- **entry 形状**：
  - effect：`Effect name tag`，tag 是类型级实例标签；
  - record：`Field label Type`；
  - 标记：`st` / `io` 之类的擦除标记。
    内核只按 entry 相等做集合运算，不认识 effect 语义。
- **唯一性在消费层**：行合一按集合（重复折叠），但 handler 安装与 record 声明拒绝重复
  `(name, tag)` / label（`TC_DuplicateEffectInstance` / `TC_DuplicateField`）。因此用户面不会
  出现重复 entry，**不需要多重集**。
- **子效应**：`r1 ⊆ r2` 是集合包含 + 尾；只在 check 方向插入 weakening，推理方向不猜。
- **删除**：handler 作用域结束时做集合差；`io` 不归约（只有 entry 能关闭宿主行）。

### 2.1 多实例用 tag，不用重复 label

同一个 effect 需要多层 handler 时，用不同的 tag 区分：

```vuna
with console "mock"
  with console "real"
    print "hi"          -- 未注解：最近活跃实例（mock）
```

- 两个 handler 装的是 `Effect "console" "mock"` / `Effect "console" "real"` 两个不同 entry，
  行仍是唯一 entry 的集合。
- 同一个 tag 重复安装是类型错误。
- 未注解的操作解析到**最近活跃实例**；显式 tag 可覆盖。
- `mask` 因此是**作用域行减法**：body 的行去掉被 mask 的 `(name, tag)`，结果行恢复；
  body 内同族操作只能命中另一个 tag。

理由：Koka 的重复 label（`<exn,exn>`）本质上是「用位置编码实例」。vuna 想在底层与记录
共用同一个行内核，就必须保持「唯一 entry 的集合」；编码实例的职责交给 tag。代价是匿名嵌套
不可用（内层 handler 必须命名），换来的是不需要多重集合一、不需要等级算术、也不需要
`mask` 的特殊注入规则。

## 3. `effect` 声明与 handler

```vuna
effect console
  fun print  : String -> Nat      -- 尾恢复：handler 恰好 resume 一次
  fun eprint : String -> Int

effect ask(a)
  ctl ask : Unit -> a             -- 一般续延：可 resume 0/1/多次
```

- **续延域 = 操作返回类型**：handler 子句 `ctl ask() k -> ...` 里 `k : a -> ...`。
  删除 `resIdx` 与 opaque 续延域那套表示 hack。
- **操作种类**：`fun`（尾恢复）/ `ctl`（一般续延）/ `val` / `final ctl`。v1 只要求前两类。
- **handler 是一等值**：`handler{...}` 可以存、可以传；`with` 是作用域糖。scoped handler 的
  action 参数需要 rank-2，按 Koka `inferHandler` 的做法从 handler 类型里取出 action 类型
  标注合成 lambda，不要求用户写 rank-2 注解。
- **子句体在被处理标签之外运行**（与当前 self-masking 同向）；`inject` 用于把效应重新注入
  结果行，`finally` 用于作用域退出 / abort 的 cleanup。
- **answer-row**：`ctl` 子句体本身可以是效应动作，frame 保持安装到 answer 完成。

## 4. 箭头行、推断与落点

- **写法**：`a ->{r} b`；行内标签逗号分隔，尾行写 `|e`（`{console|e}`）；不写 `|e` 是闭行，
  省略整个行是 `total`。
- **落点**：每个箭头携带它自己那次应用的效应；定义的 body 效应落在**最后一个**箭头
  （参数齐全才运行）；参数位置的箭头描述回调被调用时的效应。非最后箭头上的注解按部分应用
  检查（`TC_EffectArrowPlacement`），不静默接受。
- **推断**：无签名绑定从 body 推断行并泛化；有签名按签名 checking，body 行必须是签名行的
  子集；递归组先假设签名行再收束。行合一需要 fresh 尾 / 最一般解（现有实现只有「两侧都开
  且都有剩余时不猜」），occurs 要扩展到行变量。
- **ambient effect** 是新判断轴（`Γ ⊢ e : A ! r`）：应用把被调函数的 latent 行并入当前
  ambient 行；handler 把 `l` 从 ambient 行删掉得到结果行；纯提升是 `<>` 是单位。
- **`main : () ->{io} ()`**：`io` 是不可被用户 handler 关闭的标签，只有 entry 折叠它。

## 5. 与 Monad 的边界

**值层用 monad，控制层用 effect。**

- 保留：`Maybe` / `Result` / `State` / `List` / Parser 的 `Monad` 与 `do`；
  `Base.Effect.Pure.*`；`Mut*` 的 `Scoped*` 线性句柄。
- 删除：`Monad (Eff r)` 与 `Eff` 本身；`resIdx` / `Scoped` / `runPure`（`HasEff` / `Member` 已删除）。
- 判据：失败是**值的一部分**（查找、校验、解析结果）用 `Maybe` / `Result`；失败是**控制流**
  （跨层 catch、cleanup、资源释放）用 effect。不用 transformer 栈模拟 effect。
- monad ↔ effect 的桥由 handler 提供，每个 API 只暴露一个方向
  （`runResult : (() ->{exn|e} a) ->{e} Result e a`、`liftResult` 反向）。

## 6. 终止与 `div`

保留 SCT 终止检查，**不引入 `div` 效应**：纯 = 全 + 空行，比 Koka 的
`alias pure = <div,exn>` 更强。这是有意差异，不是遗漏。放宽终止检查是另一个决策。

## 7. 多射与线性

- 类型层允许多射；运行时是独立门禁（段复制或双表示）。
- **只有非线性续延可多射**：`linear effect` 保证该效应只出现在 one-shot 路径；触碰线性值的
  续延永不进多射路径（否则捕获环境里的线性值会被复制）。这是对 `DEC-native-eff`「多射非目标」
  的推翻，推翻范围为「非线续延」。
- QTT 的 `(1 k)` 与续延 multiplicity 的关系留到多射门禁再定；在那之前续延是 one-shot。

## 8. 表示与后端

- **行完全擦除**，不进入 IR；effect entry 的 key 仍是稳定整数 id，操作身份 =
  (`effectKey`, `opId`)；多实例再多一个 tag key 参与派发。
- **native**：按函数 direct（纯函数不进 CPS）；handler 帧在 fiber 栈上，`perform` 捕获 /
  切换栈段，尾恢复操作直接调用。整程序「有 op 就全量 CPS」的判据删除，不可证明的形态按
  函数回退库机器并给出观测。
- **wasm**：v1 继续 CPS 库机器，语义与 native 共用差分用例；direct 化另立项目。
- **v1 不做 evidence passing**：沿用动态 frame 查找；是否引入由基准决定，且必须证明纯函数
  ABI 不变或代价可接受。
- **局部可变**：`MutOp` 变成 `st` / `var` 标记，底层仍是隐藏原语 + 擦除标记，不改成每次操作
  走 handler 派发（性能预算见 [performance.md](../reference/tooling/performance.md)）。

## 9. 与 Koka 的差异

| 维度     | Koka                          | vuna                                     |
| -------- | ----------------------------- | ---------------------------------------- |
| 实例编码 | 重复 label / scoped rows      | 命名 instance tag，行是唯一 entry 的集合 |
| `mask`   | 注入一个重复 label 跳过最内层 | 作用域行减法（去掉该 tag）               |
| 发散     | `div` 效应                    | SCT 终止检查，没有 `div`                 |
| 内存     | Perceus RC                    | 现有 GC                                  |
| wasm     | 直接后端                      | v1 CPS                                   |
| 派发     | evidence passing              | v1 动态 frame 查找                       |

## 10. 回退条件

- **行合一 + ambient 推断**在编译时间预算内不稳定（`vunac-growth` 退化或精化器互递归组
  膨胀）：停在「`effect` 声明 + per-op handler」，保留 `Eff r a` 表面，不进入箭头行。
- **rank-2 一等 handler** 的诊断不可用：先只保留作用域 `with`，一等 handler 延后。
- **多射**无法与 one-shot 快路径共存：多射限定在 wasm / CPS，或维持 one-shot，把「全量」
  降级为「one-shot 全量」。

以上任何一条触发时，本页与 `DEC-eff-row` 的关系要重新记录，不静默改写。

## 11. 迁移节奏

新语法只能在**锚点已经认识它**之后写进编译器闭包：实现与发布在前，`base` / `vunac-driver` /
`tools` 的源码改写在后（至少两轮发布）。删除旧写法（`Eff` / `do`-for-Eff /
`Scoped` / `runPure`）排进 `TODO.md` 的允许版本，并与实现 PR 分开。
排期与验收在 epic gh#1122。

# 原语语义

本页是 vuna **原语语义**的唯一权威：值域与宽度、字符串编码、错误行为、核心求值归约边界、
效果原语与宿主层模型、生成 runtime 的契约。内建声明面只有一份真源
`Vunac.Base.Intrinsics`（`allIntrinsics` / `IntrinsicOp`），消费方是 `Loader.Resolve`（解析）、
`Elab.BuiltinEnv`（签名）、`Ir.RuntimeContract`（契约符号）、各后端运行时表（`Native.Runtime` /
`Wasm.Runtime`）、`Core.Eval`（核心求值）。
语法见 [syntax.md](syntax.md)，类型规则见 [types.md](types.md)，库的分层见
[stdlib-data.md](stdlib-data.md)，效应语义见 [effects.md](effects.md)。

## 术语

| 术语           | 含义                                                                                                                               |
| -------------- | ---------------------------------------------------------------------------------------------------------------------------------- |
| primitive 类型 | `Int` / `String` / `Float`：没有 `data` 声明，表示与字面量由编译器提供                                                             |
| intrinsic      | `Base.Intrinsics.allIntrinsics` 的一条：名字、签名形状（`BuiltinTy`）、核心求值归约标签（`IntrinsicOp`）、契约符号、是否对源码可见 |
| runtime helper | 后端运行时里实现契约符号的函数（`bi_*` 这类符号名是跨后端共享的 ABI 名）；`bi_*` 不对用户源码可见                                  |
| 效果原语       | `intrinsicReturnsEff` 的 intrinsic：隐藏的 `@vuna@prim_eff_*`（`Eff []` 动作叶子）；可见的只有 `effTimeUs`                         |
| 宿主层         | 用户面经 `Base.Effect.*` 标签 + handler；宿主原语（`@vuna@prim_eff_*` / `@vuna@host@*`）只有第一方包可引用，只由 base handler 使用 |

## 身份与常量

- **`Int` / `String` / `Float` 是语言 primitive 类型**
  （`Base.Intrinsics.typeIntrinsicNames = [Int, String, Float]`）：prelude 直接提供对应
  `Type`；入口 / 未限定名处的 `data Int` / `data String` / `data Float` 报
  `CannotRedefineBuiltin`（模块内声明会 mangle 成 `M.Int`，属于不同符号）。它们的
  **Eq / Ord / Show 实例宿主模块**是 `Base.Data.Int` / `Base.Data.String` /
  `Base.Data.Float`（实例跟类型模块走；primitive 无构造子，实例体走内建特化）。类型身份仍由
  本页的内建表提供，`Base.Data.Int` 不声明类型。**这是设计选择而非欠账**：把 `Int` /
  `String` / `Float` 上移成源码 `primitive type` 声明需要两阶段 bootstrap、改大量身份比较与
  `Base` 叶模块拆分，功能零增益；用户自定义 primitive 类型不在语言内实现。实例落点见
  [operators.md](operators.md)。
- **比较 / 相等运算符不是内建值**：`==` `/=` `<` `<=` `>` `>=` 是 `Core` 的 `Eq` / `Ord`
  class 的方法名本身；Int / String / Float 上的 `bi_eq_int` / `bi_eq_str` / `bi_*_int` /
  `bi_*_str` / `bi_*_bool` 是这两个类的**内建实例实现**。详见 [operators.md](operators.md)。
- **`Eff` 是唯一动作类型**，`Bool` / `List` / `Nat` / `Fin` 是 `Core` 的普通 `data` 声明
  （`Base.Data.*` 重导出）：内建类型按名字恒可见；族身份是完整符号而不是短名：

  | 声明             | canonical 符号                       | 来源                                    | 常量                                              |
  | ---------------- | ------------------------------------ | --------------------------------------- | ------------------------------------------------- |
  | `Bool`           | `Core.Bool`                          | `packages/shared/prelude/lib/Core.vuna` | `Base.Intrinsics.boolTypeName`                    |
  | `True` / `False` | `Core.Bool.True` / `Core.Bool.False` | 同上                                    | `boolTrueCtor` / `boolFalseCtor`                  |
  | `List`           | `Core.List`（`(::)` / `Nil`）        | 同上                                    | `listFamilyName` / `listConsCtor` / `listNilCtor` |
  | `Nat`            | `Core.Nat`（`Zero` / `Succ`）        | 同上                                    | `natTypeName` / `natZeroCtor` / `natSuccCtor`     |
  | `Fin`            | `Core.Fin`（`FZero` / `FSucc`）      | 同上                                    | `finTypeName` / `finZeroCtor` / `finSuccCtor`     |

  四族的身份、固定构造子与运行时表示类别在 `Base.Intrinsics.canonicalFamilies` 单点声明
  （`FamilyRepr` = `FamReprBool` / `FamReprNat` / `FamReprBoxed`）：表示判定、IR 类型、展示与
  白名单都查这张表，新增 canonical 族只改这里。

- `Eff`（`Core.Eff`）：`Row -> Type -> Type` 的语言内建 data，装箱表示 `MkEff`（不导出）；行
  是擦除索引。入口 `main : Eff r a`（内建宿主标签由 entry 预装 handler），执行 `runPure`
  （见 [effects.md](effects.md)）。
- `True` / `False` 精化为核心 `TBool`，代码生成的运行时表示是 0/1（native）或 `i31`（wasm）：
  canonical Bool 族
  **不生成变体声明**（`Lowering.Context.rtDatasOf` 按 canonical 族表剔除 `FamReprBool` /
  `FamReprNat`）。
- **没有短名 / `lastName` 判定，也没有「全局构造子放行」**：`True` / `False` / `Cons` / `Nil`
  与其他构造子一样经 import 的导出表解析（`Core` 自动可见）。类型位置按 `resolveTypeName`
  判定：`Int` / `String` / `Float` / `Type` / `->` 等是内建，其余（含 `Bool`）查导出表。
- 用户写的 `data Bool` / `data List` 是**普通 data**、不与 canonical 冲突：模块内名字被 mangle
  成 `<Module>.Bool`（包入口是 `Main.Bool`）；匿名 ad-hoc 入口（不做 mangle）里声明
  `data Bool` 时族名才是 `Bool`，与 `Core.Bool` 是两个族。`if` / 字面量 `case` 等只认
  canonical。

## Int

- 表示：**固定 64 位二进制补码**机器字：`Int.maxInt = 9223372036854775807`、
  `Int.minInt = -9223372036854775808`（下文用 `max_int` / `min_int` 指这两个值）。类型层没有宽度 / 区间信息，`Int` 就是 `Type`；`Nat` 是
  `Int` 的非负子集（`0..Int.maxInt`，见下）。
- 算术：`+` `-` `*` 在溢出时按**二进制补码回绕**（`max_int + 1 = min_int`），不报错、不饱和、
  不提升为大整数。**无大整数计划**。`+ - * /` 是 `Core` 的 `Num` class 方法的中缀写法，`Int`
  实例的方法体由精化器特化回 `bi_*` 内建原语；数值语义不变。
- `/`：整数除法向零截断；`a / 0` 在产物运行期抛宿主 `Failure "division by zero"`（runtime
  `bi_div` 显式检查），未捕获时由运行时报告器输出 `vuna: runtime error: ...` 并以 2 退出；
  `min_int / -1` 回绕成 `min_int`，不报错。
- 字面量：十进制数字序列；累加超出 `max_int` 即报 `LX_IntLiteralOutOfRange`（不再回绕）。
  没有一元负号参与字面量：负数写 `0 - n`；`min_int` 的绝对值超出可表示字面量，写
  `0 - 9223372036854775807 - 1`。
- 比较：`==` `/=` `<` `<=` `>` `>=` 返回 canonical `Bool`。

### 位运算原语

- 名字（可见）：`bitAnd` / `bitOr` / `bitXor` / `bitNot` / `bitShl` / `bitShr`。
- **语义按 64-bit 二进制补码**（与 `Int` 的表示一致；这是语言契约，不是实现细节——内容寻址
  要求跨后端逐字节一致，所以 wasm 后端也按 64-bit 实现）：`bitNot x = -x - 1`；`bitShl` 低位
  补 0；`bitShr` 是**逻辑**右移（高位补 0）。
- **移位计数越界返回 0**：`n < 0 || n >= 64` ⇒ 结果 0（原生越界移位是未定义行为，不
  暴露给用户）。
- 没有 `bitRor` 原语：32-bit 固定宽度算术（`mask8` / `mask32` / `add32` / `rotr32` /
  `rol32` / `shl32` / `shr32`）在 `Base.Data.Bits` 库层；宽度策略留在库里，不进原语。
- 没有运算符形式（`&` / `|` / `^` / `<<` / `>>`）：需要时用命名函数，或自己声明 `infixl`。
- 核心求值与 runtime 同语义（`Core.Eval.primReduce` 委托给同名原语；代码生成生成
  `bi_bit*` 或直接内联成目标指令）。所有后端都走 `IrRtApp`（`irInlineArity` 用内建名
  `bitAnd`…）。

## Nat

- **身份**：`Core.Nat` 是 canonical data（固定 `Zero` / `Succ`），类型层仍是普通归纳族；运行时
  表示与 `Int` 相同的 64 位字，值域 `0..max_int`：`Zero = 0`、`Succ n = min(n + 1, max_int)`，
  **不生成变体类型**。
- **字面量**：期望类型为 Nat 时 `3` 精化成 canonical `TNat 3`（类型层仍与
  `Succ (Succ (Succ Zero))` 定义性相等，`Zero` / `Succ` 是它的构造子视图），代码生成直接得到
  整数字面量；推断位置仍默认 `Int`。超出可表示范围的字面量在词法期报
  `LX_IntLiteralOutOfRange`（`TC_NatLiteralOutOfRange` 仅作内部防御）。Nat 字面量模式
  （`case n of 0 => ...; 1 => ...`）在矩阵 / 覆盖率里按 `Zero` / `Succ` 视图消费，与构造子
  模式混用合法，穷尽性由模式矩阵判定（`0` + `Succ k` 即穷尽），不要求兜底；`Int` / `String`
  字面量模式仍降成 `if` 链并要求兜底。
- **纯 intrinsic**：`natAdd` / `natSub` / `natMul` / `natDiv`（饱和、减截断到 0、除零与 Int
  同文案）、`natToInt`（恒等）、`natFromInt`（负数 clamp 0）。核心求值与产物同语义；
  `+ - * /` 在 Nat 上下文由精化器特化到这些名字（见 [operators.md](operators.md)）。
- **提升**：只允许 `Nat → Int`（精化期插入 `natToInt`，零成本）；`Int → Nat` 必须显式
  `Base.Data.Nat.fromIntClamp`（负数 clamp 0，有损）/ `fromIntMaybe`。混合算术的结果由操作数
  决定：两侧 Nat（或 Nat 与字面量）→ Nat；出现真正的 `Int` → `Int`（Nat 侧经 `natToInt`
  提升）。低层原语（`strLength` / `arrayLength` 等）仍是 Int，Base 负责暴露 Nat 度量。
- **度量返回 Nat（只留在 Eff handler 的 result 族）**：`Base.Effect.Console.Print` 与
  `Base.Effect.Fs.WriteFile` / `FileSize` 的结果是 `Nat`（handler 在边界从原语的 `Int` 转
  `Nat`）。宿主原语是隐藏名（`@vuna@host@print` / `@vuna@host@tryWriteFile` /
  `@vuna@host@fileSize`），只有第一方包可引用、只由 handler 调用，返回 `Int`；
  `@vuna@prim_eff_eprint` 与编译器内部计数器保留 `Int`。
- **展示**：`main : Nat` 与核心求值都输出十进制。

## String

- 表示 = UTF-8 **字节串**（长度头 + 字节）：长度、下标、切分都以**字节**为单位，文本可以是
  任意字节序列，语言**不做 UTF-8 校验**，也没有码点 API。
- `strLength : String -> Int`：字节数（不是字符数）。
- `strAt : String -> Int -> Int`：返回 0..255 的字节值；下标越界返回哨兵 `-1`（不抛异常）。
- `strUnpack : String -> List Int`：字节码列表，元素 0..255。
- `strPack : List Int -> String`：每个元素取低 8 位（越界不报错，也没有语言层诊断）；
  实现走 List 桥接（native 两遍扫描：先算长度，再分配填充）。
- `++`：按字节拼接（runtime 符号 `bi_concat`）。
- 比较：`==` / `/=` 按字节相等（`bi_eq_str` / `bi_neq_str`）；`<` `<=` `>` `>=` 走泛型
  `compare`（按字节序）。
- 源码字面量转义（`Lexer.lexStringToken` / `decodeEscape`）：`\n` `\t` `\r` `\"` `\\` `\'`、
  `\$`（字面 `${`）；其它 `\x` 报 `UnknownEscape`；单行字面量不能跨行，多行用
  `"""..."""`（见 [syntax.md](syntax.md)）。
- 展示 / 转义统一走 `strShow`，没有第二套实现。

## Show 与 main 展示

`strShow : String -> String`（intrinsic，runtime 符号 `strShow`）是**唯一**的字符串展示实现：
加双引号，并转义 `"` → `\"`、`\` → `\\`、LF → `\n`、TAB → `\t`、CR → `\r`；其余字节原样
输出。

- `Core` 的 `Show String` 实例委托给它：`show s = strShow s`，因此 `show` 与 `main : String`
  的展示一致。
- `main` 展示钩子（`Lowering.Entry` 的 `mainShowRtIr` + 后端的入口钩子；符号是
  `@ir@showInt` / `@ir@showNat` / `@ir@showStr` / `@ir@showBool` / `@ir@showFloat`）：
  `Int` / `Nat` 十进制、`String` → `strShow`、`Bool` → `True` / `False`、`Float` →
  `floatRender`。
- **其它类型走 `Show` 实例**：精化收尾（`Elab.Driver.finishCore`）对非内建的结果类型
  （`main : Eff [] a` 先剥掉动作层取 `a`）搜索 `Dict_Show a`，合成
  `@vuna@main_show : a -> String`（body 是方法投影）。入口 lowering 的 `mainShowRtIr` 对它
  回退到这条定义名；两个后端的入口钩子把它当普通函数调用（结果按 `String` 打印），核心求值
  对 main 值应用同一份定义后打印。找不到实例在**精化期**报
  `[TC_NoInstanceFound] no instance found for <T>`。
- **`vuna test` 的 main 判据不变**：`packages/tools/test/apps/Test/Runner.vuna` 只认 `Int` / `Nat` /
  `String` / `Bool`（按返回 0 / 空串 / True 判通过）与动作入口（退出码 0）；其它类型报
  `unsupported test main type`。
- 核心求值展示（`Core.Eval.showValue`，字符串走 `Core.Term.showCoreString`）与 `strShow` 同
  规则、逐字节一致。非内建类型经 `@vuna@main_show` 得到的是 `String`，两侧都直接打印
  （**不加引号**）。
- `main : Eff [] a` 的核心求值仍是一律报错；产物侧先执行动作（`runPure`），再按上面的规则
  展示结果。
- `Show Bool` 库实例用 `if` 输出 `True` / `False`，与入口的 `Bool` 展示同语义。

## 其它纯原语

| 原语                   | 签名                              | 语义                                                                                                                     |
| ---------------------- | --------------------------------- | ------------------------------------------------------------------------------------------------------------------------ |
| `strFromInt`           | `Int -> String`                   | 十进制，负数带 `-`                                                                                                       |
| `strHash`              | `String -> Int`                   | 64-bit 多项式：`h` 初值 0，逐字节 `h = h*131 + byte`（按 2^64 回绕）；结果可为负                                         |
| `strAt`                | `String -> Int -> Int`            | 越界 `-1`                                                                                                                |
| `strSubstring`         | `Int -> Int -> String -> String`  | 字节切片：start/len 按字节 clamp——负 start 视为 0、负 len 视为 0、越界截断到末尾；与 `Base.Data.String.substring` 同语义 |
| `strConcatMany`        | `List String -> String`           | 一次性拼接（空分隔，等价 `String.concat ""`）                                                                            |
| `strSubstTemplate`     | `String -> List String -> String` | `<N>` 占位符按序号替换；非数字 `<`、越界序号原样保留                                                                     |
| `effTimeUs`            | `Eff [] Int`                      | 微秒时间戳（native 走 vDSO `clock_gettime`，wasm 走 WASI `clock_time_get`）；效果原语（clock 组）                        |
| `@vuna@prim_eff_sleep` | `Int -> Eff [] Int`               | 阻塞睡眠 n 微秒（native `nanosleep`，wasm 上运行期 trap；n <= 0 立即返回 0）；核心求值不归约                             |

`strHash` 的核心求值实现（`Core.Eval.strHashOf`）与两个后端的 runtime 是同一公式；
`Base.Class.Hashable.hashStr` 在其结果上再做 avalanche。

## 容器与可变数据原语

**内建类型构造子**（名字恒可见，与 `Int` / `String` 一样不能被用户重定义；参数个数唯一真源
是 `Base.Intrinsics.typeIntrinsicArities`，运行时表示由各后端决定）：

| 类型      | kind           | 运行时表示                 |
| --------- | -------------- | -------------------------- |
| `Array a` | `Type -> Type` | 不可变数组（不暴露原地写） |

隐藏的可变容器类型（`@vuna@Cell a` / `@vuna@MArray a` / `@vuna@MDynArray a` /
`@vuna@MBuffer`）同样在这张表里：它们是 `Base.Container.Mut*` 句柄的内部表示，由 `newtype`
包住（见 [effects.md](effects.md)）。

这些是**类型层构造子**：`Int` / `String` / `Float` / `Array` / `LinFun` 由 `Core` 的 `axiom`
声明类型身份（运行时表示与擦除规则在编译器 / 后端），其余是编译器内建类型构造子；都没有
构造子可模式匹配，只能经原语 / 库 API 使用。类型参数在签名里用隐式 `{a : Type}` 绑定
（`Elab.BuiltinEnv.ityToTerm` 生成 de Bruijn）。

**纯原语**（直接返回值）：

| 原语            | 签名                             | 语义                                    |
| --------------- | -------------------------------- | --------------------------------------- |
| `arrayLength`   | `Array a -> Int`                 | 读长度头，O(1)                          |
| `arrayGet`      | `Array a -> Int -> a`            | 按下标读；越界 trap                     |
| `arraySet`      | `Array a -> Int -> a -> Array a` | 复制整块后写（copy-on-write）           |
| `arrayInsertAt` | `Array a -> Int -> a -> Array a` | 复制后插入；`i` 允许等于长度，越界 trap |
| `arrayRemoveAt` | `Array a -> Int -> Array a`      | 复制后删除；越界 trap                   |
| `arrayMake`     | `Int -> a -> Array a`            | 分配并填满 `init`                       |
| `arrayFromList` | `List a -> Array a`              | 经 List 桥接                            |
| `arrayToList`   | `Array a -> List a`              | 经 List 桥接                            |

**可变数据原语**（`Eff []`；不触碰外部世界）：用户面是 `Base.Container.Mut*` 的值句柄，库
函数直接调用隐藏原语 `@vuna@prim_mrefNew` / `@vuna@prim_mrefRead` / `@vuna@prim_mrefWrite`
（数组 / 缓冲同族：`@vuna@prim_marr*` / `@vuna@prim_dyn*` / `@vuna@prim_mbuf*`）。句柄类型是
`newtype` 包住 `@vuna@Cell` 等隐藏表示；分配与读写要求 `MutOp` 标记（见 [effects.md](effects.md)）。

- 效果原语在 IR 里是 `IrEffThunk`：`Eff` 直接就是 `\_ => prim args` 的 thunk，不分配 `MkEff`
  包装；arity 由 `irInlineArity` 定。
- `arrayFromList` / `arrayToList` 依赖 canonical `Core.List` 桥接（契约里
  `irRtBridgesList = True`，各后端在自己的 List 桥接实现里落地）；完整的桥接清单与缺失时的诊断
  见「核心求值归约边界」。
- `@vuna@prim_dynToArray` 把 `MDynArray` 的已用前缀复制成不可变 `Array`（O(n)）；
  `Array.map` / `Array.init` 用它冻结 `MutDynArray` 的构建结果。`MutDynArray.toList` 在 base
  里按下标读取，不占新原语。
- `@vuna@prim_marrFromArray` / `@vuna@prim_marrToArray` 在 `@vuna@MArray a` 与不可变 `Array a`
  之间双向复制（各 O(n)，不共享底层数组）；`MutVec.new` / `MutArray.toArray` / `MutVec.toVec`
  用它们把拷贝压成一次。
- **核心求值不归约**全部容器原语（`OpNone`）：夹具关闭 interp 阶段，只 compile + 运行。
- 越界行为：`arrayGet` / `arraySet` / `arrayInsertAt` / `arrayRemoveAt` 越界是运行期 trap
  （`Invalid_argument("index out of bounds")` + exit 2；不是 `strAt` 的 -1 哨兵，也没有语言层
  诊断）；`arraySet` 是 copy-on-write，原数组不变。
- 可变数据的安全边界：可变容器操作返回 `Eff []`，但要求 `MutOp` 标记。`Mut*` 句柄是普通
  值，可以逃逸（GC 所有权）；`Scoped*` 句柄带类型级作用域参数，不能逃逸（见
  [effects.md](effects.md)）。没有行里的 region / ST 令牌；也没有依赖 multiplicity
  （一次性闭包由 `LinFun` 表达）。

## 多线程原语

**内建类型构造子**（与 `Array` / `@vuna@Cell` 同层；名字恒可见、不可重定义，参数个数真源是
`Base.Intrinsics.typeIntrinsicArities`）：

| 类型                           | kind           | 运行时承载                        |
| ------------------------------ | -------------- | --------------------------------- |
| `Thread a`                     | `Type -> Type` | 并行执行流的句柄                  |
| `Mutex` / `Condvar` / `Atomic` | `Type`         | 互斥 / 条件变量 / 64-bit 原子单元 |

这些类型在 IR 里统一落 `IrTyOpaque`（擦除值），运行时由各后端的宿主句柄承载（native 是线程表 /
futex 锁 / 64-bit 原子单元的句柄）；语言层类型安全仍由 prelude 类型保证。`Atomic` 只承载 `Int`。

**原语**（全部返回 `Eff []`、`OpNone`；可见名 + `@vuna@` 隐藏别名，基库用隐藏名；完整签名见
`vuna-dev api Base.Thread`）：

- `threadSpawn (Int -> a) -> Thread a` / `threadJoin` / `threadDetach`；`threadYield` /
  `threadId` / `threadParallelism` 返回 `Int`。
- `mutexNew` / `mutexLock` / `mutexTryLock` / `mutexUnlock`；`condvarNew` / `condvarWait` /
  `condvarSignal` / `condvarBroadcast`。
- `atomicNew` / `atomicLoad` / `atomicStore` / `atomicFetchAdd` / `atomicExchange` /
  `atomicCompareExchange`（读改写返回旧值）。

语义：

- **线程体是 `Eff [] a`**：任务内效应必须由任务自己的 handler 处理干净，不继承父线程的
  handler 栈；续延不跨线程恢复。线程内未捕获错误按运行时错误报告并 exit 2；`join` 不做
  `Result` 包装。宿主效应要在任务体内显式安装真实 handler，例如
  `runFsError (runFsHost comp)`；native 的宿主 scratch（路径 / stat / 读缓冲）按
  线程隔离，多个工作线程并行 fs 互不覆盖。
- **同步**：`Atomic` 操作顺序一致（64-bit `Int`，按 2^64 回绕）；`Mutex` 非公平、非递归、无负责人
  检查；`Condvar` 允许虚假唤醒；`join` / `lock` / `wait` 建立 happens-before。
- **可共享可变状态**只有这四类句柄。`MutRef` 单元与可变容器（`MArray` / `MDynArray` /
  `MBuffer`）不是线程安全的（跨线程访问属数据竞争）；`List` / `String` / record / 不可变
  `Array` 共享读安全。
- 这些是**阻塞的宿主操作**：不经过单线程 fiber 调度器，也不让出纤程。`join` 只允许一次、不能
  join 当前线程。`join` / `detach` 二选一：`detach` 丢弃句柄、线程继续跑完并自行回收资源；
  重复 `detach` 是 no-op，`detach` 之后 `join` 或并发 `join` 在 native 上显式报错；wasm
  单线程顺序退化下任务体已在 `spawn` 时跑完。
- 没有取消 / 优先级 / 线程本地存储 / 异步 I/O；协作取消用 `Atomic` 标志 + `join` 组合。

**库面组合子**：`Base.Thread.Par` 的 `parMap` / `parMapWith` / `parFoldMap` 把列表切成连续
块，每块一个 `spawn`，结果按输入顺序拼接；并行度收敛到 `1..min 32 parallelism n`，`k = 1` 时
在调用线程顺序执行（不 spawn，也是工作线程内不要再并行的逃生口）。纯 body 用这三个；
effectful body 用 `parMapEff` / `parMapEffWith`，第一个参数是工作线程内的收口 runner
`Eff r b -> Eff [] c`。runner 在子线程里安装自己的 handler，父线程 handler 栈仍不继承；不
提供取消；不可嵌套。

**target 能力**：`Ir.RuntimeContract.irRtTargets`（判据来自闭合的支持类
`RuntimeSym.rtTargetSupportOf`）是唯一判据。同步原语（Mutex / Condvar / Atomic）是
`RtSupportNative`（只有 native 实现，wasm 在 IR 校验阶段硬拒绝）；调度子集（spawn / join /
detach / yield / id / parallelism）是 `RtSupportAll`，wasm 上按单线程顺序退化（`spawn` 立即
执行、`join` 读回、`parallelism = 1`）。native 侧的线程与 GC 实现见
[../backends/index.md](../backends/index.md)。

## 效果原语与宿主层

- 动作类型 `Eff r a`、入口 `main`、`runPure`、handler 与行语义见 [effects.md](effects.md)；
  效应模块与标签也在那页。
- **宿主原语是隐藏名**：只有 `@vuna@prim_eff_*` / `@vuna@host@*` 两族，类型固定
  `Eff [HostOp] a`，只有第一方包可引用；唯一可见的效果内建是 `effTimeUs`。关闭宿主行的只有
  `Base.Effect.Host` 的 `runHost` / `hostSync`；`@vuna@prim_eff_hostStatus` 是 try 变体的失败
  码状态槽（0 = 成功），base 的 handler 读它并收成 typed error。
- **Int/Nat 归一化只在 handler 的结果索引**（`Print` / `WriteFile` / `FileSize` 返回 `Nat`），
  宿主原语本身返回 `Int`。
- **`prim_*`（纯原语）任何包可直调**：没有 manifest `[capabilities]` / `[trust]`，也没有每包
  白名单或 `unsafe` 审计。
- 效果原语在 IR 里是 `IrEffThunk`（`Eff` 就是 `\_ => prim args`，arity 由 `irInlineArity`
  定），零参原语是动作**值**：引用不执行、不重新求值。符号语义与各后端实现见
  [native-runtime.md](../backends/native-runtime.md)「运行时符号」与
  [wasm.md](../backends/wasm.md)「运行时符号」。
- `vuna repl` 能求值 `Eff r a` 表达式：Nil 行直接跑；带行时先定义带显式签名的值再求值。

## 生成 runtime 的契约

产物没有统一的「runtime 源文件」形态，各后端自带运行时：

- **native**：运行时是文件集里的 `runtime.s`（`.rodata` 常量 / `.bss` / `rt_*` 函数），
  与各模块的 `.s` 一起由 `build.sh` 用 `cc -static -nostdlib -no-pie` 链接；不依赖 libc，
  平台面只有 syscall（见 [native-runtime.md](../backends/native-runtime.md)）。启动时的堆 /
  GC / 栈 / 线程块初始化按程序实际用到的子系统发（同一页「资源限制」）。
- **wasm**：运行时符号编在同一份 `main.wat` 里，宿主面只走 WASI preview1 import
  （见 [wasm.md](../backends/wasm.md)「运行时符号」）。
- 构建期外部工具（`cc` / `as` / `ld`，wasm 侧的 `wasm-tools` / `wasm-opt`）不在编译器闭包内。

契约里的符号都是隐藏名；下表的「用户面」列给出对应标签：

| 内部符号                                                                 | runtime 契约                                                                                                                                                                                                                                                                        | 用户面                                                      |
| ------------------------------------------------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------- |
| `@vuna@host@print` / `@vuna@prim_eff_eprint`                             | 写 stdout / stderr 并 flush，返回**字节数**                                                                                                                                                                                                                                         | `consolePrint`（`Nat`）/ `consoleEprint`                    |
| `@vuna@host@{fileExists,fileMtime,fileSize,isTty}`                       | 路径不存在给 `False`；mtime / size 取不到给状态（`Maybe` 在 base 侧）；isTty 探测 stdout                                                                                                                                                                                            | `fsFileExists` / `fsFileMtime` / `fsFileSize` / REPL 行编辑 |
| `@vuna@prim_eff_readLine` / `@vuna@host@readLine`                        | 读一行；EOF 返回 `""`（与空行不可区分）                                                                                                                                                                                                                                             | `stdinReadLine`（`Maybe`）                                  |
| `@vuna@prim_eff_readBytes` / `@vuna@host@readBytes`                      | 最多读 n 字节，**有数据就立即返回**；EOF 返回 `""`                                                                                                                                                                                                                                  | `stdinReadBytes`                                            |
| `@vuna@prim_eff_getenv`                                                  | 未设置或空串都返回 `""`                                                                                                                                                                                                                                                             | `envGetEnv`（`envGetEnvNonEmpty` 给 `Maybe`）               |
| `@vuna@prim_eff_getcwd`                                                  | 失败时返回 `"."`                                                                                                                                                                                                                                                                    | `envGetCwd`                                                 |
| `@vuna@prim_eff_execPath`                                                | 读 `/proc/self/exe`（**Linux 假设**），失败返回空串                                                                                                                                                                                                                                 | `envExecPath`                                               |
| `@vuna@prim_eff_realPath`                                                | 解析符号链接与 `..`：native 用 `readlink` 逐段展开（链接深度上限 40）；**解析失败（不存在 / 无权限 / 链接成环）原样返回入参**                                                                                                                                                       | `envRealPath`；`Pkg.absolutePath` 折绝对后调它              |
| `@vuna@prim_eff_getArgs`                                                 | 排除 `argv[0]` 的其余参数                                                                                                                                                                                                                                                           | `selfArgs`                                                  |
| `@vuna@prim_eff_exit`                                                    | 立即退出进程（执行即退出、**不返回**）                                                                                                                                                                                                                                              | `selfExit`                                                  |
| `@vuna@prim_eff_sleep`                                                   | 阻塞睡眠 `us` 微秒（native `nanosleep`，wasm 上运行期 trap）；`us <= 0` 立即返回 0（真实睡眠，非忙等）                                                                                                                                                                              | `clockSleepMicros`                                          |
| `effTimeUs`                                                              | 微秒时间戳（native 走 vDSO `clock_gettime`，wasm 走 WASI `clock_time_get`；可见内建，唯一例外）                                                                                                                                                                                     | `clockNow`                                                  |
| `@vuna@prim_eff_runIn` / `@vuna@host@tryRunIn`                           | 在给定目录执行 `sh` 命令并返回退出码（被信号终止给 255）；cwd 只切在子进程里（父进程 cwd 不动），目录不存在给状态槽 1、存在但不可进入给 2，都不 spawn、不打印。子进程登记在进程表里，父进程收到 TERM / HUP / QUIT / INT 时先收掉子进程再按原信号退出（INT 先发 INT，其余先发 TERM） | `childRunIn`                                                |
| `@vuna@prim_eff_spawn` / `wait`                                          | 异步启动子进程（argv 列表，继承 stdio）返回 pid；等待返回退出码（signal / stopped 归 1）；同样登记在进程表里，随父进程的终止信号一起收掉                                                                                                                                            | `childSpawn` / `childWait`                                  |
| `@vuna@prim_eff_spawnPiped` / `spawnPty`                                 | `args[0]` 是可执行文件（按 `PATH` 查找）；前者把子进程 stdin / stdout 接到管道（stderr 继承），后者把 0/1/2 接到 pty。返回的 pid 同时是会话句柄，登记在进程表里                                                                                                                     | `childSpawnPiped` / `childSpawnPty`                         |
| `@vuna@prim_eff_childWrite` / `childRead` / `childClose` / `childResize` | 向会话写全部字节；读最多 n 字节（`timeoutMicros < 0` 阻塞、`0` 只轮询；状态槽 0 = 数据、1 = EOF、2 = 超时，pty 对端关闭的 `EIO` 归 EOF）；关闭父进程端 fd；`ioctl(TIOCSWINSZ)` 设 pty 窗口尺寸。`wait` 之后未读完的缓冲仍可读                                                       | `childWrite` / `childRead` / `childClose` / `childResize`   |
| `@vuna@prim_mrefNew` / `read` / `write`                                  | 单槽堆对象（命名可变单元，原地读写）                                                                                                                                                                                                                                                | `Base.Container.MutRef`（句柄由精化器合成）                 |
| `@vuna@prim_eff_hostStatus`                                              | 宿主 try 变体的失败码状态槽（0 = 成功；native 存在线程块的宿主状态槽）                                                                                                                                                                                                              | 仅 base 的 handler 读取                                     |

各后端的符号表与契约 arity 由两端的 `RuntimeTable.vuna` 逐条对拍。

## 核心求值归约边界

核心求值路径是精化后的纯求值器（`Core.Eval.primReduce` 按 `IntrinsicOp` 归约）。语言运算符
`+ - * /`、`== /= < <= > >=`、`++`、`&&`、`||` 全部归约（`/` 除零例外）。边界按**显式分类**
处理，不是静默错值：

| 类别                                                                          | 归约   | 说明                                                                   |
| ----------------------------------------------------------------------------- | ------ | ---------------------------------------------------------------------- |
| 上述运算符                                                                    | 是     | `/` 在除数为 0 时**不归约**                                            |
| `bitAnd` / `bitOr` / `bitXor` / `bitNot` / `bitShl` / `bitShr`                | 是     | 64-bit 补码语义，与 runtime 同符号同公式（移位越界 = 0）               |
| `strFromInt` / `strLength` / `strHash` / `strAt` / `strSubstring` / `strShow` | 是     | 与 runtime **同语义同公式**                                            |
| `natAdd` / `natSub` / `natMul` / `natDiv` / `natToInt` / `natFromInt`         | 是     | 与 runtime 同饱和 / 截断语义                                           |
| `strUnpack` / `strPack` / `strConcatMany` / `strSubstTemplate`                | **否** | 结果依赖 `Core.List` 的构造子表示（List 桥接），核心求值器不构造该表示 |
| 全部 `OpNone` 原语：效果原语（`@vuna@prim_eff_*`）、容器原语、`prim_fail`     | **否** | 纯求值器不执行效果 / 不构造内建容器表示                                |
| `a / 0`                                                                       | **否** | 核心求值器表达不了运行期异常；显式分类，不返回 0                       |

- 不可归约时 `main` 报
  `[CG_MainNotValue] main does not reduce to a value (stuck at <卡住的值>)`；括号里是卡住的值
  的头部（通常是没归约的原语或中立项）。
- `main : Eff [] a` 一律报
  `[CG_InterpCannotExecuteEffects] interp cannot execute effects (main : Eff [] a), so compile and run the program instead`
  （无 `DT:` 前缀），不做「纯动作求值、效果丢弃」。
- **List 桥接**：代码生成把返回或接收 `List` 的 10 个原语（`strUnpack` / `strPack` /
  `strConcatMany` / `strSubstTemplate`、`@vuna@prim_eff_getArgs` /
  `@vuna@host@tryReadDir` / `@vuna@prim_eff_runIn` / `@vuna@prim_eff_spawn`、`arrayFromList` /
  `arrayToList`）标记为桥接符号（契约里 `irRtBridgesList = True`），实现由各后端在自己的对象
  表示上提供。桥接只为 canonical `Core.List` 声明生成；包内没有该族时代码生成报
  ``[CG_ListBridgeRequired] builtin `<name>` requires the canonical Core.List declaration ...``。
- 相关夹具关闭 interp 阶段，只做 `compile` + 运行产物。

## 已知边界

- 无大整数、无溢出诊断；`Int` 固定 64 位（语言契约，跨后端一致）。
- 无 Unicode 码点 API / 无 UTF-8 校验；`String` 是字节串，`strPack` 越界按低 8 位截断。
- `prim_execPath` 依赖 `/proc/self/exe`（Linux），失败返回空串。
- `strPack` / `strUnpack` 的 List 桥接、`strSubstTemplate` 的模板扫描均在 runtime 里实现，
  核心求值不覆盖。
- 原语的失败（运行期 trap、`/0`、`exit`）都是**进程退出**，由生成的运行时报告器统一报告，
  不是语言的可捕获错误。

## 相关阅读

- 效率行、handler 与宿主失败收口：[effects.md](effects.md)
- 类型、擦除与量词：[types.md](types.md)
- 运算符与内建特化：[operators.md](operators.md)
- 标准库模块与度量边界：[stdlib-data.md](stdlib-data.md)
- 容器、`Float` 与转换：[stdlib-data.md](stdlib-data.md)
- 后端 runtime（wasm / native）：[../backends/index.md](../backends/index.md)

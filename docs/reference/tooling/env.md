# 环境变量口径

`VUNA_*` 是仓库内的**运行时 / 门禁配置面**：编译器、native 产物运行时、工具插件与
`checks/` 脚本都从这里读取开关。本页只写口径与边界；每个变量的取值语义归它所属的域页
（[native 运行时](../backends/native-runtime.md)、[观测](observability.md)、
[日志](logging.md)、[缓存](../compiler/cache.md)、[测试](testing.md)、
[门禁](verify.md)）；变量名收在闭合枚举 `Vunac.Base.EnvVar` 里，名单用 `vuna-dev env list` 查看。

## 1. 分层

| 层             | 谁读                                                                         | 在哪里注入                                                                                   |
| -------------- | ---------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------- |
| 编译器进程     | `Vunac.Driver.*` / `Vunac.Loader` / `Vunac.Frontend`                         | devShell、`checks/*.sh`、CI、调用方手动导出                                                  |
| 生成产物运行时 | `Vuna.Target.Native.*`（rodata 键取自 `Vunac.Base.EnvVar` 的运行时层）       | 运行产物的进程环境；`spawn` / `runIn` 默认剔除 `VUNA_NATIVE_*`，除非 `VUNA_NATIVE_INHERIT=1` |
| 工具插件       | `Vuna.Fmt.*` / `Vuna.Lint.*` / `Vuna.Repl.*` / `Test.*` / `Vuna.Toolchain.*` | 同上；测试引擎另用 `VUNA_CASE_*` 给 case 子进程                                              |
| 门禁脚本       | `checks/*.sh`、`bench/*.sh`                                                  | 脚本内部缺省值 + 调用方覆盖                                                                  |

同名变量在不同层的含义必须一致；只在一层成立的键要带层前缀（`NATIVE_` / `CASE_` / `TEST_`）。

## 2. 命名

- **前缀**：`VUNA_<域>_<名字>`。域取 `COMPILER` / `IFACE` / `IR` / `NATIVE` / `OBS` / `LOG` /
  `TEST` / `CASE` / `BUILD` / `CHECK`。`VUNA_` 之后不再出现第二个产品名前缀。
- **布尔**：只认 `0` / `1`，**未设 = 默认**。默认开的开关叫 `*_OFF`，用 `=1` 关闭；禁止
  「存在即开」——`=0` 必须等于默认，不能反过来打开。
- **数值**：带单位后缀，全仓库一套——`_BYTES`（字节）、`_MIB`（MiB）、`_MS`（毫秒）、
  `_US`（微秒）、`_SECS`（秒）。比值用 `_RATIO_MILLI`（千分比），不要用 `_MILLI` 表示时长。
- **值枚举**：`VUNA_OBS_SAMPLE=cpu|mem|both`、`VUNA_STAGE_CHECK=all` 这类显式取值，空串/未设
  等于该开关的默认档，不用布尔表达。
- **路径**：`*_DIR` 是目录，`*_FILE` 是单文件；两者都不设时行为必须写进域页（运行时不猜默认目录）。

## 3. 读取方式

Vuna 代码统一走 `Base.Effect.Env`：`envGetEnv` 读原始字符串，`envGetEnvNonEmpty` 把未设置与空串
归成 `Nothing`。布尔 / 数值的解析就地在读取点完成（`v == "1"` / `parseIntOr`），不要在别处再包一层
「非空即开」的约定。

名字不从调用点拼字面量：读取点写 `envGetEnv (envVarName EVLog)`，native 运行时的 rodata 键同样
`envVarName … ++ strPack [0]`。名字 / 层 / 默认值 / 语义的闭合集合是 `Vunac.Base.EnvVar`
（`deriving (Enumerate)`），四个访问器按构造子穷尽匹配，改名只动那一处。名单用
`vuna-dev env list` 查看，本页不维护第二份；该命令只列编译器与产物运行时的键，工具插件
自己的 `VUNA_*` 键按 §1 的工具行归各工具。

`sendCore` 之外的直接读原语（`@vuna@host@getenv`）只允许出现在 base 的 handler 与 native
运行时内部。

## 4. bootstrap 窗口

stage0 是 `bootstrap.lock` 指向的已发布二进制，它按**当时的名字**读环境变量。自举链里被显式
设置的键（`VUNA_BASE` / `VUNA_PKG_STATE` / `VUNA_IFACE_WRITE_OFF` / `VUNA_ELAB_FULL` /
`VUNA_BOOTSTRAP` / `VUNA_BUILD_*`）在锚点前进之前不能改名；要改的按仓库规则写进 `TODO.md`
与代码点的 `-- BOOTSTRAP-TODO(<version>)`，等下一次发布后再删旧名。

本轮把单位后缀与 `*_OFF` 命名统一到新名（`VUNA_NATIVE_MEM_LIMIT_BYTES`、
`VUNA_NATIVE_UNIT_CACHE_OFF`、`VUNA_IFACE_MODE` 等，名单见 `vuna-dev env list`）。锚点仍读旧名，
所以过渡期**旧名 setter 双写**：门禁 / 测试 / 工具在设旧名的同时写新名，读取点只读新名；
`alpha.9` 发布、锚点前进后删除旧名 setter，`rg` 清零（`TODO.md` 的 `0.1.0-alpha.9` 条目）。
两个反向开关按语义写：旧 `VUNA_MEMO=1` / `VUNA_NATIVE_UNIT_CACHE=0` 关闭，对应新
`VUNA_MEMO_OFF=1` / `VUNA_NATIVE_UNIT_CACHE_OFF=1` 关闭。

`VUNA_ANCHOR_ARTIFACT` 不在这条约束里：它只被 `nix/anchor.nix` 在求值期读（需要
`nix --impure`），把自举锚点换成一个同形的本地 tarball，不进入任何二进制。

`VUNA_PAR_THREADS` 是基础层例外：它由 `Base.Thread.Par` 读，而 `Base` 在 compiler-base 之下，
不能反向依赖 `Vunac.Base.EnvVar`；这一处名字仍写在读取点。

同一条约束也管**产物的运行时键**（`VUNA_NATIVE_*` / `VUNA_OBS_*` / `VUNA_LOG*`）：门禁与测试用
stage0 编译夹具，产物的读取逻辑来自锚点，改名后新名字在锚点前进前不会生效——上面的双写同样
覆盖这些键（fixture 的 `printenv` 断言同时接受新名）。

## 5. 边界

- 日志 / 观测开关是 ambient 配置（`DEC-log-ambient`）：不穿过精化 / 代码生成的纯函数，
  只在首次门控时读一次，进程内改环境对已启动的进程无效。
- 产物运行时的预算类开关默认不继承给子进程（`VUNA_NATIVE_*` 前缀被剔除）；观测类开关
  （`VUNA_OBS*` / `VUNA_LOG*`）随环境继承，保证整棵进程树落进同一条 trace。
- 门禁脚本的阈值旋钮（`VUNA_GROWTH_*` / `VUNA_BACKEND_*` / `VUNA_CHECK_*`）是本地排障口，
  不参与产品语义；CI 只在派生里覆盖它需要的少数几个。

## 相关阅读

- native 产物的预算 / GC / 日志： [`../backends/native-runtime.md`](../backends/native-runtime.md)
- 观测分级与 trace 落盘： [`observability.md`](observability.md)
- 日志阈值与 scope： [`logging.md`](logging.md)
- 接口缓存与 memo 预算： [`../compiler/cache.md`](../compiler/cache.md)
- 测试引擎注入的 `VUNA_CASE_*`： [`testing.md`](testing.md)

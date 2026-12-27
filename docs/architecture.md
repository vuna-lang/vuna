# 架构

vuna 是单一依赖类型路径（DT）的编译器与工具链：检查、精化与代码生成只有一套实现。
本页是架构总览；语言语义见 [language.md](language.md)，编译器与运行时实现见
[compiler.md](compiler.md)，工具使用见 [tooling.md](tooling.md)，流程与门禁见
[process.md](process.md)。

## 编译链

```text
源文件
 → Frontend.Lexer / Parser
 → Frontend.Packages.Pkg（manifest / workspace / 依赖闭包）
 → Loader.Load / Resolve（import 图、fixity、名字解析、层约束）
 → Elab.Driver（Records/Derive 展开 → 双向精化、定义性相等、终止与覆盖率检查）
 → Lowering.Program（擦除视图 → Core → IR、表示与入口分类）
 → Native.Module（IR → 汇编 → cc）
```

`elab` / `build` 与语言夹具共用这一条链、同一套精化结果；`elab` 只跑精化与代码生成检查并写
接口缓存，`build` 复用精化结果再做 lower / codegen（`--emit-only` 只产后端文件集）。命令选择
规则见 [tooling.md](tooling.md)，各阶段实现细节见 [compiler.md](compiler.md)。

## 包与默认包角色

仓库只有五个包：

- `packages/prelude/`：语言隐式内建模块 `Prelude`，随编译器安装分发并作为隐式内建层加载。
- `packages/base/`：标准库 `Base.*`，随编译器安装分发并作为显式 import 的标准库。
- `packages/compiler/`：前端、加载器、精化、降级、native 后端、编译器 API 与驱动。
- `packages/test/`：测试夹具库 `Test.*`，随编译器安装分发并隐式注入。
- `packages/vuna/`：唯一入口应用，无 `lib/`；编译器命令与 `test` 命令的实现都在 `apps/` 下，
  通过 `[app-dependencies]` 组合 compiler。

`Prelude`、`Base`、`Test` 是三个默认包角色（`prelude` / `base` / `test`）：默认提供者由 vuna home
的 `lib/vuna/default-packages.toml` 映射到 `lib/vuna/packages/{prelude,base,test}`，依赖拓扑固定为
`base → prelude`、`test → prelude + base`、普通包 → 三者。根 manifest（workspace 根或单包根）
可用 `[override.dependencies]` 整套覆盖三个角色；override 对整棵依赖闭包生效，成员与依赖包
自己的 override 不生效，普通 `[dependencies]` 中的角色别名不参与解析。没有 vuna home 且没有
完整 override 时，普通包加载报缺少默认包清单。用户依赖方向由 manifest 与 loader 强制，vuna
应用通过 `[app-dependencies]` 组合 compiler。

## 统一入口

只有一个可执行文件 `vuna`：编译器命令（`elab` / `build` / `help` / `version`）与 `test`
同进程分发，由 `Apps.Main` 直接路由到各自实现。`Prelude` / `Base` / `Test` 源码分别随安装
分发到 vuna home 的 `lib/vuna/packages/{prelude,base,test}`，默认映射与 override 见上节。
编译器与工具运行时从源码加载它们，不再内嵌精化产物；发布产物只有 `vuna` 与 vuna home，不含 `.s`
（自举与发布链见 [compiler.md](compiler.md) 与 [process.md](process.md)）。

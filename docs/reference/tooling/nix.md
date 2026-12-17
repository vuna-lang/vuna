# Nix 导出与安装

本页是 flake 导出的分类与使用口径：哪些是给用户装的、哪些只服务仓库开发、哪些是内部
构建缓存；稳定通道怎么取；三方仓库怎么把 vuna 当 flake input 用。

导出面的名字（包 / apps / devShells）逐条写在 `flake.nix`；每个名字怎么构建在 `nix/`
（入口 `nix/outputs.nix`）。一屏读完的目录约定见 [nix/README.md](../../../nix/README.md)。

## 1. 导出总览

| output                                       | 内容                                                                                                               |
| -------------------------------------------- | ------------------------------------------------------------------------------------------------------------------ |
| `packages.<system>`                          | 见 §2。用户面 + 仓库构建产物；没有「跑测试 / 跑门禁」的派生                                                        |
| `apps.<system>`                              | 只登记「命令名 ≠ 包名」的入口：`vuna` / `vunac`（+ `default`）；其余 `nix run .#<name>` 回退到 `packages.<system>` |
| `devShells.<system>`                         | 见 §7。`default` 是空 shell，工具与 `VUNA_*` 都在 `check*` 里                                                      |
| `lib`                                        | 见 §6。`mkVunaPackage` 与 `overlay`，三方仓库的入口                                                                |
| `overlays.<system>.default`                  | 与 `lib.overlay` 同一个函数，nixpkgs 惯例入口                                                                      |
| `legacyPackages.<system>.internal.libStores` | 每个库包一份接口缓存（`$out/store`），插件构建读它；不是可安装产物                                                 |
| `formatter.<system>`                         | `treefmt`（配置在根 `treefmt.toml`：vuna / nix / toml / sh / json / md / yml / py）                                |

仓库脚本不在导出里：门禁是 `checks/specs` + `checks/*.sh`，开发工具在 `scripts/`，
由 devShell 注入 `VUNA_*` 后直接跑原始二进制（口径见 [verify.md](verify.md)、
[verification.md](../../../.agents/rules/verification.md)）。

## 2. packages 分类

### 2.1 用户面（装了能跑）

| attr                                                                                   | 是什么                                                                                                                                        |
| -------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------- |
| `default` = `vuna`                                                                     | 完整捆绑包（vuna home）：`bin/vuna` + `libexec/vuna/{vunac,插件}` + `lib/vuna/{packages/{prelude,base},wasm-host,obs,身份文件}` |
| `vuna-fmt` `vuna-lint` `vuna-lsp` `vuna-repl` `vuna-cost` `vuna-test` `vuna-toolchain` | 单个插件二进制（编辑器 / 脚本按需取）                                                                                                         |
| `vuna-target-wasm`                                                                     | wasm 后端插件（编译器按 `VUNA_EXEC_PATH` 找它）                                                                                               |
| `src-vunac`                                                                            | 用当前源码编出的 native 编译器：`bin/vunac` + `lib/vuna/{packages/{prelude,base},身份文件}`；`--target native` 在进程内                                                                  |
| `src-vunac-wasm`                                                                       | 上面的编译器 + wasm 后端插件，同目录组装                                                                                                      |
| `src-vuna-base` / `src-vuna-obs`                                                       | 生态包源码树（含 `vuna.toml`），给三方按 path 依赖或 `VUNA_BASE` 用；不是可执行                                                               |

编译器从可执行文件位置向上找 `lib/vuna/layout` 得到 home（`bin/vuna` 与 `libexec/vuna/*` 都适用），标准库在 `<home>/lib/vuna/packages/base`；bundle 另在根上留 `base/`、`wasm-host/` 两个相对符号链接，供上一版锚点编译器过渡期使用。

### 2.2 仓库构建产物（内部语义）

| attr                                                         | 用途                                                                                                     |
| ------------------------------------------------------------ | -------------------------------------------------------------------------------------------------------- |
| `release-vunac`                                              | 自举锚点（stage0）：解包 `bootstrap.lock` 指向的已发布二进制，只校验 `sha256`                            |
| `src-vunac-stage1` / `src-vunac-stage2` / `src-vunac-stage3` | 自举链的三跳派生（上一跳编译器编当前源码，`--opt 3`）；`stage2 == stage3`，bump / release / 门禁共享缓存 |
| `src-vuna-core-state`                                        | 从 `packages/shared/prelude` 生成的两份内建产物（`CoreState` + `CoreSurface`）                              |
| `src-vuna-builtin-artifact`                                  | 上面那份产物的生成器（devShell 用它刷工作树）                                                            |
| `src-vuna-version-module` / `src-vuna-build-version`         | 构建期版本模块 / 完整版本串文件                                                                          |
| `src-vuna-native-ir`                                         | native 后端 IR dump 调试入口                                                                             |
| `src-vunac-debug`                                            | 未 strip 的同源编译器（只给 gdb / DWARF）                                                                |
| `vuna-cli`                                                   | 只有入口路由、没有插件目录；`vuna` 捆绑包用它组装                                                        |
| `vuna-dev` / `vuna-release`                                  | 仓库专用工具（`vuna-dev verify`、发布门禁）                                                              |
| `prewarm-compiler` / `prewarm-tools`                         | CI 预热集合的符号链接聚合（推 Cachix 用）                                                                |

### 2.3 内部缓存

`legacyPackages.<system>.internal.libStores.<name>` 是 29 个库包派生，键就是包目录名
（`prelude` / `vunac` / `compiler-base` / `vuna-frontend` …）：每个 `$out/store` 是包状态（接口 /
模块顺序 / 包身份），供插件派生复用。它们和锚点编译器同身份，对外没有语义，不要当 API 用。

## 3. 哪些是源码构建

| 类别                                       | 来源                                                                                                         |
| ------------------------------------------ | ------------------------------------------------------------------------------------------------------------ |
| `release-vunac`                            | **不是源码构建**：`bootstrap.lock` → GitHub Release 的 `vunac-<version>-x86_64-linux.tar.zst`，`sha256` 校验 |
| `vuna` 捆绑包的 `libexec/vuna/vunac`                | 就是 `release-vunac`；插件 / base / obs / wasm-host 由当前源码构建                                           |
| `src-vunac` / `src-vunac-wasm`             | 当前源码，用锚点编出来                                                                                       |
| 插件、库包 store、`src-vuna-core-state` 等 | 当前源码，用锚点编                                                                                           |

发布流水线是唯一的例外：`bundle` job 用 `VUNA_ANCHOR_ARTIFACT` 把锚点换成同一提交的 stage2，
所以发布的 tarball 里编译器、插件、库包 store 全部同源。外部用 flake 从同一个 tag 构建时
没有这一步，编译器仍是 `bootstrap.lock` 的上一版锚点。

## 4. 版本与通道

版本串由 `[workspace] version`（仓库根 `vuna.toml`，值为最近一次已发布的版本）与构建类别决定：

| 类别      | 版本串                             | 谁产生                                        |
| --------- | ---------------------------------- | --------------------------------------------- |
| `release` | `<version>`                        | 发布 tag（CI 注入 `VUNA_BUILD_KIND=release`） |
| `local`   | `<version>.local.<短 sha>[-dirty]` | 本地 / 外部 `nix build`（缺省）               |

`VUNA_BUILD_KIND` / `VUNA_BUILD_DATE` 只能由构建入口用 `nix build --impure` 注入，所以
**外部从 tag 构建出来的是 `local` 串**：功能等价，但不是发布的那个 tarball。

通道不是文件，而是已发布版本的投影（解析在 `vuna-release channel`）：

| 通道                 | 指向                                                 |
| -------------------- | ---------------------------------------------------- |
| `main`               | 最新提交（不稳定）                                   |
| `stable` / `latest`  | 最近一次正式版；当前还没有正式版                     |
| `unstable` / `alpha` | 任何阶段的最近一次发布（与 `bootstrap.lock` 同一版） |

flake 里只声明 `x86_64-linux`：锚点是该架构的发布产物，且构建期要执行它。

## 5. 安装与运行

profile 安装（`packages.<system>.default` = `vuna`）：

```console
nix profile install github:vuna-lang/vuna                    # main
nix profile install github:vuna-lang/vuna/v0.1.0-alpha.7      # 发布 tag
nix profile install .#vuna                                    # 当前 checkout
```

装完 `vuna` / `vunac` / 各插件都在同一个 `$out/bin` 里：入口按 `/proc/self/exe` 找插件目录，
包源码在 `$out/lib/vuna/packages/`，`vuna <cmd>` 直接可用。单装插件也可以（`nix profile install .#vuna-lint`），
但**不要**单装 `vuna-cli`（只有路由）或 `src-vunac`（没有 base）。

不装也可以跑：

```console
nix run github:vuna-lang/vuna -- check hello.vuna
nix build .#vuna --out-link result && ./result/bin/vuna help
nix run .#vuna-fmt -- --check .            # packages 回退：等价于包里的 vuna-fmt
nix run .#vunac -- version                 # 自举锚点编译器
```

`nix run vuna -- <cmd>` 是注册表别名，仓库无法自注册，需要一次：

```console
nix registry add vuna github:vuna-lang/vuna
```

flake 的 `nixConfig` 里声明了 cachix substituter；它只对**顶层** flake 生效，被当 input 引入时
不会自动带过来。

## 6. 三方仓库

### 6.1 作为 flake input

```nix
{
  inputs.vuna.url = "github:vuna-lang/vuna";                 # main
  # inputs.vuna.url = "github:vuna-lang/vuna/v0.1.0-alpha.7"; # tag
  # inputs.vuna.url = "github:vuna-lang/vuna?rev=<sha>";      # 精确 pin
  inputs.nixpkgs.follows = "vuna/nixpkgs";

  outputs = { self, nixpkgs, vuna }:
    let system = "x86_64-linux";
    in {
      devShells.${system}.default = nixpkgs.legacyPackages.${system}.mkShell {
        packages = [ vuna.packages.${system}.vuna ];
      };
    };
}
```

`vuna.packages.${system}.vuna` 自带 base 与全部插件，进 `mkShell` / `buildInputs` 后可当普通
工具链调用（`vuna check` / `vuna pack`）。需要「当前源码」的编译器而不要产品入口时用
`src-vunac-wasm`，并自己提供 base（§6.3）。

### 6.2 把 vuna 包构建成派生

```nix
# 目录布局：hello/vuna.toml、hello/apps/Main.vuna；manifest 里写
#   [dependencies]
#   vuna-base = "../vuna-base"
vuna.lib.mkVunaPackage {
  pkgs = nixpkgs.legacyPackages.${system};     # 三方仓库自己的 nixpkgs
  pname = "hello";                             # 与 [package] name 一致
  src = ./hello;
  compiler = vuna.packages.${system}.src-vunac-wasm;
  # 键是 manifest 里写的相对路径（相对包目录），值是对应的派生
  deps = { "../vuna-base" = vuna.packages.${system}.src-vuna-base; };
}
```

`mkVunaPackage` 只做三件事：把 `src` 拷进构建目录、按 `deps` 的相对路径摆好依赖、用干净
对象库调 `vunac pack`。不 patch `vuna.toml`，产物落在 `$out/bin/<pname>`。其它参数：
`target`（`native` / `wasm`）、`env`（额外环境变量，字符串表）。

`lib` 不提供 `mkVunaCheck`：测试与门禁在仓库里是 check 脚本，不是派生。三方要跑检查，
在 devShell 里执行 `vuna check .`（`packages.vuna` 已带编译器与插件）。

### 6.3 依赖 vuna-base / vuna-obs

生态包源码树由 `vuna.packages.${system}.src-vuna-base` / `.src-vuna-obs` 给出，两种接法：

- `vuna.toml` 里按 path 依赖（配合 `mkVunaPackage` 的 `deps`，见上）；
- 编译器侧覆盖：`VUNA_BASE=<vuna-base 的 store 路径>`（只对无 manifest 的 ad-hoc 文件生效；
  常规包必须在 `[dependencies]` 里声明）。

`vuna` 捆绑包把两份源码装在 `$out/lib/vuna/packages/base` 与 `$out/lib/vuna/obs`（根上另有过渡期的 `base` 相对链接），所以直接用 bundle 时不需要额外设置。

### 6.4 overlay

```nix
{
  # 两种写法等价：`overlays.default` 是 nixpkgs 惯例入口，`lib.overlay` 保留。
  nixpkgs.overlays = [ inputs.vuna.overlays.default ];
  environment.systemPackages = [ pkgs.vuna ];
}
```

overlay 提供 `vuna` / 各插件 / `vunac` / `vunac-wasm`（面向用户的命令名，不带来源前缀）。注意它们由**本 flake
自己的 nixpkgs** 构建（构建图以它为输入），不是 `prev`；混用两套 nixpkgs 时这是唯一需要
知道的差别。

## 7. devShells

| shell                   | 内容                                                            |
| ----------------------- | --------------------------------------------------------------- |
| `default`               | 空 shell（不注入任何工具 / 变量）                               |
| `plan`                  | `vuna-dev` + `vuna-test`（CI plan 步骤）                        |
| `check` / `check-tools` | 工具面全量：编译器、插件、`cc`、wasm 工具、Playwright、`VUNA_*` |
| `check-compiler`        | 只装编译器侧需要的插件（不含 cli / cost / lsp / repl）          |
| `check-native`          | `check` + native 编译器（`VUNA_ALT_NATIVE`）                    |
| `check-native-compiler` | `check-compiler` + native 编译器                                |

本地循环、门禁与基准都在这些 shell 里跑：

```console
nix develop .#check -c vuna-test --all
nix develop .#check -c bash bench/run.sh --target all --check
nix develop .#check-native -c vuna-dev verify run --profile bump
```

## 8. 组织约定

- **Nix 只做两件事**：从源码构建产物（编译器 / 插件 / 库包 store / bundle / 生成物），
  以及给 devShell 注入环境。命令行为、测试编排、门禁与基准都是仓库脚本。
- 新增导出前先判断：它是「装了能跑」的东西吗？不是就放
  `legacyPackages.<system>.internal` 或留在 `packages` 但按 §2.2 标注；不要为了一行脚本
  造派生。
- 跑测试的派生不允许存在：`checks/specs` 的 `[[observe]]` 指向脚本，参数走 `[check.env]`。
- **插件集合只有一份**：`nix/build/plugin-policy.nix`。加插件时策略行漏写、或表里留着已
  删除的包，求值直接失败；bundle / `VUNA_EXEC_PATH` / devShell / 预热 / overlay 都由它派生。

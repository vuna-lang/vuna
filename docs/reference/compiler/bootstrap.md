# 自举与锚点

本页说明 vuna 的自举链、`bootstrap.lock` 的边界与更新方式。语言层的效应边界见
[effects.md](../language/effects.md)；编译器闭包黑名单与断言脚本在 `checks/{data,lib}/`。

## 概念

同一份发布产物在链上有三个视角，不是三个东西：

| 说法     | 指什么                                                                                 |
| -------- | -------------------------------------------------------------------------------------- |
| 发布产物 | 某个 `v<version>` Release 里的 `vunac-<version>-x86_64-linux.tar.zst`（该版的 stage3） |
| 自举锚点 | `bootstrap.lock` 固定、用来自举的那份发布产物（derivation `release-vunac`）            |
| stage0   | 锚点在自举链里的编号；它就是上一版发布资产里的 stage3                                  |

- **自举链**：锚点编当前源码得到 stage1，stage1 编同一份源码得到 stage2，stage2 再编一次得到
  stage3。自洽判据只看 `stage2 == stage3`（fixed point）。
- **native 编译器**（`src-vunac`）：同一个锚点把当前源码编到 native，但口径是开发 / 门禁
  （复用接口缓存、strip），**不在自举链上**，也不叫 stage1。`-native` 后缀来自早期「OCaml /
  native 两个完整后端」并存的时期；现在只有一个内建完整后端（wasm 是插件），后缀不再承载
  信息，产物名改用来源前缀（`release-` / `src-`）。
- **编译器自检**是第三件事：`vuna check --lib --app .` 用当前源码自检，与自举链无关。
- **锚点窗口**：锚点前进之前，新语法 / 新 API 不能进链（见「更新锚点」）。

链上的编号统一写 `stage1` / `stage2` / `stage3`；带连字符或空格的写法不要用。

## 自举链

```text
bootstrap.lock（上一版发布的自举产物：bin/vunac + lib/vuna/）
  │  nix 解包并校验 sha256（release-vunac，stage0）
  ▼
stage1：stage0 编译当前编译器源码（.#src-vunac-stage1）
  │
  ▼
stage2 ← stage1 编译同一份源码（.#src-vunac-stage2）
  │
  ▼
stage3 ← stage2 编译同一份源码（.#src-vunac-stage3）      stage2 == stage3（fixed point）
```

三跳各是一个 Nix 派生：输入只有上一跳的编译器与当前源码，同一份源码在 bump / release /
门禁之间共享 store 缓存。

- 仓库里**没有**编译器源码的生成物：`bootstrap.lock` 指向 GitHub Release 的
  `vunac-<version>-x86_64-linux.tar.zst`，nix 只校验 `sha256` 后解包，不重新编译。
- 链上有三跳而 fixed point 看第 2、3 跳：改了代码生成时，旧锚点编出的 stage1 与新一代
  编译器编出的 stage2 必然不同，自洽性只能看「新编译器能否重现自己」。
- 发布侧的 `.s` 文件集只做审计（`vunac-<version>-x86_64-linux.s.tar.zst`），不是任何构建的
  输入。

## 锚点边界

`bootstrap.lock` 三个字段：`version`（发布序列上的版本）、`url`（产物地址）、`sha256`（SRI
摘要）。产物是**打包好的二进制**，不是源码：

- `bin/vunac`：stage3 编译器（发布时以 `--opt 3` 构建）；
- `lib/vuna/build-id`：编译器闭包的内容身份，`Vunac.Loader.CompilerId` 靠它分桶缓存；
- `lib/vuna/build-version`：发布时的完整版本串；
- `lib/vuna/packages/{prelude,base}`：编译器自带的包源码（新版；旧产物没有这一层）。

编译器闭包边界不变：编译器入口闭包（`packages/compiler/vunac/apps/Main.vuna` 的 import 闭包，
含它依赖的 `vuna-ir` / `vunac-base` / `vuna-base`、内建模块 `Core` 与内建 native 后端）可以进锚点；
工具链（fmt / lint / lsp / repl / test / dev / toolchain / release）与 `vuna-target-wasm`
插件永不进入。`checks/data/forbidden.txt` 是黑名单，`checks/lib/closure-check.sh` 在自举链
每一跳的 `.s` 产物上断言它。

## 更新锚点

```console
# 把 bootstrap.lock 指到最近一个已发布版本（需要 gh 认证）
scripts/release/pin-bootstrap.sh
# 指到指定版本
scripts/release/pin-bootstrap.sh 0.1.0-alpha.1
```

- 锚点随**发布**前进：`release.yml` 发完 Release 后用 `AUTOMERGE_TOKEN` 把只改
  `bootstrap.lock` 的提交直推 main（main 上的锚点 = 当前版本）。它只影响开发环境的下一次构建，
  且在 Release 之后发生，所以不参与那次发布的 proof（proof 认 bump 提交的 git tree）。
- tag 指向的提交里锚点还是上一版，因此「在 tag 上重建」用上一版编译器（代码与版本串相同、
  字节不同）；需要逐字节复现时以 Release 里的 `vunac-<version>` 作 stage0。见
  [release.md](../process/release.md) §7.1。
- 硬要求仍然只有一条——**锚点能编译当前源码**。新语法 / 新 API 只有在含它的版本发布之后才能
  用；在那之前用 `-- BOOTSTRAP-TODO(<version>): …` 或 `TODO.md` 条目排期（见
  [release.md](../process/release.md) §5）。
- 开发 / CI 的构建都用同一个锚点（`bootstrap.lock`），保证「编译器 / 插件 / 库包 store」三处
  的 `cache-tag`、`build-id` 同源。发布时 `release.yml` 在 bump 的合并提交上跑链、打包出
  `vunac-<version>-x86_64-linux.tar.zst`，再用链里的 stage2（`VUNA_ANCHOR_ARTIFACT`）重建产品
  bundle，所以 bundle 里的编译器就是这个 tag 的编译器。

## 发布链与本地 A/B

发布与门禁共用 `scripts/release/bootstrap.sh`（派生 `.#src-vunac-stage1/2/3` 是缓存单位）：每跳用全新
包状态、`--opt 3`；stage3 的 `bin/vunac` + `build-id` + `build-version` + `meta.json` 与 `.s`
审计包由 `release.yml` 在 bump 的合并提交上构建并上传到 `v<version>` Release，stage2（与 stage3
逐字节相同）同时作门禁与 bundle 的编译器。本地对比不同编译器版本可以构建多个 `vunac` 做 A/B，
那只是实验产物，不是锚点，也不参与 fixed point。硬不变量见
[AGENTS.md](../../../AGENTS.md)「硬不变量」。

## 相关阅读

- 编译器链路与输出模型：[pipeline.md](pipeline.md)
- 构建图与派生：[../../reference/tooling/index.md](../tooling/index.md)
- 发布流水线与产物：[release.md](../process/release.md)
- 来源与历史：git 历史、[decisions.md](../../decisions.md)

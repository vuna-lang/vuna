# 自举与锚点

本页说明 vuna 的自举链、`bootstrap.lock` 的边界与更新方式。语言层的效应边界见
[effects.md](../language/effects.md)；编译器闭包黑名单与断言脚本在 `checks/{data,lib}/`。

## 自举链

```text
bootstrap.lock（上一版发布的自举产物：bin/vunac + build-id + build-version）
  │  nix 解包并校验 sha256（vunac-bootstrap，stage 0）
  ▼
stage1：stage 0 编译当前编译器源码（.#vunac-stage1）
  │
  ▼
stage2 ← stage1 编译同一份源码（.#vunac-stage2）
  │
  ▼
stage3 ← stage2 编译同一份源码（.#vunac-stage3）      stage2 == stage3（fixed point）
```

三跳各是一个 Nix 派生：输入只有上一跳的编译器与当前源码，同一份源码在 bump / release /
门禁之间共享 store 缓存。

- 仓库里**没有**编译器源码的生成物：`bootstrap.lock` 指向 GitHub Release 的
  `vunac-<version>-x86_64-linux.tar.zst`，nix 只校验 `sha256` 后解包，不重新编译。
- 链上有三跳而 fixed point 看第 2、3 跳：改了 codegen 时，旧锚点编出的 stage1 与新一代
  编译器编出的 stage2 必然不同，自洽性只能看「新编译器能否重现自己」。
- 发布侧的 `.s` 文件集只做审计（`vunac-<version>-x86_64-linux.s.tar.zst`），不是任何构建的
  输入。

## 锚点边界

`bootstrap.lock` 三个字段：`version`（发布序列上的版本）、`url`（产物地址）、`sha256`（SRI
摘要）。产物是**打包好的二进制**，不是源码：

- `bin/vunac`：stage3 编译器（发布时以 `--opt 3` 构建）；
- `build-id`：编译器闭包的内容身份，`Vunac.Loader.CompilerId` 靠它分桶缓存；
- `build-version`：发布时的完整版本串。

编译器闭包边界不变：编译器入口闭包（`packages/compiler/vunac/app/Main.vuna` 的 import 闭包，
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
  字节不同）；需要逐字节复现时以 Release 里的 `vunac-<version>` 作 stage 0。见
  [release.md](../process/release.md) §7.1。
- 硬要求仍然只有一条——**锚点能编译当前源码**。新语法 / 新 API 只有在含它的版本发布之后才能
  用；在那之前用 `-- BOOTSTRAP-TODO(<version>): …` 或 `TODO.md` 条目排期（见
  [release.md](../process/release.md) §5）。
- 开发 / CI 的构建都用同一个锚点（`bootstrap.lock`），保证「编译器 / 插件 / 库包 store」三处
  的 `cache-tag`、`build-id` 同源。发布时 `release.yml` 在 bump 的合并提交上跑链、打包出
  `vunac-<version>-x86_64-linux.tar.zst`，再用链里的 stage2（`VUNA_BOOTSTRAP_LOCAL`）重建产品
  bundle，所以 bundle 里的编译器就是这个 tag 的编译器。

## 实验性多版本构建

需要对比不同编译器版本时，可以在本地构建多个 `vunac` 二进制做 A/B；它们只是实验产物，
不是自举锚点，也不参与 fixed point。

## 发布自举链

`bump 与 `release.yml` 都通过 `scripts/release/bootstrap.sh` 组装 `.#vunac-stage1/2/3`
（派生本身是缓存的单位）；门禁 `checks.bootstrap-selfhost` 复用同一份实现，所以两边不会漂移：

```text
bootstrap.lock ──▶ stage1 ──▶ stage2 ──▶ stage3
                              sha256(stage2) == sha256(stage3)（fixed point）
                              .s 只做审计：二进制不一致时用差异定位
```

- 每一跳都用全新的包状态目录；`--opt 3` 是 Vuna IR 的最高优化级别（`--opt` 只影响 IR 优化，
  native 的 `cc` 口径固定在 `build.sh` 里）。
- 这一版的产物（`vunac-<version>-x86_64-linux.tar.zst`：stage3 的 `bin/vunac` + `build-id` +
  `build-version` + `meta.json`，以及 `.s` 审计包与 bundle）都由 `release.yml` 在 bump 的合并
  提交上构建并直接上传到 `v<version>` Release。同一次链输出的 stage2 也是发布门禁与 bundle
  构建的被测编译器（它与 stage3 逐字节相同）。
- `meta.json` 记录 stage0 身份与各跳摘要。

## 硬不变量

1. `bootstrap.lock` 指向的二进制必须能编译当前源码；
2. 自举链 fixed point：stage2 与 stage3 的二进制逐字节一致；`.s` 文件集只做审计；
3. 编译器闭包不含工具链与 wasm 插件（`checks/data/forbidden.txt`）；
4. 编译器自检通过：`vuna check --lib --app .` 能检查自身源码。

## 相关阅读

- 编译器链路与输出模型：[pipeline.md](pipeline.md)
- 构建图与派生：[../../reference/tooling/index.md](../tooling/index.md)
- 发布流水线与产物：[release.md](../process/release.md)
- 来源与历史：git 历史、[decisions.md](../../decisions.md)

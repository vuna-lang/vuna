# 自举与种子

本页说明 vuna 自举链、`seed-native/` 的边界与轮换流程。语言层的效应边界见
[effects.md](../language/effects.md)；TCB 黑名单与轮换脚本在 `nix/seed/`。

## 自举链

```text
seed-native/（提交入库的 .s + build.sh）
  │  cc
  ▼
vunac-seed（stage 0）
  │  pack --no-compile --target native packages/compiler/vunac
  ▼
stage1 文件集（.s + build.sh） ── cc ──▶ vuna-stage1
  │  pack --no-compile --target native packages/compiler/vunac
  ▼
stage2 文件集 ── 与 stage1 逐字节一致（fixed point）
```

- `vunac-seed` 是提交入库的信任锚点；它只依赖 `seed-native/` 与 `cc`，不经过任何
  外部语言编译器。
- `checks.seed-native-selfhost` 守三段：TCB 黑名单 / 文件集 allowlist、seed 能编译当前
  源码、`stage1 == stage2`；seed 落后于源码只报告 lag，不失败。
- 产品 bundle 的编译器插件就是 `vunac-seed`；库包与插件派生也由同一个 seed 构建，
  保证 `cache-tag` / `build-id` 同源。

## 发布自举链

发布时（`release.yml`）由 `scripts/release/bootstrap.sh` 从当前源码跑三跳，stage3 的二进制
是这一版的信任锚点：

```text
seed-native/ ──cc──▶ vunac-seed（stage 0）
  │ pack --target native --opt 3
  ▼
stage1 ──pack──▶ stage2 ──pack──▶ stage3
                          sha256(stage2) == sha256(stage3)
                          stage2 的 .s == stage3 的 .s（逐字节）
```

- 每一跳都用全新的包状态目录；`--opt 3` 是 Vuna IR 的最高优化级别（`--opt` 只影响 IR
  优化，native 的 `cc` 口径固定在 `build.sh` 里）。
- 发布资产 `vunac-<version>-x86_64-linux.tar.zst` 是 stage3 的 `bin/vunac`；同一次 pack
  产出的 `.s` 文件集单独打包（`vunac-<version>-x86_64-linux.s.tar.zst`），**只做审计**，
  不参与任何构建。
- `meta.json` 记录 stage0 身份与各跳摘要；发布说明里附同一份摘要（`stage-hashes.txt`）。

## 种子策略

`seed-native/` 只含编译器入口闭包：

- `packages/compiler/vunac/app/Main.vuna` 的 import 闭包（`vunac-frontend` / `vunac-core` /
  `vunac-loader` / `vunac-elab` / `vunac-lowering` / `vunac-native` / `vunac-driver` / `vunac`）；
- 它依赖的 `vuna-ir`、`vunac-base`、`vuna-base`、`core` 与内建 native 后端；
- 工具链（`packages/tools/cli/`、fmt / lint / lsp / repl / test / dev）与 `vuna-target-wasm`
  插件**不在 seed**，黑名单见 [`nix/seed/forbidden.txt`](../../../nix/seed/forbidden.txt)。

## 种子轮换流程

```console
# 1. 固定当前源码构建出的 stage1 编译器
nix build .#vunac-native --out-link result-compiler

# 2. 从当前源码重新生成 seed-native（脚本内部做 TCB 断言与 fixed point）
sh nix/seed/rotate-native.sh ./result-compiler/bin/vunac

# 3. 独立提交
git add seed-native nix/seed/files-native.txt nix/seed/rotation-native.txt
git commit -m "chore(seed): ..."
```

轮换是按需事件：seed 落后于源码本身不阻塞 PR；唯一硬要求是**旧 seed 能编译当前源码**。
改动 seed 闭包的 PR 应在同一 PR 内轮换，并加 `seed` 标签优先合并。

改**整数宽度 / 算术语义**这类 codegen 变更时，单次轮换的产物与下一次编译不一定一致：旧
seed 编译出的 stage1 仍按旧宽度求值自己的 Int，但它生成的代码已是新语义。做法是连续轮换
两次——第一次产物只用来再生成一次，不入库；第二次产物通过 `stage1 == stage2` 后才提交。
所有 64 位常量都必须写成 `Int.maxInt/minInt` 或目标级指令序列，源码里不出现旧词法器拒绝的
大整数字面量。

## 种子文件集

- `nix/seed/files-native.txt`：`seed-native/` 的完整相对路径清单，由 rotation 自动同步；
  `checks.seed-native-selfhost` 用它做 allowlist 与数量断言。
- `nix/seed/rotation-native.txt`：rotation 时的源码摘要、文件数、`git_commit` 与时间，
  只用于审计与滞后报告。
- `nix/seed/forbidden.txt`：TCB 黑名单（工具链、wasm 插件、已删除的 OCaml 后端）。

## 效应边界（无 manifest 门控）

`Eff []` 就是纯：不观察也不改变外部世界（发散与不变式破坏不计）。确定性内部可变状态由
`Base.Effect.MutOp.MutOp` 标记行表达；调度器原语不占行。宿主层原语是隐藏的
`@vuna@prim_eff_*` / `@vuna@host@*`，只由 base 的 handler 与编译器/工具链内部使用，
类型固定 `Eff [HostOp] a`；关闭它的只有 `Base.Effect.Host` 的 `runHost` / `hostSync`。
编译器/工具链不得用 `runPure` 在纯签名里隐藏 Eff 执行，也不得在 base 之外就地关闭
宿主行；`checks.eff-boundary` 两项基线都为 0。

## 硬不变量

1. 当前 `seed-native/` 必须能编译当前源码，并与当前源码同步（轮换按需，见上）；
2. rotation 后 `stage1 == stage2`（文件集逐字节一致）；
3. `seed-native/` 只含编译器入口闭包，工具链与 wasm 插件不在 TCB；
4. 编译器自检通过：`vuna check --lib --app .` 能检查自身源码。

## 相关阅读

- 编译器链路与输出模型：[pipeline.md](pipeline.md)
- 构建图与派生：[../../reference/tooling/index.md](../tooling/index.md)
- 来源与历史：git 历史、[decisions.md](../../decisions.md)
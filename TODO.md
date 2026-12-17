# 版本待办

条目按**允许版本**分组。允许版本 = 这条待办要等该版本**发布之后**才可以开始做。
预览版（alpha / beta / rc）发布只校验结构；正式版 R 发布时，所有允许版本严格小于 R 的
条目必须已完成并从本文件删除（允许版本等于 R 的条目要等 R 发布后才放开）。被跳过的
中间版本不改变这条比较。

源码里「等某个版本发布之后才能做」的改动写成 `-- BOOTSTRAP-TODO(<version>): …`，与这里
的条目一起被门禁检查；允许版本的语义相同（只有正式版按 `<` 拦截）。

跨多个版本的 issue 打 `need-release` 标签，并在这里用 `(#N)` 带上 issue 号。

## 0.1.0-alpha.8

- [ ] (#1240) 删除 `checks/specs/vuna-perf-programs.toml` 里 `treeset` 的过渡 acceptance（`VUNA_ACCEPT`）；先修发布 job 里 C 参考稳定慢 6× 的问题（验收：两次发布读数的 treeset C 参考在 7 ms 量级）。验收：`rg -n 'VUNA_ACCEPT' checks/specs/vuna-perf-programs.toml` 为 0。

## 0.1.0-alpha.9

- [ ] 删除 vuna home 的过渡副本：bundle 根上的 `base` / `wasm-host` 符号链接，以及 anchor 产物根的 `build-id` / `cache-tag` / `build-version`（上一版锚点编译器按旧布局读取）。验收：`rg -n 'BOOTSTRAP-TODO\\(0.1.0-alpha.9\\)' nix/build/bundle.nix nix/anchor.nix` 为 0，且 `nix build .#vuna` 后 `result/base` / `result/wasm-host` 不再存在。
- [ ] (#1185) 删除环境变量改名的过渡双写：旧名 setter（`VUNA_NATIVE_STACK_MB`、`VUNA_NATIVE_MEM_LIMIT`、`VUNA_NATIVE_GC_MIN`、`VUNA_OBS_INTERVAL`、`VUNA_MEMO`、`VUNA_MEMO_MB`、`VUNA_NATIVE_UNIT_CACHE`、`VUNA_PLUGIN_TIMEOUT`、`VUNAC_TAG`、`VUNA_CACHE_TAG`、`VUNA_IFACE_AUDIT` / `VUNA_IFACE_SELFTEST` / `VUNA_IFACE_SELFTEST_BREAK`、`VUNA_IR_STABILITY_GC_MIN`），以及 `VUNA_MEMO` / `VUNA_NATIVE_UNIT_CACHE` 的「`=0` 关闭」旧语义。验收：`rg -n 'VUNA_NATIVE_STACK_MB|VUNA_NATIVE_MEM_LIMIT\b|VUNA_NATIVE_GC_MIN\b|VUNA_OBS_INTERVAL\b|VUNA_MEMO\b|VUNA_MEMO_MB|VUNA_NATIVE_UNIT_CACHE\b|VUNA_PLUGIN_TIMEOUT\b|VUNAC_TAG|VUNA_CACHE_TAG|VUNA_IFACE_(AUDIT|SELFTEST)|VUNA_IR_STABILITY_GC_MIN\b' packages checks nix scripts .github` 为 0（枚举里的 legacy 记录除外），且 `native-surface.baseline` 稳定。
- [ ] (#984) 删除入口目录迁移窗口：`app/`（无前缀）兼容根的读取路径。验收：`Pkg.packageAppRoots` 只保留 `apps/`、`Content.packageFilesEff` 不再收集 `app/`、`CompilerCli.moduleOfRel` / `Toolkit.Changed.Model` / `isUnderAppDir` / `implicitAppModule` 的 `app/` 分支全部删除；`rg -n '"app/"|/app/|app/Main\.vuna' packages docs checks bench --glob '!**/tests/cases/**'` 只剩迁移说明，且 `BOOTSTRAP-TODO(0.1.0-alpha.8)` 清零
- [ ] (#983) 删除 `tests/` 迁移窗口：无前缀名回退（`Loader.Modules.legacyTestModule`）与旧短名模块头兼容（`Loader.Load.legacyTestHeaderLabel`）。验收：`rg -n 'legacyTestModule|legacyTestHeaderLabel' packages` 为 0，且 `BOOTSTRAP-TODO(0.1.0-alpha.9)` 清零。

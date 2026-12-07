# bench/baselines

性能基线统一放在这里。**每个 family 只有一份**，不再按 target 拆文件。

| 文件 | 测什么 | 生成命令 | 检查 |
| --- | --- | --- | --- |
| `programs.json` | `vuna-perf`：全部生成程序 × ocaml/native/wasm | `sh bench/run.sh --target all --runs 5 --warmup 2 --json bench/baselines/programs.json` | `vuna-perf --check`（只比本次跑的 target / benchmark；`--only eff_*` 就是效应子集） |
| `bootstrap.json` | 构建链 / 自举 / 编译墙钟与产物尺寸 | `nix run .#vuna-bench -- --quick --json bench/baselines/bootstrap.json` | `vuna-bench --check` |
| `compiler.json` | 工具链命令（check/pack/map/fmt）墙钟 | `sh bench/compiler.sh --save-baseline`（map 需 `--dev <vuna-dev>`） | `compiler.sh --check` |
| `artifacts.json` | 三端产物：文本文件树/字节/行数、最终二进制大小、分段构建时间（minimal / hello / defs-N / mods-N / self） | `nix run .#vuna-artifacts -- --runs 3 --json bench/baselines/artifacts.json` | `vuna-artifacts --check` |
| `native.json` | 编译器编到 native 后的端到端（`check packages/base` / `compiler` 冷/热；`--growth` 加增长率与 GC）。 | `sh bench/native.sh --full --growth --runs 3 --json bench/baselines/native.json` | `native.sh --check` |
| `native-selfhost.json` | native 与 OCaml 编译器逐成员冷/热 `check --lib --app`，含 native GC 形状与比值；`--selfhost` 另记一次 `backend-check selfhost` 总墙钟。 | `sh bench/native-selfhost.sh --runs 3 --selfhost --json bench/baselines/native-selfhost.json` | 同命令重跑后比 `packages.*.ratio` |

统一重标：

```console
nix build .#vuna --out-link result
nix build .#vuna-native-compiler-with-native --out-link result-native
nix build .#vuna-ocaml-compiler --out-link result-compiler
nix build .#vuna-dev --out-link result-dev
sh bench/update-baselines.sh            # programs + bootstrap + compiler + artifacts + native + native-selfhost
sh bench/update-baselines.sh --only programs
```

口径：

- `programs.json` 的绝对 ms / KB 只与同一机器可比；跨机器只比 `meta` 里的 `git_head` 之外的
  `ratio`（vs 手写 OCaml）与 `rss_ratio`。wasm 另记 `net_median_ms` / `net_vs_handwritten`
  （已减 `meta.node_startup_ms`）。
- `programs.json` 里每个 target 都带 `artifact {bytes, lines}`（wasm 是 `wat_bytes`/`wasm_bytes`）；
  `--check` 用 `--artifact-threshold`（默认 20%）单独比。
- `artifacts.json` 是**尺寸基线**：生成物不含绝对路径/时间戳、工具链由 flake 固定，
  所以文本/二进制大小跨机器可比（默认 5% WARN / 20% FAIL，FAIL 退出 1）；构建耗时只与
  同机同 arch 的基线比，且是软判定（默认看 `*_cpu_ms`，20% / 50%，只报告）。
- `programs.json` / `artifacts.json` / `native.json` / `compiler.json` / `native-selfhost.json`
  都带 `meta.compiler_sha256`（native-selfhost 另记 `native_sha256` / `ocaml_sha256`），指向被测
  二进制；只比绝对值或需换二进制重标时先核对这些摘要。五个文件都带 `meta.arch` / `nproc` /
  编译器版本；口径不一致时只报告 delta。
- `--check` 默认软告警；`--strict` 把 WARN 变 exit 1，`--fail-threshold`（默认 50%）直接失败。
- 基线是回归参照，不是跨机器排行榜：换机器或换编译器后应重新生成，而不是改阈值。
- 重标一律走 nix 包装（`nix run .#vuna-artifacts` / `.#vuna-bench`）：它们把仓库构建的
  `vuna` 放进 PATH 首位。直接 `sh bench/artifact.sh` 会用 PATH 上的 `vuna`，可能命中
  profile 里的旧编译器（症状：老二进制编不动新输入，报 `IC_FuelExhausted` 之类）。

已知口径边界：

- `programs.json` 的 `meta.git_head` / `git_dirty` 记录生成时的源码状态；`--check` 不读这两个字段。
- `programs.json` / `artifacts.json` 的 wasm 条目记 `meta.wasm_tools` 与 `meta.wasm_opt`：
  `.wasm` 字节由这两个工具版本共同决定，两者任一变化都要整批重标。
  wasm 的构建耗时现在分 `toolchain`（`wasm-tools parse`）与 `postprocess`（`wasm-opt`）两段，
  二进制大小与运行时间都按优化后的产物口径。
- `bootstrap.json` 由构建链自己测量（stage0/stage1/product），与 `compiler.json` 的 CLI 命令不是同一负载，不要混用成一个信号。
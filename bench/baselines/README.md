# bench/baselines

这里是入库的读数快照：`bench/*.sh --check` 在找不到上一版发布读数、也没有本机录制时回退到它。
读数的位置是 Release 资产（`readings-<version>-<check>-<file>`），回归对比的参照是「最近一个
带该读数的发布」；口径、取法与解析顺序见
[performance.md](../../docs/reference/tooling/performance.md#读数与基线)。

| 文件 | 测什么 | `--check` 的正式参照 |
| --- | --- | --- |
| `programs.json` | `vuna-perf`：全部生成程序 × native/wasm | 上一版发布的 `readings-*-programs.json` |
| `artifacts.json` | 产物文本树 / 二进制大小 / 分段构建时间 | 上一版发布的 `readings-*-artifacts.json` |
| `bootstrap.json` | 构建链（anchor / stage1 / product / self）墙钟与 `.s` 产物尺寸 | 本机录制（`bench/record.sh --only bootstrap`） |
| `compiler.json` | 工具链命令（check/pack/map/fmt）墙钟 | 本机录制（`--only compiler`） |
| `native.json` | native 编译器的端到端与增长率 | 本机录制（`--only native`） |

录一份本机读数：

```console
nix build .#vuna --out-link result
bash bench/record.sh                    # 全部五项 → ~/.vuna/readings/local/
bash bench/record.sh --only programs    # 只录一项
```

取回上一版发布的读数（用于跨版本对比或离线排查）：

```console
scripts/release/readings.sh latest --name programs.json
scripts/release/readings.sh fetch --into /tmp/readings
nix develop .#check -c bash bench/run.sh --check --baseline /tmp/readings/programs.json
```

口径：

- `programs.json` 的绝对 ms / KB 只与同一机器可比；跨机器只比 `ratio`（vs 手写 C）。
  wasm 另记 `net_median_ms` / `net_cpu_ms` / `net_rss_kb`（已减 `meta.node_startup_ms`）。
  RSS ratio 只在 `meta.arch` + `meta.nproc` 与当前机器一致时判 FAIL / WARN；跨机器只报告
  （V8 堆与 `ru_maxrss` 随宿主规格变化），产物字节仍按 20% 判。
- `programs.json` 里每个 target 都带 `artifact {bytes, lines}`（wasm 是 `wat_bytes`/`wasm_bytes`）；
  `--check` 用 `--artifact-threshold`（默认 20%）单独比。
- `artifacts.json` 是**尺寸基线**：生成物不含绝对路径/时间戳、工具链由 flake 固定，
  所以文本/二进制大小跨机器可比（默认 5% WARN / 20% FAIL，FAIL 退出 1）；构建耗时只与
  同机同 arch 的基线比，且是软判定（默认看 `*_cpu_ms`，20% / 50%，只报告）。
- 四个文件都带 `meta.compiler_sha256` / `meta.arch` / `nproc` / 编译器版本；口径不一致时只报告 delta。
- `--check` 默认软告警；`--strict` 把 WARN 变 exit 1，`--fail-threshold`（默认 50%）直接失败。
- 基线是回归参照，不是跨机器排行榜：换机器或换编译器后重新录制，而不是改阈值。
- 录制一律用仓库构建的二进制：先 `nix build .#vuna --out-link result`，再
  `bash bench/record.sh`（它把 `result/bin/vuna` 传成 `--compiler`）。直接 `bash bench/artifact.sh`
  会用 PATH 上的 `vuna`，可能命中 profile 里的旧编译器（症状：老二进制编不动新输入，报
  `IC_FuelExhausted` 之类）。

已知口径边界：

- `programs.json` 的 `meta.git_head` / `git_dirty` 记录生成时的源码状态；`--check` 不读这两个字段。
- `programs.json` / `artifacts.json` 的 wasm 条目记 `meta.wasm_tools` 与 `meta.wasm_opt`：
  `.wasm` 字节由这两个工具版本共同决定，两者任一变化都要重录。
  wasm 的构建耗时分 `toolchain`（`wasm-tools parse`）与 `postprocess`（`wasm-opt`）两段，
  二进制大小与运行时间都按优化后的产物口径。
- `bootstrap.json` 由构建链自己测量（anchor / stage1 / product / self），与 `compiler.json`
  的 CLI 命令不是同一负载，不要混用成一个信号。

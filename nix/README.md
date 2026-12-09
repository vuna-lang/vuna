# nix/ —— 构建图、CI 门禁与仓库工具

`flake.nix` 只保留输入与委托；本目录按职责分区：

| 路径 | 职责 |
| --- | --- |
| `build/` | flake outputs 组装：`common.nix`（系统 / 工具集 / 版本）、`packages.nix`（自举链、自举后端编译器、开发 runner）、`run-tests.nix`、`outputs.nix` |
| `checks/` | 门禁：`registry.toml` 与 `cases/` 是登记来源，`*.sh` 是入口脚本，`lib/` 是共享实现，`data/` 是基线 / 白名单 / 预算 |
| `nix/seed/` | seed rotation 与 TCB 断言：`rotate.sh`、`tcb-check.sh`、`tcb-allowlist.sh`、`forbidden.txt`、`files.txt`、`rotation.txt` |
| `tools/` | 非门禁的开发工具：`metrics.sh`、`context-budget.sh`、`obs.sh`、`backend-check.sh`（跨编译器 conformance，`nix run .#backend-check`） |
| `checks/registry.toml` / `checks/cases/` | 门禁登记（registry 条目与 case 条目）；`vuna-dev verify plan|run` 是本地与 CI 的同一入口 |

## 约定

- 新增 check：入口脚本放 `checks/`，共享实现放 `checks/lib/`。registry 条目在
  `checks/registry.toml` 登记并给 `checks/data/check-ledger.tsv` 写覆盖理由；case 条目写
  `checks/cases/<name>/case.toml`（`description` 即理由）。`checks.vuna-checks-inventory`
  拒绝 orphan 脚本，`nix/build/outputs.nix` 求值拒绝 registry 漏理由的 check。
- `build/outputs.nix` 求值还要求 registry 的 kind/cost/trigger 与 check-ledger 自洽；
  registry 的 kind / cost / trigger（求值期校验）。
- 门禁数据（allowlist / min / budget / baseline）放 `checks/data/`，由对应脚本读取。
- 独立工具只放 `tools/`，不直接作为 check；check 通过 shell 调用。
- `nix/seed/` 的文件只能由 `nix/seed/rotate.sh` 更新；`files.txt` 与 `rotation.txt` 是生成物。
- 改 Nix 文件后跑 `nix fmt`；`checks.vuna-nix-fmt` 在 CI 校验格式。

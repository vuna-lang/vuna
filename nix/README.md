# nix/ —— 构建图、CI 门禁与仓库工具

`flake.nix` 只保留输入与委托；本目录按职责分区：

| 路径 | 职责 |
| --- | --- |
| `build/` | flake outputs 组装：`common.nix`（系统 / 工具集）、`version.nix`（版本 / 构建类别）、`packages.nix`（自举链、自举后端编译器、开发 runner）、`run-tests.nix`、`outputs.nix` |
| `checks/` | 门禁：`cases/` 与 `meta.toml` 是登记，`*.sh` 是入口脚本，`lib/` 是共享实现，`data/` 是基线 / 白名单 / 预算 |
| `nix/seed/` | seed rotation 与 TCB 断言：`rotate-native.sh`、`tcb-check.sh`、`tcb-allowlist.sh`、`forbidden.txt`、`files-native.txt`、`rotation-native.txt` |
| `tools/` | 非门禁的开发工具：`context-budget.sh`、`obs.sh`、`backend-check.sh`（跨编译器 conformance，`nix run .#backend-check`） |
| `checks/cases/` | 门禁登记；`vuna-gate verify plan|run` 是本地与 CI 的同一入口 |

## 约定

- 新增 check：入口脚本放 `checks/`，共享实现放 `checks/lib/`，`checks/cases/<name>/case.toml`
  写 `description` 与 `[[observe]]` / `[suite]`；`vuna-gate verify validate` 检查脚本、能力、
  id、cost 与字段完整性。
- `build/outputs.nix` 求值只确认 `checks/cases` 目录完整；字段合法性由
  `verify validate` 负责。
- 门禁数据（allowlist / min / budget / baseline）放 `checks/data/`，由对应脚本读取。
- 独立工具只放 `tools/`，不直接作为 check；check 通过 shell 调用。
- `nix/seed/` 的文件只能由 `nix/seed/rotate-native.sh` 更新；`files-native.txt` 与
  `rotation-native.txt` 是生成物。
- 改 Nix 文件后跑 `nix fmt`；`checks.vuna-nix-fmt` 在 CI 校验格式。

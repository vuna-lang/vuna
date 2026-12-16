# nix/ —— 构建图与自举闭包断言

`flake.nix` 只保留输入与委托；本目录按职责分区：

| 路径 | 职责 |
| --- | --- |
| `build/` | flake outputs 组装：`common.nix`（系统 / 工具集）、`version.nix`（版本 / 构建类别）、`packages.nix`（自举链、自举后端编译器）、`outputs.nix`、`mk-vuna-package.nix`（三方 `lib.mkVunaPackage`） |
| `bootstrap/` | 自举闭包断言：`closure-check.sh`（链上每一跳的 `.s` 产物）与 `forbidden.txt`（禁止进入编译器闭包的模块） |

仓库脚本不在这里：门禁入口在 `checks/`，开发工具在 `scripts/dev/`。本目录只描述
「从源码到 store 路径」的构建图与自举不变量。

## 约定

- 新增 check：入口脚本放 `checks/`，共享实现放 `checks/lib/`，`checks/specs/<name>.toml`
  写 `description` 与 `[[observe]]` / `[suite]`；`vuna-dev verify validate` 检查脚本、能力、
  name、cost 与字段完整性。
- `build/outputs.nix` 求值只确认 `checks/specs` 目录非空；字段合法性由
  `vuna-dev verify validate` 负责。
- 门禁数据（allowlist / min / budget / baseline）放 `checks/data/`，由对应脚本读取。
- check 通过 shell 调用脚本；没有「构建即跑测试」的派生，也没有只注入环境的包装命令。
- `nix/bootstrap/` 只有两个静态文件；自举锚点本身由仓库根的 `bootstrap.lock` 指向的发布
  产物决定，改它走 `scripts/release/pin-bootstrap.sh`。
- 改 Nix 文件后跑 `nix fmt`；`vuna-hygiene` 在 CI 校验格式。

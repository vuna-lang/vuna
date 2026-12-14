# 版本待办

条目按**目标版本**分组。目标版本 = 这条待办必须在这次发布完成（比较用 `≤`，中文
「以下」含边界）；发布门禁 `vuna-release check` 要求目标版本 `≤` 本次发布版本的条目
全部完成并从本文件删除。跳过中间版本发布时，被跳过版本的目标同样生效。

源码里「等下一次发布才能做」的改动写成 `-- BOOTSTRAP-TODO(<version>): …`，与这里的
条目一起被门禁检查；目标版本的语义相同。

跨多个版本的 issue 打 `need-release` 标签，并在这里用 `(#N)` 带上 issue 号。

## 0.1.0-alpha.1

- [ ] 发布内用本版 stage3 重建产品 bundle（当前 bundle 的编译器是 `bootstrap.lock` 那一版，
      比 tag 晚一版；做法是 `release.yml` 里用刚构建的 stage3 作为锚点再跑一次
      `nix build .#vuna`）

## 0.1.0-alpha.2

- [ ] nightly 产物的多平台矩阵（当前只有 `x86_64-linux`）

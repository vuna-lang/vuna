# 编译器与自举

## 自举锚点

`bootstrap.lock` 固定上一版发布的编译器产物（stage0，不重新编译）。Nix 派生
`release-vunac` 解包并校验 sha256。锚点只含编译器入口闭包；工具链与 wasm 插件不在其中
（黑名单 `scripts/release/forbidden.txt`）。

## 阶段

- stage0：锚点，检查当前源码全仓（本地门禁）。
- stage1：stage0 编译当前源码得到的编译器；PR 门禁用它检查当前源码全仓。
- stage2 / stage3：stage1 / stage2 依次编译同一份源码；发布判据 `stage2 == stage3` 且 stage2
  检查当前源码通过。

```console
scripts/gate.sh local                         # stage0 check
scripts/gate.sh pr                            # stage1 check
scripts/release/bootstrap.sh bootstrap        # 完整链 + fixed point + stage2 check
```

构建派生在 `nix/build/compilers.nix`；链与产物校验在 `scripts/release/bootstrap.sh`。
`.s` 文件集只做发布审计，不是构建输入。

## 缓存与对象库

编译器按源文件内容与依赖接口摘要做增量检查与代码生成；接口缓存保存在
`VUNA_PKG_STATE` 下。开发 shell 的 `scripts/gen-builtin.sh` 生成内建 `CoreState` /
`CoreSurface`（不入库）；`nix develop .#check` 会刷新它们。检查/精化/码生成始终只有 DT 一条路径。

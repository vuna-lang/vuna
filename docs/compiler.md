# 编译器与自举

## 自举锚点

`bootstrap.lock` 固定上一版发布的 `vuna` 产物（stage0，不重新编译）。Nix 派生
`release-vuna` 解包并校验 sha256，随附 `lib/vuna/packages/{prelude,base,test}` 源码与
`lib/vuna/default-packages.toml` 默认包清单（分别提供 `Prelude` / `Base` / `Test`）。

## 阶段

- stage0：锚点，检查当前源码全仓并跑包内测试（本地快速验证与 PR 门禁）。
- stage1：stage0 编译当前源码得到的 `vuna`。
- stage2 / stage3：stage1 / stage2 依次编译同一份源码；PR 门禁构建到 stage2 并用 stage2 检查
  当前源码全仓；发布判据 `stage2 == stage3` 且 stage2 检查当前源码通过。

```console
scripts/gate.sh local                         # stage0 elab
scripts/gate.sh stage0-test                   # stage0 test --all
scripts/gate.sh pr                            # stage0 test + stage0→stage1→stage2，stage0 与 stage2 elab
scripts/release/bootstrap.sh bootstrap        # 完整链 + fixed point + stage2 elab
```

构建派生在 `nix/build/compilers.nix`；链与产物校验在 `scripts/release/bootstrap.sh`。
发布产物只有 `vuna` 二进制与 vuna home 数据，不产出 `.s` 文件集或审计包。

## 缓存与对象库

编译器按源文件内容与依赖接口摘要做增量检查与代码生成；接口缓存保存在
`VUNA_PKG_STATE` 下，`build` 与 `elab` 共用同一份精化 / 接口缓存。`Prelude` 模块由随安装分发的
prelude 包源码在运行时加载并缓存，二进制不内嵌精化产物。检查/精化/码生成始终只有 DT 一条路径。
`build --debug` 的模块产码缓存键带 debug 标记，与普通构建产物互不复用。

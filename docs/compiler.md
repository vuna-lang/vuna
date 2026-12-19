# 编译器与自举

## 自举锚点

`bootstrap.lock` 固定上一版发布的 `vuna` 产物（stage0，不重新编译）。Nix 派生
`release-vuna` 解包并校验 sha256，随附 `lib/vuna/packages/{prelude,base,test}` 源码；
旧锚点若尚未携带 test，新编译器首个产物会装入当前仓库的 test。

## 阶段

- stage0：锚点，检查当前源码全仓（本地门禁）。
- stage1：stage0 编译当前源码得到的 `vuna`；PR 门禁用它检查当前源码全仓。
- stage2 / stage3：stage1 / stage2 依次编译同一份源码；发布判据 `stage2 == stage3` 且 stage2
  检查当前源码通过。

```console
scripts/gate.sh local                         # stage0 check
scripts/gate.sh pr                            # stage1 check
scripts/release/bootstrap.sh bootstrap        # 完整链 + fixed point + stage2 check
```

构建派生在 `nix/build/compilers.nix`；链与产物校验在 `scripts/release/bootstrap.sh`。
发布产物只有 `vuna` 二进制与 vuna home 数据，不产出 `.s` 文件集或审计包。

## 缓存与对象库

编译器按源文件内容与依赖接口摘要做增量检查与代码生成；接口缓存保存在
`VUNA_PKG_STATE` 下。`Core` 由随安装分发的 prelude 源码在运行时加载并缓存，二进制不内嵌
精化产物。检查/精化/码生成始终只有 DT 一条路径。

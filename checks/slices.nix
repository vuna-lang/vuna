# PR 增量 suite 切片：area → 用例选择器。
#
# 配置在 `checks/registry.toml` 的 `[slices.*]`（area / tier / 单测包 / case 下限 /
# smoke 账本 area），这里只把它与 smoke 账本拼成 `default.nix` 消费的形状。
#
# 用例侧的影响面由各 suite 的 `[family.<name>] areas` 与 `*.steps` 的 `# areas:` 声明，
# 这里只把 area 组合成一个独立的 check（独立 store path，PR 计划器只构建命中的那几个）。
# 语义是**风险定向**：每个用例声明「哪一类改动最可能被它抓到」，不是严格依赖图——
# 严格依赖会得出「前端改动 → 所有用例」（所有夹具都要解析），等于没切。
# 漏检由 nightly 的完整 `suite` 组（gate + e2e）兜底。
#
# `minCases` 是该切片过滤后（area + tier）的 case 数下限：area 名打错、family 从切片里
# 掉出去都会在这里失败。新增夹具只会让计数变大，不需要跟改。
let
  registry = builtins.fromTOML (builtins.readFile ./registry.toml);

  # smoke 账本：`data/smoke-cases.tsv`（area<TAB>case-id）。这里只做词法分组；
  # case 是否存在由 `VUNA_TEST_MIN_CASES` 在 check 运行期按行数校验。
  smokeLines = builtins.filter (line: line != "" && !(builtins.substring 0 1 line == "#")) (
    builtins.filter builtins.isString (builtins.split "\n" (builtins.readFile ./data/smoke-cases.tsv))
  );
  smokeRows = map (
    line:
    let
      parts = builtins.match "([^\t]+)\t([^\t]+)" line;
    in
    {
      area = builtins.elemAt parts 0;
      id = builtins.elemAt parts 1;
    }
  ) smokeLines;
  smoke = builtins.foldl' (
    acc: row: acc // { ${row.area} = (acc.${row.area} or [ ]) ++ [ row.id ]; }
  ) { } smokeRows;
in
builtins.mapAttrs (name: spec: {
  areas = spec.areas;
  tiers = spec.tiers;
  unitTests = spec.unitTests;
  minCases = spec.minCases;
  smokeCases = smoke.${spec.smokeArea} or [ ];
}) registry.slices

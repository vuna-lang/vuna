# PR 增量 suite 切片：area → 用例选择器。
#
# 配置在 `checks/registry.toml` 的 `[slices.*]`（area / tier / 单测包 / smoke 账本 area），
# `minCases` 由 `checks/data/area-counts.json`（`nix/tools/test-inventory.sh --write` 生成）
# 提供；smoke 账本（`data/smoke-cases.tsv`）在求值期校验 area / id / 重复行。
#
# 语义是**风险定向**：每个用例声明「哪一类改动最可能被它抓到」，不是严格依赖图——
# 严格依赖会得出「前端改动 → 所有用例」（所有夹具都要解析），等于没切。
# 漏检由 nightly 的完整 `suite` 组（gate + e2e）兜底。
let
  registry = builtins.fromTOML (builtins.readFile ./registry.toml);
  knownAreas = registry.meta.areas;
  areaCounts = builtins.fromJSON (builtins.readFile ./data/area-counts.json);

  smokeLines = builtins.filter (line: line != "" && !(builtins.substring 0 1 line == "#")) (
    builtins.filter builtins.isString (builtins.split "\n" (builtins.readFile ./data/smoke-cases.tsv))
  );
  badLines = builtins.filter (line: builtins.match "([^\t]+)\t([^\t]+)" line == null) smokeLines;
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
  badSmokeAreas = builtins.filter (row: !(builtins.elem row.area knownAreas)) smokeRows;
  badSmokeIds = builtins.filter (row: builtins.match "[^/]+/[^/]+/.+" row.id == null) smokeRows;
  smokeKeys = map (row: "${row.area}\t${row.id}") smokeRows;
  uniqueSmokeKeys = builtins.foldl' (
    acc: key: if builtins.elem key acc then acc else acc ++ [ key ]
  ) [ ] smokeKeys;
  hasDuplicateRows = builtins.length smokeKeys != builtins.length uniqueSmokeKeys;
  smoke = builtins.foldl' (
    acc: row: acc // { ${row.area} = (acc.${row.area} or [ ]) ++ [ row.id ]; }
  ) { } smokeRows;

  result = builtins.mapAttrs (name: spec: {
    areas = spec.areas;
    tiers = spec.tiers;
    unitTests = spec.unitTests;
    minCases = areaCounts.${builtins.head spec.areas} or 0;
    smokeCases = smoke.${spec.smokeArea} or [ ];
  }) registry.slices;
  emptySmoke = builtins.filter (name: (result.${name}.smokeCases or [ ]) == [ ]) (
    builtins.attrNames result
  );
in
if badLines != [ ] then
  throw "smoke-cases.tsv: malformed line(s): ${builtins.concatStringsSep ", " badLines}"
else if badSmokeAreas != [ ] then
  throw "smoke-cases.tsv: unknown area(s): ${
    builtins.concatStringsSep ", " (map (row: row.area) badSmokeAreas)
  }"
else if badSmokeIds != [ ] then
  throw "smoke-cases.tsv: case id must be <owner>/<family>/<name>: ${
    builtins.concatStringsSep ", " (map (row: row.id) badSmokeIds)
  }"
else if hasDuplicateRows then
  throw "smoke-cases.tsv: duplicate (area, case id) row"
else if emptySmoke != [ ] then
  throw "smoke-cases.tsv: area(s) without smoke cases: ${builtins.concatStringsSep ", " emptySmoke}"
else
  result

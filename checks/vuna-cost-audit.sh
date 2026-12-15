#!/bin/sh
# checks.vuna-cost-audit：代价表的三块门禁（条目 / 容器度量 / 源码重算）。
#
# 三块各自有脚本与自测：条目解析与覆盖、容器度量表、类别 1 重算 ratchet。
# 纯表形状（键唯一 / 不重叠 / 条目数）由 `packages/tools/cost/tests/Table.vuna`
# 断言，这里只跑需要源码、探针或基线的部分。
set -eu

OUT=${1:?usage: vuna-cost-audit.sh OUT}

for s in cost-entries cost-table cost-recompute; do
  sh "checks/lib/$s.sh" "$OUT/$s" --self-test
done

echo "vuna-cost-audit: ok"

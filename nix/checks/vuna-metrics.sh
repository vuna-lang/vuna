#!/bin/sh
# checks.vuna-metrics：固定夹具 packages/compiler/test/corpus/codegen 的 codegen 产物对
# nix/checks/data/codegen.baseline 的精确基线。
#
# 输入固定，所以任何指标漂移都是 codegen 输出变化；剔除 base/Prelude/runtime，
# 避免库/运行时增长重新引入「移动靶」（种子尺寸不设门槛，只由 bench 报告）。
# 由 nix/checks/default.nix 的 mkCheck 调用：cwd 是已暂存的工作树，$1 是输出目录，
# $VUNA 由 Nix 注入。
set -eu

OUT=${1:?usage: vuna-metrics.sh OUT}
: "${VUNA:?VUNA 未设置}"

FIXTURE=packages/compiler/test/corpus/codegen

"$VUNA" pack --no-compile --out "$OUT/fixture" "$FIXTURE"

mkdir -p "$OUT/measure"
count=0
find "$OUT/fixture" -path "$OUT/fixture/.vuna-build" -prune -o -type f -name '*.ml' -print |
  LC_ALL=C sort >"$OUT/fixture-files.txt"
while IFS= read -r f; do
  rel=${f#"$OUT/fixture/"}
  case "$rel" in
    Base/*|Prelude.ml|Vuna_runtime.ml|Vuna_deflocs.ml) continue ;;
  esac
  mkdir -p "$OUT/measure/$(dirname "$rel")"
  cp "$f" "$OUT/measure/$rel"
  count=$((count + 1))
done <"$OUT/fixture-files.txt"
rm -f "$OUT/fixture-files.txt"
[ "$count" -gt 0 ] || { echo "vuna-metrics: no fixture .ml under $OUT/fixture" >&2; exit 1; }

sh nix/tools/metrics.sh "$OUT/measure" nix/checks/data/codegen.baseline

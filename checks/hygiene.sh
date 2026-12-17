#!/bin/sh
# checks.vuna-hygiene：workspace 书写面门禁（treefmt / lint）。
#
# treefmt 按根 `treefmt.toml` 覆盖登记的全部语言（vuna / nix / toml / sh / json / md / yml / py），
# 保持全仓口径，作为绕过 pre-commit 时的兜底；`--ci` = 无缓存 + 改动即失败。
# lint 只选 `packages/<region>/<pkg>/{lib,app}`（`tests/` 是故意的反例）。
set -eu

OUT=${1:?usage: hygiene.sh OUT}
: "${VUNA_TREEFMT:?VUNA_TREEFMT 未设置}"
: "${VUNA_LINT:?VUNA_LINT 未设置}"

mkdir -p "$OUT"

"$VUNA_TREEFMT" --ci >"$OUT/fmt.log" 2>&1 &
fmt_pid=$!

"$VUNA_LINT" --max-warnings 0 >"$OUT/lint.log" 2>&1 &
lint_pid=$!

status=0
wait "$fmt_pid" || status=1
wait "$lint_pid" || status=1

if [ "$status" -ne 0 ]; then
  for log in fmt lint; do
    if [ -s "$OUT/$log.log" ]; then
      echo "=== $log" >&2
      cat "$OUT/$log.log" >&2
    fi
  done
  exit 1
fi

#!/bin/sh
# checks.vuna-hygiene：workspace 书写面门禁（fmt / lint / nixfmt）。
#
# 三条互相独立，并行跑；任一失败即失败。改动面只由 pre-commit 拦截（staged 文件），
# 这里保持全仓口径，作为绕过 hook 时的兜底。
set -eu

OUT=${1:?usage: hygiene.sh OUT}
: "${VUNA_FMT:?VUNA_FMT 未设置}"
: "${VUNA_LINT:?VUNA_LINT 未设置}"

mkdir -p "$OUT"

"$VUNA_FMT" --check . >"$OUT/fmt.log" 2>&1 &
fmt_pid=$!

"$VUNA_LINT" --max-warnings 0 >"$OUT/lint.log" 2>&1 &
lint_pid=$!

{ printf '%s\0' flake.nix; find nix -name '*.nix' -print0; } | xargs -0 -r nixfmt --check >"$OUT/nixfmt.log" 2>&1 &
nix_pid=$!

status=0
wait "$fmt_pid" || status=1
wait "$lint_pid" || status=1
wait "$nix_pid" || status=1

if [ "$status" -ne 0 ]; then
  for log in fmt lint nixfmt; do
    if [ -s "$OUT/$log.log" ]; then
      echo "=== $log" >&2
      cat "$OUT/$log.log" >&2
    fi
  done
  exit 1
fi

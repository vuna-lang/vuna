#!/bin/sh
# REPL `:browse` 依赖闭包回归：
#   * 外部 `[dependencies]` 包里的模块能列出导出面；
#   * 依赖闭包里确实不存在的模块仍报 `no such module`。
#
# 用法：sh test/corpus/repl-browse-deps/check.sh <path-to-vuna>
set -u

[ "$#" -ge 1 ] || {
  echo "用法: sh test/corpus/repl-browse-deps/check.sh <path-to-vuna>" >&2
  exit 2
}
VUNA=$1
[ -x "$VUNA" ] || {
  echo "repl-browse-deps: 找不到可执行的 vuna: $VUNA" >&2
  exit 2
}
# REPL 会 `cd` 到临时 workspace；先把路径规范成绝对路径。
case "$VUNA" in
  /*) ;;
  *) VUNA=$(CDPATH= cd -- "$(dirname -- "$VUNA")" && pwd)/$(basename -- "$VUNA") ;;
esac

tmp=$(mktemp -d "${TMPDIR:-/tmp}/vuna-repl-browse-deps.XXXXXX") || exit 1
trap 'rm -rf "$tmp"' EXIT INT TERM

pass=0
fail=0
ok() { pass=$((pass + 1)); }
bad() {
  fail=$((fail + 1))
  printf 'FAIL: %s\n' "$1"
}
check_contains() { # name haystack needle
  case "$2" in
    *"$3"*) ok ;;
    *)
      bad "$1"
      printf '  want substring: %s\n' "$3"
      printf '  actual (tail): %s\n' "$(printf '%s' "$2" | tail -c 300 | tr '\n' ' ')"
      ;;
  esac
}

extdep=$tmp/extdep
mkdir -p "$extdep/lib/Extdep"
cat >"$extdep/vuna.toml" <<'EOF'
[package]
name = "extdep"
EOF
cat >"$extdep/lib/Extdep/External.vuna" <<'EOF'
module Extdep.External where

-- | 外部依赖模块的导出。
export pillar : Int
pillar = 7
EOF

ws=$tmp/ws
mkdir -p "$ws/lib"
cat >"$ws/vuna.toml" <<'EOF'
[package]
name = "repl-browse-deps"

[dependencies]
extdep = "../extdep"
EOF
cat >"$ws/lib/Main.vuna" <<'EOF'
module Main where

import Extdep.External
EOF

out=$(printf ':browse Extdep.External\n:q\n' |
  (cd "$ws" && "$VUNA" repl --history "$tmp/hist-dep" 2>&1))
check_contains "browse dep: 外部依赖模块可查" "$out" "## Extdep.External"
check_contains "browse dep: 列出导出面" "$out" "pillar"

out=$(printf ':browse Extdep.NoSuch\n:q\n' |
  (cd "$ws" && "$VUNA" repl --history "$tmp/hist-missing" 2>&1))
check_contains "browse dep: 依赖内不存在的模块仍报错" "$out" "no such module: Extdep.NoSuch"

if [ "$fail" -ne 0 ]; then
  printf 'repl-browse-deps: %d passed, %d failed\n' "$pass" "$fail"
  exit 1
fi
printf 'repl-browse-deps passed (%d checks)\n' "$pass"
#!/bin/sh
# 106_wasm_log 的断言正文：与 native 同一组阈值 / scope / 格式 / 文件语义。
set -eu

out=$1
runner=$2
work=${TMPDIR:-/tmp}/logsem-wasm-check.$$
rm -rf "$work"
mkdir -p "$work"

clean() {
  env -u VUNA_LOG -u VUNA_LOG_SCOPE -u VUNA_LOG_FORMAT -u VUNA_LOG_FILE "$@"
}

runCase() {
  clean node "$runner" "$out/main.wasm" --dir "$work" "$@" >"$work/out" 2>"$work/err"
}

expect() {
  grep -qF -- "$1" "$2" || {
    echo "missing: $1" >&2
    cat "$2" >&2
    exit 1
  }
}

reject() {
  if grep -qF -- "$1" "$2"; then
    echo "unexpected: $1" >&2
    cat "$2" >&2
    exit 1
  fi
}

# 缺省阈值 warn。
runCase
expect 'ERROR Apps.Main E line' "$work/err"
expect 'WARN Apps.Main W line' "$work/err"
reject 'INFO Apps.Main I line' "$work/err"
reject 'DEBUG Apps.Main D line' "$work/err"
reject 'TRACE Apps.Main T line' "$work/err"

runCase --env VUNA_LOG=deBUG
expect 'INFO Apps.Main I line' "$work/err"
expect 'DEBUG Apps.Main D line' "$work/err"
reject 'TRACE Apps.Main T line' "$work/err"

runCase --env VUNA_LOG=trace
expect 'TRACE Apps.Main T line' "$work/err"

runCase --env VUNA_LOG=2
expect 'INFO Apps.Main I line' "$work/err"
reject 'DEBUG Apps.Main D line' "$work/err"

runCase --env VUNA_LOG=off
[ ! -s "$work/err" ]
[ "$(cat "$work/out")" = "0" ]

runCase --env VUNA_LOG=none
[ ! -s "$work/err" ]

runCase --env VUNA_LOG=info --env VUNA_LOG_SCOPE=Lib.A
expect 'INFO Lib.A A line' "$work/err"
reject 'INFO Lib.AB AB line' "$work/err"
reject 'INFO Apps.Main I line' "$work/err"

runCase --env VUNA_LOG=info --env VUNA_LOG_SCOPE=Lib.AB
expect 'INFO Lib.AB AB line' "$work/err"
reject 'INFO Lib.A A line' "$work/err"

runCase --env VUNA_LOG=info --env VUNA_LOG_SCOPE=Lib
expect 'INFO Lib.A A line' "$work/err"
expect 'INFO Lib.AB AB line' "$work/err"
reject 'INFO Apps.Main I line' "$work/err"

runCase --env VUNA_LOG=info --env "VUNA_LOG_SCOPE=Lib.*"
expect 'INFO Lib.A A line' "$work/err"
expect 'INFO Lib.AB AB line' "$work/err"
reject 'INFO Apps.Main I line' "$work/err"

runCase --env VUNA_LOG=info --env "VUNA_LOG_SCOPE=Lib.?B"
expect 'INFO Lib.AB AB line' "$work/err"
reject 'INFO Lib.A A line' "$work/err"

runCase --env VUNA_LOG=info --env "VUNA_LOG_SCOPE=!Lib.A"
expect 'INFO Lib.AB AB line' "$work/err"
expect 'INFO Apps.Main I line' "$work/err"
reject 'INFO Lib.A A line' "$work/err"

runCase --env VUNA_LOG=info --env "VUNA_LOG_SCOPE=Lib,!Lib.AB"
expect 'INFO Lib.A A line' "$work/err"
reject 'INFO Lib.AB AB line' "$work/err"
reject 'INFO Apps.Main I line' "$work/err"

runCase --env VUNA_LOG=info --env "VUNA_LOG_SCOPE= Lib.A , "
expect 'INFO Lib.A A line' "$work/err"
reject 'INFO Lib.AB AB line' "$work/err"

runCase --env VUNA_LOG=info --env VUNA_LOG_SCOPE=Nope
[ ! -s "$work/err" ]

# jsonl：pid 固定 0（WASI preview1 没有 getpid），键序与转义同 native。
runCase --env VUNA_LOG=info --env VUNA_LOG_FORMAT=JSONL
grep -qE '^\{"ts":[0-9]+,"pid":0,"level":"info","scope":"Lib\.A","text":"A line"\}$' "$work/err" || {
  echo "jsonl key order mismatch" >&2
  cat "$work/err" >&2
  exit 1
}
expect '"level":"error","scope":"Apps.Main","text":"E line"}' "$work/err"
expect '"text":"q:\" b:\\ n:\n t:\t"}' "$work/err"

# 文件 sink：路径相对 preopen 根，退出时宿主 flush。
runCase --env VUNA_LOG=info --env VUNA_LOG_FILE=log.txt
[ -s "$work/log.txt" ]
[ ! -s "$work/err" ]
expect 'INFO Apps.Main I line' "$work/log.txt"

# 打不开的文件回退 stderr。
runCase --env VUNA_LOG=warn --env VUNA_LOG_FILE=missing/dir/log.txt
expect 'WARN Apps.Main W line' "$work/err"

echo ok
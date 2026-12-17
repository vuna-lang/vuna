#!/bin/sh
# 105d 的断言正文：文本日志的阈值 / scope / 格式 / 文件 / 回退语义。
set -eu

bin=$1
work=${TMPDIR:-/tmp}/logsem-check.$$
rm -rf "$work"
mkdir -p "$work"

clean() {
  env -u VUNA_LOG -u VUNA_LOG_SCOPE -u VUNA_LOG_FORMAT -u VUNA_LOG_FILE "$@"
}

runCase() {
  clean "$@" "$bin" >"$work/out" 2>"$work/err"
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

# 缺省阈值 warn：error / warn 输出，info / debug / trace 不输出。
runCase
expect 'ERROR Apps.Main E line' "$work/err"
expect 'WARN Apps.Main W line' "$work/err"
reject 'INFO Apps.Main I line' "$work/err"
reject 'DEBUG Apps.Main D line' "$work/err"
reject 'TRACE Apps.Main T line' "$work/err"

# 名字 / 大写 / 整数阈值。
runCase VUNA_LOG=deBUG
expect 'INFO Apps.Main I line' "$work/err"
expect 'DEBUG Apps.Main D line' "$work/err"
reject 'TRACE Apps.Main T line' "$work/err"

runCase VUNA_LOG=trace
expect 'TRACE Apps.Main T line' "$work/err"

runCase VUNA_LOG=2
expect 'INFO Apps.Main I line' "$work/err"
reject 'DEBUG Apps.Main D line' "$work/err"

runCase VUNA_LOG=off
[ ! -s "$work/err" ]
[ "$(cat "$work/out")" = "0" ]

runCase VUNA_LOG=none
[ ! -s "$work/err" ]

# scope：原始前缀 / 点边界前缀 / glob / 否定 / trim。
runCase VUNA_LOG=info VUNA_LOG_SCOPE=Lib.A
expect 'INFO Lib.A A line' "$work/err"
reject 'INFO Lib.AB AB line' "$work/err"
reject 'INFO Apps.Main I line' "$work/err"

runCase VUNA_LOG=info VUNA_LOG_SCOPE=Lib.AB
expect 'INFO Lib.AB AB line' "$work/err"
reject 'INFO Lib.A A line' "$work/err"

runCase VUNA_LOG=info VUNA_LOG_SCOPE=Lib
expect 'INFO Lib.A A line' "$work/err"
expect 'INFO Lib.AB AB line' "$work/err"
reject 'INFO Apps.Main I line' "$work/err"

runCase VUNA_LOG=info VUNA_LOG_SCOPE='Lib.*'
expect 'INFO Lib.A A line' "$work/err"
expect 'INFO Lib.AB AB line' "$work/err"
reject 'INFO Apps.Main I line' "$work/err"

runCase VUNA_LOG=info VUNA_LOG_SCOPE='Lib.?B'
expect 'INFO Lib.AB AB line' "$work/err"
reject 'INFO Lib.A A line' "$work/err"

runCase VUNA_LOG=info VUNA_LOG_SCOPE='!Lib.A'
expect 'INFO Lib.AB AB line' "$work/err"
expect 'INFO Apps.Main I line' "$work/err"
reject 'INFO Lib.A A line' "$work/err"

runCase VUNA_LOG=info VUNA_LOG_SCOPE='Lib,!Lib.AB'
expect 'INFO Lib.A A line' "$work/err"
reject 'INFO Lib.AB AB line' "$work/err"
reject 'INFO Apps.Main I line' "$work/err"

runCase VUNA_LOG=info VUNA_LOG_SCOPE=' Lib.A , '
expect 'INFO Lib.A A line' "$work/err"
reject 'INFO Lib.AB AB line' "$work/err"

runCase VUNA_LOG=info VUNA_LOG_SCOPE=Nope
[ ! -s "$work/err" ]

# jsonl：键序固定，字符串按 JSON 转义。
runCase VUNA_LOG=info VUNA_LOG_FORMAT=JSONL
grep -qE '^\{"ts":[0-9]+,"pid":[0-9]+,"level":"info","scope":"Lib\.A","text":"A line"\}$' "$work/err" || {
  echo "jsonl key order mismatch" >&2
  cat "$work/err" >&2
  exit 1
}
expect '"level":"error","scope":"Apps.Main","text":"E line"}' "$work/err"
expect '"text":"q:\" b:\\ n:\n t:\t"}' "$work/err"

# 文件 sink：stderr 保持干净。
runCase VUNA_LOG=info VUNA_LOG_FILE="$work/log.txt"
[ -s "$work/log.txt" ]
[ ! -s "$work/err" ]
expect 'INFO Apps.Main I line' "$work/log.txt"

# 打不开的文件回退 stderr。
runCase VUNA_LOG=warn VUNA_LOG_FILE="$work/missing/dir/log.txt"
expect 'WARN Apps.Main W line' "$work/err"

# 超长路径直接回退 stderr（不触发 path-too-long trap）。
long="$work/$(i=0; while [ "$i" -lt 5000 ]; do printf a; i=$((i + 1)); done)"
runCase VUNA_LOG=warn VUNA_LOG_FILE="$long"
expect 'WARN Apps.Main W line' "$work/err"

echo ok
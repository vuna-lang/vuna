#!/bin/sh
# 侧车书写面守卫：`case.toml` 只声明输入、动作与断言。
#
#  * 夹具源码必须是 case 目录下的真实文件，不允许在 case.toml 里用
#    printf / heredoc / sed 现场生成；
#  * 一个 case 只回答一个问题：超过行数或 observe 数上限必须拆。
#
# 超过上限的存量 case 列在 `checks/data/case-hygiene.allowlist`（每行一个 case 目录）；
# 修好后删掉对应行；新 case 不进基线。
#
# 单趟统计：`wc -l` 一次给出全部行数（与逐文件 `wc -l` 同口径，只数换行符），
# awk 一次读完每个文件数 observe 与生成夹具的形态；不再逐文件起进程。
set -eu

OUT=${1:?usage: case-hygiene.sh OUT}

max_lines=60
max_observes=8
base="checks/data/case-hygiene.allowlist"

files=""
for f in packages/*/*/tests/cases/*/case.toml; do
  [ -e "$f" ] || continue
  files="$files $f"
done

if [ -z "$files" ]; then
  echo "case-hygiene: ok"
  exit 0
fi

tmp="${TMPDIR:-/tmp}/case-hygiene.$$"
trap 'rm -f "$tmp"' EXIT

wc -l --total=never $files >"$tmp"
skip="$base"
[ -f "$skip" ] || skip=/dev/null

bad=0
awk -v maxl="$max_lines" -v maxo="$max_observes" '
  FILENAME == ARGV[1] { skip[$0] = 1; next }
  { order[++n] = $2; lines[$2] = $1 + 0 }
  END {
    for (i = 1; i <= n; i++) {
      f = order[i]
      d = f
      sub(/\/[^\/]*$/, "", d)
      if (d in skip) continue
      obs = 0
      gen = 0
      while ((getline line < f) > 0) {
        if (line ~ /^\[\[observe\]\]$/) obs++
        if (line ~ /(printf|cat)[^|]*>[^|]*\.(vuna|toml)|<<|sed -i/) gen = 1
      }
      close(f)
      if (lines[f] > maxl) {
        printf "case-hygiene: %s: %d 行（上限 %d），拆成多个 case\n", f, lines[f], maxl > "/dev/stderr"
        bad = 1
      }
      if (obs > maxo) {
        printf "case-hygiene: %s: %d 条 observe（上限 %d），拆成多个 case\n", f, obs, maxo > "/dev/stderr"
        bad = 1
      }
      if (gen) {
        printf "case-hygiene: %s: 在 case.toml 里生成夹具；把源码放进 fixture/ 并用 [input].fixture\n", f > "/dev/stderr"
        bad = 1
      }
    }
    exit bad
  }
' "$skip" "$tmp"

echo "case-hygiene: ok"

#!/bin/sh
# 侧车书写面守卫：`case.toml` 只声明输入、动作与断言。
#
#  * 夹具源码必须是 case 目录下的真实文件，不允许在 case.toml 里用
#    printf / heredoc / sed 现场生成；
#  * 一个 case 只回答一个问题：超过行数或 observe 数上限必须拆。
#
# 迁移中的存量列在 `checks/data/case-hygiene.allowlist`（每行一个 case 目录），
# 每轮迁移删掉对应行；新 case 不进基线。
set -eu

OUT=${1:?usage: case-hygiene.sh OUT}

max_lines=60
max_observes=8
base="checks/data/case-hygiene.allowlist"
bad=0

in_baseline() {
  [ -f "$base" ] || return 1
  grep -qxF "$1" "$base"
}

for f in packages/*/test/cases/*/case.toml examples/*/test/cases/*/case.toml; do
  [ -e "$f" ] || continue
  dir=$(dirname "$f")
  in_baseline "$dir" && continue

  lines=$(wc -l <"$f" | tr -d ' ')
  observes=$(grep -c '^\[\[observe\]\]' "$f" || true)

  if [ "$lines" -gt "$max_lines" ]; then
    echo "case-hygiene: $f: $lines 行（上限 $max_lines），拆成多个 case" >&2
    bad=1
  fi
  if [ "$observes" -gt "$max_observes" ]; then
    echo "case-hygiene: $f: $observes 条 observe（上限 $max_observes），拆成多个 case" >&2
    bad=1
  fi
  if grep -qE '(printf|cat)[^|]*>[^|]*\.(vuna|toml)|<<|sed -i' "$f"; then
    echo "case-hygiene: $f: 在 case.toml 里生成夹具；把源码放进 fixture/ 并用 [input].fixture" >&2
    bad=1
  fi
done

[ "$bad" -eq 0 ] || exit 1
echo "case-hygiene: ok"
#!/bin/sh
# 编译器闭包黑名单断言：检查自举链产物里是否出现禁止进入编译器闭包的模块。
# 用法: sh scripts/release/closure-check.sh LIST DIR...
set -eu

if [ "$#" -lt 2 ]; then
  echo "usage: closure-check.sh LIST DIR..." >&2
  exit 2
fi

list=$1
shift

if [ ! -f "$list" ]; then
  echo "closure-check.sh: 找不到黑名单文件：$list" >&2
  exit 1
fi

fail=0
while IFS= read -r module || [ -n "$module" ]; do
  case $module in
    '' | '#'*) continue ;;
  esac
  for dir in "$@"; do
    tree_rel=$(printf '%s' "$module" | sed 's/_d/\//g')
    for f in "$dir/Vuna_d$module.s" "$dir"/Vuna_d"$module"_*.s "$dir/Vuna/$tree_rel.s" "$dir/Vuna/$tree_rel"; do
      if [ -e "$f" ]; then
        printf 'closure-check: %s 包含禁止进入编译器闭包的模块 Vuna.%s（%s）\n' "$dir" "$module" "$f" >&2
        fail=1
      fi
    done
  done
done <"$list"

if [ "$fail" -ne 0 ]; then
  echo "closure-check: 编译器闭包边界被破坏（见 $list）" >&2
  exit 1
fi

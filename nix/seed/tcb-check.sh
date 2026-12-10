#!/bin/sh
# TCB 黑名单断言：检查给定目录里是否出现禁止进入 seed 闭包的模块。
#
# 用法: sh nix/seed/tcb-check.sh LIST DIR...
#   LIST  黑名单文件（每行一个模块名，忽略空行与 # 注释）
#   DIR   要检查的目录（如 seed-native、s1、s2）
#
# `checks.seed-selfhost` / `checks.seed-native-selfhost` 与两个 rotation 脚本共用本脚本与同一份 LIST。
set -eu

if [ "$#" -lt 2 ]; then
  echo "usage: tcb-check.sh LIST DIR..." >&2
  exit 2
fi

list=$1
shift

if [ ! -f "$list" ]; then
  echo "tcb-check.sh: 找不到黑名单文件：$list" >&2
  exit 1
fi

fail=0
while IFS= read -r module || [ -n "$module" ]; do
  case $module in
    '' | '#'*) continue ;;
  esac
  for dir in "$@"; do
    # 扁平布局（旧产物 / 临时目录）与目录布局（当前 split 输出）都要覆盖：
    # 扁平名 `Vuna_dTarget_dNative` ↔ 目录 `Vuna/Target/Native`。
    tree_rel=$(printf '%s' "$module" | sed 's/_d/\//g')
    for f in "$dir/Vuna_d$module.ml" "$dir"/Vuna_d"$module"_*.ml "$dir/Vuna/$tree_rel.ml" "$dir/Vuna/$tree_rel" "$dir/Vuna_d$module.s" "$dir"/Vuna_d"$module"_*.s "$dir/Vuna/$tree_rel.s"; do
      if [ -e "$f" ]; then
        printf 'tcb-check: %s 包含禁止进入 seed 闭包的模块 Vuna.%s（%s）\n' "$dir" "$module" "$f" >&2
        fail=1
      fi
    done
  done
done <"$list"

if [ "$fail" -ne 0 ]; then
  echo "tcb-check: TCB 边界被破坏（见 $list）" >&2
  exit 1
fi
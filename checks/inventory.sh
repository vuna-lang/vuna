#!/bin/sh
# checks.vuna-checks-inventory：registry 与 case 声明的脚本必须覆盖 checks/*.sh。
# 共享实现放在 checks/lib/，不入登记面；顶层脚本漏登记或引用不存在都失败。
set -eu

registered=$(
  {
    grep -oE '^script = "[^"]+"' checks/registry.toml | sed 's/^script = "//; s/"$//'
    grep -rhoE 'checks/[A-Za-z0-9_.-]+\.sh' checks/cases 2>/dev/null | sed 's#^checks/##'
  } | sort -u
)

fail=0
for f in checks/*.sh; do
  name=$(basename "$f")
  if ! printf '%s\n' "$registered" | grep -qx "$name"; then
    echo "inventory: $name 未在 checks/registry.toml 登记" >&2
    fail=1
  fi
done

for name in $registered; do
  if [ ! -f "checks/$name" ]; then
    echo "inventory: registry.toml 引用了不存在的 checks/$name" >&2
    fail=1
  fi
done

if [ "$fail" -ne 0 ]; then
  exit 1
fi
echo "inventory: ok ($(printf '%s\n' "$registered" | wc -l | tr -d ' ') 个登记脚本)"
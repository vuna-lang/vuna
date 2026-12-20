#!/bin/sh
# 极少量运行时 / 代码生成冒烟；不是门禁，按需运行：
#   nix develop -c sh scripts/smoke.sh
set -eu

root=$(CDPATH='' cd -- "$(dirname "$0")/.." && pwd)
cd "$root"
vuna=${VUNA:-${VUNA_STAGE0:-}}
if [ -z "$vuna" ]; then
  echo "smoke: 请在 nix develop 里运行或设置 VUNA" >&2
  exit 2
fi
PATH="$(dirname "$vuna"):$PATH"
export PATH
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

check() {
  file=$1
  want=$2
  out="$tmp/out-$(basename "$file" .vuna)"
  mkdir -p "$out"
  if ! "$vuna" build --target native --out "$out" "$file" >/dev/null 2>&1; then
    echo "smoke: $file 构建失败" >&2
    exit 1
  fi
  bin=$(find "$out" -type f -path '*/bin/*' | head -n 1)
  if [ -z "$bin" ]; then
    echo "smoke: $file 没有产物" >&2
    exit 1
  fi
  got=$("$bin" 2>/dev/null | tr -d '\r' || true)
  case "$got" in
    *"$want"*) ;;
    *)
      echo "smoke: $file 输出不符合预期：want=$want got=$got" >&2
      exit 1
      ;;
  esac
}

check smoke/pure "7"
check smoke/pattern "6 2 6 2"
check smoke/console "hello"
check smoke/effect "mock out:hello;value 7"
check smoke/struct "7 10 10"
check smoke/record "1 20 3 312"
echo "smoke: ok"

#!/bin/sh
# 极少量运行时 / 代码生成冒烟；不是门禁，按需运行：
#   nix develop .#check -c sh scripts/smoke.sh
set -eu

root=$(CDPATH='' cd -- "$(dirname "$0")/.." && pwd)
cd "$root"
vuna=${VUNA:-}
if [ -z "$vuna" ]; then
  echo "smoke: 请在 nix develop .#check 里运行（VUNA 未设置）" >&2
  exit 2
fi
PATH="$(dirname "$vuna"):$PATH"
export PATH

check() {
  file=$1
  want=$2
  got=$("$vuna" run "$file" 2>/dev/null | tr -d '\r' || true)
  # vuna run 会把程序 stdout 与退出码拼接成单行文本；这里只断言输出片段。
  case "$got" in
    *"$want"*) ;;
    *)
      echo "smoke: $file 输出不符合预期：want=$want got=$got" >&2
      exit 1
      ;;
  esac
}

check smoke/pure "7"
check smoke/console "hello"
check smoke/effect "mock out:hello;value 7"
echo "smoke: ok"

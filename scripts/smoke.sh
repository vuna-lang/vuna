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
  if ! "$vuna" build --out "$out" "$file" >/dev/null 2>&1; then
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
check smoke/console "$(printf 'hello\n6')"
check smoke/effect "mock out:hello;value 14"
check smoke/struct "7 10 10"
check smoke/record "1 20 3 312"

# 高阶递归（闭包参数调用）在 `--opt 0` 下保持间接调用，用 1 MiB 初始栈跑 100000 层，
# 覆盖低水位检查 + 栈搬迁增长路径。
stack_out="$tmp/out-stack"
mkdir -p "$stack_out"
if ! "$vuna" build --opt 0 --out "$stack_out" smoke/stack >/dev/null 2>&1; then
  echo "smoke: smoke/stack 构建失败" >&2
  exit 1
fi
stack_bin=$(find "$stack_out" -type f -path '*/bin/*' | head -n 1)
if [ -z "$stack_bin" ] || ! stack_got=$(VUNA_NATIVE_STACK_MIB=1 "$stack_bin" 2>/dev/null | tr -d '\r' | head -n 1) || [ "$stack_got" != "100000" ]; then
  echo "smoke: smoke/stack 输出不符合预期：want=100000 got=${stack_got:-}" >&2
  exit 1
fi
echo "smoke: ok"

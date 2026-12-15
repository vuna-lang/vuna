#!/bin/sh
# 门禁的对象装配：把「被测编译器」从 devShell 的自举锚点换成发布流水线自己的编译器。
#
# 用法（必须在 `nix develop .#check-*` 之后调用）：
#   verify-object.sh <compiler-dir> CMD...
#   verify-object.sh "" CMD...            # 空串 = 沿用 devShell 的自举锚点（PR / main / nightly）
#
# `compiler-dir` 里要有 `bin/vunac`（发布流水线传的是这一版的 stage2，它与 stage3 逐字节
# 相同）。装配三处：
#   * `VUNA_BOOTSTRAP`：`vuna-dev verify` 用它覆盖所有 `subject = anchor` 项的 `VUNAC`；
#   * `VUNA_ALT_NATIVE`：`subject = stage1` 项通过 `VUNAC = $VUNA_ALT_NATIVE` 取编译器；
#   * `VUNA_EXEC_PATH` 前置：产品面 `compile` 走 CLI 的插件发现，不读 `VUNAC`
#     （`Vuna.Cli.Discover` 按 exeDir → `VUNA_EXEC_PATH` 的顺序找 `vunac`）。
set -eu

compiler_dir=${1:-}
if [ $# -gt 0 ]; then shift; fi
[ $# -gt 0 ] || {
  echo "usage: verify-object.sh <compiler-dir> CMD..." >&2
  exit 2
}

if [ -n "$compiler_dir" ]; then
  compiler=$compiler_dir/bin/vunac
  [ -x "$compiler" ] || {
    echo "verify-object: 找不到可执行的被测编译器 $compiler" >&2
    exit 1
  }
  printf 'verify-object: compiler=%s sha256=%s\n' "$compiler" "$(sha256sum "$compiler" | cut -d' ' -f1)" >&2
  export VUNA_BOOTSTRAP="$compiler"
  export VUNA_ALT_NATIVE="$compiler"
  VUNA_EXEC_PATH="$compiler_dir/bin${VUNA_EXEC_PATH:+:$VUNA_EXEC_PATH}"
  export VUNA_EXEC_PATH
fi

exec "$@"

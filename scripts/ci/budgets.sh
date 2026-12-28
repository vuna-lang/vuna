# shellcheck shell=sh
# 读取仓库根 `budgets.toml` 的项目资源预算，导出成编译器的运行时限制。
#
# 由 devShell（`nix/build/devshells.nix`）、`scripts/gate.sh` 与
# `scripts/dev/dev-loop.sh` source。显式已设置的 `VUNA_NATIVE_MEM_LIMIT_BYTES` /
# `VUNA_NATIVE_INHERIT` 优先，便于单次本地实验临时放宽。
#
# 口径：`VUNA_NATIVE_MEM_LIMIT_BYTES` 是**每进程 GC 堆**的硬上限（live set + 单次分配），
# 超过时运行时原地报 `vuna: runtime error: memory limit exceeded`（exit 2）。
# `VUNA_NATIVE_INHERIT=1` 让并行成员 / 测试 worker 子进程继承同一预算。

_vuna_budgets_root=${VUNA_REPO_ROOT:-}
if [ -z "$_vuna_budgets_root" ]; then
  _vuna_budgets_root=$(git rev-parse --show-toplevel 2>/dev/null || pwd -P)
fi
_vuna_budgets_file="$_vuna_budgets_root/budgets.toml"

_vuna_mem_mib=""
if [ -f "$_vuna_budgets_file" ]; then
  _vuna_mem_mib=$(awk '
    /^[[:space:]]*\[/ {
      section = $0
      gsub(/[[:space:]]/, "", section)
      next
    }
    section == "[memory]" {
      line = $0
      sub(/#.*/, "", line)
      if (line ~ /^[[:space:]]*limit-mib[[:space:]]*=/) {
        sub(/^[^=]*=[[:space:]]*/, "", line)
        sub(/[[:space:]].*/, "", line)
        print line
        exit
      }
    }
  ' "$_vuna_budgets_file")
fi

case "${_vuna_mem_mib:-}" in
  '' | *[!0-9]*)
    # 缺文件或值不合法时不阻断：限制器不能把工具链本身跑不起来。
    if [ "${VUNA_BUDGETS_VERBOSE:-0}" = 1 ]; then
      printf 'budgets: 未读到 %s 的 [memory] limit-mib；不设置内存预算\n' \
        "$_vuna_budgets_file" >&2
    fi
    ;;
  *)
    if [ -z "${VUNA_NATIVE_MEM_LIMIT_BYTES:-}" ]; then
      VUNA_NATIVE_MEM_LIMIT_BYTES=$((_vuna_mem_mib * 1024 * 1024))
      export VUNA_NATIVE_MEM_LIMIT_BYTES
    fi
    if [ -z "${VUNA_NATIVE_INHERIT:-}" ]; then
      VUNA_NATIVE_INHERIT=1
      export VUNA_NATIVE_INHERIT
    fi
    if [ "${VUNA_BUDGETS_VERBOSE:-0}" = 1 ]; then
      printf 'budgets: 内存预算 %s MiB（%s），子进程继承=%s\n' \
        "$_vuna_mem_mib" "$VUNA_NATIVE_MEM_LIMIT_BYTES" "$VUNA_NATIVE_INHERIT" >&2
    fi
    ;;
esac

unset _vuna_budgets_root _vuna_budgets_file _vuna_mem_mib

#!/bin/sh
# checks.vuna-toolchain-smoke：工具链 native 产物的组装冒烟。
#
# 各包的 native 构建由 Nix 派生（`mkPlugin` / `vuna` 捆绑包）负责，这里不再重复
# `vunac pack`；本检查只验证装到一起后命令真的能用（不只是 `--help` 不崩）。
# 覆盖：产品 CLI 的 check / fmt / lint / dev verify / test / repl 路由与插件发现。
#
# 由 vuna-dev checks 调用：cwd 是已暂存的工作树，$1 是输出目录，`VUNA_*` 由 devShell
# 注入；每个命令用独立的空对象库，不污染开发缓存。
set -eu

OUT=${1:?usage: vuna-toolchain-smoke.sh OUT}
: "${VUNA:?VUNA 未设置}"
: "${VUNA_FMT:?VUNA_FMT 未设置}"
: "${VUNA_LINT:?VUNA_LINT 未设置}"
: "${VUNA_TEST:?VUNA_TEST 未设置}"
: "${VUNA_DEV:?VUNA_DEV 未设置}"
: "${VUNA_REPL:?VUNA_REPL 未设置}"

work=$(mktemp -d "${TMPDIR:-/tmp}/vuna-toolchain-smoke.XXXXXX")
trap 'rm -rf "$work"' EXIT
export VUNA_PKG_STATE="$work/state"
mkdir -p "$VUNA_PKG_STATE"

rows="$work/rows.tsv"
: >"$rows"

fixture="$work/fixture.vuna"
printf 'main : Int\nmain = 1 + 2\n' >"$fixture"

smoke() {
  name=$1
  shift
  log="$work/smoke-$name.log"
  if ! "$@" >"$log" 2>&1; then
    echo "toolchain-smoke: functional smoke '$name' failed" >&2
    cat "$log" >&2
    exit 1
  fi
  printf 'functional\t%s\tok\n' "$name" >>"$rows"
}

smoke version "$VUNA" --version
smoke check "$VUNA" check "$fixture"
smoke fmt-check "$VUNA_FMT" --check packages/shared/base/lib/Base/Data/Bool.vuna
smoke lint "$VUNA_LINT" lint --max-warnings 0 packages/shared/base/lib/Base/Data/Bool.vuna
smoke dev-verify "$VUNA_DEV" verify list
smoke test-list "$VUNA_TEST" --list
smoke repl sh -c 'printf "1 + 2\n" | "$1" repl | grep -q "vuna> 3"' _ "$VUNA"

{
  echo "# phase\tresult\tdetail"
  cat "$rows"
} >"$OUT/toolchain-smoke.tsv"
echo "toolchain-smoke: 7 functional smokes passed"

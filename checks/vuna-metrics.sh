#!/bin/sh
# checks.vuna-metrics：metric 声明不得改变编译产物。
#
# 固定输入是 `packages/vunac/tests/cases/codegen`（覆盖 data/record/class/instance/
# deriving/动作），比较 native 的 `.s` 文件集与 wasm 的 `main.wat` 的「相对路径 + 内容
# 摘要」。不直接比链接后的 ELF / wasm 二进制：那会带上宿主 `cc` / `wasm-tools` 版本。
# `runtime.s` 不属于观测面：它由后端按运行时契约生成，随编译器 / 运行时实现变化，是所有
# 产物共享的移动靶；把它计入基线只会让每次 seed 轮换都要重签。
#
# 基线更新必须与改动同提交（只比较文本，`--no-compile` 不跑链接）。
set -eu

export LC_ALL=C

OUT=${1:?usage: vuna-metrics.sh OUT}
: "${VUNA:?VUNA 未设置}"
BASE=checks/data/vuna-metrics.sha
fixture=packages/vunac/tests/cases/codegen

export VUNA_BASE="$PWD/packages/base"
if [ -z "${VUNA_EXEC_PATH:-}" ]; then
  VUNA_EXEC_PATH=$(CDPATH= cd -- "$(dirname "$VUNA")" && pwd)
  export VUNA_EXEC_PATH
fi
mkdir -p "$OUT/state"
export VUNA_PKG_STATE="$OUT/state"
export VUNA_IFACE_WRITE=1

fail() {
  echo "vuna-metrics: $*" >&2
  exit 1
}

build() {
  target=$1
  out=$2
  log=$3
  "$VUNA" pack --no-compile --target "$target" --out "$out" "$fixture" >"$log" 2>&1 || {
    cat "$log" >&2
    fail "$target build failed"
  }
}

hash_tree() {
  prefix=$1
  dir=$2
  find "$dir" -type f \( -name '*.s' -o -name 'main.wat' \) | LC_ALL=C sort |
    while IFS= read -r f; do
      rel=${f#"$dir/"}
      if [ "$rel" = "runtime.s" ]; then continue; fi
      printf '%s/%s %s\n' "$prefix" "$rel" "$(sha256sum "$f" | cut -d' ' -f1)"
    done
}

build native "$OUT/native" "$OUT/build-native.log"
build wasm "$OUT/wasm" "$OUT/build-wasm.log"

{
  hash_tree native "$OUT/native"
  hash_tree wasm "$OUT/wasm"
} > "$OUT/actual"

if [ "${VUNA_METRICS_BLESS:-}" = "1" ]; then
  cp "$OUT/actual" "$BASE"
  echo "vuna-metrics: baseline updated"
  exit 0
fi

if diff -u "$BASE" "$OUT/actual" > "$OUT/diff"; then
  echo "vuna-metrics: ok"
else
  cat "$OUT/diff" >&2
  echo "vuna-metrics: 编译产物漂移（行为变更需与基线同提交）" >&2
  exit 1
fi
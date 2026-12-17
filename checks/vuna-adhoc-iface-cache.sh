#!/bin/sh
# checks.vuna-adhoc-iface-cache：无 manifest 的单文件读写依赖包（base）的精化接口。
#
# 判据：
#   * 第一次 `check` 只写入口 import 闭包用到的 base 模块（不是整包），写出的 `.elab` > 0；
#   * 第二次同状态 `check` 命中接口（观测里有 `vuna.counter.cache.hit`），且不再多写；
#   * 不 import `Base` 的单文件不碰 base 状态（不产生 `.elab`）。
set -eu

OUT=${1:?usage: vuna-adhoc-iface-cache.sh OUT}
: "${VUNAC:?VUNAC 未设置}"
: "${VUNA_BASE:?VUNA_BASE 未设置}"

work=$(mktemp -d "$OUT/adhoc-iface.XXXXXX")
mkdir -p "$work/tmp"
trap 'rm -rf "$work"' EXIT

elab_count() { find "$1" -name '*.elab' 2>/dev/null | wc -l | tr -d '[:space:]'; }

base_file=$work/base_user.vuna
cat >"$base_file" <<'EOF'
import Base
import Base.Container.Queue as Queue

main : Int
main = Queue.size (Queue.push 1 Queue.empty)
EOF

state=$work/state
mkdir -p "$state"
if ! VUNA_PKG_STATE="$state" VUNA_BASE="$VUNA_BASE" TMPDIR="$work/tmp" "$VUNAC" check "$base_file" >"$work/cold.out" 2>"$work/cold.err"; then
  echo "adhoc-iface-cache: 第一次 check 失败" >&2
  tail -n 30 "$work/cold.out" "$work/cold.err" >&2
  exit 1
fi

cold=$(elab_count "$state")
[ "$cold" -gt 0 ] || {
  echo "adhoc-iface-cache: 第一次 check 没有写依赖接口" >&2
  exit 1
}

total=$(find "$VUNA_BASE/lib" -name '*.vuna' | wc -l | tr -d '[:space:]')
[ "$cold" -lt "$total" ] || {
  echo "adhoc-iface-cache: 单文件写了整包接口（$cold/$total），应只写入口闭包" >&2
  exit 1
}

trace=$work/warm.trace
if ! VUNA_OBS=1 VUNA_OBS_FILE="$trace" VUNA_PKG_STATE="$state" VUNA_BASE="$VUNA_BASE" TMPDIR="$work/tmp" \
  "$VUNAC" check "$base_file" >"$work/warm.out" 2>"$work/warm.err"; then
  echo "adhoc-iface-cache: 第二次 check 失败" >&2
  tail -n 30 "$work/warm.out" "$work/warm.err" >&2
  exit 1
fi

grep -q '"name":"vuna.counter.cache.hit"' "$trace" || {
  echo "adhoc-iface-cache: 第二次 check 没有命中依赖接口" >&2
  exit 1
}

warm=$(elab_count "$state")
[ "$warm" = "$cold" ] || {
  echo "adhoc-iface-cache: 热路径改写了接口数（$cold → $warm）" >&2
  exit 1
}

plain=$work/plain.vuna
printf 'main : Int\nmain = 1 + 2\n' >"$plain"
plain_state=$work/plain-state
mkdir -p "$plain_state"
if ! VUNA_PKG_STATE="$plain_state" VUNA_BASE="$VUNA_BASE" TMPDIR="$work/tmp" "$VUNAC" check "$plain" >/dev/null 2>"$work/plain.err"; then
  echo "adhoc-iface-cache: 不 import Base 的单文件 check 失败" >&2
  tail -n 30 "$work/plain.err" >&2
  exit 1
fi
plain_n=$(elab_count "$plain_state")
[ "$plain_n" -eq 0 ] || {
  echo "adhoc-iface-cache: 不 import Base 的单文件写了 $plain_n 个接口" >&2
  exit 1
}

echo "adhoc-iface-cache: ok（cold=$cold / $total，warm=$warm）"

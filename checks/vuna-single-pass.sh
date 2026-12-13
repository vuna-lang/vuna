#!/bin/sh
# checks.vuna-single-pass：带导出面的包必须**一遍**精化就写全包接口。
#
# 背景：`checkPackage` 在入口闭包覆盖导出面时跳过补做的 lib check；
# 覆盖不全时 `writeIfaceShadow` 判 `iface-skip partial`（不写包接口），于是同一份源码
# 再精化一遍，并且依赖方读不到导出面、只能整体回退全量。两者都**不报错**，只留下
# 结构化观测事件；这条门禁读 `VUNA_OBS=2` 的 trace（不依赖文本日志格式）。
# 包级入口加载会把本包 `[export].modules` 当额外根并入入口闭包（`Loader.Flatten`），
# 所以正常情况不会出现 `iface-skip`；这条门禁守的是「额外根失效」这类回归。
#
# 判据（每个包用独立空对象库，避免热 store 把读数与路径都磨平）：
#   * `vuna.elab.collectsigs` 恰好 1 个 span（2 个 = 补了一遍 lib check）；
#   * 写接口时出现 `vuna.iface.write` 标记（没写接口 = 不满足）。
set -eu

OUT=${1:?usage: vuna-single-pass.sh OUT [PACKAGES...]}
: "${VUNAC:?VUNAC 未设置}"

# 默认两侧都查；分区门禁按 side 传入自己的包。
PACKAGES=${2:-"packages/compiler/vunac-driver packages/tools/toolchain"}

mkdir -p "$OUT"
fail=0
report() {
  echo "single-pass: $1" >&2
  fail=1
}

# 只取 `[dependencies]` 里的相对路径；`[test-dependencies]` 不参与入口闭包。
toml_deps() {
  sed -n '/^\[dependencies\]/,/^\[/p' "$1/vuna.toml" |
    sed -n 's/^[A-Za-z0-9_-][A-Za-z0-9_-]*[[:space:]]*=[[:space:]]*"\([^"]*\)".*/\1/p'
}

# 递归收集依赖闭包。用单调的 seen 文件去重；每次调用在子 shell 里跑，避免
# POSIX sh 没有 local 时递归覆盖 cur。
collect_deps() (
  cur=$1
  seen=$2
  order=$3
  [ -f "$cur/vuna.toml" ] || {
    echo "single-pass: 缺少 $cur/vuna.toml" >&2
    return 1
  }
  for rel in $(toml_deps "$cur"); do
    dep=$(cd "$cur" && cd "$rel" 2>/dev/null && pwd -P) || {
      echo "single-pass: 无法解析 $cur 的依赖 $rel" >&2
      return 1
    }
    if ! grep -Fqx "$dep" "$seen"; then
      printf '%s\n' "$dep" >>"$seen"
      collect_deps "$dep" "$seen" "$order"
    fi
  done
  # 后序：依赖先于依赖者，预热时依赖包先以自己的源码身份落接口。
  printf '%s\n' "$cur" >>"$order"
)

# 被测包自己的依赖闭包（不含自身）。包拆分后新增依赖会自动进入预热列表，
# 不会再出现 collectSigs-done=4 这种与 PR 无关的假红。
package_deps() (
  pkg=$1
  seen=$2
  order=$3
  target=$(cd "$pkg" && pwd -P)
  : >"$seen"
  : >"$order"
  collect_deps "$target" "$seen" "$order"
  while IFS= read -r dep; do
    [ "$dep" = "$target" ] || printf '%s\n' "$dep"
  done <"$order"
)

for pkg in $PACKAGES; do
  work=$(mktemp -d "$OUT/single-pass.XXXXXX")
  export VUNA_PKG_STATE="$work/state"
  export TMPDIR="$work/tmp"
  mkdir -p "$TMPDIR"

  # 依赖先预热：递归构建会自己 check 依赖，collectSigs 行不能算到被测包头上。
  deps=$(package_deps "$pkg" "$work/deps.seen" "$work/deps.order") || {
    echo "single-pass: 计算 $pkg 的依赖闭包失败" >&2
    exit 1
  }
  for d in $deps; do
    # 状态已由 VUNA_PKG_STATE 重定向到本次 work（空目录），不再删除源码树里的
    # `<pkg>/.vuna`：verify 会并行跑其它写对象库的检查，删除共享状态会让它们
    # 在 writeFileAtomic 时撞上「父目录不存在」。
    if ! VUNA_OBS=0 VUNA_LOG=off "$VUNAC" check "$d" >"$work/prewarm.out" 2>"$work/prewarm.err"; then
      echo "single-pass: prewarm $d 失败" >&2
      tail -n 40 "$work/prewarm.out" "$work/prewarm.err" >&2
      exit 1
    fi
  done

  mkdir -p "$work/traces"
  if ! VUNA_OBS=2 VUNA_OBS_DIR="$work/traces" "$VUNAC" check --lib --app "$pkg" >"$work/stdout" 2>"$work/stderr"; then
    echo "single-pass: check $pkg 失败" >&2
    tail -40 "$work/stdout" "$work/stderr" >&2
    exit 1
  fi

  trace=$(find "$work/traces" -name '*.jsonl' -type f | head -1)
  if [ -z "$trace" ]; then
    report "$pkg：没有产生观测 trace（VUNA_OBS=2）"
  else
    passes=$(grep -c '"name":"vuna.elab.collectsigs"' "$trace" || true)
    [ "$passes" = "1" ] || report "$pkg：vuna.elab.collectsigs span=$passes（应为 1）"
    grep -q '"name":"vuna.iface.write"' "$trace" \
      || report "$pkg：没有 vuna.iface.write 标记（包接口没有被写出）"
  fi
done

[ "$fail" -eq 0 ] || exit 1
echo "single-pass: ok（compiler + toolchain，各 collectSigs span=1 且写出接口）"

#!/bin/sh
# 隐藏效果守卫：编译器 / IR / 工具链 / 入口的 lib 不得用 `runPure` 在纯签名里隐藏 Eff 执行。
#
# 用户面已统一到 Eff（main : Eff [] a，由运行时执行）。本脚本统计两个目录下每个 .vuna
# 文件中 `runPure` 后接 `(` 的调用点数，与基线 checks/data/eff-boundary.allowlist 比较：
#   - allowlist 里没有的文件出现调用点 → 失败（基线当前为空，即零容忍）；
#   - 某文件调用点数超过基线 → 失败；
#   - 基线里的文件调用点变少 → 提示更新基线（不失败）；
#   - 跨行调用也计数（fmt 可能把 `runPure` 与 `(` 拆成两行）；
#   - nix/eff-boundary.exceptions（若存在）里的文件是显式 sanctioned 例外；当前为零例外。
#
# 另外检查 base 之外的宿主关闭入口（`runEff` / `runHost` / `hostSync` / `dropEffHead`）与
# 隐藏宿主原语：它们只允许出现在 base 内部，见下方 hostClosers 段。`dropEffHead` 对任意
# 行首条目做结构性删除（含 `HostOp` / `MutOp`），与 `hostSync` 同属「就地把行关掉」的关闭点。
#
# 扫描方式：每个检查一条流（awk 加 `@FILE@` 哨兵行保留文件归属，sed 剥字符串/注释，
# grep 选行），不再逐文件起进程。
#
# 用法：sh checks/lib/eff-boundary.sh [--update]
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/../.." && pwd)
if [ ! -d "$root/packages/compiler/vunac-driver/lib" ]; then root=$(pwd); fi
allow="$root/checks/data/eff-boundary.allowlist"
exc="$root/nix/eff-boundary.exceptions"
tmp="${TMPDIR:-/tmp}/eff-boundary.$$"
excTmp="${tmp}.exc"
trap 'rm -f "$tmp" "$excTmp" "$tmp.old" "$tmp.host"' EXIT
: >"$tmp"
: >"$excTmp"

scan_dirs="packages/compiler/vunac/lib packages/compiler/vunac-driver/lib packages/shared/vunac-frontend/lib packages/compiler/vunac-core/lib packages/shared/vunac-loader/lib packages/compiler/vunac-elab/lib packages/compiler/vunac-lowering/lib packages/compiler/vunac-native/lib packages/shared/compiler-base/lib packages/shared/ir/lib packages/compiler/vunac/app packages/tools/target-wasm/lib packages/tools/dev/lib packages/tools/cli/lib packages/tools/toolchain/lib packages/tools/toolkit-core/lib packages/tools/toolkit-semantic/lib packages/tools/json/lib packages/tools/fmt/lib packages/tools/lint/lib packages/tools/lsp/lib packages/tools/repl/lib packages/shared/plugin-kit/lib"

# 逐文件统计 `runPure` 后接 `(` 的调用点数；跨行（`runPure` 在行尾、`(` 在后续非空行）
# 也算。前导字符不是 [A-Za-z0-9_] 才算独立调用（等价于 grep 的 `\b`）。
excArg="$exc"
[ -f "$excArg" ] || excArg=/dev/null
(
  cd "$root" || exit 1
  find $scan_dirs -name '*.vuna' 2>/dev/null | sort |
    xargs -s 1048576 awk -v excFile="$excArg" -v excOut="$excTmp" -v countsOut="$tmp" '
      BEGIN {
        while ((getline line < excFile) > 0) exempt[line] = 1
        close(excFile)
      }
      function countLine(line,   n, p, m, at, prevc) {
        n = 0
        p = 1
        while ((m = match(substr(line, p), /runPure[[:space:]]*\(/)) > 0) {
          at = p + m - 1
          prevc = (at == 1) ? "" : substr(line, at - 1, 1)
          if (prevc == "" || prevc !~ /[A-Za-z0-9_]/) n++
          p = at + RLENGTH
        }
        return n
      }
      function emit(f, n) {
        if (n == 0) return
        if (f in exempt) print f, n >> excOut
        else print f, n >> countsOut
      }
      FNR == 1 {
        if (prev != "") emit(prev, n)
        prev = FILENAME
        n = 0
        pending = 0
      }
      {
        if (pending) {
          if ($0 ~ /^[[:space:]]*\(/) {
            n++
            pending = 0
          } else if ($0 !~ /^[[:space:]]*$/) {
            pending = 0
          }
        }
        if (index($0, "runPure") == 0) next
        n += countLine($0)
        if ($0 ~ /(^|[^A-Za-z0-9_])runPure[[:space:]]*$/) pending = 1
      }
      END { if (prev != "") emit(prev, n) }
    '
)
if [ "${1:-}" = "--update" ]; then
  cp "$tmp" "$allow"
  echo "eff-boundary: 已更新基线（$(wc -l <"$allow") 个文件）"
  exit 0
fi
fail=0
allowArg="$allow"
[ -f "$allowArg" ] || allowArg=/dev/null
if ! BASE="$allowArg" awk '
  FILENAME == ENVIRON["BASE"] { base[$1] = $2; border[++bn] = $1; next }
  { act[$1] = $2; aorder[++an] = $1 }
  END {
    for (i = 1; i <= an; i++) {
      f = aorder[i]
      n = act[f]
      if (!(f in base)) {
        printf "eff-boundary: 新增隐藏效果调用点：%s（%d 处）——请改成显式 Eff/EffCheck\n", f, n > "/dev/stderr"
        fail = 1
      } else if (n > base[f]) {
        printf "eff-boundary: %s 基线 %d 处，实际 %d 处：不允许新增隐藏效果\n", f, base[f], n > "/dev/stderr"
        fail = 1
      } else if (n < base[f]) {
        printf "eff-boundary: %s 已减少到 %d 处（基线 %d）：请运行 sh checks/lib/eff-boundary.sh --update\n", f, n, base[f] > "/dev/stderr"
      }
    }
    for (i = 1; i <= bn; i++) {
      f = border[i]
      if (!(f in act)) {
        printf "eff-boundary: %s 已无隐藏效果调用点：请运行 sh checks/lib/eff-boundary.sh --update\n", f > "/dev/stderr"
      }
    }
    exit fail
  }
' "$allowArg" "$tmp"; then
  fail=1
fi

# 宿主原语的**可见名**不得出现在**代码位置**——编译器 / IR / 工具链一律用
# `@vuna@prim_eff_*` 内部名（`Intrinsics.vuna` 是定义真源）。
# 内建表、运行时契约（`Ir/RuntimeContract.vuna` 与各后端的 `Runtime.vuna`）和 kind 判据表
# （`Ir/Kinds.vuna`）里的 `prim_eff_*` 是字符串里的契约数据 / 目标符号，不是源码调用。
# 判定口径：逐文件剥掉双引号字符串字面量与 `--` 行注释，剩下的代码位置出现裸名即违规；
# `@vuna@` 内部名不算（源码写不出，见 `Frontend/Lexer.vuna` 的 `@vuna@` 规则）。
# 近似：不解析模板字面量里的插值，也不跨行跟踪字符串/注释；出现这类形态时再收紧。
#
# 两段（可见名 / 信任入口）共用一次扫描：`@FILE@` 哨兵行跟着内容一起过 sed 与 grep，
# 最后按哨兵归属文件。
p_old='(^|[^@[:alnum:]_])prim_eff_'
p_host='(^|[^@[:alnum:]_])(runEff|runHost|hostSync|dropEffHead)([^[:alnum:]_]|$)|@vuna@(host|prim_eff)[@_]'
(
  cd "$root" || exit 1
  find $scan_dirs -name '*.vuna' ! -path '*/Vunac/Builtin/CoreState.vuna' 2>/dev/null |
    sort |
    xargs -s 1048576 awk 'FNR == 1 { print "@FILE@" FILENAME } { print FNR ":" $0 }' |
    sed -E '/^@FILE@/!s/"([^"\\]|\\.)*"//g; /^@FILE@/!s/--.*$//' |
    grep -E "^@FILE@|$p_old|$p_host" |
    P1="$p_old" P2="$p_host" oldOut="$tmp.old" hostOut="$tmp.host" awk '
      BEGIN {}
      /^@FILE@/ { file = substr($0, 7); next }
      {
        if ($0 ~ ENVIRON["P1"]) print file ":" $0 >> ENVIRON["oldOut"]
        if ($0 ~ ENVIRON["P2"]) print file ":" $0 >> ENVIRON["hostOut"]
      }
    '
) || true
oldNames=""
[ -s "$tmp.old" ] && oldNames=$(cat "$tmp.old")
if [ -n "$oldNames" ]; then
  echo "eff-boundary: 发现可见宿主原语名（应改成 @vuna@ 内部名）：" >&2
  printf '%s\n' "$oldNames" | head -10 | sed 's/^/  /' >&2
  fail=1
fi

# 信任入口只能在 base 里使用：`runEff` / `runHost` / `hostSync` / `dropEffHead` /
# `@vuna@host@_*` / `@vuna@prim_eff_*` 出现在 base 之外的 lib 代码位置即违规。`runEff`
# （任意行）与 `runHost`（`Eff [HostOp]`，实现就是 `runEff`）是仅有的两个执行入口；
# `hostSync` 是宿主行关闭器，`dropEffHead` 是标记 / 行首的通用关闭器。允许的口子是正常效应
# （`Base.Effect.*` 标签 + handler），不是就地执行 / 关闭效应行——否则 `Eff []` 会重新出现
# “类型说纯、实际摸宿主”。
# 判定口径同上（剥字符串与行注释）；诊断旁路 `@vuna@obs@*` 不在其中。
hostClosers=""
[ -s "$tmp.host" ] && hostClosers=$(cat "$tmp.host")
if [ -n "$hostClosers" ]; then
  echo "eff-boundary: base 之外出现信任入口（runEff / runHost / hostSync / dropEffHead / 宿主原语；应改成 Base.Effect.* 标签 + handler）：" >&2
  printf '%s\n' "$hostClosers" | head -10 | sed 's/^/  /' >&2
  fail=1
fi
if [ -s "$excTmp" ]; then
  echo "eff-boundary: sanctioned exceptions（不计入基线）："
  sed 's/^/  /' "$excTmp"
fi
if [ "$fail" -ne 0 ]; then
  echo "eff-boundary: 失败（基线见 checks/data/eff-boundary.allowlist）" >&2
  exit 1
fi
echo "eff-boundary: ok（基线 $(wc -l <"$allow") 个文件，例外 $(wc -l <"$excTmp") 个文件）"
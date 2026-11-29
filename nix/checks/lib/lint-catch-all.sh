#!/bin/sh
# closed-adt-catch-all 基线门禁（gh#305）：规则只认「显式分支 ≥2」的遍历形态，
# 本脚本把这条规则当前的命中锁进 `nix/checks/data/closed-adt-catch-all.allowlist`。
#
# 基线每行三列（TAB 分隔）：
#   path:line<TAB>`族`: 缺失构造子列表<TAB>理由
#
# 判据（ratchet）：
#   - 出现基线外的命中 → 失败（新增遍历形态，或族新增构造子后某个 case 漏写）；
#   - 基线条目在源码里已不存在、或缺失集合变了 → 失败，需 `--update` 重新生成；
#     因此基线不是永久沉默：同一 case 多漏一个构造子就会失配；
#   - 每条基线必须带非空理由（第 3 列），空理由视为配置错误。
#
# 用法：sh nix/checks/lib/lint-catch-all.sh [--update]
set -eu

root=$(CDPATH= cd -- "$(dirname -- "$0")/../../.." && pwd)
if [ ! -d "$root/packages/compiler/lib" ]; then root=$(pwd); fi
allow="$root/nix/checks/data/closed-adt-catch-all.allowlist"
tmp="${TMPDIR:-/tmp}/lint-catch-all.$$"
trap 'rm -f "$tmp".*' EXIT

: "${VUNA:?VUNA 未设置}"

cd "$root"

# 命中导出成 `path:line<TAB>族: 缺失构造子`。`lint` 有 warning 时退出 1；
# ≥2 才是工具错误（配置 / 读盘 / 解析失败），必须让门禁失败。
code=0
"$VUNA" lint --select closed-adt-catch-all --max-warnings 9999 . >"$tmp.out" 2>&1 || code=$?
if [ "$code" -ge 2 ]; then
  echo "lint-catch-all: vuna lint 失败（exit $code）" >&2
  sed 's/^/  /' "$tmp.out" >&2
  exit 1
fi
sed -nE 's|^([^:]*):([0-9]+):[0-9]+: \[LN_ClosedAdtCatchAll\] closed-adt-catch-all: catch-all hides missing constructor\(s\) of |\1:\2\t|p' "$tmp.out" |
  sort -u >"$tmp.findings"

[ -s "$tmp.findings" ] || {
  echo "lint-catch-all: 没有解析到任何命中——规则名或输出格式变了（期望 LN_ClosedAdtCatchAll 文本行）" >&2
  exit 1
}

parse_allow() {
  awk -F'\t' '!/^#/ && NF > 0 { print $1 "\t" $2 }' "$1" 2>/dev/null | sort -u
}

if [ "${1:-}" = "--update" ]; then
  # 保留已有理由：键是 `path<TAB>payload`，行号漂移不影响复用。
  : >"$tmp.reasons"
  [ -f "$allow" ] || : >"$allow"
  awk -F'\t' '!/^#/ && NF > 0 {
    path = $1
    sub(/:[^:]*$/, "", path)
    key = path "\t" $2
    if (!(key in seen)) { seen[key] = 1; print key "\t" $3 }
  }' "$allow" >"$tmp.reasons"
  awk -F'\t' -v OFS='\t' '
    FILENAME == ARGV[1] { reason[$1] = $2; next }
    {
      path = $1
      sub(/:[^:]*$/, "", path)
      key = path "\t" $2
      if (key in reason && reason[key] != "") {
        r = reason[key]
      } else {
        n = 1
        for (i = 2; i <= split($2, parts, ", "); i++) n++
        pkg = path
        sub(/^\.\//, "", pkg)
        sub(/^packages\//, "", pkg)
        sub(/\/.*$/, "", pkg)
        r = "gh#305 批次 " pkg " 待定性（缺 " n " 个构造子）"
      }
      print $1, $2, r
    }
  ' "$tmp.reasons" "$tmp.findings" >"$tmp.updated"
  {
    printf '%s\n' \
      "# closed-adt-catch-all 基线（gh#305）。" \
      "#" \
      "# 每行 path:line<TAB>族: 缺失构造子<TAB>理由；规则只认显式分支 >= 2 的遍历形态。" \
      "# 新增命中、或同一 case 的缺失集合变了都会让 nix/checks/lib/lint-catch-all.sh 失败；" \
      "# 「缺 N 个」是待定性占位理由：逐条确认后改成真实理由，改完一条删一条做不到（" \
      "# 基线要整条保留），改成显式分支或换成按语义分组写法的条目才会从基线消失。" \
      "# 清零后删除本文件并把 lintRecommended ClosedAdtCatchAll 改成 True。" \
      "# 重新生成：sh nix/checks/lib/lint-catch-all.sh --update"
    cat "$tmp.updated"
  } >"$allow"
  echo "lint-catch-all: 已更新基线（$(wc -l <"$tmp.findings" | tr -d ' ') 处命中）"
  exit 0
fi

[ -f "$allow" ] || {
  echo "lint-catch-all: 缺少 $allow（先运行 sh nix/checks/lib/lint-catch-all.sh --update）" >&2
  exit 1
}

fail=0
parse_allow "$allow" >"$tmp.allow"

# 基线外的新命中。
new=$(comm -23 "$tmp.findings" "$tmp.allow")
if [ -n "$new" ]; then
  echo "lint-catch-all: 基线外的命中（遍历形态漏写构造子，或族新增了构造子）：" >&2
  printf '%s\n' "$new" | head -20 | sed 's/^/  /' >&2
  fail=1
fi

# 已消失 / 缺失集合变了的基线条目。
stale=$(comm -13 "$tmp.findings" "$tmp.allow")
if [ -n "$stale" ]; then
  echo "lint-catch-all: 基线条目已失配（已修复，或缺失集合变了，需 --update）：" >&2
  printf '%s\n' "$stale" | head -20 | sed 's/^/  /' >&2
  fail=1
fi

# 每条基线必须有理由。
noReason=$(awk -F'\t' '!/^#/ && NF > 0 && $3 ~ /^[[:space:]]*$/ { print $1 }' "$allow")
if [ -n "$noReason" ]; then
  echo "lint-catch-all: 基线条目缺少理由（第 3 列）：" >&2
  printf '%s\n' "$noReason" | head -20 | sed 's/^/  /' >&2
  fail=1
fi

# 只允许 3 列 TAB 分隔。
badShape=$(awk -F'\t' '!/^#/ && NF > 0 && NF < 3 { print $1 }' "$allow")
if [ -n "$badShape" ]; then
  echo "lint-catch-all: 基线行格式错误（应为 3 列 TAB 分隔）：" >&2
  printf '%s\n' "$badShape" | head -20 | sed 's/^/  /' >&2
  fail=1
fi

if [ "$fail" -ne 0 ]; then
  echo "lint-catch-all: 失败（基线见 nix/checks/data/closed-adt-catch-all.allowlist）" >&2
  exit 1
fi
echo "lint-catch-all: ok（基线 $(wc -l <"$tmp.allow" | tr -d ' ') 处命中）"

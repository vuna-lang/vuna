#!/bin/sh
# 诊断位置门禁：每条结构化诊断（packages/*/tests/cases/**/*.diag.json）必须有主 span；
# 没有主 span 的必须带显式 `absent` 理由，且该码登记在 checks/data/diag-located.allow
# （逐码审计，只减不增）。
#
# 数据源是 `vuna test ... --bless-diag` 生成的结构化夹具，所以门禁与
# 用户实际看到的 JSON 同源，不维护第二份期望。
set -eu

root=$(pwd)
cd "$root"

: "${VUNA:?VUNA must point to the vuna binary}"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# 单趟解析：有 span 的只计数，无 span 的输出 (code, absent 理由)。
if ! find packages -path '*/tests/cases/*' -name '*.diag.json' -print0 \
  | xargs -0 -r jq -r '
      .diagnostics[]?
      | if ([.labels[]? | select(.span != null)] | length) > 0
        then "L\tlocated"
        else "U\t" + (.code // "<missing-code>") + "\t" + (.absent // "<none>")
        end' >"$tmp/raw"; then
  echo "diag-located: failed to parse *.diag.json fixtures" >&2
  exit 1
fi

awk -F '\t' -v u="$tmp/unlocated.txt" -v c="$tmp/counts.txt" '
  $1 == "L" { located++; next }
  $1 == "U" { unlocated++; print $2 "\t" $3 >> u }
  END { printf "%7d located\n%7d unlocated\n", located, unlocated >> c }
' "$tmp/raw"

# 没带 absent 理由的无位置诊断：这类是「忘记带位置」，不允许进入 allowlist。
awk -F '\t' '$2 == "<none>" { print $1 }' "$tmp/unlocated.txt" | sort -u > "$tmp/noreason.txt" || true
if [ -s "$tmp/noreason.txt" ]; then
  echo "diag-located: diagnostics without a source span must carry an explicit 'absent' reason:" >&2
  sed 's/^/  /' "$tmp/noreason.txt" >&2
  exit 1
fi

cut -f1 "$tmp/unlocated.txt" | sort -u > "$tmp/codes.txt" || true

allow=checks/data/diag-located.allow
if [ -f "$allow" ]; then
  grep -v '^[[:space:]]*#' "$allow" 2>/dev/null | grep -v '^[[:space:]]*$' | sort -u > "$tmp/allow.txt" || true
else
  : > "$tmp/allow.txt"
fi

bad=$(comm -23 "$tmp/codes.txt" "$tmp/allow.txt" || true)
if [ -n "$bad" ]; then
  echo "diag-located: these diagnostic codes have no location and are not allowlisted:" >&2
  printf '%s\n' "$bad" | sed 's/^/  /' >&2
  echo "Fix the emission site (attach a Span) or add a documented line to $allow." >&2
  cat "$tmp/counts.txt" >&2 || true
  exit 1
fi

reasons=$(cut -f2 "$tmp/unlocated.txt" | sort | uniq -c | tr '\n' ' ')
echo "diag-located: ok ($(tr '\n' ' ' < "$tmp/counts.txt"); absent reasons: ${reasons})"
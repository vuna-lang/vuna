#!/bin/sh
# checks.vuna-doc-coverage：整仓 docstring 覆盖的 ratchet（只减不增）。
#
# 计数来自 `vuna doc --check .`：只算顶层条目（成员 / 私有 `_` 前缀不计），
# 按路径归到 `packages/<包>`。任一包超过基线即失败；低于基线只打印 WARN，
# 基线由人工下调。口径与基线格式见 `checks/data/doc-coverage.baseline` 头部。
#
# 由 vuna-dev checks 调用：cwd 是已暂存的工作树，$1 是输出目录，$VUNA_TOOLCHAIN 由 Nix 注入。
set -eu

OUT=${1:?usage: doc-coverage.sh OUT}
: "${VUNA_TOOLCHAIN:?VUNA_TOOLCHAIN 未设置}"

baseline=checks/data/doc-coverage.baseline
if [ ! -f "$baseline" ]; then
  echo "doc-coverage: missing $baseline" >&2
  exit 1
fi

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

status=0
"$VUNA_TOOLCHAIN" doc --check . >"$tmp/stdout" 2>"$tmp/stderr" || status=$?
case "$status" in
  0 | 1) ;;
  *)
    echo "doc-coverage: 'vuna doc --check .' failed (exit $status)" >&2
    cat "$tmp/stdout" >&2
    cat "$tmp/stderr" >&2
    exit 1
    ;;
esac

grep '^missing docstring: ' "$tmp/stdout" >"$tmp/missing" || true
missing_n=$(wc -l <"$tmp/missing" | tr -d '[:space:]')
reported_n=$(sed -n 's/^\([0-9][0-9]*\) missing docstring(s)$/\1/p' "$tmp/stdout")
reported_n=${reported_n:-0}
if [ "$status" -eq 0 ] && [ "$missing_n" -ne 0 ]; then
  echo "doc-coverage: inconsistent --check output (exit 0 with $missing_n missing docstring(s))" >&2
  exit 1
fi
if [ "$status" -eq 1 ] && [ "$missing_n" -eq 0 ]; then
  echo "doc-coverage: inconsistent --check output (exit 1 without missing docstrings)" >&2
  exit 1
fi
if [ "$reported_n" -ne "$missing_n" ]; then
  echo "doc-coverage: inconsistent --check output (summary says $reported_n, found $missing_n lines)" >&2
  exit 1
fi

# 归组：每行形如 `missing docstring: M.x (/abs/.../packages/<区域>/<包>/.../M.vuna:12)`，
# 取行末括号里的路径，找 `packages` 后的第二段（区域后就是包名）；不在 packages/ 下的按倒数第二段归组。
awk '{
  last = $NF
  sub(/^\(/, "", last)
  sub(/\)$/, "", last)
  sub(/:[0-9]+$/, "", last)
  n = split(last, seg, "/")
  owner = ""
  for (i = 1; i < n - 1; i++) if (seg[i] == "packages" && seg[i + 1] != "" && seg[i + 2] != "") { owner = seg[i + 2]; break }
  if (owner == "" && n >= 2) owner = seg[n - 1]
  count[owner]++
}
END { for (o in count) printf "%s\t%d\n", o, count[o] }' "$tmp/missing" | sort >"$tmp/current.tsv"

mkdir -p "$OUT"
{
  printf '# total=%s\n' "$missing_n"
  cat "$tmp/current.tsv"
} >"$OUT/doc-coverage.tsv"

rc=0
awk -F'\t' '
  FNR == NR {
    if ($0 ~ /^#/ || NF < 2) next
    base[$1] = $2
    next
  }
  { cur[$1] = $2 }
  END {
    bad = 0
    for (o in cur) if (!(o in base)) base[o] = 0
    for (o in base) {
      c = (o in cur) ? cur[o] : 0
      if (c > base[o]) {
        printf "doc-coverage: %s: %d missing > baseline %d\n", o, c, base[o] > "/dev/stderr"
        bad = 1
      } else if (c < base[o]) {
        printf "doc-coverage: WARN %s: %d missing < baseline %d (lower the baseline)\n", o, c, base[o] > "/dev/stderr"
      }
    }
    exit bad
  }
' "$baseline" "$tmp/current.tsv" || rc=$?

base_total=$(awk -F'\t' '!/^#/ && NF == 2 { s += $2 } END { print s + 0 }' "$baseline")
packages_n=$(wc -l <"$tmp/current.tsv" | tr -d '[:space:]')

if [ "$rc" -ne 0 ]; then
  echo "doc-coverage: regression (${missing_n} missing / ${packages_n} package(s), baseline ${base_total})" >&2
  exit 1
fi

echo "doc-coverage: ok (${missing_n} missing / ${packages_n} package(s), baseline ${base_total})"
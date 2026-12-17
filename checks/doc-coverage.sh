#!/bin/sh
# checks.vuna-doc-coverage：整仓 docstring 覆盖的 ratchet（只减不增）。
#
# 计数来自 `vuna doc --check .`：只算顶层条目（成员 / 私有 `_` 前缀不计），
# 按路径归到 `packages/<包>`。任一包超过基线即失败；低于基线只打印 WARN。
# 口径与基线格式见 `checks/data/doc-coverage.baseline` 头部。
#
# 用法: sh checks/doc-coverage.sh OUT
#       sh checks/doc-coverage.sh --record
#   OUT       输出目录（由 vuna-dev checks 传入）
#   --record  把当前逐包计数原子写回 checks/data/doc-coverage.baseline（在仓库根执行）
#
# 由 vuna-dev checks 调用：cwd 是已暂存的工作树，$VUNA_TOOLCHAIN 由 Nix 注入。
set -eu

# 基线排序与逐字节比较不依赖宿主 locale。
export LC_ALL=C

usage() {
  echo "usage: doc-coverage.sh OUT | doc-coverage.sh --record" >&2
  exit 2
}

RECORD=0
if [ "${1:-}" = --record ]; then
  [ "$#" -eq 1 ] || usage
  RECORD=1
else
  [ "$#" -eq 1 ] || usage
  OUT=$1
fi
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

baseline_header() {
  cat <<'EOF'
# docstring 覆盖基线：整仓缺失 docstring 的顶层条目数，按包归组（ratchet：只减不增）。
#
# 口径（脚本 `checks/doc-coverage.sh`，数据来自 `vuna doc --check .`）：
#   - 范围：仓库根 `vuna.toml` 的 workspace 成员包；每包只检查 `[export].modules`
#     列出的模块（未声明导出面时是全部模块）。
#   - 计数：上述模块内**所有顶层条目**（不区分是否导出符号）；成员（构造子 / record
#     字段 / class 方法）不计；`_` 前缀私有名跳过。
#   - 归组：按缺失行里的源码路径归到 `packages/<region>/<包>`（取区域后的包目录名）；没有缺失的包不列出（基线视作 0）。
#   - 判定：任一包超过基线即失败；低于基线只打印 `WARN`。
#
# 缺失会随代码增长，所以只允许下调；新增条目请补 docstring，而不是抬基线。
# 头部与逐包计数（按包名排序）都由 `sh checks/doc-coverage.sh --record` 重录，不要手改。
#
# 格式：<包名>\t<缺失数>（包名 = `packages/<region>/` 下的目录名）。
EOF
}

# 把当前逐包计数写回基线：同目录临时文件 + mv，中途失败不留半份基线。
# 只收紧：已有包的缺失数取 min(基线, 当前)；新包按当前值收录；消失的包删掉。
record_baseline() {
  rec=$(mktemp "$(dirname "$baseline")/.doc-coverage.baseline.XXXXXX")
  trap 'rm -rf "$tmp" "$rec"' EXIT
  awk -F'\t' '
    FNR == NR {
      if ($0 ~ /^#/ || NF < 2) next
      old[$1] = $2 + 0
      next
    }
    NF >= 2 {
      cur = $2 + 0
      print $1 "\t" (($1 in old && old[$1] < cur) ? old[$1] : cur)
    }
  ' "$baseline" "$tmp/current.tsv" | sort >"$tmp/recorded.tsv"
  loosened=$(awk -F'\t' '
    FNR == NR {
      if ($0 ~ /^#/ || NF < 2) next
      old[$1] = $2 + 0
      next
    }
    NF >= 2 && ($1 in old) && $2 + 0 > old[$1] { printf "%s %d > %d\n", $1, $2, old[$1] }
  ' "$baseline" "$tmp/current.tsv")
  {
    baseline_header
    cat "$tmp/recorded.tsv"
  } >"$rec"
  changes=$(awk -F'\t' '
    FNR == NR {
      if ($0 ~ /^#/ || NF < 2) next
      old[$1] = $2
      next
    }
    $0 !~ /^#/ && NF == 2 {
      if (!($1 in old)) out = out (out == "" ? "" : ", ") $1 " (new) -> " $2
      else if (old[$1] != $2) out = out (out == "" ? "" : ", ") $1 " " old[$1] " -> " $2
      seen[$1] = 1
    }
    END {
      for (k in old) if (!(k in seen)) out = out (out == "" ? "" : ", ") k " " old[k] " -> (gone)"
      print out
    }
  ' "$baseline" "$tmp/recorded.tsv")
  cmp -s "$baseline" "$rec" || mv "$rec" "$baseline"
  echo "doc-coverage: recorded $baseline (total $missing_n; ${changes:-no changes})"
  [ -z "$loosened" ] || printf 'doc-coverage: 实测高于基线，保留旧值（不允许放宽）：\n%s\n' "$loosened" >&2
}

if [ "$RECORD" -eq 1 ]; then
  record_baseline
  exit 0
fi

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

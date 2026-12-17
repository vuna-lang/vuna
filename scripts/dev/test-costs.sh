#!/bin/sh
# suite 调度权重基线重录：把一次 `vuna test` 的逐 case 实测耗时才聚合成
# 「family 默认权重 + 重 case 例外」，原子重写 `checks/ledger/costs.baseline`。
#
# 用法（仓库根或任意位置）：
#   sh scripts/dev/test-costs.sh              # 读默认输入 `.local/test-suite/costs.tsv`
#   sh scripts/dev/test-costs.sh FILE         # 或第一个参数指定输入
#   sh scripts/dev/test-costs.sh --source FILE
#
# 输入是 `vuna test` 每次运行按 id 合并写出的实测表（每行 `<case-id>` + 制表符 + 毫秒）。
# 输出每行 `<selector>` + 制表符 + 毫秒，按 selector 的 C 字典序排序：
#   * `owner/family/`（以 `/` 结尾）= 该 family 的默认权重，用于 family 下所有 case；
#   * `owner/family/name`（精确 id）= 逐 case 例外，优先于 family 默认；
#   * 不足三段的 id（如 `vunac/bootstrap`）没有 family，保留精确行。
#
# 聚合规则：族默认 = 该族实测耗时的中位数（四舍五入到整数 ms）；
# 例外 = 耗时 >= 4 x 族中位数且 >= 150ms 的 case。
#
# 读数跨机器不可比，所以没有 `--check` / `--verify` 模式：只在重录本机基线时跑。
set -eu

here=$(CDPATH= cd -- "$(dirname -- "$0")/../.." && pwd) || exit 1
out="$here/checks/ledger/costs.baseline"
exceptions_factor=4
exceptions_floor=150

usage() {
  sed -n '2,20p' "$0" | sed 's/^# \{0,1\}//'
}

src=""
while [ $# -gt 0 ]; do
  case "$1" in
    --source)
      shift
      [ $# -gt 0 ] || {
        echo "test-costs: --source needs a file" >&2
        exit 2
      }
      src=$1
      ;;
    --source=*) src=${1#--source=} ;;
    -h | --help)
      usage
      exit 0
      ;;
    -*)
      echo "test-costs: unknown option $1" >&2
      exit 2
      ;;
    *) src=$1 ;;
  esac
  shift
done
[ -n "$src" ] || src="$here/.local/test-suite/costs.tsv"

if [ ! -f "$src" ]; then
  echo "test-costs: no cost table at $src" >&2
  echo "test-costs: run 'vuna test --all' first (it writes <root>/.local/test-suite/costs.tsv), or pass --source FILE" >&2
  exit 1
fi
if ! grep -q '[^[:space:]]' "$src"; then
  echo "test-costs: cost table $src is empty" >&2
  exit 1
fi

tmp=$(mktemp "$out.XXXXXX")
stats=$(mktemp "${TMPDIR:-/tmp}/test-costs.XXXXXX")
trap 'rm -f "$tmp" "$stats"' EXIT

cat >"$tmp" <<'EOF'
# suite 调度权重基线（LPT 只用相对值）。每行 `<selector>` 与毫秒耗时用制表符分隔，
# 按 selector 的 C 字典序排列：
#   * `owner/family/`（以 `/` 结尾）= 该 family 的默认权重，用于 family 下所有 case；
#   * `owner/family/name`（精确 id）= 逐 case 例外，优先于 family 默认；
#   * 不足三段的 id（如 `vunac/bootstrap`）没有 family，只保留精确行。
# 注释行不得含制表符——解析器按制表符切分，带制表符的注释会被当成一条权重。
# 口径 = 本机单核顺序实测（`vuna test --all --family-only --jobs 1`，三轮取中位数；
# warm 对象库，机器静置）。族默认值 = 该族实测耗时的中位数（四舍五入到整数 ms）；
# 例外 = 耗时 >= 4 x 族中位数且 >= 150ms 的 case。
# 重录：先让 `.local/test-suite/costs.tsv`（`vuna test` 每次运行按 id 合并写出的实测表）
# 反映最新读数，再跑 `sh scripts/dev/test-costs.sh`。
# 分片 / 桶并发会互相拖慢，所以录制时不加并行；切片类检查另有每片约 7s 的固定开销，
# 反映在 `checks/specs/*.toml` 的 weight 上，不在这张表里。
EOF

LC_ALL=C awk -v statsfile="$stats" -v factor="$exceptions_factor" -v floor="$exceptions_floor" '
BEGIN { FS = "\t" }
/^[ \t]*$/ { next }
/^#/ { next }
{
  if (NF < 2) next
  id = $1
  if (id == "" || $2 !~ /^[ \t]*[0-9]+[ \t]*$/) next
  ms = $2 + 0
  n = split(id, seg, "/")
  nall++
  allIds[nall] = id
  allMs[nall] = ms
  if (n >= 3) {
    fam = seg[1] "/" seg[2] "/"
    if (!(fam in famSeen)) { famSeen[fam] = 1; famList[++nfam] = fam }
    famCount[fam]++
    famVal[fam, famCount[fam]] = ms
  } else {
    ntwo++
    twoIds[ntwo] = id
    twoMs[ntwo] = ms
  }
}
END {
  for (i = 1; i <= nfam; i++) {
    f = famList[i]
    med[f] = median(famCount[f], famVal, f)
    emit(f, int(med[f] + 0.5))
  }
  for (i = 1; i <= nall; i++) {
    id = allIds[i]
    if (split(id, seg, "/") >= 3) {
      f = seg[1] "/" seg[2] "/"
      if (allMs[i] >= factor * med[f] && allMs[i] >= floor) { nex++; emit(id, allMs[i]) }
    }
  }
  for (i = 1; i <= ntwo; i++) emit(twoIds[i], twoMs[i])
  sortOutput()
  for (i = 1; i <= nout; i++) printf "%s\t%d\n", outKey[i], outMs[i]
  printf "families %d\nexceptions %d\nexact %d\ntotal %d\n", nfam, nex, ntwo, nout > statsfile
}

# | 中位数：`vals[f, 1..n]` 的插入排序副本取中位。
function median(n, vals, f,   i, j, v, a) {
  for (i = 1; i <= n; i++) a[i] = vals[f, i]
  for (i = 2; i <= n; i++) {
    v = a[i]
    j = i - 1
    while (j >= 1 && a[j] > v) { a[j + 1] = a[j]; j-- }
    a[j + 1] = v
  }
  if (n % 2 == 1) return a[(n + 1) / 2]
  return (a[n / 2] + a[n / 2 + 1]) / 2
}

# | 收一条输出行。
function emit(key, ms) {
  nout++
  outKey[nout] = key
  outMs[nout] = ms
}

# | 按 selector 的 C 字典序排序（尺寸小，插入排序足够且无外部依赖）。
function sortOutput(   i, j, k, v) {
  for (i = 2; i <= nout; i++) {
    k = outKey[i]
    v = outMs[i]
    j = i - 1
    while (j >= 1 && (outKey[j] "" > k)) {
      outKey[j + 1] = outKey[j]
      outMs[j + 1] = outMs[j]
      j--
    }
    outKey[j + 1] = k
    outMs[j + 1] = v
  }
}
' "$src" >>"$tmp"

mv "$tmp" "$out"
tmp=""

families=$(sed -n 's/^families //p' "$stats")
exceptions=$(sed -n 's/^exceptions //p' "$stats")
exact=$(sed -n 's/^exact //p' "$stats")
total=$(sed -n 's/^total //p' "$stats")

printf 'test-costs: %s -> %s\n' "$src" "$out"
printf 'test-costs: %s family default(s), %s exception(s), %s exact id(s), %s data line(s)\n' \
  "$families" "$exceptions" "$exact" "$total"

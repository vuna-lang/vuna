#!/bin/sh
# checks.vuna-core-cases：精选 `core` 集合的覆盖与预算断言。
#
# `core` 是 case 上的 tag：family manifest 写 `[family.members.<member>].tags`，独立 sidecar
# 写 `[case] tags`，模块 case 写 docstring 的 `@tag core`。集合本身由
# `vuna-tests-core-sidecar` / `vuna-tests-core-module` 两个切片执行；本 check 只断言清单
# 成立：总数上限、逐 family / 逐 owner 覆盖、cost 档，以及切片声明的 owner 确实存在。
#
# 输出：构成（module / sidecar-run / sidecar-exec / 其它）与总数，供挑选时核对。
set -eu

export LC_ALL=C

OUT=${1:?usage: checks/core-cases.sh OUT}
: "${VUNA_TEST:?core-cases 需要 VUNA_TEST（nix develop .#check）}"

mkdir -p "$OUT"
"$VUNA_TEST" --all --family-only --inventory >"$OUT/family.jsonl"
"$VUNA_TEST" --all --no-family --inventory >"$OUT/non-family.jsonl"
cat "$OUT/family.jsonl" "$OUT/non-family.jsonl" >"$OUT/all.jsonl"
jq -c 'select(.tags | index("core"))' "$OUT/all.jsonl" >"$OUT/core.jsonl"

core_count=$(wc -l <"$OUT/core.jsonl")

fail() {
  echo "vuna-core-cases: $*" >&2
  exit 1
}

# 1. 精选集合的硬上限：超过就重新挑选，不是抬阈值。
if [ "$core_count" -gt 100 ]; then
  fail "core 超过 100（${core_count} 个）：重新挑选，优先 module / exec-only sidecar"
fi

# 2. 每个 (owner, family) 至少 1 个 core；3. 每个有 case 的 owner 至少 1 个 core
#    （owner 下没有 fast/standard case 时豁免）；4. core 的 cost 只能是 fast / standard。
#
# `owner/family` 这种两段名是 suite 合成的 case（例如 `vunac-elab/bootstrap`），不是
# family 成员，没有成员段可以挂 tag，不参与逐 family 覆盖。
jq -nr \
  --slurpfile all "$OUT/all.jsonl" \
  --slurpfile core "$OUT/core.jsonl" '
  $all as $a | $core as $c |
  def members: map(select((.name | split("/") | length) >= 3));
  ($a | map(select(.form == "family")) | members | map(.owner + "/" + .family) | unique) as $allFam |
  ($c | map(select(.form == "family")) | members | map(.owner + "/" + .family) | unique) as $coreFam |
  ($a | map(.owner) | unique) as $allOwners |
  ($c | map(.owner) | unique) as $coreOwners |
  # 没有任何行时输出一条 sentinel：覆盖完美时 coverage.tsv 也非空，空文件才说明 jq 本身没跑成。
  (
    [
      (($allFam - $coreFam)[] | ["problem", "family", .] | @tsv),
      (
        ($allOwners - $coreOwners)[] as $o |
        (if ($a | map(select(.owner == $o and (.cost == "fast" or .cost == "standard"))) | length) == 0
         then ["exempt", "owner", $o]
         else ["problem", "owner", $o]
         end) | @tsv
      ),
      ($c[] | select(.cost != "fast" and .cost != "standard") | ["problem", "cost", .name, .cost] | @tsv)
    ]
    | if length == 0 then [["ok", "-", "-"] | @tsv] else . end
  )[]
' >"$OUT/coverage.tsv"

# 空文件说明断言本身失效（jq 程序写错时不会静默通过）；正常情况至少有一条 sentinel / 结论行。
if [ ! -s "$OUT/coverage.tsv" ]; then
  fail "coverage.tsv 为空：断言没有产出结果"
fi

problems=0
while IFS='	' read -r kind subject detail extra; do
  case $kind in
    problem)
      case $subject in
        family) echo "  family 没有 core：${detail}" >&2 ;;
        owner) echo "  owner 没有 core：${detail}" >&2 ;;
        cost) echo "  core 的 cost 不是 fast/standard：${detail}（${extra}）" >&2 ;;
        *) echo "  ${subject}: ${detail}" >&2 ;;
      esac
      problems=$((problems + 1))
      ;;
    exempt) echo "  owner ${detail} 没有 fast/standard case，豁免" >&2 ;;
  esac
done <"$OUT/coverage.tsv"

# 5. spec 里 `owners = [...]` 声明的包必须出现在 inventory 里（拼错 / 包已改名）。
for spec in checks/specs/*.toml; do
  owners_line=$(grep -E '^[[:space:]]*owners[[:space:]]*=' "$spec" || true)
  [ -n "$owners_line" ] || continue
  name=$(basename "$spec" .toml)
  for owner in $(printf '%s\n' "$owners_line" | sed -e 's/^[^=]*=//' | tr -d '[]",' | tr -s ' \t' '\n\n'); do
    if ! jq -e --arg owner "$owner" 'select(.owner == $owner)' "$OUT/all.jsonl" >/dev/null; then
      echo "  ${name} 声明的 owner ${owner} 不在 inventory 里" >&2
      problems=$((problems + 1))
    fi
  done
done

# 6. 构成：module / sidecar 带 run / sidecar 仅 exec / 其它 / 总数。
composition=$(
  jq -sr '
    def cls:
      if .form == "module" then "module"
      elif .stages == ["exec"] then "sidecar-exec"
      elif (.stages | index("run")) != null then "sidecar-run"
      else "sidecar-check" end;
    group_by(cls) | map("\(.[0] | cls) \(length)") | join("，")
  ' "$OUT/core.jsonl"
)

if [ "$problems" -gt 0 ]; then
  fail "core 清单不合格（${problems} 处）"
fi

echo "vuna-core-cases: ${core_count} core（${composition}）"
echo "vuna-core-cases: ok"

#!/bin/sh
# checks.store-domains：对象库域名的结构守卫。
#
# 规则（docs/reference/compiler/cache.md「域与准入」）：
#   * 域名 = `Base.Store` framing 的 tag 族，每个域对应一个阶段模型类型；
#   * 域名必须进白名单：中间表示（Cst / Ast / Rast / Core / Ir / 效应机器）默认不在白名单，
#     以它们的名字建域会作为「unknown object domain」失败；模块级 `ir-unit` 是显式例外。
#
# 扫三处 tag 来源（任一处的改名都必须同步本门禁）：
#   1. `storeObjectTag "<kind>"`：对象 tag 由 kind 构造；
#   2. `^<name>Tag = "<kind>/<version>"`：独立 tag 常量；
#   3. 直接以字面量传给 Store 读写 / 编解码函数的第一实参（兜底）。
#
# 与 `checks/data/store-domains.txt` 白名单比对：白名单外的新域失败；白名单里的域
# 扫不到（改名 / 删除）失败；**一条都扫不到同样失败**——否则 API 改名后门禁会静默空跑。
#
# 一次 `grep -rhoE` 取三类 tag（只看 `*.vuna`），一个 awk 归约出域名，白名单双向比对
# 各用一个 awk；不再逐域名起进程。
set -eu
export LC_ALL=C

OUT=${1:?usage: store-domains.sh OUT}
cd "$(pwd)"

allow="checks/data/store-domains.txt"
[ -f "$allow" ] || { echo "store-domains: missing $allow" >&2; exit 1; }

kinds=$(
  grep -rhoE --include='*.vuna' \
    -e 'storeObjectTag[[:space:]]*"[a-z0-9-]+"' \
    -e '^[a-z][A-Za-z0-9_]*Tag[[:space:]]*=[[:space:]]*"[a-z0-9-]+/[0-9]+"' \
    -e 'store(Read|Write|ReadAs|WriteAs|WriteIfChanged|WriteIfChangedAs|Encode|EncodeAs|Decode|DecodeAs)(Eff)?[[:space:]]*"[^"]+"' \
    packages/ 2>/dev/null |
    awk '
      /^storeObjectTag/ {
        match($0, /"[a-z0-9-]+"/)
        print substr($0, RSTART + 1, RLENGTH - 2)
        next
      }
      /^[a-z][A-Za-z0-9_]*Tag[[:space:]]*=/ {
        match($0, /"[a-z0-9-]+\/[0-9]+"/)
        d = substr($0, RSTART + 1, RLENGTH - 2)
        sub(/\/[0-9]+$/, "", d)
        print d
        next
      }
      {
        match($0, /"[^"]+"/)
        d = substr($0, RSTART + 1, RLENGTH - 2)
        sub(/^vuna-object 1\//, "", d)
        sub(/\/[0-9]+$/, "", d)
        print d
      }
    ' | sort -u
)

bad=0

if [ -z "$kinds" ]; then
  echo "store-domains: found no object domain (tag scan matched nothing; did the Store API change?)" >&2
  bad=1
fi

tmpd="${TMPDIR:-/tmp}/store-domains.$$"
trap 'rm -f "$tmpd.kinds" "$tmpd.unknown" "$tmpd.stale"' EXIT
printf '%s\n' "$kinds" >"$tmpd.kinds"

# 扫到但白名单里没有：新域必须按准入规则显式登记。
ALLOW="$allow" awk 'FILENAME == ENVIRON["ALLOW"] { allow[$0] = 1; next } !($0 in allow)' \
  "$allow" "$tmpd.kinds" >"$tmpd.unknown"
while IFS= read -r k; do
  [ -n "$k" ] || continue
  echo "store-domains: unknown object domain '$k' (add it to $allow only if it meets the admission rules)" >&2
  bad=1
done <"$tmpd.unknown"

# 白名单里有但扫不到：改名 / 删除后必须同步白名单（空行与 # 注释除外）。
awk 'FNR == NR { kinds[$0] = 1; next } $0 != "" && $0 !~ /^#/ && !($0 in kinds)' \
  "$tmpd.kinds" "$allow" >"$tmpd.stale"
while IFS= read -r k; do
  echo "store-domains: stale object domain '$k' in $allow (no tag in packages/ produces it)" >&2
  bad=1
done <"$tmpd.stale"

{
  echo "# store-domains: domains=$(printf '%s\n' "$kinds" | grep -c '[a-z0-9-]' || true)"
} >"$OUT/store-domains.txt"

exit "$bad"
#!/bin/sh
# checks.store-domains：对象库域名的结构守卫。
#
# 规则（docs/reference/cache.md「域与准入」）：
#   * 域名 = `Base.Store` framing 的 tag 族，每个域对应一个阶段模型类型；
#   * 域名必须进白名单：中间表示（Cst / Ast / Rast / Core / Ir / 效应机器）不在白名单，
#     以它们的名字建域会作为「unknown object domain」失败。
#
# 扫三处 tag 来源（任一处的改名都必须同步本门禁）：
#   1. `storeObjectTag "<kind>"`：对象 tag 由 kind 构造；
#   2. `^<name>Tag = "<kind>/<version>"`：独立 tag 常量；
#   3. 直接以字面量传给 Store 读写 / 编解码函数的第一实参（兜底）。
#
# 与 `checks/data/store-domains.txt` 白名单比对：白名单外的新域失败；白名单里的域
# 扫不到（改名 / 删除）失败；**一条都扫不到同样失败**——否则 API 改名后门禁会静默空跑。
set -eu
export LC_ALL=C

OUT=${1:?usage: store-domains.sh OUT}
cd "$(pwd)"

allow="checks/data/store-domains.txt"
[ -f "$allow" ] || { echo "store-domains: missing $allow" >&2; exit 1; }

# 字面 tag → 域名：剥掉 `vuna-object 1/` 前缀与 `<kind>/<version>` 的版本段。
domain_of_tag() {
  sed -e 's|^vuna-object 1/||' -e 's|/[0-9][0-9]*$||'
}

kinds=$(
  {
    grep -rhoE 'storeObjectTag[[:space:]]*"[a-z0-9-]+"' packages/ |
      sed -E 's/.*"([a-z0-9-]+)".*/\1/'
    grep -rhoE '^[a-z][A-Za-z0-9_]*Tag[[:space:]]*=[[:space:]]*"[a-z0-9-]+/[0-9]+"' packages/ |
      sed -E 's/.*"([a-z0-9-]+)\/[0-9]+".*/\1/'
    grep -rhoE 'store(Read|Write|ReadAs|WriteAs|WriteIfChanged|WriteIfChangedAs|Encode|EncodeAs|Decode|DecodeAs)(Eff)?[[:space:]]*"[^"]+"' packages/ |
      sed -E 's/^.*"([^"]+)"$/\1/' | domain_of_tag
  } | sort -u
)

bad=0

if [ -z "$kinds" ]; then
  echo "store-domains: found no object domain (tag scan matched nothing; did the Store API change?)" >&2
  bad=1
fi

for k in $kinds; do
  if ! grep -Fqx "$k" "$allow"; then
    echo "store-domains: unknown object domain '$k' (add it to $allow only if it meets the admission rules)" >&2
    bad=1
  fi
done

while IFS= read -r k; do
  case $k in
    '' | '#'*) continue ;;
  esac
  if ! printf '%s\n' "$kinds" | grep -Fqx "$k"; then
    echo "store-domains: stale object domain '$k' in $allow (no tag in packages/ produces it)" >&2
    bad=1
  fi
done <"$allow"

{
  echo "# store-domains: domains=$(printf '%s\n' "$kinds" | grep -c '[a-z0-9-]' || true)"
} >"$OUT/store-domains.txt"

exit "$bad"

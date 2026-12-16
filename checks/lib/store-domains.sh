#!/bin/sh
# checks.store-domains：对象库域名的结构守卫。
#
# 域名的闭合集合是 `Vunac.Base.Store.StoreDomain`（`compiler-base` 里的 enum）：新增域必须加
# 构造子，消费点漏接是编译错误。tag 只能由 `Vunac.Base.Store` 的 `storeObjectTag` /
# `storeVersionedTag` 构造，域名字符串只作为磁盘 ABI 留在那个模块里。
#
# 唯一还能绕过 enum 的写法是裸字面量拼 tag，所以本门禁只守一条结构断言：`packages/`
# 下的 `*.vuna` 里出现 `"vuna-object 1/` 或 `"pkg-source/` 即失败，唯一允许的位置是
# `Vunac.Base.Store` 模块（域名的名字映射就在那里）。
set -eu
export LC_ALL=C

OUT=${1:?usage: store-domains.sh OUT}

# 脚本以 cwd = 仓库根布局运行（`checks/static.sh` 与本地单跑都是）。
cd "$(pwd)"

owner=packages/shared/compiler-base/lib/Vunac/Base/Store.vuna

violations=$(
  grep -rnE --include='*.vuna' -e '"vuna-object 1/' -e '"pkg-source/' packages/ 2>/dev/null |
    awk -F: -v owner="$owner" '$1 != owner' || true
)

bad=0
while IFS= read -r hit; do
  [ -n "$hit" ] || continue
  echo "store-domains: bare tag literal outside $owner (tags come from StoreDomain):" >&2
  echo "  $hit" >&2
  bad=1
done <<EOF
$violations
EOF

if [ "$bad" -eq 0 ]; then
  result=ok
else
  result=violation
fi
{ echo "# store-domains: bare-tag-literals=$result"; } >"$OUT/store-domains.txt"

exit "$bad"

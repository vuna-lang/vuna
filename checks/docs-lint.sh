#!/bin/sh
# checks.docs-lint：文档结构守卫（链接 / 仓库路径 / 源码注释的文档引用 / 术语 / 导航 / 数字章节引用）。
#
# 文档漂移的典型形态不是「写错一个字」，而是：链接指向已移动的页面、反引号里的
# 仓库路径已不存在、源码注释引用已移动的文档页、用已被取代的旧术语、新页没进导航、
# 正文用「§8.5」「第 39 段」引用另一个页面却没有锚点。这些都能在纯文本层判掉，
# 所以放在 fast 门禁里。
#
# 允许的例外只写在 `checks/data/docs-lint.allow`（一行一条，`kind<TAB>value`）：
#   link  <源文件> -> <目标>   已知的生成物 / 站外占位链接
#   path  <路径>               生成物路径或示意路径
#   nav   <文件>               暂不登记的页面
#   term  <词>                 确有必要保留的旧术语
# 例外项一旦不再命中会报「stale allowlist」，防止清理后忘记删。
set -eu
export LC_ALL=C

OUT=${1:-}
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
if [ ! -d "$root/docs" ]; then root=$(pwd); fi
cd "$root"

allow=checks/data/docs-lint.allow
[ -f "$allow" ] || : >"$allow"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
: >"$tmp/fail"
: >"$tmp/used"

allow_has() {
  kind=$1
  value=$2
  awk -F '\t' -v k="$kind" -v v="$value" '$1 == k && $2 == v { found = 1 } END { exit !found }' "$allow"
}

mark_used() {
  printf '%s\t%s\n' "$1" "$2" >>"$tmp/used"
}

report() {
  printf '%s\n' "$1" >&2
  printf '%s\n' "$1" >>"$tmp/fail"
}

# ---- 1. 相对链接必须解析 ----
find docs -name '*.md' -not -path 'docs/.generated/*' | sort >"$tmp/files"
# 单趟：去掉围栏代码块与行内代码，抽出所有 Markdown 行内链接（`file<TAB>target`）。
awk '
  FNR == 1 { fence = 0 }
  /^[[:space:]]*```/ { fence = !fence; next }
  fence { next }
  {
    line = $0
    gsub(/`[^`]*`/, "", line)
    while (match(line, /\]\([^)]+\)/)) {
      print FILENAME "\t" substr(line, RSTART + 2, RLENGTH - 3)
      line = substr(line, RSTART + RLENGTH)
    }
  }
' $(cat "$tmp/files") >"$tmp/links"

tab=$(printf '\t')
while IFS="$tab" read -r f target; do
  case "$target" in
    http://* | https://* | mailto:* | '#'*) continue ;;
  esac
  path=${target%%#*}
  [ -n "$path" ] || continue
  path=${path#<}
  path=${path%>}
  dir=${f%/*}
  case "$path" in
    /*) resolved=$path ;;
    *) resolved=$dir/$path ;;
  esac
  if [ ! -e "$resolved" ]; then
    key="$f -> $target"
    if allow_has link "$key"; then mark_used link "$key"; else report "docs-lint: broken link: $f -> $target"; fi
  fi
done <"$tmp/links"

# ---- 2. 反引号里的仓库路径必须存在 ----
# 只查仓库内的一级目录；跳过通配、占位和生成物路径。
grep -rhoE '`[^` ]*(packages|docs|checks|nix|scripts|test|bench|wasm-host|vscode)/[^` ]*`' \
  docs README.md AGENTS.md CONTRIBUTING.md .agents 2>/dev/null |
  sed 's/^`//; s/`$//' | sort -u >"$tmp/paths"
while IFS= read -r p; do
  [ -n "$p" ] || continue
  case "$p" in
    *'<'* | *'>'* | *'*'* | *'{'* | *'}'* | *'...'* | *'–'*) continue ;;
    docs/api.html | docs/.generated/* | */.output/* | */.vuna/*) continue ;;
  esac
  # 只查仓库根下的真实路径；包内相对路径（cases/…、compiler/tests/…）是示意，不是
  # 从仓库根可解析的引用。
  case "$p" in
    packages/* | docs/* | checks/* | nix/* | scripts/* | bench/* | wasm-host/* | vscode/*) ;;
    *) continue ;;
  esac
  case "$p" in
    *.* | packages/* | docs/* | checks/* | nix/* | scripts/*) ;;
    *) continue ;;
  esac
  p=${p%/}
  p=${p%%#*}
  p=${p%%:*}
  found=0
  for cand in "$p" "$p.vuna" "$p.toml" "$p.sh" "$p.md" "$p.json"; do
    if [ -e "$cand" ]; then
      found=1
      break
    fi
  done
  if [ "$found" -eq 0 ]; then
    if allow_has path "$p"; then mark_used path "$p"; else report "docs-lint: missing path: $p"; fi
  fi
done <"$tmp/paths"

# ---- 3. 章节编号 ----
# `第 N 段` 是旧的全仓测试编号，页面重排后必然失效；跨页引用改用锚点。
# `§N` 只用于同页内小节，不在这里拦（正文里合法的引用太多）。
nums=$(grep -rnE '第 [0-9]+ 段' docs/reference 2>/dev/null || true)
if [ -n "$nums" ]; then
  printf '%s\n' "$nums" | while IFS= read -r line; do
    file=${line%%:*}
    key=$file
    if allow_has numeric "$key"; then mark_used numeric "$key"; else report "docs-lint: numeric section reference: $line"; fi
  done
fi

# 顶层 `## N.` 必须连续；删节后忘记重排会在这里暴露。
awk '
  FNR == 1 { prev = ""; seen = 0 }
  /^## [0-9]+\./ {
    n = $2
    sub(/\..*/, "", n)
    n += 0
    if (seen && n != prev + 1) printf "%s: ## %s. after ## %s.\n", FILENAME, n, prev
    prev = n
    seen = 1
  }
' $(cat "$tmp/files") >"$tmp/nonseq"
while IFS= read -r line; do
  report "docs-lint: non-consecutive section numbers: $line"
done <"$tmp/nonseq"

# ---- 4. 导航：域索引与页面必须可达 ----
idx=docs/reference/README.md
if [ ! -f "$idx" ]; then
  report "docs-lint: missing $idx"
else
  grep -q 'docs/reference/README.md' README.md || report "docs-lint: README.md 未链接 $idx"
  grep -q 'docs/reference/README.md' AGENTS.md || report "docs-lint: AGENTS.md 未链接 $idx"
  while IFS= read -r d; do
    name=$(basename "$d")
    [ "$name" = "reference" ] && continue
    di="$d/index.md"
    if [ ! -f "$di" ]; then
      report "docs-lint: missing domain index: $di"
      continue
    fi
    grep -q "$name/index.md" "$idx" || report "docs-lint: $idx 未链接 $di"
    while IFS= read -r f; do
      [ "$f" = "$di" ] && continue
      base=$(basename "$f")
      if ! grep -q "$base" "$di"; then
        key=$f
        if allow_has nav "$key"; then mark_used nav "$key"; else report "docs-lint: $f 未登记到 $di"; fi
      fi
    done <<EOF
$(find "$d" -maxdepth 1 -name '*.md' | sort)
EOF
  done <<EOF
$(find docs/reference -mindepth 1 -maxdepth 1 -type d | sort)
EOF
fi

# ---- 5. 源码注释里的 docs 引用必须存在 ----
# 只查 `docs/….md`：包内路径在夹具里可能是示意值，不适合全仓断言。
grep -rhoE --include='*.vuna' --include='*.nix' --include='*.sh' --include='*.mjs' --include='*.yml' \
  'docs/[A-Za-z0-9_./-]+\.md' packages nix checks scripts wasm-host |
  grep -v '^docs/\.generated/' | sort -u >"$tmp/srcdocs" || true
while IFS= read -r p; do
  [ -n "$p" ] || continue
  [ -e "$p" ] && continue
  key=$p
  if allow_has path "$key"; then mark_used path "$key"; else report "docs-lint: missing docs reference: $p"; fi
done <"$tmp/srcdocs"

# ---- 6. 禁用术语 ----
# 术语口径见 docs/reference/README.md「术语口径」；只断言无歧义的旧词。
grep -rnE --include='*.md' --include='*.vuna' --include='*.nix' --include='*.sh' \
  --include='*.mjs' --include='*.yml' --include='*.toml' --exclude-dir=.generated \
  '(^|[^A-Za-z0-9_])TCB([^A-Za-z0-9_]|$)|信任锚点|信任面|stage-[0-9]|引导编译器|bootstrap 锚点' \
  docs packages nix checks scripts wasm-host .agents README.md AGENTS.md CONTRIBUTING.md |
  grep -v '^docs/reference/README.md:' | grep -v '^checks/docs-lint.sh:' >"$tmp/terms" || true
while IFS= read -r line; do
  [ -n "$line" ] || continue
  value=TCB
  case $line in
    *信任锚点*) value=信任锚点 ;;
    *信任面*) value=信任面 ;;
    *stage-[0-9]*) value=stage-N ;;
    *引导编译器*) value=引导编译器 ;;
    *bootstrap\ 锚点*) value=bootstrap\ 锚点 ;;
  esac
  if allow_has term "$value"; then mark_used term "$value"; else report "docs-lint: 旧术语: $line"; fi
done <"$tmp/terms"

# ---- 7. allowlist 不得有失效条目 ----
if [ -s "$allow" ]; then
  while IFS= read -r line; do
    case "$line" in '' | '#'*) continue ;; esac
    kind=$(printf '%s' "$line" | cut -f1)
    value=$(printf '%s' "$line" | cut -f2-)
    if ! grep -qxF "$kind	$value" "$tmp/used"; then
      report "docs-lint: stale allowlist entry: $kind	$value"
    fi
  done <"$allow"
fi

if [ -s "$tmp/fail" ]; then
  echo "docs-lint: $(wc -l <"$tmp/fail" | tr -d ' ') problem(s)" >&2
  exit 1
fi
echo "docs-lint: ok"

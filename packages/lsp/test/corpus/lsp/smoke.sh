#!/bin/sh
# LSP 全功能冒烟（JSON-RPC over stdio）。
#
# 用法（独立可运行，不依赖环境变量）：
#   sh test/corpus/lsp/smoke.sh <path-to-vuna>
#
# 真的把 LSP 帧从 stdin 喂给 `vuna lsp`，断言 stdout 上的 JSON 帧：
#
# A. 协议/生命周期
#   1. initialize            → capabilities 全套（textDocumentSync Full / hover /
#                              completion(trigger ".") / definition / references /
#                              documentSymbol / formatting / workspaceSymbol /
#                              codeAction(codeActionKinds=["quickfix","refactor.rewrite"]) /
#                              executeCommand(vuna.fixAllLint)）
#   2. didOpen（有类型错误） → publishDiagnostics severity=1，range 0-based
#   3. didChange（改成正确） → 同 uri 的 diagnostics 变成空数组
#   4. hover（未解洞 `_`）   → 返回目标类型 Type
#   5. shutdown → result null；exit → 进程退出码 0
#   6. stdout 只含协议帧（无日志混入、无残留 CR），每帧正文长度与 Content-Length 一致
#
# B. 多模块包与查询功能（临时两模块包 + 入口文本）
#   7. 含 import 的模块类型错误也会报出来：Main 里 depHelper "oops" 报出来
#   8. lint 诊断合并：if/else-if 字面量链 → LN_LiteralIfChain（severity 2）
#   9. textDocument/formatting → 全文 TextEdit（newText 里 `x : Int`）
#  10. textDocument/documentSymbol → AST 声明树（data/record/class 子节点）
#  11. textDocument/definition → 跳到 Dep.vuna 的 depHelper
#  12. textDocument/references → 定义位置 + Main 里的引用位置
#  13. textDocument/completion → 索引符号 depHelper
#  14. workspace/symbol → depHelper 的 SymbolInformation
#  15. %XX URI 解码（带空格的路径）不崩溃且诊断归位（空诊断）
#  16. 非 file URI（untitled:）不崩溃
#  17. 未知方法返回 JSON-RPC method not found（-32601）
#
# C. 传输/查询回归（交互式客户端；帧一次性批式喂入是抓不到的）
#  18. 交互式帧读取：body 后没有换行时 initialize 也必须立刻有响应
#      （读取层必须按 Content-Length 读满 body：按行读会让两端互等）
#  19. 符号 hover：返回签名，且 range 落在**光标 token**（不是符号定义位置）
#
# D. lint quick fix（textDocument/codeAction）
#  20. docstring hover（只显示 `-- |`，普通注释不显示，多行保留）
#  21. 触发 LN_LiteralIfChain 的文本 + 光标 range → CodeAction：kind=quickfix、
#      title 带规则短名、内嵌完整诊断（range/severity/source/code/message）、0-based
#      整行替换 range、newText 是 case 形式、全文档 "fix all lint findings"（Command 形式）；
#      context.only 不含 quickfix 或 range 与可修复 finding 不相交时回空数组。
#
# E. codeAction 高 ROI（case split + command 形式）
#  30. 洞 + 上下文 data / record binder → `refactor.rewrite` 的 `case split on <name>`：
#      构造子顺序/参数通配（Box _）/隐式构造子参数不进模式（MkH => _）/分支缩进 =
#      洞行缩进 + 2；base 类型经 `Core` / `Base` 解析（Bool → False/True）；函数类型 binder、
#      无洞行、context.only 不含 refactor 时不给动作；record 单分支（record 模式、字段全
#      `_`，本模块 / 参数化 record）；多参数 data 的应用类型文本（`Either Int Bool`，
#      show 成左结合全括号）也能解析。
#  31. fix all 的 Command 形式：codeAction 带 `command`、initialize 声明
#      executeCommandProvider；workspace/executeCommand("vuna.fixAllLint") 回 result
#      null 并发 workspace/applyEdit 整文档替换；未知 command → -32602。
#  32. case split 的限定 import（构造子/record 类型名写 `Dep.`）与命名洞 `?goal`（编辑
#      range 覆盖整个 token）；axiom（不透明、无右侧可展开）与索引族（parse 级不知道索引
#      约束，枚举会生成不可达分支）不给动作（安全降级）。
#  33. 模块 docstring 的唯一真源：打开中的缓冲优先——同一模块的模块 hover 与符号 hover
#      在「它自己的文件」与「引用它的文件」两处必须是同一版本（修复前一处缓冲、一处读盘）。
#  34. 模块名本身是完整 token（`Base.Data.Maybe Int` / `P.Sub.T`）：中间段也能 hover/definition；
#      但名字后面的 `.` / 空格不算模块名的一部分（相邻两格不会跳变）。
#  35. documentSymbol 节点带 `detail`（函数 / 类型头 / ctor / field 各自的签名文本）；
#      成员（ctor/field）hover 的 docstring 不被缓冲覆盖清空。
#  36. completion 项带 `documentation`（Markdown docstring，缓冲优先）与 `detail` 签名。
#  37. 符号解析：内建原语（strAt / Int）不落到同名源码符号、hover 给内建签名；Index 候选
#      只认当前文件可见的导出（未 import 的模块 / 模块私有符号 / 原语都不跳）。
#  38. 构造子 / record / 元组 / 列表模式的 binder 类型：按构造子声明、record 字段、被匹配
#      类型分解给出（`Box` 位置参数里的 `v` 是 `Int`，不是 `Box`；as 名拿到被匹配类型）。
#  39. `[lint] exclude` 不影响编辑器内诊断 / codeAction：被 exclude 命中的文件打开后仍有
#      lint 诊断、quick fix 与 fix all（CLI 按目录 lint 仍会跳过它）。
#
# 只依赖 POSIX sh / awk / sed 与传入的 vuna 可执行文件。
set -u

if [ "$#" -lt 1 ]; then
  echo "usage: sh test/corpus/lsp/smoke.sh <path-to-vuna>" >&2
  exit 2
fi

VUNA=$1
# 裸命令名（如 `vuna`）先按 PATH 解析，否则会被下面的 dirname 当成相对路径。
case "$VUNA" in
  */*) ;;
  *) VUNA=$(command -v "$VUNA" 2>/dev/null || echo "$VUNA") ;;
esac
# 相对路径按「调用者当前目录」解析成绝对路径，再切到仓库根
# （保证从仓库根和 test/ 两个目录都能跑）。
case "$VUNA" in
  /*) ;;
  *) VUNA=$(cd "$(dirname "$VUNA")" && pwd)/$(basename "$VUNA") ;;
esac
cd "$(dirname "$0")/../../../../.." || exit 1
repo=$PWD
[ -x "$VUNA" ] || { echo "smoke: 找不到可执行的 vuna: $VUNA" >&2; exit 2; }

# 无 manifest 的临时夹具需要 base 定位；显式给仓库 base（不依赖 exe 相对布局）。
: "${VUNA_BASE:=$repo/packages/base}"
export VUNA_BASE

# 临时包必须落在**任何 vuna.toml 之外**：否则向上找 manifest 会命中仓库根包，
# 夹具的包上下文就悄悄变了。优先 TMPDIR，其次 /tmp。
has_manifest_ancestor() { # dir
  d=$1
  while :; do
    [ -f "$d/vuna.toml" ] && return 0
    [ "$d" = "/" ] && return 1
    d=$(dirname "$d")
  done
}

tmpbase=
for cand in "${TMPDIR:-/tmp}" /tmp; do
  [ -d "$cand" ] || continue
  if ! has_manifest_ancestor "$cand"; then
    tmpbase=$cand
    break
  fi
done
if [ -z "$tmpbase" ]; then
  echo "smoke: 找不到包外的临时目录（TMPDIR 在 workspace 内）" >&2
  exit 2
fi

tmp=$(mktemp -d "$tmpbase/vuna-lsp.XXXXXX") || exit 1
trap 'rm -rf "$tmp"' EXIT INT TERM

pass=0
fail=0

ok() { pass=$((pass + 1)); }

bad() {
  fail=$((fail + 1))
  printf 'FAIL: %s\n' "$1"
}

check_contains() { # name haystack needle
  case "$2" in
    *"$3"*) ok ;;
    *)
      bad "$1"
      printf '  want substring: %s\n' "$3"
      ;;
  esac
}

check_not_contains() { # name haystack needle
  case "$2" in
    *"$3"*)
      bad "$1"
      printf '  unexpected substring: %s\n' "$3"
      ;;
    *) ok ;;
  esac
}

check_eq() { # name expected actual
  if [ "$2" = "$3" ]; then
    ok
  else
    bad "$1"
    printf '  expected: %s\n  actual:   %s\n' "$2" "$3"
  fi
}

# ---------------------------------------------------------------
# 夹具：两模块包（vuna.toml 只有 [package]/[dependencies]，无 version/edition）
#   lib/Dep.vuna    —— data/record/class + depHelper 定义
#   lib/Main.vuna   —— import Dep，使用 depHelper
#   lib/Main2.vuna  —— 只写了一半的引用（completion 用）
#   lib/Linty.vuna  —— 触发 LN_LiteralIfChain
#   lib/sp ace.vuna —— %XX URI 解码
# ---------------------------------------------------------------
pkg="$tmp/fixture"
mkdir -p "$pkg/lib"

cat >"$pkg/vuna.toml" <<TOML
[package]
name = "lsp-fixture"

[dependencies]
vuna-base = "$repo/packages/base"
TOML

cat >"$pkg/lib/Dep.vuna" <<'VUNA'
module Dep where

export depHelper : Int -> Int
depHelper n = n

export data Box a(..) : Type where
  Box : a -> Box a

export record Point(..) where
  px : Int
  py : Int

export class Shape a(..) where
  area : a -> Int
VUNA

cat >"$pkg/lib/Main.vuna" <<'VUNA'
module Main where

import Dep

useDep : Int
useDep = depHelper 41
VUNA

cat >"$pkg/lib/Main2.vuna" <<'VUNA'
module Main2 where

import Dep

other : Int
other = depHe
VUNA

cat >"$pkg/lib/Linty.vuna" <<'VUNA'
module Linty where

nameArity : String -> Int
nameArity name =
  if name == "+" then 2
  else if name == "-" then 2
  else 0
VUNA

cat >"$pkg/lib/sp ace.vuna" <<'VUNA'
module Spaced where

value : Int
value = 1
VUNA

dep_uri="file://$pkg/lib/Dep.vuna"
main_uri="file://$pkg/lib/Main.vuna"
main2_uri="file://$pkg/lib/Main2.vuna"
linty_uri="file://$pkg/lib/Linty.vuna"
spaced_uri="file://$pkg/lib/sp%20ace.vuna"
fmt_uri="file://$tmp/fmt.vuna"
hole_uri="file://$tmp/hole.vuna"

# JSON 文本里的换行必须是**转义序列**（\n 两个字符），不能是真换行。
main_bad='module Main where\n\nimport Dep\n\nuseDep : Int\nuseDep = depHelper \"oops\"\n'
main_good='module Main where\n\nimport Dep\n\nuseDep : Int\nuseDep = depHelper 41\n'

# 构造帧流：每行一个紧凑 JSON。length($0) 在 LC_ALL=C 下按字节计，与协议一致。
cat >"$tmp/in.jsonl" <<JSONL
{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"processId":null,"rootUri":null,"capabilities":{}}}
{"jsonrpc":"2.0","method":"initialized","params":{}}
{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"$main_uri","languageId":"vuna","version":1,"text":"$main_bad"}}}
{"jsonrpc":"2.0","method":"textDocument/didChange","params":{"textDocument":{"uri":"$main_uri","version":2},"contentChanges":[{"text":"$main_good"}]}}
{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"$linty_uri","languageId":"vuna","version":1,"text":"module Linty where\n\nnameArity : String -> Int\nnameArity name =\n  if name == \"+\" then 2\n  else if name == \"-\" then 2\n  else 0\n"}}}
{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"$fmt_uri","languageId":"vuna","version":1,"text":"x:Int\nx = 1\n"}}}
{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"$dep_uri","languageId":"vuna","version":1,"text":"module Dep where\n\nexport depHelper : Int -> Int\ndepHelper n = n\n\nexport data Box a(..) : Type where\n  Box : a -> Box a\n\nexport record Point(..) where\n  px : Int\n  py : Int\n\nexport class Shape a(..) where\n  area : a -> Int\n"}}}
{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"$spaced_uri","languageId":"vuna","version":1,"text":"module Spaced where\n\nvalue : Int\nvalue = 1\n"}}}
{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"$hole_uri","languageId":"vuna","version":1,"text":"id : (a : Type) -> a -> a\nid a x = x\n\nmain : Int\nmain = id _ 7\n"}}}
{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"$main2_uri","languageId":"vuna","version":1,"text":"module Main2 where\n\nimport Dep\n\nother : Int\nother = depHe\n"}}}
{"jsonrpc":"2.0","id":2,"method":"textDocument/hover","params":{"textDocument":{"uri":"$hole_uri"},"position":{"line":4,"character":10}}}
{"jsonrpc":"2.0","id":3,"method":"textDocument/formatting","params":{"textDocument":{"uri":"$fmt_uri"},"options":{"tabSize":2,"insertSpaces":true}}}
{"jsonrpc":"2.0","id":4,"method":"textDocument/documentSymbol","params":{"textDocument":{"uri":"$dep_uri"}}}
{"jsonrpc":"2.0","id":5,"method":"textDocument/definition","params":{"textDocument":{"uri":"$main_uri"},"position":{"line":5,"character":12}}}
{"jsonrpc":"2.0","id":6,"method":"textDocument/references","params":{"textDocument":{"uri":"$dep_uri"},"position":{"line":3,"character":2},"context":{"includeDeclaration":true}}}
{"jsonrpc":"2.0","id":7,"method":"textDocument/completion","params":{"textDocument":{"uri":"$main2_uri"},"position":{"line":5,"character":13}}}
{"jsonrpc":"2.0","id":8,"method":"workspace/symbol","params":{"query":"depHelper"}}
{"jsonrpc":"2.0","id":9,"method":"textDocument/unknownMethod","params":{"textDocument":{"uri":"$main_uri"}}}
{"jsonrpc":"2.0","id":10,"method":"shutdown","params":null}
{"jsonrpc":"2.0","id":11,"method":"textDocument/diagnostic","params":{"textDocument":{"uri":"$linty_uri"}}}
{"jsonrpc":"2.0","method":"exit","params":null}
JSONL

LC_ALL=C awk '{ printf "Content-Length: %d\r\n\r\n%s", length($0), $0 }' "$tmp/in.jsonl" >"$tmp/frames.bin"

if ! "$VUNA" lsp <"$tmp/frames.bin" >"$tmp/out.bin" 2>"$tmp/err.txt"; then
  echo "smoke: \`vuna lsp\` 退出码非 0" >&2
  echo "--- stderr:" >&2
  cat "$tmp/err.txt" >&2
  exit 1
fi

tr -d '\r' <"$tmp/out.bin" >"$tmp/out.txt"
out=$(cat "$tmp/out.txt")
err=$(cat "$tmp/err.txt" 2>/dev/null || true)

# ---- 0) stdout 只能有协议帧 ----
check_not_contains "stdout 无日志混入" "$out" "[vuna-lsp]"
check_not_contains "stdout 无残留 CR" "$out" "$(printf '\r')"
check_contains "stderr 有启动日志" "$err" "[vuna-lsp] starting"

# 帧与帧之间没有换行（协议就是紧挨着写的）。为了逐帧检查，在每个
# `Content-Length:` 前插一个换行，得到「header / 空行 / 正文」三行一帧。
sed 's/Content-Length: /\nContent-Length: /g' "$tmp/out.txt" | sed '1{/^$/d;}' >"$tmp/frames.txt"

frames=$(grep -c '^Content-Length: ' "$tmp/frames.txt" 2>/dev/null || echo 0)
# 服务端实际发出的帧：8 条 publishDiagnostics（didOpen×7 + didChange×1）+
# 10 个响应（initialize/hover/formatting/documentSymbol/definition/references/
# completion/workspace-symbol/未知方法错误/shutdown）= 18。
check_eq "帧数（8 通知 + 10 响应 + 1 pull）" "19" "$frames"

# 每帧正文长度必须与 Content-Length 一致，且 header 与正文之间必须是空行。
if LC_ALL=C awk '
  NR % 3 == 1 {
    if ($1 != "Content-Length:") { printf "BAD header line %d: %s\n", NR, $0; bad = 1 }
    want = $2 + 0
  }
  NR % 3 == 2 { if ($0 != "") { printf "BAD blank line %d: [%s]\n", NR, $0; bad = 1 } }
  NR % 3 == 0 {
    if (length($0) != want) { printf "BAD frame: body=%d header=%d\n", length($0), want; bad = 1 }
    n++
  }
  END { if (n == 0) { print "NOFRAME"; exit 1 } if (bad) exit 1 }
' "$tmp/frames.txt" >"$tmp/frames.check" 2>&1
then
  ok
else
  bad "每帧正文长度 == Content-Length"
  cat "$tmp/frames.check"
fi

# frame_at N：取第 N 帧的正文（1-based）。
frame_at() { sed -n "$((($1 - 1) * 3 + 3))p" "$tmp/frames.txt"; }

# ---- 1) initialize：capabilities 全套 ----
init=$(frame_at 1)
check_contains "initialize 回 id 1" "$init" '"id":1'
check_contains "initialize 声明 textDocumentSync" "$init" '"textDocumentSync"'
check_contains "initialize 声明 Full 同步（change=1）" "$init" '"change":1'
check_contains "initialize 声明 openClose" "$init" '"openClose":true'
check_contains "initialize 声明 hoverProvider" "$init" '"hoverProvider":true'
check_contains "initialize 声明 completionProvider" "$init" '"completionProvider"'
check_contains 'completion triggerCharacters = ["."]' "$init" '"triggerCharacters":["."]'
check_contains "initialize 声明 definitionProvider" "$init" '"definitionProvider":true'
check_contains "initialize 声明 referencesProvider" "$init" '"referencesProvider":true'
check_contains "initialize 声明 renameProvider(prepareProvider)" "$init" '"renameProvider":{"prepareProvider":true}'
check_contains "initialize 声明 documentSymbolProvider" "$init" '"documentSymbolProvider":true'
check_contains "initialize 声明 documentHighlightProvider" "$init" '"documentHighlightProvider":true'
check_contains "initialize 声明 foldingRangeProvider" "$init" '"foldingRangeProvider":true'
check_contains "initialize 声明 semanticTokensProvider(legend+full)" "$init" '"semanticTokensProvider":{"legend":{"tokenTypes":["namespace","type","enumMember","function","method","property","parameter","variable","keyword","number","macro"]'
check_contains "initialize 声明 documentFormattingProvider" "$init" '"documentFormattingProvider":true'
check_contains "initialize 声明 workspaceSymbolProvider" "$init" '"workspaceSymbolProvider":true'
check_contains "initialize 声明 codeActionProvider(codeActionKinds=[quickfix,refactor.rewrite])" "$init" '"codeActionProvider":{"codeActionKinds":["quickfix","refactor.rewrite"]}'
check_contains "initialize 声明 executeCommandProvider(vuna.fixAllLint)" "$init" '"executeCommandProvider":{"commands":["vuna.fixAllLint"]}'
check_contains "initialize 声明 diagnosticProvider(pull)" "$init" '"diagnosticProvider"'

# ---- 2) 含 import 的模块类型错误诊断（不再跳过）+ 0-based 范围 ----
diag_open=$(frame_at 2)
check_contains "didOpen(Main) 推 publishDiagnostics" "$diag_open" '"method":"textDocument/publishDiagnostics"'
check_contains "诊断 uri 是当前文件" "$diag_open" "\"uri\":\"$main_uri\""
check_contains "诊断 severity=1（Error）" "$diag_open" '"severity":1'
check_contains "诊断消息含 type mismatch" "$diag_open" 'type mismatch'
check_contains "诊断 range 行 0-based（line=5）" "$diag_open" '"line":5'
check_not_contains "依赖文件（Dep.vuna）不推诊断" "$diag_open" "\"uri\":\"$dep_uri\""

# ---- 3) didChange 清空诊断 ----
diag_change=$(frame_at 3)
check_contains "didChange 推 version=2" "$diag_change" '"version":2'
check_contains "didChange 清空诊断" "$diag_change" '"diagnostics":[]'

# ---- 4) lint 诊断合并（severity 2，code = LN_ 规则码）----
diag_lint=$(frame_at 4)
check_contains "lint 推 publishDiagnostics" "$diag_lint" "\"uri\":\"$linty_uri\""
check_contains "lint 带 LN_LiteralIfChain 规则码" "$diag_lint" 'LN_LiteralIfChain'
check_contains "lint severity=2（Warning）" "$diag_lint" '"severity":2'

# ---- 5) formatting：全文 TextEdit ----
fmt_frame=$(frame_at 11)
check_contains "formatting 回 id 3" "$fmt_frame" '"id":3'
check_contains "formatting 返回 TextEdit（newText）" "$fmt_frame" '"newText"'
check_contains "formatting 输出规范化 x : Int" "$fmt_frame" 'x : Int'

# ---- 6) documentSymbol：AST 声明树（data/record/class 子节点）----
sym_frame=$(frame_at 12)
check_contains "documentSymbol 回 id 4" "$sym_frame" '"id":4'
check_contains "documentSymbol 含函数 depHelper" "$sym_frame" '"name":"depHelper"'
check_contains "documentSymbol 含构造子 Box" "$sym_frame" '"name":"Box"'
check_contains "documentSymbol 含 record Point" "$sym_frame" '"name":"Point"'
check_contains "documentSymbol 含 class Shape" "$sym_frame" '"name":"Shape"'
check_contains "documentSymbol 含 record 字段 px" "$sym_frame" '"name":"px"'
check_contains "documentSymbol 含 class 方法 area" "$sym_frame" '"name":"area"'
check_contains "documentSymbol 有 children 子树" "$sym_frame" '"children"'

# ---- 7) definition：光标 depHelper → Dep.vuna 定义 ----
def_frame=$(frame_at 13)
check_contains "definition 回 id 5" "$def_frame" '"id":5'
check_contains "definition 指向 Dep.vuna" "$def_frame" "\"uri\":\"$dep_uri\""
check_contains "definition 是 Location 数组" "$def_frame" '"result":[{'

# ---- 8) references：定义位置 + Main 里的引用位置 ----
refs_frame=$(frame_at 14)
check_contains "references 回 id 6" "$refs_frame" '"id":6'
check_contains "references 含定义文件 Dep.vuna" "$refs_frame" "\"uri\":\"$dep_uri\""
check_contains "references 含引用文件 Main.vuna" "$refs_frame" "\"uri\":\"$main_uri\""

# ---- 9) completion：索引符号 depHelper ----
comp_frame=$(frame_at 15)
check_contains "completion 回 id 7" "$comp_frame" '"id":7'
check_contains "completion 含 depHelper" "$comp_frame" 'depHelper'
check_contains "completion 是 CompletionItem 数组" "$comp_frame" '"label"'
check_contains "completion 带 kind" "$comp_frame" '"kind"'

# ---- 10) workspace/symbol ----
ws_frame=$(frame_at 16)
check_contains "workspace/symbol 回 id 8" "$ws_frame" '"id":8'
check_contains "workspace/symbol 含 depHelper" "$ws_frame" '"name":"depHelper"'
check_contains "workspace/symbol 带 location" "$ws_frame" '"location"'

# ---- 11) %XX URI 解码：带空格的路径不崩溃，诊断归位（空）----
diag_spaced=$(frame_at 7)
check_contains "spaced uri 推 publishDiagnostics" "$diag_spaced" "\"uri\":\"$spaced_uri\""
check_contains "spaced uri 诊断为空（解码成功）" "$diag_spaced" '"diagnostics":[]'

# ---- 12) hover（第 10 帧）----
hover=$(frame_at 10)
check_contains "hover 回 id 2" "$hover" '"id":2'
check_contains "hover 返回 contents" "$hover" '"contents"'
check_contains "hover 给出目标类型 Type" "$hover" 'Type'
check_contains "hover 标出洞的范围" "$hover" '"range"'

# ---- 13) 未知方法 → method not found ----
unknown=$(frame_at 17)
check_contains "未知方法回 id 9" "$unknown" '"id":9'
check_contains "未知方法有 error 对象" "$unknown" '"error"'
check_contains "未知方法错误码 -32601" "$unknown" '-32601'

# ---- 14) shutdown ----
shutdown_frame=$(frame_at 18)
check_contains "shutdown 返回 result:null" "$shutdown_frame" '"result":null'
check_contains "shutdown 响应 id 10" "$shutdown_frame" '"id":10'

# ---- 14b) pull diagnostics（LSP 3.17）：full report，与 push 同源 ----
pull_frame=$(frame_at 19)
check_contains "pull 回 id 11" "$pull_frame" '"id":11'
check_contains "pull kind=full" "$pull_frame" '"kind":"full"'
check_contains "pull items 带诊断 code" "$pull_frame" '"code":"LN_LiteralIfChain"'
check_contains "pull 带 0-based range" "$pull_frame" '"range":{"start":{"line":'

# ---- 15) 帧分隔符兼容：只用 LF（`\n\n`）的 header 也必须能解析 ----
# 规范写的是 `\r\n`，但部分客户端/手写测试用纯 `\n`。回归点：空行在行式读入
# 下与 EOF 长得一样，容易被误判成输入结束。
{
  printf 'Content-Length: 75\n\n{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  printf 'Content-Length: 44\r\n\r\n{"jsonrpc":"2.0","id":2,"method":"shutdown"}'
  printf 'Content-Length: 47\r\n\r\n{"jsonrpc":"2.0","method":"exit","params":null}'
} >"$tmp/lf.bin"
lf_out=$("$VUNA" lsp <"$tmp/lf.bin" 2>/dev/null | tr -d '\r')
check_contains "LF-only header 能解析出 initialize" "$lf_out" '"id":1'
check_contains "LF-only 之后能继续读 CRLF 帧" "$lf_out" '"id":2'

# ---- 16) 非 file URI（untitled:）不崩溃：走 cwd 上下文，正常回 shutdown ----
{
  printf '%s\n' '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  printf '%s\n' '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"untitled:Untitled-1","languageId":"vuna","version":1,"text":"main : Int\nmain = 1\n"}}}'
  printf '%s\n' '{"jsonrpc":"2.0","id":2,"method":"shutdown","params":null}'
  printf '%s\n' '{"jsonrpc":"2.0","method":"exit","params":null}'
} | LC_ALL=C awk '{ printf "Content-Length: %d\r\n\r\n%s", length($0), $0 }' >"$tmp/untitled.bin"
"$VUNA" lsp <"$tmp/untitled.bin" >"$tmp/untitled.out" 2>/dev/null
untitled_code=$?
untitled_out=$(tr -d '\r' <"$tmp/untitled.out")
check_eq "untitled: URI 退出码 0" "0" "$untitled_code"
check_contains "untitled: URI 推 publishDiagnostics" "$untitled_out" '"method":"textDocument/publishDiagnostics"'
check_contains "untitled: URI 原样回传" "$untitled_out" '"uri":"untitled:Untitled-1"'
check_contains "untitled: URI 之后仍能 shutdown" "$untitled_out" '"id":2'

# ---- 17) 退出码 ----
# LSP 约定：收到 shutdown 再 exit 退 0；EOF/未 shutdown 就退出算异常，退 1。
# 退出码只看协议状态：flushLogs 的写入字节数不参与。
{
  printf 'Content-Length: 44\r\n\r\n{"jsonrpc":"2.0","id":1,"method":"shutdown"}'
  printf 'Content-Length: 47\r\n\r\n{"jsonrpc":"2.0","method":"exit","params":null}'
} >"$tmp/ok.bin"
"$VUNA" lsp <"$tmp/ok.bin" >/dev/null 2>&1
check_eq "shutdown→exit 退出码 0" "0" "$?"

"$VUNA" lsp </dev/null >/dev/null 2>&1
check_eq "空 stdin 退出码 1" "1" "$?"

printf 'Content-Length: 44\r\n\r\n{"jsonrpc":"2.0","id":1,"method":"shutdown"}' >"$tmp/eof.bin"
"$VUNA" lsp <"$tmp/eof.bin" >/dev/null 2>&1
check_eq "收到 shutdown 但无 exit（EOF）退出码 1" "1" "$?"

# ---- 17b) 启动参数面：`--stdio` 空操作、未知 flag 只写 stderr ----
# LSP 客户端惯例会追加 `--stdio`（vscode-languageclient 的 Executable + transport=stdio
# 就无条件加），服务端必须把它当空操作，不能按普通未知 flag 退 2。
"$VUNA" lsp --stdio <"$tmp/ok.bin" >"$tmp/stdio.out" 2>"$tmp/stdio.err"
check_eq "--stdio 空操作退出码 0" "0" "$?"
check_contains "--stdio 空操作仍回 shutdown" "$(tr -d '\r' <"$tmp/stdio.out")" '"id":1,"result":null'

"$VUNA" lsp --bogus </dev/null >"$tmp/bogus.out" 2>"$tmp/bogus.err"
check_eq "未知 flag 退出码 2" "2" "$?"
check_eq "未知 flag 不写 stdout（协议通道）" "" "$(cat "$tmp/bogus.out")"
check_contains "未知 flag 写 stderr" "$(cat "$tmp/bogus.err")" "unknown flag"

# stderr 是管道（客户端接管、不是重定向到文件）时日志也要写出来：
# `fsWriteFile "/dev/stderr"` 的原子写在这里会失败，客户端面板就只剩空白。
pipe_err=$({ "$VUNA" lsp </dev/null; } 2>&1 >/dev/null)
check_contains "stderr 是管道时仍写出启动日志" "$pipe_err" "[vuna-lsp] starting"

# ---- 18) 交互式帧读取：body 后没有换行、客户端等响应时也必须立刻处理 ----
# 读取层按 Content-Length 读满整个 body：标准 LSP 帧的 body **不带换行**，按行读会让
# initialize 的响应等下一帧写入才出现（客户端在等响应，不会再写 → 永久挂起）。
# 这里只写 initialize，延迟 6s 才写 shutdown/exit，要求在 4s 内看到 initialize 响应。
#
# 注意：这条流水线不能用 `awk` 生成帧——awk 的 stdout 是块缓冲，帧会等到 awk 退出
# （6s 后）才到达服务器，测试就失去意义。用 shell 的 printf 直接写，立即可见。
# 帧长度按**字节**算：`${#1}` 在多字节 locale 下是字符数，夹具里出现中文 docstring
# 时会让 Content-Length 偏小、帧被判 malformed（LSP 协议的长度是字节）。
frame_line() { body=$1; n=$(printf '%s' "$body" | LC_ALL=C wc -c); LC_ALL=C printf 'Content-Length: %d\r\n\r\n%s' "$n" "$body"; }
{
  frame_line '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  sleep 6
  frame_line '{"jsonrpc":"2.0","id":2,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/interactive.out" 2>/dev/null &
interactive_pid=$!
interactive_ok=0
i=0
while [ "$i" -lt 4 ]; do
  if grep -q '"id":1,"result"' "$tmp/interactive.out" 2>/dev/null; then
    interactive_ok=1
    break
  fi
  sleep 1
  i=$((i + 1))
done
check_eq "交互式 initialize 在下一帧之前已响应（body 无换行）" "1" "$interactive_ok"
wait "$interactive_pid"
check_eq "交互式会话退出码 0" "0" "$?"

# ---- 19) 符号 hover：返回签名，且 range 落在**光标 token**（不是定义位置）----
# range 指向符号定义处会让客户端把使用点的 hover 当成失效而收起。
# 这里故意 hover 在**使用点**（第 6 行 useIt = depHelper 1），定义在第 3 行；
# range 必须是光标 token（line 6, char 8..17），不能是定义位置。
{
  printf '%s\n' '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  printf '%s\n' '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$dep_uri"'","languageId":"vuna","version":1,"text":"module Dep where\n\nexport depHelper : Int -> Int\ndepHelper n = n\n\nuseIt : Int\nuseIt = depHelper 1\n"}}}'
  printf '%s\n' '{"jsonrpc":"2.0","id":2,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$dep_uri"'"},"position":{"line":6,"character":10}}}'
  printf '%s\n' '{"jsonrpc":"2.0","id":3,"method":"shutdown","params":null}'
  printf '%s\n' '{"jsonrpc":"2.0","method":"exit","params":null}'
} | LC_ALL=C awk '{ printf "Content-Length: %d\r\n\r\n%s", length($0), $0 }' >"$tmp/symhover.bin"
"$VUNA" lsp <"$tmp/symhover.bin" >"$tmp/symhover.out" 2>/dev/null
symhover_out=$(tr -d '\r' <"$tmp/symhover.out")
check_contains "符号 hover 回 id 2" "$symhover_out" '"id":2'
check_contains "符号 hover 带签名" "$symhover_out" 'Int -> Int'
check_contains "hover range 落在光标 token（line 6, char 8..17）" "$symhover_out" \
  '"range":{"start":{"line":6,"character":8},"end":{"line":6,"character":17}}'


# ---- 20) docstring hover：只显示 `-- |`，普通注释不显示，多行保留 ----
mkdir -p "$tmp/docws/lib"
printf '[package]\nname = "docws"\n' >"$tmp/docws/vuna.toml"
cat >"$tmp/docws/lib/Doc.vuna" <<'VEOF'
module Doc where

-- | Helper docs.
-- | second line.
export depHelper : Int -> Int
depHelper n = n

-- ordinary note
other : Int
other = 2

useIt : Int
useIt = depHelper 1
VEOF
doc_uri="file://$tmp/docws/lib/Doc.vuna"
doc_open='{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$doc_uri"'","languageId":"vuna","version":1,"text":"module Doc where\n\n-- | Helper docs.\n-- | second line.\nexport depHelper : Int -> Int\ndepHelper n = n\n\n-- ordinary note\nother : Int\nother = 2\n\nuseIt : Int\nuseIt = depHelper 1\n"}}}'
{
  frame_line '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  frame_line "$doc_open"
  frame_line '{"jsonrpc":"2.0","id":2,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$doc_uri"'"},"position":{"line":12,"character":10}}}'
  frame_line '{"jsonrpc":"2.0","id":3,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/dochover.out" 2>/dev/null
dochover_out=$(tr -d '\r' <"$tmp/dochover.out")
check_contains "doc hover 回 id 2" "$dochover_out" '"id":2'
check_contains "doc hover 显示 docstring" "$dochover_out" "Helper docs"
check_contains "doc hover 保留多行" "$dochover_out" "second line"
check_not_contains "doc hover 不含普通注释" "$dochover_out" "ordinary note"

# ---- 21) codeAction：lint quick fix（fix all 走 Command 形式）----
# Linty.vuna 的 literal-if-chain：Edit 行范围 1-based 4..7（整行替换；if 分派直接提升成 clause）。
# 请求 range 用 LSP 的 0-based 4..6，与 Edit 相交 → 1 条单条 quickfix + 1 条 fix all
# （`Command`，不带内嵌 edit）。断言 0-based 整行替换 range = (3,0)..(7,0)
# （末端是下一行行首，不吞第 8 行）。
ca_open='{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$linty_uri"'","languageId":"vuna","version":1,"text":"module Linty where\n\nnameArity : String -> Int\nnameArity name =\n  if name == \"+\" then 2\n  else if name == \"-\" then 2\n  else 0\n"}}}'
ca_req='{"jsonrpc":"2.0","id":2,"method":"textDocument/codeAction","params":{"textDocument":{"uri":"'"$linty_uri"'"},"range":{"start":{"line":4,"character":0},"end":{"line":6,"character":0}},"context":{"diagnostics":[]}}}'
ca_only='{"jsonrpc":"2.0","id":3,"method":"textDocument/codeAction","params":{"textDocument":{"uri":"'"$linty_uri"'"},"range":{"start":{"line":4,"character":0},"end":{"line":6,"character":0}},"context":{"diagnostics":[],"only":["source.organizeImports"]}}}'
ca_outside='{"jsonrpc":"2.0","id":4,"method":"textDocument/codeAction","params":{"textDocument":{"uri":"'"$linty_uri"'"},"range":{"start":{"line":0,"character":0},"end":{"line":0,"character":0}},"context":{"diagnostics":[]}}}'
{
  frame_line '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  frame_line "$ca_open"
  frame_line "$ca_req"
  frame_line "$ca_only"
  frame_line "$ca_outside"
  frame_line '{"jsonrpc":"2.0","id":5,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/codeaction.out" 2>/dev/null
ca_code=$?
ca_out=$(tr -d '\r' <"$tmp/codeaction.out")
check_eq "codeAction 会话退出码 0" "0" "$ca_code"
check_contains "codeAction 回 id 2" "$ca_out" '"id":2'
check_contains "codeAction kind=quickfix" "$ca_out" '"kind":"quickfix"'
check_contains "codeAction title 带规则短名" "$ca_out" '"title":"fix: literal-if-chain"'
# 内嵌诊断是完整诊断（与 publishDiagnostics 同一条 JSON：
# range / severity / source / code / message），客户端可按 code 关联。
check_contains "codeAction 内嵌诊断带 0-based range" "$ca_out" '"diagnostics":[{"range":'
check_contains "codeAction 内嵌诊断带 severity/source/code/message" "$ca_out" \
  '"severity":2,"source":"vuna","code":"LN_LiteralIfChain","message":"if dispatch on'
check_contains "codeAction 编辑按 uri 分组" "$ca_out" '"changes":{"'"$linty_uri"'":[{'
check_contains "codeAction 是 0-based 整行替换 range（3..7）" "$ca_out" \
  '"range":{"start":{"line":3,"character":0},"end":{"line":7,"character":0}}'
check_contains "codeAction newText 提升为 clause" "$ca_out" 'nameArity \"+\" = 2'
check_contains "codeAction 含全文档 fix all" "$ca_out" '"title":"fix all lint findings"'
check_contains "fix all 走 Command 形式（无内嵌 edit）" "$ca_out" \
  '"command":{"title":"fix all lint findings","command":"vuna.fixAllLint"'
check_contains "context.only 不含 quickfix → 空数组" "$ca_out" '"id":3,"result":[]'
check_contains "range 无相交可修复 finding → 空数组" "$ca_out" '"id":4,"result":[]'

# ---- 22) 传输层边界：坏 JSON 帧丢弃后会话继续（`Vuna.Json.Server` 的 warn 路径）----
{
  printf 'Content-Length: 3\r\n\r\n{xx'
  frame_line '{"jsonrpc":"2.0","id":1,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/badjson.out" 2>"$tmp/badjson.err"
check_eq "坏 JSON 帧后 shutdown/exit 退出码 0" "0" "$?"
check_contains "坏 JSON 帧后仍回 shutdown 响应" "$(tr -d '\r' <"$tmp/badjson.out")" '"id":1,"result":null'
check_contains "坏 JSON 帧写 stderr 日志" "$(cat "$tmp/badjson.err")" "malformed frame"

# ---- 23) 传输层边界：无 Content-Length 的 header 丢弃后继续 ----
{
  printf 'X-Ignored: 1\r\n\r\n'
  frame_line '{"jsonrpc":"2.0","id":1,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >/dev/null 2>"$tmp/nolen.err"
check_eq "无 Content-Length 帧后退出码 0" "0" "$?"
check_contains "无 Content-Length 写 stderr 日志" "$(cat "$tmp/nolen.err")" "without Content-Length"

# ---- 24) 传输层边界：声明长度超过 16 MiB → 立即退 1（不尝试分配/等待 body）----
printf 'Content-Length: 20000000\r\n\r\n' | "$VUNA" lsp >/dev/null 2>"$tmp/big.err"
check_eq "超大帧声明退出码 1" "1" "$?"
check_contains "超大帧声明写 stderr 日志" "$(cat "$tmp/big.err")" "frame too large"

# ---- 25) 传输层边界：body 不足就 EOF → 非正常断开退 1 ----
printf 'Content-Length: 100\r\n\r\nshort' | "$VUNA" lsp >/dev/null 2>/dev/null
check_eq "半帧 EOF 退出码 1" "1" "$?"

# ---- 26) 模块名 hover：import / 导出项 `module B` / 模块头 + 模块 docstring ----
# 模块 docstring 写在 `module` 头之前（`-- | ...`），docstring 任一行都应出现在 hover 里。
mkdir -p "$tmp/modws/lib"
printf '[package]\nname = "modws"\n\n[dependencies]\nvuna-base = "%s/packages/base"\n' "$repo" >"$tmp/modws/vuna.toml"
cat >"$tmp/modws/lib/ModDoc.vuna" <<'VEOF'
-- | ModDoc module docs.
-- | second line.
module ModDoc where

export helper2 : Int -> Int
helper2 n = n
VEOF
cat >"$tmp/modws/lib/Reexp.vuna" <<'VEOF'
module Reexp where

export module ModDoc
export useIt : Int
useIt = helper2 7
VEOF
moddoc_uri="file://$tmp/modws/lib/ModDoc.vuna"
reexp_uri="file://$tmp/modws/lib/Reexp.vuna"
reexp_text='module Reexp where\n\nexport module ModDoc\nexport useIt : Int\nuseIt = helper2 7\n'
{
  frame_line '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$reexp_uri"'","languageId":"vuna","version":1,"text":"'"$reexp_text"'"}}}'
  frame_line '{"jsonrpc":"2.0","id":2,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$reexp_uri"'"},"position":{"line":2,"character":16}}}'
  frame_line '{"jsonrpc":"2.0","id":3,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$reexp_uri"'"},"position":{"line":2,"character":16}}}'
  frame_line '{"jsonrpc":"2.0","id":4,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$reexp_uri"'"},"position":{"line":0,"character":8}}}'
  frame_line '{"jsonrpc":"2.0","id":5,"method":"textDocument/definition","params":{"textDocument":{"uri":"'"$reexp_uri"'"},"position":{"line":2,"character":16}}}'
  frame_line '{"jsonrpc":"2.0","id":6,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/modhover.out" 2>/dev/null
mod_out=$(tr -d '\r' <"$tmp/modhover.out")
check_contains "import 模块名 hover 回 id 2" "$mod_out" '"id":2'
check_contains "import 模块名 hover 出模块全名" "$mod_out" 'module ModDoc'
check_contains "模块 hover 带模块 docstring" "$mod_out" 'ModDoc module docs'
check_contains "模块 hover 保留多行 docstring" "$mod_out" 'second line'
check_contains "导出项 module B hover 回 id 3" "$mod_out" '"id":3'
check_contains "导出项 module B hover 出模块全名" "$mod_out" 'module ModDoc'
check_contains "模块头自身 hover 回 id 4" "$mod_out" '"id":4'
check_contains "模块头自身 hover 出模块名" "$mod_out" 'module Reexp'
check_contains "模块 definition 回 id 5" "$mod_out" '"id":5'
check_contains "模块 definition 跳到 ModDoc.vuna" "$mod_out" '/ModDoc.vuna'
check_contains "模块 definition 指向 module 头名字" "$mod_out" \
  '"range":{"start":{"line":2,"character":7},"end":{"line":2,"character":13}}'

# ---- 27) 局部绑定：hover（语法级类型/值）与 definition（binder 位置）----
mkdir -p "$tmp/localws/lib"
printf '[package]\nname = "localws"\n\n[dependencies]\nvuna-base = "%s/packages/base"\n' "$repo" >"$tmp/localws/vuna.toml"
cat >"$tmp/localws/lib/Local.vuna" <<'VEOF'
module Local where

twice : Int -> Int
twice n = n + n

addBoth : Int -> Int -> Int
addBoth = \x, y => x + y

shadowing : Int -> Int
shadowing n =
  let n = n + 1
  in n

compute : Int
compute =
  let base = 10
  in twice (base + 1)
VEOF
local_uri="file://$tmp/localws/lib/Local.vuna"
local_text='module Local where\n\ntwice : Int -> Int\ntwice n = n + n\n\naddBoth : Int -> Int -> Int\naddBoth = \\x, y => x + y\n\nshadowing : Int -> Int\nshadowing n =\n  let n = n + 1\n  in n\n\ncompute : Int\ncompute =\n  let base = 10\n  in twice (base + 1)\n'
{
  frame_line '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$local_uri"'","languageId":"vuna","version":1,"text":"'"$local_text"'"}}}'
  frame_line '{"jsonrpc":"2.0","id":2,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$local_uri"'"},"position":{"line":3,"character":10}}}'
  frame_line '{"jsonrpc":"2.0","id":3,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$local_uri"'"},"position":{"line":6,"character":19}}}'
  frame_line '{"jsonrpc":"2.0","id":4,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$local_uri"'"},"position":{"line":16,"character":12}}}'
  frame_line '{"jsonrpc":"2.0","id":5,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$local_uri"'"},"position":{"line":16,"character":7}}}'
  frame_line '{"jsonrpc":"2.0","id":6,"method":"textDocument/definition","params":{"textDocument":{"uri":"'"$local_uri"'"},"position":{"line":3,"character":10}}}'
  frame_line '{"jsonrpc":"2.0","id":7,"method":"textDocument/definition","params":{"textDocument":{"uri":"'"$local_uri"'"},"position":{"line":16,"character":12}}}'
  frame_line '{"jsonrpc":"2.0","id":8,"method":"textDocument/definition","params":{"textDocument":{"uri":"'"$local_uri"'"},"position":{"line":6,"character":19}}}'
  frame_line '{"jsonrpc":"2.0","id":9,"method":"textDocument/definition","params":{"textDocument":{"uri":"'"$local_uri"'"},"position":{"line":11,"character":5}}}'
  frame_line '{"jsonrpc":"2.0","id":10,"method":"textDocument/definition","params":{"textDocument":{"uri":"'"$local_uri"'"},"position":{"line":10,"character":10}}}'
  frame_line '{"jsonrpc":"2.0","id":11,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/localhover.out" 2>/dev/null
local_out=$(tr -d '\r' <"$tmp/localhover.out")
check_contains "局部 hover 回 id 2" "$local_out" '"id":2'
check_contains "参数 hover 给语法类型" "$local_out" 'n : Int'
check_contains "参数 hover 标种类" "$local_out" 'local binding (parameter)'
check_contains "λ 参数 hover 标种类" "$local_out" 'local binding (lambda)'
check_contains "let 绑定 hover 给值" "$local_out" 'base = 10'
check_contains "let 绑定 hover 标种类" "$local_out" 'local binding (let)'
check_contains "顶层符号 hover 仍走 Index" "$local_out" 'Int -> Int'
check_contains "参数 definition 回 id 6" "$local_out" '"id":6'
check_contains "参数 definition 指向参数 n" "$local_out" \
  '"range":{"start":{"line":3,"character":6},"end":{"line":3,"character":7}}'
check_contains "let definition 指向 let binder" "$local_out" \
  '"range":{"start":{"line":15,"character":6},"end":{"line":15,"character":10}}'
check_contains "λ definition 指向 λ 参数" "$local_out" \
  '"range":{"start":{"line":6,"character":11},"end":{"line":6,"character":12}}'
check_contains "遮蔽：body n 指向 let binder" "$local_out" \
  '"id":9,"result":[{"uri":"file://'"$tmp"'/localws/lib/Local.vuna","range":{"start":{"line":10,"character":6}'
check_contains "遮蔽：值 n 指向函数参数" "$local_out" \
  '"id":10,"result":[{"uri":"file://'"$tmp"'/localws/lib/Local.vuna","range":{"start":{"line":9,"character":10}'

# ---- 33) Pi / 类型级 binder hover：顶层签名里的 `(f : A) -> B` binder 返回 domain 类型 ----
# Pi 类型住在签名里：hover 局部绑定必须连签名类型表达式一起 walk（`findDeclBind` 先把 `DSig`
# 的完整签名 `declSigType` 喂给 `walkExpr`——不能用 `arrowDomains`，后者丢 binder 名），`EPi`
# 分支按 `piNamePos` 命中 binder 名、类型取 domain。这里 hover 签名 binder 本体 + 带 `where` 的签名。
mkdir -p "$tmp/piws/lib"
printf '[package]\nname = "piws"\n\n[dependencies]\nvuna-base = "%s/packages/base"\n' "$repo" >"$tmp/piws/vuna.toml"
cat >"$tmp/piws/lib/PiTest.vuna" <<'VEOF'
module PiTest where

apply : (f : Int -> Int) -> Int
apply f = f 0

apply2 : (fn : Int -> Int) -> Int
apply2 fn = fn 0
  where zero = 0
VEOF
pi_uri="file://$tmp/piws/lib/PiTest.vuna"
pi_text='module PiTest where\n\napply : (f : Int -> Int) -> Int\napply f = f 0\n\napply2 : (fn : Int -> Int) -> Int\napply2 fn = fn 0\n  where zero = 0\n'
{
  frame_line '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$pi_uri"'","languageId":"vuna","version":1,"text":"'"$pi_text"'"}}}'
  # line2 char9 = `apply` 签名 `(f : Int -> Int)` 的 binder `f`（单字符名，紧跟 `(`）
  frame_line '{"jsonrpc":"2.0","id":2,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$pi_uri"'"},"position":{"line":2,"character":9}}}'
  # line5 char10 = `apply2`（带 where）签名 binder `fn`（两字符名，起点在 `(` 后一位）
  frame_line '{"jsonrpc":"2.0","id":3,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$pi_uri"'"},"position":{"line":5,"character":10}}}'
  frame_line '{"jsonrpc":"2.0","id":9,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/pihover.out" 2>/dev/null
pi_out=$(tr -d '\r' <"$tmp/pihover.out")
check_contains "Pi binder hover 回 id 2" "$pi_out" '"id":2'
check_contains "Pi binder hover 给 domain 类型" "$pi_out" 'f : Int -> Int'
check_contains "Pi binder hover 标种类" "$pi_out" 'local binding (Pi)'
check_contains "Pi binder hover range 落在 binder f" "$pi_out" \
  '"range":{"start":{"line":2,"character":9},"end":{"line":2,"character":10}}'
check_contains "带 where 的签名 Pi binder hover（fn）" "$pi_out" 'fn : Int -> Int'

# ---- 28) 洞：未解 `_` 的目标+上下文；命名洞 `?name` 的名字/目标/上下文 ----
mkdir -p "$tmp/holews/lib"
printf '[package]\nname = "holews"\n\n[dependencies]\nvuna-base = "%s/packages/base"\n' "$repo" >"$tmp/holews/vuna.toml"
cat >"$tmp/holews/lib/Holes.vuna" <<'VEOF'
module Holes where

g : Int -> Int
g n =
  let m = n + 1
  in _
VEOF
cat >"$tmp/holews/lib/Named.vuna" <<'VEOF'
module Named where

g : Int -> Int
g n =
  let m = n + 1
  in ?goal
VEOF
holes_uri="file://$tmp/holews/lib/Holes.vuna"
named_uri="file://$tmp/holews/lib/Named.vuna"
holes_text='module Holes where\n\ng : Int -> Int\ng n =\n  let m = n + 1\n  in _\n'
named_text='module Named where\n\ng : Int -> Int\ng n =\n  let m = n + 1\n  in ?goal\n'
{
  frame_line '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$holes_uri"'","languageId":"vuna","version":1,"text":"'"$holes_text"'"}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$named_uri"'","languageId":"vuna","version":1,"text":"'"$named_text"'"}}}'
  frame_line '{"jsonrpc":"2.0","id":2,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$holes_uri"'"},"position":{"line":5,"character":5}}}'
  frame_line '{"jsonrpc":"2.0","id":3,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$named_uri"'"},"position":{"line":5,"character":8}}}'
  frame_line '{"jsonrpc":"2.0","id":4,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/holehover.out" 2>/dev/null
hole_out=$(tr -d '\r' <"$tmp/holehover.out")
check_contains "未解 _ 洞 hover 回 id 2" "$hole_out" '"id":2'
check_contains "未解 _ 洞 hover 给目标类型" "$hole_out" 'Int'
check_contains "未解 _ 洞 hover 给上下文标题" "$hole_out" 'Context:'
check_contains "未解 _ 洞 hover 列出 let 绑定 m" "$hole_out" '`m` : Int'
check_contains "未解 _ 洞 hover 列出参数 n" "$hole_out" '`n` : Int'
check_contains "命名洞 hover 回 id 3" "$hole_out" '"id":3'
check_contains "命名洞 hover 显示 ?goal : 目标" "$hole_out" '?goal : Int'
check_contains "命名洞 hover 给上下文" "$hole_out" '`m` : Int'
check_contains "命名洞 range 覆盖整个 ?goal" "$hole_out" \
  '"range":{"start":{"line":5,"character":5},"end":{"line":5,"character":10}}'

# ---- 29) rename：顶层函数 / 局部绑定（遮蔽）/ 记录字段 / prepareRename / 拒绝 ----
# 夹具覆盖三条路径：
#   - topFn：签名行 + 定义子句 + 使用点（顶层函数，同一文件）；
#   - shadow n：参数改名时只动参数 binder 与 let 值里的 n，**不碰** let binder / body n；
#   - Point.px：字段声明 + `p.px` 字段访问 + 记录字面量标签。
# 另验证 prepareRename（顶层 / 局部）、关键字与 base 标准库（Int）改名回 null。
mkdir -p "$tmp/renamews/lib"
printf '[package]\nname = "renamews"\n\n[dependencies]\nvuna-base = "%s/packages/base"\n' "$repo" >"$tmp/renamews/vuna.toml"
cat >"$tmp/renamews/lib/Rename.vuna" <<'VEOF'
module Rename where

topFn : Int -> Int
topFn n = n + 1

useTop : Int
useTop = topFn 1

shadow : Int -> Int
shadow n =
  let n = n + 1
  in n

export record Point(..) where
  px : Int
  py : Int

moveX : Point -> Int
moveX p = p.px

mk : Int -> Point
mk v = Point { px = v, py = 0 }
VEOF
rename_uri="file://$tmp/renamews/lib/Rename.vuna"
rename_text='module Rename where\n\ntopFn : Int -> Int\ntopFn n = n + 1\n\nuseTop : Int\nuseTop = topFn 1\n\nshadow : Int -> Int\nshadow n =\n  let n = n + 1\n  in n\n\nexport record Point(..) where\n  px : Int\n  py : Int\n\nmoveX : Point -> Int\nmoveX p = p.px\n\nmk : Int -> Point\nmk v = Point { px = v, py = 0 }\n'
{
  frame_line '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$rename_uri"'","languageId":"vuna","version":1,"text":"'"$rename_text"'"}}}'
  frame_line '{"jsonrpc":"2.0","id":2,"method":"textDocument/rename","params":{"textDocument":{"uri":"'"$rename_uri"'"},"position":{"line":2,"character":0},"newName":"renamedTop"}}'
  frame_line '{"jsonrpc":"2.0","id":3,"method":"textDocument/rename","params":{"textDocument":{"uri":"'"$rename_uri"'"},"position":{"line":9,"character":7},"newName":"m"}}'
  frame_line '{"jsonrpc":"2.0","id":4,"method":"textDocument/rename","params":{"textDocument":{"uri":"'"$rename_uri"'"},"position":{"line":14,"character":2},"newName":"xcoord"}}'
  frame_line '{"jsonrpc":"2.0","id":5,"method":"textDocument/prepareRename","params":{"textDocument":{"uri":"'"$rename_uri"'"},"position":{"line":2,"character":0}}}'
  frame_line '{"jsonrpc":"2.0","id":6,"method":"textDocument/rename","params":{"textDocument":{"uri":"'"$rename_uri"'"},"position":{"line":0,"character":16},"newName":"x"}}'
  frame_line '{"jsonrpc":"2.0","id":7,"method":"textDocument/rename","params":{"textDocument":{"uri":"'"$rename_uri"'"},"position":{"line":2,"character":8},"newName":"x"}}'
  frame_line '{"jsonrpc":"2.0","id":8,"method":"textDocument/prepareRename","params":{"textDocument":{"uri":"'"$rename_uri"'"},"position":{"line":9,"character":7}}}'
  frame_line '{"jsonrpc":"2.0","id":9,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/rename.out" 2>/dev/null
rename_code=$?
rename_out=$(tr -d '\r' <"$tmp/rename.out")
check_eq "rename 会话退出码 0" "0" "$rename_code"
check_contains "rename 回 id 2" "$rename_out" '"id":2'
check_contains "rename 结果是 WorkspaceEdit（changes 按 uri 分组）" "$rename_out" \
  '"result":{"changes":{"'"$rename_uri"'":[{'
check_contains "顶层函数 rename：签名行" "$rename_out" \
  '{"range":{"start":{"line":2,"character":0},"end":{"line":2,"character":5}},"newText":"renamedTop"}'
check_contains "顶层函数 rename：定义子句" "$rename_out" \
  '{"range":{"start":{"line":3,"character":0},"end":{"line":3,"character":5}},"newText":"renamedTop"}'
check_contains "顶层函数 rename：使用点" "$rename_out" \
  '{"range":{"start":{"line":6,"character":9},"end":{"line":6,"character":14}},"newText":"renamedTop"}'
top_edits=$(printf '%s' "$rename_out" | grep -o '"newText":"renamedTop"' | wc -l | tr -d ' ')
check_eq "顶层函数 rename 恰好 3 条 TextEdit" "3" "$top_edits"
check_contains "局部 rename 回 id 3" "$rename_out" '"id":3'
check_contains "局部 rename：参数 binder" "$rename_out" \
  '{"range":{"start":{"line":9,"character":7},"end":{"line":9,"character":8}},"newText":"m"}'
check_contains "局部 rename：let 值里的 n（参数）" "$rename_out" \
  '{"range":{"start":{"line":10,"character":10},"end":{"line":10,"character":11}},"newText":"m"}'
local_edits=$(printf '%s' "$rename_out" | grep -o '"newText":"m"' | wc -l | tr -d ' ')
check_eq "局部 rename 只含参数两处（不碰 let binder / body）" "2" "$local_edits"
check_not_contains "局部 rename 不改 let binder" "$rename_out" \
  '{"range":{"start":{"line":10,"character":6},"end":{"line":10,"character":7}},"newText":"m"}'
check_not_contains "局部 rename 不改 body n" "$rename_out" \
  '{"range":{"start":{"line":11,"character":5},"end":{"line":11,"character":6}},"newText":"m"}'
check_contains "记录字段 rename 回 id 4" "$rename_out" '"id":4'
check_contains "记录字段 rename：字段声明" "$rename_out" \
  '{"range":{"start":{"line":14,"character":2},"end":{"line":14,"character":4}},"newText":"xcoord"}'
check_contains "记录字段 rename：字段访问 p.px" "$rename_out" \
  '{"range":{"start":{"line":18,"character":12},"end":{"line":18,"character":14}},"newText":"xcoord"}'
check_contains "记录字段 rename：记录字面量标签" "$rename_out" \
  '{"range":{"start":{"line":21,"character":15},"end":{"line":21,"character":17}},"newText":"xcoord"}'
field_edits=$(printf '%s' "$rename_out" | grep -o '"newText":"xcoord"' | wc -l | tr -d ' ')
check_eq "记录字段 rename 恰好 3 条 TextEdit（同名 py 不动）" "3" "$field_edits"
check_contains "prepareRename 回 id 5" "$rename_out" '"id":5'
check_contains "prepareRename 给光标 token 范围与占位名" "$rename_out" \
  '"id":5,"result":{"range":{"start":{"line":2,"character":0},"end":{"line":2,"character":5}},"placeholder":"topFn"}'
check_contains "prepareRename 也支持局部绑定" "$rename_out" \
  '"id":8,"result":{"range":{"start":{"line":9,"character":7},"end":{"line":9,"character":8}},"placeholder":"n"}'
check_contains "rename 关键字 → result null" "$rename_out" '"id":6,"result":null'
check_contains "rename base 标准库（Int）→ result null" "$rename_out" '"id":7,"result":null'

# ---- 30) case split：光标在洞上 + 上下文 data / record binder → refactor.rewrite 动作 ----
# 夹具覆盖：本模块 data（Color 三分支 / Box 带参数 / H 隐式构造子参数）、record（Pt 单
# 分支、Pairing 参数化单分支）、多参数 data（Either：应用类型文本在 show 里是左结合全括号
# `((Either Int) Bool)`）、base 类型（Bool → False/True，经 Core / Base 重导出）、洞在缩进
# 行（分支缩进 = 行缩进 + 2）、函数类型 binder 不给动作、无洞行不给动作、context.only 过滤。
# 位置均为 LSP 0-based：pick 洞 line 14 char 11、unbox line 17 char 11、wrap line 21
# char 2、apply line 24 char 10、hval line 27 char 9、still line 30 char 11；
# rgb line 45 char 8、either line 48 char 11、pairof line 51 char 11。
mkdir -p "$tmp/splitws/lib"
printf '[package]\nname = "splitws"\n\n[dependencies]\nvuna-base = "%s/packages/base"\n' "$repo" >"$tmp/splitws/vuna.toml"
cat >"$tmp/splitws/lib/Split.vuna" <<'VEOF'
module Split where

export data Color(..) : Type where
  Red : Color
  Green : Color
  Blue : Color

export data Box a(..) : Type where
  Box : a -> Box a

data H : Type where
  MkH : {n : Int} -> H

pick : Color -> Bool -> Int
pick c b = _

unbox : Box Int -> Int
unbox bx = _

wrap : Color -> Int
wrap c =
  _

apply : (Int -> Int) -> Int
apply f = _

hval : H -> Int
hval h = _

still : Color -> Int
still c = 0

record Pt where
  ptX : Int
  ptY : Bool

record Pairing a b where
  left : a
  right : b

data Either a b : Type where
  Left : a -> Either a b
  Right : b -> Either a b

rgb : Pt -> Int
rgb r = _

either : Either Int Bool -> Int
either e = _

pairof : Pairing Int Bool -> Int
pairof p = _
VEOF
split_uri="file://$tmp/splitws/lib/Split.vuna"
split_text='module Split where\n\nexport data Color(..) : Type where\n  Red : Color\n  Green : Color\n  Blue : Color\n\nexport data Box a(..) : Type where\n  Box : a -> Box a\n\ndata H : Type where\n  MkH : {n : Int} -> H\n\npick : Color -> Bool -> Int\npick c b = _\n\nunbox : Box Int -> Int\nunbox bx = _\n\nwrap : Color -> Int\nwrap c =\n  _\n\napply : (Int -> Int) -> Int\napply f = _\n\nhval : H -> Int\nhval h = _\n\nstill : Color -> Int\nstill c = 0\n\nrecord Pt where\n  ptX : Int\n  ptY : Bool\n\nrecord Pairing a b where\n  left : a\n  right : b\n\ndata Either a b : Type where\n  Left : a -> Either a b\n  Right : b -> Either a b\n\nrgb : Pt -> Int\nrgb r = _\n\neither : Either Int Bool -> Int\neither e = _\n\npairof : Pairing Int Bool -> Int\npairof p = _\n'

# 从会话输出里取指定 id 的响应帧（正文是单行 JSON）。
lsp_frame_id() { # file id
  tr -d '\r' <"$1" | sed 's/Content-Length: /\nContent-Length: /g' | grep -F "\"id\":$2," | head -n 1
}

{
  frame_line '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$split_uri"'","languageId":"vuna","version":1,"text":"'"$split_text"'"}}}'
  frame_line '{"jsonrpc":"2.0","id":2,"method":"textDocument/codeAction","params":{"textDocument":{"uri":"'"$split_uri"'"},"range":{"start":{"line":14,"character":11},"end":{"line":14,"character":11}},"context":{"diagnostics":[]}}}'
  frame_line '{"jsonrpc":"2.0","id":3,"method":"textDocument/codeAction","params":{"textDocument":{"uri":"'"$split_uri"'"},"range":{"start":{"line":17,"character":11},"end":{"line":17,"character":11}},"context":{"diagnostics":[]}}}'
  frame_line '{"jsonrpc":"2.0","id":4,"method":"textDocument/codeAction","params":{"textDocument":{"uri":"'"$split_uri"'"},"range":{"start":{"line":21,"character":2},"end":{"line":21,"character":2}},"context":{"diagnostics":[]}}}'
  frame_line '{"jsonrpc":"2.0","id":5,"method":"textDocument/codeAction","params":{"textDocument":{"uri":"'"$split_uri"'"},"range":{"start":{"line":24,"character":10},"end":{"line":24,"character":10}},"context":{"diagnostics":[]}}}'
  frame_line '{"jsonrpc":"2.0","id":6,"method":"textDocument/codeAction","params":{"textDocument":{"uri":"'"$split_uri"'"},"range":{"start":{"line":27,"character":9},"end":{"line":27,"character":9}},"context":{"diagnostics":[]}}}'
  frame_line '{"jsonrpc":"2.0","id":7,"method":"textDocument/codeAction","params":{"textDocument":{"uri":"'"$split_uri"'"},"range":{"start":{"line":30,"character":11},"end":{"line":30,"character":11}},"context":{"diagnostics":[]}}}'
  frame_line '{"jsonrpc":"2.0","id":8,"method":"textDocument/codeAction","params":{"textDocument":{"uri":"'"$split_uri"'"},"range":{"start":{"line":14,"character":11},"end":{"line":14,"character":11}},"context":{"diagnostics":[],"only":["refactor"]}}}'
  frame_line '{"jsonrpc":"2.0","id":9,"method":"textDocument/codeAction","params":{"textDocument":{"uri":"'"$split_uri"'"},"range":{"start":{"line":14,"character":11},"end":{"line":14,"character":11}},"context":{"diagnostics":[],"only":["source.organizeImports"]}}}'
  frame_line '{"jsonrpc":"2.0","id":10,"method":"textDocument/codeAction","params":{"textDocument":{"uri":"'"$split_uri"'"},"range":{"start":{"line":14,"character":11},"end":{"line":14,"character":11}},"context":{"diagnostics":[],"only":["quickfix"]}}}'
  frame_line '{"jsonrpc":"2.0","id":12,"method":"textDocument/codeAction","params":{"textDocument":{"uri":"'"$split_uri"'"},"range":{"start":{"line":45,"character":8},"end":{"line":45,"character":8}},"context":{"diagnostics":[]}}}'
  frame_line '{"jsonrpc":"2.0","id":13,"method":"textDocument/codeAction","params":{"textDocument":{"uri":"'"$split_uri"'"},"range":{"start":{"line":48,"character":11},"end":{"line":48,"character":11}},"context":{"diagnostics":[]}}}'
  frame_line '{"jsonrpc":"2.0","id":14,"method":"textDocument/codeAction","params":{"textDocument":{"uri":"'"$split_uri"'"},"range":{"start":{"line":51,"character":11},"end":{"line":51,"character":11}},"context":{"diagnostics":[]}}}'
  frame_line '{"jsonrpc":"2.0","id":11,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/split.out" 2>/dev/null
split_code=$?
check_eq "case split 会话退出码 0" "0" "$split_code"

r2=$(lsp_frame_id "$tmp/split.out" 2)
check_contains "case split 回 id 2" "$r2" '"id":2'
check_contains "case split: Color binder 一条动作" "$r2" '"title":"case split on c"'
check_contains "case split: Bool binder 一条动作" "$r2" '"title":"case split on b"'
check_contains "case split kind=refactor.rewrite" "$r2" '"kind":"refactor.rewrite"'
check_contains "case split: Color 三分支（源码顺序）+ 2 空格缩进" "$r2" \
  '"newText":"case c of\n  Red => _\n  Green => _\n  Blue => _"'
check_contains "case split: Bool 两分支（false/true 源码顺序）" "$r2" \
  '"newText":"case b of\n  False => _\n  True => _"'
check_contains "case split 编辑 range 精确覆盖洞 token" "$r2" \
  '"range":{"start":{"line":14,"character":11},"end":{"line":14,"character":12}}'
r3=$(lsp_frame_id "$tmp/split.out" 3)
check_contains "case split: Box 参数用 _ 占位" "$r3" '"newText":"case bx of\n  Box _ => _"'
r4=$(lsp_frame_id "$tmp/split.out" 4)
check_contains "case split: 洞在缩进行 → 分支 = 行缩进 + 2" "$r4" \
  '"newText":"case c of\n    Red => _\n    Green => _\n    Blue => _"'
r5=$(lsp_frame_id "$tmp/split.out" 5)
check_contains "函数类型 binder 不给 case split" "$r5" '"id":5,"result":[]'
r6=$(lsp_frame_id "$tmp/split.out" 6)
check_contains "case split: 隐式构造子参数不进模式（MkH => _）" "$r6" \
  '"newText":"case h of\n  MkH => _"'
r7=$(lsp_frame_id "$tmp/split.out" 7)
check_contains "无洞行不给 case split" "$r7" '"id":7,"result":[]'
r8=$(lsp_frame_id "$tmp/split.out" 8)
check_contains "context.only=[refactor] 仍给 case split" "$r8" '"title":"case split on c"'
check_not_contains "context.only=[refactor] 不混入 quickfix" "$r8" '"kind":"quickfix"'
r9=$(lsp_frame_id "$tmp/split.out" 9)
check_contains "context.only=[source.organizeImports] → 空数组" "$r9" '"id":9,"result":[]'
r10=$(lsp_frame_id "$tmp/split.out" 10)
check_contains "context.only=[quickfix] 不给 case split" "$r10" '"id":10,"result":[]'
# record 是单构造器：一条分支，模式用 record 形式（`Type { 字段 = _, ... }`，字段写全）。
r12=$(lsp_frame_id "$tmp/split.out" 12)
check_contains "case split: 本模块 record 单分支（record 模式、字段全 _）" "$r12" \
  '"newText":"case r of\n  Pt { ptX = _, ptY = _ } => _"'
r13=$(lsp_frame_id "$tmp/split.out" 13)
check_contains "case split: 多参数 data 的应用类型文本也能解析（Either）" "$r13" \
  '"newText":"case e of\n  Left _ => _\n  Right _ => _"'
r14=$(lsp_frame_id "$tmp/split.out" 14)
check_contains "case split: 参数化 record 单分支" "$r14" \
  '"newText":"case p of\n  Pairing { left = _, right = _ } => _"'

# ---- 31) command 形式：fix all → workspace/executeCommand → workspace/applyEdit ----
# 服务器不写文件：收到 `vuna.fixAllLint` 后回 executeCommand result null，并发一条
# `workspace/applyEdit` 请求（客户端应用整文档替换；客户端响应按无 method 帧忽略）。
{
  frame_line '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  frame_line "$ca_open"
  frame_line "$ca_req"
  frame_line '{"jsonrpc":"2.0","id":3,"method":"workspace/executeCommand","params":{"command":"vuna.fixAllLint","arguments":["'"$linty_uri"'"]}}'
  frame_line '{"jsonrpc":"2.0","id":4,"method":"workspace/executeCommand","params":{"command":"vuna.nope","arguments":[]}}'
  frame_line '{"jsonrpc":"2.0","id":5,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/fixcmd.out" 2>/dev/null
fixcmd_code=$?
fixcmd_out=$(tr -d '\r' <"$tmp/fixcmd.out")
check_eq "command 会话退出码 0" "0" "$fixcmd_code"
check_contains "fix all codeAction 带（且只带）command 字段" "$fixcmd_out" \
  '"command":{"title":"fix all lint findings","command":"vuna.fixAllLint","arguments":["'"$linty_uri"'"]}'
check_contains "executeCommand 回 id 3 result null" "$fixcmd_out" '"id":3,"result":null'
check_contains "服务器发 workspace/applyEdit 请求" "$fixcmd_out" '"method":"workspace/applyEdit"'
check_contains "applyEdit 请求 id 带 vuna-apply 前缀" "$fixcmd_out" '"id":"vuna-apply-'
check_contains "applyEdit 是整文档替换（0..7 行）" "$fixcmd_out" \
  '"range":{"start":{"line":0,"character":0},"end":{"line":7,"character":0}}'
check_contains "applyEdit newText 是 fixLoop 收敛结果" "$fixcmd_out" 'nameArity \"+\" = 2'
check_contains "未知 command → JSON-RPC -32602" "$fixcmd_out" '"code":-32602'
check_contains "未知 command 带命令名" "$fixcmd_out" 'unknown command: vuna.nope'

# ---- 32) case split 的限定 import、命名洞与安全降级 ----
# `import qualified Dep` 时构造子 / record 类型名必须写限定名（Dep.Red / Dep.Point）；
# 命名洞 `?goal` 的编辑 range 覆盖整个 token（不是 `_` 的零宽 span）。
# 降级：axiom 是不透明类型（没有「别名右侧」可展开）→ 空数组；索引族的索引约束是 parse 级
# 拿不到的（枚举全部构造子会写出精化器拒绝的不可达分支）→ 跳过该 binder（同一个洞的其它
# 可分裂 binder，如 `n : Nat`，仍正常给动作）。
mkdir -p "$tmp/splitqws/lib"
printf '[package]\nname = "splitqws"\n\n[dependencies]\nvuna-base = "%s/packages/base"\n' "$repo" >"$tmp/splitqws/vuna.toml"
cat >"$tmp/splitqws/lib/Dep.vuna" <<'VEOF'
module Dep where

export data Color(..) : Type where
  Red : Color
  Green : Color

export record Point(..) where
  px : Int
  py : Int
VEOF
cat >"$tmp/splitqws/lib/Q.vuna" <<'VEOF'
module Q where

import qualified Dep

pick : Dep.Color -> Int
pick c = _

named : Dep.Color -> Int
named c = ?goal

pickR : Dep.Point -> Int
pickR p = _

axiom Opaque : Type

opq : Opaque -> Int
opq o = _

data Nat : Type where
  Zero : Nat
  Succ : Nat -> Nat

data Vec : Type -> Nat -> Type where
  VNil : (a : Type) -> Vec a Zero
  VCons : (a : Type) -> (n : Nat) -> a -> Vec a n -> Vec a (Succ n)

vhead : (a : Type) -> (n : Nat) -> Vec a (Succ n) -> Int
vhead a n xs = _
VEOF
q_uri="file://$tmp/splitqws/lib/Q.vuna"
q_text='module Q where\n\nimport qualified Dep\n\npick : Dep.Color -> Int\npick c = _\n\nnamed : Dep.Color -> Int\nnamed c = ?goal\n\npickR : Dep.Point -> Int\npickR p = _\n\naxiom Opaque : Type\n\nopq : Opaque -> Int\nopq o = _\n\ndata Nat : Type where\n  Zero : Nat\n  Succ : Nat -> Nat\n\ndata Vec : Type -> Nat -> Type where\n  VNil : (a : Type) -> Vec a Zero\n  VCons : (a : Type) -> (n : Nat) -> a -> Vec a n -> Vec a (Succ n)\n\nvhead : (a : Type) -> (n : Nat) -> Vec a (Succ n) -> Int\nvhead a n xs = _\n'
{
  frame_line '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$q_uri"'","languageId":"vuna","version":1,"text":"'"$q_text"'"}}}'
  # 先 hover 同一个洞：hover 只做单文件精化（不建会话），缓存里的洞目标标记为「依赖不完整」，
  # 随后的 case split 必须重算并拿到完整上下文。回归点：别让 hover 的空结果把 codeAction 饿死。
  frame_line '{"jsonrpc":"2.0","id":15,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$q_uri"'"},"position":{"line":5,"character":9}}}'
  frame_line '{"jsonrpc":"2.0","id":2,"method":"textDocument/codeAction","params":{"textDocument":{"uri":"'"$q_uri"'"},"range":{"start":{"line":5,"character":9},"end":{"line":5,"character":9}},"context":{"diagnostics":[]}}}'
  frame_line '{"jsonrpc":"2.0","id":3,"method":"textDocument/codeAction","params":{"textDocument":{"uri":"'"$q_uri"'"},"range":{"start":{"line":8,"character":10},"end":{"line":8,"character":10}},"context":{"diagnostics":[]}}}'
  frame_line '{"jsonrpc":"2.0","id":4,"method":"textDocument/codeAction","params":{"textDocument":{"uri":"'"$q_uri"'"},"range":{"start":{"line":11,"character":10},"end":{"line":11,"character":10}},"context":{"diagnostics":[]}}}'
  frame_line '{"jsonrpc":"2.0","id":5,"method":"textDocument/codeAction","params":{"textDocument":{"uri":"'"$q_uri"'"},"range":{"start":{"line":16,"character":8},"end":{"line":16,"character":8}},"context":{"diagnostics":[]}}}'
  frame_line '{"jsonrpc":"2.0","id":6,"method":"textDocument/codeAction","params":{"textDocument":{"uri":"'"$q_uri"'"},"range":{"start":{"line":27,"character":15},"end":{"line":27,"character":15}},"context":{"diagnostics":[]}}}'
  frame_line '{"jsonrpc":"2.0","id":7,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/splitq.out" 2>/dev/null
check_eq "限定 import case split 会话退出码 0" "0" "$?"
check_contains "先 hover 再 case split：hover 有响应" "$(lsp_frame_id "$tmp/splitq.out" 15)" '"id":15'
qr2=$(lsp_frame_id "$tmp/splitq.out" 2)
check_contains "限定 import：构造子写限定名（Dep.Red）" "$qr2" \
  '"newText":"case c of\n  Dep.Red => _\n  Dep.Green => _"'
qr3=$(lsp_frame_id "$tmp/splitq.out" 3)
check_contains "命名洞 case split 回 id 3" "$qr3" '"title":"case split on c"'
check_contains "命名洞编辑 range 覆盖整个 ?goal" "$qr3" \
  '"range":{"start":{"line":8,"character":10},"end":{"line":8,"character":15}}'
qr4=$(lsp_frame_id "$tmp/splitq.out" 4)
check_contains "限定 import：record 类型名写限定名（Dep.Point）" "$qr4" \
  '"newText":"case p of\n  Dep.Point { px = _, py = _ } => _"'
qr5=$(lsp_frame_id "$tmp/splitq.out" 5)
check_contains "axiom 不透明类型不给 case split" "$qr5" '"id":5,"result":[]'
qr6=$(lsp_frame_id "$tmp/splitq.out" 6)
check_contains "同洞的 Nat binder 仍给 case split" "$qr6" '"title":"case split on n"'
check_contains "索引族只列可达构造子（Vec a (Succ n) → VCons）" "$qr6" '"title":"case split on xs"'
check_contains "索引族 newText 只有 VCons" "$qr6" \
  '"newText":"case xs of\n  VCons _ _ _ _ => _"'

# ---- 26b) 模块 docstring 的唯一真源：打开中的缓冲优先（未保存改动不再是两套文档）----
# 回归点（本次修复）：模块 hover 原来只对「当前文件」用缓冲，引用其它已打开模块时读盘，
# 于是同一个模块的 docstring 在它自己的文件与引用它的文件里显示成不同版本。符号 hover 也一样
# （Index 是磁盘快照）。现在服务器把「打开中的文档」传给 Bindings/Query，两处都读缓冲。
mkdir -p "$tmp/bufws/lib"
printf '[package]\nname = "bufws"\n\n[dependencies]\nvuna-base = "%s/packages/base"\n' "$repo" >"$tmp/bufws/vuna.toml"
cat >"$tmp/bufws/lib/BufDoc.vuna" <<'VEOF'
-- | 磁盘版模块文档。
module BufDoc where

-- | 磁盘版函数文档。
export helper3 : Int -> Int
helper3 n = n
VEOF
cat >"$tmp/bufws/lib/BufUse.vuna" <<'VEOF'
module BufUse where

import BufDoc

useIt3 : Int
useIt3 = BufDoc.helper3 1
VEOF
bufdoc_uri="file://$tmp/bufws/lib/BufDoc.vuna"
bufuse_uri="file://$tmp/bufws/lib/BufUse.vuna"
buf_disk='-- | 磁盘版模块文档。\nmodule BufDoc where\n\n-- | 磁盘版函数文档。\nexport helper3 : Int -> Int\nhelper3 n = n\n'
buf_edit='-- | 缓冲版模块文档。\nmodule BufDoc where\n\n-- | 缓冲版函数文档。\nexport helper3 : Int -> Int\nhelper3 n = n\n'
{
  frame_line '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$bufdoc_uri"'","languageId":"vuna","version":1,"text":"'"$buf_disk"'"}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didChange","params":{"textDocument":{"uri":"'"$bufdoc_uri"'","version":2},"contentChanges":[{"text":"'"$buf_edit"'"}]}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$bufuse_uri"'","languageId":"vuna","version":1,"text":"module BufUse where\n\nimport BufDoc\n\nuseIt3 : Int\nuseIt3 = BufDoc.helper3 1\n"}}}'
  # 2: 模块自己的 module 头 hover（本来就该是缓冲）
  frame_line '{"jsonrpc":"2.0","id":2,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$bufdoc_uri"'"},"position":{"line":1,"character":8}}}'
  # 3: 另一个文件里 import BufDoc 的模块名 hover（回归点：修复前是「磁盘版模块文档」）
  frame_line '{"jsonrpc":"2.0","id":3,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$bufuse_uri"'"},"position":{"line":2,"character":8}}}'
  # 4: 模块里函数的签名 hover（回归点：修复前是「磁盘版函数文档」）
  frame_line '{"jsonrpc":"2.0","id":4,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$bufdoc_uri"'"},"position":{"line":4,"character":11}}}'
  frame_line '{"jsonrpc":"2.0","id":5,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/bufdoc.out" 2>/dev/null
buf_doc_out=$(tr -d '\r' <"$tmp/bufdoc.out")
b2=$(lsp_frame_id "$tmp/bufdoc.out" 2)
b3=$(lsp_frame_id "$tmp/bufdoc.out" 3)
b4=$(lsp_frame_id "$tmp/bufdoc.out" 4)
check_contains "模块头 hover 用缓冲 docstring" "$b2" '缓冲版模块文档'
check_contains "引用已打开模块的 import hover 用缓冲 docstring" "$b3" '缓冲版模块文档'
check_not_contains "引用已打开模块时不回落到磁盘 docstring" "$b3" '磁盘版模块文档'
check_contains "打开着的模块里符号 hover 的 docstring 用缓冲" "$b4" '缓冲版函数文档'
check_not_contains "打开着的模块里符号 hover 不回落到 Index 的磁盘 docstring" "$b4" '磁盘版函数文档'

# ---- 26c) 模块名本身是完整 token（Base.Data.Maybe Int）：中间段 / 末段都要命中 ----
# 回归点（本次修复）：前缀候选只含「更长的 token 的前缀」，t : Base.Data.Maybe Int 光标落在
# Maybe 时被当成普通 token → hover/definition 都 null（而 `Base.Data.List.map` 里的 List 正常）。
# 修复后候选里加了整个 token，Base.Data.Maybe 这种「token 就是模块名」的写法也能解析。
mkdir -p "$tmp/modtokws/lib"
printf '[package]\nname = "modtokws"\n\n[dependencies]\nvuna-base = "%s/packages/base"\n' "$repo" >"$tmp/modtokws/vuna.toml"
cat >"$tmp/modtokws/lib/Tok.vuna" <<'VEOF'
module Tok where

import Base.Data.Maybe as Maybe

v : Base.Data.Maybe.Maybe Int
v = Base.Data.Maybe.Nothing
VEOF
tokdoc_uri="file://$tmp/modtokws/lib/Tok.vuna"
{
  frame_line '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$tokdoc_uri"'","languageId":"vuna","version":1,"text":"module Tok where\n\nimport Base.Data.Maybe as Maybe\n\nv : Base.Data.Maybe.Maybe Int\nv = Base.Data.Maybe.Nothing\n"}}}'
  # line4 char9 = `Base.Data.Maybe.Maybe` 的 Maybe（模块名是 token 的前缀）
  frame_line '{"jsonrpc":"2.0","id":2,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$tokdoc_uri"'"},"position":{"line":4,"character":14}}}'
  frame_line '{"jsonrpc":"2.0","id":3,"method":"textDocument/definition","params":{"textDocument":{"uri":"'"$tokdoc_uri"'"},"position":{"line":4,"character":14}}}'
  frame_line '{"jsonrpc":"2.0","id":4,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$tokdoc_uri"'"},"position":{"line":5,"character":14}}}'
  frame_line '{"jsonrpc":"2.0","id":5,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/modtok.out" 2>/dev/null
t2=$(lsp_frame_id "$tmp/modtok.out" 2)
t3=$(lsp_frame_id "$tmp/modtok.out" 3)
t4=$(lsp_frame_id "$tmp/modtok.out" 4)
check_contains "类型里 Base.Data.Maybe.Maybe 的模块段 hover 出模块名" "$t2" 'module Base.Data.Maybe'
check_contains "类型里的模块段 hover 带模块 docstring" "$t2" '可选值类型'
check_contains "类型里的模块段 definition 跳到 Maybe.vuna" "$t3" '/Base/Data/Maybe.vuna'
check_contains "值里 Base.Data.Maybe.Nothing 的模块段 hover 出模块名" "$t4" 'module Base.Data.Maybe'

# ---- 26d) 模块名候选不吃「名字后面的分隔点」----
# Base.Data.Maybe Int 里 Base.Data.Maybe 之后的空格不属于模块名；Base.Data.List.map 的 . 也不属于
# Base.Data.List。光标在这些位置时不该报模块（否则同一行的 hover 在相邻两格跳变）。
{
  frame_line '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$tokdoc_uri"'","languageId":"vuna","version":1,"text":"module Tok where\n\nimport Base.Data.Maybe as Maybe\n\nv : Base.Data.Maybe.Maybe Int\nv = Base.Data.Maybe.Nothing\n"}}}'
  # line4 char19 = Base.Data.Maybe 后面的 `.`（属于限定名，不是模块名的最后一格）
  frame_line '{"jsonrpc":"2.0","id":2,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$tokdoc_uri"'"},"position":{"line":4,"character":19}}}'
  frame_line '{"jsonrpc":"2.0","id":3,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/modsep.out" 2>/dev/null
sep2=$(lsp_frame_id "$tmp/modsep.out" 2)
check_contains "模块名后的分隔点不报模块（hover 回 null）" "$sep2" '"result":null'



# ---- 26e) documentSymbol.detail：大纲里跟在名字后的签名（函数 / 类型头 / 成员）----
# 回归点（本次新增）：documentSymbol 以前只有 name/kind/range，客户端大纲没有任何签名信息；
# 现在 detail = `vuna-dev api` 行的同一套文本（`Scan.declSigText`），成员节点（ctor/field）
# 也带自己的类型。
mkdir -p "$tmp/detailws/lib"
printf '[package]\nname = "detailws"\n\n[dependencies]\nvuna-base = "%s/packages/base"\n' "$repo" >"$tmp/detailws/vuna.toml"
cat >"$tmp/detailws/lib/Dv.vuna" <<'VEOF'
-- | Dv module docs.
module Dv where

-- | fn docs.
export fn : Int -> Int
fn n = n

export data Wrap a(..) : Type where
  -- | wrap docs.
  Mk : a -> Wrap a

export record Pt(..) where
  -- | px docs.
  px : Int
VEOF
dv_uri="file://$tmp/detailws/lib/Dv.vuna"
dv_text='-- | Dv module docs.\nmodule Dv where\n\n-- | fn docs.\nexport fn : Int -> Int\nfn n = n\n\nexport data Wrap a(..) : Type where\n  -- | wrap docs.\n  Mk : a -> Wrap a\n\nexport record Pt(..) where\n  -- | px docs.\n  px : Int\n'
{
  frame_line '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$dv_uri"'","languageId":"vuna","version":1,"text":"'"$dv_text"'"}}}'
  frame_line '{"jsonrpc":"2.0","id":2,"method":"textDocument/documentSymbol","params":{"textDocument":{"uri":"'"$dv_uri"'"}}}'
  # hover 成员（回归点：缓冲 doc 覆盖不能把 ctor/field 的 Index 文档清空）
  frame_line '{"jsonrpc":"2.0","id":3,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$dv_uri"'"},"position":{"line":9,"character":2}}}'
  frame_line '{"jsonrpc":"2.0","id":4,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$dv_uri"'"},"position":{"line":13,"character":2}}}'
  frame_line '{"jsonrpc":"2.0","id":5,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/detail.out" 2>/dev/null
dt2=$(lsp_frame_id "$tmp/detail.out" 2)
dt3=$(lsp_frame_id "$tmp/detail.out" 3)
dt4=$(lsp_frame_id "$tmp/detail.out" 4)
check_contains "documentSymbol 函数节点带 detail 签名" "$dt2" '"name":"fn","kind":12,"detail":"fn : Int -> Int"'
check_contains "documentSymbol data 节点 detail 是声明头" "$dt2" '"name":"Wrap","kind":23,"detail":"data Wrap a"'
check_contains "documentSymbol ctor 子节点 detail 带类型" "$dt2" '"name":"Mk","kind":22,"detail":"Mk : a -> Wrap a"'
check_contains "documentSymbol field 子节点 detail 带类型" "$dt2" '"name":"px","kind":8,"detail":"px : Int"'
check_contains "成员 hover（ctor）保留 docstring" "$dt3" 'wrap docs.'
check_contains "成员 hover（field）保留 docstring" "$dt4" 'px docs.'

# ---- 26f) completion.documentation：补全项带 docstring，且以打开中的缓冲为准 ----
# 回归点（本次新增）：completion 只有 label/kind/detail，补全面板里看不到文档；现在带
# Markdown `documentation`，文本来源与 hover 一致（缓冲优先，未保存改动立即生效）。
{
  frame_line '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$dv_uri"'","languageId":"vuna","version":1,"text":"-- | Dv module docs.\nmodule Dv where\n\n-- | disk fn docs.\nexport fn : Int -> Int\nfn n = n\n"}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didChange","params":{"textDocument":{"uri":"'"$dv_uri"'","version":2},"contentChanges":[{"text":"-- | Dv module docs.\nmodule Dv where\n\n-- | buffer fn docs.\nexport fn : Int -> Int\nfn n = n\n"}]}}'
  frame_line '{"jsonrpc":"2.0","id":2,"method":"textDocument/completion","params":{"textDocument":{"uri":"'"$dv_uri"'"},"position":{"line":5,"character":0}}}'
  frame_line '{"jsonrpc":"2.0","id":3,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/compl.out" 2>/dev/null
cp2=$(lsp_frame_id "$tmp/compl.out" 2)
check_contains "completion 项带 documentation（Markdown）" "$cp2" '"documentation":{"kind":"markdown","value":"buffer fn docs."}'
check_contains "completion 项带 detail 签名" "$cp2" '"detail":"Int -> Int"'
check_not_contains "completion 不回落到磁盘 docstring" "$cp2" 'disk fn docs.'

# ---- 26g) semantic tokens / documentHighlight / foldingRange ----
# 语义 token 只输出能确定的分类（关键字 / 数字 / 标识符：类型、构造子、函数、字段、
# 参数、洞、宏），字符串与运算符留给 TextMate；documentHighlight 的局部绑定走作用域
# 解析（定义 + 使用）；foldingRange 按行首缩进产出 offside 块。
sm_uri="file://$tmp/semantic.vuna"
sm_text='module Sm where\n\ndata Color : Type where\n  Red : Color\n\nrecord Pt where\n  px : Int\n\nparse : Int -> Int\nparse n = log! \"debug\" (strFromInt n)\n\nmain : Int\nmain =\n  let\n    y : Int\n    y = ?goal\n  in parse y\n'
{
  frame_line '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$sm_uri"'","languageId":"vuna","version":1,"text":"'"$sm_text"'"}}}'
  frame_line '{"jsonrpc":"2.0","id":2,"method":"textDocument/semanticTokens/full","params":{"textDocument":{"uri":"'"$sm_uri"'"}}}'
  # line9 char35 = `parse n = log! \"debug\" (strFromInt n)` 的最后一个 n（局部 binder）
  frame_line '{"jsonrpc":"2.0","id":3,"method":"textDocument/documentHighlight","params":{"textDocument":{"uri":"'"$sm_uri"'"},"position":{"line":9,"character":35}}}'
  # line0 char1 = module 关键字（不是 ident，回空）
  frame_line '{"jsonrpc":"2.0","id":4,"method":"textDocument/documentHighlight","params":{"textDocument":{"uri":"'"$sm_uri"'"},"position":{"line":0,"character":1}}}'
  frame_line '{"jsonrpc":"2.0","id":5,"method":"textDocument/foldingRange","params":{"textDocument":{"uri":"'"$sm_uri"'"}}}'
  frame_line '{"jsonrpc":"2.0","id":6,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/sem.out" 2>/dev/null
sm2=$(lsp_frame_id "$tmp/sem.out" 2)
sm3=$(lsp_frame_id "$tmp/sem.out" 3)
sm4=$(lsp_frame_id "$tmp/sem.out" 4)
sm5=$(lsp_frame_id "$tmp/sem.out" 5)
check_contains "semanticTokens 回 data 数组" "$sm2" '"data":['
sm_data=$(printf '%s' "$sm2" | grep -o '"data":\[[^]]*\]' | sed 's/.*"data":\[//;s/\].*$//')
sm_ints=$(printf '%s' "$sm_data" | awk -F, '{ print NF }')
check_eq "semanticTokens 数据是 5 元组" "0" "$((sm_ints % 5))"
sm_cover=$(printf '%s\n' "$sm_data" | awk -F, '
  { for (i = 4; i <= NF; i += 5) {
      if ($i + 0 == 2) e++
      if ($i + 0 == 3) f++
      if ($i + 0 == 5) p++
      if ($i + 0 == 8) k++
      if ($i + 0 == 10) m++
    }
    for (i = 5; i <= NF; i += 5) if ($i + 0 == 1) h++
    if (e < 1 || f < 1 || p < 1 || k < 4 || m < 1 || h < 1) print "missing"
  }')
check_eq "semanticTokens 覆盖 ctor/function/property/keyword/macro/hole" "" "$sm_cover"
check_eq "documentHighlight 局部 binder 出现两次（定义 + 使用）" "2" "$(printf '%s' "$sm3" | grep -o '"kind":1' | wc -l | tr -d ' ')"
check_contains "documentHighlight 在关键字上回空数组" "$sm4" '"result":[]'
check_contains "foldingRange 折叠 let 块" "$sm5" '"startLine":13,"endLine":15'
check_contains "foldingRange 折叠顶层函数体" "$sm5" '"startLine":12,"endLine":16'

# ---- 22) unused import：发布链路 + 增量使用集新鲜度 ----
# 单独一次 LSP 会话，避免改动上面按帧号定位的断言。
cat >"$pkg/lib/UnusedImport.vuna" <<'VUNA'
module UnusedImport where

import Dep

value : Int
value = 1
VUNA
cat >"$pkg/lib/OpenImport.vuna" <<'VUNA'
module OpenImport where

import Dep

use : Int
use = depHelper 1
VUNA
cat >"$pkg/lib/InstanceImport.vuna" <<'VUNA'
module InstanceImport where

import Base.Data.Int

value : Int
value = 1
VUNA
cat >"$pkg/lib/IncrementalImport.vuna" <<'VUNA'
module IncrementalImport where

import Dep

use : Int
use = depHelper 1
VUNA

unused_uri="file://$pkg/lib/UnusedImport.vuna"
open_uri="file://$pkg/lib/OpenImport.vuna"
inst_uri="file://$pkg/lib/InstanceImport.vuna"
incr_uri="file://$pkg/lib/IncrementalImport.vuna"
unused_text='module UnusedImport where\n\nimport Dep\n\nvalue : Int\nvalue = 1\n'
open_text='module OpenImport where\n\nimport Dep\n\nuse : Int\nuse = depHelper 1\n'
inst_text='module InstanceImport where\n\nimport Base.Data.Int\n\nvalue : Int\nvalue = 1\n'
incr_used='module IncrementalImport where\n\nimport Dep\n\nuse : Int\nuse = depHelper 1\n'
incr_unused='module IncrementalImport where\n\nimport Dep\n\nuse : Int\nuse = 1\n'

{
  frame_line '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$unused_uri"'","languageId":"vuna","version":1,"text":"'"$unused_text"'"}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$open_uri"'","languageId":"vuna","version":1,"text":"'"$open_text"'"}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$inst_uri"'","languageId":"vuna","version":1,"text":"'"$inst_text"'"}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$incr_uri"'","languageId":"vuna","version":1,"text":"'"$incr_used"'"}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didChange","params":{"textDocument":{"uri":"'"$incr_uri"'","version":2},"contentChanges":[{"text":"'"$incr_unused"'"}]}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didChange","params":{"textDocument":{"uri":"'"$incr_uri"'","version":3},"contentChanges":[{"text":"'"$incr_used"'"}]}}'
  frame_line '{"jsonrpc":"2.0","id":2,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/unused.out" 2>/dev/null
unused_exit=$?
check_eq "unused import 会话退出码 0" "0" "$unused_exit"

pub_frames() { # file uri
  tr -d '\r' <"$1" | sed 's/Content-Length: /\nContent-Length: /g' | grep -F 'textDocument/publishDiagnostics' | grep -F "\"uri\":\"$2\""
}

unused_pub=$(pub_frames "$tmp/unused.out" "$unused_uri" | head -n 1)
check_contains "未使用 import 发布 UN_UnusedImport" "$unused_pub" 'UN_UnusedImport'
check_contains "未使用 import severity=2（Warning）" "$unused_pub" '"severity":2'
open_pub=$(pub_frames "$tmp/unused.out" "$open_uri" | head -n 1)
check_not_contains "open import 使用裸名不报 unused" "$open_pub" 'UN_UnusedImport'
inst_pub=$(pub_frames "$tmp/unused.out" "$inst_uri" | head -n 1)
check_not_contains "只提供实例的 import 不报 unused" "$inst_pub" 'UN_UnusedImport'

# 增量路径：使用集必须按当前 buffer 重算，而不是复用旧结论。
incr1=$(pub_frames "$tmp/unused.out" "$incr_uri" | sed -n '1p')
incr2=$(pub_frames "$tmp/unused.out" "$incr_uri" | sed -n '2p')
incr3=$(pub_frames "$tmp/unused.out" "$incr_uri" | sed -n '3p')
check_not_contains "增量：import 被使用时无告警" "$incr1" 'UN_UnusedImport'
check_contains "增量：改成未使用后出现告警" "$incr2" 'UN_UnusedImport'
check_not_contains "增量：改回使用后告警消失" "$incr3" 'UN_UnusedImport'

# ---- 37) 符号解析：内建原语 + 当前文件可见的导出 ----
# 回归点：`strAt` 是内建原语，workspace 里另一个模块也有同名私有函数；修复前 definition /
# hover 都会落到那个无关模块。原语现在按 primitive 解析（definition 空、hover 给内建签名）。
# 另外 Index 候选只认当前文件可见的导出：未 import 的模块、模块私有符号都不参与。
mkdir -p "$tmp/scopews/lib"
printf '[package]\nname = "scopews"\n\n[dependencies]\nvuna-base = "%s/packages/base"\n' "$repo" >"$tmp/scopews/vuna.toml"
cat >"$tmp/scopews/lib/ScopeDep.vuna" <<'VEOF'
module ScopeDep where

export depHelper : Int -> Int
depHelper n = n

hiddenHelper : Int -> Int
hiddenHelper n = n + 1

strAt : Int -> String
strAt n = strFromInt n

selfUse : Int -> String
selfUse = strAt
VEOF
cat >"$tmp/scopews/lib/ScopeUse.vuna" <<'VEOF'
module ScopeUse where

import ScopeDep

local : Int
local = depHelper 1

prim : String -> Int -> Int
prim = \s, i => strAt s i
VEOF
cat >"$tmp/scopews/lib/ScopePrivate.vuna" <<'VEOF'
module ScopePrivate where

import ScopeDep

priv : Int
priv = hiddenHelper 1
VEOF
cat >"$tmp/scopews/lib/ScopeOpen.vuna" <<'VEOF'
module ScopeOpen where

noimp : Int
noimp = depHelper 1
VEOF
scope_dep_uri="file://$tmp/scopews/lib/ScopeDep.vuna"
scope_use_uri="file://$tmp/scopews/lib/ScopeUse.vuna"
scope_priv_uri="file://$tmp/scopews/lib/ScopePrivate.vuna"
scope_open_uri="file://$tmp/scopews/lib/ScopeOpen.vuna"
scope_use_text='module ScopeUse where\n\nimport ScopeDep\n\nlocal : Int\nlocal = depHelper 1\n\nprim : String -> Int -> Int\nprim = \\s, i => strAt s i\n'
scope_priv_text='module ScopePrivate where\n\nimport ScopeDep\n\npriv : Int\npriv = hiddenHelper 1\n'
scope_open_text='module ScopeOpen where\n\nnoimp : Int\nnoimp = depHelper 1\n'
scope_dep_text='module ScopeDep where\n\nexport depHelper : Int -> Int\ndepHelper n = n\n\nhiddenHelper : Int -> Int\nhiddenHelper n = n + 1\n\nstrAt : Int -> String\nstrAt n = strFromInt n\n\nselfUse : Int -> String\nselfUse = strAt\n'
{
  frame_line '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$scope_dep_uri"'","languageId":"vuna","version":1,"text":"'"$scope_dep_text"'"}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$scope_use_uri"'","languageId":"vuna","version":1,"text":"'"$scope_use_text"'"}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$scope_priv_uri"'","languageId":"vuna","version":1,"text":"'"$scope_priv_text"'"}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$scope_open_uri"'","languageId":"vuna","version":1,"text":"'"$scope_open_text"'"}}}'
  # line5 char8 = ScopeUse 里 import 进来的 depHelper
  frame_line '{"jsonrpc":"2.0","id":2,"method":"textDocument/definition","params":{"textDocument":{"uri":"'"$scope_use_uri"'"},"position":{"line":5,"character":8}}}'
  # line8 char16 = 内建原语 strAt（ScopeDep 里另有同名私有函数）
  frame_line '{"jsonrpc":"2.0","id":3,"method":"textDocument/definition","params":{"textDocument":{"uri":"'"$scope_use_uri"'"},"position":{"line":8,"character":16}}}'
  frame_line '{"jsonrpc":"2.0","id":4,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$scope_use_uri"'"},"position":{"line":8,"character":16}}}'
  # line7 char17 = 签名里的 Int
  frame_line '{"jsonrpc":"2.0","id":5,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$scope_use_uri"'"},"position":{"line":7,"character":17}}}'
  # line5 char7 = import 了 ScopeDep，但 hiddenHelper 没有 export
  frame_line '{"jsonrpc":"2.0","id":6,"method":"textDocument/definition","params":{"textDocument":{"uri":"'"$scope_priv_uri"'"},"position":{"line":5,"character":7}}}'
  # line3 char8 = 没 import ScopeDep，depHelper 不可见
  frame_line '{"jsonrpc":"2.0","id":7,"method":"textDocument/definition","params":{"textDocument":{"uri":"'"$scope_open_uri"'"},"position":{"line":3,"character":8}}}'
  frame_line '{"jsonrpc":"2.0","id":8,"method":"textDocument/prepareRename","params":{"textDocument":{"uri":"'"$scope_use_uri"'"},"position":{"line":8,"character":16}}}'
  frame_line '{"jsonrpc":"2.0","id":9,"method":"textDocument/prepareRename","params":{"textDocument":{"uri":"'"$scope_use_uri"'"},"position":{"line":5,"character":8}}}'
  # line12 char10 = 同一个模块自己的顶层 strAt（本地定义遮蔽内建原语）
  frame_line '{"jsonrpc":"2.0","id":10,"method":"textDocument/definition","params":{"textDocument":{"uri":"'"$scope_dep_uri"'"},"position":{"line":12,"character":10}}}'
  frame_line '{"jsonrpc":"2.0","id":11,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/scope.out" 2>/dev/null
scope_exit=$?
check_eq "符号解析会话退出码 0" "0" "$scope_exit"
s2=$(lsp_frame_id "$tmp/scope.out" 2)
s3=$(lsp_frame_id "$tmp/scope.out" 3)
s4=$(lsp_frame_id "$tmp/scope.out" 4)
s5=$(lsp_frame_id "$tmp/scope.out" 5)
s6=$(lsp_frame_id "$tmp/scope.out" 6)
s7=$(lsp_frame_id "$tmp/scope.out" 7)
s8=$(lsp_frame_id "$tmp/scope.out" 8)
s9=$(lsp_frame_id "$tmp/scope.out" 9)
s10=$(lsp_frame_id "$tmp/scope.out" 10)
check_contains "import 的导出 definition 跳到定义模块" "$s2" "\"uri\":\"$scope_dep_uri\""
check_contains "内建原语 definition 不跳转" "$s3" '"result":null'
check_contains "内建原语 hover 给内建签名" "$s4" 'strAt : String -> Int -> Int'
check_contains "内建原语 hover 标注 primitive" "$s4" '内建原语'
check_not_contains "原语 hover 不含同名源码符号的签名" "$s4" 'strAt : Int -> String'
check_contains "primitive 类型名 hover 给 Type" "$s5" 'Int : Type'
check_contains "模块私有符号不参与解析" "$s6" '"result":null'
check_contains "未 import 的模块不参与解析" "$s7" '"result":null'
check_contains "原语不参与改名" "$s8" '"result":null'
check_contains "可见的顶层符号仍可改名" "$s9" '"placeholder":"depHelper"'
check_contains "模块自己的同名定义优先于内建原语" "$s10" "\"uri\":\"$scope_dep_uri\""

# ---- 38) 构造子 / record / 元组 / 列表模式的 binder 类型 ----
# `PCon` / `PRecord` 的子 binder 按声明取类型（`data` 的 `ctorType`、record 的字段类型），
# 元组 / 列表按被匹配类型分解；不再把整个被匹配值的类型套给每个子 binder。
mkdir -p "$tmp/patws/lib"
printf '[package]\nname = "patws"\n\n[dependencies]\nvuna-base = "%s/packages/base"\n' "$repo" >"$tmp/patws/vuna.toml"
cat >"$tmp/patws/lib/Pat.vuna" <<'VEOF'
module Pat where

record Box where
  boxValue : Int

unbox : Box -> Int
unbox (Box v) = v

boxAlias : Box -> Int
boxAlias b@(Box w) = w

data Wrap : Type where
  MkWrap : Int -> Wrap

unwrap : Wrap -> Int
unwrap (MkWrap u) = u

firstOfPair : (Int, String) -> Int
firstOfPair (p, _) = p

headOr : List Int -> Int
headOr (x :: _) = x

boxField : Box -> Int
boxField b =
  case b of
    Box { boxValue = q } => q
VEOF
pat_uri="file://$tmp/patws/lib/Pat.vuna"
pat_text='module Pat where\n\nrecord Box where\n  boxValue : Int\n\nunbox : Box -> Int\nunbox (Box v) = v\n\nboxAlias : Box -> Int\nboxAlias b@(Box w) = w\n\ndata Wrap : Type where\n  MkWrap : Int -> Wrap\n\nunwrap : Wrap -> Int\nunwrap (MkWrap u) = u\n\nfirstOfPair : (Int, String) -> Int\nfirstOfPair (p, _) = p\n\nheadOr : List Int -> Int\nheadOr (x :: _) = x\n\nboxField : Box -> Int\nboxField b =\n  case b of\n    Box { boxValue = q } => q\n'
{
  frame_line '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$pat_uri"'","languageId":"vuna","version":1,"text":"'"$pat_text"'"}}}'
  # line6 char11 = unbox (Box v) 的 record 位置参数 v
  frame_line '{"jsonrpc":"2.0","id":2,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$pat_uri"'"},"position":{"line":6,"character":11}}}'
  # line9 char9 = as 名 b；line9 char16 = (Box w) 的 w
  frame_line '{"jsonrpc":"2.0","id":3,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$pat_uri"'"},"position":{"line":9,"character":9}}}'
  frame_line '{"jsonrpc":"2.0","id":4,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$pat_uri"'"},"position":{"line":9,"character":16}}}'
  # line15 char15 = data 构造子 MkWrap 的参数 u
  frame_line '{"jsonrpc":"2.0","id":5,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$pat_uri"'"},"position":{"line":15,"character":15}}}'
  # line18 char13 = 元组模式 (p, _) 的 p
  frame_line '{"jsonrpc":"2.0","id":6,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$pat_uri"'"},"position":{"line":18,"character":13}}}'
  # line21 char8 = 列表模式 (x :: _) 的 x
  frame_line '{"jsonrpc":"2.0","id":7,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$pat_uri"'"},"position":{"line":21,"character":8}}}'
  # line26 char21 = 记录字段模式 Box { boxValue = q } 的 q
  frame_line '{"jsonrpc":"2.0","id":8,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$pat_uri"'"},"position":{"line":26,"character":21}}}'
  frame_line '{"jsonrpc":"2.0","id":9,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/pattern.out" 2>/dev/null
p2=$(lsp_frame_id "$tmp/pattern.out" 2)
p3=$(lsp_frame_id "$tmp/pattern.out" 3)
p4=$(lsp_frame_id "$tmp/pattern.out" 4)
p5=$(lsp_frame_id "$tmp/pattern.out" 5)
p6=$(lsp_frame_id "$tmp/pattern.out" 6)
p7=$(lsp_frame_id "$tmp/pattern.out" 7)
p8=$(lsp_frame_id "$tmp/pattern.out" 8)
check_contains "record 位置参数取字段类型" "$p2" 'v : Int'
check_not_contains "record 位置参数不继承 Box 类型" "$p2" 'v : Box'
check_contains "as 名取被匹配类型" "$p3" 'b : Box'
check_contains "as 模式内层取字段类型" "$p4" 'w : Int'
check_contains "data 构造子参数取 ctorType 的箭头域" "$p5" 'u : Int'
check_contains "元组模式按被匹配类型分解" "$p6" 'p : Int'
check_contains "列表模式按被匹配类型分解" "$p7" 'x : Int'
check_contains "记录字段模式取字段声明类型" "$p8" 'q : Int'

# ---- 39) LSP lint 诊断 / codeAction 不受 `[lint] exclude` 影响 ----
# `[lint] exclude` 是 CLI 目录展开的范围设置；编辑器按文件请求诊断，没有目录展开阶段，
# 被 exclude 命中的文件打开后仍必须得到 lint 诊断和修复动作。日后 LSP 若开始应用 exclude，
# 这一节会失败。夹具先旁证：CLI 按目录 lint 会跳过它，显式点名与 LSP 都会报规则。
mkdir -p "$tmp/exclws/test"
cat >"$tmp/exclws/vuna.toml" <<TOML
[package]
name = "exclws"

[dependencies]
vuna-base = "$repo/packages/base"

[lint]
preset = "recommended"
exclude = ["test/**"]
TOML
cat >"$tmp/exclws/test/Excluded.vuna" <<'VEOF'
module Excluded where

sign : String -> Int
sign name =
  if name == "+" then 1
  else if name == "-" then 2
  else 0
VEOF
excl_uri="file://$tmp/exclws/test/Excluded.vuna"
excl_text='module Excluded where\n\nsign : String -> Int\nsign name =\n  if name == \"+\" then 1\n  else if name == \"-\" then 2\n  else 0\n'

excl_cli_dir=$("$VUNA" lint "$tmp/exclws/test" 2>&1)
check_not_contains "CLI 目录展开按 exclude 跳过该文件" "$excl_cli_dir" 'LN_LiteralIfChain'
excl_cli_file=$("$VUNA" lint "$tmp/exclws/test/Excluded.vuna" 2>&1)
check_contains "显式点名的文件不受 exclude 影响（规则确实命中）" "$excl_cli_file" 'LN_LiteralIfChain'

{
  frame_line '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$excl_uri"'","languageId":"vuna","version":1,"text":"'"$excl_text"'"}}}'
  frame_line '{"jsonrpc":"2.0","id":2,"method":"textDocument/diagnostic","params":{"textDocument":{"uri":"'"$excl_uri"'"}}}'
  # line4 char7 = `if name == "+"` 这一行（0-based）
  frame_line '{"jsonrpc":"2.0","id":3,"method":"textDocument/codeAction","params":{"textDocument":{"uri":"'"$excl_uri"'"},"range":{"start":{"line":4,"character":7},"end":{"line":4,"character":7}},"context":{"diagnostics":[]}}}'
  frame_line '{"jsonrpc":"2.0","id":4,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/excl.out" 2>/dev/null
check_eq "exclude 夹具的 LSP 会话退出码 0" "0" "$?"

excl_push=$(pub_frames "$tmp/excl.out" "$excl_uri" | head -n 1)
check_contains "被 exclude 命中的文件仍推 lint 诊断" "$excl_push" 'LN_LiteralIfChain'
check_contains "被 exclude 命中的文件 lint severity=2" "$excl_push" '"severity":2'
excl_pull=$(lsp_frame_id "$tmp/excl.out" 2)
check_contains "被 exclude 命中的文件 pull 诊断仍带规则码" "$excl_pull" '"code":"LN_LiteralIfChain"'
excl_ca=$(lsp_frame_id "$tmp/excl.out" 3)
check_contains "被 exclude 命中的文件仍有 quick fix" "$excl_ca" '"title":"fix: literal-if-chain"'
check_contains "被 exclude 命中的文件仍有 fix all" "$excl_ca" 'vuna.fixAllLint'

# ---- 39) 局部 binder 的推断类型（λ / as-pattern / record pun，精化器「位置 → 局部类型」）----
# 语法来源拿不到类型的 binder 由精化器按绑定点的上下文补类型；同名 λ binder 必须按
# span 区分（不能按名字全局匹配）。`_` 通配不产生局部绑定（负例）。
mkdir -p "$tmp/infws/lib"
printf '[package]\nname = "infws"\n\n[dependencies]\nvuna-base = "%s/packages/base"\n' "$repo" >"$tmp/infws/vuna.toml"
cat >"$tmp/infws/lib/Inf.vuna" <<'VEOF'
module Inf where

import Base

twice : Int -> Int -> Int
twice = \x, y => x + y

useInt : Int -> Int
useInt = \x => x

useBool : Bool -> Bool
useBool = \x => x

firstOf : (Int, Bool) -> Int
firstOf p =
  case p of
    pair@(a, b) => a

record Pt where
  px : Int
  py : Bool

getX : Pt -> Int
getX r =
  case r of
    Pt { px } => px

discard : Int -> Int
discard n =
  case n of
    _ => 0
VEOF
inf_uri="file://$tmp/infws/lib/Inf.vuna"
inf_text='module Inf where\n\nimport Base\n\ntwice : Int -> Int -> Int\ntwice = \\x, y => x + y\n\nuseInt : Int -> Int\nuseInt = \\x => x\n\nuseBool : Bool -> Bool\nuseBool = \\x => x\n\nfirstOf : (Int, Bool) -> Int\nfirstOf p =\n  case p of\n    pair@(a, b) => a\n\nrecord Pt where\n  px : Int\n  py : Bool\n\ngetX : Pt -> Int\ngetX r =\n  case r of\n    Pt { px } => px\n\ndiscard : Int -> Int\ndiscard n =\n  case n of\n    _ => 0\n'
{
  frame_line '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$inf_uri"'","languageId":"vuna","version":1,"text":"'"$inf_text"'"}}}'
  # line5 char11 = twice 的 λ x；line5 char14 = y
  frame_line '{"jsonrpc":"2.0","id":2,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$inf_uri"'"},"position":{"line":5,"character":9}}}'
  frame_line '{"jsonrpc":"2.0","id":3,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$inf_uri"'"},"position":{"line":5,"character":12}}}'
  # line8 char10 = useInt 的 λ x（Int）
  frame_line '{"jsonrpc":"2.0","id":4,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$inf_uri"'"},"position":{"line":8,"character":10}}}'
  # line11 char11 = useBool 的 λ x（Bool）
  frame_line '{"jsonrpc":"2.0","id":5,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$inf_uri"'"},"position":{"line":11,"character":11}}}'
  # line16 char4 = as-pattern 名 pair
  frame_line '{"jsonrpc":"2.0","id":6,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$inf_uri"'"},"position":{"line":16,"character":4}}}'
  # line25 char9 = record pun 字段 px
  frame_line '{"jsonrpc":"2.0","id":7,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$inf_uri"'"},"position":{"line":25,"character":9}}}'
  # line30 char4 = 通配符（负例）
  frame_line '{"jsonrpc":"2.0","id":8,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$inf_uri"'"},"position":{"line":30,"character":4}}}'
  frame_line '{"jsonrpc":"2.0","id":9,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/inf.out" 2>/dev/null
inf_r2=$(lsp_frame_id "$tmp/inf.out" 2)
check_contains "λ binder 推断类型（x : Int）" "$inf_r2" 'x : Int'
check_contains "λ binder 第二个参数（y : Int）" "$(lsp_frame_id "$tmp/inf.out" 3)" 'y : Int'
check_contains "同名 λ binder 按 span 区分（useInt x : Int）" "$(lsp_frame_id "$tmp/inf.out" 4)" 'x : Int'
check_contains "同名 λ binder 按 span 区分（useBool x）" "$(lsp_frame_id "$tmp/inf.out" 5)" 'x : Bool'
check_contains "as-pattern binder 推断类型" "$(lsp_frame_id "$tmp/inf.out" 6)" 'pair : '
check_contains "as-pattern 类型是二元组" "$(lsp_frame_id "$tmp/inf.out" 6)" 'Tuple2'
check_contains "record pun binder 推断类型（px : Int）" "$(lsp_frame_id "$tmp/inf.out" 7)" 'px : Int'
check_contains "通配符不产生局部绑定（负例）" "$(lsp_frame_id "$tmp/inf.out" 8)" '"id":8,"result":null'

# ---- 40) case split：洞在类型位置不生成非法 `case` 表达式 ----
mkdir -p "$tmp/typeholews/lib"
printf '[package]\nname = "typeholews"\n\n[dependencies]\nvuna-base = "%s/packages/base"\n' "$repo" >"$tmp/typeholews/vuna.toml"
cat >"$tmp/typeholews/lib/T.vuna" <<'VEOF'
module T where

holeInType : (n : Nat) -> _
holeInType n = n
VEOF
typehole_uri="file://$tmp/typeholews/lib/T.vuna"
typehole_text='module T where\n\nholeInType : (n : Nat) -> _\nholeInType n = n\n'
{
  frame_line '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$typehole_uri"'","languageId":"vuna","version":1,"text":"'"$typehole_text"'"}}}'
  frame_line '{"jsonrpc":"2.0","id":2,"method":"textDocument/codeAction","params":{"textDocument":{"uri":"'"$typehole_uri"'"},"range":{"start":{"line":2,"character":27},"end":{"line":2,"character":27}},"context":{"diagnostics":[]}}}'
  frame_line '{"jsonrpc":"2.0","id":3,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/typehole.out" 2>/dev/null
check_contains "类型位置的洞不给 case split" "$(lsp_frame_id "$tmp/typehole.out" 2)" '"id":2,"result":[]'

# ---- 41) case split：只枚举依赖模块导出面可见的构造子 ----
# bare export（`export data Secret`）导出类型名但不导出构造子：不能用它写 `Secret` 的模式；
# `export data Open(..)` 才给构造子。两者类型文本都是规范全名（`Priv.Secret` / `Priv.Open`）。
mkdir -p "$tmp/expws/lib"
printf '[package]\nname = "expws"\n\n[dependencies]\nvuna-base = "%s/packages/base"\n' "$repo" >"$tmp/expws/vuna.toml"
cat >"$tmp/expws/lib/Priv.vuna" <<'VEOF'
module Priv where

export data Secret : Type where
  S1 : Secret
  S2 : Secret

export data Open(..) : Type where
  A : Open
  B : Open
VEOF
cat >"$tmp/expws/lib/Use.vuna" <<'VEOF'
module Use where

import Priv

useSecret : Priv.Secret -> Int
useSecret s = _

useOpen : Priv.Open -> Int
useOpen o = _
VEOF
exp_uri="file://$tmp/expws/lib/Use.vuna"
exp_text='module Use where\n\nimport Priv\n\nuseSecret : Priv.Secret -> Int\nuseSecret s = _\n\nuseOpen : Priv.Open -> Int\nuseOpen o = _\n'
{
  frame_line '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$exp_uri"'","languageId":"vuna","version":1,"text":"'"$exp_text"'"}}}'
  frame_line '{"jsonrpc":"2.0","id":2,"method":"textDocument/codeAction","params":{"textDocument":{"uri":"'"$exp_uri"'"},"range":{"start":{"line":5,"character":14},"end":{"line":5,"character":14}},"context":{"diagnostics":[]}}}'
  frame_line '{"jsonrpc":"2.0","id":3,"method":"textDocument/codeAction","params":{"textDocument":{"uri":"'"$exp_uri"'"},"range":{"start":{"line":8,"character":12},"end":{"line":8,"character":12}},"context":{"diagnostics":[]}}}'
  frame_line '{"jsonrpc":"2.0","id":4,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/exp.out" 2>/dev/null
check_contains "依赖模块裸导出的类型不给 case split（构造子不可见）" "$(lsp_frame_id "$tmp/exp.out" 2)" '"id":2,"result":[]'
check_contains "依赖模块导出全部构造子的类型仍给 case split" "$(lsp_frame_id "$tmp/exp.out" 3)" '"title":"case split on o"'
check_contains "导出构造子动作写短名" "$(lsp_frame_id "$tmp/exp.out" 3)" '"newText":"case o of\n  A => _\n  B => _"'

# ---- 42) 内置宏：hover 展开结果 + definition 的「无源码定义」判定 ----
# 调用表来自 CST 的 `CstMacroKind` 节点；展开用 `Loader.Expand.expandCallExpr`（复用宏调用
# 点 span 与合成身份，不另写模板）。负例：实参、普通标识符、未知宏都不给展开。
mkdir -p "$tmp/macrows/lib"
printf '[package]\nname = "macrows"\n\n[dependencies]\nvuna-base = "%s/packages/base"\n' "$repo" >"$tmp/macrows/vuna.toml"
cat >"$tmp/macrows/lib/Macro.vuna" <<'VEOF'
module Macro where

logger : Int -> Int
logger n = n

useLog : Int
useLog =
  log! "info" "hello"

useMark : Int
useMark = mark! "phase"

useFn : Int
useFn = logger 1

unknown : Int
unknown = nope! "x"
VEOF
macro_uri="file://$tmp/macrows/lib/Macro.vuna"
macro_text='module Macro where\n\nlogger : Int -> Int\nlogger n = n\n\nuseLog : Int\nuseLog =\n  log! \"info\" \"hello\"\n\nuseMark : Int\nuseMark = mark! \"phase\"\n\nuseFn : Int\nuseFn = logger 1\n\nunknown : Int\nunknown = nope! \"x\"\n'
{
  frame_line '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}'
  frame_line '{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{"textDocument":{"uri":"'"$macro_uri"'","languageId":"vuna","version":1,"text":"'"$macro_text"'"}}}'
  frame_line '{"jsonrpc":"2.0","id":2,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$macro_uri"'"},"position":{"line":7,"character":3}}}'
  frame_line '{"jsonrpc":"2.0","id":3,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$macro_uri"'"},"position":{"line":10,"character":10}}}'
  frame_line '{"jsonrpc":"2.0","id":4,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$macro_uri"'"},"position":{"line":7,"character":16}}}'
  frame_line '{"jsonrpc":"2.0","id":5,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$macro_uri"'"},"position":{"line":13,"character":9}}}'
  frame_line '{"jsonrpc":"2.0","id":6,"method":"textDocument/definition","params":{"textDocument":{"uri":"'"$macro_uri"'"},"position":{"line":7,"character":3}}}'
  frame_line '{"jsonrpc":"2.0","id":7,"method":"textDocument/definition","params":{"textDocument":{"uri":"'"$macro_uri"'"},"position":{"line":13,"character":9}}}'
  frame_line '{"jsonrpc":"2.0","id":8,"method":"textDocument/hover","params":{"textDocument":{"uri":"'"$macro_uri"'"},"position":{"line":16,"character":10}}}'
  frame_line '{"jsonrpc":"2.0","id":9,"method":"textDocument/definition","params":{"textDocument":{"uri":"'"$macro_uri"'"},"position":{"line":16,"character":10}}}'
  frame_line '{"jsonrpc":"2.0","id":10,"method":"shutdown","params":null}'
  frame_line '{"jsonrpc":"2.0","method":"exit","params":null}'
} | "$VUNA" lsp >"$tmp/macro.out" 2>/dev/null
check_eq "宏会话退出码 0" "0" "$?"

m2=$(lsp_frame_id "$tmp/macro.out" 2)
check_contains "log! hover 回 id 2" "$m2" '"id":2'
check_contains "log! hover 展示展开（if + 门控）" "$m2" 'if !@vuna@log@on'
check_contains "log! hover 展开带实参文本" "$m2" '\"hello\"'
check_contains "log! hover 展开带 else 0" "$m2" 'else 0'
check_contains "宏 hover range 落在名字（不含 !）" "$m2" \
  '"range":{"start":{"line":7,"character":2},"end":{"line":7,"character":5}}'
m3=$(lsp_frame_id "$tmp/macro.out" 3)
check_contains "mark! hover 展示展开" "$m3" '!@vuna@obs@mark \"phase\"'
check_contains "实参位置不给宏展开（负例）" "$(lsp_frame_id "$tmp/macro.out" 4)" '"id":4,"result":null'
m5=$(lsp_frame_id "$tmp/macro.out" 5)
check_contains "普通标识符 hover 仍是符号（负例）" "$m5" 'logger : Int -> Int'
check_not_contains "普通标识符 hover 不含宏展开" "$m5" 'Expands to'
check_contains "内置宏 definition 为空（无源码定义）" "$(lsp_frame_id "$tmp/macro.out" 6)" '"id":6,"result":null'
check_contains "普通标识符 definition 不受影响" "$(lsp_frame_id "$tmp/macro.out" 7)" '"id":7,"result":[{'
m8=$(lsp_frame_id "$tmp/macro.out" 8)
check_contains "未知宏 hover 给展开诊断" "$m8" 'UnknownMacro'
check_not_contains "未知宏 hover 不伪造展开" "$m8" 'Expands to'
check_contains "未知宏 definition 不误报" "$(lsp_frame_id "$tmp/macro.out" 9)" '"id":9,"result":null'

printf 'lsp: %d passed, %d failed\n' "$pass" "$fail"
[ "$fail" -eq 0 ] && echo "lsp smoke passed"
[ "$fail" -eq 0 ]

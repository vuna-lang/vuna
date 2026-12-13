#!/bin/sh
# 诊断门禁：compiler 内的源码/清单诊断不得再走裸字符串 `err`。
#
# 允许的残留（纯工具/构建错误，exit 2，无源码 span）：
#   CompilerCli.vuna / Compile.vuna / Dt.vuna / Dt/Repl.vuna / Dt/AutoSig.vuna
set -eu

root=$(pwd)
cd "$root"

allowed='CompilerCli\.vuna|Compile\.vuna|Dt\.vuna|Dt/Repl\.vuna|Dt/AutoSig\.vuna|NativeBuild\.vuna'

bad=$(grep -rn 'err "' --include='*.vuna' packages/compiler/vunac/lib packages/compiler/vunac-driver/lib packages/shared/vunac-frontend/lib packages/compiler/vunac-core/lib packages/shared/vunac-loader/lib packages/compiler/vunac-elab/lib packages/compiler/vunac-lowering/lib packages/compiler/vunac-native/lib packages/shared/compiler-base/lib packages/shared/ir/lib packages/compiler/vunac/app packages/tools/target-wasm/lib 2>/dev/null | grep -Ev "/(${allowed}):" || true)
if [ -n "$bad" ]; then
  echo "diag-raw: compiler diagnostics must be coded (use a domain code):" >&2
  printf '%s\n' "$bad" >&2
  exit 1
fi

bad2=$(grep -rnE 'err \(' --include='*.vuna' packages/compiler/vunac/lib packages/compiler/vunac-driver/lib packages/shared/vunac-frontend/lib packages/compiler/vunac-core/lib packages/shared/vunac-loader/lib packages/compiler/vunac-elab/lib packages/compiler/vunac-lowering/lib packages/compiler/vunac-native/lib packages/shared/compiler-base/lib packages/shared/ir/lib packages/compiler/vunac/app packages/tools/target-wasm/lib 2>/dev/null | grep -Ev "/(${allowed}):" || true)
if [ -n "$bad2" ]; then
  echo "diag-raw: compiler diagnostics must be coded (use a domain code):" >&2
  printf '%s\n' "$bad2" >&2
  exit 1
fi

# 多行形态：`err` 单独一行、字符串在下一行（grep -A1 的输出形如 file-line-content）。
bad3=$(grep -rn -A1 -E '^[[:space:]]*err$' --include='*.vuna' packages/compiler/vunac/lib packages/compiler/vunac-driver/lib packages/shared/vunac-frontend/lib packages/compiler/vunac-core/lib packages/shared/vunac-loader/lib packages/compiler/vunac-elab/lib packages/compiler/vunac-lowering/lib packages/compiler/vunac-native/lib packages/shared/compiler-base/lib packages/shared/ir/lib packages/compiler/vunac/app packages/tools/target-wasm/lib 2>/dev/null \
  | grep -E '^[^:]+-[0-9]+-[[:space:]]*"' \
  | grep -Ev "/(${allowed})-" || true)
if [ -n "$bad3" ]; then
  echo "diag-raw: compiler diagnostics must be coded (multi-line err):" >&2
  printf '%s\n' "$bad3" >&2
  exit 1
fi

# 位置渲染只允许出现在 Loc / Diagnostic / Render 与目标消息组装处。
badloc=$(grep -rn 'showSpanLoc' --include='*.vuna' packages/compiler/vunac/lib packages/compiler/vunac-driver/lib packages/shared/vunac-frontend/lib packages/compiler/vunac-core/lib packages/shared/vunac-loader/lib packages/compiler/vunac-elab/lib packages/compiler/vunac-lowering/lib packages/compiler/vunac-native/lib packages/shared/compiler-base/lib packages/shared/ir/lib packages/compiler/vunac/app packages/tools/target-wasm/lib 2>/dev/null \
  | grep -Ev '/(Loc|Diagnostic)\.vuna:|/Diagnostic/Render\.vuna:|/Elab/Driver\.vuna:' || true)
if [ -n "$badloc" ]; then
  echo "diag-raw: showSpanLoc must not appear outside renderers/targets:" >&2
  printf '%s\n' "$badloc" >&2
  exit 1
fi

# 工具链 / 后端不得再用无码构造器（空 code）或 raw 诊断。
tool_dirs='packages/tools/toolchain packages/tools/cli packages/tools/dev packages/tools/fmt packages/tools/lint packages/tools/lsp packages/tools/repl packages/tools/toolkit-core packages/tools/toolkit-semantic packages/shared/plugin-kit packages/tools/json packages/tools/test packages/tools/target-wasm'
badempty_tool=$(grep -rnE 'rawNoLoc|rawAt|diagNoLoc[^)]*""|diagAt[^)]*""' --include='*.vuna' $tool_dirs 2>/dev/null || true)
if [ -n "$badempty_tool" ]; then
  echo "diag-raw: toolchain diagnostics must be coded (TOOL_ / domain code, no raw/no-code):" >&2
  printf '%s\n' "$badempty_tool" >&2
  exit 1
fi

# 编译器/后端也不得用空 code 的 diagNoLoc/diagAt（`rawAt`/`rawNoLoc` 的既有调用见 elab）。
badempty_code=$(grep -rnE 'diagNoLoc[^)]*""|diagAt[^)]*""' --include='*.vuna' packages/compiler/vunac/lib packages/compiler/vunac-driver/lib packages/shared/vunac-frontend/lib packages/compiler/vunac-core/lib packages/shared/vunac-loader/lib packages/compiler/vunac-elab/lib packages/compiler/vunac-lowering/lib packages/compiler/vunac-native/lib packages/shared/compiler-base/lib packages/shared/ir/lib packages/compiler/vunac/app packages/tools/target-wasm/lib 2>/dev/null | grep -v '/Diagnostic.vuna:' || true)
if [ -n "$badempty_code" ]; then
  echo "diag-raw: compiler/backend diagnostics must not use an empty code:" >&2
  printf '%s\n' "$badempty_code" >&2
  exit 1
fi

echo "diag-raw: ok (no raw diagnostics; positions rendered in Diagnostic.Render only)"

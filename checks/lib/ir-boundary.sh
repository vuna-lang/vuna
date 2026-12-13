#!/bin/sh
# checks.ir-boundary：IR 边界的**结构**守卫（长期不变量）。
#
# 目标链路：`Core --Lowering--> IR --Native/Wasm 后端--> 目标产物`
#
# 依赖**方向**由各包 `vuna.toml` 的 `[dependencies]` / `[layers]` 声明、由 loader 在
# import 时强制。本脚本只留**正向断言与形状断言**——声明式层表表达不了「必须 import
# 某个模块」和「IR 里不许出现目标文本」这两类规则。
#
# 规则：
#   3. `Lowering/Program.vuna` 存在且 import `Core`/`Elab`（Core → IR 的唯一入口）。
#   3b. 旧的 OCaml split codegen（`Driver.Split*` / `Driver.Dt.Emit` / `Target.Ocaml`）
#       不得重新引入；唯一 codegen 路径是 native / wasm 后端。
#   6. `IrRuntime` / `IrBridge` 这类目标文本节点不得出现。
#   7. IR 数据模块里的字面量只能是符号名（不含空格 / 括号 / 花括号）。
#   8. 运行时契约与符号表存在；符号表由契约枚举取键，Lowering 跑一致性检查。
#   9. native 后端：`Native.Module` 必须消费 IR。
#  10. wasm 后端：`Wasm.Module` 必须消费 IR。
#  11. `Ir/Model.vuna` 的代码行不得出现目标文本前缀（模型只装形状）。
#
# 只扫 `import` / `export import` 行（vuna 的模块依赖面就是这些行）。
set -eu
export LC_ALL=C

# 脚本以 cwd = 仓库根布局运行（本地 `sh checks/lib/ir-boundary.sh` 与 nix check 都是）。
cd "$(pwd)"

fail=0

# 收集一个文件里 import 到的模块名（含 `export import` 形式）。
imports_of() {
  sed -n -e 's/^export import[[:space:]]\+\([A-Za-z0-9_.]*\).*/\1/p' \
    -e 's/^import[[:space:]]\+\([A-Za-z0-9_.]*\).*/\1/p' "$1"
}

# 规则 3：Lowering 存在且是唯一的 Core 消费者。
LOWER=packages/compiler/vunac-lowering/lib/Vunac/Lowering/Program.vuna
if [ ! -f "$LOWER" ]; then
  echo "ir-boundary: missing $LOWER (Core -> IR lowering must exist)"
  fail=$((fail + 1))
else
  if ! imports_of "$LOWER" | grep -qE '^Vunac\.(Core|Elab)(\.|$)'; then
    echo "ir-boundary: $LOWER does not import Core/Elab (it must be the only Core consumer)"
    fail=$((fail + 1))
  fi
fi

# 规则 3b：OCaml split codegen 已退役，不得重新引入。
for gone in \
  packages/compiler/vunac-driver/lib/Vunac/Driver/Split.vuna \
  packages/compiler/vunac-driver/lib/Vunac/Driver/SplitGen.vuna \
  packages/compiler/vunac-driver/lib/Vunac/Driver/Dt/Emit.vuna \
  packages/target-ocaml
do
  if [ -e "$gone" ]; then
    echo "ir-boundary: $gone must not reappear (native / wasm are the only codegen paths)"
    fail=$((fail + 1))
  fi
done

# 规则 6（IR 只认符号契约）：`IrRuntime` / `IrBridge` 这类目标文本节点不得出现。
for f in \
  packages/shared/ir/lib/Vuna/Ir/Model.vuna \
  packages/shared/ir/lib/Vuna/Ir/RuntimeContract.vuna \
  packages/compiler/vunac-lowering/lib/Vunac/Lowering/Program.vuna \
  packages/compiler/vunac-native/lib/Vuna/Target/Native/Module.vuna
do
  [ -f "$f" ] || continue
  if grep -nE '\bIrRuntime\b|\bIrBridge\b' "$f"; then
    echo "ir-boundary: removed IR runtime-text nodes reappeared in $f (IrRuntime / IrBridge)"
    fail=$((fail + 1))
  fi
done

# 规则 7：IR 数据模块里的字面量只能是符号名（不含空格 / 括号 / 花括号），
# 防止把目标表达式重新塞回 IR。
#
# 先 `-o` 逐个取出字面量再判字符：直接对整行匹配 `"[^"]*[ (){}][^"]*"` 会把
# 「两个相邻字面量之间的空格」当成字面量内容（`Pair "fs" "Base.X"` 的
# `" "` 就命中），对任何成对出现的字符串表都误报。
if grep -noE '"[^"]*"' \
  packages/shared/ir/lib/Vuna/Ir/Model.vuna \
  packages/shared/ir/lib/Vuna/Ir/RuntimeContract.vuna |
  grep -E '[ (){}]'
then
  echo "ir-boundary: IR data module contains a text literal with spaces/brackets (target text?)"
  fail=$((fail + 1))
fi

# 规则 8（正向断言）：契约与符号表存在；符号表由契约枚举取键（编译期穷尽），
# Lowering 仍跑 Intrinsics ↔ 契约的一致性检查。
for f in \
  packages/shared/ir/lib/Vuna/Ir/RuntimeContract.vuna \
  packages/shared/ir/lib/Vuna/Ir/Sym.vuna \
  packages/shared/compiler-base/lib/Vunac/Base/RuntimeSym.vuna
do
  if [ ! -f "$f" ]; then
    echo "ir-boundary: missing $f (IR runtime contract)"
    fail=$((fail + 1))
  fi
done
if [ -f packages/shared/ir/lib/Vuna/Ir/Sym.vuna ] &&
  ! imports_of packages/shared/ir/lib/Vuna/Ir/Sym.vuna | grep -qE '^Vunac\.Base\.RuntimeSym$'; then
  echo "ir-boundary: Ir/Sym.vuna does not import Vunac.Base.RuntimeSym (table must be keyed by the contract)"
  fail=$((fail + 1))
fi
if [ -f "$LOWER" ] && ! imports_of "$LOWER" | grep -qE '^Vuna\.Ir\.(RuntimeContract|Sym)$'; then
  echo "ir-boundary: $LOWER does not import Vuna.Ir.RuntimeContract/Sym (contract conformance check must run)"
  fail=$((fail + 1))
fi

# 规则 9（native 后端）：`Native.Module` 必须消费 IR。
NATIVE_MODULE=packages/compiler/vunac-native/lib/Vuna/Target/Native/Module.vuna
if [ -f "$NATIVE_MODULE" ]; then
  if ! imports_of "$NATIVE_MODULE" | grep -qE '^Vuna\.Ir(\.|$)'; then
    echo "ir-boundary: $NATIVE_MODULE does not import Vuna.Ir (native backend must consume IR)"
    fail=$((fail + 1))
  fi
fi

# 规则 10（wasm 后端）：`Wasm.Module` 必须消费 IR。
WASM_MODULE=packages/tools/target-wasm/lib/Vuna/Target/Wasm/Module.vuna
if [ -f "$WASM_MODULE" ]; then
  if ! imports_of "$WASM_MODULE" | grep -qE '^Vuna\.Ir(\.|$)'; then
    echo "ir-boundary: $WASM_MODULE does not import Vuna.Ir (wasm backend must consume IR)"
    fail=$((fail + 1))
  fi
fi

# 规则 11（IR 模型层）：`Ir/Model.vuna` 的代码行（去注释）不得出现目标文本前缀
# （`v_` / `t_` / `C_` / `f_` / `Unit.`）：模型只装形状。
MODEL=packages/shared/ir/lib/Vuna/Ir/Model.vuna
if [ -f "$MODEL" ]; then
  if sed -e "s/--.*//" "$MODEL" | grep -qE "\"(v_|t_|C_|f_|Unit\.)"; then
    echo "ir-boundary: $MODEL contains target text (model layer must stay shape-only)"
    fail=$((fail + 1))
  fi
fi

if [ "$fail" -ne 0 ]; then
  echo "ir-boundary: FAIL ($fail violation(s))"
  exit 1
fi
echo "ir-boundary: OK"
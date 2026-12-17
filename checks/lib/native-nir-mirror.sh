#!/bin/sh
# checks.vuna-static / native-nir-mirror：`Native.Nir` 的指令面必须与 `Native.Model` 同形。
#
# `Nir` 是发射器产出的语言（帧槽是句柄），`Model` 是渲染 / 验证消费的语言（帧槽是序号）；
# `Nir -> Model` 是纯改名，所以两边的构造子必须**名字与形参一一对应**。这条关系在类型层
# 声明不出来：`lowerInstr` 只在自己的构造子上穷尽，`Model` 新增一个构造子时 `Nir` 仍然编译
# 通过（`GcRootSource` 漏项是同一类洞）。这里按文本对齐三组构造子。
#
# 唯一刻意的差异：`SlotRef` 在 `Model` 里拿序号（`Int`），在 `Nir` 里拿句柄（`Slot s`）。
# 两者都断言死，别处一律不允许不同。
set -eu
export LC_ALL=C

MODEL=packages/compiler/vunac-native/lib/Vuna/Target/Native/Model.vuna
NIR=packages/compiler/vunac-native/lib/Vuna/Target/Native/Nir.vuna

fail=0

# 取出 `export data NAME ... : Type where` 块的构造子，输出 `名字|形参 -> ... -> `（返回类型
# 去掉）：`s` 索引只是 `Nir` 的作用域参数，不影响形状。
ctors_of() {
  awk -v want="$2" '
    index($0, "export data " want) == 1 && index($0, ": Type where") > 0 { on = 1; next }
    on && /^  [A-Z][A-Za-z0-9]* : / {
      line = $0
      sub(/^ +/, "", line)
      name = line
      sub(/ :.*/, "", name)
      sig = line
      sub(/^[^:]*: /, "", sig)
      gsub(/Operand s/, "Operand", sig)
      gsub(/MemRef s/, "MemRef", sig)
      gsub(/Instr s/, "Instr", sig)
      gsub(/Slot s/, "Slot", sig)
      gsub(/Model\.Reg/, "Reg", sig)
      gsub(/Model\.ThreadBlockField/, "ThreadBlockField", sig)
      sub(/ -> Instr$/, "", sig)
      print name "|" sig
      next
    }
    on && /^$/ { on = 0 }
  ' "$1"
}

work=$(mktemp -d "${TMPDIR:-/tmp}/vuna-nir-mirror.XXXXXX")
trap 'rm -rf "$work"' EXIT INT TERM

for t in MemRef Operand Instr; do
  ctors_of "$MODEL" "$t" >"$work/model-$t"
  ctors_of "$NIR" "$t" | sed 's/^SlotRef|Slot -> MemRef$/SlotRef|Int -> MemRef/' >"$work/nir-$t"
  if [ ! -s "$work/model-$t" ]; then
    echo "native-nir-mirror: $MODEL 里没找到 $t 的构造子（块形状变了？）" >&2
    fail=1
  fi
  if ! cmp -s "$work/model-$t" "$work/nir-$t"; then
    echo "native-nir-mirror: $t 的构造子与 $MODEL 不同形" >&2
    diff -u "$work/model-$t" "$work/nir-$t" | sed -n '3,24p' >&2
    fail=1
  fi
done

# `SlotRef` 的载荷是唯一刻意的差异：序号 vs 句柄。
if ! grep -qx '  SlotRef : Int -> MemRef' "$MODEL"; then
  echo "native-nir-mirror: $MODEL 的 SlotRef 载荷不再是序号 Int" >&2
  fail=1
fi
if ! grep -qx '  SlotRef : Slot s -> MemRef s' "$NIR"; then
  echo "native-nir-mirror: $NIR 的 SlotRef 载荷不再是句柄 Slot s" >&2
  fail=1
fi

# 下降表逐个构造子一例：漏一个构造子（或写重复）都对不上。
for f in lowerMemRef:MemRef lowerOperand:Operand lowerInstr:Instr; do
  fn=${f%%:*}
  ty=${f##*:}
  want=$(ctors_of "$NIR" "$ty" | wc -l | tr -d '[:space:]')
  got=$(grep -c "^$fn" "$NIR" || true)
  if [ "$got" != "$want" ]; then
    echo "native-nir-mirror: $fn 有 $got 个分支，$ty 有 $want 个构造子" >&2
    fail=1
  fi
done

if [ "$fail" -ne 0 ]; then
  exit 1
fi
echo "native-nir-mirror: ok ($(ctors_of "$NIR" Instr | wc -l | tr -d '[:space:]') 个指令构造子)"

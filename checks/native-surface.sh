#!/bin/sh
# checks.vuna-native-surface：native 后端「平台面」的结构基线。
#
# 目的：这个后端不依赖 libc，平台知识（syscall 号、`.bss` 宿主缓冲、内核路径）就长在
# `Runtime.vuna` 里。基线把这张表**逐行摊平**，让任何平台面变化在 diff 里显形，而不是
# 淹没在 1700 行汇编模板里；改基线本身就是一次需要复核的动作。
#
# 抽三组（都与行号无关，纯重构不动基线）：
#   1. 每个 syscall 站点所在函数 + 给 `rax` 的 syscall 号（P1 之后是 `sysNr "name"`）；
#   2. `nativeBss` 里的宿主缓冲尺寸（路径/读/目录/栈下界等上限）；
#   3. 内核路径与 `VUNA_NATIVE_*` env 键（`/proc/self/exe`、`/bin/sh`、cgroup 等；
#      env 键的字面量在 `Vunac.Base.EnvVar`，这里按运行时用到的构造子回查）。
#
# 用法: sh checks/native-surface.sh OUT
#       sh checks/native-surface.sh --record
#   OUT       输出目录（由 vuna-dev checks 传入）
#   --record  确认漂移后把当前平台面原子写回 checks/data/native-surface.baseline（在仓库根执行）
#
# 由 vuna-dev checks 调用：cwd 是已暂存的工作树，$1 是输出目录。
set -eu

# 基线必须与宿主 locale 无关（排序 / 字符类）。
export LC_ALL=C

usage() {
  echo "usage: native-surface.sh OUT | native-surface.sh --record" >&2
  exit 2
}

RECORD=0
if [ "${1:-}" = --record ]; then
  [ "$#" -eq 1 ] || usage
  RECORD=1
else
  [ "$#" -eq 1 ] || usage
  OUT=$1
fi
SRC=packages/compiler/vunac-native/lib/Vuna/Target/Native/Runtime.vuna
LOG_SRC=packages/compiler/vunac-native/lib/Vuna/Target/Native/LogRuntime.vuna
ENV_SRC=packages/shared/compiler-base/lib/Vunac/Base/EnvVar.vuna
BASE=checks/data/native-surface.baseline

[ -f "$SRC" ] || {
  echo "native-surface: 缺少 $SRC" >&2
  exit 1
}
[ -f "$LOG_SRC" ] || {
  echo "native-surface: 缺少 $LOG_SRC" >&2
  exit 1
}
[ -f "$ENV_SRC" ] || {
  echo "native-surface: 缺少 $ENV_SRC" >&2
  exit 1
}

gen() {
  echo "# syscall sites（函数名: 该站点的 syscall 号）"
  awk '
    /^[A-Za-z][A-Za-z0-9]* : / { def = $1 }
    {
      # 单遍扫描：`rax` 的赋值与 syscall 站点按出现顺序消费（多站点行必须保序）。
      line = $0
      while (match(line, /IMov \(OpReg Rax\) \(OpImm (\(sysNr "[A-Za-z0-9_]+"\)|-?[0-9]+)\)|IBinReg "xor" Rax \(OpReg Rax\)|ISyscall/)) {
        start = RSTART
        len = RLENGTH
        seg = substr(line, start, len)
        line = substr(line, start + len)
        if (seg == "ISyscall") {
          sites[def] = sites[def] (sites[def] == "" ? "" : " ") (rax == "" ? "?" : rax)
          rax = ""
        } else if (seg == "IBinReg \"xor\" Rax (OpReg Rax)") {
          rax = "0"
        } else if (match(seg, /sysNr "[A-Za-z0-9_]+"/)) {
          rax = substr(seg, RSTART, RLENGTH)
          sub(/^sysNr /, "", rax)
        } else {
          rax = seg
          sub(/.*\(OpImm /, "", rax)
          sub(/\)$/, "", rax)
        }
      }
    }
    END {
      for (d in sites) printf "%-32s %s\n", d, sites[d]
    }
  ' "$SRC" "$LOG_SRC" | sort

  echo "# bss buffers（标签 字节数）"
  awk '
    /^nativeBss =/ { grab = 1 }
    grab {
      line = $0
      while (match(line, /NativeBss [A-Za-z0-9_]+ [0-9]+/)) {
        seg = substr(line, RSTART, RLENGTH)
        sub(/^NativeBss /, "", seg)
        print seg
        line = substr(line, RSTART + RLENGTH)
      }
      if ($0 ~ /nativeGcBss/) grab = 0
    }
  ' "$SRC" | sort
  awk '
    /^logBss =/ { grab = 1 }
    grab {
      line = $0
      while (match(line, /NativeBss [A-Za-z0-9_]+ [0-9]+/)) {
        seg = substr(line, RSTART, RLENGTH)
        sub(/^NativeBss /, "", seg)
        print seg
        line = substr(line, RSTART + RLENGTH)
      }
      if ($0 ~ /^[[:space:]]*\]/) grab = 0
    }
  ' "$LOG_SRC" | sort

  echo "# 内核路径 / env 键"
  {
    grep -o '"/[^"]*"' "$SRC" "$LOG_SRC"
    # 键名住在 `Vunac.Base.EnvVar`：取运行时用到的构造子，再回枚举查名字。
    grep -h -o 'envVarName EV[A-Za-z0-9]*' "$SRC" "$LOG_SRC" | awk -v src="$ENV_SRC" '
      NR == FNR {
        if (match($0, /^envVarName EV[A-Za-z0-9]* = "[^"]*"/)) {
          seg = substr($0, RSTART, RLENGTH)
          split(seg, parts, " ")
          name = parts[4]
          gsub(/"/, "", name)
          key[parts[2]] = name
        }
        next
      }
      { if ($2 in key) print key[$2] }
    ' "$ENV_SRC" -
    # 前缀常量不是变量，仍是字面量。
    grep -o '"VUNA_[^"]*"' "$SRC" "$LOG_SRC"
  } | sed 's/^[^:]*://; s/^"//; s/"$//' | grep -E '^(/.+|VUNA_.*)' | sort -u
}

# 确认漂移后重录基线：同目录临时文件 + mv，中途失败不留半份基线。
record_baseline() {
  rec=$(mktemp "$(dirname "$BASE")/.native-surface.baseline.XXXXXX")
  trap 'rm -f "$rec"' EXIT
  gen >"$rec"
  added=$(diff "$BASE" "$rec" | awk '/^> / { n++ } END { print n + 0 }')
  removed=$(diff "$BASE" "$rec" | awk '/^< / { n++ } END { print n + 0 }')
  keys=$(diff "$BASE" "$rec" | sed -n 's/^[<>] \([^ ][^ ]*\).*/\1/p' | sort -u | awk '
    { if (NR <= 6) out = out (NR == 1 ? "" : ", ") $0; else if (NR == 7) out = out ", …" }
    END { print out }')
  cmp -s "$BASE" "$rec" || mv "$rec" "$BASE"
  if [ "$added" -eq 0 ] && [ "$removed" -eq 0 ]; then
    echo "native-surface: recorded $BASE (no changes)"
  else
    echo "native-surface: recorded $BASE (+$added -$removed lines; changed: $keys)"
  fi
}

if [ "$RECORD" -eq 1 ]; then
  record_baseline
  exit 0
fi

mkdir -p "$OUT"
gen >"$OUT/actual"

if diff -u "$BASE" "$OUT/actual" >"$OUT/diff"; then
  echo "native-surface: ok"
else
  cat "$OUT/diff" >&2
  echo "native-surface: 平台面基线漂移（确认改动后跑 sh checks/native-surface.sh --record 重录 $BASE）" >&2
  exit 1
fi

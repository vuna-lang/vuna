#!/bin/sh
# checks.vuna-native-spawn-argv：spawn* 的 argv 按实际长度分配。
#
# 固定 scratch 时期，argv 指针数组只有 256 项：第 253 个实参起会覆盖字符串区，
# 子进程 execve 失败后以 127 退出，父进程看不到任何诊断。这条检查用**源码当前
# codegen**（`VUNA_ALT_NATIVE` = native 编译器）编译一个压测程序：`sh -c 'printf ok'`
# 后面带 N 个 60 字节实参，N 覆盖 1 / 253 / 1000 / 5000，要求每次都能正常输出。
#
# 用 native 编译器（`src-vunac`）而不是 `$VUNAC`（自举锚点）：锚点的运行期还是旧实现，工具面要等
# 下一次发布 / pin 才会带上新 runtime；源码回归必须看当前 codegen 编出来的产物。
set -eu

OUT=${1:?usage: native-spawn-argv.sh OUT}
: "${VUNA_ALT_NATIVE:?VUNA_ALT_NATIVE 未设置（自举出的 native 编译器）}"

WORK="$OUT/work"
mkdir -p "$WORK/app"
printf '[package]\nname = "spawn-argv"\n\n[dependencies]\nvuna-base = "%s/packages/shared/base"\n' \
  "$(pwd)" >"$WORK/vuna.toml"
cat >"$WORK/app/Main.vuna" <<'EOF'
module Main where

import Base
import Base.Data.List
import Base.Data.String
import Base.Effect.Console as Console
import Base.Effect.Process as Process

sixty : String
sixty = "012345678901234567890123456789012345678901234567890123456789"

many : Int -> List String
many n = if n <= 0 then [] else sixty :: many (n - 1)

main : Eff [ConsoleOp, ProcessOp] Int
main =
  do
    args <- selfArgs
    let isChild =
          case args of
            first :: _ => first == "child"
            [] => False
    if isChild then
      do
        _ <- consolePrint "child-ok"
        pure 0
    else
      do
        let n =
              case args of
                first :: _ => parseIntOr 0 first
                [] => 0
        h <- childSpawnPiped (append ["sh", "-c", "printf ok"] (many n))
        _ <- childRead h 16 (-1)
        code <- childWait h
        _ <- consolePrint ("spawn " ++ strFromInt n ++ " " ++ strFromInt code)
        hs <- childSpawn (append ["child"] (many n))
        codes <- childWait hs
        _ <- consolePrint ("self " ++ strFromInt n ++ " " ++ strFromInt codes)
        hp <- childSpawnPty 80 24 (append ["sh", "-c", "printf ok"] (many n))
        _ <- childRead hp 16 (-1)
        codep <- childWait hp
        _ <- consolePrint ("pty " ++ strFromInt n ++ " " ++ strFromInt codep)
        pure 0
EOF

PACK="$OUT/pack"
if ! "$VUNA_ALT_NATIVE" pack --target native --out "$PACK" "$WORK" >"$OUT/pack.log" 2>&1; then
  cat "$OUT/pack.log" >&2
  echo "native-spawn-argv: 构建失败" >&2
  exit 1
fi
PROG="$PACK/bin/spawn-argv"
[ -x "$PROG" ] || { echo "native-spawn-argv: 没有产物 $PROG" >&2; exit 1; }

for n in 1 253 1000 5000; do
  out=$("$PROG" "$n") || { echo "native-spawn-argv: n=$n 运行失败" >&2; exit 1; }
  case "$out" in
    *"spawn $n 0"*"self $n 0"*"pty $n 0"*) ;;
    *)
      echo "native-spawn-argv: n=$n 输出异常：$out" >&2
      exit 1
      ;;
  esac
done

echo "native-spawn-argv: ok"

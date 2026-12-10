#!/bin/sh
# checks.seed-selfhost：提交入库的 seed → stage0 → stage1 → stage2 的完整自举验证。
#
# 由 vuna-dev checks 调用：cwd 是已按 fileset 暂存的工作树，
# $1 是输出目录，$VUNA_SEED 是 packages.vunac-ocaml-seed 的二进制（由 Nix 注入）。
#
# 覆盖：seed TCB 断言、stage1 == stage2（文件集逐字节）、增量构建、两个行为抽查。
#
# rotation 是按需事件（触发条件见 docs/reference/bootstrap.md）：seed 落后于当前源码
# 不是失败，只输出滞后报告；唯一硬要求是旧 seed 能编译当前源码。
set -eu

OUT=${1:?usage: seed-selfhost.sh OUT}
OUT=$(CDPATH='' cd -- "$OUT" && pwd)
# 同一 OUT 可能被多次复用：先清掉上一轮的产物，避免旧的 s1 混进本次比较。
rm -rf "$OUT/s1" "$OUT/s2" "$OUT/b1" "$OUT/vuna-stage1" "$OUT/fact" "$OUT/dt_id" "$OUT/fact.vuna" "$OUT/dt_id.vuna" "$OUT/build2.log" "$OUT/build3.log" "$OUT/seed-lag.txt"
: "${VUNA_SEED:?VUNA_SEED 未设置}"
# 包上下文取代 `--root`；由种子构建的 stage1 在仓库根，base 由 VUNA_BASE 显式给出。
export VUNA_BASE="$PWD/packages/base"
# 接口影子写同理：这一级的 store 不会再被读，接口计算与落盘是纯开销。
export VUNA_IFACE_WRITE=0

# 提交入库的 seed 只能含 compiler 闭包（工具链与 dynamic codegen 都不在 TCB 里）。
sh nix/seed/tcb-check.sh nix/seed/forbidden.txt seed-ocaml
# 完整 allowlist：seed-ocaml/ 的文件集必须与 nix/seed/files.txt 逐项一致（多/少/换文件都报错）。
sh nix/seed/tcb-allowlist.sh nix/seed/files.txt seed-ocaml

# 闭包数量断言：只靠黑名单时 seed 静默缩水（漏模块）仍会绿；数量从
# `nix/seed/files.txt`（由 seed rotation 自动同步）里的 `.ml` 行推导。
EXPECTED_SEED_ML=$(grep -c '\.ml$' nix/seed/files.txt)
ACTUAL_SEED_ML=$(find seed-ocaml -path seed-ocaml/.vuna-build -prune -o -type f -name '*.ml' -print | wc -l | tr -d ' ')
if [ "$ACTUAL_SEED_ML" != "$EXPECTED_SEED_ML" ]; then
  echo "seed-selfhost: seed-ocaml 闭包 .ml 数量 $ACTUAL_SEED_ML != 期望 $EXPECTED_SEED_ML（seed 缩水或 seed-files.txt 过期；重新 rotation）" >&2
  exit 1
fi

# 种子对 compiler 包分离编译 → stage1 源码集。
# 与 nix/seed/rotate.sh 用同一入口（只 codegen、不链接），保证 seed-ocaml/ 与 s1 可比。
# 两遍各自全新的包状态目录：harness 的共享 store 可能带着别的编译器写的接口，
# 让 seed / stage1 走不同的摘要路径（rotation 也出于同一原因隔离）。
export VUNA_PKG_STATE="$PWD/.seed-selfhost-state-a"
"$VUNA_SEED" pack --no-compile --target ocaml --out "$OUT/s1" packages/vunac
sh nix/seed/tcb-check.sh nix/seed/forbidden.txt "$OUT/s1"

# rotation 按需：seed 与当前源码的生成结果可以不同（信任锚点允许滞后）。
# 这里只报告差异规模，供判断何时 rotation；不同步不阻塞。
# fixed point（下面的 s1 == s2）仍然证明当前源码被旧 seed 编译后自洽。
total_seed_files=$(find seed-ocaml -path seed-ocaml/.vuna-build -prune -o -type f -print | wc -l | tr -d ' ')
lag_lines=$(LC_ALL=C diff -rq -x .vuna-build seed-ocaml "$OUT/s1" 2>/dev/null | wc -l | tr -d ' ')
if [ "$lag_lines" = "0" ]; then
  printf 'seed-selfhost: seed 与当前源码生成结果一致\n'
else
  printf 'seed-selfhost: seed 滞后：%s/%s 个文件与当前源码生成结果不同（rotation 按需，不阻塞；见 docs/reference/bootstrap.md）\n' \
    "$lag_lines" "$total_seed_files"
fi
{
  printf 'seed_total_files=%s\n' "$total_seed_files"
  printf 'seed_lag_lines=%s\n' "$lag_lines"
  if [ -f nix/seed/rotation.txt ]; then
    printf 'rotation_meta=present\n'
    sed -n -e 's/^rotated_at=/rotated_at=/p' -e 's/^source_digest=/source_digest=/p' -e 's/^git_commit=/git_commit=/p' nix/seed/rotation.txt
  else
    printf 'rotation_meta=missing\n'
  fi
} >"$OUT/seed-lag.txt"

# 在副本里构建 stage1，避免构建产物污染文件集比较。
cp -r "$OUT/s1" "$OUT/b1"
( cd "$OUT/b1" && sh build.sh ../vuna-stage1 )

# stage1 再生成 → stage2 源码集；两者逐字节一致。
export VUNA_PKG_STATE="$PWD/.seed-selfhost-state-b"
"$OUT/vuna-stage1" pack --no-compile --target ocaml --out "$OUT/s2" packages/vunac
diff -r "$OUT/s1" "$OUT/s2"
sh nix/seed/tcb-check.sh nix/seed/forbidden.txt "$OUT/s2"

# 行为抽查：stage1 编译器（DT split codegen）编译并运行一个程序。
# compile 产目录（Main.ml + build.sh），用 build.sh 链接出可执行文件。
cp packages/vunac/test/cases/run/family/12_fact/12_fact.vuna "$OUT/fact.vuna"
"$OUT/vuna-stage1" compile "$OUT/fact.vuna" "$OUT/fact"
sh "$OUT/fact/build.sh" fact
test "$("$OUT/fact/fact")" = "120"

# DT 行为抽查：Pi 类型与擦除 codegen（唯一 codegen 路径）在 seed 构建的 stage1 上可用。
cp packages/vunac/test/cases/dt/family/01_id/01_id.vuna "$OUT/dt_id.vuna"
"$OUT/vuna-stage1" compile "$OUT/dt_id.vuna" "$OUT/dt_id"
sh "$OUT/dt_id/build.sh" dt_id
test "$("$OUT/dt_id/dt_id")" = "42"

# 增量构建：无改动时 build.sh 不重编任何模块（只链接）；touch 一个模块只重编它。
( cd "$OUT/b1" && sh build.sh ../vuna-stage1 ) >"$OUT/build2.log"
! grep -q '^compile ' "$OUT/build2.log"
# build.sh 按内容哈希（不是 mtime）判增量——touch 不触发重编，改内容才触发。
printf "\n(* seed-selfhost incremental probe *)\n" >> "$OUT/b1/Base/Data/List.ml"
( cd "$OUT/b1" && sh build.sh ../vuna-stage1 ) >"$OUT/build3.log"
grep -q '^compile B_dData_dList' "$OUT/build3.log"
! grep -q '^compile Vuna_runtime' "$OUT/build3.log"
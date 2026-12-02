#!/bin/sh
# checks.seed-native-selfhost：seed-native → stage0 → stage1 → stage2 的 fixed point 验证。
#
# 由 nix/checks/default.nix 的 mkCheck 调用：cwd 是已按 fileset 暂存的工作树，
# $1 是输出目录，$VUNA_SEED 是 packages.vuna-native-seed 的二进制（由 Nix 注入），
# $VUNA_TARGET_NATIVE 是 native 后端插件目录（seed 自己重生成时需要）。
#
# rotation 按需：seed 落后于当前源码只报告滞后，不失败；硬要求是旧 seed 能编译当前源码。
set -eu

OUT=${1:?usage: seed-native-selfhost.sh OUT}
: "${VUNA_SEED:?VUNA_SEED 未设置}"
: "${VUNA_TARGET_NATIVE:?VUNA_TARGET_NATIVE 未设置}"
export VUNA_BASE="$PWD/packages/base"
export VUNA_IFACE_WRITE=0
export VUNA_EXEC_PATH="$VUNA_TARGET_NATIVE"

sh nix/seed/tcb-check.sh nix/seed/forbidden.txt seed-native
sh nix/seed/tcb-allowlist.sh nix/seed/files-native.txt seed-native

EXPECTED_SEED_S=$(grep -c '\.s$' nix/seed/files-native.txt)
ACTUAL_SEED_S=$(find seed-native -type f -name '*.s' | wc -l | tr -d ' ')
if [ "$ACTUAL_SEED_S" != "$EXPECTED_SEED_S" ]; then
  echo "seed-native-selfhost: seed-native 闭包 .s 数量 $ACTUAL_SEED_S != 期望 $EXPECTED_SEED_S" >&2
  exit 1
fi

# stage0 对 compiler 包生成 stage1 文件集。
"$VUNA_SEED" pack --no-compile --target native --out s1 packages/compiler
sh nix/seed/tcb-check.sh nix/seed/forbidden.txt s1

total_seed_files=$(find seed-native -type f | wc -l | tr -d ' ')
lag_lines=$(LC_ALL=C diff -rq seed-native s1 2>/dev/null | wc -l | tr -d ' ')
if [ "$lag_lines" = "0" ]; then
  printf 'seed-native-selfhost: seed 与当前源码生成结果一致\n'
else
  printf 'seed-native-selfhost: seed 滞后：%s/%s 个文件与当前源码生成结果不同（rotation 按需，不阻塞）\n' \
    "$lag_lines" "$total_seed_files"
fi
{
  printf 'seed_total_files=%s\n' "$total_seed_files"
  printf 'seed_lag_lines=%s\n' "$lag_lines"
  if [ -f nix/seed/rotation-native.txt ]; then
    printf 'rotation_meta=present\n'
    sed -n -e 's/^rotated_at=/rotated_at=/p' -e 's/^source_digest=/source_digest=/p' -e 's/^git_commit=/git_commit=/p' nix/seed/rotation-native.txt
  else
    printf 'rotation_meta=missing\n'
  fi
} >"$OUT/seed-lag.txt"

# 在副本里构建 stage1，避免 bin/ 与 build/ 污染文件集比较。
cp -r s1 b1
( cd b1 && sh build.sh )
cp b1/bin/vuna-compiler vuna-stage1

# stage1 再生成 → stage2；两者逐字节一致。
VUNA_EXEC_PATH="$VUNA_TARGET_NATIVE" ./vuna-stage1 pack --no-compile --target native --out s2 packages/compiler
diff -r s1 s2
sh nix/seed/tcb-check.sh nix/seed/forbidden.txt s2
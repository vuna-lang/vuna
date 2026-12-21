#!/usr/bin/env bash
# 录制本机读数（不进仓库）。
#
# 读数只用于与上一版发布对比；本机录制是「和上一次自己的读数比」的口径（同机绝对值可比），
# 发布流水线产出的读数另走 Release 资产。录制结果写在 `~/.vuna/readings/local/`，
# `bench/*.sh --check` 在没有发布读数时自动用它。
#
# 用法（仓库根目录）：
#   bash bench/record.sh                 # programs + obs + bootstrap + compiler + native
#   bash bench/record.sh --only programs
#   bash bench/record.sh --quick         # programs 用 runs=1/warmup=0
#   bash bench/record.sh --out DIR       # 指定输出目录（默认 $VUNA_READINGS_LOCAL_DIR）
#
# 基准编译器固定为 stage2（发布物 stage3 == stage2 的固定点口径；默认
# ./result-stage2/bin/vuna，先 `nix build .#src-vuna-stage2 --out-link result-stage2`）。
set -euo pipefail

ROOT=$(cd "$(dirname "$0")/.." && pwd)
cd "$ROOT"

VUNA_BIN=${VUNA:-$ROOT/result-stage2/bin/vuna}
OUT=${VUNA_READINGS_LOCAL_DIR:-$HOME/.vuna/readings/local}
ONLY=""
QUICK=0

usage() {
  cat <<'EOF'
usage: record [options]

options:
  --vuna PATH      被测 vuna（默认 $VUNA 或 ./result-stage2/bin/vuna）
  --only NAME      只录制一项：programs / obs / bootstrap / compiler / native（可重复）
  --out DIR        输出目录（默认 $VUNA_READINGS_LOCAL_DIR 或 ~/.vuna/readings/local）
  --quick          programs 用 --runs 1 --warmup 0（只做冒烟）
  -h, --help       显示帮助
EOF
}

die() {
  printf 'record: %s\n' "$*" >&2
  exit 2
}

while [ $# -gt 0 ]; do
  case $1 in
    --vuna)
      [ $# -ge 2 ] || die "--vuna needs a value"
      VUNA_BIN=$2
      shift 2
      ;;
    --vuna=*)
      VUNA_BIN=${1#*=}
      shift
      ;;
    --out)
      [ $# -ge 2 ] || die "--out needs a value"
      OUT=$2
      shift 2
      ;;
    --out=*)
      OUT=${1#*=}
      shift
      ;;
    --only)
      [ $# -ge 2 ] || die "--only needs a value"
      ONLY="$ONLY $2"
      shift 2
      ;;
    --only=*)
      ONLY="$ONLY ${1#*=}"
      shift
      ;;
    --quick)
      QUICK=1
      shift
      ;;
    -h | --help)
      usage
      exit 0
      ;;
    *) die "unknown argument: $1 (try --help)" ;;
  esac
done

selected() {
  case " $ONLY " in
    *" $1 "*) return 0 ;;
    *) [ -z "$ONLY" ] && return 0 || return 1 ;;
  esac
}

[ -x "$VUNA_BIN" ] || die "vuna not found: $VUNA_BIN（先 nix build .#src-vuna-stage2 --out-link result-stage2）"
VUNA_BIN=$(cd "$(dirname "$VUNA_BIN")" && pwd)/$(basename "$VUNA_BIN")
mkdir -p "$OUT"
OUT=$(cd "$OUT" && pwd)

if selected programs; then
  echo "== programs =="
  if [ "$QUICK" = 1 ]; then
    bash bench/run.sh --compiler "$VUNA_BIN" --target native --runs 1 --warmup 0 \
      --json "$OUT/programs.json"
  else
    bash bench/run.sh --compiler "$VUNA_BIN" --target native --runs 5 --warmup 2 \
      --json "$OUT/programs.json"
  fi
fi

if selected bootstrap; then
  echo "== bootstrap =="
  VUNA="$VUNA_BIN" VUNA_STAGE0="$VUNA_BIN" \
    bash bench/bootstrap.sh --quick --json "$OUT/bootstrap.json"
fi

if selected compiler; then
  echo "== compiler =="
  bash bench/compiler.sh --compiler "$VUNA_BIN" --runs 3 --save-baseline \
    --baseline "$OUT/compiler.json"
fi

if selected obs; then
  echo "== obs =="
  bash bench/run.sh --obs --compiler "$VUNA_BIN" --target native \
    --json "$OUT/obs.json"
fi

if selected native; then
  echo "== native =="
  if [ -x "${VUNA_NATIVE:-$ROOT/result-native/bin/vuna}" ]; then
    bash bench/native.sh --full --growth --runs 3 --json "$OUT/native.json"
  else
    echo "skip native: 先 nix build .#src-vuna --out-link result-native"
  fi
fi

echo "== 录制到 $OUT =="
ls -1 "$OUT"

#!/usr/bin/env bash
# 录制本机读数（不进仓库）。
#
# 读数只用于与上一版发布对比；本机录制是「和上一次自己的读数比」的口径（同机绝对值可比），
# 发布流水线产出的读数另走 Release 资产。录制结果写在 `~/.vuna/readings/local/`，
# `bench/*.sh --check` 在没有发布读数时自动用它。
#
# 用法（仓库根目录）：
#   bash bench/record.sh                 # programs + bootstrap + compiler + artifacts + native
#   bash bench/record.sh --only programs
#   bash bench/record.sh --quick         # programs 用 runs=1/warmup=0
#   bash bench/record.sh --out DIR       # 指定输出目录（默认 $VUNA_READINGS_LOCAL_DIR）
#
# 需要固定的 vuna 二进制（默认 ./result/bin/vuna；先 `nix build .#vuna --out-link result`）。
set -euo pipefail

ROOT=$(cd "$(dirname "$0")/.." && pwd)
cd "$ROOT"

VUNA_BIN=${VUNA:-$ROOT/result/bin/vuna}
DEV_BIN=${VUNA_DEV:-}
OUT=${VUNA_READINGS_LOCAL_DIR:-$HOME/.vuna/readings/local}
ONLY=""
QUICK=0

usage() {
  cat <<'EOF'
usage: record [options]

options:
  --vuna PATH      被测 vuna（默认 $VUNA 或 ./result/bin/vuna）
  --dev PATH       被测 vuna-dev（map 基准用；默认 ./result-dev/bin/vuna-dev 或 PATH）
  --only NAME      只录制一项：programs / bootstrap / compiler / artifacts / native（可重复）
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
    --dev)
      [ $# -ge 2 ] || die "--dev needs a value"
      DEV_BIN=$2
      shift 2
      ;;
    --dev=*)
      DEV_BIN=${1#*=}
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

[ -x "$VUNA_BIN" ] || die "vuna not found: $VUNA_BIN（先 nix build .#vuna --out-link result）"
VUNA_BIN=$(cd "$(dirname "$VUNA_BIN")" && pwd)/$(basename "$VUNA_BIN")
if [ -z "$DEV_BIN" ]; then
  if [ -x "$ROOT/result-dev/bin/vuna-dev" ]; then
    DEV_BIN=$ROOT/result-dev/bin/vuna-dev
  else
    DEV_BIN=$(command -v vuna-dev || true)
  fi
fi
if [ -n "$DEV_BIN" ]; then
  DEV_BIN=$(cd "$(dirname "$DEV_BIN")" && pwd)/$(basename "$DEV_BIN")
fi
mkdir -p "$OUT"
OUT=$(cd "$OUT" && pwd)

# 编译编译器闭包时需要构建期生成的 CoreState / CoreSurface；优先复用调用方注入的路径。
CORE_STATE=${VUNA_CORE_STATE:-}
if [ -z "$CORE_STATE" ] && command -v nix >/dev/null 2>&1; then
  CORE_STATE=$(nix build .#src-vuna-core-state --no-link --print-out-paths 2>/dev/null | tail -n 1 || true)
fi

if selected programs; then
  echo "== programs =="
  if [ "$QUICK" = 1 ]; then
    bash bench/run.sh --compiler "$VUNA_BIN" --target all --runs 1 --warmup 0 \
      --json "$OUT/programs.json"
  else
    bash bench/run.sh --compiler "$VUNA_BIN" --target all --runs 5 --warmup 2 \
      --json "$OUT/programs.json"
  fi
fi

if selected bootstrap; then
  echo "== bootstrap =="
  VUNA="$VUNA_BIN" VUNA_BOOTSTRAP="$VUNA_BIN" VUNA_CORE_STATE="$CORE_STATE" \
    bash bench/bootstrap.sh --quick --json "$OUT/bootstrap.json"
fi

if selected compiler; then
  echo "== compiler =="
  [ -n "$DEV_BIN" ] || die "vuna-dev not found（先 nix build .#vuna-dev --out-link result-dev，或 --dev PATH）"
  bash bench/compiler.sh --compiler "$VUNA_BIN" --dev "$DEV_BIN" --runs 3 --save-baseline \
    --baseline "$OUT/compiler.json"
fi

if selected artifacts; then
  echo "== artifacts =="
  VUNA_CORE_STATE="$CORE_STATE" bash bench/artifact.sh --compiler "$VUNA_BIN" --runs 3 \
    --json "$OUT/artifacts.json"
fi

if selected native; then
  echo "== native =="
  if [ -x "${VUNA_NATIVE:-$ROOT/result-native/bin/vunac}" ]; then
    bash bench/native.sh --full --growth --runs 3 --json "$OUT/native.json"
  else
    echo "skip native: 先 nix build .#src-vunac --out-link result-native"
  fi
fi

echo "== 录制到 $OUT =="
ls -1 "$OUT"

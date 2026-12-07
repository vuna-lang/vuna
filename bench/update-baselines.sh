#!/usr/bin/env bash
# 统一重标 bench/baselines/ 下的基线。
#
# 用法（仓库根目录）：
#   sh bench/update-baselines.sh                 # programs + bootstrap + compiler + artifacts + native + native-selfhost
#   sh bench/update-baselines.sh --only programs
#   sh bench/update-baselines.sh --quick         # programs 用 runs=1/warmup=0
#
# 需要固定的 vuna 二进制（默认 ./result/bin/vuna；先 `nix build .#vuna --out-link result`）。
set -euo pipefail

ROOT=$(cd "$(dirname "$0")/.." && pwd)
cd "$ROOT"

VUNA_BIN=${VUNA:-$ROOT/result/bin/vuna}
DEV_BIN=${VUNA_DEV:-}
ONLY=""
QUICK=0

usage() {
  cat <<'EOF'
usage: update-baselines [options]

options:
  --vuna PATH      被测 vuna（默认 $VUNA 或 ./result/bin/vuna）
  --dev PATH       被测 vuna-dev（map 基准用；默认 ./result-dev/bin/vuna-dev 或 PATH）
  --only NAME      只重标一项：programs / bootstrap / compiler / artifacts / native / native-selfhost（可重复）
  --quick          programs 用 --runs 1 --warmup 0（只做冒烟）
  -h, --help       显示帮助
EOF
}

die() { printf 'update-baselines: %s\n' "$*" >&2; exit 2; }

while [ $# -gt 0 ]; do
  case $1 in
    --vuna) [ $# -ge 2 ] || die "--vuna needs a value"; VUNA_BIN=$2; shift 2 ;;
    --vuna=*) VUNA_BIN=${1#*=}; shift ;;
    --dev) [ $# -ge 2 ] || die "--dev needs a value"; DEV_BIN=$2; shift 2 ;;
    --dev=*) DEV_BIN=${1#*=}; shift ;;
    --only) [ $# -ge 2 ] || die "--only needs a value"; ONLY="$ONLY $2"; shift 2 ;;
    --only=*) ONLY="$ONLY ${1#*=}"; shift ;;
    --quick) QUICK=1; shift ;;
    -h|--help) usage; exit 0 ;;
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
mkdir -p "$ROOT/bench/baselines"

if selected programs; then
  echo "== programs =="
  if [ "$QUICK" = 1 ]; then
    bash bench/run.sh --compiler "$VUNA_BIN" --target all --runs 1 --warmup 0 \
      --json bench/baselines/programs.json
  else
    bash bench/run.sh --compiler "$VUNA_BIN" --target all --runs 5 --warmup 2 \
      --json bench/baselines/programs.json
  fi
fi

if selected bootstrap; then
  echo "== bootstrap =="
  bash bench/bootstrap.sh --quick --json bench/baselines/bootstrap.json
fi

if selected compiler; then
  echo "== compiler =="
  [ -n "$DEV_BIN" ] || die "vuna-dev not found（先 nix build .#vuna-dev --out-link result-dev，或 --dev PATH）"
  bash bench/compiler.sh --compiler "$VUNA_BIN" --dev "$DEV_BIN" --runs 3 --save-baseline \
    --baseline bench/baselines/compiler.json
fi

if selected artifacts; then
  echo "== artifacts =="
  bash bench/artifact.sh --compiler "$VUNA_BIN" --runs 3 \
    --json bench/baselines/artifacts.json
fi

if selected native; then
  echo "== native =="
  if [ -x "${VUNA_NATIVE:-$ROOT/result-native/bin/vuna-compiler}" ]; then
    bash bench/native.sh --full --growth --runs 3 --json bench/baselines/native.json
  else
    echo "skip native: 先 nix build .#vuna-native-compiler-with-native --out-link result-native"
  fi
fi

if selected native-selfhost; then
  echo "== native-selfhost =="
  if [ -x "${VUNA_NATIVE:-$ROOT/result-native/bin/vuna-compiler}" ] && \
     [ -x "${VUNA_OCAML:-$ROOT/result-compiler/bin/vuna-compiler}" ]; then
    if [ "$QUICK" = 1 ]; then
      bash bench/native-selfhost.sh --runs 1 --json bench/baselines/native-selfhost.json --selfhost
    else
      bash bench/native-selfhost.sh --runs 3 --json bench/baselines/native-selfhost.json --selfhost
    fi
  else
    echo "skip native-selfhost: 先 nix build .#vuna-native-compiler-with-native --out-link result-native 与 .#vuna-ocaml-compiler --out-link result-compiler"
  fi
fi

echo "== baselines =="
git status --short bench/baselines || true
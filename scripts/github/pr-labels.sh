#!/usr/bin/env bash
# 从改动路径派生 PR 的 kind + `c:<pkg>` 标签。
#
# 用法:
#   git diff --name-only origin/main...HEAD | scripts/github/pr-labels.sh
#   scripts/github/pr-labels.sh --base origin/main
#   scripts/github/pr-labels.sh packages/shared/vunac-frontend/lib/Vunac/Frontend/Parser.vuna
#
# 输出一行一个标签，已排序去重：`code` / `test` / `ci` / `docs` / `meta` / `bootstrap`
# 加 `c:<pkg>`。标签只做展示；门禁选择由 `vuna-gate verify --changed` 用包图计算。
#
# `--base` 优先调用 `vuna-dev changed --base REV --json`（按 lexer 判定注释-only），
# 工具不可用时退回路径映射；只给路径时也走路径映射。
set -euo pipefail

ROOT=$(CDPATH='' cd -- "$(dirname -- "$0")/../.." && pwd)

usage() {
  sed -n '2,13p' "$0" | sed 's/^# \{0,1\}//'
}

if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
  usage
  exit 0
fi

base=""
args=()
while [ $# -gt 0 ]; do
  case "$1" in
    --base)
      base=${2:?--base 需要 REV}
      shift
      ;;
    --)
      shift
      args+=("$@")
      break
      ;;
    -*)
      echo "pr-labels: 未知参数 $1" >&2
      usage >&2
      exit 2
      ;;
    *)
      args+=("$1")
      ;;
  esac
  shift
done

declare -A seen=()
add() {
  [ -n "${1:-}" ] || return 0
  seen["$1"]=1
}

# 工作区成员包（目录名）；非成员目录不产生 `c:*`，避免标签表漂移。
declare -A members=()
while IFS= read -r member; do
  [ -n "$member" ] || continue
  members["$member"]=1
done < <(
  sed -n '/^\[workspace\]/,/^\[/p' "$ROOT/vuna.toml" \
    | tr ',' '\n' \
    | sed -n 's/.*"packages\/\([^"/]*\)".*/\1/p'
)

add_pkg() {
  if [ -n "${members[$1]:-}" ]; then
    add "c:$1"
  fi
}

add_kind() {
  case "$1" in
    code | app) add code ;;
    test) add test ;;
    ci) add ci ;;
    docs) add docs ;;
    meta) add meta ;;
    bootstrap) add bootstrap ;;
  esac
}

classify_path() {
  local file=$1 pkg rel
  case "$file" in
    bootstrap.lock)
      add bootstrap
      ;;
    .github/* | .githooks/* | nix/* | checks/* | scripts/* | flake.nix | flake.lock)
      add ci
      ;;
    docs/* | .agents/*)
      add docs
      ;;
    bench/* | test/* | tests/*)
      add test
      ;;
    packages/*)
      # `packages/<region>/<pkg>/...`：先跳过区域段。
      rel=${file#packages/}
      rel=${rel#*/}
      pkg=${rel%%/*}
      rel=${rel#*/}
      case "$rel" in
        tests/*)
          add test
          add_pkg "$pkg"
          ;;
        lib/* | app/* | vuna.toml)
          add code
          add_pkg "$pkg"
          ;;
        *.md)
          add docs
          ;;
        *)
          add meta
          ;;
      esac
      ;;
    *.md)
      add docs
      ;;
    vscode/* | wasm-host/*)
      add code
      ;;
    *)
      add meta
      ;;
  esac
}

# 优先用分类器：kind 已按 lexer 细化，`files[].kind` 能排除注释-only 的包。
tool="${VUNA_DEV:-}"
if [ -z "$tool" ] && command -v vuna-dev >/dev/null 2>&1; then
  tool=vuna-dev
fi

used_classifier=0
if [ -n "$base" ] && [ -n "$tool" ] && command -v jq >/dev/null 2>&1; then
  json=$("$tool" changed --base "$base" --json 2>/dev/null | grep '^{' | tail -n 1 || true)
  if [ -n "$json" ]; then
    used_classifier=1
    while IFS= read -r kind; do
      add_kind "$kind"
    done < <(printf '%s' "$json" | jq -r '.kinds[]?')
    while IFS= read -r path; do
      case "$path" in
        packages/*)
          rel=${path#packages/}
          rel=${rel#*/}
          add_pkg "${rel%%/*}"
          ;;
      esac
    done < <(printf '%s' "$json" | jq -r '.files[]? | select(.kind == "code" or .kind == "app" or .kind == "test") | .path')
  fi
fi

if [ "$used_classifier" -eq 0 ]; then
  if [ -n "$base" ]; then
    while IFS= read -r file; do
      classify_path "$file"
    done < <(git diff --name-only "$base")
  elif [ "${#args[@]}" -gt 0 ]; then
    for file in "${args[@]}"; do
      classify_path "$file"
    done
  else
    while IFS= read -r file; do
      classify_path "$file"
    done
  fi
fi

if [ "${#seen[@]}" -eq 0 ]; then
  exit 0
fi

printf '%s\n' "${!seen[@]}" | sort
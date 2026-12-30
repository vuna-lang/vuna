#!/bin/sh
# 用自举锚点（stage0）构建当前源码的 stage1，供 PR 门禁使用。
#
# 与 `nix/build/compilers.nix` 的 chainStage 保持着同一套产物布局，但直接在仓库根构建，
# 并把包状态留在 `VUNA_PKG_STATE` 指定的位置，方便 CI 跨 job / PR 复用 stage0 的
# ElabUnit / ModuleIR / ModuleASM 产物（缓存键由 stage0 的 cache-tag / build-id 与源码
# 语义摘要决定；构建路径跨 CI 运行保持稳定，避免嵌套在源码位置里的绝对路径漂移）。
# 不要设置 `VUNA_ELAB_FULL` / `VUNA_IFACE_WRITE_OFF`，否则增量缓存会失效。
#
# 用法: scripts/ci/build-stage1.sh OUTDIR
#   VUNA_PKG_STATE 非空时复用/写回该状态目录；否则用临时目录。
set -eu

out=${1:?usage: build-stage1.sh OUTDIR}
root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
cd "$root"

case "$out" in
  /*) ;;
  *) out="$(pwd)/$out" ;;
esac

VUNA_REPO_ROOT="$root"
export VUNA_REPO_ROOT
# shellcheck source=budgets.sh
. "$root/scripts/ci/budgets.sh"

work=$(mktemp -d "${TMPDIR:-/tmp}/vuna-stage1.XXXXXX")
version_file="$root/packages/compiler/lib/Compiler/Common/Version.vuna"
version_backup="$work/Version.vuna"
cp "$version_file" "$version_backup"
cleanup() {
  cp "$version_backup" "$version_file" 2>/dev/null || true
  rm -rf "$work"
}
trap cleanup EXIT HUP INT TERM

version_module=$(nix build --no-link --print-out-paths .#src-vuna-version-module)
anchor=$(nix build --no-link --print-out-paths .#release-vuna)
anchor_bin="$anchor/bin/vuna"
[ -x "$anchor_bin" ] || {
  echo "build-stage1: 锚点缺少 bin/vuna：$anchor" >&2
  exit 1
}

cp "$version_module/Version.vuna" "$version_file"

if [ -n "${VUNA_PKG_STATE:-}" ]; then
  state=$VUNA_PKG_STATE
else
  state="$work/state"
fi
mkdir -p "$state"
VUNA_PKG_STATE="$state"
export VUNA_PKG_STATE
unset VUNA_ELAB_FULL VUNA_IFACE_WRITE_OFF

# 构建日志与观察数据：info 日志只开驱动层（避开 Lowering.Program 的逐 unit 输出），
# CompilerObs trace 写到临时目录；调用方已设置的 VUNA_OBS / VUNA_OBS_FILE / VUNA_OBS_DIR 优先。
if [ -z "${VUNA_OBS_FILE:-}" ] && [ -z "${VUNA_OBS_DIR:-}" ]; then
  mkdir -p "$work/obs"
  VUNA_OBS_DIR="$work/obs"
fi
if [ -n "${VUNA_OBS_FILE:-}" ]; then
  export VUNA_OBS_FILE
fi
if [ -n "${VUNA_OBS_DIR:-}" ]; then
  export VUNA_OBS_DIR
fi
if [ -z "${VUNA_OBS:-}" ]; then
  VUNA_OBS=1
fi
export VUNA_OBS
export VUNA_LOG=info
export VUNA_LOG_SCOPE=Compiler.Driver.Compile,Compiler.Driver.Target

summarize_obs() {
  obs_target=${VUNA_OBS_FILE:-${VUNA_OBS_DIR:-}}
  if [ -n "$obs_target" ]; then
    sh "$root/scripts/ci/summarize-obs.sh" "$obs_target" >&2 || true
  fi
}

mkdir -p "$work/out"
echo "build-stage1: $("$anchor_bin" --version 2>/dev/null || echo "$anchor") 构建 $root ..." >&2
build_rc=0
"$anchor_bin" build --out "$work/out" packages/vuna || build_rc=$?
if [ "$build_rc" -ne 0 ]; then
  summarize_obs
  echo "build-stage1: vuna build 失败（exit $build_rc）" >&2
  exit "$build_rc"
fi

bin=$(find "$work/out" -type f -path '*/bin/*' | head -n 1)
[ -n "$bin" ] || {
  echo "build-stage1: build 没有产出可执行文件" >&2
  exit 1
}

rm -rf "$out"
mkdir -p "$out/bin" "$out/lib/vuna/packages"
cp "$bin" "$out/bin/vuna"
chmod 0755 "$out/bin/vuna"
buildid=$(find "$work/out" -type f -name build-id | head -n 1)
if [ -n "$buildid" ]; then
  cp "$buildid" "$out/lib/vuna/build-id"
fi
sha256sum "$out/bin/vuna" | cut -d' ' -f1 >"$out/lib/vuna/cache-tag"
printf 'layout = 1\n' >"$out/lib/vuna/layout"
for pkg in prelude base test; do
  mkdir -p "$out/lib/vuna/packages/$pkg"
  cp -r "packages/$pkg/." "$out/lib/vuna/packages/$pkg/"
done
find "$out/lib/vuna/packages" -type d \
  \( -name .vuna -o -name .vuna-build -o -name .output -o -name .case-tmp \) \
  -prune -exec rm -rf {} +
cat >"$out/lib/vuna/default-packages.toml" <<'EOF'
# vuna home 默认包清单：三个默认角色到安装目录内包目录的映射。
[packages]
prelude = "lib/vuna/packages/prelude"
base = "lib/vuna/packages/base"
test = "lib/vuna/packages/test"
EOF
summarize_obs
printf '%s\n' "stage1=$out"

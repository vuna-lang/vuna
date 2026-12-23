#!/bin/sh
# 打包自举链的发布产物：只有一个 vuna 归档。
#
# 用法（仓库根目录，链跑完、`bootstrap/` 已生成后）：
#   scripts/release/package.sh --version V --build-version B --out DIR
#
# 输入是 `scripts/release/bootstrap.sh` 的输出目录 `bootstrap/`；产物写进 DIR：
#   vuna-<V>-x86_64-linux.tar.zst     bin/vuna + lib/vuna/（身份与包源码）
set -eu

version=""
build_version=""
out="."

while [ $# -gt 0 ]; do
  case $1 in
    --version)
      [ $# -ge 2 ] || {
        echo "package: --version 需要值" >&2
        exit 2
      }
      version=$2
      shift 2
      ;;
    --version=*)
      version=${1#*=}
      shift
      ;;
    --build-version)
      [ $# -ge 2 ] || {
        echo "package: --build-version 需要值" >&2
        exit 2
      }
      build_version=$2
      shift 2
      ;;
    --build-version=*)
      build_version=${1#*=}
      shift
      ;;
    --out)
      [ $# -ge 2 ] || {
        echo "package: --out 需要值" >&2
        exit 2
      }
      out=$2
      shift 2
      ;;
    --out=*)
      out=${1#*=}
      shift
      ;;
    -h | --help)
      sed -n '2,10p' "$0" | sed 's/^# \{0,1\}//'
      exit 0
      ;;
    *)
      echo "package: 未知参数 $1" >&2
      exit 2
      ;;
  esac
done

[ -n "$version" ] || {
  echo "package: 需要 --version" >&2
  exit 2
}
[ -n "$build_version" ] || {
  echo "package: 需要 --build-version" >&2
  exit 2
}

root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
cd "$root"
mkdir -p "$out"

test -x bootstrap/vuna/bin/vuna || {
  echo "package: bootstrap/vuna 缺少可执行的 bin/vuna" >&2
  exit 1
}
test -f bootstrap/vuna/lib/vuna/packages/prelude/vuna.toml || {
  echo "package: bootstrap/vuna 缺少 lib/vuna/packages/prelude" >&2
  exit 1
}
test -f bootstrap/vuna/lib/vuna/packages/base/vuna.toml || {
  echo "package: bootstrap/vuna 缺少 lib/vuna/packages/base" >&2
  exit 1
}
test -f bootstrap/vuna/lib/vuna/packages/test/vuna.toml || {
  echo "package: bootstrap/vuna 缺少 lib/vuna/packages/test" >&2
  exit 1
}
test -f bootstrap/vuna/lib/vuna/default-packages.toml || {
  echo "package: bootstrap/vuna 缺少 lib/vuna/default-packages.toml" >&2
  exit 1
}

printf '%s\n' "$build_version" >bootstrap/vuna/lib/vuna/build-version
tar --zstd -cf "$out/vuna-$version-x86_64-linux.tar.zst" -C bootstrap/vuna .

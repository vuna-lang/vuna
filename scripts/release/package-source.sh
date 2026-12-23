#!/bin/sh
# 打包发布源码归档：从仓库某个提交导出完整源码。
#
# 用法（仓库根目录）：
#   scripts/release/package-source.sh --version V --ref REF [--out DIR]
#
# 产物写进 DIR：
#   vuna-<V>-source.tar.gz     从 REF 指向的提交导出的源码，顶层目录 vuna-<V>/
set -eu

version=""
ref="HEAD"
out="."

while [ $# -gt 0 ]; do
  case $1 in
    --version)
      [ $# -ge 2 ] || {
        echo "package-source: --version 需要值" >&2
        exit 2
      }
      version=$2
      shift 2
      ;;
    --version=*)
      version=${1#*=}
      shift
      ;;
    --ref)
      [ $# -ge 2 ] || {
        echo "package-source: --ref 需要值" >&2
        exit 2
      }
      ref=$2
      shift 2
      ;;
    --ref=*)
      ref=${1#*=}
      shift
      ;;
    --out)
      [ $# -ge 2 ] || {
        echo "package-source: --out 需要值" >&2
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
      sed -n '2,9p' "$0" | sed 's/^# \{0,1\}//'
      exit 0
      ;;
    *)
      echo "package-source: 未知参数 $1" >&2
      exit 2
      ;;
  esac
done

[ -n "$version" ] || {
  echo "package-source: 需要 --version" >&2
  exit 2
}
[ -n "$ref" ] || {
  echo "package-source: 需要 --ref" >&2
  exit 2
}

root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
cd "$root"
mkdir -p "$out"

commit=$(git rev-parse --verify "${ref}^{commit}") || {
  echo "package-source: 无法解析提交 $ref" >&2
  exit 1
}

archive="$out/vuna-$version-source.tar.gz"
tar_tmp="$out/.vuna-$version-source.tar.tmp"
gzip_tmp="$out/.vuna-$version-source.tar.gz.tmp"
trap 'rm -f "$tar_tmp" "$gzip_tmp"' EXIT HUP INT TERM

git archive --format=tar --prefix="vuna-$version/" "$commit" >"$tar_tmp"
gzip -n -c "$tar_tmp" >"$gzip_tmp"
mv "$gzip_tmp" "$archive"
rm -f "$tar_tmp"
trap - EXIT HUP INT TERM

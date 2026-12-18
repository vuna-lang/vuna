#!/bin/sh
# 打包自举链的发布产物：编译器 tarball、`.s` 审计包与 meta（`release.yml` 的发布资产）。
#
# 用法（仓库根目录，链跑完、`bootstrap/` 已生成后）：
#   scripts/release/package.sh --version V --build-version B --out DIR
#
# 输入是 `scripts/release/bootstrap.sh` 的输出目录 `bootstrap/`；产物写进 DIR：
#   vunac-<V>-x86_64-linux.tar.zst        stage3 的 bin/ + build-id + build-meta.json + build.sh
#   vunac-<V>-x86_64-linux.s.tar.zst      stage3 的 .s 文件集（审计）
#   vunac-<V>-x86_64-linux.meta.json      版本、opt 级别、stage0 身份与各跳摘要
#   stage-hashes.txt                      与 meta.json 同一份摘要的 key=value 形式
#
# 硬校验：编译器可执行、`.s` 集合非空、meta.json 是合法 JSON。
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
      sed -n '2,13p' "$0" | sed 's/^# \{0,1\}//'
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

test -x bootstrap/compiler/bin/vunac || {
  echo "package: bootstrap/compiler 缺少可执行的 bin/vunac" >&2
  exit 1
}
test -n "$(find bootstrap/audit/s -type f -name '*.s' -print -quit)" || {
  echo "package: bootstrap/audit/s 是空的（审计包不能为空）" >&2
  exit 1
}
jq -e . bootstrap/compiler/meta.json >/dev/null || {
  echo "package: bootstrap/compiler/meta.json 不是合法 JSON" >&2
  exit 1
}

# bootstrap.sh 从 Nix store 复制 lib/vuna 时会保留只读权限；写 build-version 前恢复可写。
chmod -R u+w bootstrap/compiler/lib/vuna
printf '%s\n' "$build_version" >bootstrap/compiler/lib/vuna/build-version
tar --zstd -cf "$out/vunac-$version-x86_64-linux.tar.zst" -C bootstrap/compiler .
tar --zstd -cf "$out/vunac-$version-x86_64-linux.s.tar.zst" -C bootstrap/audit s
cp bootstrap/compiler/meta.json "$out/vunac-$version-x86_64-linux.meta.json"
cp bootstrap/compiler/stage-hashes.txt "$out/stage-hashes.txt"

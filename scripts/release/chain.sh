#!/bin/sh
# 自举链的两段收尾：构建（`scripts/release/bootstrap.sh`）之后的缓存推送与 stage2 打包。
#
# 用法（仓库根目录）：
#   VUNA_BUILD_VERSION=<版本串> scripts/release/chain.sh bootstrap [OUT]
#   scripts/release/chain.sh stage2 <BUILD_VERSION> <OUT_TAR>
#
# bootstrap：跑 stage0 → stage3 的链（OUT 缺省 `bootstrap`），再把三跳派生推给 Cachix。
# 同一 tree 下链的构建全是 cache hit，bump 与 release 共享同一批产物。
#
# stage2：从 `bootstrap/stages.env` 取链第二跳，打包成门禁矩阵与 bundle 构建的被测编译器。
# 带上 build-id（身份）与 build-meta.json / build.sh（同一次 pack 的伴生文件），让下游看到
# 的编译器目录与链里的一致。stage2 与 stage3 逐字节相同，由链本身断言。
set -eu

root=$(CDPATH='' cd -- "$(dirname "$0")/../.." && pwd)
cd "$root"

cmd=${1:-}
if [ $# -gt 0 ]; then shift; fi

case $cmd in
  bootstrap)
    out=${1:-bootstrap}
    nix develop .#check-compiler -c sh scripts/release/bootstrap.sh "$out"
    set -a
    # shellcheck disable=SC1090,SC1091 # 链的输出目录由参数决定，文件运行时才生成
    . "$out/stages.env"
    set +a
    cachix push vuna-lang "$STAGE1" "$STAGE2" "$STAGE3"
    ;;

  stage2)
    build_version=${1:?usage: chain.sh stage2 <BUILD_VERSION> <OUT_TAR>}
    out_tar=${2:?usage: chain.sh stage2 <BUILD_VERSION> <OUT_TAR>}
    set -a
    # shellcheck disable=SC1091 # bootstrap/stages.env 由链生成
    . ./bootstrap/stages.env
    set +a
    test -x "$STAGE2/bin/vunac" || {
      echo "chain: $STAGE2 缺少可执行的 bin/vunac" >&2
      exit 1
    }
    build_id=$STAGE2/lib/vuna/build-id
    test -f "$build_id" || {
      echo "chain: $STAGE2 缺少 build-id（lib/vuna/build-id）" >&2
      exit 1
    }
    # 自举跳的 store 产物不带 cache-tag（只有 `src-vunac-compiled` / 锚点归一化会写）；
    # 身份口径与 `nix/anchor.nix` 一致：二进制 sha256。
    cache_tag=$(cat "$STAGE2/lib/vuna/cache-tag" 2>/dev/null || sha256sum "$STAGE2/bin/vunac" | cut -d' ' -f1)
    mkdir -p stage2/bin
    cp "$STAGE2/bin/vunac" stage2/bin/vunac
    # 产物与发布 tarball 同形：整份 vuna home（`bin/` + `lib/vuna/`）。门禁用
    # `lib/vuna/{build-id,cache-tag}` 定接口缓存的编译器身份，少了它们会退回
    # 指纹并和同一代际的插件互相读不到接口。
    cp -R "$STAGE2/lib" stage2/lib
    printf '%s\n' "$cache_tag" > stage2/lib/vuna/cache-tag
    # 旧布局的根身份文件保留给按产物根读身份的消费方（测试 / 旧锚点）。
    cp "$build_id" stage2/build-id
    printf '%s\n' "$cache_tag" > stage2/cache-tag
    cp "$STAGE2/build-meta.json" stage2/build-meta.json
    cp "$STAGE2/build.sh" stage2/build.sh
    printf '%s\n' "$build_version" >stage2/build-version
    tar --zstd -cf "$out_tar" -C stage2 .
    ;;

  *)
    echo "usage: chain.sh bootstrap [OUT] | chain.sh stage2 <BUILD_VERSION> <OUT_TAR>" >&2
    exit 2
    ;;
esac

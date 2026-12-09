#!/bin/sh
# 由 vuna 生成：分离编译构建脚本（直接依赖表 + 内容哈希增量 + 分层并行）。用法: ./build.sh [OUT]
# 单元表在本文件末尾的 `VUNA_UNIT_TABLE` 里：`@` 分隔并行层，其余每行 `单元 源路径 直接依赖...`
# （拓扑序）。源文件按模块路径存放；脚本把它们映射到 `.vuna-build/<单元>.ml` 后编译。
# 干净构建且 JOBS<=1：一次 ocamlopt 编译全部 .mli/.ml；其余按内容哈希逐单元编译。
# 增量的判据是「本单元 .ml/.mli + 直接依赖的 .cmx」：依赖实现变了就重编下游，依赖
# 只是重新生成了同样的 .cmx 则跳过。程序自己的定义位置表在独立单元（`Vuna_deflocs`），
# `Vuna_runtime` 与 base 单元跨程序保持同一份 .cmx。
set -eu
cd "$(dirname "$0")"
ORIG=$PWD
OUT=${1:-program}
case "$OUT" in
  /*) ;;
  *) OUT="$ORIG/$OUT" ;;
esac
outdir="${OUT%/*}"
if [ -n "$outdir" ]; then mkdir -p "$outdir"; fi
BUILD="$ORIG/.vuna-build"
mkdir -p "$BUILD"
cd "$BUILD"
FLAGS="-g -w -a+39 -warn-error +39"
JOBS=${VUNA_BUILD_JOBS:-}
if [ -z "$JOBS" ]; then
  JOBS=$(nproc 2>/dev/null || echo 1)
  case "${NIX_BUILD_CORES:-}" in
    ''|*[!0-9]*) ;;
    0) ;;
    *) JOBS=$NIX_BUILD_CORES ;;
  esac
fi
hash_of() {
  for f in "$@"; do
    if [ -f "$f" ]; then cat "$f"; else printf '%s' '-'; fi
  done | sha256sum | awk '{print $1}'
}
stamp_want() {
  base=$1
  shift
  deps=""
  for d in "$@"; do deps="$deps $d.cmx"; done
  hash_of "$base.ml" "$base.mli" $deps
}
compile_mod() {
  base=$1
  shift
  want=$(stamp_want "$base" "$@")
  if [ -f "$base.cmx" ] && [ -f "$base.stamp" ] && [ "$(cat "$base.stamp")" = "$want" ]; then return 0; fi
  echo "compile $base"
  if [ -f "$base.mli" ]; then ocamlopt $FLAGS -I +unix -c "$base.mli"; fi
  ocamlopt $FLAGS -I +unix -c "$base.ml"
  printf '%s' "$want" > "$base.stamp"
}
pids=""
flush_layer() {
  for p in $pids; do wait "$p" || exit 1; done
  pids=""
}
# 按单元表驱动，五种用途共用同一份依赖表：
#   materialize 把源路径映射到 `.vuna-build/<单元>.ml`（根单元跳过）
#   clean    探测是否已有 .cmx（决定走单次调用还是逐单元路径）
#   source   收集单次 ocamlopt 的全部输入（SOURCES）与链接序（CMXS）
#   parallel 逐层并行编译：层内 `&`，层末 flush_layer 逐个 wait
#   stamps   干净构建后补写每单元 .stamp（增量构建的输入）
each_unit() {
  mode=$1
  while IFS= read -r line; do
    case "$line" in
      ''|'#'*) continue ;;
      '@') flush_layer; continue ;;
    esac
    set -- $line
    base=$1
    src=$2
    shift 2
    case "$mode" in
      materialize)
        ln -sf "$ORIG/$src" "$base.ml"
        mli="${src%.ml}.mli"
        if [ -f "$ORIG/$mli" ]; then ln -sf "$ORIG/$mli" "$base.mli"; fi
        ;;
      clean) if [ -f "$base.cmx" ]; then clean=0; fi ;;
      source)
        CMXS="$CMXS $base.cmx"
        if [ -f "$base.mli" ]; then SOURCES="$SOURCES $base.mli"; fi
        SOURCES="$SOURCES $base.ml"
        ;;
      parallel)
        CMXS="$CMXS $base.cmx"
        compile_mod "$base" "$@" &
        pids="$pids $!"
        ;;
      stamps) printf '%s' "$(stamp_want "$base" "$@")" > "$base.stamp" ;;
    esac
  done <<'VUNA_UNIT_TABLE'
Vuna_runtime Vuna_runtime.ml
@
Core Core.ml Vuna_runtime
Vuna_deflocs Vuna_deflocs.ml Vuna_runtime
@
B_dEffect_dHost Base/Effect/Host.ml Core Vuna_runtime
@
B_dEffect_dConsole Base/Effect/Console.ml Core Vuna_runtime B_dEffect_dHost
@
Main Main.ml Core Vuna_runtime B_dEffect_dConsole Vuna_deflocs
VUNA_UNIT_TABLE
  flush_layer
}
each_unit materialize
# 宿主运行时（`dtHostRuntime`）是唯一引用 `Unix.` 的块；不用宿主原语的程序不链接
# `unix.cmxa`——它的模块初始化在进程启动时值几百微秒。
UNIX=""
if grep -q 'Unix\.' Vuna_runtime.ml 2>/dev/null; then UNIX="unix.cmxa"; fi
# pty 分配 / 窗口尺寸需要 ioctl，OCaml 的 Unix 不提供：运行时文本里出现 `vuna_pty_*`
# 时随构建生成一个 C 桩。只有用到宿主运行时的产物才付出这次编译。
STUB=""
if grep -q 'vuna_pty_open' Vuna_runtime.ml 2>/dev/null; then
  cat > vuna_host_stub.c <<'VUNA_HOST_C_STUB'
#define _GNU_SOURCE
#include <caml/mlvalues.h>
#include <caml/alloc.h>
#include <caml/memory.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/ioctl.h>
#include <spawn.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

extern char **environ;

/* 返回 (master, slave)；失败 -1。slave 在父进程里关掉，master 是会话 fd。 */
CAMLprim value vuna_pty_open(value vcols, value vrows)
{
  CAMLparam2(vcols, vrows);
  CAMLlocal1(pair);
  int master = open("/dev/ptmx", O_RDWR | O_NOCTTY | O_CLOEXEC);
  if (master < 0) CAMLreturn(Val_int(-1));
  int unlock = 0;
  if (ioctl(master, TIOCSPTLCK, &unlock) < 0) { close(master); CAMLreturn(Val_int(-1)); }
  int ptn = -1;
  if (ioctl(master, TIOCGPTN, &ptn) < 0) { close(master); CAMLreturn(Val_int(-1)); }
  char path[64];
  snprintf(path, sizeof(path), "/dev/pts/%d", ptn);
  int slave = open(path, O_RDWR);
  if (slave < 0) { close(master); CAMLreturn(Val_int(-1)); }
  struct winsize ws;
  memset(&ws, 0, sizeof(ws));
  ws.ws_col = Int_val(vcols);
  ws.ws_row = Int_val(vrows);
  (void)ioctl(master, TIOCSWINSZ, &ws);
  pair = caml_alloc_tuple(2);
  Store_field(pair, 0, Val_int(master));
  Store_field(pair, 1, Val_int(slave));
  CAMLreturn(pair);
}

/* 用 posix_spawn 起子进程（不在 fork 之后进 OCaml runtime）：新会话 + slave 接到
   0/1/2，成功返回 pid，失败 -1。 */
CAMLprim value vuna_pty_spawn(value vslave, value vargv)
{
  CAMLparam2(vslave, vargv);
  int slave = Int_val(vslave);
  mlsize_t argc = Wosize_val(vargv);
  char **argv = malloc((argc + 1) * sizeof(char *));
  if (argv == NULL) CAMLreturn(Val_int(-1));
  for (mlsize_t i = 0; i < argc; i++) argv[i] = strdup(String_val(Field(vargv, i)));
  argv[argc] = NULL;
  posix_spawn_file_actions_t fa;
  posix_spawnattr_t attr;
  posix_spawn_file_actions_init(&fa);
  posix_spawnattr_init(&attr);
  posix_spawn_file_actions_adddup2(&fa, slave, 0);
  posix_spawn_file_actions_adddup2(&fa, slave, 1);
  posix_spawn_file_actions_adddup2(&fa, slave, 2);
  posix_spawn_file_actions_addclose(&fa, slave);
  posix_spawnattr_setflags(&attr, POSIX_SPAWN_SETSID);
  pid_t pid = -1;
  int rc = posix_spawnp(&pid, argv[0], &fa, &attr, argv, environ);
  posix_spawn_file_actions_destroy(&fa);
  posix_spawnattr_destroy(&attr);
  for (mlsize_t i = 0; i < argc; i++) free(argv[i]);
  free(argv);
  if (rc != 0) CAMLreturn(Val_int(-1));
  CAMLreturn(Val_int(pid));
}

CAMLprim value vuna_pty_resize(value vfd, value vcols, value vrows)
{
  struct winsize ws;
  memset(&ws, 0, sizeof(ws));
  ws.ws_col = Int_val(vcols);
  ws.ws_row = Int_val(vrows);
  if (ioctl(Int_val(vfd), TIOCSWINSZ, &ws) < 0) return Val_int(-1);
  return Val_int(0);
}
VUNA_HOST_C_STUB
  ocamlopt -c vuna_host_stub.c
  STUB="vuna_host_stub.o"
fi
clean=1
each_unit clean
if [ "$clean" -eq 1 ] && [ "$JOBS" -le 1 ]; then
  SOURCES=""
  CMXS=""
  each_unit source
  ocamlopt $FLAGS -I +unix -o "$OUT" $UNIX $STUB $SOURCES
  each_unit stamps
  echo "built $OUT"
  exit 0
fi
CMXS=""
each_unit parallel
ocamlopt $FLAGS -I +unix -o "$OUT" $UNIX $STUB $CMXS
echo "built $OUT"

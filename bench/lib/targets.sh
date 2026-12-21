#!/usr/bin/env bash
# 产物构建与度量（`bench/run.sh` 与 `bench/bootstrap.sh` 共用）。
#
# 调用方在 source 前设置：VUNA_BIN、CC_BIN、WASM_RUNNER、WASM_OPT_BIN、WASM_OPT_FLAGS、
# WASM_OPT_LEVEL、NODE_BIN、REPO；可选 TIMESTAT_BIN（有它时 wall / CPU / 峰值 RSS 同采）。
# 本文件只负责「编译一个输入 → 布局确定的产物目录 → 收集二进制 / 耗时 / RSS」，
# 不解析命令行、不打印表格。
#
# 产物口径：
#   * 统一按发布口径 `--opt 3` 编译（可用 VUNA_OPT_LEVEL 覆盖）；
#   * native：`vuna build --emit-only` 写 `.s` 文件集，`cc` 按固定参数链接出静态 `prog`；
#   * wasm：`vuna build --emit-only` 写 `main.wat`，`wasm-tools parse` 汇编成 `main.wasm`，
#           再经 `wasm-opt -O3` 优化（与 `build.sh` 的默认阶段一致）。
#
# 字节可比性：生成物不含绝对路径/时间戳；`build.sh` 先进入产物目录、用相对模块名编译，
# 二进制字节不随构建目录漂移。`cc` / `wasm-tools` 由 flake 固定版本，故大小可跨机器比较。

vuna_now_ms() { date +%s%3N; }

# vuna_time_cmd <log> <cmd...>：输出重定向到 log，设置
#   LAST_WALL_MS（墙钟毫秒）、LAST_CPU_MS（user+sys 毫秒）、LAST_RSS_KB（峰值 RSS KiB，可为空）。
# 有 TIMESTAT_BIN 时对外部命令用 bench/lib/timestat 同采三指标；shell 函数（链接 / 后处理）
# 退回 bash 内建 time（无 RSS，避免 exec 不了函数）。
vuna_time_cmd() {
  local log=$1
  shift
  LAST_WALL_MS=0
  LAST_CPU_MS=""
  LAST_RSS_KB=""
  if [ -n "${TIMESTAT_BIN:-}" ] && [ -x "$TIMESTAT_BIN" ] && ! declare -F "$1" >/dev/null 2>&1; then
    local out=$log.timestat rc=0 w u s r code
    "$TIMESTAT_BIN" --timeout-ms "${VUNA_BUILD_TIMEOUT_MS:-0}" --log "$log" -- "$@" \
      >"$out" 2>"$out.err" || rc=$?
    if [ -s "$out" ]; then
      w=0
      u=0
      s=0
      r=0
      code=$rc
      read -r w u s r code <"$out" || true
      LAST_WALL_MS=$(awk -v v="${w:-0}" 'BEGIN { printf "%d", (v + 500) / 1000 }')
      LAST_CPU_MS=$(awk -v u="${u:-0}" -v s="${s:-0}" 'BEGIN { printf "%d", (u + s + 500) / 1000 }')
      LAST_RSS_KB=${r:-0}
      rc=${code:-$rc}
    fi
    rm -f "$out" "$out.err"
    return "$rc"
  fi
  local tf rc wall user sys saved_tf
  tf=$(mktemp "$(dirname "$log")/.vuna-time.XXXXXX" 2>/dev/null) || {
    "$@" >"$log" 2>&1
    LAST_WALL_MS=0
    LAST_CPU_MS=""
    return $?
  }
  saved_tf=${TIMEFORMAT-}
  TIMEFORMAT='%R %U %S'
  { time "$@" >"$log" 2>&1; } 2>"$tf"
  rc=$?
  TIMEFORMAT=$saved_tf
  if [ -s "$tf" ]; then
    read -r wall user sys <"$tf"
    LAST_WALL_MS=$(awk -v s="$wall" 'BEGIN { printf "%d", s * 1000 }')
    LAST_CPU_MS=$(awk -v u="$user" -v s="$sys" 'BEGIN { printf "%d", (u + s) * 1000 }')
  else
    LAST_WALL_MS=0
    LAST_CPU_MS=""
  fi
  rm -f "$tf"
  return "$rc"
}

# 单独跑该后端的工具链（编译已由 vuna 完成）。用于测量链接 / 汇编耗时。
vuna_toolchain() { # target dir [extra.c ...]
  local target=$1 dir=$2
  shift 2
  local -a csrcs=("$@")
  case $target in
    native)
      (cd "$dir" && "$CC_BIN" -static -nostdlib -no-pie -Wl,--build-id=none -o prog \
        $(find . -name '*.s' -type f | LC_ALL=C sort) "${csrcs[@]}")
      ;;
    wasm) (cd "$dir" && wasm-tools parse main.wat -o main.wasm) ;;
    *) return 2 ;;
  esac
}

# 后处理：只对 wasm 有一步（binaryen 的 `-ON`）；其它目标不动产物。
# 与 `build.sh` 里的阶段一致（`wasm-tools parse` 之后、`mv` 之前）。
vuna_postprocess() { # target dir
  local target=$1 dir=$2
  case $target in
    wasm)
      (cd "$dir" && "$WASM_OPT_BIN" $WASM_OPT_FLAGS -g -O"$WASM_OPT_LEVEL" \
        main.wasm -o main.wasm.tmp 2>opt.log && mv main.wasm.tmp main.wasm && rm -f opt.log)
      ;;
    *) return 0 ;;
  esac
}

# vuna_build_target <src> <target> <dir> [extra.c ...]
# 成功返回 0；LAST_CODEGEN_{MS,CPU_MS,RSS_KB} / LAST_TOOLCHAIN_{MS,CPU_MS,RSS_KB} /
# LAST_POST_{MS,CPU_MS,RSS_KB} 记录本次编译 / 工具链 / 后处理读数。
vuna_build_target() {
  local src=$1 target=$2 dir=$3
  shift 3
  local -a csrcs=("$@")
  mkdir -p "$dir"
  if ! vuna_time_cmd "$dir.codegen.log" \
    "$VUNA_BIN" build --emit-only --opt "${VUNA_OPT_LEVEL:-3}" --target "$target" --out "$dir" "$src"; then
    printf 'codegen failed (%s): %s\n' "$target" "$dir.codegen.log" >&2
    tail -n 20 "$dir.codegen.log" >&2 || true
    return 1
  fi
  LAST_CODEGEN_MS=$LAST_WALL_MS
  LAST_CODEGEN_CPU_MS=$LAST_CPU_MS
  LAST_CODEGEN_RSS_KB=$LAST_RSS_KB
  if ! vuna_time_cmd "$dir.toolchain.log" \
    vuna_toolchain "$target" "$dir" "${csrcs[@]}"; then
    printf 'toolchain failed (%s): %s\n' "$target" "$dir.toolchain.log" >&2
    tail -n 20 "$dir.toolchain.log" >&2 || true
    return 1
  fi
  LAST_TOOLCHAIN_MS=$LAST_WALL_MS
  LAST_TOOLCHAIN_CPU_MS=$LAST_CPU_MS
  LAST_TOOLCHAIN_RSS_KB=$LAST_RSS_KB
  if ! vuna_time_cmd "$dir.postprocess.log" vuna_postprocess "$target" "$dir"; then
    printf 'postprocess failed (%s): %s\n' "$target" "$dir.postprocess.log" >&2
    tail -n 20 "$dir.postprocess.log" >&2 || true
    return 1
  fi
  LAST_POST_MS=$LAST_WALL_MS
  LAST_POST_CPU_MS=$LAST_CPU_MS
  LAST_POST_RSS_KB=$LAST_RSS_KB
}

vuna_binary_path() { # target dir
  case $1 in
    wasm) printf '%s/main.wasm' "$2" ;;
    *) printf '%s/prog' "$2" ;;
  esac
}

vuna_run_target() { # target program
  case $1 in
    wasm) "$NODE_BIN" "$WASM_RUNNER" "$2" ;;
    *) "$2" ;;
  esac
}

vuna_capture_target() { # target program（stdout + stderr）
  vuna_run_target "$1" "$2" 2>&1
}

vuna_median() { # 若干整数；无参数时输出空串
  if [ $# -eq 0 ]; then
    printf ''
    return 0
  fi
  printf '%s\n' "$@" | sort -n | awk '{ a[NR] = $1 } END { if (NR % 2) print a[(NR + 1) / 2]; else print int((a[NR / 2] + a[NR / 2 + 1]) / 2) }'
}

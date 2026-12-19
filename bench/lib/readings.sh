# 读数基线的解析（被 bench/*.sh source；POSIX sh，不依赖 bash）。
#
# 读数不随仓库走：发布后由 `scripts/release/perf-baseline.sh` 把当版读数挂到 Release
# （`readings-<version>-programs.json` / `readings-<version>-artifacts.json` / manifest），
# 回归对比的参照是「最近一个带该读数的发布」。
# 查找顺序：
#   1. $VUNA_READINGS_DIR        调用方显式指定（CI 取上一版发布；也可手工指向任意目录）
#   2. $VUNA_READINGS_LOCAL_DIR  本机最近一次录制，默认 ~/.vuna/readings/local（`bench/record.sh`）
#
# 命中后 `READINGS_SOURCE` 给出 release / local 之一，调用方把它打进读数头部。

readings_local_dir() {
  printf '%s' "${VUNA_READINGS_LOCAL_DIR:-$HOME/.vuna/readings/local}"
}

# resolve_reading <文件名> → 命中时设 READINGS_PATH / READINGS_SOURCE 并返回 0。
# 不能用 `x=$(resolve_reading ...)`：命令替换在子 shell 里跑，来源会丢。
resolve_reading() {
  _rr_name=$1
  READINGS_PATH=""
  READINGS_SOURCE=""
  if [ -n "${VUNA_READINGS_DIR:-}" ] && [ -f "$VUNA_READINGS_DIR/$_rr_name" ]; then
    READINGS_PATH=$VUNA_READINGS_DIR/$_rr_name
    READINGS_SOURCE=release
    return 0
  fi
  _rr_local=$(readings_local_dir)
  if [ -f "$_rr_local/$_rr_name" ]; then
    READINGS_PATH=$_rr_local/$_rr_name
    READINGS_SOURCE=local
    return 0
  fi
  return 1
}

# readings_accepted <name> <target> → 0 表示 $VUNA_ACCEPT 接受了这一项。
# 模式以逗号或空白分隔，glob 匹配 `<name>` 或 `<name>:<target>`。
readings_accepted() {
  [ -n "${VUNA_ACCEPT:-}" ] || return 1
  _ra_ifs=$IFS
  IFS=', '
  for _ra_pat in $VUNA_ACCEPT; do
    [ -n "$_ra_pat" ] || continue
    for _ra_cand in "$1" "$1:$2"; do
      case $_ra_cand in
        $_ra_pat)
          IFS=$_ra_ifs
          return 0
          ;;
      esac
    done
  done
  IFS=$_ra_ifs
  return 1
}

# readings_note_source <来源> → 一行人类可读的出处说明。
readings_note_source() {
  case ${1:-} in
    release) printf '上一版发布（VUNA_READINGS_DIR）' ;;
    local) printf '本机录制（bench/record.sh）' ;;
    explicit) printf '显式 --baseline' ;;
    *) printf 'none' ;;
  esac
}

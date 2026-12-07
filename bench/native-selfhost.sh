#!/usr/bin/env bash
# native 自举编译器逐包基准：同一份源码下 native 与 OCaml 编译器各跑一遍 check。
#
# 口径：每个成员一个独立空 VUNA_PKG_STATE；冷 = 第一次 check，热 = 同 store 第二次。
# native 侧同时采集 VUNA_NATIVE_GC_LOG 的 live / mapped / 回收次数 / 累计回收时间。
# 输出 JSON 供 bench/baselines/native-selfhost.json 与 docs/reference/native-selfhost.md 使用。
#
# 用法（仓库根目录）：
#   sh bench/native-selfhost.sh --runs 3 --json bench/baselines/native-selfhost.json
#   sh bench/native-selfhost.sh --only base --only compiler --runs 1
#   sh bench/native-selfhost.sh --selfhost --json -
set -euo pipefail

ROOT=$(cd "$(dirname "$0")/.." && pwd)
cd "$ROOT"

NATIVE=${VUNA_NATIVE:-$ROOT/result-native/bin/vuna-compiler}
OCAML=${VUNA_OCAML:-$ROOT/result-compiler/bin/vuna-compiler}
RUNS=3
JSON_OUT=""
ONLY=""
MODE=app
SELFHOST=0
TIMEOUT=${VUNA_SELFHOST_TIMEOUT:-1200}

usage() {
  cat <<'EOF'
usage: native-selfhost [options]

options:
  --native PATH      native 编译器（默认 $VUNA_NATIVE 或 ./result-native/bin/vuna-compiler）
  --ocaml PATH       OCaml 编译器（默认 $VUNA_OCAML 或 ./result-compiler/bin/vuna-compiler）
  --runs N           每个成员冷/热重复次数（默认 3）
  --only PKG         只测一个成员（可重复；PKG 是 basename 或 packages/ 下的路径）
  --mode app|lib     check 的口径：app = --lib --app（默认），lib = 只查库面
  --selfhost         额外跑一次 backend-check selfhost，记录总墙钟与日志
  --json FILE|-      写出 JSON 报告；- 表示只输出 JSON
  -h, --help         显示帮助

前置：
  nix build .#vuna-native-compiler-with-native --out-link result-native
  nix build .#vuna-ocaml-compiler --out-link result-compiler
EOF
}

die() { printf 'native-selfhost: %s\n' "$*" >&2; exit 2; }
note() {
  if [ "$JSON_OUT" = "-" ]; then printf '%s\n' "$*" >&2; else printf '%s\n' "$*"; fi
}

while [ $# -gt 0 ]; do
  case $1 in
    --native) [ $# -ge 2 ] || die "--native needs a value"; NATIVE=$2; shift 2 ;;
    --native=*) NATIVE=${1#*=}; shift ;;
    --ocaml) [ $# -ge 2 ] || die "--ocaml needs a value"; OCAML=$2; shift 2 ;;
    --ocaml=*) OCAML=${1#*=}; shift ;;
    --runs) [ $# -ge 2 ] || die "--runs needs a value"; RUNS=$2; shift 2 ;;
    --runs=*) RUNS=${1#*=}; shift ;;
    --only) [ $# -ge 2 ] || die "--only needs a value"; ONLY="$ONLY $2"; shift 2 ;;
    --only=*) ONLY="$ONLY ${1#*=}"; shift ;;
    --mode) [ $# -ge 2 ] || die "--mode needs a value"; MODE=$2; shift 2 ;;
    --mode=*) MODE=${1#*=}; shift ;;
    --selfhost) SELFHOST=1; shift ;;
    --json) [ $# -ge 2 ] || die "--json needs a value"; JSON_OUT=$2; shift 2 ;;
    --json=*) JSON_OUT=${1#*=}; shift ;;
    -h|--help) usage; exit 0 ;;
    *) die "unknown argument: $1 (try --help)" ;;
  esac
done

case $RUNS in ''|*[!0-9]*|0) die "--runs must be a positive integer" ;; esac
case $MODE in app|lib) ;; *) die "--mode must be app or lib" ;; esac
[ -x "$NATIVE" ] || die "native compiler not found: $NATIVE"
[ -x "$OCAML" ] || die "OCaml compiler not found: $OCAML"
command -v jq >/dev/null 2>&1 || die "jq not found"

WORK=$(mktemp -d "${TMPDIR:-/tmp}/vuna-native-selfhost.XXXXXX")
trap 'rm -rf "$WORK"' EXIT INT TERM

now_ns() { date +%s%N; }
median_of() {
  printf '%s\n' "$@" | sort -n | awk '{ a[NR] = $1 } END { if (NR % 2) print a[(NR + 1) / 2]; else print int((a[NR / 2] + a[NR / 2 + 1]) / 2) }'
}
ratio_of() {
  awk -v a="$1" -v b="$2" 'BEGIN { if (b + 0 <= 0) print "null"; else printf "%.2f", a / b }'
}
json_escape() {
  local s=$1
  s=${s//\\/\\\\}; s=${s//\"/\\\"}; s=${s//$'\n'/\\n}; s=${s//$'\t'/\\t}
  printf '%s' "$s"
}
json_list() {
  local out="" v
  for v in "$@"; do
    [ -n "$out" ] && out+=","
    out+="$v"
  done
  printf '[%s]' "$out"
}

workspace_members() {
  sed -n 's/^[[:space:]]*members[[:space:]]*=[[:space:]]*\[\(.*\)\].*/\1/p' "$ROOT/vuna.toml" |
    tr ',' '\n' |
    sed -e 's/^[[:space:]]*"//' -e 's/"[[:space:]]*$//' -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//' |
    sed '/^$/d'
}

selected() { # member basename
  local member=$1 name=$2
  [ -z "$ONLY" ] && return 0
  case " $ONLY " in
    *" $name "*) return 0 ;;
    *" $member "*) return 0 ;;
    *) return 1 ;;
  esac
}

run_check() { # bin mode pkg store log
  local bin=$1 mode=$2 pkg=$3 store=$4 log=$5 start end rc=0
  local -a envs=(VUNA_BASE="$ROOT/packages/base" VUNA_PKG_STATE="$store" TMPDIR="$store.tmp")
  [ "$bin" = "$NATIVE" ] && envs+=(VUNA_NATIVE_GC_LOG=1)
  mkdir -p "$store" "$store.tmp"
  start=$(now_ns)
  if [ "$mode" = app ]; then
    env "${envs[@]}" "$bin" check --lib --app "$ROOT/$pkg" >/dev/null 2>"$log" || rc=$?
  else
    env "${envs[@]}" "$bin" check "$ROOT/$pkg" >/dev/null 2>"$log" || rc=$?
  fi
  end=$(now_ns)
  [ "$rc" -eq 0 ] || die "check failed ($bin $pkg, exit $rc): $log"
  printf '%s' $(( (end - start + 500000) / 1000000 ))
}

gc_json() { # log
  local log=$1
  if ! grep -q '^gc ' "$log"; then
    printf 'null'
    return 0
  fi
  grep '^gc ' "$log" | awk '
    {
      seen = 1
      for (i = 1; i <= NF; i++) {
        split($i, kv, "=")
        k = kv[1]; v = kv[2] + 0
        if (k == "live" && v > maxlive) maxlive = v
        if (k == "mapped" && v > maxmapped) maxmapped = v
        if (k == "objs" && v > maxobjs) maxobjs = v
        if (k == "alloc") sumalloc += v
        if (k == "gcus") gcus = v
        if (k == "gen" && kv[2] == "minor") minor++
        if (k == "gen" && kv[2] == "full") full++
      }
    }
    END {
      if (!seen) { print "null"; exit }
      printf "{\"alloc_bytes\":%d,\"collections_minor\":%d,\"collections_full\":%d,\"gc_time_us\":%d,\"live_bytes\":%d,\"mapped_bytes\":%d,\"objects\":%d}\n", sumalloc, minor, full, gcus, maxlive, maxmapped, maxobjs
    }
  '
}

TIMESTAMP=$(date -u +%Y-%m-%dT%H:%M:%SZ)
ARCH=$(uname -m)
NPROC=$(getconf _NPROCESSORS_ONLN 2>/dev/null || printf 'unknown')
LOADAVG=$(cut -d' ' -f1 /proc/loadavg 2>/dev/null || printf 'unknown')
GIT_HEAD=unknown
GIT_DIRTY=false
if command -v git >/dev/null 2>&1 && git rev-parse --git-dir >/dev/null 2>&1; then
  GIT_HEAD=$(git rev-parse HEAD 2>/dev/null || printf 'unknown')
  STATUS=$(git status --porcelain 2>/dev/null || true)
  if [ -n "$JSON_OUT" ] && [ "$JSON_OUT" != "-" ]; then
    REL=$(realpath -m --relative-to="$ROOT" "$JSON_OUT" 2>/dev/null || printf '%s' "$JSON_OUT")
    STATUS=$(printf '%s\n' "$STATUS" | grep -v -F -- "$REL" || true)
  fi
  [ -n "$STATUS" ] && GIT_DIRTY=true
fi
NATIVE_VERSION=$("$NATIVE" --version 2>/dev/null || printf 'unknown')
OCAML_VERSION=$("$OCAML" --version 2>/dev/null || printf 'unknown')
NATIVE_SHA=$(sha256sum "$NATIVE" | cut -d' ' -f1)
OCAML_SHA=$(sha256sum "$OCAML" | cut -d' ' -f1)

note "== native selfhost packages ($MODE, runs=$RUNS) =="
note "  native $NATIVE ($NATIVE_SHA)"
note "  ocaml  $OCAML ($OCAML_SHA)"

PKG_BLOCKS=""
FIRST=1
for member in $(workspace_members); do
  name=$(basename "$member")
  selected "$member" "$name" || continue
  note "  $name"
  n_colds=""; n_warms=""; o_colds=""; o_warms=""; gc="null"
  for i in $(seq 1 "$RUNS"); do
    d=$(mktemp -d "$WORK/store.XXXXXX")
    if [ $((i % 2)) -eq 0 ]; then
      n_log="$WORK/$name.$i.native.log"
      n_cold=$(run_check "$NATIVE" "$MODE" "$member" "$d/store" "$n_log")
      n_warm=$(run_check "$NATIVE" "$MODE" "$member" "$d/store" "$n_log.warm")
      o_cold=$(run_check "$OCAML" "$MODE" "$member" "$d/store-o" "$d/o.log")
      o_warm=$(run_check "$OCAML" "$MODE" "$member" "$d/store-o" "$d/o.log.warm")
    else
      o_cold=$(run_check "$OCAML" "$MODE" "$member" "$d/store-o" "$d/o.log")
      o_warm=$(run_check "$OCAML" "$MODE" "$member" "$d/store-o" "$d/o.log.warm")
      n_log="$WORK/$name.$i.native.log"
      n_cold=$(run_check "$NATIVE" "$MODE" "$member" "$d/store" "$n_log")
      n_warm=$(run_check "$NATIVE" "$MODE" "$member" "$d/store" "$n_log.warm")
    fi
    n_colds+=" $n_cold"; n_warms+=" $n_warm"
    o_colds+=" $o_cold"; o_warms+=" $o_warm"
    if [ "$i" -eq "$RUNS" ]; then
      gc=$(gc_json "$n_log")
    fi
    rm -rf "$d"
  done
  n_cold_med=$(median_of $n_colds)
  n_warm_med=$(median_of $n_warms)
  o_cold_med=$(median_of $o_colds)
  o_warm_med=$(median_of $o_warms)
  cold_ratio=$(ratio_of "$n_cold_med" "$o_cold_med")
  warm_ratio=$(ratio_of "$n_warm_med" "$o_warm_med")
  note "    cold ${n_cold_med} / ${o_cold_med} ms = ${cold_ratio}x; warm ${n_warm_med} / ${o_warm_med} ms = ${warm_ratio}x"
  [ "$FIRST" -eq 1 ] && FIRST=0 || PKG_BLOCKS+=","
  PKG_BLOCKS+=$(printf '"%s":{"member":"%s","mode":"%s","native":{"cold_ms":%s,"warm_ms":%s,"cold_median_ms":%s,"warm_median_ms":%s,"gc":%s},"ocaml":{"cold_ms":%s,"warm_ms":%s,"cold_median_ms":%s,"warm_median_ms":%s},"ratio":{"cold":%s,"warm":%s}}' \
    "$name" "$member" "$MODE" \
    "$(json_list $n_colds)" "$(json_list $n_warms)" "$n_cold_med" "$n_warm_med" "$gc" \
    "$(json_list $o_colds)" "$(json_list $o_warms)" "$o_cold_med" "$o_warm_med" \
    "$cold_ratio" "$warm_ratio")
done

SELFHOST_JSON="null"
if [ "$SELFHOST" = 1 ]; then
  members=$(workspace_members | wc -l | tr -d ' ')
  note "== backend-check selfhost =="
  start=$(now_ns)
  native_rc=0
  mkdir -p "$WORK/selfhost-store"
  VUNA_ALT_NATIVE="$NATIVE" VUNA_PKG_STATE="$WORK/selfhost-store" TMPDIR="$WORK" \
    VUNA_BACKEND_SELFHOST_TIMEOUT="$TIMEOUT" \
    bash "$ROOT/nix/tools/backend-check.sh" --compiler native --scope selfhost \
    >"$WORK/selfhost.log" 2>&1 || native_rc=$?
  end=$(now_ns)
  native_ms=$(( (end - start + 500000) / 1000000 ))
  native_ok_members=$(awk '$1 == "ok" { n++ } END { print n + 0 }' "$WORK/selfhost.log")
  native_max_name=$(awk '$1 == "ok" && $3 + 0 > max { max = $3 + 0; name = $2 } END { print name }' "$WORK/selfhost.log")
  native_max_ms=$(awk '$1 == "ok" && $3 + 0 > max { max = $3 + 0 } END { print max + 0 }' "$WORK/selfhost.log")
  note "  native ${native_ms} ms (exit $native_rc, ${native_ok_members}/${members:-?} ok, max ${native_max_name} ${native_max_ms} ms)"

  note "== ocaml selfhost (same per-member loop, shared store) =="
  ocaml_rc=0
  ocaml_sum=0
  ocaml_max=0
  ocaml_max_name=""
  mkdir -p "$WORK/ocaml-selfhost-store"
  start=$(now_ns)
  for member in $(workspace_members); do
    name=$(basename "$member")
    s=$(now_ns)
    VUNA_BASE="$ROOT/packages/base" VUNA_PKG_STATE="$WORK/ocaml-selfhost-store" TMPDIR="$WORK" \
      "$OCAML" check --lib --app "$ROOT/$member" >/dev/null 2>"$WORK/ocaml-selfhost.$name.log" || ocaml_rc=1
    e=$(now_ns)
    ms=$(( (e - s + 500000) / 1000000 ))
    ocaml_sum=$((ocaml_sum + ms))
    if [ "$ms" -gt "$ocaml_max" ]; then ocaml_max=$ms; ocaml_max_name=$name; fi
  done
  end=$(now_ns)
  ocaml_wall=$(( (end - start + 500000) / 1000000 ))
  note "  ocaml ${ocaml_sum} ms (wall ${ocaml_wall} ms, exit $ocaml_rc)"
  SELFHOST_JSON=$(printf '{"members":%s,"native":{"total_ms":%s,"exit":%s,"ok":%s,"ok_members":%s,"max_member":"%s","max_ms":%s},"ocaml":{"total_ms":%s,"wall_ms":%s,"exit":%s,"ok":%s,"max_member":"%s","max_ms":%s}}' \
    "$members" "$native_ms" "$native_rc" "$([ "$native_rc" -eq 0 ] && printf true || printf false)" \
    "$native_ok_members" "$native_max_name" "$native_max_ms" \
    "$ocaml_sum" "$ocaml_wall" "$ocaml_rc" "$([ "$ocaml_rc" -eq 0 ] && printf true || printf false)" \
    "$ocaml_max_name" "$ocaml_max")
  [ "$ocaml_rc" -eq 0 ] || native_rc=$ocaml_rc
fi

emit_json() {
  printf '{\n  "schema": 1,\n  "meta": {\n'
  printf '    "timestamp": "%s",\n' "$(json_escape "$TIMESTAMP")"
  printf '    "git_head": "%s",\n' "$(json_escape "$GIT_HEAD")"
  printf '    "git_dirty": %s,\n' "$GIT_DIRTY"
  printf '    "arch": "%s",\n' "$(json_escape "$ARCH")"
  printf '    "nproc": %s,\n' "$([ "$NPROC" = unknown ] && printf null || printf '%s' "$NPROC")"
  printf '    "loadavg": "%s",\n' "$(json_escape "$LOADAVG")"
  printf '    "runs": %s,\n' "$RUNS"
  printf '    "mode": "%s",\n' "$MODE"
  printf '    "native_compiler": "%s",\n' "$(json_escape "$NATIVE_VERSION")"
  printf '    "native_sha256": "%s",\n' "$NATIVE_SHA"
  printf '    "ocaml_compiler": "%s",\n' "$(json_escape "$OCAML_VERSION")"
  printf '    "ocaml_sha256": "%s"\n' "$OCAML_SHA"
  printf '  },\n  "packages": {%s},\n' "$PKG_BLOCKS"
  printf '  "selfhost": %s\n}\n' "$SELFHOST_JSON"
}

if [ "$JSON_OUT" = "-" ]; then
  emit_json
else
  if [ -n "$JSON_OUT" ]; then
    [ "$GIT_DIRTY" = true ] && note "warning: 工作树有未提交改动（git_dirty=true）" >&2
    emit_json >"$JSON_OUT"
    note "json: $JSON_OUT"
  fi
fi

if [ "$SELFHOST" = 1 ]; then
  rc=$(printf '%s' "$SELFHOST_JSON" | jq -r '.native.exit')
  [ "$rc" -eq 0 ] || exit "$rc"
  rc=$(printf '%s' "$SELFHOST_JSON" | jq -r '.ocaml.exit')
  [ "$rc" -eq 0 ] || exit "$rc"
fi
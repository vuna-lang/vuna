#!/bin/sh
# checks.vuna-obs-schema：可观测性的**结构**门禁（`docs/reference/tooling/observability.md` §9）。
#
# 断言（任一失败即失败）：
#   1. 关闭口径不产 trace：`VUNA_OBS=0` 的 check 不写任何 trace 文件；
#   2. 打开后 `VUNA_OBS=2` 的 `check packages/compiler/vunac-driver` / `check packages/shared/base` 各产出合法 trace：
#      `vuna-dev obs validate` 退出码 0、事件数 > 0、元数据 schema 正确；
#   3. `vuna-dev obs summarize --json` 输出单行 JSON 且含 `spans` / `wallUs`；
#   4. 编译器自观测至少产出 `vuna.elab` + `vuna.codegen.check` 两个阶段跨度
#      （证明插桩没有被搬掉；名字是规范 §3.3 词汇表条目），以及前端的两段
#      `vuna.parse.lex` / `vuna.parse.syntax`（证明 lex 与语法分析可分别归因）；
#   5. check 的 trace 不含 `vuna.codegen.lower` / `.unit` / `.entry`（gh#80：check
#      不 lowering、不装配 IR，这三段只属于 build / `dev ir`）；
#   6. native CPU / 内存采样与进程读数：`--target native` 的小应用在 `VUNA_OBS=1` 下产出
#      带多帧栈的 `vuna.sample.cpu` / `vuna.sample.mem`、对应计数器、采样覆盖标记
#      `vuna.mark.obs.sample.window.*`、`heap.words` / `alloc.words` / RSS / 峰值 RSS；
#      `VUNA_OBS_MAX_BYTES` 会把 trace 截断；关闭时不写 trace。
#   7. GC 诊断行：`VUNA_NATIVE_GC_LOG=1` 的每行带 epoch 微秒前缀；`selfExit` 退出路径也写
#      `gcend`（累计 total / n / gcus）；`VUNA_NATIVE_GC_QUARANTINE=N` 打开时每行带
#      `quarantine=`（当前隔离块数，≤ N 向上取到的 2 的幂），关闭时字段不出现。
#
# 由 vuna-dev checks 调用：cwd 是已暂存的工作树，$1 是输出目录，
# $VUNAC 由 Nix 注入。
set -eu

OUT=${1:?usage: check.sh OUT}
# 输出目录可能是尚未存在的绝对路径（门禁执行器传的是 ）：先建再取绝对形。
# 不能写成 `cd X && pwd || mkdir X && cd X && pwd`：`&&`/`||` 同优先级左结合，
# 会二次 `cd && pwd` 而打印两行，OUT 变成带换行的字符串（实测踩过）。
if [ ! -d "$OUT" ]; then
  mkdir -p "$OUT"
fi
OUT=$(CDPATH= cd -- "$OUT" && pwd)
: "${VUNAC:?VUNAC 未设置}"
: "${VUNA_DEV:?VUNA_DEV 未设置}"

trace_root=$OUT/traces
mkdir -p "$trace_root"

fail() {
  echo "vuna-obs-schema: $*" >&2
  exit 1
}

# 每次 run 用全新的对象库：否则 check 命中缓存直接返回，阶段跨度根本不会产生。
run_with_obs() { # level pkg store-suffix trace-suffix [full-elab]
  level=$1
  pkg=$2
  store="$OUT/store-$3"
  dir="$trace_root/$4"
  full=${5:-1}
  rm -rf "$store" "$dir"
  # `VUNA_ELAB_FULL=1`：`check packages/shared/base` 等库包默认走「依赖序覆盖」捷径跳过精化，
  # 那样不产生任何阶段跨度；门禁要验的是「打开观测后确实有跨度」，因此默认强制全量。
  VUNA_PKG_STATE="$store" VUNA_ELAB_FULL="$full" VUNA_OBS="$level" VUNA_OBS_DIR="$dir" \
    "$VUNAC" check "$pkg" >"$OUT/check-$4.out" 2>&1 || {
    echo "vuna-obs-schema: check $pkg failed (level $level)" >&2
    cat "$OUT/check-$4.out" >&2
    exit 1
  }
  echo "$dir"
}

# ---------------------------------------------------------------- 1) 关闭口径
off_dir=$(run_with_obs 0 packages/compiler/vunac-driver off off)
if [ -n "$(find "$off_dir" -name '*.jsonl' -type f 2>/dev/null)" ]; then
  find "$off_dir" -name '*.jsonl' -type f >&2
  fail "observation is off (VUNA_OBS=0) but a trace file was written"
fi

# ---------------------------------------------------------------- 2) 打开：结构 + 校验
for case in packages/compiler/vunac-driver packages/shared/base; do
  if [ "$case" = packages/compiler/vunac-driver ]; then suffix=c2; else suffix=b2; fi
  dir=$(run_with_obs 2 "$case" "$suffix" "$suffix")
  trace=$(find "$dir" -name '*.jsonl' -type f | head -1)
  [ -n "$trace" ] || fail "no trace file produced for check $case at level 2"
  "$VUNA_DEV" obs validate "$trace" >"$OUT/validate-$suffix.out" 2>&1 || {
    cat "$OUT/validate-$suffix.out" >&2
    fail "vuna-dev obs validate rejected the trace from check $case"
  }
  lines=$(wc -l <"$trace" | tr -d ' ')
  [ "$lines" -ge 2 ] || fail "trace from check $case has only $lines line(s)"
  # 元数据必须是首行且 schema 正确（validate 已查，这里再独立断言一次）。
  head -1 "$trace" | grep -q '"ph":"M"' || fail "first trace line is not metadata"
  head -1 "$trace" | grep -q '"schema":"vuna-obs 1"' || fail "metadata schema is not vuna-obs 1"

  # -------------------------------------------------------------- 3) summarize --json
  "$VUNA_DEV" obs summarize --json "$trace" >"$OUT/summary-$suffix.json" 2>"$OUT/summary-$suffix.err" || {
    cat "$OUT/summary-$suffix.err" >&2
    fail "vuna-dev obs summarize --json failed for check $case"
  }
  json_lines=$(wc -l <"$OUT/summary-$suffix.json" | tr -d ' ')
  [ "$json_lines" -eq 1 ] || fail "summarize --json is not a single line ($json_lines lines)"
  grep -q '"spans"' "$OUT/summary-$suffix.json" || fail "summarize --json misses \"spans\""
  grep -q '"wallUs"' "$OUT/summary-$suffix.json" || fail "summarize --json misses \"wallUs\""
done

# ---------------------------------------------------------------- 4) 编译器阶段跨度
compiler_trace=$(find "$trace_root/c2" -name '*.jsonl' -type f | head -1)
grep -q '"name":"vuna.elab"' "$compiler_trace" || fail "compiler trace misses the vuna.elab phase span"
grep -q '"name":"vuna.codegen.check"' "$compiler_trace" || fail "compiler trace misses the vuna.codegen.check phase span"
# 逐定义精化段（vuna.elab 的子区间）：冷全量精化必然产出。
grep -q '"name":"vuna.elab.bodies"' "$compiler_trace" || fail "compiler trace misses the vuna.elab.bodies span"
# 前端两段：冷 store 下每个模块都要过 lex + 语法分析。
grep -q '"name":"vuna.parse.lex"' "$compiler_trace" || fail "compiler trace misses the vuna.parse.lex span"
grep -q '"name":"vuna.parse.syntax"' "$compiler_trace" || fail "compiler trace misses the vuna.parse.syntax span"
# 名字解析的四段（reorder / expand / module / warn 都有逐模块调用，冷跑必然产出）。
for span in vuna.resolve.reorder vuna.resolve.expand vuna.resolve.module vuna.resolve.warn; do
  grep -q "\"name\":\"$span\"" "$compiler_trace" || fail "compiler trace misses the $span span"
done
# `Eff` 边界的零宽度标记（ph:"i"）：load / resolve / iface 计算与写回各一次。
for mark in vuna.load vuna.resolve vuna.iface.compute vuna.iface.write; do
  grep -q "\"ph\":\"i\",.*\"name\":\"$mark\"" "$compiler_trace" \
    || fail "compiler trace misses the $mark Eff-boundary mark"
done
# 计数器（ph:"C"）：全量口径照跑终止性分析，必然产出 `vuna.counter.term.*`。
grep -q '"ph":"C"' "$compiler_trace" || fail "compiler trace has no counter (ph:\"C\") events"
grep -q '"name":"vuna.counter.term.sites"' "$compiler_trace" \
  || fail "compiler trace misses vuna.counter.term.sites"
# gh#80：check 不 lowering、不装配 unit / entry；这些段只属于 build / `dev ir`。
for span in vuna.codegen.lower vuna.codegen.unit vuna.codegen.entry; do
  if grep -q "\"name\":\"$span\"" "$compiler_trace"; then
    fail "check trace contains build-only span $span (check must not lower or assemble IR)"
  fi
done

# ---------------------------------------------------------------- 7) native CPU / 内存采样
# 小应用（不编译编译器）：`--target native` 的 `obsSample` 必须产出可校验的
# `vuna.sample.cpu` / `vuna.sample.mem`（`args.stack` 是多帧 PC 数组）与对应计数器。
spkg="$OUT/sample-app"
mkdir -p "$spkg/apps"
printf '[package]\nname = "obs-sample"\n\n[dependencies]\nvuna-base = "%s"\nvuna-obs = "%s"\n' \
  "$PWD/packages/shared/base" "$PWD/packages/tools/obs" >"$spkg/vuna.toml"
cat >"$spkg/apps/Main.vuna" <<'VEOF'
import Base
import Obs

-- 尾递归（常量栈）：每层 `deep` 里烧一段 CPU。
burn : Int -> Int -> Int
burn n acc = if n <= 0 then acc else burn (n - 1) (acc + 1)

-- 非尾递归：每层先 `burn` 再递归，采样落在 `burn` 时栈上有多层 `deep`。
deep : Int -> Int
deep n =
  if n <= 0 then 0
  else
    let
      x = burn 300000 0
    in deep (n - 1) + x + 1

-- 持续分配小列表：给内存采样提供分配点。
allocLoop : Int -> Int -> Int
allocLoop n acc =
  if n <= 0 then acc
  else
    let
      xs = [acc, n, acc + n]
    in allocLoop (n - 1) (acc + length xs)

main : Int
main = obsSample "both" 1000 (\_ => deep 100 + allocLoop 200000 0)
VEOF
"$VUNAC" pack --target native --out "$OUT/sample-out" "$spkg" >"$OUT/sample-build.out" 2>&1 || {
  cat "$OUT/sample-build.out" >&2
  fail "native sampling app build failed"
}
sbin="$OUT/sample-out/bin/obs-sample"
[ -x "$sbin" ] || fail "expected native executable at $sbin"

rm -rf "$OUT/trace-sample-off"
VUNA_OBS=0 VUNA_OBS_DIR="$OUT/trace-sample-off" "$sbin" >/dev/null 2>&1 ||
  fail "native sampling app run (obs off) failed"
if [ -n "$(find "$OUT/trace-sample-off" -name '*.jsonl' -type f 2>/dev/null)" ]; then
  fail "native sampling wrote a trace while observation was off"
fi

rm -rf "$OUT/trace-sample"
VUNA_OBS=1 VUNA_OBS_DIR="$OUT/trace-sample" "$sbin" >"$OUT/sample-run.out" 2>&1 ||
  fail "native sampling app run failed"
strace=$(find "$OUT/trace-sample" -name '*.jsonl' -type f 2>/dev/null | head -1)
[ -n "$strace" ] || fail "native sampling produced no trace with VUNA_OBS=1"
grep -q '"name":"vuna.sample.cpu"' "$strace" || fail "native trace has no vuna.sample.cpu event"
grep -q '"name":"vuna.sample.mem"' "$strace" || fail "native trace has no vuna.sample.mem event"
grep -q '"stack":\["0x' "$strace" || fail "native sample event has no PC in args.stack"
# 栈展开：至少一条 CPU/内存样本有 ≥2 帧（叶子之后还有调用者）。
grep -q '"name":"vuna.sample.cpu","args":{"stack":\["0x[0-9a-f]*","0x' "$strace" \
  || fail "native CPU sample has no unwound stack (expected >=2 frames)"
grep -q '"name":"vuna.sample.mem","args":{"stack":\["0x[0-9a-f]*","0x' "$strace" \
  || fail "native memory sample has no unwound stack (expected >=2 frames)"
grep -q '"name":"vuna.counter.sample.cpu"' "$strace" || fail "native trace has no CPU sample counter"
grep -q '"name":"vuna.counter.sample.mem"' "$strace" || fail "native trace has no memory sample counter"
# 采样环只保留最后 4096 条，覆盖范围由 window 标记说明（seen / kept / first / last）。
grep -q '"name":"vuna.mark.obs.sample.window.cpu","cat":"vuna.mark","args":{"seen":' "$strace" \
  || fail "native trace has no CPU sample window mark"
grep -q '"name":"vuna.mark.obs.sample.window.mem","cat":"vuna.mark","args":{"seen":' "$strace" \
  || fail "native trace has no memory sample window mark"
for kind in cpu mem; do
  kept=$(grep -c "\"name\":\"vuna.sample.$kind\"" "$strace")
  seen=$(grep "\"name\":\"vuna.counter.sample.$kind\"" "$strace" | sed -n 's/.*"value":\([0-9][0-9]*\).*/\1/p' | tail -1)
  [ -n "$seen" ] || fail "native $kind sample counter has no integer value"
  [ "$kept" -le 4096 ] || fail "native $kind sample ring kept $kept > 4096"
  [ "$seen" -ge "$kept" ] || fail "native $kind sample counter ($seen) < kept ($kept)"
done
for counter in vuna.counter.heap.words vuna.counter.alloc.words \
  vuna.counter.mem.rss_bytes vuna.counter.mem.peak_rss_bytes; do
  grep -q "\"name\":\"$counter\"" "$strace" || fail "native trace has no $counter"
done
"$VUNA_DEV" obs validate "$strace" >"$OUT/validate-sample.out" 2>&1 || {
  cat "$OUT/validate-sample.out" >&2
  fail "vuna-dev obs validate rejected the native sampling trace"
}

# trace 体积上限：小上限下必须截断并写标记，文件不能继续增长。
rm -rf "$OUT/trace-cap"
VUNA_OBS=1 VUNA_OBS_MAX_BYTES=4096 VUNA_OBS_DIR="$OUT/trace-cap" "$sbin" >"$OUT/sample-cap.out" 2>&1 ||
  fail "native sampling app run (trace cap) failed"
ctrace=$(find "$OUT/trace-cap" -name '*.jsonl' -type f 2>/dev/null | head -1)
[ -n "$ctrace" ] || fail "native trace cap run produced no trace"
grep -q '"name":"vuna.mark.obs.trace.truncated"' "$ctrace" \
  || fail "capped native trace has no truncation mark"
csize=$(wc -c <"$ctrace" | tr -d ' ')
[ "$csize" -le 8192 ] || fail "capped native trace is too large ($csize bytes)"
"$VUNA_DEV" obs validate "$ctrace" >"$OUT/validate-cap.out" 2>&1 || {
  cat "$OUT/validate-cap.out" >&2
  fail "vuna-dev obs validate rejected the capped native trace"
}

# ---------------------------------------------------------------- 8) GC 诊断行
# `selfExit` 直接走退出原语，普通返回路径的 probe 不会再执行；`gcend` 必须由退出原语写出。
gcpkg="$OUT/gc-exit-app"
mkdir -p "$gcpkg/apps"
printf '[package]\nname = "gc-exit"\n\n[dependencies]\nvuna-base = "%s"\n' "$PWD/packages/shared/base" >"$gcpkg/vuna.toml"
cat >"$gcpkg/apps/Main.vuna" <<'VEOF'
import Base
import Base.Effect.Process

grow : Int -> Int -> Int
grow n acc =
  if n <= 0 then acc
  else grow (n - 1) (acc + length [n, acc, n + acc])

main : Eff [ProcessOp] Int
main = do
  let x = grow 200000 0
  _ <- selfExit (if x > 0 then 0 else 1)
  pure 0
VEOF
"$VUNAC" pack --target native --out "$OUT/gc-exit-out" "$gcpkg" >"$OUT/gc-exit-build.out" 2>&1 || {
  cat "$OUT/gc-exit-build.out" >&2
  fail "GC exit probe app build failed"
}
VUNA_NATIVE_GC_LOG=1 "$OUT/gc-exit-out/bin/gc-exit" >/dev/null 2>"$OUT/gc-exit.log" || {
  fail "GC exit probe app run failed"
}
grep -Eq '^[0-9]+ gcstart total=' "$OUT/gc-exit.log" || fail "GC log has no timestamped gcstart"
grep -Eq '^[0-9]+ gc n=' "$OUT/gc-exit.log" || fail "GC log has no timestamped gc line"
grep -Eq '^[0-9]+ gcend total=' "$OUT/gc-exit.log" || fail "selfExit did not write gcend"

# `VUNA_NATIVE_GC_QUARANTINE=N`：死块先进隔离表再延后挂回尺寸类链，诊断行的
# `quarantine=` 是当前隔离块数（容量 = N 向上取到 2 的幂，缺省关时字段整个不出现）。
if grep -q 'quarantine=' "$OUT/gc-exit.log"; then
  fail "GC log has quarantine= while VUNA_NATIVE_GC_QUARANTINE is off"
fi
quarantine_run() { # N log
  VUNA_NATIVE_GC_QUARANTINE="$1" VUNA_NATIVE_GC_LOG=1 "$OUT/gc-exit-out/bin/gc-exit" >/dev/null 2>"$2" ||
    fail "quarantine probe app run failed (N=$1)"
  grep -Eq ' gc n=.* quarantine=[0-9]+$' "$2" || fail "GC log has no quarantine= field (N=$1)"
  qmax=$(sed -n 's/.* quarantine=\([0-9][0-9]*\)$/\1/p' "$2" | sort -n | tail -1)
  [ -n "$qmax" ] || fail "GC log has no quarantine= value (N=$1)"
  [ "$qmax" -gt 0 ] || fail "quarantine never held a block (N=$1)"
  echo "$qmax"
}
qmax=$(quarantine_run 64 "$OUT/gc-quarantine.log")
[ "$qmax" -le 64 ] || fail "quarantine=$qmax exceeds the configured 64"
qmax=$(quarantine_run 999999 "$OUT/gc-quarantine-cap.log")
[ "$qmax" -le 4096 ] || fail "quarantine=$qmax exceeds the 4096 clamp"

# 并行清扫分片（`gc_sweep_slice`，堆 ≥ 32 段才启用）的死块同样进隔离表：夹具每步丢一个
# ~560 KiB 数组，堆会撑到几十段。
qpkg="$OUT/gc-quar-app"
mkdir -p "$qpkg/apps"
printf '[package]\nname = "gc-quar"\n\n[dependencies]\nvuna-base = "%s"\n' \
  "$PWD/packages/shared/base" >"$qpkg/vuna.toml"
cat >"$qpkg/apps/Main.vuna" <<'VEOF'
import Base
import Base.Container.Array as Array
import Base.Data.Nat as Nat

churn : Int -> Int -> Int
churn n acc =
  if n <= 0 then acc
  else churn (n - 1) (acc + Nat.toInt (Array.length (Array.make (natFromInt 70000) 5)))

main : Int
main = churn 120 0
VEOF
"$VUNAC" pack --target native --out "$OUT/gc-quar-out" "$qpkg" >"$OUT/gc-quar-build.out" 2>&1 || {
  cat "$OUT/gc-quar-build.out" >&2
  fail "GC quarantine probe app build failed"
}
VUNA_NATIVE_GC_QUARANTINE=64 VUNA_NATIVE_GC_WORKERS=4 VUNA_NATIVE_GC_LOG=1 \
  "$OUT/gc-quar-out/bin/gc-quar" >/dev/null 2>"$OUT/gc-quarantine-par.log" ||
  fail "GC quarantine probe app run failed"
grep -Eq ' gc n=.*sweep=par.*quarantine=[1-9][0-9]*$' "$OUT/gc-quarantine-par.log" ||
  fail "parallel sweep did not quarantine any block"

echo "vuna-obs-schema: ok (traces in $OUT/traces)"

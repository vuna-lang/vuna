#!/bin/sh
# checks.vuna-tests：在沙箱里跑原生 suite（vuna-dev suite）。
#
# 由 checks/default.nix 的 mkCheck 调用：cwd 是已暂存的工作树，
# $VUNA / $VUNA_SEED 由 Nix 注入。章节脚本需要 VUNA_BASE / VUNA_OBS_PKG
# 指向仓库内的包目录。
set -eu

OUT=${1:?usage: vuna-tests.sh OUT}
: "${VUNA:?VUNA 未设置}"
: "${VUNA_DEV:?VUNA_DEV 未设置}"
: "${VUNA_SEED:?VUNA_SEED 未设置}"
VUNA_BASE=$PWD/packages/base
VUNA_OBS_PKG=$PWD/packages/obs
export VUNA_BASE VUNA_OBS_PKG VUNA_DEV VUNA_SEED

# 沙箱内一个 check 用私有包状态：worker/case 共享同一根（父进程预热一次），
# 但不写进源码树，也不依赖宿主 `~/.vuna`。
state_root=$(mktemp -d "${TMPDIR:-/tmp}/vuna-test-state.XXXXXX")
export VUNA_PKG_STATE="$state_root/state"
# 进程内会话读包状态目录（`<pkg>/.vuna` 或 `VUNA_PKG_STATE`），父进程自己改不了 env：
# warmup 子进程把接口写进这里，父进程的会话才读得到（否则每格 check 都静默回退全量）。
mkdir -p "$VUNA_PKG_STATE"

# 全局并发预算：Nix 给本 derivation 的 cores（或显式 VUNA_TEST_JOBS）；
# 不用 --jobs auto，否则 nix flake check 里会重复吃满所有核。
JOBS=${VUNA_TEST_JOBS:-${NIX_BUILD_CORES:-1}}
[ "$JOBS" -gt 0 ] 2>/dev/null || JOBS=1

# 分层：VUNA_TEST_TIERS 是空格分隔的 tier 名（gate = fast integration，e2e = e2e）。
# 空值 = 全量（本地调试）。有 `pkgState` 的派生直接把库包派的 `store/` 拷进本 check 的
# 私有 `VUNA_PKG_STATE`：接口按地址命中，与构建它的编译器是同一个 `cache-tag` 命名空间。
# 不只 e2e 需要：gate / 切片里的进程内 case 也会写模块状态，冷 store 下并行桶写同一路径
# 会撞 `writeFileAtomic` 的 pid 级临时文件；预热后写入改为命中/跳过。
# - 本地直接跑脚本（没有 `VUNA_PKG_STATE_SEED`）时退回现场 `vuna check`（仅 e2e）。
# 不预热仓库根：`check .` 只为 44g 一个 case 服务（它自己会 `check .`），却让每一片都付
# 一遍整个工作树的精化（runner 实测 35–50 s）。留给 44g 在自己的 lane 里付，与其它 case 并行。
# e2e 顺带跑 `tools` tier：这些 case 与 e2e 共享同一批预热产物，一起交给 LPT
# 才能按耗时摊开（单独跑时只有两个 case，分片后必然压在 1–2 片上）。
now_s() { date +%s; }
phase_t0=$(now_s)
seed_state() {
  old_ifs=$IFS
  IFS=':'
  for seed in $VUNA_PKG_STATE_SEED; do
    [ -d "$seed" ] || continue
    cp -a --reflink=auto --no-preserve=mode "$seed/." "$VUNA_PKG_STATE/"
  done
  IFS=$old_ifs
  chmod -R u+w "$VUNA_PKG_STATE"
}
if [ -n "${VUNA_PKG_STATE_SEED:-}" ]; then
  seed_state
else
  case " $VUNA_TEST_TIERS " in
    *" e2e "*)
      "$VUNA" check "$VUNA_BASE"
      "$VUNA" check packages/compiler
      ;;
  esac
fi
phase_t1=$(now_s)
TIER_ARGS=""
for tier in ${VUNA_TEST_TIERS:-}; do
  TIER_ARGS="$TIER_ARGS --tier $tier"
done
case " $VUNA_TEST_TIERS " in
  *" e2e "*) TIER_ARGS="$TIER_ARGS --tier tools" ;;
esac
# 后端矩阵：VUNA_TEST_BACKENDS 是空格分隔的目标名（ocaml / wasm / native）。
# 只跑 `matrix` 声明的允许面（见 test/suite.toml 与 testing.md）。
BACKEND_ARGS=""
for backend in ${VUNA_TEST_BACKENDS:-}; do
  BACKEND_ARGS="$BACKEND_ARGS --backend $backend"
done
MATRIX_ARGS=""
for matrix in ${VUNA_TEST_MATRICES:-}; do
  MATRIX_ARGS="$MATRIX_ARGS --matrix $matrix"
done
# 影响面切片：VUNA_TEST_AREAS 是空格分隔的 area 名（见 checks/slices.nix），
# 由 suite.toml 的 [family.areas] / steps 的 `# areas:` 认领。
AREA_ARGS=""
for area in ${VUNA_TEST_AREAS:-}; do
  AREA_ARGS="$AREA_ARGS --area $area"
done
# smoke / 定向回归：VUNA_TEST_ONLY_IDS 是空格分隔的完整 case id（`--only` 精确命中）。
ONLY_ARGS=""
for id in ${VUNA_TEST_ONLY_IDS:-}; do
  ONLY_ARGS="$ONLY_ARGS --only $id"
done
TIMEOUT=${VUNA_TEST_TIMEOUT:-240}
# 执行引擎：VUNA_TEST_ENGINE=next 走进程内并行引擎（case 在同一进程内按桶并行），
# 缺省 legacy。两种引擎的 case 选择 / 分片 / 报告一致，`--list` 也按同一份 id。
ENGINE_ARGS=""
case "${VUNA_TEST_ENGINE:-}" in
  "" | legacy) ;;
  next) ENGINE_ARGS="--engine next" ;;
  *)
    echo "vuna-tests: unknown VUNA_TEST_ENGINE=${VUNA_TEST_ENGINE}（legacy|next）" >&2
    exit 2
    ;;
esac
# CI 分片：VUNA_TEST_SHARD=i/N 把选中 case 按耗时均衡切成 N 份、只跑第 i 份。
# 每份仍是完整 case 集合的一部分（不是采样），union 由 runner 的分桶覆盖保证。
SHARD_ARGS=""
if [ -n "${VUNA_TEST_SHARD:-}" ]; then
  SHARD_ARGS="--shard $VUNA_TEST_SHARD"
fi
# 切片过滤后 case 数下限：先 `--list` 数一遍，低于下限直接失败——挡住「area 名打错 /
# family 掉出切片」变成 0 个 case 的全绿。`--list` 不编译、不执行 case。
if [ -n "${VUNA_TEST_MIN_CASES:-}" ]; then
  # shellcheck disable=SC2086
selected=$("$VUNA_DEV" suite --all --list $TIER_ARGS $BACKEND_ARGS $MATRIX_ARGS $AREA_ARGS $ONLY_ARGS $SHARD_ARGS $ENGINE_ARGS | grep -cE '^[A-Za-z][A-Za-z-]*/[A-Za-z0-9_]+/' || true)
  if [ "$selected" -lt "$VUNA_TEST_MIN_CASES" ]; then
    echo "vuna-tests: only $selected case(s) selected, VUNA_TEST_MIN_CASES requires >= $VUNA_TEST_MIN_CASES" >&2
    exit 1
  fi
fi
# `--all` 读 test/suite.toml 的 driver 清单；清单只维护这一份。
rc=0
# shellcheck disable=SC2086
"$VUNA_DEV" suite --all --jobs "$JOBS" --timeout "$TIMEOUT" --strict-skips $TIER_ARGS $BACKEND_ARGS $MATRIX_ARGS $AREA_ARGS $ONLY_ARGS $SHARD_ARGS $ENGINE_ARGS || rc=1
phase_t2=$(now_s)

# 包内单测（`vuna test <pkg>`：顶层 test/*.vuna）；http/web 的行为面不在 suite corpus 里。
# 切片按 VUNA_TEST_UNIT_PKGS 只跑相关包；未设置时跑全部。
run_unit_tests() {
  for pkg in "$@"; do
    [ -d "$pkg/test" ] || continue
    set -- "$pkg"/test/*.vuna
    [ -e "$1" ] || continue
    "$VUNA" test "$pkg" --jobs "$JOBS" || rc=1
  done
}
if [ "${VUNA_TEST_UNIT_PKGS+set}" = set ]; then
  # 切片显式声明单测包；空值表示该切片不跑包内单测。
  # shellcheck disable=SC2086
  run_unit_tests $VUNA_TEST_UNIT_PKGS
else
  run_unit_tests packages/*
fi

phase_t3=$(now_s)
# 分段耗时：分片的 wall 由「预热 + 主 suite + 尾部（包内单测；分片为空）」组成，
# 只有主 suite 参与 LPT 平衡。
echo "=== suite-timing warmup=$((phase_t1 - phase_t0))s cases=$((phase_t2 - phase_t1))s tail=$((phase_t3 - phase_t2))s"

# 调度权重：把本轮实测耗时表打进构建日志。runner 的机器特征与开发机差数倍，
# `test/suite/costs.baseline` 的 LPT 权重只能按 runner 上的读数重录。
if [ -f .local/test-suite/costs.tsv ]; then
  echo "=== suite-costs begin"
  cat .local/test-suite/costs.tsv
  echo "=== suite-costs end"
fi

exit "$rc"
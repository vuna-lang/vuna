#!/bin/sh
# native 自举 conformance：在自举出的 native 编译器上跑 backend-check。
#
# 两个登记项共用本脚本，档位只由 spec 的 `[check.env]` 决定：
#   * `vuna-native-conformance`（nightly / release）：
#       VUNA_BACKEND_SCOPES=all、JOBS=8、MAX_FAILS=20、SELFHOST_JOBS=2
#       `cases`（900+ 夹具的诊断对拍）整轮十几分钟，只在定时 / 发布跑。
#   * `vuna-native-conformance-pr`（PR / merge）：
#       VUNA_BACKEND_SCOPES=selfhost,parity、JOBS=4、MAX_FAILS=10
#       改了 native 后端就立刻知道自举还成立；`cases` 主要守前端，留在 nightly。
#
# 超时与并发按 CI runner（16 GiB）标定：selfhost 单成员峰值 RSS 5–6 GiB，所以 2 路；
# parity / cases 每条命令只编一个小程序，4–8 路。全部可用 env 覆盖。
set -eu

OUT=${1:?usage: native-conformance.sh OUT}
: "${VUNA_ALT_NATIVE:?VUNA_ALT_NATIVE 未设置（自举出的 native 编译器）}"

SCOPES=${VUNA_BACKEND_SCOPES:-selfhost,parity}
TARGETS=${VUNA_BACKEND_TARGETS:-native,wasm}
SELFHOST_JOBS=${VUNA_BACKEND_SELFHOST_JOBS:-2}
JOBS=${VUNA_BACKEND_JOBS:-4}
MAX_FAILS=${VUNA_BACKEND_MAX_FAILS:-10}

export TMPDIR="$PWD/.tmp"
mkdir -p "$TMPDIR"
export VUNA_ALT_NATIVE VUNA_BACKEND_SELFHOST_JOBS="$SELFHOST_JOBS" VUNA_BACKEND_JOBS="$JOBS"
export VUNA_BACKEND_TIMEOUT_SECS="${VUNA_BACKEND_TIMEOUT_SECS:-240}"
export VUNA_BACKEND_SELFHOST_TIMEOUT_SECS="${VUNA_BACKEND_SELFHOST_TIMEOUT_SECS:-600}"
export VUNA_BACKEND_MAX_FAILS="$MAX_FAILS"
# 全量 stage 校验（`vuna.pass.native.validate`）：缺省只查首末两步；全量在插件墙钟上
# 多约 2–4 %（读数见 docs/reference/backends/native-selfhost.md），换来每一步的形状回归当场报出。
export VUNA_STAGE_CHECK=all

bash checks/lib/backend-check.sh \
  --compiler native \
  --scope "$SCOPES" \
  --target "$TARGETS" \
  --jobs "$JOBS"

touch "$OUT/ok"

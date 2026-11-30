#!/bin/sh
# checks.vuna-lint-catch-all：`closed-adt-catch-all` 在**默认配置**（recommended 预设）下
# 必须是零 finding（gh#305 的收口条件）。
#
# 规则覆盖到 recommended 之后，`vuna-lint` 那一遍已经会把它算进来；这条 check 只是把
# 「它确实在 recommended 里、并且 workspace 里没有未标注的兜底」用一条独立命令钉死，
# 免得将来有人把它从 `lintRecommended` 挪回 `False` 而没人发现。
#
# 有意保留的兜底写行级抑制（`-- vuna-lint: disable-next-line closed-adt-catch-all` +
# 一句理由），理由落在站点旁边，不再有单独的 allowlist 文件。
set -eu

OUT=${1:?usage: lint-catch-all.sh OUT}
: "${VUNA:?VUNA 未设置}"

"$VUNA" lint --select closed-adt-catch-all --max-warnings 0

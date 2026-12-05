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
if [ -d ffi ]; then cp -R ffi "$BUILD/"; fi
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
C_MODULES=""
C_OBJS=""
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
B_dClass_dApplicative Base/Class/Applicative.ml Vuna_runtime
B_dClass_dMonad Base/Class/Monad.ml Vuna_runtime
B_dClass_dNeg Base/Class/Neg.ml Vuna_runtime
B_dClass_dNum Base/Class/Num.ml Vuna_runtime
B_dClass_dFunctor Base/Class/Functor.ml Vuna_runtime
B_dClass_dEq Base/Class/Eq.ml Vuna_runtime
B_dClass_dTraversable Base/Class/Traversable.ml Vuna_runtime
Vuna_deflocs Vuna_deflocs.ml Vuna_runtime
B_dClass_dMonoid Base/Class/Monoid.ml Vuna_runtime
Base_dVersion Vuna/Compiler/Base/Version.ml Vuna_runtime
B_dClass_dShow Base/Class/Show.ml Vuna_runtime
Frontend_dBudget Vuna/Compiler/Frontend/Budget.ml Vuna_runtime
B_dData_dBits Base/Data/Bits.ml Vuna_runtime
@
B_dClass_dHashable Base/Class/Hashable.ml Vuna_runtime B_dData_dBits
B_dClass_dFoldable Base/Class/Foldable.ml Vuna_runtime B_dClass_dMonoid
B_dClass_dInterp Base/Class/Interp.ml Vuna_runtime B_dClass_dShow
@
B_dData_dBool Base/Data/Bool.ml B_dClass_dHashable Vuna_runtime B_dClass_dShow
@
B_dClass_dOrd Base/Class/Ord.ml B_dClass_dHashable Vuna_runtime B_dData_dBool B_dClass_dEq B_dClass_dShow
@
B_dData_dInt Base/Data/Int.ml B_dClass_dOrd B_dClass_dNeg B_dClass_dHashable Vuna_runtime B_dClass_dNum B_dClass_dEq B_dClass_dShow
B_dData_dUnit Base/Data/Unit.ml B_dClass_dOrd B_dClass_dHashable Vuna_runtime B_dClass_dEq B_dClass_dMonoid B_dClass_dShow
B_dData_dMaybe Base/Data/Maybe.ml B_dClass_dApplicative B_dClass_dOrd B_dClass_dMonad B_dClass_dHashable Vuna_runtime B_dClass_dFoldable B_dData_dBool B_dClass_dFunctor B_dClass_dEq B_dClass_dTraversable B_dClass_dMonoid B_dClass_dShow
B_dData_dTuple Base/Data/Tuple.ml B_dClass_dOrd B_dClass_dHashable Vuna_runtime B_dClass_dEq B_dClass_dShow
@
B_dClass_dConvert Base/Class/Convert.ml Vuna_runtime B_dData_dMaybe
B_dData_dTuple_dOps Base/Data/Tuple/Ops.ml Vuna_runtime B_dData_dTuple
@
B_dData_dNat Base/Data/Nat.ml B_dClass_dConvert B_dClass_dOrd B_dClass_dHashable Vuna_runtime B_dClass_dNum B_dClass_dEq B_dClass_dMonoid B_dClass_dShow B_dData_dMaybe
B_dData_dList Base/Data/List.ml B_dClass_dApplicative B_dClass_dOrd B_dClass_dMonad B_dClass_dHashable Vuna_runtime B_dData_dTuple_dOps B_dClass_dFoldable B_dData_dBool B_dClass_dFunctor B_dClass_dEq B_dClass_dTraversable B_dClass_dMonoid B_dClass_dShow B_dData_dMaybe B_dData_dTuple
@
Base_dBytes Vuna/Compiler/Base/Bytes.ml Vuna_runtime B_dData_dList B_dData_dMaybe B_dData_dTuple
B_dClass_dEnumerate Base/Class/Enumerate.ml Vuna_runtime B_dData_dList
B_dContainer_dArrayRaw Base/Container/ArrayRaw.ml Vuna_runtime B_dData_dList B_dClass_dEq B_dClass_dShow
Base_dTuple Vuna/Compiler/Base/Tuple.ml Vuna_runtime B_dData_dList B_dData_dMaybe
B_dData_dFloat Base/Data/Float.ml B_dClass_dOrd B_dClass_dNeg Vuna_runtime B_dData_dTuple_dOps B_dData_dBool B_dClass_dNum B_dData_dList B_dClass_dEq B_dClass_dShow B_dData_dMaybe B_dData_dTuple
B_dData_dString Base/Data/String.ml B_dClass_dOrd B_dClass_dHashable Vuna_runtime B_dClass_dInterp B_dData_dList B_dClass_dEq B_dClass_dMonoid B_dData_dMaybe
B_dContainer_dQueue Base/Container/Queue.ml Vuna_runtime B_dClass_dFoldable B_dData_dList B_dClass_dFunctor B_dClass_dShow B_dData_dMaybe B_dData_dTuple
B_dData_dResult Base/Data/Result.ml B_dClass_dApplicative B_dClass_dMonad B_dClass_dHashable Vuna_runtime B_dClass_dFoldable B_dData_dList B_dClass_dFunctor B_dClass_dEq B_dClass_dTraversable B_dClass_dShow B_dData_dTuple
Vuna_dTarget_dOcaml_dModel Vuna/Target/Ocaml/Model.ml Vuna_runtime B_dData_dList B_dData_dMaybe B_dData_dTuple
Base_dHash Vuna/Compiler/Base/Hash.ml Vuna_runtime B_dData_dList B_dData_dBits
B_dData_dSort Base/Data/Sort.ml B_dClass_dOrd Vuna_runtime B_dData_dList B_dData_dTuple
@
Base_dSkipDir Vuna/Compiler/Base/SkipDir.ml B_dClass_dEnumerate Vuna_runtime B_dData_dString B_dData_dList B_dClass_dEq
Frontend_dCanonical_dPkg Vuna/Compiler/Frontend/Canonical/Pkg.ml Base_dBytes Vuna_runtime B_dData_dTuple_dOps B_dData_dList Base_dHash B_dData_dMaybe B_dData_dTuple
B_dContainer_dHashMap Base/Container/HashMap.ml B_dClass_dHashable B_dContainer_dArrayRaw Vuna_runtime B_dData_dTuple_dOps B_dClass_dFoldable B_dData_dString B_dData_dList B_dClass_dFunctor B_dClass_dEq B_dClass_dShow B_dData_dBits B_dData_dMaybe B_dData_dTuple
Base_dRuntimeSym Vuna/Compiler/Base/RuntimeSym.ml B_dClass_dEnumerate Vuna_runtime B_dData_dList
Base_dDiagnostics_dIc Vuna/Compiler/Base/Diagnostics/Ic.ml B_dClass_dEnumerate Vuna_runtime B_dData_dList B_dClass_dShow
Vuna_dTarget_dOcaml_dRender Vuna/Target/Ocaml/Render.ml Vuna_runtime B_dData_dList Vuna_dTarget_dOcaml_dModel B_dData_dMaybe B_dData_dTuple
Base_dSource Vuna/Compiler/Base/Source.ml Vuna_runtime B_dData_dTuple_dOps B_dData_dBool B_dData_dString B_dData_dList B_dData_dTuple
@
Frontend_dAst Vuna/Compiler/Frontend/Ast.ml Vuna_runtime B_dData_dList Base_dSource B_dData_dMaybe B_dData_dTuple
Base_dDiag Vuna/Compiler/Base/Diag.ml B_dData_dInt B_dClass_dApplicative B_dClass_dMonad Vuna_runtime B_dData_dString B_dData_dList B_dClass_dFunctor B_dClass_dEq Base_dDiagnostics_dIc Base_dSource B_dData_dMaybe B_dData_dTuple
Base_dIntrinsics Vuna/Compiler/Base/Intrinsics.ml B_dClass_dEnumerate Vuna_runtime B_dContainer_dHashMap B_dData_dBool B_dData_dString B_dData_dList Base_dRuntimeSym B_dData_dMaybe B_dData_dTuple
Vuna_dIr_dSym Vuna/Ir/Sym.ml B_dClass_dEnumerate Vuna_runtime B_dContainer_dHashMap B_dData_dString B_dData_dList Base_dRuntimeSym B_dData_dTuple
Core_dTerm Vuna/Compiler/Core/Term.ml B_dData_dInt Vuna_runtime B_dData_dTuple_dOps B_dContainer_dHashMap B_dData_dString B_dData_dList Base_dSource B_dData_dMaybe B_dData_dTuple
Frontend_dReserved Vuna/Compiler/Frontend/Reserved.ml Vuna_runtime Base_dTuple B_dData_dString B_dData_dList Base_dHash Base_dSource B_dData_dMaybe B_dData_dTuple
Vuna_dTarget_dOcaml_dRuntime Vuna/Target/Ocaml/Runtime.ml Vuna_runtime B_dData_dList Base_dRuntimeSym
B_dEffect_dCore Base/Effect/Core.ml B_dData_dInt B_dClass_dApplicative B_dClass_dMonad Vuna_runtime B_dContainer_dHashMap B_dData_dList B_dClass_dFunctor B_dData_dMaybe B_dData_dTuple
@
Loader_dAddr Vuna/Compiler/Loader/Addr.ml Base_dBytes Frontend_dAst Vuna_runtime B_dData_dList Base_dHash
Base_dDiagnostics_dSink Vuna/Compiler/Base/Diagnostics/Sink.ml Vuna_runtime Base_dDiag B_dContainer_dHashMap B_dData_dString B_dData_dList Base_dSource B_dData_dMaybe
Base_dDiag_dCodec Vuna/Compiler/Base/Diag/Codec.ml Base_dBytes Vuna_runtime Base_dDiag B_dData_dList Base_dSource B_dData_dMaybe B_dData_dTuple
Core_dCanonical Vuna/Compiler/Core/Canonical.ml Base_dBytes Vuna_runtime Core_dTerm B_dData_dList Base_dSource B_dData_dMaybe B_dData_dTuple
Vuna_dIr_dModel Vuna/Ir/Model.ml Vuna_runtime B_dData_dTuple_dOps Vuna_dIr_dSym B_dData_dList Base_dSource B_dData_dMaybe B_dData_dTuple
B_dEffect_dCursor Base/Effect/Cursor.ml Vuna_runtime B_dData_dTuple_dOps B_dData_dList B_dClass_dFunctor B_dEffect_dCore B_dData_dMaybe B_dData_dTuple
Frontend_dCanonical_dAst Vuna/Compiler/Frontend/Canonical/Ast.ml Base_dBytes B_dClass_dEnumerate Frontend_dAst Vuna_runtime B_dData_dTuple_dOps B_dData_dList B_dClass_dEq Base_dSource B_dData_dMaybe B_dData_dTuple
B_dContainer_dMutRef Base/Container/MutRef.ml Vuna_runtime B_dData_dUnit B_dEffect_dCore
Frontend_dAstQuery Vuna/Compiler/Frontend/AstQuery.ml Frontend_dAst Vuna_runtime B_dData_dTuple_dOps B_dData_dList B_dData_dMaybe B_dData_dTuple
Base_dObs Vuna/Compiler/Base/Obs.ml Vuna_runtime B_dEffect_dCore
B_dContainer_dMutDynArray Base/Container/MutDynArray.ml Vuna_runtime B_dData_dUnit B_dData_dList B_dEffect_dCore
Frontend_dName Vuna/Compiler/Frontend/Name.ml Frontend_dAst Vuna_runtime B_dData_dTuple_dOps B_dData_dBool Base_dIntrinsics Frontend_dReserved B_dData_dList Base_dSource B_dData_dMaybe B_dData_dTuple
Base_dCommon Vuna/Compiler/Base/Common.ml B_dClass_dApplicative B_dClass_dMonad Vuna_runtime Base_dDiag B_dData_dList B_dClass_dFunctor B_dEffect_dCore B_dData_dTuple
Core_dNat Vuna/Compiler/Core/Nat.ml Vuna_runtime Base_dIntrinsics Core_dTerm B_dData_dList B_dData_dMaybe B_dData_dTuple
B_dEffect_dHost Base/Effect/Host.ml Vuna_runtime B_dEffect_dCore
Loader_dClosure Vuna/Compiler/Loader/Closure.ml Vuna_runtime B_dData_dTuple_dOps Base_dDiag B_dData_dBool B_dData_dList B_dData_dMaybe B_dData_dTuple
@
B_dContainer_dArray Base/Container/Array.ml B_dContainer_dArrayRaw Vuna_runtime B_dClass_dFoldable B_dContainer_dMutDynArray B_dClass_dFunctor B_dEffect_dCore
Vuna_dIr_dSynthetic Vuna/Ir/Synthetic.ml Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Vuna_dIr_dSym B_dData_dList Base_dRuntimeSym B_dData_dMaybe B_dData_dTuple
Vuna_dIr_dRuntime Vuna/Ir/Runtime.ml Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps B_dData_dBool Vuna_dIr_dSym B_dData_dList Base_dRuntimeSym B_dData_dMaybe B_dData_dTuple
Vuna_dIr_dTail Vuna/Ir/Tail.ml Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps B_dContainer_dHashMap B_dData_dString B_dData_dResult B_dData_dList B_dData_dMaybe B_dData_dTuple
B_dEffect_dClock Base/Effect/Clock.ml Vuna_runtime B_dEffect_dHost B_dEffect_dCore
B_dEffect_dConsole Base/Effect/Console.ml Vuna_runtime B_dEffect_dHost B_dEffect_dCore
Core_dEval Vuna/Compiler/Core/Eval.ml B_dData_dInt Vuna_runtime B_dData_dTuple_dOps B_dContainer_dHashMap B_dData_dBool Base_dIntrinsics Base_dObs Core_dTerm B_dData_dFloat B_dData_dList Core_dNat B_dClass_dEq Base_dSource B_dData_dMaybe B_dData_dTuple
Lowering_dErased Vuna/Compiler/Lowering/Erased.ml Vuna_runtime B_dData_dTuple_dOps Base_dDiag B_dData_dBool Core_dTerm Base_dCommon B_dData_dList B_dData_dMaybe B_dData_dTuple
Vuna_dIr_dDispatch Vuna/Ir/Dispatch.ml Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Base_dIntrinsics Vuna_dIr_dSym B_dData_dList Base_dRuntimeSym B_dData_dMaybe B_dData_dTuple
B_dEffect_dProcess Base/Effect/Process.ml Vuna_runtime B_dData_dResult B_dData_dList B_dEffect_dHost B_dEffect_dCore
B_dEffect_dEnv Base/Effect/Env.ml Vuna_runtime B_dEffect_dHost B_dEffect_dCore B_dData_dMaybe
Vuna_dIr_dCodec Vuna/Ir/Codec.ml Base_dBytes Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Vuna_dIr_dSym B_dData_dList Base_dSource B_dData_dMaybe B_dData_dTuple
Vuna_dTarget_dOcaml_dDecl Vuna/Target/Ocaml/Decl.ml Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps B_dContainer_dHashMap Base_dIntrinsics B_dData_dString B_dData_dList Vuna_dTarget_dOcaml_dModel Vuna_dTarget_dOcaml_dRender Base_dSource B_dData_dMaybe B_dData_dTuple
B_dEffect_dTty Base/Effect/Tty.ml Vuna_runtime B_dEffect_dHost B_dEffect_dCore
Frontend_dAstWalk Vuna/Compiler/Frontend/AstWalk.ml Frontend_dAst Vuna_runtime B_dData_dTuple_dOps Base_dDiag Base_dCommon B_dData_dList B_dData_dMaybe B_dData_dTuple
Vuna_dIr_dDirect Vuna/Ir/Direct.ml Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps B_dData_dList B_dData_dMaybe B_dData_dTuple
B_dEffect_dExit Base/Effect/Exit.ml Vuna_runtime B_dEffect_dHost B_dEffect_dCore
B_dEffect_dFs Base/Effect/Fs.ml B_dClass_dOrd Vuna_runtime B_dEffect_dCursor B_dData_dBool B_dData_dString B_dData_dResult B_dData_dList B_dEffect_dHost B_dEffect_dCore B_dData_dSort B_dData_dMaybe B_dData_dTuple
B_dEffect_dArgs Base/Effect/Args.ml Vuna_runtime B_dData_dList B_dEffect_dHost B_dEffect_dCore
Elab_dTermination_dMeasure Vuna/Compiler/Elab/Termination/Measure.ml Frontend_dAst Vuna_runtime B_dData_dTuple_dOps B_dContainer_dHashMap Frontend_dAstQuery B_dData_dString Frontend_dName B_dData_dList Base_dSource B_dData_dMaybe B_dData_dTuple
@
Elab_dTermination_dWalk Vuna/Compiler/Elab/Termination/Walk.ml Frontend_dAst Vuna_runtime B_dData_dTuple_dOps B_dContainer_dHashMap Frontend_dAstQuery B_dData_dString B_dData_dList Frontend_dAstWalk Base_dSource B_dData_dMaybe Elab_dTermination_dMeasure B_dData_dTuple
Base_dStore Vuna/Compiler/Base/Store.ml Vuna_runtime B_dData_dTuple_dOps B_dData_dBool Base_dObs B_dData_dString B_dData_dList Base_dHash B_dClass_dEq B_dEffect_dFs B_dEffect_dCore B_dData_dMaybe B_dData_dTuple
Driver_dSplit Vuna/Compiler/Driver/Split.ml B_dData_dInt Base_dBytes B_dClass_dOrd Vuna_runtime B_dData_dTuple_dOps Base_dDiag B_dContainer_dHashMap B_dData_dString B_dClass_dNum B_dData_dNat B_dData_dList Base_dHash B_dEffect_dFs Base_dSource B_dEffect_dCore B_dData_dSort B_dData_dMaybe B_dData_dTuple
Loader_dFingerprint Vuna/Compiler/Loader/Fingerprint.ml Loader_dAddr B_dClass_dOrd Vuna_runtime B_dData_dTuple_dOps B_dData_dString B_dEffect_dEnv B_dData_dList Base_dHash Base_dVersion B_dEffect_dFs Base_dSource B_dEffect_dCore B_dData_dSort B_dData_dMaybe B_dData_dTuple
Elab_dTypes Vuna/Compiler/Elab/Types.ml B_dData_dInt Frontend_dAst Vuna_runtime B_dData_dTuple_dOps Base_dDiag Core_dEval B_dContainer_dHashMap B_dData_dBool Core_dTerm B_dData_dString B_dContainer_dQueue B_dData_dList Base_dSource B_dData_dMaybe B_dData_dTuple
Frontend_dPackages_dState Vuna/Compiler/Frontend/Packages/State.ml Vuna_runtime B_dEffect_dEnv B_dEffect_dFs Base_dSource B_dEffect_dCore
Elab_dSig Vuna/Compiler/Elab/Sig.ml Frontend_dAst Vuna_runtime B_dData_dTuple_dOps B_dContainer_dHashMap Base_dIntrinsics Core_dTerm B_dData_dString Frontend_dName B_dData_dList Frontend_dAstWalk Base_dSource B_dData_dMaybe B_dData_dTuple
B_dData_dVec Base/Data/Vec.ml B_dContainer_dArray B_dContainer_dArrayRaw Vuna_runtime B_dClass_dFoldable B_dData_dList B_dClass_dFunctor B_dClass_dEq B_dClass_dShow B_dData_dMaybe
Base_dIgnore Vuna/Compiler/Base/Ignore.ml Vuna_runtime B_dData_dBool B_dData_dString B_dData_dList B_dClass_dEq B_dEffect_dFs Base_dSource B_dEffect_dCore B_dData_dMaybe
@
Base_dWalk Vuna/Compiler/Base/Walk.ml Vuna_runtime B_dData_dList Base_dIgnore B_dEffect_dFs B_dEffect_dCore B_dData_dMaybe
Elab_dMetaSpans Vuna/Compiler/Elab/MetaSpans.ml Vuna_runtime B_dData_dTuple_dOps Elab_dTypes Core_dTerm B_dData_dList Base_dSource B_dData_dMaybe B_dData_dTuple
Base_dDiagnostics_dCommon Vuna/Compiler/Base/Diagnostics/Common.ml Vuna_runtime Base_dDiag B_dData_dList B_dData_dVec Base_dSource B_dData_dMaybe
Elab_dRepresentation Vuna/Compiler/Elab/Representation.ml Vuna_runtime B_dData_dTuple_dOps B_dData_dBool Base_dIntrinsics Elab_dTypes Core_dTerm B_dData_dList B_dData_dMaybe B_dData_dTuple
@
Base_dDiagnostics_dTc Vuna/Compiler/Base/Diagnostics/Tc.ml B_dClass_dEnumerate Vuna_runtime B_dData_dTuple_dOps Base_dDiag B_dData_dString B_dData_dList B_dData_dVec B_dClass_dShow Base_dSource Base_dDiagnostics_dCommon B_dData_dMaybe B_dData_dTuple
Base_dDiagnostics_dPkg Vuna/Compiler/Base/Diagnostics/Pkg.ml B_dClass_dEnumerate Vuna_runtime Base_dDiag B_dData_dList B_dData_dVec B_dClass_dShow Base_dSource Base_dDiagnostics_dCommon B_dData_dMaybe
Base_dDiagnostics_dLoader Vuna/Compiler/Base/Diagnostics/Loader.ml B_dClass_dEnumerate Vuna_runtime Base_dDiag B_dData_dList B_dData_dVec B_dClass_dShow Base_dDiagnostics_dCommon
Base_dDiagnostics_dWarning Vuna/Compiler/Base/Diagnostics/Warning.ml B_dClass_dEnumerate Vuna_runtime Base_dDiag B_dData_dList B_dData_dVec B_dClass_dShow Base_dSource Base_dDiagnostics_dCommon B_dData_dMaybe
Base_dDiagnostics_dCg Vuna/Compiler/Base/Diagnostics/Cg.ml B_dClass_dEnumerate Vuna_runtime Base_dDiag B_dData_dList B_dData_dVec B_dClass_dShow Base_dSource Base_dDiagnostics_dCommon B_dData_dMaybe
Base_dDiagnostics_dFrontend Vuna/Compiler/Base/Diagnostics/Frontend.ml B_dClass_dEnumerate Vuna_runtime Base_dDiag B_dData_dList B_dData_dVec B_dClass_dShow Base_dSource Base_dDiagnostics_dCommon B_dData_dMaybe
Base_dDiagnostics_dRn Vuna/Compiler/Base/Diagnostics/Rn.ml B_dClass_dEnumerate Vuna_runtime Base_dDiag B_dData_dList B_dData_dVec B_dClass_dShow Base_dSource Base_dDiagnostics_dCommon B_dData_dMaybe
@
Elab_dCoverage Vuna/Compiler/Elab/Coverage.ml Frontend_dAst Base_dDiagnostics_dTc Vuna_runtime B_dData_dTuple_dOps Base_dDiag B_dData_dBool Base_dIntrinsics B_dData_dString Frontend_dReserved B_dData_dList Base_dSource B_dData_dMaybe B_dData_dTuple
Elab_dPrelude Vuna/Compiler/Elab/Prelude.ml Base_dDiagnostics_dTc Vuna_runtime B_dData_dTuple_dOps Base_dDiag Base_dIntrinsics Core_dTerm B_dData_dList Base_dSource B_dData_dMaybe B_dData_dTuple
Frontend_dLexer Vuna/Compiler/Frontend/Lexer.ml Vuna_runtime Base_dDiag B_dData_dBool B_dData_dString B_dData_dList Base_dDiagnostics_dFrontend Frontend_dBudget Base_dSource B_dData_dMaybe B_dData_dTuple
Elab_dRecords Vuna/Compiler/Elab/Records.ml Frontend_dAst Base_dDiagnostics_dTc Vuna_runtime Base_dDiag Base_dIntrinsics Frontend_dAstQuery Frontend_dReserved Base_dCommon B_dData_dList Base_dSource Base_dDiagnostics_dCommon B_dData_dMaybe B_dData_dTuple
Vuna_dIr_dAnalysis Vuna/Ir/Analysis.ml B_dData_dInt Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Base_dDiag B_dContainer_dHashMap Base_dDiagnostics_dCg B_dData_dString Base_dCommon B_dData_dList Base_dSource B_dData_dMaybe B_dData_dTuple
Base_dDiagnostics Vuna/Compiler/Base/Diagnostics.ml Base_dDiagnostics_dTc Vuna_runtime Base_dDiagnostics_dPkg Base_dDiagnostics_dLoader Base_dDiagnostics_dWarning Base_dDiagnostics_dCg B_dData_dString B_dData_dList Base_dDiagnostics_dFrontend Base_dDiagnostics_dIc Base_dDiagnostics_dRn B_dData_dMaybe B_dData_dTuple
Loader_dSelectors Vuna/Compiler/Loader/Selectors.ml Frontend_dAst Vuna_runtime Base_dDiag B_dData_dBool B_dData_dString Base_dCommon B_dData_dList B_dClass_dEq Base_dDiagnostics_dRn B_dData_dMaybe
Core_dConv Vuna/Compiler/Core/Conv.ml Base_dDiagnostics_dTc Vuna_runtime B_dData_dTuple_dOps Base_dDiag Core_dEval B_dContainer_dHashMap B_dData_dBool Base_dIntrinsics Base_dObs Core_dTerm Base_dCommon B_dData_dList Core_dNat B_dClass_dEq Base_dSource B_dData_dMaybe B_dData_dTuple
Elab_dTermination_dScc Vuna/Compiler/Elab/Termination/Scc.ml Elab_dTermination_dWalk Frontend_dAst Base_dDiagnostics_dTc Vuna_runtime B_dData_dTuple_dOps Base_dDiag B_dContainer_dHashMap B_dData_dBool Frontend_dAstQuery Base_dObs B_dData_dString B_dData_dList Frontend_dAstWalk B_dClass_dEq Base_dSource B_dData_dMaybe Elab_dTermination_dMeasure B_dData_dTuple
@
Frontend_dToml Vuna/Compiler/Frontend/Toml.ml Vuna_runtime Frontend_dLexer B_dData_dTuple_dOps Base_dDiag Base_dDiagnostics_dPkg B_dData_dString B_dData_dList B_dClass_dEq Base_dSource B_dData_dBits B_dData_dMaybe B_dData_dTuple
Frontend_dCst Vuna/Compiler/Frontend/Cst.ml B_dData_dInt Frontend_dAst Vuna_runtime Frontend_dLexer B_dData_dTuple_dOps Base_dDiag B_dContainer_dHashMap Base_dObs B_dData_dList Base_dSource B_dData_dMaybe B_dData_dTuple
Vuna_dIr_dValidate Vuna/Ir/Validate.ml Vuna_dIr_dRuntime Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Base_dDiag B_dContainer_dHashMap Vuna_dIr_dSym Vuna_dIr_dAnalysis Base_dDiagnostics_dCg B_dData_dString Base_dCommon B_dData_dList Base_dRuntimeSym B_dData_dMaybe B_dData_dTuple
Elab_dMatch Vuna/Compiler/Elab/Match.ml Elab_dCoverage Frontend_dAst Base_dDiagnostics_dTc Vuna_runtime B_dData_dTuple_dOps Base_dDiag Base_dIntrinsics Frontend_dAstQuery Frontend_dReserved Base_dCommon B_dData_dList Base_dSource B_dData_dMaybe B_dData_dTuple
Elab_dTermination Vuna/Compiler/Elab/Termination.ml Elab_dTermination_dWalk Frontend_dAst Base_dDiagnostics_dTc Vuna_runtime B_dData_dTuple_dOps Base_dDiag B_dContainer_dHashMap Frontend_dAstQuery B_dData_dString Base_dCommon B_dData_dList Frontend_dAstWalk Elab_dTermination_dScc Base_dSource B_dData_dMaybe Elab_dTermination_dMeasure B_dData_dTuple
Base_dDiag_dFormat Vuna/Compiler/Base/Diag/Format.ml Vuna_runtime Base_dDiag B_dData_dBool Base_dDiagnostics B_dData_dString B_dClass_dInterp B_dData_dList Base_dVersion B_dEffect_dFs Base_dSource B_dEffect_dCore B_dData_dMaybe
Elab_dDerive Vuna/Compiler/Elab/Derive.ml Frontend_dAst Base_dDiagnostics_dTc Vuna_runtime B_dData_dTuple_dOps Base_dDiag Elab_dRecords Base_dIntrinsics Base_dTuple Frontend_dReserved Base_dCommon B_dData_dList Loader_dSelectors Base_dSource B_dData_dMaybe B_dData_dTuple
Vuna_dTarget_dOcaml_dTerm Vuna/Target/Ocaml/Term.ml B_dClass_dOrd Vuna_dIr_dRuntime Vuna_dIr_dModel Vuna_runtime Vuna_dIr_dTail B_dData_dTuple_dOps Base_dDiag Vuna_dIr_dSym Vuna_dIr_dAnalysis B_dData_dString Base_dCommon B_dData_dList Vuna_dTarget_dOcaml_dModel Vuna_dTarget_dOcaml_dRuntime Vuna_dTarget_dOcaml_dDecl Base_dRuntimeSym Vuna_dTarget_dOcaml_dRender Base_dSource B_dData_dSort B_dData_dMaybe B_dData_dTuple
Elab_dMeta Vuna/Compiler/Elab/Meta.ml Frontend_dAst Elab_dPrelude Base_dDiagnostics_dTc Vuna_runtime B_dData_dTuple_dOps Base_dDiag Core_dEval B_dContainer_dHashMap B_dData_dBool Base_dIntrinsics Base_dObs Elab_dTypes Core_dTerm B_dData_dString Frontend_dReserved Elab_dSig Base_dCommon B_dData_dList Core_dConv B_dClass_dEq Base_dSource Elab_dRepresentation B_dData_dMaybe B_dData_dTuple
@
Lowering_dChecks Vuna/Compiler/Lowering/Checks.ml Vuna_runtime Base_dDiag Core_dEval B_dContainer_dHashMap B_dData_dBool Elab_dTypes Core_dTerm Base_dDiagnostics_dCg B_dData_dString Base_dCommon Elab_dMeta B_dData_dList Core_dNat B_dData_dMaybe B_dData_dTuple
Driver_dDt_dAutoSig Vuna/Compiler/Driver/Dt/AutoSig.ml Frontend_dAst Vuna_runtime Base_dDiag Core_dTerm B_dData_dString Base_dCommon Elab_dMeta B_dData_dList B_dData_dMaybe B_dData_dTuple
Elab_dInstName Vuna/Compiler/Elab/InstName.ml Base_dBytes Frontend_dAst Vuna_runtime Frontend_dCanonical_dAst B_dData_dString Elab_dMeta B_dData_dList Base_dHash
Elab_dUsage Vuna/Compiler/Elab/Usage.ml Base_dDiagnostics_dTc Vuna_runtime B_dData_dTuple_dOps Base_dDiag Core_dEval B_dData_dBool Base_dDiagnostics_dWarning Elab_dTypes Core_dTerm B_dData_dString Frontend_dReserved Base_dCommon Elab_dMeta B_dData_dList B_dData_dVec Base_dSource B_dData_dMaybe B_dData_dTuple
Elab_dTermination_dElabInput Vuna/Compiler/Elab/Termination/ElabInput.ml Frontend_dAst Vuna_runtime B_dData_dTuple_dOps B_dContainer_dHashMap B_dData_dBool Base_dIntrinsics Elab_dTypes Core_dTerm B_dData_dString Elab_dMeta B_dData_dList Core_dNat Base_dSource B_dData_dMaybe B_dData_dTuple
Frontend_dMacro Vuna/Compiler/Frontend/Macro.ml Frontend_dAst Vuna_runtime Frontend_dCst Frontend_dReserved B_dData_dList Frontend_dAstWalk Base_dSource B_dData_dMaybe
Elab_dTerm_dSupport Vuna/Compiler/Elab/Term/Support.ml Frontend_dAst Base_dDiagnostics_dTc Vuna_runtime Base_dDiag Core_dEval B_dData_dBool Elab_dTypes Core_dTerm Frontend_dReserved Elab_dMeta B_dData_dList Base_dSource B_dData_dMaybe B_dData_dTuple
Loader_dFixity Vuna/Compiler/Loader/Fixity.ml Frontend_dAst Vuna_runtime Frontend_dCst Frontend_dLexer B_dData_dTuple_dOps Base_dDiag B_dContainer_dHashMap B_dData_dString Base_dCommon B_dData_dList Frontend_dAstWalk Base_dDiagnostics_dRn Base_dSource B_dData_dMaybe B_dData_dTuple
Vuna_dIr_dPasses Vuna/Ir/Passes.ml Vuna_dIr_dModel Vuna_runtime Vuna_dIr_dValidate Base_dDiag Base_dObs B_dData_dResult B_dData_dList B_dData_dMaybe B_dData_dTuple
Frontend_dAstView Vuna/Compiler/Frontend/AstView.ml Frontend_dAst Vuna_runtime Frontend_dCst B_dData_dList B_dData_dMaybe
Vuna_dTarget_dOcaml_dAssembly Vuna/Target/Ocaml/Assembly.ml Vuna_dIr_dModel Vuna_runtime Base_dDiag Vuna_dTarget_dOcaml_dTerm Base_dCommon B_dData_dList Vuna_dTarget_dOcaml_dDecl Vuna_dTarget_dOcaml_dRender B_dData_dTuple
Elab_dDict Vuna/Compiler/Elab/Dict.ml Elab_dPrelude Base_dDiagnostics_dTc Vuna_runtime B_dData_dTuple_dOps Base_dDiag Core_dEval B_dData_dBool Base_dIntrinsics Elab_dTypes Core_dTerm B_dData_dString Base_dCommon Elab_dMeta B_dData_dList Elab_dMetaSpans Core_dConv Base_dSource Elab_dRepresentation B_dData_dMaybe B_dData_dTuple
Frontend_dManifest Vuna/Compiler/Frontend/Manifest.ml B_dClass_dApplicative B_dClass_dMonad Frontend_dToml Vuna_runtime Base_dDiag Base_dDiagnostics_dPkg B_dData_dBool B_dData_dString B_dContainer_dQueue Base_dCommon B_dData_dList B_dClass_dFunctor B_dClass_dEq Base_dSource B_dData_dMaybe B_dData_dTuple
Frontend_dParser_dSupport Vuna/Compiler/Frontend/Parser/Support.ml Frontend_dAst Vuna_runtime Frontend_dCst Frontend_dLexer B_dData_dTuple_dOps Base_dDiag B_dData_dBool Base_dCommon B_dData_dList Base_dDiagnostics_dFrontend Frontend_dBudget Base_dSource B_dData_dMaybe B_dData_dTuple
@
Frontend_dParser Vuna/Compiler/Frontend/Parser.ml Frontend_dAst Vuna_runtime Frontend_dCst Frontend_dLexer B_dData_dTuple_dOps Base_dDiag B_dContainer_dHashMap B_dData_dBool Base_dTuple Frontend_dAstView B_dData_dString Frontend_dReserved Base_dCommon B_dData_dList B_dData_dVec Base_dDiagnostics_dFrontend Frontend_dParser_dSupport Base_dSource B_dData_dMaybe B_dData_dTuple
Elab_dInstCoherence Vuna/Compiler/Elab/InstCoherence.ml Base_dBytes Core_dCanonical Vuna_runtime Base_dDiag Core_dEval Elab_dTypes Core_dTerm B_dData_dString Elab_dDict Frontend_dReserved Elab_dMeta B_dData_dList Core_dConv Base_dHash B_dData_dMaybe B_dData_dTuple
Frontend_dPackages_dSource Vuna/Compiler/Frontend/Packages/Source.ml Base_dSkipDir Frontend_dCanonical_dPkg Vuna_runtime Base_dDiag B_dData_dString B_dData_dList Frontend_dManifest Base_dHash Base_dIgnore B_dEffect_dFs B_dEffect_dCore B_dData_dSort B_dData_dMaybe B_dData_dTuple
Lowering_dEnv Vuna/Compiler/Lowering/Env.ml Lowering_dChecks B_dData_dInt Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Base_dDiag Core_dEval B_dContainer_dHashMap B_dData_dBool Base_dIntrinsics Lowering_dErased Elab_dTypes Core_dTerm B_dData_dString Base_dCommon Elab_dMeta B_dData_dList Base_dSource Elab_dRepresentation B_dData_dMaybe B_dData_dTuple
Lowering_dEntry Vuna/Compiler/Lowering/Entry.ml Lowering_dChecks Vuna_dIr_dRuntime Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Base_dDiag Core_dEval B_dContainer_dHashMap Base_dIntrinsics Elab_dTypes Core_dTerm B_dData_dString B_dData_dList B_dData_dMaybe B_dData_dTuple
Elab_dCase Vuna/Compiler/Elab/Case.ml Elab_dCoverage Frontend_dAst Elab_dUsage Base_dDiagnostics_dTc Vuna_runtime B_dData_dTuple_dOps Base_dDiag Core_dEval B_dData_dBool Base_dIntrinsics Base_dDiagnostics_dWarning Elab_dTypes Core_dTerm B_dData_dString Base_dCommon Elab_dMeta B_dData_dList Core_dNat Core_dConv B_dClass_dEq Base_dSource B_dData_dMaybe B_dData_dTuple
Driver_dGraph Vuna/Compiler/Driver/Graph.ml Loader_dAddr Vuna_runtime Base_dDiag B_dData_dBool Vuna_dIr_dPasses B_dData_dString B_dData_dList Loader_dClosure B_dData_dMaybe B_dData_dTuple
@
Lowering_dTy Vuna/Compiler/Lowering/Ty.ml Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Base_dDiag Core_dEval B_dContainer_dHashMap B_dData_dBool Base_dIntrinsics Lowering_dEnv Elab_dTypes Core_dTerm B_dData_dString Base_dCommon B_dData_dList Elab_dRepresentation B_dData_dMaybe B_dData_dTuple
Elab_dTerm_dImpl Vuna/Compiler/Elab/Term/Impl.ml Elab_dCoverage B_dData_dInt Frontend_dAst B_dClass_dOrd Elab_dPrelude Base_dDiagnostics_dTc Vuna_runtime B_dData_dTuple_dOps Base_dDiag Elab_dRecords Elab_dMatch Elab_dTerm_dSupport Core_dEval B_dData_dBool Base_dIntrinsics Base_dObs Elab_dTypes Core_dTerm B_dData_dString Elab_dDict Elab_dCase Frontend_dReserved B_dData_dNat Base_dCommon Elab_dMeta B_dData_dList Elab_dMetaSpans Core_dConv B_dClass_dEq B_dClass_dTraversable Base_dSource B_dData_dMaybe B_dData_dTuple
Frontend_dPackages_dPkg Vuna/Compiler/Frontend/Packages/Pkg.ml Frontend_dCanonical_dPkg Base_dStore Vuna_runtime B_dData_dUnit B_dData_dTuple_dOps Base_dDiag Base_dDiagnostics_dPkg Frontend_dPackages_dSource B_dContainer_dHashMap B_dData_dBool B_dContainer_dMutRef B_dData_dString B_dEffect_dEnv B_dData_dList Frontend_dManifest B_dClass_dEq B_dEffect_dFs Base_dSource B_dEffect_dCore B_dData_dMaybe B_dData_dTuple
Driver_dDt_dInterp Vuna/Compiler/Driver/Dt/Interp.ml Vuna_runtime B_dData_dTuple_dOps Base_dDiag Core_dEval B_dContainer_dHashMap B_dData_dBool Base_dIntrinsics Elab_dTypes Core_dTerm Base_dDiagnostics_dCg B_dData_dString Lowering_dEntry B_dData_dList Base_dSource B_dData_dMaybe B_dData_dTuple
@
Loader_dModules Vuna/Compiler/Loader/Modules.ml Frontend_dAst Vuna_runtime Frontend_dCst Frontend_dLexer B_dData_dTuple_dOps Base_dDiag B_dContainer_dHashMap Base_dDiagnostics_dLoader B_dData_dBool B_dData_dString Base_dCommon B_dData_dList Frontend_dPackages_dPkg Base_dHash B_dClass_dEq Loader_dClosure B_dEffect_dFs Base_dDiagnostics_dRn Base_dSource B_dEffect_dCore B_dData_dSort B_dData_dMaybe B_dData_dTuple
Lowering_dProgram Vuna/Compiler/Lowering/Program.ml Lowering_dChecks Lowering_dTy Vuna_dIr_dRuntime Vuna_dIr_dModel Vuna_runtime Vuna_dIr_dValidate B_dData_dTuple_dOps Base_dDiag Core_dEval B_dContainer_dHashMap B_dData_dBool Base_dIntrinsics Vuna_dIr_dDispatch Lowering_dEnv Vuna_dIr_dSym Base_dObs Elab_dTypes Core_dTerm Vuna_dIr_dAnalysis Base_dDiagnostics_dCg B_dData_dString Lowering_dEntry Base_dCommon B_dData_dList Core_dNat Vuna_dTarget_dOcaml_dDecl Base_dRuntimeSym Base_dSource Elab_dRepresentation B_dData_dMaybe B_dData_dTuple
Driver_dCompile_dSemantics Vuna/Compiler/Driver/Compile/Semantics.ml Vuna_runtime B_dData_dTuple_dOps B_dData_dString B_dData_dList Frontend_dPackages_dPkg Frontend_dManifest B_dData_dMaybe B_dData_dTuple
Elab_dTerm Vuna/Compiler/Elab/Term.ml Frontend_dAst Vuna_runtime Elab_dTerm_dImpl Frontend_dAstQuery Elab_dTypes Core_dTerm B_dData_dList Base_dSource B_dData_dMaybe B_dData_dTuple
@
Elab_dCanonical Vuna/Compiler/Elab/Canonical.ml Base_dBytes Frontend_dAst Core_dCanonical Loader_dModules Vuna_runtime Elab_dRecords Frontend_dCanonical_dAst Elab_dTypes Core_dTerm B_dData_dList Base_dSource B_dData_dMaybe B_dData_dTuple
Elab_dClass Vuna/Compiler/Elab/Class.ml Elab_dCoverage B_dData_dInt Frontend_dAst Elab_dInstCoherence Elab_dInstName Base_dDiagnostics_dTc Vuna_runtime B_dData_dTuple_dOps Base_dDiag Elab_dMatch Core_dEval B_dContainer_dHashMap Base_dIntrinsics Elab_dTerm_dImpl Base_dObs Elab_dTypes Core_dTerm B_dData_dString B_dClass_dInterp Elab_dDict Elab_dCase Frontend_dName Frontend_dReserved Elab_dSig Base_dCommon Elab_dMeta B_dData_dList Core_dConv Frontend_dAstWalk Elab_dTerm Base_dSource B_dData_dMaybe B_dData_dTuple
Driver_dDt_dVisibility Vuna/Compiler/Driver/Dt/Visibility.ml Frontend_dAst Loader_dModules Vuna_runtime B_dData_dList B_dData_dMaybe B_dData_dTuple
Driver_dDt_dWarn Vuna/Compiler/Driver/Dt/Warn.ml Loader_dModules Vuna_runtime Base_dDiag B_dContainer_dHashMap Base_dIntrinsics Base_dDiagnostics_dWarning Elab_dTypes Core_dTerm B_dData_dString B_dData_dList Frontend_dPackages_dPkg Base_dSource B_dData_dMaybe B_dData_dTuple
Loader_dResolve Vuna/Compiler/Loader/Resolve.ml Frontend_dAst Loader_dModules Base_dDiagnostics_dTc Vuna_runtime Frontend_dLexer B_dData_dTuple_dOps Base_dDiag B_dContainer_dHashMap B_dData_dBool Base_dIntrinsics Base_dTuple B_dData_dString Frontend_dName Frontend_dReserved Base_dCommon B_dData_dList Loader_dSelectors Frontend_dAstWalk Base_dDiagnostics_dFrontend Base_dDiagnostics_dRn Base_dSource B_dData_dMaybe B_dData_dTuple
Elab_dData Vuna/Compiler/Elab/Data.ml Frontend_dAst Elab_dPrelude Base_dDiagnostics_dTc Vuna_runtime Base_dDiag Elab_dRecords B_dContainer_dHashMap B_dData_dBool Base_dIntrinsics Elab_dTypes Core_dTerm Base_dCommon Elab_dMeta B_dData_dList Elab_dTerm Base_dSource Elab_dRepresentation B_dData_dMaybe B_dData_dTuple
Loader_dLayers Vuna/Compiler/Loader/Layers.ml Frontend_dAst Loader_dModules Vuna_runtime B_dData_dUnit Base_dDiag Base_dDiagnostics_dLoader B_dData_dString B_dContainer_dQueue Base_dCommon B_dData_dList Frontend_dPackages_dPkg Frontend_dManifest Base_dSource B_dData_dMaybe B_dData_dTuple
@
Driver_dCache Vuna/Compiler/Driver/Cache.ml B_dData_dInt Base_dBytes Elab_dCanonical Core_dCanonical Vuna_runtime B_dData_dTuple_dOps Core_dEval B_dContainer_dHashMap B_dData_dBool Elab_dTypes Core_dTerm B_dData_dString Elab_dMeta B_dData_dList Base_dHash B_dData_dMaybe B_dData_dTuple
Loader_dMacro Vuna/Compiler/Loader/Macro.ml Frontend_dAst Loader_dModules Vuna_runtime B_dData_dTuple_dOps Base_dDiag Loader_dFixity Loader_dResolve B_dData_dString Frontend_dReserved Base_dCommon B_dData_dList Frontend_dAstWalk Base_dDiagnostics_dRn Base_dSource B_dData_dMaybe B_dData_dTuple
Elab_dDriver Vuna/Compiler/Elab/Driver.ml B_dData_dInt Frontend_dAst B_dClass_dOrd Elab_dClass Elab_dPrelude Elab_dUsage Base_dDiagnostics_dTc Vuna_runtime Elab_dTermination_dElabInput B_dData_dTuple_dOps Base_dDiag Elab_dRecords Core_dEval B_dContainer_dHashMap Elab_dTermination Elab_dData Base_dIntrinsics Elab_dTerm_dImpl Elab_dDerive Base_dTuple Base_dObs Elab_dTypes Core_dTerm B_dData_dString B_dClass_dInterp Elab_dDict Elab_dCase Frontend_dName Base_dCommon Elab_dMeta B_dData_dList Elab_dMetaSpans Core_dConv B_dClass_dEq Elab_dTerm Base_dSource B_dData_dSort B_dData_dMaybe B_dData_dTuple
@
Driver_dOwner Vuna/Compiler/Driver/Owner.ml Driver_dCache Frontend_dAst Elab_dInstName Vuna_runtime B_dData_dTuple_dOps Base_dDiag B_dContainer_dHashMap Base_dIntrinsics Elab_dDerive Elab_dTypes B_dData_dString Frontend_dReserved Base_dCommon B_dData_dList Base_dSource B_dData_dMaybe Elab_dTermination_dMeasure B_dData_dTuple
Loader_dExpand Vuna/Compiler/Loader/Expand.ml Frontend_dAst Vuna_runtime Base_dDiag Base_dIntrinsics Frontend_dReserved Base_dCommon B_dData_dList Frontend_dAstWalk Loader_dMacro Base_dDiagnostics_dRn Base_dSource B_dData_dMaybe B_dData_dTuple
@
Driver_dSplitGen Vuna/Compiler/Driver/SplitGen.ml Frontend_dAst Lowering_dTy Driver_dSplit Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Base_dDiag B_dContainer_dHashMap B_dData_dBool Lowering_dProgram Vuna_dTarget_dOcaml_dTerm Lowering_dEnv Elab_dTypes Base_dDiagnostics_dCg B_dData_dString Vuna_dTarget_dOcaml_dAssembly Lowering_dEntry Base_dCommon B_dData_dList Driver_dOwner Vuna_dTarget_dOcaml_dDecl Vuna_dIr_dDirect B_dEffect_dFs Base_dSource B_dEffect_dCore B_dData_dMaybe B_dData_dTuple
Loader_dFlatten Vuna/Compiler/Loader/Flatten.ml Frontend_dParser Frontend_dAst Loader_dModules Vuna_runtime Frontend_dCst B_dData_dUnit Frontend_dMacro Frontend_dLexer B_dData_dTuple_dOps Base_dDiag Loader_dFixity Loader_dResolve B_dContainer_dHashMap Base_dDiagnostics_dLoader Loader_dLayers B_dData_dBool Base_dIntrinsics Base_dDiagnostics_dWarning Base_dObs B_dData_dString Frontend_dReserved B_dData_dNat Base_dCommon B_dData_dList Loader_dSelectors Loader_dExpand Frontend_dPackages_dPkg Frontend_dAstWalk Frontend_dParser_dSupport Loader_dMacro B_dEffect_dFs Base_dDiagnostics_dRn Base_dSource B_dEffect_dCore B_dData_dMaybe B_dData_dTuple
@
Driver_dCompile_dScan Vuna/Compiler/Driver/Compile/Scan.ml Loader_dAddr Base_dWalk Frontend_dParser Vuna_runtime Base_dDiag Frontend_dPackages_dSource B_dData_dString B_dData_dList Frontend_dPackages_dPkg Base_dHash Loader_dClosure B_dEffect_dFs B_dEffect_dCore Loader_dFlatten B_dData_dMaybe
Driver_dDt_dSeal Vuna/Compiler/Driver/Dt/Seal.ml Frontend_dAst Loader_dModules Vuna_runtime B_dData_dBool B_dData_dList Base_dSource Loader_dFlatten B_dData_dMaybe
Driver_dIface Vuna/Compiler/Driver/Iface.ml B_dData_dInt Base_dBytes B_dClass_dApplicative Driver_dCache Frontend_dAst B_dClass_dOrd Elab_dCanonical B_dClass_dMonad Core_dCanonical Elab_dPrelude Loader_dModules Vuna_runtime B_dData_dTuple_dOps Base_dDiag Elab_dRecords B_dContainer_dHashMap Frontend_dCanonical_dAst B_dData_dBool Base_dIntrinsics Elab_dTypes Core_dTerm B_dData_dString Base_dCommon B_dData_dList Driver_dOwner Base_dHash Base_dSource Loader_dFlatten B_dData_dSort B_dData_dMaybe B_dData_dTuple
Driver_dDt_dCore Vuna/Compiler/Driver/Dt/Core.ml Driver_dCache Frontend_dAst Loader_dModules Vuna_runtime B_dData_dTuple_dOps Base_dDiag Elab_dRecords Lowering_dProgram Elab_dDerive Base_dObs Elab_dTypes Core_dTerm Base_dCommon B_dData_dList Driver_dOwner Elab_dDriver Loader_dFlatten B_dData_dTuple
@
Driver_dDt_dElabStart Vuna/Compiler/Driver/Dt/ElabStart.ml Driver_dCache Elab_dPrelude Loader_dModules Vuna_runtime Frontend_dCst B_dData_dTuple_dOps B_dContainer_dHashMap B_dData_dBool Elab_dTypes Core_dTerm B_dData_dString B_dData_dList Driver_dIface B_dClass_dEq Elab_dDriver Loader_dFlatten B_dData_dMaybe B_dData_dTuple
Driver_dDt_dMaterialize Vuna/Compiler/Driver/Dt/Materialize.ml Frontend_dAst Loader_dModules Vuna_runtime B_dData_dTuple_dOps B_dData_dList Driver_dIface B_dClass_dEq B_dData_dMaybe B_dData_dTuple
Driver_dCompile_dIfaceStore Vuna/Compiler/Driver/Compile/IfaceStore.ml Loader_dAddr Base_dWalk Base_dStore Loader_dModules Vuna_runtime Loader_dFingerprint B_dData_dTuple_dOps Base_dDiag Driver_dCompile_dScan Base_dObs B_dData_dString Frontend_dPackages_dState B_dData_dList Frontend_dPackages_dPkg Driver_dIface Loader_dClosure B_dEffect_dFs Base_dSource B_dEffect_dCore B_dData_dMaybe B_dData_dTuple
Driver_dDt_dAux Vuna/Compiler/Driver/Dt/Aux.ml Driver_dCache Frontend_dAst Vuna_runtime Elab_dTypes Core_dTerm B_dData_dString B_dData_dList Driver_dIface B_dData_dMaybe B_dData_dTuple
Driver_dCompile_dMeta Vuna/Compiler/Driver/Compile/Meta.ml Base_dBytes Loader_dAddr Base_dWalk B_dClass_dOrd Vuna_runtime Loader_dFingerprint B_dData_dTuple_dOps Driver_dCompile_dScan B_dData_dString B_dData_dList Frontend_dPackages_dPkg Base_dHash Driver_dCompile_dSemantics Loader_dClosure B_dEffect_dFs Base_dSource B_dEffect_dCore B_dData_dSort B_dData_dTuple
@
Driver_dDt_dLoad Vuna/Compiler/Driver/Dt/Load.ml Driver_dDt_dElabStart Driver_dDt_dVisibility Driver_dDt_dMaterialize Vuna_runtime Base_dDiag Base_dObs B_dData_dString B_dData_dList Frontend_dPackages_dPkg Driver_dIface Driver_dDt_dCore B_dEffect_dCore Loader_dFlatten B_dData_dTuple
Driver_dDt_dRepl Vuna/Compiler/Driver/Dt/Repl.ml Driver_dDt_dElabStart Driver_dDt_dAutoSig Frontend_dParser Driver_dCache Frontend_dAst Driver_dDt_dVisibility Driver_dDt_dMaterialize Elab_dPrelude Loader_dModules Vuna_runtime B_dData_dTuple_dOps Base_dDiag Driver_dDt_dSeal Elab_dTypes Core_dTerm B_dData_dString Base_dCommon Elab_dMeta B_dData_dList Frontend_dPackages_dPkg Driver_dDt_dAux Driver_dIface Driver_dDt_dCore Elab_dDriver B_dEffect_dCore Loader_dFlatten B_dData_dMaybe B_dData_dTuple
@
Driver_dDt_dCheck Vuna/Compiler/Driver/Dt/Check.ml Driver_dDt_dElabStart Frontend_dParser Driver_dCache Frontend_dAst Driver_dDt_dVisibility Driver_dDt_dMaterialize Loader_dModules Vuna_runtime B_dData_dTuple_dOps Base_dDiag Driver_dDt_dWarn Elab_dRecords Driver_dDt_dSeal Base_dObs Elab_dTypes Core_dTerm Driver_dDt_dLoad B_dData_dString Base_dCommon B_dData_dList Frontend_dPackages_dPkg Driver_dDt_dAux Driver_dIface B_dClass_dEq Driver_dDt_dCore B_dEffect_dFs Elab_dDriver B_dEffect_dCore Loader_dFlatten B_dData_dMaybe B_dData_dTuple
@
Driver_dDt_dEval Vuna/Compiler/Driver/Dt/Eval.ml Frontend_dAst Driver_dDt_dMaterialize Loader_dModules Vuna_runtime B_dData_dTuple_dOps Base_dDiag Driver_dDt_dSeal Elab_dTypes Driver_dDt_dLoad Driver_dDt_dCheck Base_dCommon B_dData_dList Frontend_dPackages_dPkg Driver_dDt_dAux Driver_dDt_dInterp Driver_dIface Driver_dDt_dCore Driver_dDt_dRepl Elab_dDriver B_dEffect_dCore Loader_dFlatten B_dData_dMaybe B_dData_dTuple
@
Driver_dDt_dSplit Vuna/Compiler/Driver/Dt/Split.ml Driver_dDt_dElabStart Driver_dDt_dEval Driver_dCache Frontend_dAst Driver_dDt_dMaterialize Driver_dSplit Loader_dModules Vuna_runtime B_dData_dTuple_dOps Base_dDiag Driver_dSplitGen Base_dObs Elab_dTypes Driver_dDt_dLoad Driver_dDt_dCheck B_dData_dList Driver_dOwner Frontend_dPackages_dPkg Driver_dIface Driver_dDt_dCore Elab_dDriver B_dEffect_dCore B_dData_dMaybe B_dData_dTuple
@
Driver_dCompile Vuna/Compiler/Driver/Compile.ml Driver_dDt_dEval Base_dBytes Loader_dAddr Base_dWalk Driver_dSplit Loader_dModules Vuna_runtime Loader_dFingerprint B_dEffect_dClock B_dData_dUnit B_dData_dTuple_dOps Base_dDiag Base_dDiagnostics_dPkg Driver_dSplitGen Driver_dCompile_dIfaceStore Driver_dCompile_dScan B_dContainer_dHashMap B_dData_dBool Base_dObs B_dEffect_dProcess Driver_dDt_dLoad B_dData_dString B_dClass_dInterp B_dEffect_dEnv Driver_dDt_dCheck Frontend_dPackages_dState B_dData_dList Frontend_dPackages_dPkg Base_dHash Driver_dIface B_dClass_dEq Driver_dCompile_dSemantics Driver_dGraph Loader_dClosure B_dEffect_dFs Base_dSource B_dEffect_dCore B_dData_dSort Driver_dCompile_dMeta B_dData_dMaybe Driver_dDt_dSplit B_dData_dTuple
@
Driver_dTarget Vuna/Compiler/Driver/Target.ml Base_dDiag_dCodec Vuna_dIr_dSynthetic Vuna_dIr_dModel Vuna_runtime Vuna_dIr_dValidate B_dData_dTuple_dOps Base_dDiag Driver_dCompile B_dData_dBool Lowering_dProgram B_dEffect_dProcess Elab_dTypes Driver_dDt_dLoad B_dData_dString B_dEffect_dEnv Driver_dDt_dCheck B_dData_dList Vuna_dIr_dCodec Frontend_dPackages_dPkg B_dEffect_dFs B_dEffect_dCore B_dData_dMaybe B_dData_dTuple
@
Driver_dTargetBuild Vuna/Compiler/Driver/TargetBuild.ml Vuna_runtime Driver_dTarget B_dData_dTuple_dOps Base_dDiag Driver_dCompile B_dEffect_dProcess B_dData_dString B_dData_dList Frontend_dPackages_dPkg B_dEffect_dFs B_dEffect_dCore
@
Driver_dCompilerCli Vuna/Compiler/Driver/CompilerCli.ml Base_dWalk Base_dDiagnostics_dSink Frontend_dParser Loader_dModules Vuna_runtime Loader_dFingerprint Driver_dTarget B_dData_dTuple_dOps Base_dDiag Driver_dCompile B_dEffect_dConsole Base_dDiag_dFormat B_dData_dBool Driver_dTargetBuild Base_dDiagnostics_dWarning B_dEffect_dProcess B_dData_dString B_dClass_dInterp Driver_dDt_dCheck B_dData_dList Frontend_dPackages_dPkg Frontend_dManifest B_dEffect_dTty B_dClass_dEq Base_dVersion Loader_dClosure B_dEffect_dFs Base_dSource B_dEffect_dCore Driver_dCompile_dMeta B_dData_dMaybe B_dData_dTuple
@
Main Main.ml Vuna_runtime B_dEffect_dClock B_dEffect_dConsole Driver_dCompilerCli Base_dObs B_dEffect_dProcess B_dEffect_dEnv B_dData_dList B_dEffect_dTty Vuna_deflocs B_dEffect_dExit B_dEffect_dFs B_dEffect_dCore B_dEffect_dArgs
VUNA_UNIT_TABLE
  flush_layer
}
each_unit materialize
# 宿主运行时（`dtHostRuntime`）是唯一引用 `Unix.` 的块；不用宿主原语的程序不链接
# `unix.cmxa`——它的模块初始化在进程启动时值几百微秒。
UNIX=""
if grep -q 'Unix\.' Vuna_runtime.ml 2>/dev/null; then UNIX="unix.cmxa"; fi
if [ -n "$C_MODULES" ]; then
  for c in $C_MODULES; do ocamlopt -I +unix -c "$c"; b=${c##*/}; C_OBJS="$C_OBJS ${b%.c}.o"; done
fi
clean=1
each_unit clean
if [ "$clean" -eq 1 ] && [ "$JOBS" -le 1 ]; then
  SOURCES=""
  CMXS=""
  each_unit source
  ocamlopt $FLAGS -I +unix -o "$OUT" $UNIX $SOURCES $C_OBJS
  each_unit stamps
  echo "built $OUT"
  exit 0
fi
CMXS=""
each_unit parallel
ocamlopt $FLAGS -I +unix -o "$OUT" $UNIX $CMXS $C_OBJS
echo "built $OUT"

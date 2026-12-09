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
Builtin_dCoreState Vunac/Builtin/CoreState.ml Vuna_runtime
B_dContainer_dScope Base/Container/Scope.ml Vuna_runtime
B_dClass_dTraversable Base/Class/Traversable.ml Vuna_runtime
Vuna_deflocs Vuna_deflocs.ml Vuna_runtime
B_dClass_dMonoid Base/Class/Monoid.ml Vuna_runtime
Base_dVersion Vunac/Base/Version.ml Vuna_runtime
Frontend_dBudget Vunac/Frontend/Budget.ml Vuna_runtime
B_dData_dBits Base/Data/Bits.ml Vuna_runtime
@
B_dClass_dEnumerate Base/Class/Enumerate.ml Core Vuna_runtime
B_dClass_dHashable Base/Class/Hashable.ml Vuna_runtime B_dData_dBits
B_dClass_dFoldable Base/Class/Foldable.ml Vuna_runtime B_dClass_dMonoid
B_dContainer_dMutRef Base/Container/MutRef.ml Core Vuna_runtime B_dContainer_dScope
B_dEffect_dHost Base/Effect/Host.ml Core Vuna_runtime
B_dClass_dEq Base/Class/Eq.ml Core Vuna_runtime
@
B_dData_dInt Base/Data/Int.ml B_dClass_dHashable Vuna_runtime
B_dClass_dOrd Base/Class/Ord.ml Core B_dClass_dHashable Vuna_runtime
B_dEffect_dClock Base/Effect/Clock.ml Core Vuna_runtime B_dEffect_dHost
B_dEffect_dConsole Base/Effect/Console.ml Core Vuna_runtime B_dEffect_dHost
Base_dRuntimeSym Vunac/Base/RuntimeSym.ml B_dClass_dEnumerate Core Vuna_runtime
B_dEffect_dTty Base/Effect/Tty.ml Core Vuna_runtime B_dEffect_dHost
B_dData_dMaybe Base/Data/Maybe.ml Core B_dClass_dHashable Vuna_runtime B_dClass_dFoldable B_dClass_dTraversable B_dClass_dMonoid
B_dData_dTuple Base/Data/Tuple.ml Core B_dClass_dHashable Vuna_runtime
@
Vuna_dTarget_dOcaml_dRuntimeSym Vuna/Target/Ocaml/RuntimeSym.ml Core Vuna_runtime Base_dRuntimeSym
B_dClass_dConvert Base/Class/Convert.ml Vuna_runtime B_dData_dMaybe
Base_dTupleArity Vunac/Base/TupleArity.ml Core Vuna_runtime B_dData_dMaybe
Vuna_dTarget_dNative_dPal Vuna/Target/Native/Pal.ml Core Vuna_runtime B_dData_dTuple
Driver_dCliSupport Vunac/Driver/CliSupport.ml Vuna_runtime B_dData_dMaybe
B_dData_dTuple_dOps Base/Data/Tuple/Ops.ml Vuna_runtime B_dData_dTuple
B_dEffect_dEnv Base/Effect/Env.ml Core Vuna_runtime B_dEffect_dHost B_dData_dMaybe
B_dData_dResult Base/Data/Result.ml Core B_dClass_dHashable Vuna_runtime B_dClass_dFoldable B_dClass_dTraversable B_dData_dTuple
Vuna_dTarget_dOcaml_dModel Vuna/Target/Ocaml/Model.ml Core Vuna_runtime B_dData_dMaybe B_dData_dTuple
Vuna_dTarget_dNative_dModel Vuna/Target/Native/Model.ml Core Vuna_runtime B_dData_dTuple
B_dData_dSort Base/Data/Sort.ml Core Vuna_runtime B_dData_dTuple
@
B_dEffect_dCursor Base/Effect/Cursor.ml Core Vuna_runtime B_dData_dTuple_dOps B_dData_dMaybe B_dData_dTuple
B_dEffect_dProcess Base/Effect/Process.ml Core Vuna_runtime B_dData_dResult B_dEffect_dHost
B_dData_dNat Base/Data/Nat.ml B_dClass_dConvert Core B_dClass_dHashable Vuna_runtime B_dClass_dMonoid B_dData_dMaybe
B_dData_dList Base/Data/List.ml Core B_dClass_dHashable Vuna_runtime B_dData_dTuple_dOps B_dClass_dFoldable B_dClass_dTraversable B_dClass_dMonoid B_dData_dMaybe B_dData_dTuple
@
B_dContainer_dArrayCore Base/Container/ArrayCore.ml Core Vuna_runtime B_dData_dList
Base_dEncoding Vunac/Base/Encoding.ml Core Vuna_runtime B_dData_dList B_dData_dMaybe B_dData_dTuple
Vuna_dTarget_dNative_dAbi Vuna/Target/Native/Abi.ml Core Vuna_dTarget_dNative_dPal Vuna_runtime B_dData_dList Vuna_dTarget_dNative_dModel
Builtin Vunac/Builtin.ml Core Vuna_runtime B_dData_dList
B_dContainer_dMutDynArray Base/Container/MutDynArray.ml Core Vuna_runtime B_dContainer_dScope B_dData_dList
B_dData_dFloat Base/Data/Float.ml Core Vuna_runtime B_dData_dTuple_dOps B_dData_dList B_dData_dMaybe B_dData_dTuple
B_dData_dString Base/Data/String.ml Core B_dClass_dHashable Vuna_runtime B_dData_dList B_dClass_dMonoid B_dData_dMaybe
B_dContainer_dQueue Base/Container/Queue.ml Core Vuna_runtime B_dClass_dFoldable B_dData_dList B_dData_dMaybe B_dData_dTuple
Base_dHash Vunac/Base/Hash.ml Core Vuna_runtime B_dData_dList B_dData_dBits B_dData_dTuple
Vuna_dTarget_dOcaml_dRender Vuna/Target/Ocaml/Render.ml Core Vuna_runtime B_dData_dList Vuna_dTarget_dOcaml_dModel B_dData_dMaybe B_dData_dTuple
Base_dErrorCatalog_dInternal Vunac/Base/ErrorCatalog/Internal.ml B_dClass_dEnumerate Core Vuna_runtime B_dData_dList
@
B_dContainer_dArray Base/Container/Array.ml Core B_dContainer_dArrayCore Vuna_runtime B_dClass_dFoldable B_dContainer_dMutDynArray
Base_dSkipDir Vunac/Base/SkipDir.ml B_dClass_dEnumerate Core Vuna_runtime B_dData_dString B_dData_dList
Frontend_dCanonical_dPkg Vunac/Frontend/Canonical/Pkg.ml Core Vuna_runtime B_dData_dTuple_dOps Base_dEncoding B_dData_dList Base_dHash B_dData_dMaybe B_dData_dTuple
B_dContainer_dHashMap Base/Container/HashMap.ml Core B_dContainer_dArrayCore B_dClass_dHashable Vuna_runtime B_dData_dTuple_dOps B_dClass_dFoldable B_dData_dString B_dData_dList B_dData_dBits B_dData_dMaybe B_dData_dTuple
Base_dLoc Vunac/Base/Loc.ml Core Vuna_runtime B_dData_dTuple_dOps B_dData_dString B_dData_dList B_dData_dTuple
Vuna_dIr_dFloatLiteral Vuna/Ir/FloatLiteral.ml Core Vuna_runtime B_dData_dString
Vuna_dTarget_dNative_dGc Vuna/Target/Native/Gc.ml Core Vuna_dTarget_dNative_dPal Vuna_runtime Vuna_dTarget_dNative_dAbi Vuna_dTarget_dNative_dModel
Vuna_dTarget_dNative_dRender Vuna/Target/Native/Render.ml Core Vuna_runtime B_dData_dTuple_dOps B_dData_dString B_dData_dList Vuna_dTarget_dNative_dModel B_dData_dTuple
B_dEffect_dFs Base/Effect/Fs.ml Core Vuna_runtime B_dEffect_dCursor B_dData_dString B_dData_dResult B_dData_dList B_dEffect_dHost B_dData_dSort B_dData_dMaybe B_dData_dTuple
@
Base_dGitIgnore Vunac/Base/GitIgnore.ml Core Vuna_runtime Base_dLoc B_dData_dString B_dData_dList B_dEffect_dFs B_dData_dMaybe
Frontend_dAst Vunac/Frontend/Ast.ml Core Vuna_runtime Base_dLoc B_dData_dList B_dData_dMaybe B_dData_dTuple
Base_dDiagnostic Vunac/Base/Diagnostic.ml Core Vuna_runtime Base_dLoc B_dData_dString B_dData_dList Base_dErrorCatalog_dInternal B_dData_dMaybe B_dData_dTuple
Vuna_dTarget_dNative_dObsRuntime Vuna/Target/Native/ObsRuntime.ml Core Vuna_dTarget_dNative_dPal Vuna_runtime Vuna_dTarget_dNative_dAbi Vuna_dTarget_dNative_dGc Vuna_dTarget_dNative_dModel
Vuna_dIr_dSym Vuna/Ir/Sym.ml B_dClass_dEnumerate Core Vuna_runtime B_dContainer_dHashMap B_dData_dString B_dData_dList Base_dRuntimeSym B_dData_dTuple
Core_dTerm Vunac/Core/Term.ml B_dData_dInt Core Vuna_runtime B_dData_dTuple_dOps B_dContainer_dHashMap Base_dLoc B_dData_dString B_dData_dList B_dData_dMaybe B_dData_dTuple
Frontend_dPackages_dStateDir Vunac/Frontend/Packages/StateDir.ml Vuna_runtime Base_dLoc B_dEffect_dEnv B_dEffect_dFs
Frontend_dReserved Vunac/Frontend/Reserved.ml Base_dTupleArity Core Vuna_runtime Base_dLoc B_dData_dString Base_dHash B_dData_dMaybe B_dData_dTuple
B_dData_dVec Base/Data/Vec.ml B_dContainer_dArray Core B_dContainer_dArrayCore Vuna_runtime B_dClass_dFoldable B_dData_dMaybe
Base_dLangItem Vunac/Base/LangItem.ml B_dClass_dEnumerate Core Vuna_runtime B_dContainer_dHashMap B_dData_dString B_dData_dList B_dData_dTuple
B_dEffect_dCore Base/Effect/Core.ml B_dData_dInt Core Vuna_runtime B_dContainer_dHashMap B_dData_dMaybe B_dData_dTuple
@
Loader_dClosureGraph Vunac/Loader/ClosureGraph.ml Core Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps B_dData_dList B_dData_dMaybe B_dData_dTuple
Frontend_dAstWeight Vunac/Frontend/AstWeight.ml Frontend_dAst Core Vuna_runtime B_dData_dTuple_dOps B_dData_dMaybe B_dData_dTuple
Base_dWalk Vunac/Base/Walk.ml Base_dGitIgnore Core Vuna_runtime B_dData_dList B_dEffect_dFs B_dData_dMaybe
Core_dCanonical Vunac/Core/Canonical.ml Core Vuna_runtime Base_dEncoding Core_dTerm Base_dLoc B_dData_dMaybe B_dData_dTuple
Base_dCompilerObs Vunac/Base/CompilerObs.ml Core Vuna_runtime B_dEffect_dCore
Driver_dSplit Vunac/Driver/Split.ml Core Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Base_dEncoding B_dContainer_dHashMap Base_dLoc B_dData_dString B_dData_dNat B_dData_dList Base_dHash B_dEffect_dFs B_dData_dSort B_dData_dMaybe B_dData_dTuple
Vuna_dIr_dModel Vuna/Ir/Model.ml Core Vuna_runtime B_dData_dTuple_dOps Vuna_dIr_dSym Base_dLoc B_dData_dList B_dData_dMaybe B_dData_dTuple
Base_dDiagnostic_dDedupe Vunac/Base/Diagnostic/Dedupe.ml Core Base_dDiagnostic Vuna_runtime B_dContainer_dHashMap Base_dLoc B_dData_dString B_dData_dList B_dData_dMaybe
Base_dCheck Vunac/Base/Check.ml Core Base_dDiagnostic Vuna_runtime B_dData_dTuple
Frontend_dCanonical_dAst Vunac/Frontend/Canonical/Ast.ml B_dClass_dEnumerate Frontend_dAst Core Vuna_runtime B_dData_dTuple_dOps Base_dEncoding Base_dLoc B_dData_dList B_dData_dMaybe B_dData_dTuple
Base_dIntrinsics Vunac/Base/Intrinsics.ml B_dClass_dEnumerate Core Vuna_runtime B_dContainer_dHashMap B_dData_dString B_dData_dList Base_dRuntimeSym Base_dLangItem B_dData_dMaybe B_dData_dTuple
Base_dErrorCatalog_dCatalogSupport Vunac/Base/ErrorCatalog/CatalogSupport.ml Core Base_dDiagnostic Vuna_runtime Base_dLoc B_dData_dList B_dData_dVec B_dData_dMaybe
Loader_dContentAddress Vunac/Loader/ContentAddress.ml Frontend_dAst Core Vuna_runtime Base_dEncoding B_dData_dList Base_dHash
Vuna_dTarget_dNative_dSelect Vuna/Target/Native/Select.ml Core Vuna_runtime B_dData_dTuple_dOps Vuna_dTarget_dNative_dAbi B_dContainer_dHashMap Vuna_dIr_dSym B_dData_dString B_dData_dList Base_dRuntimeSym Vuna_dTarget_dNative_dModel B_dData_dMaybe B_dData_dTuple
Base_dDiagnostic_dCodec Vunac/Base/Diagnostic/Codec.ml Core Base_dDiagnostic Vuna_runtime Base_dEncoding Base_dLoc B_dData_dList B_dData_dMaybe B_dData_dTuple
@
Base_dErrorCatalog_dLexParse Vunac/Base/ErrorCatalog/LexParse.ml B_dClass_dEnumerate Core Base_dDiagnostic Vuna_runtime Base_dLoc Base_dErrorCatalog_dCatalogSupport B_dData_dList B_dData_dMaybe
Base_dErrorCatalog_dLoad Vunac/Base/ErrorCatalog/Load.ml B_dClass_dEnumerate Core Base_dDiagnostic Vuna_runtime Base_dErrorCatalog_dCatalogSupport B_dData_dList
Base_dStore Vunac/Base/Store.ml Core Base_dCompilerObs Vuna_runtime B_dData_dTuple_dOps B_dData_dString B_dData_dList Base_dHash B_dEffect_dFs B_dData_dMaybe B_dData_dTuple
Vuna_dIr_dSynthetic Vuna/Ir/Synthetic.ml Core Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Vuna_dIr_dSym B_dData_dList Base_dRuntimeSym B_dData_dMaybe B_dData_dTuple
Vuna_dIr_dFamilyShape Vuna/Ir/FamilyShape.ml Core Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps B_dData_dMaybe B_dData_dTuple
Loader_dCompilerId Vunac/Loader/CompilerId.ml Core Vuna_runtime B_dData_dTuple_dOps Base_dLoc B_dData_dString B_dEffect_dEnv B_dData_dList Loader_dContentAddress Base_dHash Base_dVersion B_dEffect_dFs B_dData_dSort B_dData_dMaybe B_dData_dTuple
Vuna_dTarget_dNative_dRange Vuna/Target/Native/Range.ml Core Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Vuna_dTarget_dNative_dAbi Vuna_dIr_dSym B_dData_dMaybe B_dData_dTuple
Vuna_dTarget_dNative_dRuntime Vuna/Target/Native/Runtime.ml Core Vuna_dTarget_dNative_dPal Vuna_runtime Vuna_dTarget_dNative_dObsRuntime B_dData_dTuple_dOps Vuna_dTarget_dNative_dAbi Vuna_dIr_dSym B_dData_dList Vuna_dTarget_dNative_dGc Base_dRuntimeSym Vuna_dTarget_dNative_dModel Vuna_dTarget_dNative_dSelect B_dData_dMaybe B_dData_dTuple
Base_dErrorCatalog_dCodegen Vunac/Base/ErrorCatalog/Codegen.ml B_dClass_dEnumerate Core Base_dDiagnostic Vuna_runtime Base_dLoc Base_dErrorCatalog_dCatalogSupport B_dData_dList B_dData_dMaybe
Vuna_dIr_dRuntimeContract Vuna/Ir/RuntimeContract.ml Core Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Vuna_dIr_dSym B_dData_dList Base_dRuntimeSym B_dData_dMaybe B_dData_dTuple
Base_dErrorCatalog_dResolve Vunac/Base/ErrorCatalog/Resolve.ml B_dClass_dEnumerate Core Base_dDiagnostic Vuna_runtime Base_dLoc Base_dErrorCatalog_dCatalogSupport B_dData_dList B_dData_dMaybe
Core_dNatView Vunac/Core/NatView.ml Core Vuna_runtime Base_dIntrinsics Core_dTerm B_dData_dList B_dData_dMaybe B_dData_dTuple
Base_dErrorCatalog_dElab Vunac/Base/ErrorCatalog/Elab.ml B_dClass_dEnumerate Core Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Base_dLoc B_dData_dString Base_dErrorCatalog_dCatalogSupport B_dData_dList B_dData_dMaybe B_dData_dTuple
Frontend_dName Vunac/Frontend/Name.ml Frontend_dAst Core Vuna_runtime B_dData_dTuple_dOps Base_dIntrinsics Base_dLoc Frontend_dReserved B_dData_dList B_dData_dMaybe B_dData_dTuple
Base_dErrorCatalog_dPackage Vunac/Base/ErrorCatalog/Package.ml B_dClass_dEnumerate Core Base_dDiagnostic Vuna_runtime Base_dLoc Base_dErrorCatalog_dCatalogSupport B_dData_dList B_dData_dMaybe
Vuna_dIr_dCodec Vuna/Ir/Codec.ml Core Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Base_dEncoding Vuna_dIr_dSym Base_dLoc B_dData_dList B_dData_dMaybe B_dData_dTuple
Vuna_dTarget_dOcaml_dDecl Vuna/Target/Ocaml/Decl.ml Core Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps B_dContainer_dHashMap Base_dIntrinsics Base_dLoc B_dData_dString B_dData_dList Vuna_dTarget_dOcaml_dModel Vuna_dTarget_dOcaml_dRender B_dData_dMaybe B_dData_dTuple
Lowering_dErasedView Vunac/Lowering/ErasedView.ml Core Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Base_dCheck Core_dTerm B_dData_dList B_dData_dMaybe B_dData_dTuple
Frontend_dAstWalk Vunac/Frontend/AstWalk.ml Frontend_dAst Core Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Base_dCheck B_dData_dList B_dData_dMaybe B_dData_dTuple
Base_dErrorCatalog_dUsage Vunac/Base/ErrorCatalog/Usage.ml B_dClass_dEnumerate Core Base_dDiagnostic Vuna_runtime Base_dLoc Base_dErrorCatalog_dCatalogSupport B_dData_dList B_dData_dMaybe
Vuna_dIr_dEffectDispatch Vuna/Ir/EffectDispatch.ml Core Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Base_dIntrinsics Vuna_dIr_dSym B_dData_dList Base_dRuntimeSym B_dData_dMaybe B_dData_dTuple
Vuna_dIr_dDirect Vuna/Ir/Direct.ml Core Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps B_dData_dList B_dData_dMaybe B_dData_dTuple
Vuna_dTarget_dNative_dDirty Vuna/Target/Native/Dirty.ml Core Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Vuna_dIr_dSym B_dData_dList Base_dRuntimeSym B_dClass_dEq B_dData_dMaybe B_dData_dTuple
Vuna_dIr_dTailMark Vuna/Ir/TailMark.ml Core Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps B_dContainer_dHashMap B_dData_dString B_dData_dResult B_dData_dList B_dData_dMaybe B_dData_dTuple
@
Elab_dBuiltinEnv Vunac/Elab/BuiltinEnv.ml Core Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Base_dIntrinsics Core_dTerm Base_dLoc Base_dErrorCatalog_dElab B_dData_dList B_dData_dMaybe B_dData_dTuple
Elab_dCoverage Vunac/Elab/Coverage.ml Frontend_dAst Core Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Base_dIntrinsics Base_dLoc B_dData_dString Base_dErrorCatalog_dElab Frontend_dReserved B_dData_dList B_dData_dMaybe B_dData_dTuple
Vuna_dIr_dSimplify Vuna/Ir/Simplify.ml Core Vuna_dIr_dFamilyShape Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Vuna_dIr_dTailMark B_dData_dMaybe B_dData_dTuple
Base_dErrorCatalog Vunac/Base/ErrorCatalog.ml Base_dErrorCatalog_dLexParse Base_dErrorCatalog_dLoad Core Vuna_runtime Base_dErrorCatalog_dCodegen Base_dErrorCatalog_dResolve B_dData_dString Base_dErrorCatalog_dElab B_dData_dList Base_dErrorCatalog_dPackage Base_dErrorCatalog_dUsage Base_dErrorCatalog_dInternal B_dData_dMaybe B_dData_dTuple
Vuna_dTarget_dNative_dParams Vuna/Target/Native/Params.ml Core Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Vuna_dTarget_dNative_dRange Vuna_dTarget_dNative_dAbi B_dData_dList B_dData_dMaybe B_dData_dTuple
Frontend_dLexer Vunac/Frontend/Lexer.ml Base_dErrorCatalog_dLexParse Core Base_dDiagnostic Vuna_runtime Base_dLoc B_dData_dString B_dData_dList Frontend_dBudget B_dData_dBits B_dData_dMaybe B_dData_dTuple
Vuna_dIr_dAlias Vuna/Ir/Alias.ml Core Vuna_dIr_dModel Vuna_runtime Vuna_dIr_dSym Vuna_dIr_dTailMark B_dData_dMaybe
Elab_dRecords Vunac/Elab/Records.ml Frontend_dAstWeight Frontend_dAst Core Base_dDiagnostic Vuna_runtime Base_dCheck Base_dIntrinsics Base_dLoc Base_dErrorCatalog_dCatalogSupport Base_dErrorCatalog_dElab Frontend_dReserved B_dData_dList B_dData_dMaybe B_dData_dTuple
Vuna_dIr_dKinds Vuna/Ir/Kinds.ml B_dClass_dEnumerate Core Vuna_dIr_dFamilyShape Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Vuna_dIr_dSym B_dData_dList Base_dRuntimeSym B_dData_dMaybe B_dData_dTuple
Core_dEval Vunac/Core/Eval.ml B_dData_dInt Core Base_dCompilerObs Vuna_runtime B_dData_dTuple_dOps B_dContainer_dHashMap Base_dIntrinsics Core_dNatView Core_dTerm Base_dLoc B_dData_dFloat B_dData_dList B_dClass_dEq B_dData_dMaybe B_dData_dTuple
Vuna_dTarget_dNative_dAudit Vuna/Target/Native/Audit.ml Core Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Vuna_dTarget_dNative_dRuntime Vuna_dIr_dRuntimeContract Vuna_dIr_dSym B_dData_dString B_dData_dList Vuna_dTarget_dNative_dModel B_dData_dMaybe B_dData_dTuple
Vuna_dIr_dAnalysis Vuna/Ir/Analysis.ml B_dData_dInt Core Vuna_dIr_dModel Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Base_dErrorCatalog_dCodegen Base_dCheck B_dContainer_dHashMap Base_dLoc B_dData_dString B_dData_dList B_dData_dMaybe B_dData_dTuple
Elab_dSig Vunac/Elab/Sig.ml Frontend_dAst Core Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Base_dCheck B_dContainer_dHashMap Base_dIntrinsics Core_dTerm Base_dLoc B_dData_dString Base_dErrorCatalog_dElab Frontend_dName B_dData_dList Frontend_dAstWalk B_dData_dMaybe B_dData_dTuple
Loader_dSelectors Vunac/Loader/Selectors.ml Frontend_dAst Core Base_dDiagnostic Vuna_runtime Base_dCheck Base_dErrorCatalog_dResolve B_dData_dString B_dData_dList B_dData_dMaybe
Base_dCapabilities Vunac/Base/Capabilities.ml Core Vuna_runtime Base_dIntrinsics Base_dErrorCatalog_dUsage B_dData_dMaybe
Elab_dTermination_dMeasure Vunac/Elab/Termination/Measure.ml Frontend_dAstWeight Frontend_dAst Core Vuna_runtime B_dData_dTuple_dOps B_dContainer_dHashMap Base_dIntrinsics Base_dLoc B_dData_dString Frontend_dName B_dData_dList B_dData_dMaybe B_dData_dTuple
@
Vuna_dIr_dRepr Vuna/Ir/Repr.ml Core Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Vuna_dIr_dKinds B_dData_dMaybe B_dData_dTuple
Frontend_dToml Vunac/Frontend/Toml.ml Core Base_dDiagnostic Vuna_runtime Frontend_dLexer B_dData_dTuple_dOps Base_dLoc B_dData_dString B_dData_dList Base_dErrorCatalog_dPackage B_dData_dBits B_dData_dMaybe B_dData_dTuple
Vuna_dTarget_dNative_dDevirt Vuna/Target/Native/Devirt.ml Core Vuna_dIr_dSynthetic Vuna_dIr_dFamilyShape Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps B_dContainer_dHashMap Vuna_dIr_dSym Vuna_dIr_dAnalysis B_dData_dString B_dData_dList Base_dRuntimeSym B_dData_dMaybe B_dData_dTuple
Vuna_dTarget_dNative_dAffine Vuna/Target/Native/Affine.ml Core Vuna_dIr_dSynthetic Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Vuna_dIr_dSym Vuna_dIr_dAnalysis B_dData_dList Base_dRuntimeSym Vuna_dIr_dTailMark B_dData_dMaybe B_dData_dTuple
Vuna_dTarget_dNative_dDirectEffect Vuna/Target/Native/DirectEffect.ml Core Vuna_dIr_dSynthetic Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Vuna_dIr_dSym Vuna_dIr_dAnalysis B_dData_dList Base_dRuntimeSym B_dData_dMaybe B_dData_dTuple
Elab_dTermination_dVisit Vunac/Elab/Termination/Visit.ml Frontend_dAstWeight Frontend_dAst Core Vuna_runtime B_dData_dTuple_dOps B_dContainer_dHashMap Base_dLoc B_dData_dString B_dData_dList Frontend_dAstWalk B_dData_dMaybe Elab_dTermination_dMeasure B_dData_dTuple
Frontend_dCst Vunac/Frontend/Cst.ml B_dData_dInt Frontend_dAst Core Base_dCompilerObs Base_dDiagnostic Vuna_runtime Frontend_dLexer B_dData_dTuple_dOps B_dContainer_dHashMap Base_dLoc B_dData_dList B_dData_dMaybe B_dData_dTuple
Vuna_dIr_dValidate Vuna/Ir/Validate.ml Core Vuna_dIr_dModel Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Base_dErrorCatalog_dCodegen Base_dCheck Vuna_dIr_dRuntimeContract B_dContainer_dHashMap Vuna_dIr_dSym Vuna_dIr_dAnalysis B_dData_dString B_dData_dList Base_dRuntimeSym B_dData_dMaybe B_dData_dTuple
Elab_dMatch Vunac/Elab/Match.ml Elab_dCoverage Frontend_dAstWeight Frontend_dAst Core Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Base_dCheck Base_dIntrinsics Base_dLoc Base_dErrorCatalog_dElab Frontend_dReserved B_dData_dList B_dData_dMaybe B_dData_dTuple
Elab_dDerive Vunac/Elab/Derive.ml Frontend_dAst Base_dTupleArity Core Base_dDiagnostic Vuna_runtime Elab_dRecords Base_dCheck Base_dIntrinsics Base_dLoc Base_dErrorCatalog_dElab Frontend_dReserved B_dData_dList Loader_dSelectors B_dData_dMaybe
Vuna_dTarget_dOcaml_dTerm Vuna/Target/Ocaml/Term.ml Vuna_dTarget_dOcaml_dRuntimeSym Core Vuna_dIr_dModel Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Base_dCheck Vuna_dIr_dRuntimeContract Vuna_dIr_dSym Base_dLoc Vuna_dIr_dAnalysis B_dData_dString B_dData_dList Vuna_dTarget_dOcaml_dModel Vuna_dTarget_dOcaml_dDecl Base_dRuntimeSym Vuna_dTarget_dOcaml_dRender Vuna_dIr_dTailMark B_dData_dSort B_dData_dMaybe B_dData_dTuple
Elab_dTypes Vunac/Elab/Types.ml B_dData_dInt Frontend_dAst Core Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Core_dEval B_dContainer_dHashMap Core_dTerm Base_dLoc B_dData_dString B_dContainer_dQueue B_dData_dList B_dData_dMaybe B_dData_dTuple
Driver_dCheckPolicy Vunac/Driver/CheckPolicy.ml Core Base_dDiagnostic Vuna_runtime Frontend_dLexer Base_dCheck Base_dLoc B_dData_dString B_dData_dList Base_dErrorCatalog_dUsage B_dData_dMaybe B_dData_dTuple
Core_dConv Vunac/Core/Conv.ml Core Base_dCompilerObs Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Core_dEval Base_dCheck B_dContainer_dHashMap Base_dIntrinsics Core_dNatView Core_dTerm Base_dLoc Base_dErrorCatalog_dElab B_dData_dList B_dClass_dEq B_dData_dMaybe B_dData_dTuple
Base_dDiagnostic_dRender Vunac/Base/Diagnostic/Render.ml Core Base_dDiagnostic Base_dErrorCatalog Vuna_runtime Base_dLoc B_dData_dString B_dData_dList Base_dVersion B_dEffect_dFs B_dData_dMaybe
@
Elab_dTermination_dSct Vunac/Elab/Termination/Sct.ml Frontend_dAstWeight Frontend_dAst Core Base_dCompilerObs Base_dDiagnostic Elab_dTermination_dVisit Vuna_runtime B_dData_dTuple_dOps B_dContainer_dHashMap Base_dLoc B_dData_dString Base_dErrorCatalog_dElab B_dData_dList Frontend_dAstWalk B_dClass_dEq B_dData_dMaybe Elab_dTermination_dMeasure B_dData_dTuple
Frontend_dMacroMap Vunac/Frontend/MacroMap.ml Frontend_dAst Core Vuna_runtime Frontend_dCst Base_dLoc Frontend_dReserved B_dData_dList Frontend_dAstWalk B_dData_dMaybe
Loader_dFixity Vunac/Loader/Fixity.ml Frontend_dAst Core Base_dDiagnostic Vuna_runtime Frontend_dCst Frontend_dLexer B_dData_dTuple_dOps Base_dCheck Base_dErrorCatalog_dResolve B_dContainer_dHashMap Base_dLoc B_dData_dString B_dData_dList Frontend_dAstWalk B_dData_dMaybe B_dData_dTuple
Frontend_dAstView Vunac/Frontend/AstView.ml Frontend_dAst Core Vuna_runtime Frontend_dCst B_dData_dList B_dData_dMaybe
Elab_dMetaSpans Vunac/Elab/MetaSpans.ml Core Vuna_runtime B_dData_dTuple_dOps Elab_dTypes Core_dTerm Base_dLoc B_dData_dMaybe B_dData_dTuple
Frontend_dManifest Vunac/Frontend/Manifest.ml Core Frontend_dToml Base_dDiagnostic Vuna_runtime Base_dCheck Base_dLoc B_dData_dString B_dContainer_dQueue B_dData_dList Base_dErrorCatalog_dPackage B_dData_dMaybe B_dData_dTuple
Frontend_dParser_dState Vunac/Frontend/Parser/State.ml Base_dErrorCatalog_dLexParse Frontend_dAst Core Base_dDiagnostic Vuna_runtime Frontend_dCst Frontend_dLexer B_dData_dTuple_dOps Base_dCheck Base_dLoc B_dData_dString B_dData_dList Frontend_dBudget B_dData_dMaybe B_dData_dTuple
Vuna_dTarget_dNative_dRepr Vuna/Target/Native/Repr.ml Core Vuna_dIr_dRepr Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Vuna_dIr_dKinds B_dData_dList B_dData_dMaybe B_dData_dTuple
Vuna_dTarget_dOcaml_dUnitGen Vuna/Target/Ocaml/UnitGen.ml Core Vuna_dIr_dModel Base_dDiagnostic Vuna_runtime Base_dCheck Vuna_dTarget_dOcaml_dTerm B_dData_dList Vuna_dTarget_dOcaml_dDecl Vuna_dTarget_dOcaml_dRender B_dData_dTuple
Elab_dRepresentation Vunac/Elab/Representation.ml Core Vuna_runtime B_dData_dTuple_dOps Base_dIntrinsics Elab_dTypes Core_dTerm B_dData_dList B_dData_dMaybe B_dData_dTuple
Vuna_dIr_dPassTable Vuna/Ir/PassTable.ml Core Base_dCompilerObs Vuna_dIr_dModel Base_dDiagnostic Vuna_runtime Vuna_dIr_dValidate B_dData_dResult B_dData_dList B_dData_dMaybe B_dData_dTuple
@
Frontend_dParser Vunac/Frontend/Parser.ml Base_dErrorCatalog_dLexParse Frontend_dAst Base_dTupleArity Core Base_dDiagnostic Vuna_runtime Frontend_dCst Frontend_dLexer B_dData_dTuple_dOps Base_dCheck B_dContainer_dHashMap Base_dLoc Frontend_dAstView B_dData_dString Frontend_dReserved B_dData_dList Frontend_dParser_dState B_dData_dMaybe B_dData_dTuple
Vuna_dIr_dCps Vuna/Ir/Cps.ml Core Vuna_dIr_dSynthetic Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Vuna_dIr_dKinds Vuna_dIr_dSym Vuna_dIr_dAnalysis B_dData_dString B_dData_dResult B_dData_dList Base_dRuntimeSym Vuna_dIr_dTailMark Vuna_dIr_dPassTable B_dData_dMaybe B_dData_dTuple
Vuna_dTarget_dNative_dInline Vuna/Target/Native/Inline.ml Core Vuna_dIr_dSynthetic Base_dCompilerObs Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Vuna_dIr_dKinds B_dContainer_dHashMap Vuna_dIr_dSym Vuna_dIr_dAnalysis B_dData_dString B_dData_dList Base_dRuntimeSym B_dClass_dEq Vuna_dIr_dTailMark Vuna_dIr_dPassTable B_dData_dMaybe B_dData_dTuple
Elab_dTermination Vunac/Elab/Termination.ml Frontend_dAstWeight Frontend_dAst Core Elab_dTermination_dSct Base_dDiagnostic Elab_dTermination_dVisit Vuna_runtime B_dData_dTuple_dOps Base_dCheck B_dContainer_dHashMap Base_dLoc B_dData_dString Base_dErrorCatalog_dElab B_dData_dList Frontend_dAstWalk B_dData_dMaybe Elab_dTermination_dMeasure B_dData_dTuple
Vuna_dTarget_dNative_dLive Vuna/Target/Native/Live.ml B_dData_dInt Core Vuna_runtime B_dData_dTuple_dOps Vuna_dTarget_dNative_dAbi B_dContainer_dHashMap B_dData_dString B_dData_dList Vuna_dTarget_dNative_dModel Vuna_dTarget_dNative_dRepr B_dData_dMaybe B_dData_dTuple
Frontend_dPackages_dContent Vunac/Frontend/Packages/Content.ml Base_dGitIgnore Base_dSkipDir Frontend_dCanonical_dPkg Core Base_dDiagnostic Vuna_runtime B_dData_dString B_dData_dList Frontend_dManifest Base_dHash B_dEffect_dFs B_dData_dSort B_dData_dMaybe B_dData_dTuple
Vuna_dTarget_dNative_dSpecialize Vuna/Target/Native/Specialize.ml Core Vuna_dIr_dSynthetic Vuna_dIr_dModel Vuna_runtime B_dData_dTuple_dOps Vuna_dIr_dSym Vuna_dIr_dAnalysis B_dData_dString B_dData_dList Vuna_dIr_dPassTable B_dData_dMaybe B_dData_dTuple
Elab_dMeta Vunac/Elab/Meta.ml Elab_dBuiltinEnv Frontend_dAst Core Base_dCompilerObs Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Core_dEval Base_dCheck B_dContainer_dHashMap Base_dIntrinsics Elab_dTypes Core_dTerm Base_dLoc B_dData_dString Base_dErrorCatalog_dElab Frontend_dReserved Elab_dSig B_dData_dList Core_dConv Elab_dRepresentation B_dData_dMaybe B_dData_dTuple
Driver_dGraph Vunac/Driver/Graph.ml Loader_dClosureGraph Core Base_dDiagnostic Vuna_runtime B_dData_dString B_dData_dList Loader_dContentAddress Vuna_dIr_dPassTable B_dData_dMaybe B_dData_dTuple
@
Lowering_dChecks Vunac/Lowering/Checks.ml Core Base_dDiagnostic Vuna_runtime Base_dErrorCatalog_dCodegen Core_dEval Base_dCheck B_dContainer_dHashMap Elab_dTypes Core_dNatView Core_dTerm B_dData_dString Elab_dMeta B_dData_dList B_dData_dMaybe B_dData_dTuple
Driver_dDt_dAutoSig Vunac/Driver/Dt/AutoSig.ml Frontend_dAst Core Base_dDiagnostic Vuna_runtime Base_dCheck Core_dTerm B_dData_dString Elab_dMeta B_dData_dList B_dData_dMaybe B_dData_dTuple
Elab_dTermination_dInput Vunac/Elab/Termination/Input.ml Frontend_dAst Core Vuna_runtime B_dData_dTuple_dOps B_dContainer_dHashMap Base_dIntrinsics Elab_dTypes Core_dNatView Core_dTerm Base_dLoc B_dData_dString Elab_dMeta B_dData_dList B_dData_dMaybe B_dData_dTuple
Elab_dInstName Vunac/Elab/InstName.ml Frontend_dAst Core Vuna_runtime Base_dEncoding Frontend_dCanonical_dAst B_dData_dString Elab_dMeta B_dData_dList Base_dHash
Elab_dUsage Vunac/Elab/Usage.ml Core Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Core_dEval Base_dCheck Elab_dTypes Core_dTerm Base_dLoc B_dData_dString Base_dErrorCatalog_dElab Frontend_dReserved Elab_dMeta B_dData_dList Base_dErrorCatalog_dUsage B_dData_dMaybe B_dData_dTuple
Elab_dTerm_dSupport Vunac/Elab/Term/Support.ml Frontend_dAst Core Base_dDiagnostic Vuna_runtime Core_dEval Elab_dTypes Core_dTerm Base_dLoc Base_dErrorCatalog_dElab Frontend_dReserved Elab_dMeta B_dData_dList B_dData_dMaybe B_dData_dTuple
Elab_dDict Vunac/Elab/Dict.ml Elab_dBuiltinEnv Core Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Core_dEval Base_dCheck Base_dIntrinsics Elab_dTypes Core_dTerm Base_dLoc B_dData_dString Base_dErrorCatalog_dElab Elab_dMeta B_dData_dList Elab_dMetaSpans Core_dConv Elab_dRepresentation B_dData_dMaybe B_dData_dTuple
Frontend_dPackages_dPkg Vunac/Frontend/Packages/Pkg.ml Frontend_dCanonical_dPkg Core Base_dStore Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps B_dContainer_dHashMap B_dContainer_dMutRef Base_dLoc B_dData_dString B_dEffect_dEnv Frontend_dPackages_dContent B_dData_dList Base_dErrorCatalog_dPackage Frontend_dManifest B_dEffect_dFs B_dData_dMaybe B_dData_dTuple
Vuna_dTarget_dNative_dRegs Vuna/Target/Native/Regs.ml B_dData_dInt Core Vuna_runtime B_dData_dTuple_dOps Vuna_dTarget_dNative_dAbi B_dContainer_dHashMap Vuna_dTarget_dNative_dLive B_dData_dString B_dData_dList Vuna_dTarget_dNative_dModel Vuna_dTarget_dNative_dSelect Vuna_dTarget_dNative_dRepr B_dData_dMaybe B_dData_dTuple
@
Elab_dInstCoherence Vunac/Elab/InstCoherence.ml Core Core_dCanonical Base_dDiagnostic Vuna_runtime Base_dEncoding Core_dEval Elab_dTypes Core_dTerm B_dData_dString Elab_dDict Frontend_dReserved Elab_dMeta B_dData_dList Core_dConv Base_dHash B_dData_dMaybe B_dData_dTuple
Loader_dModules Vunac/Loader/Modules.ml Loader_dClosureGraph Base_dErrorCatalog_dLoad Frontend_dAst Core Base_dDiagnostic Vuna_runtime Frontend_dCst Frontend_dLexer B_dData_dTuple_dOps Base_dCheck Base_dErrorCatalog_dResolve B_dContainer_dHashMap Base_dLoc B_dData_dString B_dData_dList Frontend_dPackages_dPkg Base_dHash B_dEffect_dFs B_dData_dSort B_dData_dMaybe B_dData_dTuple
Lowering_dEntry Vunac/Lowering/Entry.ml Lowering_dChecks Core Vuna_dIr_dModel Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Core_dEval Vuna_dIr_dRuntimeContract B_dContainer_dHashMap Base_dIntrinsics Elab_dTypes Core_dTerm B_dData_dString B_dData_dList B_dData_dMaybe B_dData_dTuple
Elab_dCase Vunac/Elab/Case.ml Elab_dCoverage Frontend_dAst Core Base_dDiagnostic Elab_dUsage Vuna_runtime B_dData_dTuple_dOps Core_dEval Base_dCheck Base_dIntrinsics Elab_dTypes Core_dNatView Core_dTerm Base_dLoc B_dData_dString Base_dErrorCatalog_dElab Elab_dMeta B_dData_dList Core_dConv B_dClass_dEq Base_dErrorCatalog_dUsage B_dData_dMaybe B_dData_dTuple
Vuna_dTarget_dNative_dModule Vuna/Target/Native/Module.ml Core Vuna_dIr_dSynthetic Vuna_dTarget_dNative_dDevirt Vuna_dTarget_dNative_dAffine Vuna_dIr_dFamilyShape Vuna_dIr_dSimplify Vuna_dIr_dModel Base_dDiagnostic Vuna_dTarget_dNative_dDirectEffect Vuna_runtime Vuna_dTarget_dNative_dObsRuntime Vuna_dTarget_dNative_dParams Vuna_dIr_dAlias B_dData_dTuple_dOps Vuna_dIr_dCps Vuna_dTarget_dNative_dRange Vuna_dTarget_dNative_dRuntime Vuna_dIr_dKinds Vuna_dTarget_dNative_dInline Vuna_dTarget_dNative_dAbi Vuna_dIr_dRuntimeContract B_dContainer_dHashMap Vuna_dTarget_dNative_dLive Vuna_dIr_dSym Vuna_dTarget_dNative_dAudit Vuna_dIr_dAnalysis B_dData_dString Vuna_dIr_dFloatLiteral B_dData_dResult Vuna_dTarget_dNative_dSpecialize B_dData_dList Base_dRuntimeSym Vuna_dTarget_dNative_dModel B_dClass_dEq Vuna_dTarget_dNative_dSelect Vuna_dIr_dDirect Vuna_dTarget_dNative_dRepr Vuna_dTarget_dNative_dDirty Vuna_dIr_dTailMark Vuna_dIr_dPassTable B_dData_dMaybe Vuna_dTarget_dNative_dRegs B_dData_dTuple
Driver_dCompile_dSemantics Vunac/Driver/Compile/Semantics.ml Core Vuna_runtime B_dData_dTuple_dOps B_dData_dString B_dData_dList Frontend_dPackages_dPkg Frontend_dManifest B_dData_dMaybe B_dData_dTuple
Lowering_dContext Vunac/Lowering/Context.ml Lowering_dChecks Core Vuna_dIr_dModel Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Core_dEval Base_dCheck B_dContainer_dHashMap Base_dIntrinsics Elab_dTypes Core_dTerm Base_dLoc B_dData_dString Elab_dMeta B_dData_dList Lowering_dErasedView Elab_dRepresentation B_dData_dMaybe B_dData_dTuple
@
Vuna_dTarget_dNative_dPlugin Vuna/Target/Native/Plugin.ml Core Vuna_dIr_dModel Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Base_dErrorCatalog_dCodegen B_dEffect_dConsole B_dEffect_dProcess B_dData_dString B_dEffect_dEnv Vuna_dTarget_dNative_dModule B_dData_dList Vuna_dIr_dCodec Vuna_dTarget_dNative_dModel Vuna_dTarget_dNative_dRender Base_dDiagnostic_dCodec B_dEffect_dFs Base_dCapabilities B_dData_dMaybe B_dData_dTuple
Elab_dCanonical Vunac/Elab/Canonical.ml Frontend_dAst Core Core_dCanonical Loader_dModules Vuna_runtime Elab_dRecords Base_dEncoding Frontend_dCanonical_dAst Elab_dTypes Core_dTerm Base_dLoc B_dData_dMaybe B_dData_dTuple
Driver_dDt_dVisibility Vunac/Driver/Dt/Visibility.ml Frontend_dAst Core Loader_dModules Vuna_runtime B_dData_dList B_dData_dMaybe B_dData_dTuple
Driver_dDt_dWarn Vunac/Driver/Dt/Warn.ml Core Loader_dModules Base_dDiagnostic Vuna_runtime B_dContainer_dHashMap Base_dIntrinsics Elab_dTypes Core_dTerm Base_dLoc B_dData_dString B_dData_dList Frontend_dPackages_dPkg Base_dErrorCatalog_dUsage B_dData_dMaybe B_dData_dTuple
Loader_dResolve Vunac/Loader/Resolve.ml Base_dErrorCatalog_dLexParse Frontend_dAst Base_dTupleArity Core Loader_dModules Base_dDiagnostic Vuna_runtime Frontend_dLexer B_dData_dTuple_dOps Base_dCheck Base_dErrorCatalog_dResolve B_dContainer_dHashMap Base_dIntrinsics Base_dLoc B_dData_dString Base_dErrorCatalog_dElab Frontend_dName Frontend_dReserved B_dData_dList Loader_dSelectors Frontend_dAstWalk B_dData_dMaybe B_dData_dTuple
Loader_dLayers Vunac/Loader/Layers.ml Base_dErrorCatalog_dLoad Frontend_dAst Core Loader_dModules Base_dDiagnostic Vuna_runtime Base_dCheck Base_dLoc B_dData_dString B_dContainer_dQueue B_dData_dList Frontend_dPackages_dPkg Frontend_dManifest B_dData_dMaybe B_dData_dTuple
Elab_dTerm_dImpl Vunac/Elab/Term/Impl.ml Elab_dBuiltinEnv Elab_dCoverage Frontend_dAst B_dClass_dOrd Core Base_dCompilerObs Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Elab_dRecords Elab_dMatch Elab_dTerm_dSupport Core_dEval Base_dCheck B_dContainer_dHashMap Base_dIntrinsics Elab_dTypes Core_dTerm Base_dLoc B_dData_dString Elab_dDict Base_dErrorCatalog_dElab Elab_dCase Frontend_dName Frontend_dReserved B_dData_dNat Elab_dSig Elab_dMeta B_dData_dList Elab_dMetaSpans Core_dConv B_dClass_dTraversable B_dData_dMaybe B_dData_dTuple
Lowering_dTypeRender Vunac/Lowering/TypeRender.ml Core Vuna_dIr_dModel Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Core_dEval Base_dCheck B_dContainer_dHashMap Base_dIntrinsics Elab_dTypes Core_dTerm B_dData_dString B_dData_dList Lowering_dContext Elab_dRepresentation B_dData_dMaybe B_dData_dTuple
Driver_dDt_dInterp Vunac/Driver/Dt/Interp.ml Core Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Base_dErrorCatalog_dCodegen Core_dEval B_dContainer_dHashMap Base_dIntrinsics Elab_dTypes Core_dTerm Base_dLoc B_dData_dString Lowering_dEntry B_dData_dMaybe B_dData_dTuple
@
Driver_dCache Vunac/Driver/Cache.ml B_dData_dInt Elab_dCanonical Core Core_dCanonical Vuna_runtime B_dData_dTuple_dOps Base_dEncoding Core_dEval B_dContainer_dHashMap Elab_dTypes Core_dTerm B_dData_dString Elab_dMeta B_dData_dList Base_dHash B_dData_dMaybe B_dData_dTuple
Lowering_dProgram Vunac/Lowering/Program.ml Lowering_dChecks Core Base_dCompilerObs Vuna_dIr_dModel Base_dDiagnostic Vuna_runtime Vuna_dIr_dValidate B_dData_dTuple_dOps Base_dErrorCatalog_dCodegen Core_dEval Base_dCheck Vuna_dIr_dRuntimeContract B_dContainer_dHashMap Base_dIntrinsics Vuna_dIr_dSym Elab_dTypes Core_dNatView Core_dTerm Lowering_dTypeRender Base_dLoc Vuna_dIr_dAnalysis B_dData_dString Lowering_dEntry B_dData_dList Vuna_dTarget_dOcaml_dDecl Base_dRuntimeSym Vuna_dIr_dEffectDispatch Lowering_dContext Elab_dRepresentation B_dData_dMaybe B_dData_dTuple
Elab_dTerm Vunac/Elab/Term.ml Frontend_dAstWeight Frontend_dAst Core Vuna_runtime Elab_dTerm_dImpl Elab_dTypes Core_dTerm Base_dLoc B_dData_dMaybe B_dData_dTuple
Loader_dMacro Vunac/Loader/Macro.ml Frontend_dAst Core Loader_dModules Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Base_dCheck Base_dErrorCatalog_dResolve Loader_dFixity Loader_dResolve Base_dLoc B_dData_dString Frontend_dReserved B_dData_dList Frontend_dAstWalk B_dData_dMaybe B_dData_dTuple
@
Elab_dClass Vunac/Elab/Class.ml Elab_dCoverage Frontend_dAst Elab_dInstCoherence Core Base_dCompilerObs Elab_dInstName Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Elab_dMatch Core_dEval Base_dCheck B_dContainer_dHashMap Base_dIntrinsics Elab_dTerm_dImpl Elab_dTypes Core_dTerm Base_dLoc B_dData_dString Elab_dDict Base_dErrorCatalog_dElab Elab_dCase Frontend_dName Frontend_dReserved Elab_dSig Elab_dMeta B_dData_dList Core_dConv Frontend_dAstWalk Elab_dTerm B_dData_dMaybe B_dData_dTuple
Elab_dData Vunac/Elab/Data.ml Elab_dBuiltinEnv Frontend_dAst Core Base_dDiagnostic Vuna_runtime Elab_dRecords Base_dCheck B_dContainer_dHashMap Base_dIntrinsics Elab_dTypes Core_dTerm Base_dLoc Base_dErrorCatalog_dElab Elab_dMeta B_dData_dList Elab_dTerm Elab_dRepresentation B_dData_dMaybe B_dData_dTuple
Driver_dOwner Vunac/Driver/Owner.ml Driver_dCache Frontend_dAst Core Elab_dInstName Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Base_dCheck B_dContainer_dHashMap Base_dIntrinsics Elab_dDerive Elab_dTypes Base_dLoc B_dData_dString Frontend_dReserved B_dData_dList B_dData_dMaybe Elab_dTermination_dMeasure B_dData_dTuple
Loader_dExpand Vunac/Loader/Expand.ml Frontend_dAst Core Base_dDiagnostic Vuna_runtime Base_dCheck Base_dErrorCatalog_dResolve Base_dIntrinsics Base_dLoc Frontend_dReserved B_dData_dList Frontend_dAstWalk Loader_dMacro B_dData_dMaybe B_dData_dTuple
@
Driver_dSplitGen Vunac/Driver/SplitGen.ml Frontend_dAst Core Driver_dSplit Vuna_dIr_dModel Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Base_dErrorCatalog_dCodegen Base_dCheck B_dContainer_dHashMap Lowering_dProgram Vuna_dTarget_dOcaml_dTerm Elab_dTypes Lowering_dTypeRender Base_dLoc B_dData_dString Lowering_dEntry B_dData_dList Driver_dOwner Vuna_dTarget_dOcaml_dDecl Vuna_dIr_dDirect Vuna_dTarget_dOcaml_dUnitGen B_dEffect_dFs Lowering_dContext B_dData_dMaybe B_dData_dTuple
Loader_dLoad Vunac/Loader/Load.ml Base_dErrorCatalog_dLoad Frontend_dParser Frontend_dAst Core Base_dCompilerObs Loader_dModules Base_dDiagnostic Vuna_runtime Frontend_dCst Frontend_dLexer B_dData_dTuple_dOps Frontend_dMacroMap Base_dCheck Base_dErrorCatalog_dResolve Loader_dFixity Loader_dResolve B_dContainer_dHashMap Builtin Loader_dLayers Base_dIntrinsics Base_dLoc B_dData_dString Frontend_dReserved B_dData_dList Loader_dSelectors Loader_dExpand Frontend_dPackages_dPkg Frontend_dParser_dState Frontend_dAstWalk Base_dErrorCatalog_dUsage Loader_dMacro B_dEffect_dFs B_dData_dMaybe B_dData_dTuple
Elab_dDriver Vunac/Elab/Driver.ml Elab_dBuiltinEnv Frontend_dAst Elab_dClass Base_dTupleArity Core Elab_dTermination_dInput Base_dCompilerObs Base_dDiagnostic Elab_dUsage Vuna_runtime B_dData_dTuple_dOps Elab_dRecords Core_dEval Base_dCheck B_dContainer_dHashMap Elab_dTermination Elab_dData Base_dIntrinsics Elab_dTerm_dImpl Elab_dDerive Elab_dTypes Core_dTerm Base_dLoc B_dData_dString Elab_dDict Base_dErrorCatalog_dElab Elab_dCase Frontend_dName Elab_dSig Elab_dMeta B_dData_dList Elab_dMetaSpans Core_dConv Elab_dTerm B_dData_dSort B_dData_dMaybe B_dData_dTuple
@
Driver_dDt_dUtil Vunac/Driver/Dt/Util.ml Driver_dCache Frontend_dAst Core Base_dCompilerObs Loader_dModules Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Elab_dRecords Base_dCheck Lowering_dProgram Elab_dDerive Elab_dTypes Core_dTerm B_dData_dList Driver_dOwner Loader_dLoad Elab_dDriver B_dData_dTuple
Driver_dCompile_dScan Vunac/Driver/Compile/Scan.ml Loader_dClosureGraph Base_dWalk Frontend_dParser Core Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Builtin_dCoreState B_dData_dString Frontend_dPackages_dContent B_dData_dList Frontend_dPackages_dPkg Loader_dLoad Loader_dContentAddress Base_dHash B_dEffect_dFs B_dData_dMaybe
Driver_dDt_dSeal Vunac/Driver/Dt/Seal.ml Frontend_dAst Core Loader_dModules Vuna_runtime Base_dLoc B_dData_dList Loader_dLoad B_dData_dMaybe
Driver_dIface Vunac/Driver/Iface.ml Elab_dBuiltinEnv B_dData_dInt Driver_dCache Frontend_dAst Elab_dCanonical Core Core_dCanonical Loader_dModules Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Elab_dRecords Base_dEncoding Base_dCheck B_dContainer_dHashMap Frontend_dCanonical_dAst Base_dIntrinsics Elab_dTypes Core_dTerm Base_dLoc B_dData_dString B_dData_dList Driver_dOwner Loader_dLoad Base_dHash B_dData_dSort B_dData_dMaybe B_dData_dTuple
@
Driver_dDt_dElabStart Vunac/Driver/Dt/ElabStart.ml Elab_dBuiltinEnv Driver_dCache Core Loader_dModules Vuna_runtime Frontend_dCst B_dData_dTuple_dOps B_dContainer_dHashMap Elab_dTypes Core_dTerm B_dData_dString B_dData_dList Loader_dLoad Driver_dIface B_dClass_dEq Elab_dDriver B_dData_dMaybe B_dData_dTuple
Driver_dDt_dMaterialize Vunac/Driver/Dt/Materialize.ml Frontend_dAst Core Loader_dModules Vuna_runtime B_dData_dTuple_dOps B_dData_dList Driver_dIface B_dClass_dEq B_dData_dMaybe B_dData_dTuple
Driver_dCompile_dBuildMeta Vunac/Driver/Compile/BuildMeta.ml Loader_dClosureGraph Base_dWalk Core Vuna_runtime Loader_dCompilerId B_dData_dTuple_dOps Base_dEncoding Driver_dCompile_dScan Base_dLoc B_dData_dString B_dData_dList Frontend_dPackages_dPkg Loader_dContentAddress Base_dHash Driver_dCompile_dSemantics B_dEffect_dFs B_dData_dSort B_dData_dTuple
Driver_dCompile_dIfaceStore Vunac/Driver/Compile/IfaceStore.ml Loader_dClosureGraph Base_dWalk Core Base_dStore Base_dCompilerObs Loader_dModules Base_dDiagnostic Vuna_runtime Loader_dCompilerId B_dData_dTuple_dOps Driver_dCompile_dScan Builtin Base_dLoc Frontend_dPackages_dStateDir B_dData_dString B_dData_dList Frontend_dPackages_dPkg Loader_dContentAddress Driver_dIface B_dEffect_dFs B_dData_dMaybe B_dData_dTuple
Driver_dDt_dSessionCache Vunac/Driver/Dt/SessionCache.ml Driver_dCache Frontend_dAst Core Vuna_runtime Elab_dTypes Core_dTerm B_dData_dString B_dData_dList Driver_dIface B_dData_dMaybe B_dData_dTuple
@
Driver_dBuiltinState Vunac/Driver/BuiltinState.ml Driver_dDt_dElabStart Core Loader_dModules Vuna_runtime Builtin_dCoreState B_dData_dList Frontend_dPackages_dPkg Driver_dIface B_dData_dMaybe
@
Driver_dDt_dBuiltinElab Vunac/Driver/Dt/BuiltinElab.ml Driver_dDt_dElabStart Driver_dCache Frontend_dAst Core Driver_dDt_dUtil Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Base_dCheck Elab_dTypes Core_dTerm Driver_dBuiltinState B_dData_dList Frontend_dPackages_dPkg Driver_dIface B_dData_dTuple
Driver_dDt_dLoad Vunac/Driver/Dt/Load.ml Driver_dDt_dElabStart Driver_dDt_dVisibility Core Driver_dDt_dUtil Driver_dDt_dMaterialize Base_dCompilerObs Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps B_dData_dString Driver_dBuiltinState B_dData_dList Frontend_dPackages_dPkg Loader_dLoad Driver_dIface B_dData_dTuple
@
Driver_dDt_dCheck Vunac/Driver/Dt/Check.ml Driver_dDt_dElabStart Driver_dDt_dBuiltinElab Frontend_dParser Driver_dCache Frontend_dAst Driver_dDt_dVisibility Core Driver_dDt_dUtil Driver_dDt_dMaterialize Base_dCompilerObs Loader_dModules Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Driver_dDt_dWarn Elab_dRecords Base_dCheck Driver_dDt_dSeal Elab_dTypes Core_dTerm Driver_dDt_dLoad B_dData_dString Driver_dBuiltinState B_dData_dList Frontend_dPackages_dPkg Loader_dLoad Driver_dIface B_dClass_dEq Driver_dDt_dSessionCache B_dEffect_dFs Elab_dDriver B_dData_dMaybe B_dData_dTuple
Driver_dDt_dRepl Vunac/Driver/Dt/Repl.ml Elab_dBuiltinEnv Driver_dDt_dElabStart Driver_dDt_dBuiltinElab Driver_dDt_dAutoSig Frontend_dParser Driver_dCache Frontend_dAst Driver_dDt_dVisibility Core Driver_dDt_dUtil Driver_dDt_dMaterialize Loader_dModules Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Base_dCheck Driver_dDt_dSeal Elab_dTypes Core_dTerm B_dData_dString Driver_dBuiltinState Elab_dMeta B_dData_dList Frontend_dPackages_dPkg Loader_dLoad Driver_dIface Driver_dDt_dSessionCache Elab_dDriver B_dData_dMaybe B_dData_dTuple
@
Driver_dDt_dEval Vunac/Driver/Dt/Eval.ml Driver_dDt_dBuiltinElab Frontend_dAst Core Driver_dDt_dUtil Driver_dDt_dMaterialize Loader_dModules Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Base_dCheck Driver_dDt_dSeal Elab_dTypes Driver_dDt_dLoad Driver_dDt_dCheck B_dData_dList Frontend_dPackages_dPkg Loader_dLoad Driver_dDt_dInterp Driver_dIface Driver_dDt_dRepl Driver_dDt_dSessionCache Elab_dDriver B_dData_dMaybe B_dData_dTuple
@
Driver_dDt_dEmit Vunac/Driver/Dt/Emit.ml Driver_dDt_dElabStart Driver_dDt_dEval Driver_dDt_dBuiltinElab Driver_dCache Frontend_dAst Core Driver_dDt_dUtil Driver_dDt_dMaterialize Base_dCompilerObs Driver_dSplit Loader_dModules Base_dDiagnostic Vuna_runtime B_dData_dTuple_dOps Driver_dSplitGen Elab_dTypes Driver_dDt_dLoad Driver_dDt_dCheck Driver_dBuiltinState B_dData_dList Driver_dOwner Frontend_dPackages_dPkg Driver_dIface B_dData_dMaybe B_dData_dTuple
@
Driver_dCompile Vunac/Driver/Compile.ml Loader_dClosureGraph Driver_dDt_dEval Base_dWalk Core Base_dCompilerObs Driver_dSplit Loader_dModules Base_dDiagnostic Vuna_runtime B_dEffect_dClock Loader_dCompilerId B_dData_dTuple_dOps Driver_dCompile_dBuildMeta Base_dEncoding Driver_dSplitGen Driver_dCompile_dIfaceStore Driver_dCompile_dScan B_dContainer_dHashMap B_dEffect_dProcess Base_dLoc Frontend_dPackages_dStateDir Driver_dDt_dLoad B_dData_dString B_dEffect_dEnv Driver_dDt_dCheck Driver_dBuiltinState B_dData_dList Base_dErrorCatalog_dPackage Frontend_dPackages_dPkg Loader_dContentAddress Base_dHash Driver_dIface Driver_dCompile_dSemantics Driver_dGraph B_dEffect_dFs B_dData_dSort Driver_dDt_dEmit B_dData_dMaybe B_dData_dTuple
@
Driver_dTarget Vunac/Driver/Target.ml Vuna_dTarget_dNative_dPlugin Core Vuna_dIr_dSynthetic Vuna_dIr_dModel Base_dDiagnostic Vuna_runtime Vuna_dIr_dValidate B_dData_dTuple_dOps Base_dErrorCatalog_dCodegen Driver_dCompile Lowering_dProgram B_dEffect_dProcess Elab_dTypes Base_dLoc Driver_dDt_dLoad B_dData_dString B_dEffect_dEnv Driver_dDt_dCheck Vuna_dTarget_dNative_dModule B_dData_dList Vuna_dIr_dCodec Frontend_dPackages_dPkg Vuna_dTarget_dNative_dModel Vuna_dTarget_dNative_dRender Base_dDiagnostic_dCodec B_dEffect_dFs Vuna_dIr_dPassTable B_dData_dMaybe B_dData_dTuple
@
Driver_dNativeBuild Vunac/Driver/NativeBuild.ml Core Base_dDiagnostic Vuna_runtime Driver_dTarget B_dData_dTuple_dOps Driver_dCompile B_dEffect_dProcess B_dData_dString B_dData_dList Frontend_dPackages_dPkg B_dEffect_dFs
@
Driver_dCompilerCli Vunac/Driver/CompilerCli.ml Loader_dClosureGraph Base_dWalk Frontend_dParser Core Loader_dModules Base_dDiagnostic Vuna_runtime Loader_dCompilerId Driver_dCliSupport Driver_dTarget B_dData_dTuple_dOps Driver_dCompile_dBuildMeta Base_dDiagnostic_dDedupe Driver_dCompile B_dEffect_dConsole B_dEffect_dProcess Base_dLoc Driver_dNativeBuild B_dData_dString Driver_dCheckPolicy Driver_dDt_dCheck B_dData_dList Frontend_dPackages_dPkg Frontend_dManifest B_dEffect_dTty Base_dErrorCatalog_dUsage Base_dVersion Base_dDiagnostic_dRender B_dEffect_dFs Vuna_dIr_dPassTable B_dData_dMaybe B_dData_dTuple
@
Main Main.ml Core Base_dCompilerObs Vuna_runtime B_dEffect_dClock B_dEffect_dConsole Driver_dCompilerCli B_dEffect_dProcess B_dEffect_dEnv B_dEffect_dTty Vuna_deflocs B_dEffect_dFs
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

#!/bin/sh
set -eu
cd "$(dirname "$0")"
OUT=""
if [ $# -gt 0 ]; then OUT="$1"; fi
if [ -z "$OUT" ]; then OUT="bin/vunac"; fi
mkdir -p "$(dirname "$OUT")"
SOURCES="runtime.s Base/Class/Enumerate.s Base/Class/Hashable.s Base/Class/Ord.s Base/Class/Traversable.s Base/Container/HashMap.s Base/Container/MutRef.s Base/Container/Queue.s Base/Data/Bits.s Base/Data/Float.s Base/Data/Int.s Base/Data/List.s Base/Data/Maybe.s Base/Data/Sort.s Base/Data/String.s Base/Data/Tuple/Ops.s Base/Effect/Clock.s Base/Effect/Console.s Base/Effect/Core.s Base/Effect/Env.s Base/Effect/Fs.s Base/Effect/Host.s Base/Effect/Process.s Base/Effect/Tty.s Core.s Main.s Vuna/Ir/Alias.s Vuna/Ir/Analysis.s Vuna/Ir/Canonical.s Vuna/Ir/Codec.s Vuna/Ir/Cps.s Vuna/Ir/Direct.s Vuna/Ir/EffectDispatch.s Vuna/Ir/FamilyShape.s Vuna/Ir/FloatLiteral.s Vuna/Ir/Kinds.s Vuna/Ir/Model.s Vuna/Ir/PassTable.s Vuna/Ir/RuntimeContract.s Vuna/Ir/Simplify.s Vuna/Ir/Sym.s Vuna/Ir/Synthetic.s Vuna/Ir/TailMark.s Vuna/Ir/Validate.s Vuna/Plugin/RemovedFlags.s Vuna/Target/Native/Abi.s Vuna/Target/Native/Affine.s Vuna/Target/Native/Audit.s Vuna/Target/Native/Devirt.s Vuna/Target/Native/DirectEffect.s Vuna/Target/Native/Gc.s Vuna/Target/Native/Inline.s Vuna/Target/Native/Live.s Vuna/Target/Native/LogRuntime.s Vuna/Target/Native/Model.s Vuna/Target/Native/Module.s Vuna/Target/Native/ObsRuntime.s Vuna/Target/Native/Pal.s Vuna/Target/Native/Params.s Vuna/Target/Native/Plugin.s Vuna/Target/Native/Range.s Vuna/Target/Native/Regs.s Vuna/Target/Native/Render.s Vuna/Target/Native/Repr.s Vuna/Target/Native/Runtime.s Vuna/Target/Native/Select.s Vuna/Target/Native/Specialize.s Vuna/Target/Native/UnitCache.s Vunac/Base/Capabilities.s Vunac/Base/Check.s Vunac/Base/CompilerObs.s Vunac/Base/Diagnostic.s Vunac/Base/Diagnostic/Codec.s Vunac/Base/Diagnostic/Dedupe.s Vunac/Base/Diagnostic/Render.s Vunac/Base/Encoding.s Vunac/Base/ErrorCatalog.s Vunac/Base/ErrorCatalog/CatalogSupport.s Vunac/Base/ErrorCatalog/Codegen.s Vunac/Base/ErrorCatalog/Elab.s Vunac/Base/ErrorCatalog/Internal.s Vunac/Base/ErrorCatalog/LexParse.s Vunac/Base/ErrorCatalog/Load.s Vunac/Base/ErrorCatalog/Package.s Vunac/Base/ErrorCatalog/Resolve.s Vunac/Base/ErrorCatalog/Tool.s Vunac/Base/ErrorCatalog/Usage.s Vunac/Base/GitIgnore.s Vunac/Base/Hash.s Vunac/Base/Intrinsics.s Vunac/Base/LangItem.s Vunac/Base/Loc.s Vunac/Base/RuntimeSym.s Vunac/Base/SkipDir.s Vunac/Base/Store.s Vunac/Base/TupleArity.s Vunac/Base/Version.s Vunac/Base/Walk.s Vunac/Builtin.s Vunac/Builtin/CoreState.s Vunac/Core/Canonical.s Vunac/Core/Conv.s Vunac/Core/Eval.s Vunac/Core/NatView.s Vunac/Core/Term.s Vunac/Driver/BuiltinState.s Vunac/Driver/Cache.s Vunac/Driver/CheckPolicy.s Vunac/Driver/Compile.s Vunac/Driver/Compile/BuildMeta.s Vunac/Driver/Compile/IfaceStore.s Vunac/Driver/Compile/IrStore.s Vunac/Driver/Compile/NativeStore.s Vunac/Driver/Compile/Scan.s Vunac/Driver/Compile/Semantics.s Vunac/Driver/Compile/UnitMemo.s Vunac/Driver/CompilerCli.s Vunac/Driver/Dt/BuiltinElab.s Vunac/Driver/Dt/Check.s Vunac/Driver/Dt/ElabStart.s Vunac/Driver/Dt/Load.s Vunac/Driver/Dt/Materialize.s Vunac/Driver/Dt/Seal.s Vunac/Driver/Dt/SessionCache.s Vunac/Driver/Dt/Util.s Vunac/Driver/Dt/Visibility.s Vunac/Driver/Dt/Warn.s Vunac/Driver/Graph.s Vunac/Driver/Iface.s Vunac/Driver/NativeBuild.s Vunac/Driver/Owner.s Vunac/Driver/Target.s Vunac/Elab/BuiltinEnv.s Vunac/Elab/Canonical.s Vunac/Elab/Case.s Vunac/Elab/Class.s Vunac/Elab/Coverage.s Vunac/Elab/Data.s Vunac/Elab/Derive.s Vunac/Elab/Dict.s Vunac/Elab/Driver.s Vunac/Elab/InstCoherence.s Vunac/Elab/InstName.s Vunac/Elab/Match.s Vunac/Elab/Meta.s Vunac/Elab/MetaSpans.s Vunac/Elab/Metric.s Vunac/Elab/Records.s Vunac/Elab/Representation.s Vunac/Elab/Sig.s Vunac/Elab/Term.s Vunac/Elab/Term/Impl.s Vunac/Elab/Term/Support.s Vunac/Elab/Termination.s Vunac/Elab/Termination/Input.s Vunac/Elab/Termination/Measure.s Vunac/Elab/Termination/Sct.s Vunac/Elab/Termination/Visit.s Vunac/Elab/Types.s Vunac/Elab/Usage.s Vunac/Frontend/Ast.s Vunac/Frontend/AstView.s Vunac/Frontend/AstWalk.s Vunac/Frontend/AstWeight.s Vunac/Frontend/Budget.s Vunac/Frontend/Canonical/Ast.s Vunac/Frontend/Canonical/Pkg.s Vunac/Frontend/Cst.s Vunac/Frontend/Fixity.s Vunac/Frontend/Lexer.s Vunac/Frontend/MacroMap.s Vunac/Frontend/Manifest.s Vunac/Frontend/Name.s Vunac/Frontend/Packages/Content.s Vunac/Frontend/Packages/Pkg.s Vunac/Frontend/Packages/StateDir.s Vunac/Frontend/Parser.s Vunac/Frontend/Parser/State.s Vunac/Frontend/Reserved.s Vunac/Frontend/Toml.s Vunac/Loader/ClosureGraph.s Vunac/Loader/CompilerId.s Vunac/Loader/ContentAddress.s Vunac/Loader/Expand.s Vunac/Loader/Layers.s Vunac/Loader/Load.s Vunac/Loader/Macro.s Vunac/Loader/Modules.s Vunac/Loader/Resolve.s Vunac/Loader/Selectors.s Vunac/Lowering/Checks.s Vunac/Lowering/Context.s Vunac/Lowering/Entry.s Vunac/Lowering/ErasedView.s Vunac/Lowering/Program.s Vunac/Lowering/TypeRender.s"
OBJECTS=""
COMPILED=0
TOTAL=196
for src in $SOURCES; do
  obj="build/$src.o"
  hf="build/$src.hash"
  h=$(cksum < "$src")
  old=""
  if [ -f "$hf" ]; then old=$(cat "$hf"); fi
  if [ -f "$obj" ] && [ "$old" = "$h" ]; then :; else
    mkdir -p "$(dirname "$obj")"
    cc -c -o "$obj" "$src"
    printf '%s\n' "$h" > "$hf"
    COMPILED=$((COMPILED + 1))
  fi
  OBJECTS="$OBJECTS $obj"
done
echo "native-build: compiled $COMPILED of $TOTAL"
cc -static -nostdlib -no-pie -Wl,--build-id=none -o "$OUT" $OBJECTS

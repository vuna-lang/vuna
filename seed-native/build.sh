#!/bin/sh
set -eu
cd "$(dirname "$0")"
OUT=""
if [ $# -gt 0 ]; then OUT="$1"; fi
if [ -z "$OUT" ]; then OUT="bin/vunac"; fi
mkdir -p "$(dirname "$OUT")"
SOURCES="runtime.s Main.s Core.s Base/Class/Hashable.s Base/Class/Traversable.s Base/Class/Enumerate.s Base/Data/Bits.s Base/Class/Ord.s Base/Data/Tuple/Ops.s Base/Data/Maybe.s Base/Data/List.s Base/Data/String.s Base/Data/Float.s Base/Data/Sort.s Vunac/Base/Encoding.s Vunac/Base/Loc.s Vunac/Base/ErrorCatalog/Internal.s Vunac/Base/Diagnostic.s Vunac/Base/Check.s Base/Container/HashMap.s Vunac/Base/RuntimeSym.s Vunac/Base/LangItem.s Vunac/Base/Intrinsics.s Base/Effect/Core.s Base/Data/Vec.s Vunac/Core/Term.s Vunac/Core/Canonical.s Vuna/Target/Native/Model.s Vuna/Target/Native/Pal.s Vuna/Target/Native/Abi.s Vuna/Target/Native/Gc.s Vuna/Target/Native/ObsRuntime.s Vunac/Base/Hash.s Vunac/Base/TupleArity.s Vunac/Frontend/Reserved.s Base/Effect/Host.s Base/Effect/Fs.s Vunac/Frontend/Ast.s Vunac/Frontend/Canonical/Ast.s Vunac/Base/ErrorCatalog/CatalogSupport.s Vunac/Base/ErrorCatalog/Elab.s Vunac/Frontend/Name.s Vunac/Frontend/AstWeight.s Vunac/Elab/Records.s Base/Container/Queue.s Vunac/Core/NatView.s Vunac/Base/CompilerObs.s Vunac/Core/Eval.s Vunac/Base/ErrorCatalog/Resolve.s Vunac/Base/ErrorCatalog/Package.s Vunac/Base/ErrorCatalog/Usage.s Vunac/Base/ErrorCatalog/LexParse.s Vunac/Base/ErrorCatalog/Load.s Vunac/Base/ErrorCatalog/Codegen.s Vunac/Base/ErrorCatalog.s Vunac/Core/Conv.s Vunac/Elab/Types.s Vunac/Frontend/Budget.s Vunac/Frontend/Lexer.s Vunac/Frontend/Cst.s Vunac/Loader/ClosureGraph.s Vunac/Frontend/Toml.s Vunac/Frontend/Manifest.s Vunac/Frontend/Canonical/Pkg.s Vunac/Base/GitIgnore.s Vunac/Base/SkipDir.s Vunac/Frontend/Packages/Content.s Base/Effect/Clock.s Base/Effect/Env.s Base/Effect/Process.s Vunac/Base/Store.s Base/Container/MutRef.s Vunac/Frontend/Packages/Pkg.s Vunac/Loader/Modules.s Vunac/Elab/Canonical.s Vunac/Elab/BuiltinEnv.s Vunac/Elab/Representation.s Vunac/Frontend/AstWalk.s Vunac/Elab/Sig.s Vunac/Elab/Meta.s Vunac/Driver/Cache.s Vunac/Loader/Selectors.s Vunac/Elab/Derive.s Vunac/Elab/Usage.s Vunac/Elab/Coverage.s Vunac/Elab/Case.s Vunac/Elab/MetaSpans.s Vunac/Elab/Dict.s Vunac/Elab/Match.s Vunac/Elab/Term/Support.s Vunac/Elab/Term/Impl.s Vunac/Elab/Term.s Vunac/Elab/Data.s Vunac/Elab/Termination/Measure.s Vunac/Elab/Termination/Visit.s Vunac/Elab/Termination/Sct.s Vunac/Elab/Termination.s Vunac/Elab/Termination/Input.s Vunac/Elab/InstCoherence.s Vunac/Elab/InstName.s Vunac/Elab/Class.s Vunac/Elab/Driver.s Vunac/Driver/Owner.s Vunac/Driver/Split.s Vuna/Ir/Sym.s Vuna/Ir/Model.s Vuna/Ir/Analysis.s Vuna/Ir/RuntimeContract.s Vuna/Target/Ocaml/Render.s Vuna/Target/Ocaml/Decl.s Vuna/Ir/TailMark.s Vuna/Target/Ocaml/RuntimeSym.s Vuna/Target/Ocaml/Term.s Vuna/Target/Ocaml/UnitGen.s Vuna/Ir/EffectDispatch.s Vuna/Ir/Validate.s Vunac/Lowering/Checks.s Vunac/Lowering/ErasedView.s Vunac/Lowering/Context.s Vunac/Lowering/TypeRender.s Vunac/Lowering/Entry.s Vunac/Lowering/Program.s Vuna/Ir/Direct.s Vunac/Driver/SplitGen.s Vunac/Loader/ContentAddress.s Vuna/Ir/PassTable.s Vunac/Driver/Graph.s Vunac/Driver/Dt/Visibility.s Vunac/Loader/Fixity.s Vunac/Base/Version.s Vunac/Base/Diagnostic/Render.s Vuna/Ir/Synthetic.s Vuna/Ir/FamilyShape.s Vuna/Ir/Kinds.s Vuna/Ir/Cps.s Vunac/Driver/CliSupport.s Vunac/Loader/CompilerId.s Vunac/Base/Diagnostic/Dedupe.s Vunac/Frontend/AstView.s Vunac/Frontend/Parser/State.s Vunac/Frontend/Parser.s Vunac/Base/Walk.s Vunac/Loader/Layers.s Vunac/Loader/Resolve.s Vunac/Loader/Macro.s Vunac/Loader/Expand.s Vunac/Frontend/MacroMap.s Vunac/Builtin.s Vunac/Loader/Load.s Vunac/Driver/Iface.s Vunac/Driver/Dt/Util.s Vunac/Builtin/CoreState.s Vunac/Driver/Dt/ElabStart.s Vunac/Driver/BuiltinState.s Vunac/Driver/Dt/BuiltinElab.s Vunac/Driver/Dt/Materialize.s Vunac/Driver/Dt/Load.s Vunac/Driver/Dt/Warn.s Vunac/Driver/Dt/Seal.s Vunac/Driver/Dt/SessionCache.s Vunac/Driver/Dt/Check.s Base/Effect/Console.s Vunac/Driver/Dt/Emit.s Vunac/Frontend/Packages/StateDir.s Vunac/Driver/Compile/Semantics.s Vunac/Driver/Compile/Scan.s Vunac/Driver/Compile/BuildMeta.s Vunac/Driver/Compile/IfaceStore.s Vunac/Base/Diagnostic/Codec.s Vunac/Driver/Compile.s Vuna/Ir/Codec.s Vuna/Ir/Simplify.s Vuna/Ir/Alias.s Vuna/Ir/FloatLiteral.s Vuna/Target/Native/Select.s Vuna/Target/Native/Runtime.s Vuna/Target/Native/Audit.s Vuna/Target/Native/Dirty.s Vuna/Target/Native/Devirt.s Vuna/Target/Native/DirectEffect.s Vuna/Target/Native/Repr.s Vuna/Target/Native/Live.s Vuna/Target/Native/Range.s Vuna/Target/Native/Params.s Vuna/Target/Native/Regs.s Vuna/Target/Native/Specialize.s Vuna/Target/Native/Inline.s Vuna/Target/Native/Affine.s Vuna/Target/Native/Module.s Vuna/Target/Native/Render.s Vunac/Base/Capabilities.s Vuna/Target/Native/Plugin.s Vunac/Driver/Target.s Vunac/Driver/NativeBuild.s Vunac/Driver/CheckPolicy.s Base/Effect/Tty.s Vunac/Driver/CompilerCli.s"
OBJECTS=""
COMPILED=0
TOTAL=197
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

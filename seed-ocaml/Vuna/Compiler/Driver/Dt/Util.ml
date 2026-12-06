open Vuna_runtime
# 25 "Vuna/Compiler/Driver/Dt/Util.vuna"
let v_instSymsOf = (fun (program : Elab_dTypes.t_DtProgram) -> ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Elab_dTypes.v_dtProgInsts program)))

# 30 "Vuna/Compiler/Driver/Dt/Util.vuna"
let v_dtProjectDecls = (fun (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> ((Loader_dModules.v_moduleTopoDecls (B_dData_dTuple_dOps.v_firstOf parts)) (B_dData_dTuple_dOps.v_secondOf parts)))

# 39 "Vuna/Compiler/Driver/Dt/Util.vuna"
let v_cachedNamesOne = (fun (cp : Driver_dCache.t_CachedProgram) -> ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) (Driver_dCache.v_cachedDatas cp))) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_map Elab_dTypes.v_dtCtorName) (Elab_dTypes.v_dtDataCtors d)))) (Driver_dCache.v_cachedDatas cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Driver_dCache.v_cachedDefs cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (Driver_dCache.v_cachedGlobals cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Driver_dCache.v_cachedInsts cp))) ((B_dData_dList.v_map Elab_dTypes.v_dtClassName) (Driver_dCache.v_cachedClasses cp))))))))

# 35 "Vuna/Compiler/Driver/Dt/Util.vuna"
let v_cachedNamesOf = (fun (progs : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap v_cachedNamesOne) progs))

# 46 "Vuna/Compiler/Driver/Dt/Util.vuna"
let v_resolvedParts = (fun (r : Loader_dLoad.t_ResolvedProject) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (r).Loader_dLoad.f_ResolvedProject_rpDecls; B_dData_dTuple.f_Tuple2_t2_u1 = (r).Loader_dLoad.f_ResolvedProject_rpModules })

# 50 "Vuna/Compiler/Driver/Dt/Util.vuna"
let v_resolvedWarns = (fun (r : Loader_dLoad.t_ResolvedProject) -> (r).Loader_dLoad.f_ResolvedProject_rpWarnings)

# 54 "Vuna/Compiler/Driver/Dt/Util.vuna"
let v_resolvedDecls = (fun (r : Loader_dLoad.t_ResolvedProject) -> (r).Loader_dLoad.f_ResolvedProject_rpDecls)

# 58 "Vuna/Compiler/Driver/Dt/Util.vuna"
let v_resolvedModules = (fun (r : Loader_dLoad.t_ResolvedProject) -> (r).Loader_dLoad.f_ResolvedProject_rpModules)

# 62 "Vuna/Compiler/Driver/Dt/Util.vuna"
let v_replExprName = "vuna_repl_expr"

# 66 "Vuna/Compiler/Driver/Dt/Util.vuna"
let v_splitReplExpr = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let nd_uscrut1 = (B_dData_dList.v_reverse decls) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (match dtb__0 with
  | Frontend_dAst.C_Decl_DFun (dtb__2, dtb__3, dtb__4, dtb__5) -> (if (dtb__2 = v_replExprName) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse dtb__1); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__4 })) else (Base_dDiagnostic.v_icInternal "REPL expression definition is not last"))
  | _ -> (Base_dDiagnostic.v_icInternal "REPL expression was not parsed as a definition")
)
  | _ -> (Base_dDiagnostic.v_icInternal "REPL expression was not parsed as a definition")
)))

# 80 "Vuna/Compiler/Driver/Dt/Util.vuna"
let v_dtElabFullWithPrepared = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (termRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Elab_dRecords.v_prepareDeclsWithRecords termRecords) ((Elab_dDriver.v_maybeAddHasFieldInstances startGlobals) decls))) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__6; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__7 } -> ((Base_dCommon.v_bind (Elab_dDerive.v_expandDerivings dtb__7)) (fun (ds2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((((Elab_dDriver.v_elabProgramGoWithAux startEc) startGlobals) dtb__6) (Driver_dOwner.v_terminationContext preparedAux)) ds2)))
  | _ -> failwith "DT: impossible branch"
))))

# 93 "Vuna/Compiler/Driver/Dt/Util.vuna"
let v_checkDtProgramOf = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((Lowering_dProgram.v_checkProgramCodegenOf datas) defs) globals))

# 99 "Vuna/Compiler/Driver/Dt/Util.vuna"
let v_dtCheckScoped = (fun (allDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dCompilerObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (((Lowering_dProgram.v_checkProgramCodegenOf allDatas) defs) globals))))

open Vuna_runtime
type t_CheckedPackage = { f_CheckedPackage_checkedProgram : Elab_dTypes.t_DtProgram; f_CheckedPackage_checkedModules : Loader_dModules.t_Module B_dData_dList.t_List; f_CheckedPackage_checkedEntryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_CheckedPackage_checkedInherited : string B_dData_dList.t_List; f_CheckedPackage_checkedWarnings : Base_dDiag.t_Diagnostic B_dData_dList.t_List }
and t_CheckTarget = C_CheckTarget_TargetEntry of (string) | C_CheckTarget_TargetModules of (string B_dData_dList.t_List)
and t_GenMeta = { f_GenMeta_genMetaId : int; f_GenMeta_genMetaName : string; f_GenMeta_genMetaKind : Core_dTerm.t_Term }
and t_AuxCache = { f_AuxCache_auxCacheKey : string; f_AuxCache_auxCacheDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_AuxCache_auxCacheStart : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2; f_AuxCache_auxCacheDepCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_AuxCache_auxCacheCleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List }
and t_DtIncrSetup = { f_DtIncrSetup_dsStartEc : Elab_dTypes.t_Ec; f_DtIncrSetup_dsStartGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_DtIncrSetup_dsTermRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List; f_DtIncrSetup_dsPrepared : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List; f_DtIncrSetup_dsDepCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_DtIncrSetup_dsCleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_DtIncrSetup_dsNext : t_AuxCache B_dData_dMaybe.t_Maybe }

# 82 "Vuna/Compiler/Driver/Dt.vuna"
let v_targetSubject = (fun (mc0 : t_CheckTarget) -> (match mc0 with
  | C_CheckTarget_TargetModules (dtb__0) -> ((B_dData_dString.v_join "\n") dtb__0)
  | C_CheckTarget_TargetEntry (dtb__1) -> dtb__1
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Driver/Dt.vuna"
let v_targetSubjectKind = (fun (mc0 : t_CheckTarget) -> (match mc0 with
  | C_CheckTarget_TargetModules (dtb__2) -> "check-lib"
  | C_CheckTarget_TargetEntry (dtb__3) -> "check"
  | _ -> failwith "DT: impossible branch"
))

# 95 "Vuna/Compiler/Driver/Dt.vuna"
let v_instSymsOf = (fun (program : Elab_dTypes.t_DtProgram) -> ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Elab_dTypes.v_dtProgInsts program)))

# 100 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtProjectDecls = (fun (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> ((Loader_dModules.v_moduleTopoDecls (B_dData_dTuple_dOps.v_firstOf parts)) (B_dData_dTuple_dOps.v_secondOf parts)))

# 129 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadParts = (fun (dtb_u_u9 : string) (dtb_u_u10 : string) (dtb_u_u11 : string) (dtb_u_u16 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u17 : t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u22 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u25 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u22) in (let dtb_u_u31 = Obj.obj ((match dtb_u_u17 with
  | C_CheckTarget_TargetEntry (dtb_u_u33) -> (((Loader_dFlatten.v_loadProject dtb_u_u9) dtb_u_u16) dtb_u_u33)
  | C_CheckTarget_TargetModules (dtb_u_u34) -> (((Loader_dFlatten.v_loadProjectModules dtb_u_u9) dtb_u_u16) dtb_u_u34)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u35 = (dtb_u_u31 dtb_u_u22) in (match dtb_u_u35 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u36) -> (let dtb_u_u38 = (Base_dDiag.C_Check_ErrC (dtb_u_u36)) in dtb_u_u38)
  | Base_dDiag.C_Check_OkC (dtb_u_u40) -> (let dtb_u_u48 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u22) in (let dtb_u_u50 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u16)) dtb_u_u40) in dtb_u_u50))
  | _ -> failwith "DT: impossible branch"
))))))))

# 129 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) _u_ueffTok -> (let dtb_u_u25 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u31 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u33) -> (((Loader_dFlatten.v_loadProject nFs) ctx) dtb_u_u33)
  | C_CheckTarget_TargetModules (dtb_u_u34) -> (((Loader_dFlatten.v_loadProjectModules nFs) ctx) dtb_u_u34)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u35 = (dtb_u_u31 _u_ueffTok) in (match dtb_u_u35 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u36) -> (let dtb_u_u38 = (Base_dDiag.C_Check_ErrC (dtb_u_u36)) in dtb_u_u38)
  | Base_dDiag.C_Check_OkC (dtb_u_u40) -> (let dtb_u_u48 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u50 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u40) in dtb_u_u50))
  | _ -> failwith "DT: impossible branch"
)))))

# 236 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealSpan = { Base_dSource.f_Span_spanFile = "<seal>"; Base_dSource.f_Span_spanStartLine = 1; Base_dSource.f_Span_spanStartCol = 1; Base_dSource.f_Span_spanEndLine = 1; Base_dSource.f_Span_spanEndCol = 1; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }

# 239 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_opaqueSigType = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__14, dtb__15) -> (match dtb__14 with
  | Frontend_dAst.C_Decl_DSig (dtb__16, dtb__17, dtb__18, dtb__19) -> (if (dtb__16 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__18)) else ((v_opaqueSigType mc0) dtb__15))
  | _ -> ((v_opaqueSigType mc0) dtb__15)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 227 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealDeclOf = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (name : string) -> (let ty = (match ((v_opaqueSigType name) decls) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__20) -> dtb__20
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar ("Type", (Frontend_dAst.v_detachedNodeRef v_sealSpan)))
  | _ -> failwith "DT: impossible branch"
) in (Frontend_dAst.C_Decl_DAxiom (("vuna_seal_" ^ name), ty, (Frontend_dAst.v_detachedNodeRef v_sealSpan)))))

# 216 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_sealAbstractAfter = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__21, dtb__22) -> (match dtb__21 with
  | Frontend_dAst.C_Decl_DFun (dtb__23, dtb__24, dtb__25, dtb__26) -> (if ((B_dData_dList.v_memName dtb__23) mc1) then (B_dData_dList.C_List__x58__x58_ (dtb__21, (B_dData_dList.C_List__x58__x58_ (((v_sealDeclOf (B_dData_dList.C_List__x58__x58_ (dtb__21, dtb__22))) dtb__23), ((v_sealAbstractAfter dtb__22) mc1))))) else (B_dData_dList.C_List__x58__x58_ (dtb__21, ((v_sealAbstractAfter dtb__22) mc1))))
  | _ -> (B_dData_dList.C_List__x58__x58_ (dtb__21, ((v_sealAbstractAfter dtb__22) mc1)))
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 206 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealModule = (fun (m : Loader_dModules.t_Module) -> (let decls = (Loader_dModules.v_moduleDeclsOf m) in (let names = (Loader_dModules.v_moduleOpaqueOf m) in (let abstracts = ((B_dData_dList.v_map Loader_dFlatten.v_opaqueBaseName) ((B_dData_dList.v_filter Loader_dFlatten.v_isAbstractOpaqueName) names)) in (let opaques = ((B_dData_dList.v_map Loader_dFlatten.v_opaqueBaseName) ((B_dData_dList.v_filter (fun (n : string) -> (B_dData_dBool.v_not (Loader_dFlatten.v_isAbstractOpaqueName n)))) names)) in (let body = ((v_sealAbstractAfter decls) abstracts) in ((B_dData_dList.v_append body) ((B_dData_dList.v_map (v_sealDeclOf decls)) opaques))))))))

# 202 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealOpaqueDecls = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) (Loader_dModules.v_moduleTopoOrder modules))) entryDecls))

# 275 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSourceHasModuleHeader = (fun (path : string) (text : string) -> (match ((Frontend_dParser.v_parseSource path) text) with
  | Base_dDiag.C_Check_ErrC (dtb__27) -> false
  | Base_dDiag.C_Check_OkC (dtb__28) -> (let nd_uscrut4 = dtb__28 in (match nd_uscrut4 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb__29; Frontend_dAst.f_SourceFile_sourceFileImports = dtb__30; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb__31; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb__32; Frontend_dAst.f_SourceFile_sourceFileExports = dtb__33; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb__34; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb__35 } -> (match dtb__29 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__36) -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 268 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFileHasModuleHeader = (fun (dtb_u_u94 : string) (dtb_u_u95 : string) (dtb_u_u96 : string) (dtb_u_u101 : string) -> (Obj.repr ((fun (dtb_u_u106 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u109 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u94) dtb_u_u101) dtb_u_u106) in (let dtb_u_u111 = ((v_dtSourceHasModuleHeader dtb_u_u101) dtb_u_u109) in dtb_u_u111))))))

# 268 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFileHasModuleHeader_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (path : string) _u_ueffTok -> (let dtb_u_u109 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u111 = ((v_dtSourceHasModuleHeader path) dtb_u_u109) in dtb_u_u111)))

# 297 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalFile = (fun (dtb_u_u113 : string) (dtb_u_u114 : string) (dtb_u_u115 : string) (dtb_u_u120 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u121 : string) -> (Obj.repr ((fun (dtb_u_u126 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u129 = ((((((v_dtLoadParts_u_udirect dtb_u_u113) dtb_u_u114) dtb_u_u115) dtb_u_u120) (C_CheckTarget_TargetEntry (dtb_u_u121))) dtb_u_u126) in (let dtb_u_u131 = (match dtb_u_u129 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u133) -> (Base_dDiag.C_Check_ErrC (dtb_u_u133))
  | Base_dDiag.C_Check_OkC (dtb_u_u134) -> (match dtb_u_u134 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u135; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u136; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u137 } -> (let dtb_u_u138 = ((v_sealOpaqueDecls dtb_u_u137) dtb_u_u136) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u138)) Driver_dDt_dInterp.v_evalDtMain))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u131))))))

# 297 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u129 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u131 = (match dtb_u_u129 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u133) -> (Base_dDiag.C_Check_ErrC (dtb_u_u133))
  | Base_dDiag.C_Check_OkC (dtb_u_u134) -> (match dtb_u_u134 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u135; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u136; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u137 } -> (let dtb_u_u138 = ((v_sealOpaqueDecls dtb_u_u137) dtb_u_u136) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u138)) Driver_dDt_dInterp.v_evalDtMain))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u131)))

# 386 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_missingDepModules = (fun (mc0 : string) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__46, dtb__47) -> (if (if ((Loader_dModules.v_modulePackageOf dtb__46) <> mc0) then (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb__46)) mc2)) false) else false) then (B_dData_dList.C_List__x58__x58_ ((Loader_dModules.v_moduleNameOf dtb__46), (((v_missingDepModules mc0) dtb__47) mc2))) else (((v_missingDepModules mc0) dtb__47) mc2))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 627 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_allocMetas = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Elab_dTypes.t_Ec) (mc2 : int B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__48, dtb__49) -> (match ((Elab_dTypes.v_newMeta mc0) mc1) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__50; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__51 } -> (match (((v_allocMetas mc0) dtb__51) dtb__49) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__52; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__53 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__50, dtb__52)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__53 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 635 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_buildPi = (fun (mc0 : Core_dTerm.t_Term B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__54, dtb__55) -> (Core_dTerm.C_Term_TPi ("_", false, Core_dTerm.C_Rig_RigOmega, dtb__54, ((v_buildPi dtb__55) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 614 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_allocTelescopes = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Elab_dTypes.t_Ec) (mc2 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__56, dtb__57) -> (match dtb__56 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__58; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__59 } -> (match (((v_allocMetas mc0) mc1) ((B_dData_dList.v_range 0) dtb__59)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__60; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__61 } -> (match (((v_allocMetas mc0) dtb__61) ((B_dData_dList.v_range 0) 1)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__62; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__63 } -> (let nd_uscrut18 = dtb__62 in (match nd_uscrut18 with
  | B_dData_dList.C_List__x58__x58_ (dtb__64, dtb__65) -> (match dtb__65 with
  | B_dData_dList.C_List_Nil -> (match (((v_allocTelescopes mc0) dtb__63) dtb__57) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__66; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__67 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__58; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_buildPi dtb__60) dtb__64) }, dtb__66)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__67 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__63 }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__63 }
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 649 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findDtDef = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__68, dtb__69) -> (if ((Elab_dTypes.v_dtDefName dtb__68) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__68)) else ((v_findDtDef mc0) dtb__69))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 712 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_pickFreshName = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : int B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__70, dtb__71) -> (let cand = (if (dtb__70 = 0) then mc0 else (String.concat "" [mc0; "_"; (string_of_int dtb__70)])) in (if ((B_dData_dList.v_memName cand) mc1) then (((v_pickFreshName mc0) mc1) dtb__71) else cand))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 709 "Vuna/Compiler/Driver/Dt.vuna"
let v_freshMetaName = (fun (base : string) (taken : string B_dData_dList.t_List) -> (((v_pickFreshName base) taken) (B_dData_dList.C_List__x58__x58_ (0, ((B_dData_dList.v_range 1) 64)))))

# 721 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_substGenMetas = (fun (mc0 : Core_dTerm.t_Term) (mc1 : t_GenMeta B_dData_dList.t_List) (mc2 : int) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__72, dtb__73) -> ((((v_substGenMetas ((((Core_dTerm.v_substMetaVar (dtb__72).f_GenMeta_genMetaId) (dtb__72).f_GenMeta_genMetaName) ((mc2 + 1) - mc3)) mc0)) dtb__73) (mc2 + 1)) mc3)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 726 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_wrapGenMetas = (fun (mc0 : t_GenMeta B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__74, dtb__75) -> (Core_dTerm.C_Term_TPi ((dtb__74).f_GenMeta_genMetaName, true, Core_dTerm.C_Rig_RigOmega, (dtb__74).f_GenMeta_genMetaKind, ((v_wrapGenMetas dtb__75) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 733 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_kindArrows = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__76, dtb__77) -> (Core_dTerm.C_Term_TPi ("_", false, Core_dTerm.C_Rig_RigOmega, (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)), (v_kindArrows dtb__77)))
  | B_dData_dList.C_List_Nil -> (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero))
  | _ -> failwith "DT: impossible branch"
))

# 730 "Vuna/Compiler/Driver/Dt.vuna"
let v_kindOfArity = (fun (k : int) -> (v_kindArrows ((B_dData_dList.v_range 0) k)))

# 738 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_metaIdsOf = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TIf (dtb__78, dtb__79, dtb__80) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__78)) ((B_dData_dList.v_append (v_metaIdsOf dtb__79)) (v_metaIdsOf dtb__80)))
  | Core_dTerm.C_Term_TCase (dtb__81, dtb__82) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__81)) ((B_dData_dList.v_concatMap v_metaIdsOfAlt) dtb__82))
  | Core_dTerm.C_Term_TCon (dtb__83, dtb__84) -> (v_metaIdsOfArgs dtb__84)
  | Core_dTerm.C_Term_TApp (dtb__85, dtb__86, dtb__87) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__85)) (v_metaIdsOf dtb__86))
  | Core_dTerm.C_Term_TLam (dtb__88, dtb__89, dtb__90, dtb__91, dtb__92) -> (let tys = (let nd_uscrut6 = dtb__90 in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__93) -> (match dtb__93 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__94; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__95; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__96 } -> ((B_dData_dList.v_append (v_metaIdsOfMaybe dtb__95)) (v_metaIdsOfMaybe dtb__96))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)) in ((B_dData_dList.v_append tys) (v_metaIdsOf dtb__92)))
  | Core_dTerm.C_Term_TPi (dtb__97, dtb__98, dtb__99, dtb__100, dtb__101) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__100)) (v_metaIdsOf dtb__101))
  | Core_dTerm.C_Term_TMeta (dtb__102) -> (B_dData_dList.C_List__x58__x58_ (dtb__102, B_dData_dList.C_List_Nil))
  | _ -> B_dData_dList.C_List_Nil
))
# 754 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfMaybe = (fun (mc0 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__103) -> (v_metaIdsOf dtb__103)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 758 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfArgs = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__104, dtb__105) -> (match dtb__104 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__106; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__107 } -> ((B_dData_dList.v_append (v_metaIdsOf dtb__106)) (v_metaIdsOfArgs dtb__105))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 762 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfAlt = (fun (mc0 : Core_dTerm.t_CaseAlt) -> (match mc0 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__108; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__109; Core_dTerm.f_CaseAlt_caseAltBody = dtb__110 } -> (v_metaIdsOf dtb__110)
  | _ -> failwith "DT: impossible branch"
))

# 765 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_dedupInts = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__111, dtb__112) -> (if ((Elab_dMeta.v_memMetaId dtb__111) dtb__112) then (v_dedupInts dtb__112) else (B_dData_dList.C_List__x58__x58_ (dtb__111, (v_dedupInts dtb__112))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 802 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_headIsMeta = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TMeta (dtb__113) -> (mc0 = dtb__113)
  | Core_dTerm.C_Term_TApp (dtb__114, dtb__115, dtb__116) -> ((v_headIsMeta mc0) dtb__114)
  | _ -> false
))

# 807 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_spineLen = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__117, dtb__118, dtb__119) -> (1 + (v_spineLen dtb__117))
  | _ -> 0
))

# 799 "Vuna/Compiler/Driver/Dt.vuna"
let v_applyArity = (fun (m : int) (t : Core_dTerm.t_Term) -> (if ((v_headIsMeta m) t) then (v_spineLen t) else 0))

# 811 "Vuna/Compiler/Driver/Dt.vuna"
let v_imax = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 770 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_maxMetaArity = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TIf (dtb__120, dtb__121, dtb__122) -> ((v_imax ((v_maxMetaArity mc0) dtb__120)) ((v_imax ((v_maxMetaArity mc0) dtb__121)) ((v_maxMetaArity mc0) dtb__122)))
  | Core_dTerm.C_Term_TCase (dtb__123, dtb__124) -> ((v_imax ((v_maxMetaArity mc0) dtb__123)) ((v_maxMetaArityAlts mc0) dtb__124))
  | Core_dTerm.C_Term_TCon (dtb__125, dtb__126) -> ((v_maxMetaArityArgs mc0) dtb__126)
  | Core_dTerm.C_Term_TLam (dtb__127, dtb__128, dtb__129, dtb__130, dtb__131) -> (let tys = (let nd_uscrut7 = dtb__129 in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__132) -> (match dtb__132 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__133; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__134; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__135 } -> ((v_imax ((v_maxMetaArityMaybe mc0) dtb__134)) ((v_maxMetaArityMaybe mc0) dtb__135))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
)) in ((v_imax tys) ((v_maxMetaArity mc0) dtb__131)))
  | Core_dTerm.C_Term_TPi (dtb__136, dtb__137, dtb__138, dtb__139, dtb__140) -> ((v_imax ((v_maxMetaArity mc0) dtb__139)) ((v_maxMetaArity mc0) dtb__140))
  | Core_dTerm.C_Term_TApp (dtb__141, dtb__142, dtb__143) -> ((v_imax ((v_applyArity mc0) (Core_dTerm.C_Term_TApp (dtb__141, dtb__142, dtb__143)))) ((v_imax ((v_maxMetaArity mc0) dtb__141)) ((v_maxMetaArity mc0) dtb__142)))
  | _ -> 0
))
# 787 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityMaybe = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__144) -> ((v_maxMetaArity mc0) dtb__144)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))
# 791 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityArgs = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__145, dtb__146) -> (match dtb__145 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__147; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__148 } -> ((v_imax ((v_maxMetaArity mc0) dtb__147)) ((v_maxMetaArityArgs mc0) dtb__146))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 795 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityAlts = (fun (mc0 : int) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__149, dtb__150) -> ((v_imax ((v_maxMetaArity mc0) (Core_dTerm.v_caseAltBody dtb__149))) ((v_maxMetaArityAlts mc0) dtb__150))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 701 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_buildGenMetas = (fun (mc0 : int B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : int) (mc3 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__151, dtb__152) -> (let name = ((v_freshMetaName ("t" ^ (string_of_int mc2))) mc1) in (let kind = (v_kindOfArity ((v_maxMetaArity dtb__151) mc3)) in (B_dData_dList.C_List__x58__x58_ ({ f_GenMeta_genMetaId = dtb__151; f_GenMeta_genMetaName = name; f_GenMeta_genMetaKind = kind }, ((((v_buildGenMetas dtb__152) (B_dData_dList.C_List__x58__x58_ (name, mc1))) (mc2 + 1)) mc3)))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 814 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_listLen = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__153, dtb__154) -> (1 + (v_listLen dtb__154))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 606 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findArity = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__155, dtb__156) -> (match dtb__155 with
  | Frontend_dAst.C_Decl_DFun (dtb__157, dtb__158, dtb__159, dtb__160) -> (if (dtb__157 = mc0) then (B_dData_dMaybe.C_Maybe_Just ((v_listLen dtb__158))) else ((v_findArity mc0) dtb__156))
  | _ -> ((v_findArity mc0) dtb__156)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 598 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_aritiesOf = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__161, dtb__162) -> (match ((v_findArity dtb__161) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err (String.concat "" ["\232\135\170\229\138\168\231\173\190\229\144\141\239\188\154\230\137\190\228\184\141\229\136\176\229\174\154\228\185\137 "; dtb__161; "\239\188\136\233\156\128\232\166\129 DFun\239\188\137"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__163) -> ((Base_dCommon.v_bind ((v_aritiesOf dtb__162) mc1)) (fun (more : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__161; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__163 }, more))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 685 "Vuna/Compiler/Driver/Dt.vuna"
let v_generalizeSignature = (fun (ty : Core_dTerm.t_Term) (taken : string B_dData_dList.t_List) -> (let metas = (v_dedupInts (v_metaIdsOf ty)) in (if ((B_dData_dList.v_length metas) = 0) then (Base_dDiag.C_Check_OkC ((Core_dTerm.v_showTypeSig ty))) else (if ((B_dData_dList.v_length metas) > 8) then (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\231\154\132\231\177\187\229\158\139\229\143\130\230\149\176\232\182\133\232\191\135 8 \228\184\170\239\188\140\232\175\183\229\133\136\229\134\153\231\177\187\229\158\139\231\173\190\229\144\141") else (let entries = ((((v_buildGenMetas metas) taken) 0) ty) in (let total = (v_listLen entries) in (let body = ((((v_substGenMetas ty) entries) 0) total) in (let sigText = (Core_dTerm.v_showTypeSig ((v_wrapGenMetas entries) body)) in (if ((B_dData_dString.v_contains "?") sigText) then (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\231\154\132\231\187\147\230\158\156\228\187\141\229\144\171\230\156\170\232\167\163\229\133\131\229\143\152\233\135\143\239\188\140\232\175\183\229\133\136\229\134\153\231\177\187\229\158\139\231\173\190\229\144\141") else (Base_dDiag.C_Check_OkC (sigText)))))))))))

# 639 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_inferEachType = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Elab_dTypes.t_DtProgram) (mc2 : Elab_dTypes.t_Ec) (mc3 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__164, dtb__165) -> (match ((v_findDtDef dtb__164) (Elab_dTypes.v_dtProgDefs mc1)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err ("\232\135\170\229\138\168\231\173\190\229\144\141\239\188\154\231\178\190\229\140\150\231\187\147\230\158\156\233\135\140\230\137\190\228\184\141\229\136\176\229\174\154\228\185\137 " ^ dtb__164))
  | B_dData_dMaybe.C_Maybe_Just (dtb__166) -> ((Base_dCommon.v_bind ((v_generalizeSignature (((Elab_dMeta.v_zonkTerm mc2) 0) (Elab_dTypes.v_dtDefType dtb__166))) mc3)) (fun (sigText : string) -> ((Base_dCommon.v_bind ((((v_inferEachType dtb__165) mc1) mc2) mc3)) (fun (more : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__164; B_dData_dTuple.f_Tuple2_t2_u1 = sigText }, more))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 847 "Vuna/Compiler/Driver/Dt.vuna"
let v_replExprName = "vuna_repl_expr"

# 851 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitReplExpr = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let nd_uscrut1 = (B_dData_dList.v_reverse decls) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__167, dtb__168) -> (match dtb__167 with
  | Frontend_dAst.C_Decl_DFun (dtb__169, dtb__170, dtb__171, dtb__172) -> (if (dtb__169 = v_replExprName) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse dtb__168); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__171 })) else (Base_dDiag.v_icInternal "REPL expression definition is not last"))
  | _ -> (Base_dDiag.v_icInternal "REPL expression was not parsed as a definition")
)
  | _ -> (Base_dDiag.v_icInternal "REPL expression was not parsed as a definition")
)))

# 871 "Vuna/Compiler/Driver/Dt.vuna"
let v_cachedNamesOne = (fun (cp : Driver_dCache.t_CachedProgram) -> ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) (Driver_dCache.v_cachedDatas cp))) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_map Elab_dTypes.v_dtCtorName) (Elab_dTypes.v_dtDataCtors d)))) (Driver_dCache.v_cachedDatas cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Driver_dCache.v_cachedDefs cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (Driver_dCache.v_cachedGlobals cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Driver_dCache.v_cachedInsts cp))) ((B_dData_dList.v_map Elab_dTypes.v_dtClassName) (Driver_dCache.v_cachedClasses cp))))))))

# 868 "Vuna/Compiler/Driver/Dt.vuna"
let v_cachedNamesOf = (fun (progs : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap v_cachedNamesOne) progs))

# 878 "Vuna/Compiler/Driver/Dt.vuna"
let v_resolvedParts = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__173; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__174; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__175 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__174; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__175 }
  | _ -> failwith "DT: impossible branch"
))

# 654 "Vuna/Compiler/Driver/Dt.vuna"
let v_loadReplDecls = (fun (dtb_u_u353 : string) (dtb_u_u354 : string) (dtb_u_u355 : string) (dtb_u_u360 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u361 : string) -> (Obj.repr ((fun (dtb_u_u366 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u369 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect dtb_u_u353) dtb_u_u360) "<repl>") dtb_u_u361) dtb_u_u366) in (let dtb_u_u371 = (match dtb_u_u369 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u373) -> (Base_dDiag.C_Check_ErrC (dtb_u_u373))
  | Base_dDiag.C_Check_OkC (dtb_u_u374) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u360)) dtb_u_u374) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u375) -> (Base_dDiag.C_Check_ErrC (dtb_u_u375))
  | Base_dDiag.C_Check_OkC (dtb_u_u376) -> (Base_dDiag.C_Check_OkC ((v_dtProjectDecls (v_resolvedParts dtb_u_u376))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u371))))))

# 654 "Vuna/Compiler/Driver/Dt.vuna"
let v_loadReplDecls_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (source : string) _u_ueffTok -> (let dtb_u_u369 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect nFs) ctx) "<repl>") source) _u_ueffTok) in (let dtb_u_u371 = (match dtb_u_u369 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u373) -> (Base_dDiag.C_Check_ErrC (dtb_u_u373))
  | Base_dDiag.C_Check_OkC (dtb_u_u374) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u374) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u375) -> (Base_dDiag.C_Check_ErrC (dtb_u_u375))
  | Base_dDiag.C_Check_OkC (dtb_u_u376) -> (Base_dDiag.C_Check_OkC ((v_dtProjectDecls (v_resolvedParts dtb_u_u376))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u371)))

# 565 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtInferDefTypes = (fun (dtb_u_u377 : string) (dtb_u_u378 : string) (dtb_u_u379 : string) (dtb_u_u384 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u385 : string) (dtb_u_u386 : string B_dData_dList.t_List) (dtb_u_u387 : string) -> (if ((B_dData_dList.v_length dtb_u_u386) = 0) then (let dtb_u_u389 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u390 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u389)))) else (let dtb_u_u391 = ((Frontend_dParser.v_parseSource "<repl>") dtb_u_u387) in (match dtb_u_u391 with
  | Base_dDiag.C_Check_OkC (dtb_u_u392) -> (match dtb_u_u392 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u393; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u394; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u395; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u396; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u397; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u398; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u399 } -> (match dtb_u_u393 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u400) -> (let dtb_u_u402 = (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\228\184\141\230\148\175\230\140\129\230\168\161\229\157\151\230\150\135\228\187\182") in (Obj.repr ((fun (dtb_u_u403 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u402))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_aritiesOf dtb_u_u386) dtb_u_u396) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u404) -> (let dtb_u_u406 = (Base_dDiag.C_Check_ErrC (dtb_u_u404)) in (Obj.repr ((fun (dtb_u_u407 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u406))))
  | Base_dDiag.C_Check_OkC (dtb_u_u408) -> (match (((v_allocTelescopes Elab_dTypes.v_emptyCtx) Elab_dTypes.v_ecEmpty) dtb_u_u408) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u409; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u410 } -> (let dtb_u_u411 = ((B_dData_dList.v_append dtb_u_u409) Elab_dPrelude.v_preludeGlobals) in (Obj.repr ((fun (dtb_u_u416 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u419 = ((((((v_loadReplDecls_u_udirect dtb_u_u377) dtb_u_u378) dtb_u_u379) dtb_u_u384) (String.concat "" [dtb_u_u385; "\n"; dtb_u_u387; "\n"])) dtb_u_u416) in (let dtb_u_u421 = (match dtb_u_u419 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u423) -> (Base_dDiag.C_Check_ErrC (dtb_u_u423))
  | Base_dDiag.C_Check_OkC (dtb_u_u424) -> (match (((Elab_dDriver.v_elabProgramFullWith dtb_u_u410) dtb_u_u411) dtb_u_u424) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u425) -> (Base_dDiag.C_Check_ErrC (dtb_u_u425))
  | Base_dDiag.C_Check_OkC (dtb_u_u426) -> (let dtb_u_u427 = (Frontend_dAst.v_topNames dtb_u_u424) in (match (Elab_dDriver.v_ecOfProgram dtb_u_u426) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u428; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u429 } -> ((((v_inferEachType dtb_u_u386) dtb_u_u426) dtb_u_u428) dtb_u_u427)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u421))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u430) -> (let dtb_u_u432 = (Base_dDiag.C_Check_ErrC (dtb_u_u430)) in (Obj.repr ((fun (dtb_u_u433 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u432))))
  | _ -> failwith "DT: impossible branch"
))))

# 565 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtInferDefTypes_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (targets : string B_dData_dList.t_List) (defSource : string) _u_ueffTok -> (if ((B_dData_dList.v_length targets) = 0) then (let dtb_u_u389 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u389) else (let dtb_u_u391 = ((Frontend_dParser.v_parseSource "<repl>") defSource) in (match dtb_u_u391 with
  | Base_dDiag.C_Check_OkC (dtb_u_u392) -> (match dtb_u_u392 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u393; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u394; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u395; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u396; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u397; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u398; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u399 } -> (match dtb_u_u393 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u400) -> (let dtb_u_u402 = (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\228\184\141\230\148\175\230\140\129\230\168\161\229\157\151\230\150\135\228\187\182") in dtb_u_u402)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_aritiesOf targets) dtb_u_u396) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u404) -> (let dtb_u_u406 = (Base_dDiag.C_Check_ErrC (dtb_u_u404)) in dtb_u_u406)
  | Base_dDiag.C_Check_OkC (dtb_u_u408) -> (match (((v_allocTelescopes Elab_dTypes.v_emptyCtx) Elab_dTypes.v_ecEmpty) dtb_u_u408) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u409; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u410 } -> (let dtb_u_u411 = ((B_dData_dList.v_append dtb_u_u409) Elab_dPrelude.v_preludeGlobals) in (let dtb_u_u419 = ((((((v_loadReplDecls_u_udirect nFs) nEnv) nProcess) ctx) (String.concat "" [program; "\n"; defSource; "\n"])) _u_ueffTok) in (let dtb_u_u421 = (match dtb_u_u419 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u423) -> (Base_dDiag.C_Check_ErrC (dtb_u_u423))
  | Base_dDiag.C_Check_OkC (dtb_u_u424) -> (match (((Elab_dDriver.v_elabProgramFullWith dtb_u_u410) dtb_u_u411) dtb_u_u424) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u425) -> (Base_dDiag.C_Check_ErrC (dtb_u_u425))
  | Base_dDiag.C_Check_OkC (dtb_u_u426) -> (let dtb_u_u427 = (Frontend_dAst.v_topNames dtb_u_u424) in (match (Elab_dDriver.v_ecOfProgram dtb_u_u426) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u428; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u429 } -> ((((v_inferEachType targets) dtb_u_u426) dtb_u_u428) dtb_u_u427)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u421)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u430) -> (let dtb_u_u432 = (Base_dDiag.C_Check_ErrC (dtb_u_u430)) in dtb_u_u432)
  | _ -> failwith "DT: impossible branch"
))))

# 668 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtBindingTypes = (fun (dtb_u_u434 : string) (dtb_u_u435 : string) (dtb_u_u436 : string) (dtb_u_u441 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u442 : string) -> (Obj.repr ((fun (dtb_u_u447 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u450 = ((((((v_loadReplDecls_u_udirect dtb_u_u434) dtb_u_u435) dtb_u_u436) dtb_u_u441) dtb_u_u442) dtb_u_u447) in (let dtb_u_u452 = (match dtb_u_u450 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u454) -> (Base_dDiag.C_Check_ErrC (dtb_u_u454))
  | Base_dDiag.C_Check_OkC (dtb_u_u455) -> (match (Elab_dDriver.v_elabProgramFull dtb_u_u455) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u456) -> (Base_dDiag.C_Check_ErrC (dtb_u_u456))
  | Base_dDiag.C_Check_OkC (dtb_u_u457) -> (match (Elab_dDriver.v_ecOfProgram dtb_u_u457) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u458; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u459 } -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_map (fun (dtb_u_u460 : Elab_dTypes.t_DtDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName dtb_u_u460); B_dData_dTuple.f_Tuple2_t2_u1 = (Core_dTerm.v_showTypeSig (((Elab_dMeta.v_zonkTerm dtb_u_u458) 0) (Elab_dTypes.v_dtDefType dtb_u_u460))) })) (Elab_dTypes.v_dtProgDefs dtb_u_u457))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u452))))))

# 668 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtBindingTypes_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) _u_ueffTok -> (let dtb_u_u450 = ((((((v_loadReplDecls_u_udirect nFs) nEnv) nProcess) ctx) program) _u_ueffTok) in (let dtb_u_u452 = (match dtb_u_u450 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u454) -> (Base_dDiag.C_Check_ErrC (dtb_u_u454))
  | Base_dDiag.C_Check_OkC (dtb_u_u455) -> (match (Elab_dDriver.v_elabProgramFull dtb_u_u455) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u456) -> (Base_dDiag.C_Check_ErrC (dtb_u_u456))
  | Base_dDiag.C_Check_OkC (dtb_u_u457) -> (match (Elab_dDriver.v_ecOfProgram dtb_u_u457) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u458; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u459 } -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_map (fun (dtb_u_u460 : Elab_dTypes.t_DtDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName dtb_u_u460); B_dData_dTuple.f_Tuple2_t2_u1 = (Core_dTerm.v_showTypeSig (((Elab_dMeta.v_zonkTerm dtb_u_u458) 0) (Elab_dTypes.v_dtDefType dtb_u_u460))) })) (Elab_dTypes.v_dtProgDefs dtb_u_u457))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u452)))

# 819 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSource = (fun (dtb_u_u461 : string) (dtb_u_u462 : string) (dtb_u_u463 : string) (dtb_u_u468 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u469 : string) (dtb_u_u470 : string) -> (Obj.repr ((fun (dtb_u_u475 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u478 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u461) dtb_u_u468) dtb_u_u469) dtb_u_u470) dtb_u_u475) in (let dtb_u_u480 = (match dtb_u_u478 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u482) -> (Base_dDiag.C_Check_ErrC (dtb_u_u482))
  | Base_dDiag.C_Check_OkC (dtb_u_u483) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u468)) dtb_u_u483) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u484) -> (Base_dDiag.C_Check_ErrC (dtb_u_u484))
  | Base_dDiag.C_Check_OkC (dtb_u_u485) -> (Elab_dDriver.v_goalsOfProgram (v_dtProjectDecls (v_resolvedParts dtb_u_u485)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u480))))))

# 819 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u478 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u480 = (match dtb_u_u478 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u482) -> (Base_dDiag.C_Check_ErrC (dtb_u_u482))
  | Base_dDiag.C_Check_OkC (dtb_u_u483) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u483) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u484) -> (Base_dDiag.C_Check_ErrC (dtb_u_u484))
  | Base_dDiag.C_Check_OkC (dtb_u_u485) -> (Elab_dDriver.v_goalsOfProgram (v_dtProjectDecls (v_resolvedParts dtb_u_u485)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u480)))

# 833 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceTolerant = (fun (dtb_u_u486 : string) (dtb_u_u487 : string) (dtb_u_u488 : string) (dtb_u_u493 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u494 : string) (dtb_u_u495 : string) -> (Obj.repr ((fun (dtb_u_u500 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u503 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u486) dtb_u_u493) dtb_u_u494) dtb_u_u495) dtb_u_u500) in (let dtb_u_u505 = (match dtb_u_u503 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u507) -> (Base_dDiag.C_Check_ErrC (dtb_u_u507))
  | Base_dDiag.C_Check_OkC (dtb_u_u508) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u493)) dtb_u_u508) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u509) -> (Base_dDiag.C_Check_ErrC (dtb_u_u509))
  | Base_dDiag.C_Check_OkC (dtb_u_u510) -> (Elab_dDriver.v_goalsOfProgramTolerant (v_dtProjectDecls (v_resolvedParts dtb_u_u510)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u505))))))

# 833 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceTolerant_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u503 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u505 = (match dtb_u_u503 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u507) -> (Base_dDiag.C_Check_ErrC (dtb_u_u507))
  | Base_dDiag.C_Check_OkC (dtb_u_u508) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u508) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u509) -> (Base_dDiag.C_Check_ErrC (dtb_u_u509))
  | Base_dDiag.C_Check_OkC (dtb_u_u510) -> (Elab_dDriver.v_goalsOfProgramTolerant (v_dtProjectDecls (v_resolvedParts dtb_u_u510)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u505)))

# 882 "Vuna/Compiler/Driver/Dt.vuna"
let v_resolvedWarns = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__224; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__225; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__226 } -> dtb__224
  | _ -> failwith "DT: impossible branch"
))

# 104 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoad = (fun (dtb_u_u515 : string) (dtb_u_u516 : string) (dtb_u_u517 : string) (dtb_u_u522 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u523 : string) -> (let dtb_u_u524 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-start") else 0) in (Obj.repr ((fun (dtb_u_u529 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u532 = ((((Loader_dFlatten.v_loadProject_u_udirect dtb_u_u515) dtb_u_u522) dtb_u_u523) dtb_u_u529) in (let dtb_u_u534 = (match dtb_u_u532 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u536) -> (Base_dDiag.C_Check_ErrC (dtb_u_u536))
  | Base_dDiag.C_Check_OkC (dtb_u_u537) -> (let dtb_u_u538 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-modules-done") else 0) in (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u522)) dtb_u_u537) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u539) -> (Base_dDiag.C_Check_ErrC (dtb_u_u539))
  | Base_dDiag.C_Check_OkC (dtb_u_u540) -> (let dtb_u_u541 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "resolve-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtProjectDecls (v_resolvedParts dtb_u_u540)); B_dData_dTuple.f_Tuple2_t2_u1 = (v_resolvedWarns dtb_u_u540) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u534)))))))

# 104 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoad_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u524 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-start") else 0) in (let dtb_u_u532 = ((((Loader_dFlatten.v_loadProject_u_udirect nFs) ctx) entry) _u_ueffTok) in (let dtb_u_u534 = (match dtb_u_u532 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u536) -> (Base_dDiag.C_Check_ErrC (dtb_u_u536))
  | Base_dDiag.C_Check_OkC (dtb_u_u537) -> (let dtb_u_u538 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-modules-done") else 0) in (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u537) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u539) -> (Base_dDiag.C_Check_ErrC (dtb_u_u539))
  | Base_dDiag.C_Check_OkC (dtb_u_u540) -> (let dtb_u_u541 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "resolve-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtProjectDecls (v_resolvedParts dtb_u_u540)); B_dData_dTuple.f_Tuple2_t2_u1 = (v_resolvedWarns dtb_u_u540) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u534))))

# 886 "Vuna/Compiler/Driver/Dt.vuna"
let v_resolvedDecls = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__233; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__234; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__235 } -> dtb__234
  | _ -> failwith "DT: impossible branch"
))

# 890 "Vuna/Compiler/Driver/Dt.vuna"
let v_resolvedModules = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__236; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__237; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__238 } -> dtb__238
  | _ -> failwith "DT: impossible branch"
))

# 321 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramFull = (fun (dtb_u_u550 : string) (dtb_u_u551 : string) (dtb_u_u552 : string) (dtb_u_u557 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u558 : string) (dtb_u_u559 : string) -> (Obj.repr ((fun (dtb_u_u564 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u567 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect dtb_u_u550) dtb_u_u557) "<repl>") (String.concat "" [dtb_u_u558; "\n"; v_replExprName; " = "; dtb_u_u559; "\n"])) dtb_u_u564) in (let dtb_u_u569 = (match dtb_u_u567 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u571) -> (Base_dDiag.C_Check_ErrC (dtb_u_u571))
  | Base_dDiag.C_Check_OkC (dtb_u_u572) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u557)) dtb_u_u572) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u573) -> (Base_dDiag.C_Check_ErrC (dtb_u_u573))
  | Base_dDiag.C_Check_OkC (dtb_u_u574) -> (match (v_splitReplExpr ((v_sealOpaqueDecls (v_resolvedModules dtb_u_u574)) (v_resolvedDecls dtb_u_u574))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u575) -> (Base_dDiag.C_Check_ErrC (dtb_u_u575))
  | Base_dDiag.C_Check_OkC (dtb_u_u576) -> (match (Elab_dDriver.v_elabProgramFull (B_dData_dTuple_dOps.v_firstOf dtb_u_u576)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u577) -> (Base_dDiag.C_Check_ErrC (dtb_u_u577))
  | Base_dDiag.C_Check_OkC (dtb_u_u578) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u578; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u576) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u569))))))

# 321 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u567 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect nFs) ctx) "<repl>") (String.concat "" [program; "\n"; v_replExprName; " = "; exprSource; "\n"])) _u_ueffTok) in (let dtb_u_u569 = (match dtb_u_u567 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u571) -> (Base_dDiag.C_Check_ErrC (dtb_u_u571))
  | Base_dDiag.C_Check_OkC (dtb_u_u572) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u572) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u573) -> (Base_dDiag.C_Check_ErrC (dtb_u_u573))
  | Base_dDiag.C_Check_OkC (dtb_u_u574) -> (match (v_splitReplExpr ((v_sealOpaqueDecls (v_resolvedModules dtb_u_u574)) (v_resolvedDecls dtb_u_u574))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u575) -> (Base_dDiag.C_Check_ErrC (dtb_u_u575))
  | Base_dDiag.C_Check_OkC (dtb_u_u576) -> (match (Elab_dDriver.v_elabProgramFull (B_dData_dTuple_dOps.v_firstOf dtb_u_u576)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u577) -> (Base_dDiag.C_Check_ErrC (dtb_u_u577))
  | Base_dDiag.C_Check_OkC (dtb_u_u578) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u578; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u576) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u569)))

# 340 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExpr = (fun (dtb_u_u579 : string) (dtb_u_u580 : string) (dtb_u_u581 : string) (dtb_u_u586 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u587 : string) (dtb_u_u588 : string) -> (Obj.repr ((fun (dtb_u_u593 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u596 = (((((((v_replProgramFull_u_udirect dtb_u_u579) dtb_u_u580) dtb_u_u581) dtb_u_u586) dtb_u_u587) dtb_u_u588) dtb_u_u593) in (let dtb_u_u598 = (match dtb_u_u596 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u600) -> (Base_dDiag.C_Check_ErrC (dtb_u_u600))
  | Base_dDiag.C_Check_OkC (dtb_u_u601) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u601)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u601))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u598))))))

# 340 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExpr_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u596 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u598 = (match dtb_u_u596 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u600) -> (Base_dDiag.C_Check_ErrC (dtb_u_u600))
  | Base_dDiag.C_Check_OkC (dtb_u_u601) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u601)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u601))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u598)))

# 353 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfo = (fun (dtb_u_u602 : string) (dtb_u_u603 : string) (dtb_u_u604 : string) (dtb_u_u609 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u610 : string) (dtb_u_u611 : string) -> (Obj.repr ((fun (dtb_u_u616 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u619 = (((((((v_replProgramFull_u_udirect dtb_u_u602) dtb_u_u603) dtb_u_u604) dtb_u_u609) dtb_u_u610) dtb_u_u611) dtb_u_u616) in (let dtb_u_u621 = (match dtb_u_u619 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u623) -> (Base_dDiag.C_Check_ErrC (dtb_u_u623))
  | Base_dDiag.C_Check_OkC (dtb_u_u624) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u624)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u624))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u621))))))

# 353 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfo_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u619 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u621 = (match dtb_u_u619 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u623) -> (Base_dDiag.C_Check_ErrC (dtb_u_u623))
  | Base_dDiag.C_Check_OkC (dtb_u_u624) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u624)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u624))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u621)))

# 365 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSource = (fun (dtb_u_u625 : string) (dtb_u_u626 : string) (dtb_u_u627 : string) (dtb_u_u632 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u633 : string) (dtb_u_u634 : string) -> (Obj.repr ((fun (dtb_u_u639 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u642 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u625) dtb_u_u632) dtb_u_u633) dtb_u_u634) dtb_u_u639) in (let dtb_u_u644 = (match dtb_u_u642 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u646) -> (Base_dDiag.C_Check_ErrC (dtb_u_u646))
  | Base_dDiag.C_Check_OkC (dtb_u_u647) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u632)) dtb_u_u647) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u648) -> (Base_dDiag.C_Check_ErrC (dtb_u_u648))
  | Base_dDiag.C_Check_OkC (dtb_u_u649) -> (match (Elab_dDriver.v_elabProgramFull ((v_sealOpaqueDecls (v_resolvedModules dtb_u_u649)) (v_resolvedDecls dtb_u_u649))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u650) -> (Base_dDiag.C_Check_ErrC (dtb_u_u650))
  | Base_dDiag.C_Check_OkC (dtb_u_u651) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append (v_resolvedWarns dtb_u_u649)) (Elab_dTypes.v_dtProgWarnings dtb_u_u651))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u644))))))

# 365 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u642 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u644 = (match dtb_u_u642 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u646) -> (Base_dDiag.C_Check_ErrC (dtb_u_u646))
  | Base_dDiag.C_Check_OkC (dtb_u_u647) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u647) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u648) -> (Base_dDiag.C_Check_ErrC (dtb_u_u648))
  | Base_dDiag.C_Check_OkC (dtb_u_u649) -> (match (Elab_dDriver.v_elabProgramFull ((v_sealOpaqueDecls (v_resolvedModules dtb_u_u649)) (v_resolvedDecls dtb_u_u649))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u650) -> (Base_dDiag.C_Check_ErrC (dtb_u_u650))
  | Base_dDiag.C_Check_OkC (dtb_u_u651) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append (v_resolvedWarns dtb_u_u649)) (Elab_dTypes.v_dtProgWarnings dtb_u_u651))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u644)))

# 957 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabFullWithPrepared = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (termRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Elab_dRecords.v_prepareDeclsWithRecords termRecords) ((Elab_dDriver.v_maybeAddHasFieldInstances startGlobals) decls))) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__265; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__266 } -> ((Base_dCommon.v_bind (Elab_dDerive.v_expandDerivings dtb__266)) (fun (ds2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((((Elab_dDriver.v_elabProgramGoWithAux startEc) startGlobals) dtb__265) (Driver_dOwner.v_terminationContext preparedAux)) ds2)))
  | _ -> failwith "DT: impossible branch"
))))

# 979 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxKeyOne = (fun (m : Driver_dIface.t_ModuleState) -> (String.concat "" [(Driver_dIface.v_msNameOf m); ":"; (Driver_dIface.v_msIfaceHashOf m)]))

# 982 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtAuxKey = (fun (pkg : string) (deps : Driver_dIface.t_ModuleState B_dData_dList.t_List) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (string_of_int (Driver_dIface.v_hashTextStrong (String.concat "" ["aux|"; pkg; "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) deps)); "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) clean))]))))

# 987 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtAuxOfCache = (fun (mc0 : string) (mc1 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__267) -> (if ((dtb__267).f_AuxCache_auxCacheKey = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__267)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 424 "Vuna/Compiler/Driver/Dt.vuna"
let v_replCheckPartsAux = (fun (start : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (pkgName : string) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let oursOnly = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let ownDecls = ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) oursOnly) in (let sourceDecls = ((B_dData_dList.v_append ownDecls) (B_dData_dTuple_dOps.v_firstOf parts)) in (let key = (((v_dtAuxKey pkgName) ifaces) B_dData_dList.C_List_Nil) in (let cacheable = ((B_dData_dList.v_length ifaces) > 0) in (let cachedDecls = (if cacheable then ((v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let prepared = (match cachedDecls with
  | B_dData_dMaybe.C_Maybe_Just (dtb__268) -> (Base_dDiag.C_Check_OkC ((dtb__268).f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces)))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (v_splitReplExpr sourceDecls)) (fun (p : (Frontend_dAst.t_Decl B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf start)) (B_dData_dTuple_dOps.v_secondOf start)) termRecords) preparedAux) (B_dData_dTuple_dOps.v_firstOf p))) (fun (prog : Elab_dTypes.t_DtProgram) -> (let depDatas = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps) in (let depDefs = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps) in (let depGlobals = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) deps) in (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append depDatas) (Elab_dTypes.v_dtProgDatas prog)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append depDefs) (Elab_dTypes.v_dtProgDefs prog)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append depGlobals) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = assembled; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) }; B_dData_dTuple.f_Tuple2_t2_u1 = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ f_AuxCache_auxCacheKey = key; f_AuxCache_auxCacheDecls = preparedAux; f_AuxCache_auxCacheStart = { B_dData_dTuple.f_Tuple2_t2_u0 = Elab_dTypes.v_ecEmpty; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }; f_AuxCache_auxCacheDepCps = B_dData_dList.C_List_Nil; f_AuxCache_auxCacheCleanCps = B_dData_dList.C_List_Nil })) else B_dData_dMaybe.C_Maybe_Nothing) }))))))))))))))))))))))

# 992 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedOfCore = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__269; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__270; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__271 } -> dtb__270
  | _ -> failwith "DT: impossible branch"
))

# 1024 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalSetup = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let parts = (v_resolvedParts resolved) in (let loaderWarns = (v_resolvedWarns resolved) in (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let cleanNames = (Driver_dIface.v_moduleNamesOf cleanIfaces) in (let dirtyOurs = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) cleanNames)) false))) ours) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) dirtyOurs)) (B_dData_dTuple_dOps.v_firstOf parts)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.clean") (B_dData_dList.v_length cleanIfaces)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.dirty") (B_dData_dList.v_length dirtyOurs)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.decls") (B_dData_dList.v_length decls)) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in (let key = (((v_dtAuxKey pkgName) depIfaces) cleanIfaces) in (let cacheable = ((bi_natAdd (B_dData_dList.v_length depIfaces) (B_dData_dList.v_length cleanIfaces)) > 0) in (let hit = (if cacheable then ((v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let depCpsR = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__275) -> (Base_dDiag.C_Check_OkC ((dtb__275).f_AuxCache_auxCacheDepCps))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Driver_dDt_dElabStart.v_shiftedDepPrograms depIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let ifacePrepared = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in ((Base_dCommon.v_bind depCpsR) (fun (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> (let cleanCps = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__274) -> (dtb__274).f_AuxCache_auxCacheCleanCps
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_map Driver_dIface.v_msCachedOf) cleanIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let start = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__273) -> (dtb__273).f_AuxCache_auxCacheStart
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Driver_dDt_dElabStart.v_depStartOfAt (Driver_dDt_dElabStart.v_cleanStartNext cleanCps)) ((B_dData_dList.v_append depCps) cleanCps))
  | _ -> failwith "DT: impossible branch"
) in (let prepared = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__272) -> (Base_dDiag.C_Check_OkC ((dtb__272).f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (ifacePrepared))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let next = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ f_AuxCache_auxCacheKey = key; f_AuxCache_auxCacheDecls = preparedAux; f_AuxCache_auxCacheStart = start; f_AuxCache_auxCacheDepCps = depCps; f_AuxCache_auxCacheCleanCps = cleanCps })) else B_dData_dMaybe.C_Maybe_Nothing) in (Base_dDiag.C_Check_OkC ({ f_DtIncrSetup_dsStartEc = (B_dData_dTuple_dOps.v_firstOf start); f_DtIncrSetup_dsStartGlobals = (B_dData_dTuple_dOps.v_secondOf start); f_DtIncrSetup_dsTermRecords = termRecords; f_DtIncrSetup_dsPrepared = preparedAux; f_DtIncrSetup_dsDecls = decls; f_DtIncrSetup_dsWarns = loaderWarns; f_DtIncrSetup_dsDepCps = depCps; f_DtIncrSetup_dsCleanCps = cleanCps; f_DtIncrSetup_dsNext = next }))))))))))))))))))))))))))))

# 1091 "Vuna/Compiler/Driver/Dt.vuna"
let v_incrementalUnusedWarns = (fun (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc4 : string B_dData_dMaybe.t_Maybe) (mc5 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__276) -> ((B_dData_dList.v_filter (fun (d : Base_dDiag.t_Diagnostic) -> ((Base_dDiag.v_diagFileOf d) = dtb__276))) (((((Driver_dDt_dWarn.v_unusedWarns mc0) mc1) mc2) mc3) mc5))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1097 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsIncrementalCore = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.setup") (fun (_u : int) -> (((((v_dtIncrementalSetup ctx) resolved) depIfaces) cleanIfaces) cache)))) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.elab") (fun (_u : int) -> ((((Elab_dDriver.v_elabGoalsWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsDecls)))) (fun (gs : Elab_dDriver.t_DtGoalInfo B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = gs; B_dData_dTuple.f_Tuple2_t2_u1 = (s).f_DtIncrSetup_dsNext })))))))

# 1154 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckScoped = (fun (allDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (((Lowering_dProgram.v_checkProgramCodegenOf allDatas) defs) globals))))

# 1110 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFinishPackageScoped = (fun (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (next : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) cleanCps)) (Elab_dTypes.v_dtProgDefs prog))); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) cleanCps)) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (let checked = { f_CheckedPackage_checkedProgram = assembled; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf depCps); f_CheckedPackage_checkedWarnings = warns } in (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in ((Base_dCommon.v_bind (((v_dtCheckScoped allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just (checked)); B_dData_dTuple.f_Tuple2_t2_u1 = next })))))))))

# 1136 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFinishScoped = (fun (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in (let newDefs = (Elab_dTypes.v_dtProgDefs prog) in ((Base_dCommon.v_bind (((v_dtCheckScoped allDatas) newDefs) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = cache })))))))

# 1075 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalCheckedCore = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind (((((v_dtIncrementalSetup ctx) resolved) depIfaces) cleanIfaces) cache)) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsPrepared) (s).f_DtIncrSetup_dsDecls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let warns = ((B_dData_dList.v_append (s).f_DtIncrSetup_dsWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings prog)) ((((((v_incrementalUnusedWarns ctx) (v_resolvedModules resolved)) (v_instSymsOf prog)) (Elab_dTypes.v_dtProgDatas prog)) unusedFile) (Elab_dTypes.v_dtProgDefs prog)))) in ((Base_dCommon.v_bind (if needPackage then ((((((v_dtFinishPackageScoped (s).f_DtIncrSetup_dsWarns) (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (v_resolvedParts resolved)) (s).f_DtIncrSetup_dsNext) else ((((v_dtFinishScoped (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (s).f_DtIncrSetup_dsNext))) (fun (r : (t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = warns; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf r); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf r) }))))))))))

# 995 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalChecked = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((((v_dtIncrementalCheckedCore ctx) resolved) depIfaces) cleanIfaces) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing)) (fun (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3) -> (match (v_checkedOfCore r) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__277) -> (Base_dDiag.C_Check_OkC (dtb__277))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "incremental check produced no package")
  | _ -> failwith "DT: impossible branch"
))))

# 1283 "Vuna/Compiler/Driver/Dt.vuna"
let v_findModuleNameField = (fun (i : Frontend_dAst.t_Import) -> (i).Frontend_dAst.f_Import_importName)

# 1288 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findModuleIface = (fun (mc0 : string) (mc1 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__278, dtb__279) -> (if ((Driver_dIface.v_msNameOf dtb__278) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__278)) else ((v_findModuleIface mc0) dtb__279))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1293 "Vuna/Compiler/Driver/Dt.vuna"
let v_ownersOfModule = (fun (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (m : Loader_dModules.t_Module) -> (match ((v_findModuleIface (Loader_dModules.v_moduleNameOf m)) ifaces) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__280) -> ((Driver_dOwner.v_unitOwnersOfCached (Loader_dModules.v_moduleNameOf m)) (Driver_dIface.v_msCachedOf dtb__280))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Driver_dOwner.v_unitOwnersOfDecls (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleDeclsOf m))
  | _ -> failwith "DT: impossible branch"
))

# 1299 "Vuna/Compiler/Driver/Dt.vuna"
let v_unitOwnersOfModules = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> ((B_dData_dList.v_map (v_ownersOfModule ifaces)) modules))

# 1304 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> (let roots = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) in (let cdir = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in (((((((Driver_dSplitGen.v_generateDtSplitProgram moduleParts) entryDecls) prog) printResult) roots) cdir) extraDefLocs)))))

# 1304 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u811 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) in (let dtb_u_u812 = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let dtb_u_u813 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in ((Obj.magic (((((((Driver_dSplitGen.v_generateDtSplitProgram moduleParts) entryDecls) prog) printResult) dtb_u_u811) dtb_u_u812) extraDefLocs)) _u_ueffTok)))))

# 1312 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental = (fun (dtb_u_u814 : string) (dtb_u_u815 : string) (dtb_u_u816 : string) (dtb_u_u817 : string) (dtb_u_u823 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u824 : string) (dtb_u_u825 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (dtb_u_u826 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u827 : t_CheckedPackage) (dtb_u_u828 : bool) (dtb_u_u829 : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> (let dtb_u_u830 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u825)) in (let dtb_u_u831 = ((v_unitOwnersOfModules dtb_u_u830) dtb_u_u826) in (Obj.repr ((fun (dtb_u_u836 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u839 = (((((((((((v_splitGenerate_u_udirect dtb_u_u814) dtb_u_u815) dtb_u_u816) dtb_u_u817) dtb_u_u823) dtb_u_u831) (B_dData_dTuple_dOps.v_firstOf dtb_u_u825)) (dtb_u_u827).f_CheckedPackage_checkedProgram) dtb_u_u828) dtb_u_u829) dtb_u_u836) in (let dtb_u_u841 = (match dtb_u_u839 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u843) -> (Base_dDiag.C_Check_ErrC (dtb_u_u843))
  | Base_dDiag.C_Check_OkC (dtb_u_u844) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u844; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u827 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u841))))))))

# 1312 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (_uentry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (checked : t_CheckedPackage) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u830 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let dtb_u_u831 = ((v_unitOwnersOfModules dtb_u_u830) ifaces) in (let dtb_u_u839 = (((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u831) (B_dData_dTuple_dOps.v_firstOf parts)) (checked).f_CheckedPackage_checkedProgram) printResult) extraDefLocs) _u_ueffTok) in (let dtb_u_u841 = (match dtb_u_u839 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u843) -> (Base_dDiag.C_Check_ErrC (dtb_u_u843))
  | Base_dDiag.C_Check_OkC (dtb_u_u844) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u844; B_dData_dTuple.f_Tuple2_t2_u1 = checked }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u841)))))

# 1349 "Vuna/Compiler/Driver/Dt.vuna"
let v_importsOfModuleNames = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append (m).Loader_dModules.f_Module_moduleImportsOf) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 1358 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_importsEdgeCount = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__285, dtb__286) -> ((B_dData_dList.v_length (v_importsOfModuleNames dtb__285)) + (v_importsEdgeCount dtb__286))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1355 "Vuna/Compiler/Driver/Dt.vuna"
let v_closureFuel = (fun (mods : Loader_dModules.t_Module B_dData_dList.t_List) (starts : string B_dData_dList.t_List) -> ((((B_dData_dList.v_length starts) + (B_dData_dList.v_length mods)) + (v_importsEdgeCount mods)) + 1))

# 1362 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_closureGo = (fun (mc0 : int) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__287, dtb__288) -> (if (mc0 <= 0) then mc2 else (if ((B_dData_dList.v_memName dtb__287) mc2) then ((((v_closureGo mc0) mc1) mc2) dtb__288) else (match ((Loader_dModules.v_findModule mc1) dtb__287) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__287, mc2))) dtb__288)
  | B_dData_dMaybe.C_Maybe_Just (dtb__289) -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__287, mc2))) ((B_dData_dList.v_append dtb__288) (v_importsOfModuleNames dtb__289)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1374 "Vuna/Compiler/Driver/Dt.vuna"
let v_filterProjectToImports = (fun (mc0 : string) (mc1 : Loader_dModules.t_Project) -> (match mc1 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__290; Loader_dModules.f_Project_projectEntryImports = dtb__291; Loader_dModules.f_Project_projectImplicitImports = dtb__292; Loader_dModules.f_Project_projectModules = dtb__293; Loader_dModules.f_Project_projectEntryPkg = dtb__294; Loader_dModules.f_Project_projectEntryFixities = dtb__295; Loader_dModules.f_Project_projectEntryName = dtb__296; Loader_dModules.f_Project_projectEntryModule = dtb__297; Loader_dModules.f_Project_projectEntryFacts = dtb__298 } -> (let entryStarts = ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append dtb__291) dtb__292)) in (let ownNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = mc0))) dtb__293)) in (let starts = ((B_dData_dList.v_append entryStarts) ownNames) in (let closed = ((((v_closureGo ((v_closureFuel dtb__293) starts)) dtb__293) B_dData_dList.C_List_Nil) starts) in (let kept = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) closed))) dtb__293) in { B_dData_dTuple.f_Tuple2_t2_u0 = { Loader_dModules.f_Project_projectEntryDecls = dtb__290; Loader_dModules.f_Project_projectEntryImports = dtb__291; Loader_dModules.f_Project_projectImplicitImports = dtb__292; Loader_dModules.f_Project_projectModules = kept; Loader_dModules.f_Project_projectEntryPkg = dtb__294; Loader_dModules.f_Project_projectEntryFixities = dtb__295; Loader_dModules.f_Project_projectEntryName = dtb__296; Loader_dModules.f_Project_projectEntryModule = dtb__297; Loader_dModules.f_Project_projectEntryFacts = dtb__298 }; B_dData_dTuple.f_Tuple2_t2_u1 = kept })))))
  | _ -> failwith "DT: impossible branch"
))

# 1384 "Vuna/Compiler/Driver/Dt.vuna"
let v_preloadKeepOf = (fun (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (mods : Loader_dModules.t_Module B_dData_dList.t_List) -> ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) mods)))) ifaces)))

# 934 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsIncremental = (fun (dtb_u_u879 : string) (dtb_u_u880 : string) (dtb_u_u881 : string) (dtb_u_u886 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u887 : t_CheckTarget) (dtb_u_u888 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u889 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u890 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u888)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u889))) in (let dtb_u_u891 = ((B_dData_dList.v_append dtb_u_u888) dtb_u_u889) in (Obj.repr ((fun (dtb_u_u896 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u899 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u896) in (let dtb_u_u905 = Obj.obj ((match dtb_u_u887 with
  | C_CheckTarget_TargetEntry (dtb_u_u907) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded dtb_u_u879) dtb_u_u886) dtb_u_u907) dtb_u_u890)
  | C_CheckTarget_TargetModules (dtb_u_u908) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded dtb_u_u879) dtb_u_u886) dtb_u_u908) dtb_u_u890)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u909 = (dtb_u_u905 dtb_u_u896) in (match dtb_u_u909 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u910) -> (let dtb_u_u912 = (Base_dDiag.C_Check_ErrC (dtb_u_u910)) in dtb_u_u912)
  | Base_dDiag.C_Check_OkC (dtb_u_u914) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u886)) dtb_u_u914) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u915; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u916 } -> (let dtb_u_u924 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u896) in (let dtb_u_u926 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u886)) ((v_preloadKeepOf dtb_u_u891) dtb_u_u916)) dtb_u_u915) in dtb_u_u926))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 934 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u890 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u891 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u899 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u905 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u907) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded nFs) ctx) dtb_u_u907) dtb_u_u890)
  | C_CheckTarget_TargetModules (dtb_u_u908) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded nFs) ctx) dtb_u_u908) dtb_u_u890)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u909 = (dtb_u_u905 _u_ueffTok) in (match dtb_u_u909 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u910) -> (let dtb_u_u912 = (Base_dDiag.C_Check_ErrC (dtb_u_u910)) in dtb_u_u912)
  | Base_dDiag.C_Check_OkC (dtb_u_u914) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u914) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u915; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u916 } -> (let dtb_u_u924 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u926 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u891) dtb_u_u916)) dtb_u_u915) in dtb_u_u926))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1388 "Vuna/Compiler/Driver/Dt.vuna"
let v_materializedDeps = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let depNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) <> pkg))) (B_dData_dTuple_dOps.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) depNames))) ifaces)))

# 468 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux = (fun (dtb_u_u934 : string) (dtb_u_u935 : string) (dtb_u_u936 : string) (dtb_u_u937 : string) (dtb_u_u938 : string) (dtb_u_u945 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u946 : string) (dtb_u_u947 : string) (dtb_u_u948 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u949 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u950 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u948)))) else 0) in (let dtb_u_u951 = (String.concat "" [dtb_u_u946; "\n"; v_replExprName; " = "; dtb_u_u947; "\n"]) in (Obj.repr ((fun (dtb_u_u956 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u959 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect dtb_u_u934) dtb_u_u945) "<repl>") dtb_u_u951) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u948)) dtb_u_u956) in (match dtb_u_u959 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u960) -> (let dtb_u_u962 = (Base_dDiag.C_Check_ErrC (dtb_u_u960)) in dtb_u_u962)
  | Base_dDiag.C_Check_OkC (dtb_u_u964) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u945)) dtb_u_u964) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u965; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u966 } -> (let dtb_u_u967 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u945)) dtb_u_u966) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u948)) in (let dtb_u_u968 = (if ((B_dData_dList.v_length dtb_u_u967) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u967))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u967) = 0) then (let dtb_u_u970 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u945)) ((v_preloadKeepOf dtb_u_u948) dtb_u_u966)) dtb_u_u965) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u972) -> (Base_dDiag.C_Check_ErrC (dtb_u_u972))
  | Base_dDiag.C_Check_OkC (dtb_u_u973) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u945)) (v_resolvedParts dtb_u_u973)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u948))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u974) -> (Base_dDiag.C_Check_ErrC (dtb_u_u974))
  | Base_dDiag.C_Check_OkC (dtb_u_u975) -> ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u975)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u945)) dtb_u_u975) (v_resolvedParts dtb_u_u973)) dtb_u_u948) dtb_u_u949)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u970) else (let dtb_u_u983 = (((((((v_replProgramFull_u_udirect dtb_u_u934) dtb_u_u935) dtb_u_u936) dtb_u_u945) dtb_u_u946) dtb_u_u947) dtb_u_u956) in (let dtb_u_u985 = (match dtb_u_u983 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u987) -> (Base_dDiag.C_Check_ErrC (dtb_u_u987))
  | Base_dDiag.C_Check_OkC (dtb_u_u988) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u988; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u949 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u985)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))

# 468 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u950 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u951 = (String.concat "" [program; "\n"; v_replExprName; " = "; exprSource; "\n"]) in (let dtb_u_u959 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) "<repl>") dtb_u_u951) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u959 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u960) -> (let dtb_u_u962 = (Base_dDiag.C_Check_ErrC (dtb_u_u960)) in dtb_u_u962)
  | Base_dDiag.C_Check_OkC (dtb_u_u964) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u964) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u965; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u966 } -> (let dtb_u_u967 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u966) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ifaces)) in (let dtb_u_u968 = (if ((B_dData_dList.v_length dtb_u_u967) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u967))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u967) = 0) then (let dtb_u_u970 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u966)) dtb_u_u965) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u972) -> (Base_dDiag.C_Check_ErrC (dtb_u_u972))
  | Base_dDiag.C_Check_OkC (dtb_u_u973) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u973)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u974) -> (Base_dDiag.C_Check_ErrC (dtb_u_u974))
  | Base_dDiag.C_Check_OkC (dtb_u_u975) -> ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u975)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u975) (v_resolvedParts dtb_u_u973)) ifaces) cache)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u970) else (let dtb_u_u983 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u985 = (match dtb_u_u983 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u987) -> (Base_dDiag.C_Check_ErrC (dtb_u_u987))
  | Base_dDiag.C_Check_OkC (dtb_u_u988) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u988; B_dData_dTuple.f_Tuple2_t2_u1 = cache }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u985)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 457 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces = (fun (dtb_u_u989 : string) (dtb_u_u990 : string) (dtb_u_u991 : string) (dtb_u_u992 : string) (dtb_u_u993 : string) (dtb_u_u1000 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1001 : string) (dtb_u_u1002 : string) (dtb_u_u1003 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1008 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1011 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u989) dtb_u_u990) dtb_u_u991) dtb_u_u992) dtb_u_u993) dtb_u_u1000) dtb_u_u1001) dtb_u_u1002) dtb_u_u1003) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u1008) in (let dtb_u_u1013 = (match dtb_u_u1011 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1015) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1015))
  | Base_dDiag.C_Check_OkC (dtb_u_u1016) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1016)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1013))))))

# 457 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1011 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok) in (let dtb_u_u1013 = (match dtb_u_u1011 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1015) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1015))
  | Base_dDiag.C_Check_OkC (dtb_u_u1016) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1016)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1013)))

# 502 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache = (fun (dtb_u_u1017 : string) (dtb_u_u1018 : string) (dtb_u_u1019 : string) (dtb_u_u1020 : string) (dtb_u_u1021 : string) (dtb_u_u1028 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1029 : string) (dtb_u_u1030 : string) (dtb_u_u1031 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1032 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1037 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1040 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1017) dtb_u_u1018) dtb_u_u1019) dtb_u_u1020) dtb_u_u1021) dtb_u_u1028) dtb_u_u1029) dtb_u_u1030) dtb_u_u1031) dtb_u_u1032) dtb_u_u1037) in (let dtb_u_u1042 = (match dtb_u_u1040 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1044) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1044))
  | Base_dDiag.C_Check_OkC (dtb_u_u1045) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1045))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1045))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1046) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1046))
  | Base_dDiag.C_Check_OkC (dtb_u_u1047) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1047; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1045) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1042))))))

# 502 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1040 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u1042 = (match dtb_u_u1040 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1044) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1044))
  | Base_dDiag.C_Check_OkC (dtb_u_u1045) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1045))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1045))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1046) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1046))
  | Base_dDiag.C_Check_OkC (dtb_u_u1047) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1047; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1045) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1042)))

# 515 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache = (fun (dtb_u_u1048 : string) (dtb_u_u1049 : string) (dtb_u_u1050 : string) (dtb_u_u1051 : string) (dtb_u_u1052 : string) (dtb_u_u1059 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1060 : string) (dtb_u_u1061 : string) (dtb_u_u1062 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1063 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1068 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1071 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1048) dtb_u_u1049) dtb_u_u1050) dtb_u_u1051) dtb_u_u1052) dtb_u_u1059) dtb_u_u1060) dtb_u_u1061) dtb_u_u1062) dtb_u_u1063) dtb_u_u1068) in (let dtb_u_u1073 = (match dtb_u_u1071 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1075) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1075))
  | Base_dDiag.C_Check_OkC (dtb_u_u1076) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1076))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1076))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1077) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1077))
  | Base_dDiag.C_Check_OkC (dtb_u_u1078) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1078; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1076) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1073))))))

# 515 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1071 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u1073 = (match dtb_u_u1071 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1075) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1075))
  | Base_dDiag.C_Check_OkC (dtb_u_u1076) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1076))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1076))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1077) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1077))
  | Base_dDiag.C_Check_OkC (dtb_u_u1078) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1078; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1076) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1073)))

# 528 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces = (fun (dtb_u_u1079 : string) (dtb_u_u1080 : string) (dtb_u_u1081 : string) (dtb_u_u1082 : string) (dtb_u_u1083 : string) (dtb_u_u1090 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1091 : string) (dtb_u_u1092 : string) (dtb_u_u1093 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1098 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1101 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u1079) dtb_u_u1080) dtb_u_u1081) dtb_u_u1082) dtb_u_u1083) dtb_u_u1090) dtb_u_u1091) dtb_u_u1092) dtb_u_u1093) dtb_u_u1098) in (let dtb_u_u1103 = (match dtb_u_u1101 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1105) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1105))
  | Base_dDiag.C_Check_OkC (dtb_u_u1106) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u1106)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1106))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1103))))))

# 528 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1101 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u1103 = (match dtb_u_u1101 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1105) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1105))
  | Base_dDiag.C_Check_OkC (dtb_u_u1106) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u1106)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1106))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1103)))

# 538 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces = (fun (dtb_u_u1107 : string) (dtb_u_u1108 : string) (dtb_u_u1109 : string) (dtb_u_u1110 : string) (dtb_u_u1111 : string) (dtb_u_u1118 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1119 : string) (dtb_u_u1120 : string) (dtb_u_u1121 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1126 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1129 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u1107) dtb_u_u1108) dtb_u_u1109) dtb_u_u1110) dtb_u_u1111) dtb_u_u1118) dtb_u_u1119) dtb_u_u1120) dtb_u_u1121) dtb_u_u1126) in (let dtb_u_u1131 = (match dtb_u_u1129 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1133) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1133))
  | Base_dDiag.C_Check_OkC (dtb_u_u1134) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u1134)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1134))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1131))))))

# 538 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1129 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u1131 = (match dtb_u_u1129 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1133) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1133))
  | Base_dDiag.C_Check_OkC (dtb_u_u1134) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u1134)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1134))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1131)))

# 1394 "Vuna/Compiler/Driver/Dt.vuna"
let v_materializedOwn = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let ourNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkg))) (B_dData_dTuple_dOps.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) ourNames))) ifaces)))

# 1176 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith = (fun (dtb_u_u1141 : string) (dtb_u_u1142 : string) (dtb_u_u1143 : string) (dtb_u_u1144 : string) (dtb_u_u1145 : string) (dtb_u_u1152 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1153 : string) (dtb_u_u1154 : string) (dtb_u_u1155 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1156 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1157 : t_AuxCache B_dData_dMaybe.t_Maybe) (dtb_u_u1158 : bool) (dtb_u_u1159 : string B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1160 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1152) in (let dtb_u_u1161 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1155)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u1156))) in (let dtb_u_u1162 = ((B_dData_dList.v_append dtb_u_u1155) dtb_u_u1156) in (Obj.repr ((fun (dtb_u_u1167 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1170 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1141) dtb_u_u1152) dtb_u_u1153) dtb_u_u1154) dtb_u_u1161) dtb_u_u1167) in (let dtb_u_u1172 = (match dtb_u_u1170 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1174) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1174))
  | Base_dDiag.C_Check_OkC (dtb_u_u1175) -> (match ((v_filterProjectToImports dtb_u_u1160) dtb_u_u1175) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1176; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1177 } -> (let dtb_u_u1178 = (((v_missingDepModules dtb_u_u1160) dtb_u_u1177) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1162)) in (let dtb_u_u1179 = (if ((B_dData_dList.v_length dtb_u_u1178) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1178))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1178) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = false; B_dData_dTuple.f_Tuple4_t4_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple4_t4_u2 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1157 })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1152)) ((v_preloadKeepOf dtb_u_u1162) dtb_u_u1177)) dtb_u_u1176) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1180) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1180))
  | Base_dDiag.C_Check_OkC (dtb_u_u1181) -> (let dtb_u_u1182 = (((((((v_dtIncrementalCheckedCore dtb_u_u1152) dtb_u_u1181) (((v_materializedDeps dtb_u_u1160) (v_resolvedParts dtb_u_u1181)) dtb_u_u1155)) (((v_materializedOwn dtb_u_u1160) (v_resolvedParts dtb_u_u1181)) dtb_u_u1156)) dtb_u_u1157) dtb_u_u1158) dtb_u_u1159) in (match dtb_u_u1182 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1183) -> (match dtb_u_u1183 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1184; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1185; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1186 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = true; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1184; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1185; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1186 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1187) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1187))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1172)))))))))

# 1176 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1160 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1161 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1162 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1170 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u1161) _u_ueffTok) in (let dtb_u_u1172 = (match dtb_u_u1170 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1174) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1174))
  | Base_dDiag.C_Check_OkC (dtb_u_u1175) -> (match ((v_filterProjectToImports dtb_u_u1160) dtb_u_u1175) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1176; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1177 } -> (let dtb_u_u1178 = (((v_missingDepModules dtb_u_u1160) dtb_u_u1177) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1162)) in (let dtb_u_u1179 = (if ((B_dData_dList.v_length dtb_u_u1178) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1178))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1178) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = false; B_dData_dTuple.f_Tuple4_t4_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple4_t4_u2 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple4_t4_u3 = cache })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1162) dtb_u_u1177)) dtb_u_u1176) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1180) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1180))
  | Base_dDiag.C_Check_OkC (dtb_u_u1181) -> (let dtb_u_u1182 = (((((((v_dtIncrementalCheckedCore ctx) dtb_u_u1181) (((v_materializedDeps dtb_u_u1160) (v_resolvedParts dtb_u_u1181)) depIfaces)) (((v_materializedOwn dtb_u_u1160) (v_resolvedParts dtb_u_u1181)) cleanIfaces)) cache) needPackage) unusedFile) in (match dtb_u_u1182 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1183) -> (match dtb_u_u1183 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1184; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1185; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1186 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = true; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1184; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1185; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1186 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1187) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1187))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1172))))))

# 1165 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing))

# 1165 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok))

# 1172 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label))))

# 1172 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label)))) _u_ueffTok))

# 1207 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental = (fun (dtb_u_u1223 : string) (dtb_u_u1224 : string) (dtb_u_u1225 : string) (dtb_u_u1230 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1231 : string) (dtb_u_u1232 : string) (dtb_u_u1233 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1234 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1235 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1236 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1230) in (let dtb_u_u1237 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1233)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u1234))) in (let dtb_u_u1238 = ((B_dData_dList.v_append dtb_u_u1233) dtb_u_u1234) in (Obj.repr ((fun (dtb_u_u1243 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1246 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1223) dtb_u_u1230) dtb_u_u1231) dtb_u_u1232) dtb_u_u1237) dtb_u_u1243) in (let dtb_u_u1248 = (match dtb_u_u1246 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1250) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1250))
  | Base_dDiag.C_Check_OkC (dtb_u_u1251) -> (match ((v_filterProjectToImports dtb_u_u1236) dtb_u_u1251) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1252; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1253 } -> (let dtb_u_u1254 = (((v_missingDepModules dtb_u_u1236) dtb_u_u1253) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1238)) in (let dtb_u_u1255 = (if ((B_dData_dList.v_length dtb_u_u1254) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1254) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = false; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1235 })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1230)) ((v_preloadKeepOf dtb_u_u1238) dtb_u_u1253)) dtb_u_u1252) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1256) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1256))
  | Base_dDiag.C_Check_OkC (dtb_u_u1257) -> (match (((((v_dtGoalsIncrementalCore dtb_u_u1230) dtb_u_u1257) (((v_materializedDeps dtb_u_u1236) (v_resolvedParts dtb_u_u1257)) dtb_u_u1233)) (((v_materializedOwn dtb_u_u1236) (v_resolvedParts dtb_u_u1257)) dtb_u_u1234)) dtb_u_u1235) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1258) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1258))
  | Base_dDiag.C_Check_OkC (dtb_u_u1259) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = true; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1259); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1259) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1248)))))))))

# 1207 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1236 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1237 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1238 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1246 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u1237) _u_ueffTok) in (let dtb_u_u1248 = (match dtb_u_u1246 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1250) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1250))
  | Base_dDiag.C_Check_OkC (dtb_u_u1251) -> (match ((v_filterProjectToImports dtb_u_u1236) dtb_u_u1251) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1252; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1253 } -> (let dtb_u_u1254 = (((v_missingDepModules dtb_u_u1236) dtb_u_u1253) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1238)) in (let dtb_u_u1255 = (if ((B_dData_dList.v_length dtb_u_u1254) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1254) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = false; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = cache })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1238) dtb_u_u1253)) dtb_u_u1252) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1256) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1256))
  | Base_dDiag.C_Check_OkC (dtb_u_u1257) -> (match (((((v_dtGoalsIncrementalCore ctx) dtb_u_u1257) (((v_materializedDeps dtb_u_u1236) (v_resolvedParts dtb_u_u1257)) depIfaces)) (((v_materializedOwn dtb_u_u1236) (v_resolvedParts dtb_u_u1257)) cleanIfaces)) cache) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1258) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1258))
  | Base_dDiag.C_Check_OkC (dtb_u_u1259) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = true; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1259); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1259) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1248))))))

# 1239 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental = (fun (dtb_u_u1260 : string) (dtb_u_u1261 : string) (dtb_u_u1262 : string) (dtb_u_u1263 : string) (dtb_u_u1264 : string) (dtb_u_u1271 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1272 : string) (dtb_u_u1273 : string) (dtb_u_u1274 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1275 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1280 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1283 = (((((((((((((v_dtCheckSourceIncremental_u_udirect dtb_u_u1260) dtb_u_u1261) dtb_u_u1262) dtb_u_u1263) dtb_u_u1264) dtb_u_u1271) dtb_u_u1272) dtb_u_u1273) dtb_u_u1274) B_dData_dList.C_List_Nil) dtb_u_u1275) true) dtb_u_u1280) in (let dtb_u_u1285 = (let dtb_u_u1287 = dtb_u_u1283 in (match dtb_u_u1287 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1288) -> (match dtb_u_u1288 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb_u_u1289; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1290; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1291; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1292 } -> (match dtb_u_u1291 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1293) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u1293).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1294) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1294))
  | Base_dDiag.C_Check_OkC (dtb_u_u1295) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1289; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1295; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1292 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1289; B_dData_dTuple.f_Tuple3_t3_u1 = ""; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1292 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1296) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1296))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u1285))))))

# 1239 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1283 = (((((((((((((v_dtCheckSourceIncremental_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) B_dData_dList.C_List_Nil) cache) true) _u_ueffTok) in (let dtb_u_u1285 = (let dtb_u_u1287 = dtb_u_u1283 in (match dtb_u_u1287 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1288) -> (match dtb_u_u1288 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb_u_u1289; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1290; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1291; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1292 } -> (match dtb_u_u1291 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1293) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u1293).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1294) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1294))
  | Base_dDiag.C_Check_OkC (dtb_u_u1295) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1289; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1295; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1292 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1289; B_dData_dTuple.f_Tuple3_t3_u1 = ""; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1292 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1296) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1296))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u1285)))

# 1326 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental = (fun (dtb_u_u1297 : string) (dtb_u_u1298 : string) (dtb_u_u1299 : string) (dtb_u_u1300 : string) (dtb_u_u1301 : string) (dtb_u_u1302 : string) (dtb_u_u1310 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1311 : string) (dtb_u_u1312 : bool) (dtb_u_u1313 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1314 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1319 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1322 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1297) dtb_u_u1299) dtb_u_u1300) dtb_u_u1310) (C_CheckTarget_TargetEntry (dtb_u_u1311))) dtb_u_u1313) dtb_u_u1314) dtb_u_u1319) in (match dtb_u_u1322 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1323) -> (let dtb_u_u1325 = (Base_dDiag.C_Check_ErrC (dtb_u_u1323)) in dtb_u_u1325)
  | Base_dDiag.C_Check_OkC (dtb_u_u1327) -> (let dtb_u_u1328 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1310) in (let dtb_u_u1329 = (v_resolvedParts dtb_u_u1327) in (let dtb_u_u1330 = (((v_materializedOwn dtb_u_u1328) dtb_u_u1329) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1314)) in (let dtb_u_u1331 = (((v_materializedDeps dtb_u_u1328) dtb_u_u1329) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1313)) in (match ((((v_dtIncrementalChecked dtb_u_u1310) dtb_u_u1327) dtb_u_u1331) dtb_u_u1330) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1332) -> (let dtb_u_u1334 = (Base_dDiag.C_Check_ErrC (dtb_u_u1332)) in dtb_u_u1334)
  | Base_dDiag.C_Check_OkC (dtb_u_u1336) -> ((Obj.magic (((((((((((v_dtGenerateIncremental dtb_u_u1297) dtb_u_u1298) dtb_u_u1299) dtb_u_u1300) dtb_u_u1310) dtb_u_u1311) dtb_u_u1329) ((B_dData_dList.v_append dtb_u_u1313) dtb_u_u1314)) dtb_u_u1336) dtb_u_u1312) B_dData_dList.C_List_Nil)) dtb_u_u1319)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1326 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1322 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) depIfaces) cleanIfaces) _u_ueffTok) in (match dtb_u_u1322 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1323) -> (let dtb_u_u1325 = (Base_dDiag.C_Check_ErrC (dtb_u_u1323)) in dtb_u_u1325)
  | Base_dDiag.C_Check_OkC (dtb_u_u1327) -> (let dtb_u_u1328 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1329 = (v_resolvedParts dtb_u_u1327) in (let dtb_u_u1330 = (((v_materializedOwn dtb_u_u1328) dtb_u_u1329) (Driver_dIface.v_restoreDefLocsSpans cleanIfaces)) in (let dtb_u_u1331 = (((v_materializedDeps dtb_u_u1328) dtb_u_u1329) (Driver_dIface.v_restoreDefLocsSpans depIfaces)) in (match ((((v_dtIncrementalChecked ctx) dtb_u_u1327) dtb_u_u1331) dtb_u_u1330) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1332) -> (let dtb_u_u1334 = (Base_dDiag.C_Check_ErrC (dtb_u_u1332)) in dtb_u_u1334)
  | Base_dDiag.C_Check_OkC (dtb_u_u1336) -> ((Obj.magic (((((((((((v_dtGenerateIncremental nFs) nConsole) nEnv) nProcess) ctx) entry) dtb_u_u1329) ((B_dData_dList.v_append depIfaces) cleanIfaces)) dtb_u_u1336) printResult) B_dData_dList.C_List_Nil)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1401 "Vuna/Compiler/Driver/Dt.vuna"
let v_maybeIfaces = (fun (mm : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe B_dData_dList.C_List_Nil) mm))

# 1405 "Vuna/Compiler/Driver/Dt.vuna"
let v_testEntryOutcome = (fun (entry : string) (prog : Elab_dTypes.t_DtProgram) -> (match ((Driver_dDt_dInterp.v_mainInfoOfDefs entry) (Elab_dTypes.v_dtProgDefs prog)) with
  | Base_dDiag.C_Check_ErrC (dtb__389) -> (Base_dDiag.C_Check_ErrC (dtb__389))
  | Base_dDiag.C_Check_OkC (dtb__390) -> (if (Driver_dDt_dInterp.v_isPureTestKind (dtb__390).Driver_dDt_dInterp.f_MainInfo_miKind) then (match (Driver_dDt_dInterp.v_evalDtMain prog) with
  | Base_dDiag.C_Check_ErrC (dtb__391) -> (Base_dDiag.C_Check_ErrC (dtb__391))
  | Base_dDiag.C_Check_OkC (dtb__392) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__390).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__392 }))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__390).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dTuple.f_Tuple2_t2_u1 = "" })))
  | _ -> failwith "DT: impossible branch"
))

# 1418 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull = (fun (dtb_u_u1344 : string) (dtb_u_u1345 : string) (dtb_u_u1346 : string) (dtb_u_u1351 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1352 : string) -> (Obj.repr ((fun (dtb_u_u1357 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1360 = ((((((v_dtLoadParts_u_udirect dtb_u_u1344) dtb_u_u1345) dtb_u_u1346) dtb_u_u1351) (C_CheckTarget_TargetEntry (dtb_u_u1352))) dtb_u_u1357) in (let dtb_u_u1362 = (match dtb_u_u1360 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1364) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1364))
  | Base_dDiag.C_Check_OkC (dtb_u_u1365) -> (let dtb_u_u1366 = (v_resolvedParts dtb_u_u1365) in (let dtb_u_u1367 = ((v_sealOpaqueDecls (B_dData_dTuple_dOps.v_secondOf dtb_u_u1366)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1366)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1367)) (fun (dtb_u_u1368 : Elab_dTypes.t_DtProgram) -> ((v_testEntryOutcome dtb_u_u1352) dtb_u_u1368)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1362))))))

# 1418 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1360 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u1362 = (match dtb_u_u1360 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1364) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1364))
  | Base_dDiag.C_Check_OkC (dtb_u_u1365) -> (let dtb_u_u1366 = (v_resolvedParts dtb_u_u1365) in (let dtb_u_u1367 = ((v_sealOpaqueDecls (B_dData_dTuple_dOps.v_secondOf dtb_u_u1366)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1366)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1367)) (fun (dtb_u_u1368 : Elab_dTypes.t_DtProgram) -> ((v_testEntryOutcome entry) dtb_u_u1368)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1362)))

# 1438 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry = (fun (dtb_u_u1369 : string) (dtb_u_u1370 : string) (dtb_u_u1371 : string) (dtb_u_u1376 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1377 : string) (dtb_u_u1378 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1379 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (match dtb_u_u1378 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1380) -> (let dtb_u_u1381 = (v_maybeIfaces dtb_u_u1379) in (Obj.repr ((fun (dtb_u_u1386 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1389 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1369) dtb_u_u1370) dtb_u_u1371) dtb_u_u1376) (C_CheckTarget_TargetEntry (dtb_u_u1377))) dtb_u_u1380) dtb_u_u1381) dtb_u_u1386) in (let dtb_u_u1391 = (match dtb_u_u1389 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1393) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1393))
  | Base_dDiag.C_Check_OkC (dtb_u_u1394) -> (let dtb_u_u1395 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1376) in (let dtb_u_u1396 = (((v_materializedDeps dtb_u_u1395) (v_resolvedParts dtb_u_u1394)) dtb_u_u1380) in (let dtb_u_u1397 = (((v_materializedOwn dtb_u_u1395) (v_resolvedParts dtb_u_u1394)) dtb_u_u1381) in (let dtb_u_u1398 = (((((((v_dtIncrementalCheckedCore dtb_u_u1376) dtb_u_u1394) dtb_u_u1396) dtb_u_u1397) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1398 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1399) -> (match dtb_u_u1399 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1400; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1401; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1402 } -> (match dtb_u_u1401 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1403) -> ((v_testEntryOutcome dtb_u_u1377) (dtb_u_u1403).f_CheckedPackage_checkedProgram)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1404) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1404))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1391))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_dtEvalTestEntryFull dtb_u_u1369) dtb_u_u1370) dtb_u_u1371) dtb_u_u1376) dtb_u_u1377)
  | _ -> failwith "DT: impossible branch"
))

# 1438 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : string) (mc2 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc3 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1380) -> (let dtb_u_u1381 = (v_maybeIfaces mc3) in (let dtb_u_u1389 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) mc0) (C_CheckTarget_TargetEntry (mc1))) dtb_u_u1380) dtb_u_u1381) _u_ueffTok) in (let dtb_u_u1391 = (match dtb_u_u1389 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1393) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1393))
  | Base_dDiag.C_Check_OkC (dtb_u_u1394) -> (let dtb_u_u1395 = (Frontend_dPackages_dPkg.v_contextPackageName mc0) in (let dtb_u_u1396 = (((v_materializedDeps dtb_u_u1395) (v_resolvedParts dtb_u_u1394)) dtb_u_u1380) in (let dtb_u_u1397 = (((v_materializedOwn dtb_u_u1395) (v_resolvedParts dtb_u_u1394)) dtb_u_u1381) in (let dtb_u_u1398 = (((((((v_dtIncrementalCheckedCore mc0) dtb_u_u1394) dtb_u_u1396) dtb_u_u1397) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1398 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1399) -> (match dtb_u_u1399 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1400; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1401; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1402 } -> (match dtb_u_u1401 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1403) -> ((v_testEntryOutcome mc1) (dtb_u_u1403).f_CheckedPackage_checkedProgram)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1404) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1404))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1391)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_dtEvalTestEntryFull nFs) nEnv) nProcess) mc0) mc1)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1459 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsWithIfaces = (fun (dtb_u_u1405 : string) (dtb_u_u1406 : string) (dtb_u_u1407 : string) (dtb_u_u1412 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1413 : t_CheckTarget) (dtb_u_u1414 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u1415 = (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1414) in (Obj.repr ((fun (dtb_u_u1420 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1423 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u1420) in (let dtb_u_u1429 = Obj.obj ((match dtb_u_u1413 with
  | C_CheckTarget_TargetEntry (dtb_u_u1431) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded dtb_u_u1405) dtb_u_u1412) dtb_u_u1431) dtb_u_u1415)
  | C_CheckTarget_TargetModules (dtb_u_u1432) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded dtb_u_u1405) dtb_u_u1412) dtb_u_u1432) dtb_u_u1415)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1433 = (dtb_u_u1429 dtb_u_u1420) in (match dtb_u_u1433 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1434) -> (let dtb_u_u1436 = (Base_dDiag.C_Check_ErrC (dtb_u_u1434)) in dtb_u_u1436)
  | Base_dDiag.C_Check_OkC (dtb_u_u1438) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1412)) dtb_u_u1438) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1439; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1440 } -> (let dtb_u_u1448 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1420) in (let dtb_u_u1450 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1412)) ((v_preloadKeepOf dtb_u_u1414) dtb_u_u1440)) dtb_u_u1439) in dtb_u_u1450))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1459 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1415 = (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces) in (let dtb_u_u1423 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u1429 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u1431) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded nFs) ctx) dtb_u_u1431) dtb_u_u1415)
  | C_CheckTarget_TargetModules (dtb_u_u1432) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded nFs) ctx) dtb_u_u1432) dtb_u_u1415)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1433 = (dtb_u_u1429 _u_ueffTok) in (match dtb_u_u1433 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1434) -> (let dtb_u_u1436 = (Base_dDiag.C_Check_ErrC (dtb_u_u1434)) in dtb_u_u1436)
  | Base_dDiag.C_Check_OkC (dtb_u_u1438) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1438) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1439; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1440 } -> (let dtb_u_u1448 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u1450 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1440)) dtb_u_u1439) in dtb_u_u1450))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 1510 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith = (fun (dtb_u_u1452 : string) (dtb_u_u1453 : string) (dtb_u_u1454 : string) (dtb_u_u1455 : string) (dtb_u_u1461 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1462 : string) (dtb_u_u1463 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (dtb_u_u1464 : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (dtb_u_u1465 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1466 : bool) (dtb_u_u1467 : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> (let dtb_u_u1468 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1461) in (let dtb_u_u1469 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1463)) in (let dtb_u_u1470 = ((B_dData_dList.v_filter (fun (dtb_u_u1496 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1496) = dtb_u_u1468))) dtb_u_u1469) in (let dtb_u_u1471 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1470)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1463)) in (let dtb_u_u1472 = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) dtb_u_u1465) in (let dtb_u_u1473 = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) dtb_u_u1465) in (let dtb_u_u1474 = (Driver_dDt_dElabStart.v_depStartOf dtb_u_u1464) in (match (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf dtb_u_u1474)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1474)) dtb_u_u1472) dtb_u_u1473) dtb_u_u1471) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1475) -> (let dtb_u_u1477 = (Base_dDiag.C_Check_ErrC (dtb_u_u1475)) in (Obj.repr ((fun (dtb_u_u1478 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1477))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1479) -> (let dtb_u_u1480 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) dtb_u_u1464)) (Elab_dTypes.v_dtProgDatas dtb_u_u1479)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) dtb_u_u1464)) (Elab_dTypes.v_dtProgDefs dtb_u_u1479)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1479); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1479); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1479); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1479); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1479); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1479).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1479).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1479) } in (let dtb_u_u1481 = ((v_unitOwnersOfModules dtb_u_u1469) dtb_u_u1465) in (let dtb_u_u1482 = { f_CheckedPackage_checkedProgram = dtb_u_u1479; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1463); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1463); f_CheckedPackage_checkedInherited = (v_cachedNamesOf dtb_u_u1464); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1479) } in (Obj.repr ((fun (dtb_u_u1487 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1490 = (((((((((((v_splitGenerate_u_udirect dtb_u_u1452) dtb_u_u1453) dtb_u_u1454) dtb_u_u1455) dtb_u_u1461) dtb_u_u1481) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1463)) dtb_u_u1480) dtb_u_u1466) dtb_u_u1467) dtb_u_u1487) in (let dtb_u_u1492 = (match dtb_u_u1490 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1494) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1494))
  | Base_dDiag.C_Check_OkC (dtb_u_u1495) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1495; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1482 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1492))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1510 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (_uentry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1468 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1469 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let dtb_u_u1470 = ((B_dData_dList.v_filter (fun (dtb_u_u1496 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1496) = dtb_u_u1468))) dtb_u_u1469) in (let dtb_u_u1471 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1470)) (B_dData_dTuple_dOps.v_firstOf parts)) in (let dtb_u_u1472 = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let dtb_u_u1473 = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces) in (let dtb_u_u1474 = (Driver_dDt_dElabStart.v_depStartOf deps) in (match (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf dtb_u_u1474)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1474)) dtb_u_u1472) dtb_u_u1473) dtb_u_u1471) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1475) -> (let dtb_u_u1477 = (Base_dDiag.C_Check_ErrC (dtb_u_u1475)) in dtb_u_u1477)
  | Base_dDiag.C_Check_OkC (dtb_u_u1479) -> (let dtb_u_u1480 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas dtb_u_u1479)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps)) (Elab_dTypes.v_dtProgDefs dtb_u_u1479)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1479); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1479); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1479); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1479); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1479); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1479).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1479).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1479) } in (let dtb_u_u1481 = ((v_unitOwnersOfModules dtb_u_u1469) ifaces) in (let dtb_u_u1482 = { f_CheckedPackage_checkedProgram = dtb_u_u1479; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1479) } in (let dtb_u_u1490 = (((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u1481) (B_dData_dTuple_dOps.v_firstOf parts)) dtb_u_u1480) printResult) extraDefLocs) _u_ueffTok) in (let dtb_u_u1492 = (match dtb_u_u1490 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1494) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1494))
  | Base_dDiag.C_Check_OkC (dtb_u_u1495) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1495; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1482 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1492)))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1494 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces = (fun (dtb_u_u1497 : string) (dtb_u_u1498 : string) (dtb_u_u1499 : string) (dtb_u_u1500 : string) (dtb_u_u1506 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1507 : string) (dtb_u_u1508 : bool) (dtb_u_u1509 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1514 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1517 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1514) in (let dtb_u_u1525 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect dtb_u_u1497) dtb_u_u1499) dtb_u_u1500) dtb_u_u1506) (C_CheckTarget_TargetEntry (dtb_u_u1507))) dtb_u_u1509) dtb_u_u1514) in (let dtb_u_u1531 = Obj.obj ((match dtb_u_u1525 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1533) -> (Obj.magic (let dtb_u_u1535 = (Base_dDiag.C_Check_ErrC (dtb_u_u1533)) in (Obj.repr ((fun (dtb_u_u1536 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1535)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1537) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1506)) (v_resolvedParts dtb_u_u1537)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1509))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1538) -> (Obj.magic (let dtb_u_u1540 = (Base_dDiag.C_Check_ErrC (dtb_u_u1538)) in (Obj.repr ((fun (dtb_u_u1541 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1540)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1542) -> (((((((((((v_dtSplitPartsOursWith dtb_u_u1497) dtb_u_u1498) dtb_u_u1499) dtb_u_u1500) dtb_u_u1506) dtb_u_u1507) (v_resolvedParts dtb_u_u1537)) dtb_u_u1542) dtb_u_u1509) dtb_u_u1508) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1543 = (dtb_u_u1531 dtb_u_u1514) in (let dtb_u_u1551 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1514) in (let dtb_u_u1553 = dtb_u_u1543 in dtb_u_u1553))))))))))

# 1494 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1517 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1525 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) ifaces) _u_ueffTok) in (let dtb_u_u1531 = Obj.obj ((match dtb_u_u1525 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1533) -> (Obj.magic (let dtb_u_u1535 = (Base_dDiag.C_Check_ErrC (dtb_u_u1533)) in (Obj.repr ((fun (dtb_u_u1536 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1535)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1537) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1537)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1538) -> (Obj.magic (let dtb_u_u1540 = (Base_dDiag.C_Check_ErrC (dtb_u_u1538)) in (Obj.repr ((fun (dtb_u_u1541 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1540)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1542) -> (((((((((((v_dtSplitPartsOursWith nFs) nConsole) nEnv) nProcess) ctx) entry) (v_resolvedParts dtb_u_u1537)) dtb_u_u1542) ifaces) printResult) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1543 = (dtb_u_u1531 _u_ueffTok) in (let dtb_u_u1551 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1553 = dtb_u_u1543 in dtb_u_u1553)))))))

# 1554 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts = (fun (dtb_u_u1555 : string) (dtb_u_u1556 : string) (dtb_u_u1557 : string) (dtb_u_u1558 : string) (dtb_u_u1564 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1565 : string) (dtb_u_u1566 : bool) -> (Obj.repr ((fun (dtb_u_u1571 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1574 = ((((((v_dtLoadParts_u_udirect dtb_u_u1555) dtb_u_u1557) dtb_u_u1558) dtb_u_u1564) (C_CheckTarget_TargetEntry (dtb_u_u1565))) dtb_u_u1571) in (match dtb_u_u1574 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1575) -> (let dtb_u_u1577 = (Base_dDiag.C_Check_ErrC (dtb_u_u1575)) in dtb_u_u1577)
  | Base_dDiag.C_Check_OkC (dtb_u_u1579) -> (let dtb_u_u1580 = (v_resolvedParts dtb_u_u1579) in (let dtb_u_u1581 = (v_resolvedWarns dtb_u_u1579) in (let dtb_u_u1582 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1580)) in (let dtb_u_u1583 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1582)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1580)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1583) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1584) -> (let dtb_u_u1586 = (Base_dDiag.C_Check_ErrC (dtb_u_u1584)) in dtb_u_u1586)
  | Base_dDiag.C_Check_OkC (dtb_u_u1588) -> (let dtb_u_u1596 = (((((((((((v_splitGenerate_u_udirect dtb_u_u1555) dtb_u_u1556) dtb_u_u1557) dtb_u_u1558) dtb_u_u1564) ((v_unitOwnersOfModules dtb_u_u1582) B_dData_dList.C_List_Nil)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1580)) dtb_u_u1588) dtb_u_u1566) B_dData_dList.C_List_Nil) dtb_u_u1571) in (let dtb_u_u1598 = (match dtb_u_u1596 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1600) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1600))
  | Base_dDiag.C_Check_OkC (dtb_u_u1601) -> (let dtb_u_u1602 = ((B_dData_dList.v_append dtb_u_u1581) (Elab_dTypes.v_dtProgWarnings dtb_u_u1588)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1601; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1588; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1580); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1580); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1602 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1598))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1554 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) _u_ueffTok -> (let dtb_u_u1574 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (match dtb_u_u1574 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1575) -> (let dtb_u_u1577 = (Base_dDiag.C_Check_ErrC (dtb_u_u1575)) in dtb_u_u1577)
  | Base_dDiag.C_Check_OkC (dtb_u_u1579) -> (let dtb_u_u1580 = (v_resolvedParts dtb_u_u1579) in (let dtb_u_u1581 = (v_resolvedWarns dtb_u_u1579) in (let dtb_u_u1582 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1580)) in (let dtb_u_u1583 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1582)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1580)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1583) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1584) -> (let dtb_u_u1586 = (Base_dDiag.C_Check_ErrC (dtb_u_u1584)) in dtb_u_u1586)
  | Base_dDiag.C_Check_OkC (dtb_u_u1588) -> (let dtb_u_u1596 = (((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) ((v_unitOwnersOfModules dtb_u_u1582) B_dData_dList.C_List_Nil)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1580)) dtb_u_u1588) printResult) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u1598 = (match dtb_u_u1596 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1600) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1600))
  | Base_dDiag.C_Check_OkC (dtb_u_u1601) -> (let dtb_u_u1602 = ((B_dData_dList.v_append dtb_u_u1581) (Elab_dTypes.v_dtProgWarnings dtb_u_u1588)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1601; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1588; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1580); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1580); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1602 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1598))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1584 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarnsPair = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (let checked = (B_dData_dTuple_dOps.v_secondOf p) in (let prog = (checked).f_CheckedPackage_checkedProgram in (let warns = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) (((((Driver_dDt_dWarn.v_unusedWarns ctx) (checked).f_CheckedPackage_checkedModules) (v_instSymsOf prog)) (Elab_dTypes.v_dtProgDatas prog)) (Elab_dTypes.v_dtProgDefs prog))) in { B_dData_dTuple.f_Tuple2_t2_u0 = warns; B_dData_dTuple.f_Tuple2_t2_u1 = { checked with f_CheckedPackage_checkedWarnings = warns } }))))

# 1268 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetIncrementalParts = (fun (dtb_u_u1608 : string) (dtb_u_u1609 : string) (dtb_u_u1610 : string) (dtb_u_u1615 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1616 : t_CheckTarget) (dtb_u_u1617 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1618 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1623 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1626 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1608) dtb_u_u1609) dtb_u_u1610) dtb_u_u1615) dtb_u_u1616) dtb_u_u1617) dtb_u_u1618) dtb_u_u1623) in (let dtb_u_u1628 = (match dtb_u_u1626 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1630) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1630))
  | Base_dDiag.C_Check_OkC (dtb_u_u1631) -> (match ((((v_dtIncrementalChecked dtb_u_u1615) dtb_u_u1631) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1615)) (v_resolvedParts dtb_u_u1631)) dtb_u_u1617)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1615)) (v_resolvedParts dtb_u_u1631)) dtb_u_u1618)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1632) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1632))
  | Base_dDiag.C_Check_OkC (dtb_u_u1633) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair dtb_u_u1615) { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u1633).f_CheckedPackage_checkedWarnings; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1633 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1628))))))

# 1268 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetIncrementalParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1626 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) target) depIfaces) cleanIfaces) _u_ueffTok) in (let dtb_u_u1628 = (match dtb_u_u1626 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1630) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1630))
  | Base_dDiag.C_Check_OkC (dtb_u_u1631) -> (match ((((v_dtIncrementalChecked ctx) dtb_u_u1631) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1631)) depIfaces)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1631)) cleanIfaces)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1632) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1632))
  | Base_dDiag.C_Check_OkC (dtb_u_u1633) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u1633).f_CheckedPackage_checkedWarnings; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1633 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1628)))

# 1595 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarns = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check) -> ((Base_dCommon.v_bind r) (fun (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) p))))))

# 1602 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering = (fun (dtb_u_u1637 : string) (dtb_u_u1638 : string) (dtb_u_u1639 : string) (dtb_u_u1644 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1645 : string) -> (Obj.repr ((fun (dtb_u_u1650 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1653 = ((((((v_dtLoad_u_udirect dtb_u_u1637) dtb_u_u1638) dtb_u_u1639) dtb_u_u1644) dtb_u_u1645) dtb_u_u1650) in (let dtb_u_u1655 = (match dtb_u_u1653 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1657) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1657))
  | Base_dDiag.C_Check_OkC (dtb_u_u1658) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u1658))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1655))))))

# 1602 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1653 = ((((((v_dtLoad_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u1655 = (match dtb_u_u1653 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1657) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1657))
  | Base_dDiag.C_Check_OkC (dtb_u_u1658) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u1658))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1655)))

# 1613 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering = (fun (dtb_u_u1659 : string) (dtb_u_u1660 : string) (dtb_u_u1661 : string) (dtb_u_u1666 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1667 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1672 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1675 = ((((((v_dtLoadParts_u_udirect dtb_u_u1659) dtb_u_u1660) dtb_u_u1661) dtb_u_u1666) (C_CheckTarget_TargetModules (dtb_u_u1667))) dtb_u_u1672) in (let dtb_u_u1677 = (match dtb_u_u1675 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1679) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1679))
  | Base_dDiag.C_Check_OkC (dtb_u_u1680) -> (Elab_dDriver.v_elabProgramErrors (v_dtProjectDecls (v_resolvedParts dtb_u_u1680)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1677))))))

# 1613 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1675 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetModules (names))) _u_ueffTok) in (let dtb_u_u1677 = (match dtb_u_u1675 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1679) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1679))
  | Base_dDiag.C_Check_OkC (dtb_u_u1680) -> (Elab_dDriver.v_elabProgramErrors (v_dtProjectDecls (v_resolvedParts dtb_u_u1680)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1677)))

# 1626 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkDtProgramOf = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((Lowering_dProgram.v_checkProgramCodegenOf datas) defs) globals))

# 144 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkDeclsWithWarns = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "decls-ready") else 0) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (_u : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (_u : int) -> decls))))) with
  | Base_dDiag.C_Check_ErrC (dtb__462) -> (Base_dDiag.C_Check_ErrC (dtb__462))
  | Base_dDiag.C_Check_OkC (dtb__463) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb__463)) (Elab_dTypes.v_dtProgDefs dtb__463)) (Elab_dTypes.v_dtProgGlobals dtb__463)) with
  | Base_dDiag.C_Check_ErrC (dtb__464) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb__464)))
  | Base_dDiag.C_Check_OkC (dtb__465) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append loaderWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings dtb__463)) (((((Driver_dDt_dWarn.v_unusedWarns ctx) modules) (v_instSymsOf dtb__463)) (Elab_dTypes.v_dtProgDatas dtb__463)) (Elab_dTypes.v_dtProgDefs dtb__463)))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 171 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPartsWithProgram = (fun (dtb_u_u1699 : string) (dtb_u_u1700 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u1705 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1706 = Obj.obj (dtb_u_u1700) in (let dtb_u_u1708 = (dtb_u_u1706 dtb_u_u1705) in (let dtb_u_u1710 = (match dtb_u_u1708 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1712) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1712))
  | Base_dDiag.C_Check_OkC (dtb_u_u1713) -> (match dtb_u_u1713 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1714; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1715; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1716 } -> (let dtb_u_u1717 = ((v_sealOpaqueDecls dtb_u_u1716) dtb_u_u1715) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u1718 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u1719 : int) -> dtb_u_u1717))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1720) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1720))
  | Base_dDiag.C_Check_OkC (dtb_u_u1721) -> (let dtb_u_u1722 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u1723 = ((B_dData_dList.v_append dtb_u_u1714) (Elab_dTypes.v_dtProgWarnings dtb_u_u1721)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u1724 : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u1721)) (Elab_dTypes.v_dtProgDefs dtb_u_u1721)) (Elab_dTypes.v_dtProgGlobals dtb_u_u1721)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1725) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u1725)))
  | Base_dDiag.C_Check_OkC (dtb_u_u1726) -> (let dtb_u_u1727 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1723; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1721; f_CheckedPackage_checkedModules = dtb_u_u1716; f_CheckedPackage_checkedEntryDecls = dtb_u_u1715; f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1723 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1710)))))))

# 171 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPartsWithProgram_u_udirect = (fun (_upkg : string) (loaded : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u1706 = Obj.obj (loaded) in (let dtb_u_u1708 = (dtb_u_u1706 _u_ueffTok) in (let dtb_u_u1710 = (match dtb_u_u1708 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1712) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1712))
  | Base_dDiag.C_Check_OkC (dtb_u_u1713) -> (match dtb_u_u1713 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1714; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1715; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1716 } -> (let dtb_u_u1717 = ((v_sealOpaqueDecls dtb_u_u1716) dtb_u_u1715) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u1718 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u1719 : int) -> dtb_u_u1717))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1720) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1720))
  | Base_dDiag.C_Check_OkC (dtb_u_u1721) -> (let dtb_u_u1722 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u1723 = ((B_dData_dList.v_append dtb_u_u1714) (Elab_dTypes.v_dtProgWarnings dtb_u_u1721)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u1724 : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u1721)) (Elab_dTypes.v_dtProgDefs dtb_u_u1721)) (Elab_dTypes.v_dtProgGlobals dtb_u_u1721)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1725) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u1725)))
  | Base_dDiag.C_Check_OkC (dtb_u_u1726) -> (let dtb_u_u1727 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1723; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1721; f_CheckedPackage_checkedModules = dtb_u_u1716; f_CheckedPackage_checkedEntryDecls = dtb_u_u1715; f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1723 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1710))))

# 165 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetParts = (fun (dtb_u_u1728 : string) (dtb_u_u1729 : string) (dtb_u_u1730 : string) (dtb_u_u1735 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1736 : t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u1741 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1744 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1735)) (((((v_dtLoadParts dtb_u_u1728) dtb_u_u1729) dtb_u_u1730) dtb_u_u1735) dtb_u_u1736)) dtb_u_u1741) in (let dtb_u_u1746 = ((v_addUnusedWarns dtb_u_u1735) dtb_u_u1744) in dtb_u_u1746))))))

# 165 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) _u_ueffTok -> (let dtb_u_u1744 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (((((v_dtLoadParts nFs) nEnv) nProcess) ctx) target)) _u_ueffTok) in (let dtb_u_u1746 = ((v_addUnusedWarns ctx) dtb_u_u1744) in dtb_u_u1746)))

# 247 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck = (fun (dtb_u_u1748 : string) (dtb_u_u1749 : string) (dtb_u_u1750 : string) (dtb_u_u1755 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1756 : string) -> (Obj.repr ((fun (dtb_u_u1761 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1764 = ((((((v_dtLoadParts_u_udirect dtb_u_u1748) dtb_u_u1749) dtb_u_u1750) dtb_u_u1755) (C_CheckTarget_TargetEntry (dtb_u_u1756))) dtb_u_u1761) in (let dtb_u_u1766 = (match dtb_u_u1764 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1768) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1768))
  | Base_dDiag.C_Check_OkC (dtb_u_u1769) -> (match dtb_u_u1769 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1770; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1771; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1772 } -> (let dtb_u_u1773 = dtb_u_u1772 in (let dtb_u_u1774 = ((v_sealOpaqueDecls dtb_u_u1772) dtb_u_u1771) in ((((v_checkDeclsWithWarns dtb_u_u1755) dtb_u_u1773) dtb_u_u1770) dtb_u_u1774)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1766))))))

# 247 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1764 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u1766 = (match dtb_u_u1764 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1768) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1768))
  | Base_dDiag.C_Check_OkC (dtb_u_u1769) -> (match dtb_u_u1769 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1770; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1771; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1772 } -> (let dtb_u_u1773 = dtb_u_u1772 in (let dtb_u_u1774 = ((v_sealOpaqueDecls dtb_u_u1772) dtb_u_u1771) in ((((v_checkDeclsWithWarns ctx) dtb_u_u1773) dtb_u_u1770) dtb_u_u1774)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1766)))

# 893 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckOursParts = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (match resolved with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__486; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__487; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__488 } -> (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder dtb__488) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) ours)) dtb__487) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let preparedAux = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces) in (let start = (Driver_dDt_dElabStart.v_depStartOf deps) in ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf start)) (B_dData_dTuple_dOps.v_secondOf start)) termRecords) preparedAux) decls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas prog)) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (((v_checkDtProgramOf allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))))) (fun (_u : int) -> (let warns = ((B_dData_dList.v_append dtb__486) (Elab_dTypes.v_dtProgWarnings prog)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = warns; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = prog; f_CheckedPackage_checkedModules = dtb__488; f_CheckedPackage_checkedEntryDecls = dtb__487; f_CheckedPackage_checkedInherited = (v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = warns } })))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 394 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces = (fun (dtb_u_u1795 : string) (dtb_u_u1796 : string) (dtb_u_u1797 : string) (dtb_u_u1802 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1803 : string) (dtb_u_u1804 : string) (dtb_u_u1805 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u1806 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1805)))) else 0) in (Obj.repr ((fun (dtb_u_u1811 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1814 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1795) dtb_u_u1802) dtb_u_u1803) dtb_u_u1804) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1805)) dtb_u_u1811) in (match dtb_u_u1814 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1815) -> (let dtb_u_u1817 = (Base_dDiag.C_Check_ErrC (dtb_u_u1815)) in dtb_u_u1817)
  | Base_dDiag.C_Check_OkC (dtb_u_u1819) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1802)) dtb_u_u1819) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1820; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1821 } -> (let dtb_u_u1822 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1802)) dtb_u_u1821) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1805)) in (let dtb_u_u1823 = (if ((B_dData_dList.v_length dtb_u_u1822) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1822))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1822) = 0) then (let dtb_u_u1825 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1802)) ((v_preloadKeepOf dtb_u_u1805) dtb_u_u1821)) dtb_u_u1820) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1827) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1827))
  | Base_dDiag.C_Check_OkC (dtb_u_u1828) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1802)) (v_resolvedParts dtb_u_u1828)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1805))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1829) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1829))
  | Base_dDiag.C_Check_OkC (dtb_u_u1830) -> (match ((((v_dtCheckOursParts dtb_u_u1802) dtb_u_u1828) dtb_u_u1830) dtb_u_u1805) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1831) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1831))
  | Base_dDiag.C_Check_OkC (dtb_u_u1832) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1832)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1825) else ((Obj.magic ((((((v_dtCheckSource dtb_u_u1795) dtb_u_u1796) dtb_u_u1797) dtb_u_u1802) dtb_u_u1803) dtb_u_u1804)) dtb_u_u1811))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 394 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1806 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u1814 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u1814 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1815) -> (let dtb_u_u1817 = (Base_dDiag.C_Check_ErrC (dtb_u_u1815)) in dtb_u_u1817)
  | Base_dDiag.C_Check_OkC (dtb_u_u1819) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1819) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1820; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1821 } -> (let dtb_u_u1822 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1821) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ifaces)) in (let dtb_u_u1823 = (if ((B_dData_dList.v_length dtb_u_u1822) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1822))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1822) = 0) then (let dtb_u_u1825 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1821)) dtb_u_u1820) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1827) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1827))
  | Base_dDiag.C_Check_OkC (dtb_u_u1828) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1828)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1829) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1829))
  | Base_dDiag.C_Check_OkC (dtb_u_u1830) -> (match ((((v_dtCheckOursParts ctx) dtb_u_u1828) dtb_u_u1830) ifaces) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1831) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1831))
  | Base_dDiag.C_Check_OkC (dtb_u_u1832) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1832)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1825) else ((Obj.magic ((((((v_dtCheckSource nFs) nEnv) nProcess) ctx) label) source)) _u_ueffTok))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1257 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceChecked = (fun (dtb_u_u1833 : string) (dtb_u_u1834 : string) (dtb_u_u1835 : string) (dtb_u_u1840 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1841 : string) (dtb_u_u1842 : string) -> (Obj.repr ((fun (dtb_u_u1847 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1850 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u1833) dtb_u_u1840) dtb_u_u1841) dtb_u_u1842) dtb_u_u1847) in (match dtb_u_u1850 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1851) -> (let dtb_u_u1853 = (Base_dDiag.C_Check_ErrC (dtb_u_u1851)) in dtb_u_u1853)
  | Base_dDiag.C_Check_OkC (dtb_u_u1855) -> (let dtb_u_u1863 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1847) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1840)) (let dtb_u_u1865 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1840)) dtb_u_u1855) in (Obj.repr ((fun (dtb_u_u1866 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1865)))))) dtb_u_u1847))
  | _ -> failwith "DT: impossible branch"
))))))

# 1257 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceChecked_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1850 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (match dtb_u_u1850 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1851) -> (let dtb_u_u1853 = (Base_dDiag.C_Check_ErrC (dtb_u_u1851)) in dtb_u_u1853)
  | Base_dDiag.C_Check_OkC (dtb_u_u1855) -> (let dtb_u_u1863 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (let dtb_u_u1865 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u1855) in (Obj.repr ((fun (dtb_u_u1866 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1865)))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))

# 285 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckModuleFile = (fun (dtb_u_u1867 : string) (dtb_u_u1868 : string) (dtb_u_u1869 : string) (dtb_u_u1874 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1875 : string) -> (Obj.repr ((fun (dtb_u_u1880 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1883 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1867) dtb_u_u1875) dtb_u_u1880) in (let dtb_u_u1891 = (((((((v_dtCheckSourceChecked_u_udirect dtb_u_u1867) dtb_u_u1868) dtb_u_u1869) dtb_u_u1874) dtb_u_u1875) dtb_u_u1883) dtb_u_u1880) in (let dtb_u_u1893 = (match dtb_u_u1891 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1895) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1895))
  | Base_dDiag.C_Check_OkC (dtb_u_u1896) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1896)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1893)))))))

# 285 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckModuleFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (let dtb_u_u1883 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u1891 = (((((((v_dtCheckSourceChecked_u_udirect nFs) nEnv) nProcess) ctx) path) dtb_u_u1883) _u_ueffTok) in (let dtb_u_u1893 = (match dtb_u_u1891 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1895) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1895))
  | Base_dDiag.C_Check_OkC (dtb_u_u1896) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1896)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1893))))

# 1478 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetWithIfacesParts = (fun (dtb_u_u1897 : string) (dtb_u_u1898 : string) (dtb_u_u1899 : string) (dtb_u_u1904 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1905 : t_CheckTarget) (dtb_u_u1906 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1911 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1914 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect dtb_u_u1897) dtb_u_u1898) dtb_u_u1899) dtb_u_u1904) dtb_u_u1905) dtb_u_u1906) dtb_u_u1911) in (let dtb_u_u1916 = (match dtb_u_u1914 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1918) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1918))
  | Base_dDiag.C_Check_OkC (dtb_u_u1919) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1904)) (v_resolvedParts dtb_u_u1919)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1906))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1920) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1920))
  | Base_dDiag.C_Check_OkC (dtb_u_u1921) -> ((Base_dCommon.v_bind ((((v_dtCheckOursParts dtb_u_u1904) dtb_u_u1919) dtb_u_u1921) dtb_u_u1906)) (fun (dtb_u_u1922 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair dtb_u_u1904) dtb_u_u1922)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1916))))))

# 1478 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetWithIfacesParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1914 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) target) ifaces) _u_ueffTok) in (let dtb_u_u1916 = (match dtb_u_u1914 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1918) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1918))
  | Base_dDiag.C_Check_OkC (dtb_u_u1919) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1919)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1920) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1920))
  | Base_dDiag.C_Check_OkC (dtb_u_u1921) -> ((Base_dCommon.v_bind ((((v_dtCheckOursParts ctx) dtb_u_u1919) dtb_u_u1921) ifaces)) (fun (dtb_u_u1922 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) dtb_u_u1922)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1916)))

# 63 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedProgram = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__519; f_CheckedPackage_checkedModules = dtb__520; f_CheckedPackage_checkedEntryDecls = dtb__521; f_CheckedPackage_checkedInherited = dtb__522; f_CheckedPackage_checkedWarnings = dtb__523 } -> dtb__519
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedModules = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__524; f_CheckedPackage_checkedModules = dtb__525; f_CheckedPackage_checkedEntryDecls = dtb__526; f_CheckedPackage_checkedInherited = dtb__527; f_CheckedPackage_checkedWarnings = dtb__528 } -> dtb__525
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedEntryDecls = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__529; f_CheckedPackage_checkedModules = dtb__530; f_CheckedPackage_checkedEntryDecls = dtb__531; f_CheckedPackage_checkedInherited = dtb__532; f_CheckedPackage_checkedWarnings = dtb__533 } -> dtb__531
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedInherited = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__534; f_CheckedPackage_checkedModules = dtb__535; f_CheckedPackage_checkedEntryDecls = dtb__536; f_CheckedPackage_checkedInherited = dtb__537; f_CheckedPackage_checkedWarnings = dtb__538 } -> dtb__537
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedWarnings = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__539; f_CheckedPackage_checkedModules = dtb__540; f_CheckedPackage_checkedEntryDecls = dtb__541; f_CheckedPackage_checkedInherited = dtb__542; f_CheckedPackage_checkedWarnings = dtb__543 } -> dtb__543
  | _ -> failwith "DT: impossible branch"
))

# 560 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaId = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__544; f_GenMeta_genMetaName = dtb__545; f_GenMeta_genMetaKind = dtb__546 } -> dtb__544
  | _ -> failwith "DT: impossible branch"
))

# 561 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaName = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__547; f_GenMeta_genMetaName = dtb__548; f_GenMeta_genMetaKind = dtb__549 } -> dtb__548
  | _ -> failwith "DT: impossible branch"
))

# 562 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaKind = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__550; f_GenMeta_genMetaName = dtb__551; f_GenMeta_genMetaKind = dtb__552 } -> dtb__552
  | _ -> failwith "DT: impossible branch"
))

# 972 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheKey = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__553; f_AuxCache_auxCacheDecls = dtb__554; f_AuxCache_auxCacheStart = dtb__555; f_AuxCache_auxCacheDepCps = dtb__556; f_AuxCache_auxCacheCleanCps = dtb__557 } -> dtb__553
  | _ -> failwith "DT: impossible branch"
))

# 973 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheDecls = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__558; f_AuxCache_auxCacheDecls = dtb__559; f_AuxCache_auxCacheStart = dtb__560; f_AuxCache_auxCacheDepCps = dtb__561; f_AuxCache_auxCacheCleanCps = dtb__562 } -> dtb__559
  | _ -> failwith "DT: impossible branch"
))

# 974 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheStart = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__563; f_AuxCache_auxCacheDecls = dtb__564; f_AuxCache_auxCacheStart = dtb__565; f_AuxCache_auxCacheDepCps = dtb__566; f_AuxCache_auxCacheCleanCps = dtb__567 } -> dtb__565
  | _ -> failwith "DT: impossible branch"
))

# 975 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheDepCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__568; f_AuxCache_auxCacheDecls = dtb__569; f_AuxCache_auxCacheStart = dtb__570; f_AuxCache_auxCacheDepCps = dtb__571; f_AuxCache_auxCacheCleanCps = dtb__572 } -> dtb__571
  | _ -> failwith "DT: impossible branch"
))

# 976 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheCleanCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__573; f_AuxCache_auxCacheDecls = dtb__574; f_AuxCache_auxCacheStart = dtb__575; f_AuxCache_auxCacheDepCps = dtb__576; f_AuxCache_auxCacheCleanCps = dtb__577 } -> dtb__577
  | _ -> failwith "DT: impossible branch"
))

# 1013 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartEc = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__578; f_DtIncrSetup_dsStartGlobals = dtb__579; f_DtIncrSetup_dsTermRecords = dtb__580; f_DtIncrSetup_dsPrepared = dtb__581; f_DtIncrSetup_dsDecls = dtb__582; f_DtIncrSetup_dsWarns = dtb__583; f_DtIncrSetup_dsDepCps = dtb__584; f_DtIncrSetup_dsCleanCps = dtb__585; f_DtIncrSetup_dsNext = dtb__586 } -> dtb__578
  | _ -> failwith "DT: impossible branch"
))

# 1014 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartGlobals = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__587; f_DtIncrSetup_dsStartGlobals = dtb__588; f_DtIncrSetup_dsTermRecords = dtb__589; f_DtIncrSetup_dsPrepared = dtb__590; f_DtIncrSetup_dsDecls = dtb__591; f_DtIncrSetup_dsWarns = dtb__592; f_DtIncrSetup_dsDepCps = dtb__593; f_DtIncrSetup_dsCleanCps = dtb__594; f_DtIncrSetup_dsNext = dtb__595 } -> dtb__588
  | _ -> failwith "DT: impossible branch"
))

# 1015 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsTermRecords = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__596; f_DtIncrSetup_dsStartGlobals = dtb__597; f_DtIncrSetup_dsTermRecords = dtb__598; f_DtIncrSetup_dsPrepared = dtb__599; f_DtIncrSetup_dsDecls = dtb__600; f_DtIncrSetup_dsWarns = dtb__601; f_DtIncrSetup_dsDepCps = dtb__602; f_DtIncrSetup_dsCleanCps = dtb__603; f_DtIncrSetup_dsNext = dtb__604 } -> dtb__598
  | _ -> failwith "DT: impossible branch"
))

# 1016 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsPrepared = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__605; f_DtIncrSetup_dsStartGlobals = dtb__606; f_DtIncrSetup_dsTermRecords = dtb__607; f_DtIncrSetup_dsPrepared = dtb__608; f_DtIncrSetup_dsDecls = dtb__609; f_DtIncrSetup_dsWarns = dtb__610; f_DtIncrSetup_dsDepCps = dtb__611; f_DtIncrSetup_dsCleanCps = dtb__612; f_DtIncrSetup_dsNext = dtb__613 } -> dtb__608
  | _ -> failwith "DT: impossible branch"
))

# 1017 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDecls = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__614; f_DtIncrSetup_dsStartGlobals = dtb__615; f_DtIncrSetup_dsTermRecords = dtb__616; f_DtIncrSetup_dsPrepared = dtb__617; f_DtIncrSetup_dsDecls = dtb__618; f_DtIncrSetup_dsWarns = dtb__619; f_DtIncrSetup_dsDepCps = dtb__620; f_DtIncrSetup_dsCleanCps = dtb__621; f_DtIncrSetup_dsNext = dtb__622 } -> dtb__618
  | _ -> failwith "DT: impossible branch"
))

# 1018 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsWarns = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__623; f_DtIncrSetup_dsStartGlobals = dtb__624; f_DtIncrSetup_dsTermRecords = dtb__625; f_DtIncrSetup_dsPrepared = dtb__626; f_DtIncrSetup_dsDecls = dtb__627; f_DtIncrSetup_dsWarns = dtb__628; f_DtIncrSetup_dsDepCps = dtb__629; f_DtIncrSetup_dsCleanCps = dtb__630; f_DtIncrSetup_dsNext = dtb__631 } -> dtb__628
  | _ -> failwith "DT: impossible branch"
))

# 1019 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDepCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__632; f_DtIncrSetup_dsStartGlobals = dtb__633; f_DtIncrSetup_dsTermRecords = dtb__634; f_DtIncrSetup_dsPrepared = dtb__635; f_DtIncrSetup_dsDecls = dtb__636; f_DtIncrSetup_dsWarns = dtb__637; f_DtIncrSetup_dsDepCps = dtb__638; f_DtIncrSetup_dsCleanCps = dtb__639; f_DtIncrSetup_dsNext = dtb__640 } -> dtb__638
  | _ -> failwith "DT: impossible branch"
))

# 1020 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsCleanCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__641; f_DtIncrSetup_dsStartGlobals = dtb__642; f_DtIncrSetup_dsTermRecords = dtb__643; f_DtIncrSetup_dsPrepared = dtb__644; f_DtIncrSetup_dsDecls = dtb__645; f_DtIncrSetup_dsWarns = dtb__646; f_DtIncrSetup_dsDepCps = dtb__647; f_DtIncrSetup_dsCleanCps = dtb__648; f_DtIncrSetup_dsNext = dtb__649 } -> dtb__648
  | _ -> failwith "DT: impossible branch"
))

# 1021 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsNext = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__650; f_DtIncrSetup_dsStartGlobals = dtb__651; f_DtIncrSetup_dsTermRecords = dtb__652; f_DtIncrSetup_dsPrepared = dtb__653; f_DtIncrSetup_dsDecls = dtb__654; f_DtIncrSetup_dsWarns = dtb__655; f_DtIncrSetup_dsDepCps = dtb__656; f_DtIncrSetup_dsCleanCps = dtb__657; f_DtIncrSetup_dsNext = dtb__658 } -> dtb__658
  | _ -> failwith "DT: impossible branch"
))

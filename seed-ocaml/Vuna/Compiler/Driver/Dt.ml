open Vuna_runtime
type t_CheckedPackage = { f_CheckedPackage_checkedProgram : Elab_dTypes.t_DtProgram; f_CheckedPackage_checkedModules : Loader_dModules.t_Module B_dData_dList.t_List; f_CheckedPackage_checkedEntryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_CheckedPackage_checkedInherited : string B_dData_dList.t_List; f_CheckedPackage_checkedWarnings : Base_dDiag.t_Diagnostic B_dData_dList.t_List }
and t_PreparedTestEntry = { f_PreparedTestEntry_pteKind : string; f_PreparedTestEntry_pteOutput : string; f_PreparedTestEntry_pteParts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2; f_PreparedTestEntry_pteIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List; f_PreparedTestEntry_pteChecked : t_CheckedPackage }
and t_CheckTarget = C_CheckTarget_TargetEntry of (string) | C_CheckTarget_TargetModules of (string B_dData_dList.t_List)
and t_GenMeta = { f_GenMeta_genMetaId : int; f_GenMeta_genMetaName : string; f_GenMeta_genMetaKind : Core_dTerm.t_Term }
and t_AuxCache = { f_AuxCache_auxCacheKey : string; f_AuxCache_auxCacheDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_AuxCache_auxCacheStart : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2; f_AuxCache_auxCacheDepCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_AuxCache_auxCacheCleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List }
and t_DtIncrSetup = { f_DtIncrSetup_dsStartEc : Elab_dTypes.t_Ec; f_DtIncrSetup_dsStartGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_DtIncrSetup_dsTermRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List; f_DtIncrSetup_dsPrepared : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List; f_DtIncrSetup_dsDepCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_DtIncrSetup_dsCleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_DtIncrSetup_dsNext : t_AuxCache B_dData_dMaybe.t_Maybe }

# 93 "Vuna/Compiler/Driver/Dt.vuna"
let v_targetSubject = (fun (mc0 : t_CheckTarget) -> (match mc0 with
  | C_CheckTarget_TargetModules (dtb__0) -> ((B_dData_dString.v_join "\n") dtb__0)
  | C_CheckTarget_TargetEntry (dtb__1) -> dtb__1
  | _ -> failwith "DT: impossible branch"
))

# 98 "Vuna/Compiler/Driver/Dt.vuna"
let v_targetSubjectKind = (fun (mc0 : t_CheckTarget) -> (match mc0 with
  | C_CheckTarget_TargetModules (dtb__2) -> "check-lib"
  | C_CheckTarget_TargetEntry (dtb__3) -> "check"
  | _ -> failwith "DT: impossible branch"
))

# 106 "Vuna/Compiler/Driver/Dt.vuna"
let v_instSymsOf = (fun (program : Elab_dTypes.t_DtProgram) -> ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Elab_dTypes.v_dtProgInsts program)))

# 111 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtProjectDecls = (fun (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> ((Loader_dModules.v_moduleTopoDecls (B_dData_dTuple_dOps.v_firstOf parts)) (B_dData_dTuple_dOps.v_secondOf parts)))

# 140 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadParts = (fun (dtb_u_u9 : string) (dtb_u_u10 : string) (dtb_u_u11 : string) (dtb_u_u16 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u17 : t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u22 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u25 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u22) in (let dtb_u_u31 = Obj.obj ((match dtb_u_u17 with
  | C_CheckTarget_TargetEntry (dtb_u_u33) -> (((Loader_dFlatten.v_loadProject dtb_u_u9) dtb_u_u16) dtb_u_u33)
  | C_CheckTarget_TargetModules (dtb_u_u34) -> (((Loader_dFlatten.v_loadProjectModules dtb_u_u9) dtb_u_u16) dtb_u_u34)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u35 = (dtb_u_u31 dtb_u_u22) in (match dtb_u_u35 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u36) -> (let dtb_u_u38 = (Base_dDiag.C_Check_ErrC (dtb_u_u36)) in dtb_u_u38)
  | Base_dDiag.C_Check_OkC (dtb_u_u40) -> (let dtb_u_u48 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u22) in (let dtb_u_u50 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u16)) dtb_u_u40) in dtb_u_u50))
  | _ -> failwith "DT: impossible branch"
))))))))

# 140 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) _u_ueffTok -> (let dtb_u_u25 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u31 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u33) -> (((Loader_dFlatten.v_loadProject nFs) ctx) dtb_u_u33)
  | C_CheckTarget_TargetModules (dtb_u_u34) -> (((Loader_dFlatten.v_loadProjectModules nFs) ctx) dtb_u_u34)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u35 = (dtb_u_u31 _u_ueffTok) in (match dtb_u_u35 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u36) -> (let dtb_u_u38 = (Base_dDiag.C_Check_ErrC (dtb_u_u36)) in dtb_u_u38)
  | Base_dDiag.C_Check_OkC (dtb_u_u40) -> (let dtb_u_u48 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u50 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u40) in dtb_u_u50))
  | _ -> failwith "DT: impossible branch"
)))))

# 247 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealSpan = { Base_dSource.f_Span_spanFile = "<seal>"; Base_dSource.f_Span_spanStartLine = 1; Base_dSource.f_Span_spanStartCol = 1; Base_dSource.f_Span_spanEndLine = 1; Base_dSource.f_Span_spanEndCol = 1; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }

# 250 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_opaqueSigType = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__14, dtb__15) -> (match dtb__14 with
  | Frontend_dAst.C_Decl_DSig (dtb__16, dtb__17, dtb__18, dtb__19) -> (if (dtb__16 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__18)) else ((v_opaqueSigType mc0) dtb__15))
  | _ -> ((v_opaqueSigType mc0) dtb__15)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 238 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealDeclOf = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (name : string) -> (let ty = (match ((v_opaqueSigType name) decls) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__20) -> dtb__20
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar ("Type", (Frontend_dAst.v_detachedNodeRef v_sealSpan)))
  | _ -> failwith "DT: impossible branch"
) in (Frontend_dAst.C_Decl_DAxiom (("vuna_seal_" ^ name), ty, (Frontend_dAst.v_detachedNodeRef v_sealSpan)))))

# 227 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_sealAbstractAfter = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__21, dtb__22) -> (match dtb__21 with
  | Frontend_dAst.C_Decl_DFun (dtb__23, dtb__24, dtb__25, dtb__26) -> (if ((B_dData_dList.v_memName dtb__23) mc1) then (B_dData_dList.C_List__x58__x58_ (dtb__21, (B_dData_dList.C_List__x58__x58_ (((v_sealDeclOf (B_dData_dList.C_List__x58__x58_ (dtb__21, dtb__22))) dtb__23), ((v_sealAbstractAfter dtb__22) mc1))))) else (B_dData_dList.C_List__x58__x58_ (dtb__21, ((v_sealAbstractAfter dtb__22) mc1))))
  | _ -> (B_dData_dList.C_List__x58__x58_ (dtb__21, ((v_sealAbstractAfter dtb__22) mc1)))
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 217 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealModule = (fun (m : Loader_dModules.t_Module) -> (let decls = (Loader_dModules.v_moduleDeclsOf m) in (let names = (Loader_dModules.v_moduleOpaqueOf m) in (let abstracts = ((B_dData_dList.v_map Loader_dFlatten.v_opaqueBaseName) ((B_dData_dList.v_filter Loader_dFlatten.v_isAbstractOpaqueName) names)) in (let opaques = ((B_dData_dList.v_map Loader_dFlatten.v_opaqueBaseName) ((B_dData_dList.v_filter (fun (n : string) -> (B_dData_dBool.v_not (Loader_dFlatten.v_isAbstractOpaqueName n)))) names)) in (let body = ((v_sealAbstractAfter decls) abstracts) in ((B_dData_dList.v_append body) ((B_dData_dList.v_map (v_sealDeclOf decls)) opaques))))))))

# 213 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealOpaqueDecls = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) (Loader_dModules.v_moduleTopoOrder modules))) entryDecls))

# 286 "Vuna/Compiler/Driver/Dt.vuna"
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

# 279 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFileHasModuleHeader = (fun (dtb_u_u94 : string) (dtb_u_u95 : string) (dtb_u_u96 : string) (dtb_u_u101 : string) -> (Obj.repr ((fun (dtb_u_u106 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u109 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u94) dtb_u_u101) dtb_u_u106) in (let dtb_u_u111 = ((v_dtSourceHasModuleHeader dtb_u_u101) dtb_u_u109) in dtb_u_u111))))))

# 279 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFileHasModuleHeader_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (path : string) _u_ueffTok -> (let dtb_u_u109 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u111 = ((v_dtSourceHasModuleHeader path) dtb_u_u109) in dtb_u_u111)))

# 308 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalFile = (fun (dtb_u_u113 : string) (dtb_u_u114 : string) (dtb_u_u115 : string) (dtb_u_u120 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u121 : string) -> (Obj.repr ((fun (dtb_u_u126 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u129 = ((((((v_dtLoadParts_u_udirect dtb_u_u113) dtb_u_u114) dtb_u_u115) dtb_u_u120) (C_CheckTarget_TargetEntry (dtb_u_u121))) dtb_u_u126) in (let dtb_u_u131 = (match dtb_u_u129 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u133) -> (Base_dDiag.C_Check_ErrC (dtb_u_u133))
  | Base_dDiag.C_Check_OkC (dtb_u_u134) -> (match dtb_u_u134 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u135; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u136; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u137 } -> (let dtb_u_u138 = ((v_sealOpaqueDecls dtb_u_u137) dtb_u_u136) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u138)) Driver_dDt_dInterp.v_evalDtMain))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u131))))))

# 308 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u129 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u131 = (match dtb_u_u129 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u133) -> (Base_dDiag.C_Check_ErrC (dtb_u_u133))
  | Base_dDiag.C_Check_OkC (dtb_u_u134) -> (match dtb_u_u134 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u135; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u136; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u137 } -> (let dtb_u_u138 = ((v_sealOpaqueDecls dtb_u_u137) dtb_u_u136) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u138)) Driver_dDt_dInterp.v_evalDtMain))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u131)))

# 397 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_missingDepModules = (fun (mc0 : string) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__46, dtb__47) -> (if (if ((Loader_dModules.v_modulePackageOf dtb__46) <> mc0) then (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb__46)) mc2)) false) else false) then (B_dData_dList.C_List__x58__x58_ ((Loader_dModules.v_moduleNameOf dtb__46), (((v_missingDepModules mc0) dtb__47) mc2))) else (((v_missingDepModules mc0) dtb__47) mc2))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 637 "Vuna/Compiler/Driver/Dt.vuna"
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

# 645 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_buildPi = (fun (mc0 : Core_dTerm.t_Term B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__54, dtb__55) -> (Core_dTerm.C_Term_TPi ("_", false, Core_dTerm.C_Rig_RigOmega, dtb__54, ((v_buildPi dtb__55) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 624 "Vuna/Compiler/Driver/Dt.vuna"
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

# 659 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findDtDef = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__68, dtb__69) -> (if ((Elab_dTypes.v_dtDefName dtb__68) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__68)) else ((v_findDtDef mc0) dtb__69))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 722 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_pickFreshName = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : int B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__70, dtb__71) -> (let cand = (if (dtb__70 = 0) then mc0 else (String.concat "" [mc0; "_"; (string_of_int dtb__70)])) in (if ((B_dData_dList.v_memName cand) mc1) then (((v_pickFreshName mc0) mc1) dtb__71) else cand))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 719 "Vuna/Compiler/Driver/Dt.vuna"
let v_freshMetaName = (fun (base : string) (taken : string B_dData_dList.t_List) -> (((v_pickFreshName base) taken) (B_dData_dList.C_List__x58__x58_ (0, ((B_dData_dList.v_range 1) 64)))))

# 731 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_substGenMetas = (fun (mc0 : Core_dTerm.t_Term) (mc1 : t_GenMeta B_dData_dList.t_List) (mc2 : int) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__72, dtb__73) -> ((((v_substGenMetas ((((Core_dTerm.v_substMetaVar (dtb__72).f_GenMeta_genMetaId) (dtb__72).f_GenMeta_genMetaName) ((mc2 + 1) - mc3)) mc0)) dtb__73) (mc2 + 1)) mc3)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 736 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_wrapGenMetas = (fun (mc0 : t_GenMeta B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__74, dtb__75) -> (Core_dTerm.C_Term_TPi ((dtb__74).f_GenMeta_genMetaName, true, Core_dTerm.C_Rig_RigOmega, (dtb__74).f_GenMeta_genMetaKind, ((v_wrapGenMetas dtb__75) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 743 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_kindArrows = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__76, dtb__77) -> (Core_dTerm.C_Term_TPi ("_", false, Core_dTerm.C_Rig_RigOmega, (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)), (v_kindArrows dtb__77)))
  | B_dData_dList.C_List_Nil -> (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero))
  | _ -> failwith "DT: impossible branch"
))

# 740 "Vuna/Compiler/Driver/Dt.vuna"
let v_kindOfArity = (fun (k : int) -> (v_kindArrows ((B_dData_dList.v_range 0) k)))

# 748 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_metaIdsOf = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TIf (dtb__78, dtb__79, dtb__80) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__78)) ((B_dData_dList.v_append (v_metaIdsOf dtb__79)) (v_metaIdsOf dtb__80)))
  | Core_dTerm.C_Term_TCase (dtb__81, dtb__82) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__81)) ((B_dData_dList.v_concatMap v_metaIdsOfAlt) dtb__82))
  | Core_dTerm.C_Term_TCon (dtb__83, dtb__84) -> (v_metaIdsOfArgs dtb__84)
  | Core_dTerm.C_Term_TApp (dtb__85, dtb__86, dtb__87, dtb__88) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__85)) (v_metaIdsOf dtb__86))
  | Core_dTerm.C_Term_TLam (dtb__89, dtb__90, dtb__91, dtb__92, dtb__93) -> (let tys = (let nd_uscrut6 = dtb__91 in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__94) -> (match dtb__94 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__95; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__96; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__97 } -> ((B_dData_dList.v_append (v_metaIdsOfMaybe dtb__96)) (v_metaIdsOfMaybe dtb__97))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)) in ((B_dData_dList.v_append tys) (v_metaIdsOf dtb__93)))
  | Core_dTerm.C_Term_TPi (dtb__98, dtb__99, dtb__100, dtb__101, dtb__102) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__101)) (v_metaIdsOf dtb__102))
  | Core_dTerm.C_Term_TMeta (dtb__103) -> (B_dData_dList.C_List__x58__x58_ (dtb__103, B_dData_dList.C_List_Nil))
  | _ -> B_dData_dList.C_List_Nil
))
# 764 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfMaybe = (fun (mc0 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__104) -> (v_metaIdsOf dtb__104)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 768 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfArgs = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__105, dtb__106) -> (match dtb__105 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__107; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__108 } -> ((B_dData_dList.v_append (v_metaIdsOf dtb__107)) (v_metaIdsOfArgs dtb__106))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 772 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfAlt = (fun (mc0 : Core_dTerm.t_CaseAlt) -> (match mc0 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__109; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__110; Core_dTerm.f_CaseAlt_caseAltBody = dtb__111 } -> (v_metaIdsOf dtb__111)
  | _ -> failwith "DT: impossible branch"
))

# 775 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_dedupInts = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__112, dtb__113) -> (if ((Elab_dMeta.v_memMetaId dtb__112) dtb__113) then (v_dedupInts dtb__113) else (B_dData_dList.C_List__x58__x58_ (dtb__112, (v_dedupInts dtb__113))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 812 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_headIsMeta = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TMeta (dtb__114) -> (mc0 = dtb__114)
  | Core_dTerm.C_Term_TApp (dtb__115, dtb__116, dtb__117, dtb__118) -> ((v_headIsMeta mc0) dtb__115)
  | _ -> false
))

# 817 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_spineLen = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__119, dtb__120, dtb__121, dtb__122) -> (1 + (v_spineLen dtb__119))
  | _ -> 0
))

# 809 "Vuna/Compiler/Driver/Dt.vuna"
let v_applyArity = (fun (m : int) (t : Core_dTerm.t_Term) -> (if ((v_headIsMeta m) t) then (v_spineLen t) else 0))

# 821 "Vuna/Compiler/Driver/Dt.vuna"
let v_imax = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 780 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_maxMetaArity = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TIf (dtb__123, dtb__124, dtb__125) -> ((v_imax ((v_maxMetaArity mc0) dtb__123)) ((v_imax ((v_maxMetaArity mc0) dtb__124)) ((v_maxMetaArity mc0) dtb__125)))
  | Core_dTerm.C_Term_TCase (dtb__126, dtb__127) -> ((v_imax ((v_maxMetaArity mc0) dtb__126)) ((v_maxMetaArityAlts mc0) dtb__127))
  | Core_dTerm.C_Term_TCon (dtb__128, dtb__129) -> ((v_maxMetaArityArgs mc0) dtb__129)
  | Core_dTerm.C_Term_TLam (dtb__130, dtb__131, dtb__132, dtb__133, dtb__134) -> (let tys = (let nd_uscrut7 = dtb__132 in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__135) -> (match dtb__135 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__136; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__137; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__138 } -> ((v_imax ((v_maxMetaArityMaybe mc0) dtb__137)) ((v_maxMetaArityMaybe mc0) dtb__138))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
)) in ((v_imax tys) ((v_maxMetaArity mc0) dtb__134)))
  | Core_dTerm.C_Term_TPi (dtb__139, dtb__140, dtb__141, dtb__142, dtb__143) -> ((v_imax ((v_maxMetaArity mc0) dtb__142)) ((v_maxMetaArity mc0) dtb__143))
  | Core_dTerm.C_Term_TApp (dtb__144, dtb__145, dtb__146, dtb__147) -> ((v_imax ((v_applyArity mc0) (Core_dTerm.C_Term_TApp (dtb__144, dtb__145, dtb__146, dtb__147)))) ((v_imax ((v_maxMetaArity mc0) dtb__144)) ((v_maxMetaArity mc0) dtb__145)))
  | _ -> 0
))
# 797 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityMaybe = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__148) -> ((v_maxMetaArity mc0) dtb__148)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))
# 801 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityArgs = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__149, dtb__150) -> (match dtb__149 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__151; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__152 } -> ((v_imax ((v_maxMetaArity mc0) dtb__151)) ((v_maxMetaArityArgs mc0) dtb__150))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 805 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityAlts = (fun (mc0 : int) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__153, dtb__154) -> ((v_imax ((v_maxMetaArity mc0) (Core_dTerm.v_caseAltBody dtb__153))) ((v_maxMetaArityAlts mc0) dtb__154))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 711 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_buildGenMetas = (fun (mc0 : int B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : int) (mc3 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__155, dtb__156) -> (let name = ((v_freshMetaName ("t" ^ (string_of_int mc2))) mc1) in (let kind = (v_kindOfArity ((v_maxMetaArity dtb__155) mc3)) in (B_dData_dList.C_List__x58__x58_ ({ f_GenMeta_genMetaId = dtb__155; f_GenMeta_genMetaName = name; f_GenMeta_genMetaKind = kind }, ((((v_buildGenMetas dtb__156) (B_dData_dList.C_List__x58__x58_ (name, mc1))) (mc2 + 1)) mc3)))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 824 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_listLen = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__157, dtb__158) -> (1 + (v_listLen dtb__158))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 616 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findArity = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__159, dtb__160) -> (match dtb__159 with
  | Frontend_dAst.C_Decl_DFun (dtb__161, dtb__162, dtb__163, dtb__164) -> (if (dtb__161 = mc0) then (B_dData_dMaybe.C_Maybe_Just ((v_listLen dtb__162))) else ((v_findArity mc0) dtb__160))
  | _ -> ((v_findArity mc0) dtb__160)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 608 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_aritiesOf = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__165, dtb__166) -> (match ((v_findArity dtb__165) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err (String.concat "" ["\232\135\170\229\138\168\231\173\190\229\144\141\239\188\154\230\137\190\228\184\141\229\136\176\229\174\154\228\185\137 "; dtb__165; "\239\188\136\233\156\128\232\166\129 DFun\239\188\137"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__167) -> ((Base_dCommon.v_bind ((v_aritiesOf dtb__166) mc1)) (fun (more : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__165; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__167 }, more))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 695 "Vuna/Compiler/Driver/Dt.vuna"
let v_generalizeSignature = (fun (ty : Core_dTerm.t_Term) (taken : string B_dData_dList.t_List) -> (let metas = (v_dedupInts (v_metaIdsOf ty)) in (if ((B_dData_dList.v_length metas) = 0) then (Base_dDiag.C_Check_OkC ((Core_dTerm.v_showTypeSig ty))) else (if ((B_dData_dList.v_length metas) > 8) then (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\231\154\132\231\177\187\229\158\139\229\143\130\230\149\176\232\182\133\232\191\135 8 \228\184\170\239\188\140\232\175\183\229\133\136\229\134\153\231\177\187\229\158\139\231\173\190\229\144\141") else (let entries = ((((v_buildGenMetas metas) taken) 0) ty) in (let total = (v_listLen entries) in (let body = ((((v_substGenMetas ty) entries) 0) total) in (let sigText = (Core_dTerm.v_showTypeSig ((v_wrapGenMetas entries) body)) in (if ((B_dData_dString.v_contains "?") sigText) then (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\231\154\132\231\187\147\230\158\156\228\187\141\229\144\171\230\156\170\232\167\163\229\133\131\229\143\152\233\135\143\239\188\140\232\175\183\229\133\136\229\134\153\231\177\187\229\158\139\231\173\190\229\144\141") else (Base_dDiag.C_Check_OkC (sigText)))))))))))

# 649 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_inferEachType = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Elab_dTypes.t_DtProgram) (mc2 : Elab_dTypes.t_Ec) (mc3 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__168, dtb__169) -> (match ((v_findDtDef dtb__168) (Elab_dTypes.v_dtProgDefs mc1)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err ("\232\135\170\229\138\168\231\173\190\229\144\141\239\188\154\231\178\190\229\140\150\231\187\147\230\158\156\233\135\140\230\137\190\228\184\141\229\136\176\229\174\154\228\185\137 " ^ dtb__168))
  | B_dData_dMaybe.C_Maybe_Just (dtb__170) -> ((Base_dCommon.v_bind ((v_generalizeSignature (((Elab_dMeta.v_zonkTerm mc2) 0) (Elab_dTypes.v_dtDefType dtb__170))) mc3)) (fun (sigText : string) -> ((Base_dCommon.v_bind ((((v_inferEachType dtb__169) mc1) mc2) mc3)) (fun (more : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__168; B_dData_dTuple.f_Tuple2_t2_u1 = sigText }, more))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 867 "Vuna/Compiler/Driver/Dt.vuna"
let v_replExprName = "vuna_repl_expr"

# 871 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitReplExpr = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let nd_uscrut1 = (B_dData_dList.v_reverse decls) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__171, dtb__172) -> (match dtb__171 with
  | Frontend_dAst.C_Decl_DFun (dtb__173, dtb__174, dtb__175, dtb__176) -> (if (dtb__173 = v_replExprName) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse dtb__172); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__175 })) else (Base_dDiag.v_icInternal "REPL expression definition is not last"))
  | _ -> (Base_dDiag.v_icInternal "REPL expression was not parsed as a definition")
)
  | _ -> (Base_dDiag.v_icInternal "REPL expression was not parsed as a definition")
)))

# 891 "Vuna/Compiler/Driver/Dt.vuna"
let v_cachedNamesOne = (fun (cp : Driver_dCache.t_CachedProgram) -> ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) (Driver_dCache.v_cachedDatas cp))) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_map Elab_dTypes.v_dtCtorName) (Elab_dTypes.v_dtDataCtors d)))) (Driver_dCache.v_cachedDatas cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Driver_dCache.v_cachedDefs cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (Driver_dCache.v_cachedGlobals cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Driver_dCache.v_cachedInsts cp))) ((B_dData_dList.v_map Elab_dTypes.v_dtClassName) (Driver_dCache.v_cachedClasses cp))))))))

# 888 "Vuna/Compiler/Driver/Dt.vuna"
let v_cachedNamesOf = (fun (progs : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap v_cachedNamesOne) progs))

# 898 "Vuna/Compiler/Driver/Dt.vuna"
let v_resolvedParts = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__177; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__178; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__179 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__178; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__179 }
  | _ -> failwith "DT: impossible branch"
))

# 664 "Vuna/Compiler/Driver/Dt.vuna"
let v_loadReplDecls = (fun (dtb_u_u357 : string) (dtb_u_u358 : string) (dtb_u_u359 : string) (dtb_u_u364 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u365 : string) -> (Obj.repr ((fun (dtb_u_u370 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u373 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect dtb_u_u357) dtb_u_u364) "<repl>") dtb_u_u365) dtb_u_u370) in (let dtb_u_u375 = (match dtb_u_u373 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u377) -> (Base_dDiag.C_Check_ErrC (dtb_u_u377))
  | Base_dDiag.C_Check_OkC (dtb_u_u378) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u364)) dtb_u_u378) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u379) -> (Base_dDiag.C_Check_ErrC (dtb_u_u379))
  | Base_dDiag.C_Check_OkC (dtb_u_u380) -> (Base_dDiag.C_Check_OkC ((v_dtProjectDecls (v_resolvedParts dtb_u_u380))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u375))))))

# 664 "Vuna/Compiler/Driver/Dt.vuna"
let v_loadReplDecls_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (source : string) _u_ueffTok -> (let dtb_u_u373 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect nFs) ctx) "<repl>") source) _u_ueffTok) in (let dtb_u_u375 = (match dtb_u_u373 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u377) -> (Base_dDiag.C_Check_ErrC (dtb_u_u377))
  | Base_dDiag.C_Check_OkC (dtb_u_u378) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u378) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u379) -> (Base_dDiag.C_Check_ErrC (dtb_u_u379))
  | Base_dDiag.C_Check_OkC (dtb_u_u380) -> (Base_dDiag.C_Check_OkC ((v_dtProjectDecls (v_resolvedParts dtb_u_u380))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u375)))

# 575 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtInferDefTypes = (fun (dtb_u_u381 : string) (dtb_u_u382 : string) (dtb_u_u383 : string) (dtb_u_u388 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u389 : string) (dtb_u_u390 : string B_dData_dList.t_List) (dtb_u_u391 : string) -> (if ((B_dData_dList.v_length dtb_u_u390) = 0) then (let dtb_u_u393 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u394 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u393)))) else (let dtb_u_u395 = ((Frontend_dParser.v_parseSource "<repl>") dtb_u_u391) in (match dtb_u_u395 with
  | Base_dDiag.C_Check_OkC (dtb_u_u396) -> (match dtb_u_u396 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u397; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u398; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u399; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u400; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u401; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u402; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u403 } -> (match dtb_u_u397 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u404) -> (let dtb_u_u406 = (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\228\184\141\230\148\175\230\140\129\230\168\161\229\157\151\230\150\135\228\187\182") in (Obj.repr ((fun (dtb_u_u407 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u406))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_aritiesOf dtb_u_u390) dtb_u_u400) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u408) -> (let dtb_u_u410 = (Base_dDiag.C_Check_ErrC (dtb_u_u408)) in (Obj.repr ((fun (dtb_u_u411 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u410))))
  | Base_dDiag.C_Check_OkC (dtb_u_u412) -> (match (((v_allocTelescopes Elab_dTypes.v_emptyCtx) Elab_dTypes.v_ecEmpty) dtb_u_u412) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u413; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u414 } -> (let dtb_u_u415 = ((B_dData_dList.v_append dtb_u_u413) Elab_dPrelude.v_preludeGlobals) in (Obj.repr ((fun (dtb_u_u420 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u423 = ((((((v_loadReplDecls_u_udirect dtb_u_u381) dtb_u_u382) dtb_u_u383) dtb_u_u388) (String.concat "" [dtb_u_u389; "\n"; dtb_u_u391; "\n"])) dtb_u_u420) in (let dtb_u_u425 = (match dtb_u_u423 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u427) -> (Base_dDiag.C_Check_ErrC (dtb_u_u427))
  | Base_dDiag.C_Check_OkC (dtb_u_u428) -> (match (((Elab_dDriver.v_elabProgramFullWith dtb_u_u414) dtb_u_u415) dtb_u_u428) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u429) -> (Base_dDiag.C_Check_ErrC (dtb_u_u429))
  | Base_dDiag.C_Check_OkC (dtb_u_u430) -> (let dtb_u_u431 = (Frontend_dAst.v_topNames dtb_u_u428) in (match (Elab_dDriver.v_ecOfProgram dtb_u_u430) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u432; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u433 } -> ((((v_inferEachType dtb_u_u390) dtb_u_u430) dtb_u_u432) dtb_u_u431)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u425))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u434) -> (let dtb_u_u436 = (Base_dDiag.C_Check_ErrC (dtb_u_u434)) in (Obj.repr ((fun (dtb_u_u437 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u436))))
  | _ -> failwith "DT: impossible branch"
))))

# 575 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtInferDefTypes_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (targets : string B_dData_dList.t_List) (defSource : string) _u_ueffTok -> (if ((B_dData_dList.v_length targets) = 0) then (let dtb_u_u393 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u393) else (let dtb_u_u395 = ((Frontend_dParser.v_parseSource "<repl>") defSource) in (match dtb_u_u395 with
  | Base_dDiag.C_Check_OkC (dtb_u_u396) -> (match dtb_u_u396 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u397; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u398; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u399; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u400; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u401; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u402; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u403 } -> (match dtb_u_u397 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u404) -> (let dtb_u_u406 = (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\228\184\141\230\148\175\230\140\129\230\168\161\229\157\151\230\150\135\228\187\182") in dtb_u_u406)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_aritiesOf targets) dtb_u_u400) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u408) -> (let dtb_u_u410 = (Base_dDiag.C_Check_ErrC (dtb_u_u408)) in dtb_u_u410)
  | Base_dDiag.C_Check_OkC (dtb_u_u412) -> (match (((v_allocTelescopes Elab_dTypes.v_emptyCtx) Elab_dTypes.v_ecEmpty) dtb_u_u412) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u413; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u414 } -> (let dtb_u_u415 = ((B_dData_dList.v_append dtb_u_u413) Elab_dPrelude.v_preludeGlobals) in (let dtb_u_u423 = ((((((v_loadReplDecls_u_udirect nFs) nEnv) nProcess) ctx) (String.concat "" [program; "\n"; defSource; "\n"])) _u_ueffTok) in (let dtb_u_u425 = (match dtb_u_u423 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u427) -> (Base_dDiag.C_Check_ErrC (dtb_u_u427))
  | Base_dDiag.C_Check_OkC (dtb_u_u428) -> (match (((Elab_dDriver.v_elabProgramFullWith dtb_u_u414) dtb_u_u415) dtb_u_u428) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u429) -> (Base_dDiag.C_Check_ErrC (dtb_u_u429))
  | Base_dDiag.C_Check_OkC (dtb_u_u430) -> (let dtb_u_u431 = (Frontend_dAst.v_topNames dtb_u_u428) in (match (Elab_dDriver.v_ecOfProgram dtb_u_u430) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u432; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u433 } -> ((((v_inferEachType targets) dtb_u_u430) dtb_u_u432) dtb_u_u431)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u425)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u434) -> (let dtb_u_u436 = (Base_dDiag.C_Check_ErrC (dtb_u_u434)) in dtb_u_u436)
  | _ -> failwith "DT: impossible branch"
))))

# 678 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtBindingTypes = (fun (dtb_u_u438 : string) (dtb_u_u439 : string) (dtb_u_u440 : string) (dtb_u_u445 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u446 : string) -> (Obj.repr ((fun (dtb_u_u451 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u454 = ((((((v_loadReplDecls_u_udirect dtb_u_u438) dtb_u_u439) dtb_u_u440) dtb_u_u445) dtb_u_u446) dtb_u_u451) in (let dtb_u_u456 = (match dtb_u_u454 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u458) -> (Base_dDiag.C_Check_ErrC (dtb_u_u458))
  | Base_dDiag.C_Check_OkC (dtb_u_u459) -> (match (Elab_dDriver.v_elabProgramFull dtb_u_u459) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u460) -> (Base_dDiag.C_Check_ErrC (dtb_u_u460))
  | Base_dDiag.C_Check_OkC (dtb_u_u461) -> (match (Elab_dDriver.v_ecOfProgram dtb_u_u461) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u462; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u463 } -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_map (fun (dtb_u_u464 : Elab_dTypes.t_DtDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName dtb_u_u464); B_dData_dTuple.f_Tuple2_t2_u1 = (Core_dTerm.v_showTypeSig (((Elab_dMeta.v_zonkTerm dtb_u_u462) 0) (Elab_dTypes.v_dtDefType dtb_u_u464))) })) (Elab_dTypes.v_dtProgDefs dtb_u_u461))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u456))))))

# 678 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtBindingTypes_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) _u_ueffTok -> (let dtb_u_u454 = ((((((v_loadReplDecls_u_udirect nFs) nEnv) nProcess) ctx) program) _u_ueffTok) in (let dtb_u_u456 = (match dtb_u_u454 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u458) -> (Base_dDiag.C_Check_ErrC (dtb_u_u458))
  | Base_dDiag.C_Check_OkC (dtb_u_u459) -> (match (Elab_dDriver.v_elabProgramFull dtb_u_u459) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u460) -> (Base_dDiag.C_Check_ErrC (dtb_u_u460))
  | Base_dDiag.C_Check_OkC (dtb_u_u461) -> (match (Elab_dDriver.v_ecOfProgram dtb_u_u461) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u462; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u463 } -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_map (fun (dtb_u_u464 : Elab_dTypes.t_DtDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName dtb_u_u464); B_dData_dTuple.f_Tuple2_t2_u1 = (Core_dTerm.v_showTypeSig (((Elab_dMeta.v_zonkTerm dtb_u_u462) 0) (Elab_dTypes.v_dtDefType dtb_u_u464))) })) (Elab_dTypes.v_dtProgDefs dtb_u_u461))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u456)))

# 829 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSource = (fun (dtb_u_u465 : string) (dtb_u_u466 : string) (dtb_u_u467 : string) (dtb_u_u472 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u473 : string) (dtb_u_u474 : string) -> (Obj.repr ((fun (dtb_u_u479 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u482 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u465) dtb_u_u472) dtb_u_u473) dtb_u_u474) dtb_u_u479) in (let dtb_u_u484 = (match dtb_u_u482 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u486) -> (Base_dDiag.C_Check_ErrC (dtb_u_u486))
  | Base_dDiag.C_Check_OkC (dtb_u_u487) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u472)) dtb_u_u487) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u488) -> (Base_dDiag.C_Check_ErrC (dtb_u_u488))
  | Base_dDiag.C_Check_OkC (dtb_u_u489) -> (Elab_dDriver.v_goalsOfProgram (v_dtProjectDecls (v_resolvedParts dtb_u_u489)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u484))))))

# 829 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u482 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u484 = (match dtb_u_u482 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u486) -> (Base_dDiag.C_Check_ErrC (dtb_u_u486))
  | Base_dDiag.C_Check_OkC (dtb_u_u487) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u487) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u488) -> (Base_dDiag.C_Check_ErrC (dtb_u_u488))
  | Base_dDiag.C_Check_OkC (dtb_u_u489) -> (Elab_dDriver.v_goalsOfProgram (v_dtProjectDecls (v_resolvedParts dtb_u_u489)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u484)))

# 843 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabSourceTolerant = (fun (dtb_u_u490 : string) (dtb_u_u491 : string) (dtb_u_u492 : string) (dtb_u_u497 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u498 : string) (dtb_u_u499 : string) -> (Obj.repr ((fun (dtb_u_u504 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u507 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u490) dtb_u_u497) dtb_u_u498) dtb_u_u499) dtb_u_u504) in (let dtb_u_u509 = (match dtb_u_u507 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u511) -> (Base_dDiag.C_Check_ErrC (dtb_u_u511))
  | Base_dDiag.C_Check_OkC (dtb_u_u512) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u497)) dtb_u_u512) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u513) -> (Base_dDiag.C_Check_ErrC (dtb_u_u513))
  | Base_dDiag.C_Check_OkC (dtb_u_u514) -> (Elab_dDriver.v_elabOfProgramTolerant (v_dtProjectDecls (v_resolvedParts dtb_u_u514)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u509))))))

# 843 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabSourceTolerant_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u507 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u509 = (match dtb_u_u507 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u511) -> (Base_dDiag.C_Check_ErrC (dtb_u_u511))
  | Base_dDiag.C_Check_OkC (dtb_u_u512) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u512) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u513) -> (Base_dDiag.C_Check_ErrC (dtb_u_u513))
  | Base_dDiag.C_Check_OkC (dtb_u_u514) -> (Elab_dDriver.v_elabOfProgramTolerant (v_dtProjectDecls (v_resolvedParts dtb_u_u514)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u509)))

# 856 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceTolerant = (fun (dtb_u_u515 : string) (dtb_u_u516 : string) (dtb_u_u517 : string) (dtb_u_u522 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u523 : string) (dtb_u_u524 : string) -> (Obj.repr ((fun (dtb_u_u529 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u532 = (((((((v_dtElabSourceTolerant_u_udirect dtb_u_u515) dtb_u_u516) dtb_u_u517) dtb_u_u522) dtb_u_u523) dtb_u_u524) dtb_u_u529) in (let dtb_u_u534 = (match dtb_u_u532 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u536) -> (Base_dDiag.C_Check_ErrC (dtb_u_u536))
  | Base_dDiag.C_Check_OkC (dtb_u_u537) -> (Base_dDiag.C_Check_OkC ((dtb_u_u537).Elab_dDriver.f_DtElabInfo_dtElabGoals))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u534))))))

# 856 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceTolerant_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u532 = (((((((v_dtElabSourceTolerant_u_udirect nFs) nEnv) nProcess) ctx) label) source) _u_ueffTok) in (let dtb_u_u534 = (match dtb_u_u532 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u536) -> (Base_dDiag.C_Check_ErrC (dtb_u_u536))
  | Base_dDiag.C_Check_OkC (dtb_u_u537) -> (Base_dDiag.C_Check_OkC ((dtb_u_u537).Elab_dDriver.f_DtElabInfo_dtElabGoals))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u534)))

# 902 "Vuna/Compiler/Driver/Dt.vuna"
let v_resolvedWarns = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__232; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__233; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__234 } -> dtb__232
  | _ -> failwith "DT: impossible branch"
))

# 115 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoad = (fun (dtb_u_u542 : string) (dtb_u_u543 : string) (dtb_u_u544 : string) (dtb_u_u549 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u550 : string) -> (let dtb_u_u551 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-start") else 0) in (Obj.repr ((fun (dtb_u_u556 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u559 = ((((Loader_dFlatten.v_loadProject_u_udirect dtb_u_u542) dtb_u_u549) dtb_u_u550) dtb_u_u556) in (let dtb_u_u561 = (match dtb_u_u559 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u563) -> (Base_dDiag.C_Check_ErrC (dtb_u_u563))
  | Base_dDiag.C_Check_OkC (dtb_u_u564) -> (let dtb_u_u565 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-modules-done") else 0) in (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u549)) dtb_u_u564) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u566) -> (Base_dDiag.C_Check_ErrC (dtb_u_u566))
  | Base_dDiag.C_Check_OkC (dtb_u_u567) -> (let dtb_u_u568 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "resolve-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtProjectDecls (v_resolvedParts dtb_u_u567)); B_dData_dTuple.f_Tuple2_t2_u1 = (v_resolvedWarns dtb_u_u567) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u561)))))))

# 115 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoad_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u551 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-start") else 0) in (let dtb_u_u559 = ((((Loader_dFlatten.v_loadProject_u_udirect nFs) ctx) entry) _u_ueffTok) in (let dtb_u_u561 = (match dtb_u_u559 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u563) -> (Base_dDiag.C_Check_ErrC (dtb_u_u563))
  | Base_dDiag.C_Check_OkC (dtb_u_u564) -> (let dtb_u_u565 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-modules-done") else 0) in (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u564) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u566) -> (Base_dDiag.C_Check_ErrC (dtb_u_u566))
  | Base_dDiag.C_Check_OkC (dtb_u_u567) -> (let dtb_u_u568 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "resolve-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtProjectDecls (v_resolvedParts dtb_u_u567)); B_dData_dTuple.f_Tuple2_t2_u1 = (v_resolvedWarns dtb_u_u567) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u561))))

# 906 "Vuna/Compiler/Driver/Dt.vuna"
let v_resolvedDecls = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__241; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__242; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__243 } -> dtb__242
  | _ -> failwith "DT: impossible branch"
))

# 910 "Vuna/Compiler/Driver/Dt.vuna"
let v_resolvedModules = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__244; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__245; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__246 } -> dtb__246
  | _ -> failwith "DT: impossible branch"
))

# 332 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramFull = (fun (dtb_u_u577 : string) (dtb_u_u578 : string) (dtb_u_u579 : string) (dtb_u_u584 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u585 : string) (dtb_u_u586 : string) -> (Obj.repr ((fun (dtb_u_u591 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u594 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect dtb_u_u577) dtb_u_u584) "<repl>") (String.concat "" [dtb_u_u585; "\n"; v_replExprName; " = "; dtb_u_u586; "\n"])) dtb_u_u591) in (let dtb_u_u596 = (match dtb_u_u594 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u598) -> (Base_dDiag.C_Check_ErrC (dtb_u_u598))
  | Base_dDiag.C_Check_OkC (dtb_u_u599) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u584)) dtb_u_u599) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u600) -> (Base_dDiag.C_Check_ErrC (dtb_u_u600))
  | Base_dDiag.C_Check_OkC (dtb_u_u601) -> (match (v_splitReplExpr ((v_sealOpaqueDecls (v_resolvedModules dtb_u_u601)) (v_resolvedDecls dtb_u_u601))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u602) -> (Base_dDiag.C_Check_ErrC (dtb_u_u602))
  | Base_dDiag.C_Check_OkC (dtb_u_u603) -> (match (Elab_dDriver.v_elabProgramFull (B_dData_dTuple_dOps.v_firstOf dtb_u_u603)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u604) -> (Base_dDiag.C_Check_ErrC (dtb_u_u604))
  | Base_dDiag.C_Check_OkC (dtb_u_u605) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u605; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u603) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u596))))))

# 332 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u594 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect nFs) ctx) "<repl>") (String.concat "" [program; "\n"; v_replExprName; " = "; exprSource; "\n"])) _u_ueffTok) in (let dtb_u_u596 = (match dtb_u_u594 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u598) -> (Base_dDiag.C_Check_ErrC (dtb_u_u598))
  | Base_dDiag.C_Check_OkC (dtb_u_u599) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u599) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u600) -> (Base_dDiag.C_Check_ErrC (dtb_u_u600))
  | Base_dDiag.C_Check_OkC (dtb_u_u601) -> (match (v_splitReplExpr ((v_sealOpaqueDecls (v_resolvedModules dtb_u_u601)) (v_resolvedDecls dtb_u_u601))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u602) -> (Base_dDiag.C_Check_ErrC (dtb_u_u602))
  | Base_dDiag.C_Check_OkC (dtb_u_u603) -> (match (Elab_dDriver.v_elabProgramFull (B_dData_dTuple_dOps.v_firstOf dtb_u_u603)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u604) -> (Base_dDiag.C_Check_ErrC (dtb_u_u604))
  | Base_dDiag.C_Check_OkC (dtb_u_u605) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u605; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u603) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u596)))

# 351 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExpr = (fun (dtb_u_u606 : string) (dtb_u_u607 : string) (dtb_u_u608 : string) (dtb_u_u613 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u614 : string) (dtb_u_u615 : string) -> (Obj.repr ((fun (dtb_u_u620 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u623 = (((((((v_replProgramFull_u_udirect dtb_u_u606) dtb_u_u607) dtb_u_u608) dtb_u_u613) dtb_u_u614) dtb_u_u615) dtb_u_u620) in (let dtb_u_u625 = (match dtb_u_u623 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u627) -> (Base_dDiag.C_Check_ErrC (dtb_u_u627))
  | Base_dDiag.C_Check_OkC (dtb_u_u628) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u628)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u628))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u625))))))

# 351 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExpr_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u623 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u625 = (match dtb_u_u623 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u627) -> (Base_dDiag.C_Check_ErrC (dtb_u_u627))
  | Base_dDiag.C_Check_OkC (dtb_u_u628) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u628)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u628))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u625)))

# 364 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfo = (fun (dtb_u_u629 : string) (dtb_u_u630 : string) (dtb_u_u631 : string) (dtb_u_u636 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u637 : string) (dtb_u_u638 : string) -> (Obj.repr ((fun (dtb_u_u643 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u646 = (((((((v_replProgramFull_u_udirect dtb_u_u629) dtb_u_u630) dtb_u_u631) dtb_u_u636) dtb_u_u637) dtb_u_u638) dtb_u_u643) in (let dtb_u_u648 = (match dtb_u_u646 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u650) -> (Base_dDiag.C_Check_ErrC (dtb_u_u650))
  | Base_dDiag.C_Check_OkC (dtb_u_u651) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u651)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u651))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u648))))))

# 364 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfo_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u646 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u648 = (match dtb_u_u646 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u650) -> (Base_dDiag.C_Check_ErrC (dtb_u_u650))
  | Base_dDiag.C_Check_OkC (dtb_u_u651) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u651)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u651))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u648)))

# 376 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSource = (fun (dtb_u_u652 : string) (dtb_u_u653 : string) (dtb_u_u654 : string) (dtb_u_u659 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u660 : string) (dtb_u_u661 : string) -> (Obj.repr ((fun (dtb_u_u666 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u669 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u652) dtb_u_u659) dtb_u_u660) dtb_u_u661) dtb_u_u666) in (let dtb_u_u671 = (match dtb_u_u669 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u673) -> (Base_dDiag.C_Check_ErrC (dtb_u_u673))
  | Base_dDiag.C_Check_OkC (dtb_u_u674) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u659)) dtb_u_u674) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u675) -> (Base_dDiag.C_Check_ErrC (dtb_u_u675))
  | Base_dDiag.C_Check_OkC (dtb_u_u676) -> (match (Elab_dDriver.v_elabProgramFull ((v_sealOpaqueDecls (v_resolvedModules dtb_u_u676)) (v_resolvedDecls dtb_u_u676))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u677) -> (Base_dDiag.C_Check_ErrC (dtb_u_u677))
  | Base_dDiag.C_Check_OkC (dtb_u_u678) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append (v_resolvedWarns dtb_u_u676)) (Elab_dTypes.v_dtProgWarnings dtb_u_u678))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u671))))))

# 376 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u669 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u671 = (match dtb_u_u669 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u673) -> (Base_dDiag.C_Check_ErrC (dtb_u_u673))
  | Base_dDiag.C_Check_OkC (dtb_u_u674) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u674) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u675) -> (Base_dDiag.C_Check_ErrC (dtb_u_u675))
  | Base_dDiag.C_Check_OkC (dtb_u_u676) -> (match (Elab_dDriver.v_elabProgramFull ((v_sealOpaqueDecls (v_resolvedModules dtb_u_u676)) (v_resolvedDecls dtb_u_u676))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u677) -> (Base_dDiag.C_Check_ErrC (dtb_u_u677))
  | Base_dDiag.C_Check_OkC (dtb_u_u678) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append (v_resolvedWarns dtb_u_u676)) (Elab_dTypes.v_dtProgWarnings dtb_u_u678))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u671)))

# 977 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabFullWithPrepared = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (termRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Elab_dRecords.v_prepareDeclsWithRecords termRecords) ((Elab_dDriver.v_maybeAddHasFieldInstances startGlobals) decls))) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__273; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__274 } -> ((Base_dCommon.v_bind (Elab_dDerive.v_expandDerivings dtb__274)) (fun (ds2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((((Elab_dDriver.v_elabProgramGoWithAux startEc) startGlobals) dtb__273) (Driver_dOwner.v_terminationContext preparedAux)) ds2)))
  | _ -> failwith "DT: impossible branch"
))))

# 999 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxKeyOne = (fun (m : Driver_dIface.t_ModuleState) -> (String.concat "" [(Driver_dIface.v_msNameOf m); ":"; (Driver_dIface.v_msIfaceHashOf m)]))

# 1002 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtAuxKey = (fun (pkg : string) (deps : Driver_dIface.t_ModuleState B_dData_dList.t_List) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (string_of_int (Driver_dIface.v_hashTextStrong (String.concat "" ["aux|"; pkg; "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) deps)); "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) clean))]))))

# 1007 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtAuxOfCache = (fun (mc0 : string) (mc1 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__275) -> (if ((dtb__275).f_AuxCache_auxCacheKey = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__275)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 434 "Vuna/Compiler/Driver/Dt.vuna"
let v_replCheckPartsAux = (fun (start : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (pkgName : string) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let oursOnly = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let ownDecls = ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) oursOnly) in (let sourceDecls = ((B_dData_dList.v_append ownDecls) (B_dData_dTuple_dOps.v_firstOf parts)) in (let key = (((v_dtAuxKey pkgName) ifaces) B_dData_dList.C_List_Nil) in (let cacheable = ((B_dData_dList.v_length ifaces) > 0) in (let cachedDecls = (if cacheable then ((v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let prepared = (match cachedDecls with
  | B_dData_dMaybe.C_Maybe_Just (dtb__276) -> (Base_dDiag.C_Check_OkC ((dtb__276).f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces)))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (v_splitReplExpr sourceDecls)) (fun (p : (Frontend_dAst.t_Decl B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf start)) (B_dData_dTuple_dOps.v_secondOf start)) termRecords) preparedAux) (B_dData_dTuple_dOps.v_firstOf p))) (fun (prog : Elab_dTypes.t_DtProgram) -> (let depDatas = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps) in (let depDefs = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps) in (let depGlobals = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) deps) in (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append depDatas) (Elab_dTypes.v_dtProgDatas prog)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append depDefs) (Elab_dTypes.v_dtProgDefs prog)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append depGlobals) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = assembled; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) }; B_dData_dTuple.f_Tuple2_t2_u1 = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ f_AuxCache_auxCacheKey = key; f_AuxCache_auxCacheDecls = preparedAux; f_AuxCache_auxCacheStart = { B_dData_dTuple.f_Tuple2_t2_u0 = Elab_dTypes.v_ecEmpty; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }; f_AuxCache_auxCacheDepCps = B_dData_dList.C_List_Nil; f_AuxCache_auxCacheCleanCps = B_dData_dList.C_List_Nil })) else B_dData_dMaybe.C_Maybe_Nothing) }))))))))))))))))))))))

# 1012 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedOfCore = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__277; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__278; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__279 } -> dtb__278
  | _ -> failwith "DT: impossible branch"
))

# 1044 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalSetup = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let parts = (v_resolvedParts resolved) in (let loaderWarns = (v_resolvedWarns resolved) in (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let cleanNames = (Driver_dIface.v_moduleNamesOf cleanIfaces) in (let dirtyOurs = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) cleanNames)) false))) ours) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) dirtyOurs)) (B_dData_dTuple_dOps.v_firstOf parts)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.clean") (B_dData_dList.v_length cleanIfaces)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.dirty") (B_dData_dList.v_length dirtyOurs)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.decls") (B_dData_dList.v_length decls)) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in (let key = (((v_dtAuxKey pkgName) depIfaces) cleanIfaces) in (let cacheable = ((bi_natAdd (B_dData_dList.v_length depIfaces) (B_dData_dList.v_length cleanIfaces)) > 0) in (let hit = (if cacheable then ((v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let depCps = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__283) -> (dtb__283).f_AuxCache_auxCacheDepCps
  | B_dData_dMaybe.C_Maybe_Nothing -> (Driver_dDt_dElabStart.v_depProgramsOf depIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let cleanCps = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__282) -> (dtb__282).f_AuxCache_auxCacheCleanCps
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_map Driver_dIface.v_msCachedOf) cleanIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let ifacePrepared = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in (let start = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__281) -> (dtb__281).f_AuxCache_auxCacheStart
  | B_dData_dMaybe.C_Maybe_Nothing -> (Driver_dDt_dElabStart.v_depStartOf ((B_dData_dList.v_append depCps) cleanCps))
  | _ -> failwith "DT: impossible branch"
) in (let prepared = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__280) -> (Base_dDiag.C_Check_OkC ((dtb__280).f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (ifacePrepared))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let next = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ f_AuxCache_auxCacheKey = key; f_AuxCache_auxCacheDecls = preparedAux; f_AuxCache_auxCacheStart = start; f_AuxCache_auxCacheDepCps = depCps; f_AuxCache_auxCacheCleanCps = cleanCps })) else B_dData_dMaybe.C_Maybe_Nothing) in (Base_dDiag.C_Check_OkC ({ f_DtIncrSetup_dsStartEc = (B_dData_dTuple_dOps.v_firstOf start); f_DtIncrSetup_dsStartGlobals = (B_dData_dTuple_dOps.v_secondOf start); f_DtIncrSetup_dsTermRecords = termRecords; f_DtIncrSetup_dsPrepared = preparedAux; f_DtIncrSetup_dsDecls = decls; f_DtIncrSetup_dsWarns = loaderWarns; f_DtIncrSetup_dsDepCps = depCps; f_DtIncrSetup_dsCleanCps = cleanCps; f_DtIncrSetup_dsNext = next }))))))))))))))))))))))))))

# 1107 "Vuna/Compiler/Driver/Dt.vuna"
let v_incrementalUnusedWarns = (fun (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc4 : string B_dData_dMaybe.t_Maybe) (mc5 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__284) -> ((B_dData_dList.v_filter (fun (d : Base_dDiag.t_Diagnostic) -> ((Base_dDiag.v_diagFileOf d) = dtb__284))) (((((Driver_dDt_dWarn.v_unusedWarns mc0) mc1) mc2) mc3) mc5))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1113 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabIncrementalCore = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.setup") (fun (_u : int) -> (((((v_dtIncrementalSetup ctx) resolved) depIfaces) cleanIfaces) cache)))) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.elab") (fun (_u : int) -> ((((Elab_dDriver.v_elabInfoWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsDecls)))) (fun (info : Elab_dDriver.t_DtElabInfo) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = info; B_dData_dTuple.f_Tuple2_t2_u1 = (s).f_DtIncrSetup_dsNext })))))))

# 1170 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckScoped = (fun (allDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (((Lowering_dProgram.v_checkProgramCodegenOf allDatas) defs) globals))))

# 1126 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFinishPackageScoped = (fun (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (next : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) cleanCps)) (Elab_dTypes.v_dtProgDefs prog))); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) cleanCps)) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (let checked = { f_CheckedPackage_checkedProgram = assembled; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf depCps); f_CheckedPackage_checkedWarnings = warns } in (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in ((Base_dCommon.v_bind (((v_dtCheckScoped allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just (checked)); B_dData_dTuple.f_Tuple2_t2_u1 = next })))))))))

# 1152 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFinishScoped = (fun (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in (let newDefs = (Elab_dTypes.v_dtProgDefs prog) in ((Base_dCommon.v_bind (((v_dtCheckScoped allDatas) newDefs) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = cache })))))))

# 1091 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalCheckedCore = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind (((((v_dtIncrementalSetup ctx) resolved) depIfaces) cleanIfaces) cache)) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsPrepared) (s).f_DtIncrSetup_dsDecls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let warns = ((B_dData_dList.v_append (s).f_DtIncrSetup_dsWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings prog)) ((((((v_incrementalUnusedWarns ctx) (v_resolvedModules resolved)) (v_instSymsOf prog)) (Elab_dTypes.v_dtProgDatas prog)) unusedFile) (Elab_dTypes.v_dtProgDefs prog)))) in ((Base_dCommon.v_bind (if needPackage then ((((((v_dtFinishPackageScoped (s).f_DtIncrSetup_dsWarns) (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (v_resolvedParts resolved)) (s).f_DtIncrSetup_dsNext) else ((((v_dtFinishScoped (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (s).f_DtIncrSetup_dsNext))) (fun (r : (t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = warns; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf r); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf r) }))))))))))

# 1015 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalChecked = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((((v_dtIncrementalCheckedCore ctx) resolved) depIfaces) cleanIfaces) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing)) (fun (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3) -> (match (v_checkedOfCore r) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__285) -> (Base_dDiag.C_Check_OkC (dtb__285))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "incremental check produced no package")
  | _ -> failwith "DT: impossible branch"
))))

# 1310 "Vuna/Compiler/Driver/Dt.vuna"
let v_findModuleNameField = (fun (i : Frontend_dAst.t_Import) -> (i).Frontend_dAst.f_Import_importName)

# 1315 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findModuleIface = (fun (mc0 : string) (mc1 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__286, dtb__287) -> (if ((Driver_dIface.v_msNameOf dtb__286) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__286)) else ((v_findModuleIface mc0) dtb__287))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1320 "Vuna/Compiler/Driver/Dt.vuna"
let v_ownersOfModule = (fun (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (m : Loader_dModules.t_Module) -> (match ((v_findModuleIface (Loader_dModules.v_moduleNameOf m)) ifaces) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__288) -> ((Driver_dOwner.v_unitOwnersOfCached (Loader_dModules.v_moduleNameOf m)) (Driver_dIface.v_msCachedOf dtb__288))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Driver_dOwner.v_unitOwnersOfDecls (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleDeclsOf m))
  | _ -> failwith "DT: impossible branch"
))

# 1326 "Vuna/Compiler/Driver/Dt.vuna"
let v_unitOwnersOfModules = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> ((B_dData_dList.v_map (v_ownersOfModule ifaces)) modules))

# 1331 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) -> (let roots = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) in (let cdir = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in (((((((((Driver_dSplitGen.v_generateDtSplitProgram nFs) moduleParts) entryDecls) prog) printResult) roots) cdir) extraDefLocs) reuse)))))

# 1331 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u838 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) in (let dtb_u_u839 = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let dtb_u_u840 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in ((Obj.magic (((((((((Driver_dSplitGen.v_generateDtSplitProgram nFs) moduleParts) entryDecls) prog) printResult) dtb_u_u838) dtb_u_u839) extraDefLocs) reuse)) _u_ueffTok)))))

# 1339 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental = (fun (dtb_u_u841 : string) (dtb_u_u842 : string) (dtb_u_u843 : string) (dtb_u_u844 : string) (dtb_u_u850 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u851 : string) (dtb_u_u852 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (dtb_u_u853 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u854 : t_CheckedPackage) (dtb_u_u855 : bool) (dtb_u_u856 : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (dtb_u_u857 : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) -> (let dtb_u_u858 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u852)) in (let dtb_u_u859 = ((v_unitOwnersOfModules dtb_u_u858) dtb_u_u853) in (Obj.repr ((fun (dtb_u_u864 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u867 = ((((((((((((v_splitGenerate_u_udirect dtb_u_u841) dtb_u_u842) dtb_u_u843) dtb_u_u844) dtb_u_u850) dtb_u_u859) (B_dData_dTuple_dOps.v_firstOf dtb_u_u852)) (dtb_u_u854).f_CheckedPackage_checkedProgram) dtb_u_u855) dtb_u_u856) dtb_u_u857) dtb_u_u864) in (let dtb_u_u869 = (match dtb_u_u867 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u871) -> (Base_dDiag.C_Check_ErrC (dtb_u_u871))
  | Base_dDiag.C_Check_OkC (dtb_u_u872) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u872; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u854 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u869))))))))

# 1339 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (_uentry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (checked : t_CheckedPackage) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u858 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let dtb_u_u859 = ((v_unitOwnersOfModules dtb_u_u858) ifaces) in (let dtb_u_u867 = ((((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u859) (B_dData_dTuple_dOps.v_firstOf parts)) (checked).f_CheckedPackage_checkedProgram) printResult) extraDefLocs) reuse) _u_ueffTok) in (let dtb_u_u869 = (match dtb_u_u867 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u871) -> (Base_dDiag.C_Check_ErrC (dtb_u_u871))
  | Base_dDiag.C_Check_OkC (dtb_u_u872) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u872; B_dData_dTuple.f_Tuple2_t2_u1 = checked }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u869)))))

# 1362 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPrepared = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (pte : t_PreparedTestEntry) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) -> ((((((((((((v_dtGenerateIncremental nFs) nConsole) nEnv) nProcess) ctx) entry) (pte).f_PreparedTestEntry_pteParts) (pte).f_PreparedTestEntry_pteIfaces) (pte).f_PreparedTestEntry_pteChecked) false) B_dData_dList.C_List_Nil) reuse))

# 1362 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPrepared_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (pte : t_PreparedTestEntry) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic ((((((((((((v_dtGenerateIncremental nFs) nConsole) nEnv) nProcess) ctx) entry) (pte).f_PreparedTestEntry_pteParts) (pte).f_PreparedTestEntry_pteIfaces) (pte).f_PreparedTestEntry_pteChecked) false) B_dData_dList.C_List_Nil) reuse)) _u_ueffTok))

# 1389 "Vuna/Compiler/Driver/Dt.vuna"
let v_importsOfModuleNames = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append (m).Loader_dModules.f_Module_moduleImportsOf) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 1398 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_importsEdgeCount = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__293, dtb__294) -> ((B_dData_dList.v_length (v_importsOfModuleNames dtb__293)) + (v_importsEdgeCount dtb__294))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1395 "Vuna/Compiler/Driver/Dt.vuna"
let v_closureFuel = (fun (mods : Loader_dModules.t_Module B_dData_dList.t_List) (starts : string B_dData_dList.t_List) -> ((((B_dData_dList.v_length starts) + (B_dData_dList.v_length mods)) + (v_importsEdgeCount mods)) + 1))

# 1402 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_closureGo = (fun (mc0 : int) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__295, dtb__296) -> (if (mc0 <= 0) then mc2 else (if ((B_dData_dList.v_memName dtb__295) mc2) then ((((v_closureGo mc0) mc1) mc2) dtb__296) else (match ((Loader_dModules.v_findModule mc1) dtb__295) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__295, mc2))) dtb__296)
  | B_dData_dMaybe.C_Maybe_Just (dtb__297) -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__295, mc2))) ((B_dData_dList.v_append dtb__296) (v_importsOfModuleNames dtb__297)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1414 "Vuna/Compiler/Driver/Dt.vuna"
let v_filterProjectToImports = (fun (mc0 : string) (mc1 : Loader_dModules.t_Project) -> (match mc1 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__298; Loader_dModules.f_Project_projectEntryImports = dtb__299; Loader_dModules.f_Project_projectImplicitImports = dtb__300; Loader_dModules.f_Project_projectModules = dtb__301; Loader_dModules.f_Project_projectEntryPkg = dtb__302; Loader_dModules.f_Project_projectEntryFixities = dtb__303; Loader_dModules.f_Project_projectEntryName = dtb__304; Loader_dModules.f_Project_projectEntryModule = dtb__305; Loader_dModules.f_Project_projectEntryFacts = dtb__306 } -> (let entryStarts = ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append dtb__299) dtb__300)) in (let ownNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = mc0))) dtb__301)) in (let starts = ((B_dData_dList.v_append entryStarts) ownNames) in (let closed = ((((v_closureGo ((v_closureFuel dtb__301) starts)) dtb__301) B_dData_dList.C_List_Nil) starts) in (let kept = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) closed))) dtb__301) in { B_dData_dTuple.f_Tuple2_t2_u0 = { Loader_dModules.f_Project_projectEntryDecls = dtb__298; Loader_dModules.f_Project_projectEntryImports = dtb__299; Loader_dModules.f_Project_projectImplicitImports = dtb__300; Loader_dModules.f_Project_projectModules = kept; Loader_dModules.f_Project_projectEntryPkg = dtb__302; Loader_dModules.f_Project_projectEntryFixities = dtb__303; Loader_dModules.f_Project_projectEntryName = dtb__304; Loader_dModules.f_Project_projectEntryModule = dtb__305; Loader_dModules.f_Project_projectEntryFacts = dtb__306 }; B_dData_dTuple.f_Tuple2_t2_u1 = kept })))))
  | _ -> failwith "DT: impossible branch"
))

# 1424 "Vuna/Compiler/Driver/Dt.vuna"
let v_preloadKeepOf = (fun (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (mods : Loader_dModules.t_Module B_dData_dList.t_List) -> ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) mods)))) ifaces)))

# 954 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsIncremental = (fun (dtb_u_u920 : string) (dtb_u_u921 : string) (dtb_u_u922 : string) (dtb_u_u927 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u928 : t_CheckTarget) (dtb_u_u929 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u930 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u931 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u929)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u930))) in (let dtb_u_u932 = ((B_dData_dList.v_append dtb_u_u929) dtb_u_u930) in (Obj.repr ((fun (dtb_u_u937 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u940 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u937) in (let dtb_u_u946 = Obj.obj ((match dtb_u_u928 with
  | C_CheckTarget_TargetEntry (dtb_u_u948) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded dtb_u_u920) dtb_u_u927) dtb_u_u948) dtb_u_u931)
  | C_CheckTarget_TargetModules (dtb_u_u949) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded dtb_u_u920) dtb_u_u927) dtb_u_u949) dtb_u_u931)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u950 = (dtb_u_u946 dtb_u_u937) in (match dtb_u_u950 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u951) -> (let dtb_u_u953 = (Base_dDiag.C_Check_ErrC (dtb_u_u951)) in dtb_u_u953)
  | Base_dDiag.C_Check_OkC (dtb_u_u955) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u927)) dtb_u_u955) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u956; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u957 } -> (let dtb_u_u965 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u937) in (let dtb_u_u967 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u927)) ((v_preloadKeepOf dtb_u_u932) dtb_u_u957)) dtb_u_u956) in dtb_u_u967))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 954 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u931 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u932 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u940 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u946 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u948) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded nFs) ctx) dtb_u_u948) dtb_u_u931)
  | C_CheckTarget_TargetModules (dtb_u_u949) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded nFs) ctx) dtb_u_u949) dtb_u_u931)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u950 = (dtb_u_u946 _u_ueffTok) in (match dtb_u_u950 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u951) -> (let dtb_u_u953 = (Base_dDiag.C_Check_ErrC (dtb_u_u951)) in dtb_u_u953)
  | Base_dDiag.C_Check_OkC (dtb_u_u955) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u955) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u956; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u957 } -> (let dtb_u_u965 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u967 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u932) dtb_u_u957)) dtb_u_u956) in dtb_u_u967))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1428 "Vuna/Compiler/Driver/Dt.vuna"
let v_materializedDeps = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let depNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) <> pkg))) (B_dData_dTuple_dOps.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) depNames))) ifaces)))

# 478 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux = (fun (dtb_u_u975 : string) (dtb_u_u976 : string) (dtb_u_u977 : string) (dtb_u_u978 : string) (dtb_u_u979 : string) (dtb_u_u986 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u987 : string) (dtb_u_u988 : string) (dtb_u_u989 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u990 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u991 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u989)))) else 0) in (let dtb_u_u992 = (String.concat "" [dtb_u_u987; "\n"; v_replExprName; " = "; dtb_u_u988; "\n"]) in (Obj.repr ((fun (dtb_u_u997 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1000 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect dtb_u_u975) dtb_u_u986) "<repl>") dtb_u_u992) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u989)) dtb_u_u997) in (match dtb_u_u1000 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1001) -> (let dtb_u_u1003 = (Base_dDiag.C_Check_ErrC (dtb_u_u1001)) in dtb_u_u1003)
  | Base_dDiag.C_Check_OkC (dtb_u_u1005) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u986)) dtb_u_u1005) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1006; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1007 } -> (let dtb_u_u1008 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u986)) dtb_u_u1007) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u989)) in (let dtb_u_u1009 = (if ((B_dData_dList.v_length dtb_u_u1008) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1008))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1008) = 0) then (let dtb_u_u1011 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u986)) ((v_preloadKeepOf dtb_u_u989) dtb_u_u1007)) dtb_u_u1006) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1013) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1013))
  | Base_dDiag.C_Check_OkC (dtb_u_u1014) -> (let dtb_u_u1015 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u986)) (v_resolvedParts dtb_u_u1014)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u989))) in ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u1015)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u986)) dtb_u_u1015) (v_resolvedParts dtb_u_u1014)) dtb_u_u989) dtb_u_u990))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1011) else (let dtb_u_u1023 = (((((((v_replProgramFull_u_udirect dtb_u_u975) dtb_u_u976) dtb_u_u977) dtb_u_u986) dtb_u_u987) dtb_u_u988) dtb_u_u997) in (let dtb_u_u1025 = (match dtb_u_u1023 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1027) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1027))
  | Base_dDiag.C_Check_OkC (dtb_u_u1028) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1028; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u990 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1025)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))

# 478 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u991 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u992 = (String.concat "" [program; "\n"; v_replExprName; " = "; exprSource; "\n"]) in (let dtb_u_u1000 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) "<repl>") dtb_u_u992) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u1000 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1001) -> (let dtb_u_u1003 = (Base_dDiag.C_Check_ErrC (dtb_u_u1001)) in dtb_u_u1003)
  | Base_dDiag.C_Check_OkC (dtb_u_u1005) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1005) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1006; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1007 } -> (let dtb_u_u1008 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1007) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ifaces)) in (let dtb_u_u1009 = (if ((B_dData_dList.v_length dtb_u_u1008) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1008))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1008) = 0) then (let dtb_u_u1011 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1007)) dtb_u_u1006) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1013) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1013))
  | Base_dDiag.C_Check_OkC (dtb_u_u1014) -> (let dtb_u_u1015 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1014)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u1015)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1015) (v_resolvedParts dtb_u_u1014)) ifaces) cache))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1011) else (let dtb_u_u1023 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u1025 = (match dtb_u_u1023 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1027) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1027))
  | Base_dDiag.C_Check_OkC (dtb_u_u1028) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1028; B_dData_dTuple.f_Tuple2_t2_u1 = cache }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1025)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 467 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces = (fun (dtb_u_u1029 : string) (dtb_u_u1030 : string) (dtb_u_u1031 : string) (dtb_u_u1032 : string) (dtb_u_u1033 : string) (dtb_u_u1040 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1041 : string) (dtb_u_u1042 : string) (dtb_u_u1043 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1048 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1051 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1029) dtb_u_u1030) dtb_u_u1031) dtb_u_u1032) dtb_u_u1033) dtb_u_u1040) dtb_u_u1041) dtb_u_u1042) dtb_u_u1043) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u1048) in (let dtb_u_u1053 = (match dtb_u_u1051 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1055) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1055))
  | Base_dDiag.C_Check_OkC (dtb_u_u1056) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1056)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1053))))))

# 467 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1051 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok) in (let dtb_u_u1053 = (match dtb_u_u1051 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1055) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1055))
  | Base_dDiag.C_Check_OkC (dtb_u_u1056) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1056)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1053)))

# 512 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache = (fun (dtb_u_u1057 : string) (dtb_u_u1058 : string) (dtb_u_u1059 : string) (dtb_u_u1060 : string) (dtb_u_u1061 : string) (dtb_u_u1068 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1069 : string) (dtb_u_u1070 : string) (dtb_u_u1071 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1072 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1077 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1080 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1057) dtb_u_u1058) dtb_u_u1059) dtb_u_u1060) dtb_u_u1061) dtb_u_u1068) dtb_u_u1069) dtb_u_u1070) dtb_u_u1071) dtb_u_u1072) dtb_u_u1077) in (let dtb_u_u1082 = (match dtb_u_u1080 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1084) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1084))
  | Base_dDiag.C_Check_OkC (dtb_u_u1085) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1085))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1085))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1086) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1086))
  | Base_dDiag.C_Check_OkC (dtb_u_u1087) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1087; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1085) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1082))))))

# 512 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1080 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u1082 = (match dtb_u_u1080 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1084) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1084))
  | Base_dDiag.C_Check_OkC (dtb_u_u1085) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1085))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1085))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1086) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1086))
  | Base_dDiag.C_Check_OkC (dtb_u_u1087) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1087; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1085) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1082)))

# 525 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache = (fun (dtb_u_u1088 : string) (dtb_u_u1089 : string) (dtb_u_u1090 : string) (dtb_u_u1091 : string) (dtb_u_u1092 : string) (dtb_u_u1099 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1100 : string) (dtb_u_u1101 : string) (dtb_u_u1102 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1103 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1108 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1111 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1088) dtb_u_u1089) dtb_u_u1090) dtb_u_u1091) dtb_u_u1092) dtb_u_u1099) dtb_u_u1100) dtb_u_u1101) dtb_u_u1102) dtb_u_u1103) dtb_u_u1108) in (let dtb_u_u1113 = (match dtb_u_u1111 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1115) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1115))
  | Base_dDiag.C_Check_OkC (dtb_u_u1116) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1116))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1116))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1117) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1117))
  | Base_dDiag.C_Check_OkC (dtb_u_u1118) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1118; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1116) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1113))))))

# 525 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1111 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u1113 = (match dtb_u_u1111 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1115) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1115))
  | Base_dDiag.C_Check_OkC (dtb_u_u1116) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1116))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1116))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1117) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1117))
  | Base_dDiag.C_Check_OkC (dtb_u_u1118) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1118; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1116) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1113)))

# 538 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces = (fun (dtb_u_u1119 : string) (dtb_u_u1120 : string) (dtb_u_u1121 : string) (dtb_u_u1122 : string) (dtb_u_u1123 : string) (dtb_u_u1130 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1131 : string) (dtb_u_u1132 : string) (dtb_u_u1133 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1138 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1141 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u1119) dtb_u_u1120) dtb_u_u1121) dtb_u_u1122) dtb_u_u1123) dtb_u_u1130) dtb_u_u1131) dtb_u_u1132) dtb_u_u1133) dtb_u_u1138) in (let dtb_u_u1143 = (match dtb_u_u1141 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1145) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1145))
  | Base_dDiag.C_Check_OkC (dtb_u_u1146) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u1146)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1146))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1143))))))

# 538 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1141 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u1143 = (match dtb_u_u1141 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1145) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1145))
  | Base_dDiag.C_Check_OkC (dtb_u_u1146) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u1146)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1146))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1143)))

# 548 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces = (fun (dtb_u_u1147 : string) (dtb_u_u1148 : string) (dtb_u_u1149 : string) (dtb_u_u1150 : string) (dtb_u_u1151 : string) (dtb_u_u1158 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1159 : string) (dtb_u_u1160 : string) (dtb_u_u1161 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1166 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1169 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u1147) dtb_u_u1148) dtb_u_u1149) dtb_u_u1150) dtb_u_u1151) dtb_u_u1158) dtb_u_u1159) dtb_u_u1160) dtb_u_u1161) dtb_u_u1166) in (let dtb_u_u1171 = (match dtb_u_u1169 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1173) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1173))
  | Base_dDiag.C_Check_OkC (dtb_u_u1174) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u1174)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1174))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1171))))))

# 548 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1169 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u1171 = (match dtb_u_u1169 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1173) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1173))
  | Base_dDiag.C_Check_OkC (dtb_u_u1174) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u1174)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1174))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1171)))

# 1434 "Vuna/Compiler/Driver/Dt.vuna"
let v_materializedOwn = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let ourNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkg))) (B_dData_dTuple_dOps.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) ourNames))) ifaces)))

# 1192 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith = (fun (dtb_u_u1181 : string) (dtb_u_u1182 : string) (dtb_u_u1183 : string) (dtb_u_u1184 : string) (dtb_u_u1185 : string) (dtb_u_u1192 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1193 : string) (dtb_u_u1194 : string) (dtb_u_u1195 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1196 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1197 : t_AuxCache B_dData_dMaybe.t_Maybe) (dtb_u_u1198 : bool) (dtb_u_u1199 : string B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1200 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1192) in (let dtb_u_u1201 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1195)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u1196))) in (let dtb_u_u1202 = ((B_dData_dList.v_append dtb_u_u1195) dtb_u_u1196) in (Obj.repr ((fun (dtb_u_u1207 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1210 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1181) dtb_u_u1192) dtb_u_u1193) dtb_u_u1194) dtb_u_u1201) dtb_u_u1207) in (let dtb_u_u1212 = (match dtb_u_u1210 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1214) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1214))
  | Base_dDiag.C_Check_OkC (dtb_u_u1215) -> (match ((v_filterProjectToImports dtb_u_u1200) dtb_u_u1215) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1216; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1217 } -> (let dtb_u_u1218 = (((v_missingDepModules dtb_u_u1200) dtb_u_u1217) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1202)) in (let dtb_u_u1219 = (if ((B_dData_dList.v_length dtb_u_u1218) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1218))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1218) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = false; B_dData_dTuple.f_Tuple4_t4_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple4_t4_u2 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1197 })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1192)) ((v_preloadKeepOf dtb_u_u1202) dtb_u_u1217)) dtb_u_u1216) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1220) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1220))
  | Base_dDiag.C_Check_OkC (dtb_u_u1221) -> (let dtb_u_u1222 = (((((((v_dtIncrementalCheckedCore dtb_u_u1192) dtb_u_u1221) (((v_materializedDeps dtb_u_u1200) (v_resolvedParts dtb_u_u1221)) dtb_u_u1195)) (((v_materializedOwn dtb_u_u1200) (v_resolvedParts dtb_u_u1221)) dtb_u_u1196)) dtb_u_u1197) dtb_u_u1198) dtb_u_u1199) in (match dtb_u_u1222 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1223) -> (match dtb_u_u1223 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1224; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1225; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1226 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = true; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1224; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1225; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1226 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1227) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1227))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1212)))))))))

# 1192 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1200 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1201 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1202 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1210 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u1201) _u_ueffTok) in (let dtb_u_u1212 = (match dtb_u_u1210 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1214) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1214))
  | Base_dDiag.C_Check_OkC (dtb_u_u1215) -> (match ((v_filterProjectToImports dtb_u_u1200) dtb_u_u1215) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1216; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1217 } -> (let dtb_u_u1218 = (((v_missingDepModules dtb_u_u1200) dtb_u_u1217) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1202)) in (let dtb_u_u1219 = (if ((B_dData_dList.v_length dtb_u_u1218) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1218))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1218) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = false; B_dData_dTuple.f_Tuple4_t4_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple4_t4_u2 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple4_t4_u3 = cache })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1202) dtb_u_u1217)) dtb_u_u1216) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1220) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1220))
  | Base_dDiag.C_Check_OkC (dtb_u_u1221) -> (let dtb_u_u1222 = (((((((v_dtIncrementalCheckedCore ctx) dtb_u_u1221) (((v_materializedDeps dtb_u_u1200) (v_resolvedParts dtb_u_u1221)) depIfaces)) (((v_materializedOwn dtb_u_u1200) (v_resolvedParts dtb_u_u1221)) cleanIfaces)) cache) needPackage) unusedFile) in (match dtb_u_u1222 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1223) -> (match dtb_u_u1223 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1224; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1225; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1226 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = true; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1224; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1225; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1226 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1227) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1227))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1212))))))

# 1181 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing))

# 1181 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok))

# 1188 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label))))

# 1188 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label)))) _u_ueffTok))

# 1224 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabSourceIncremental = (fun (dtb_u_u1263 : string) (dtb_u_u1264 : string) (dtb_u_u1265 : string) (dtb_u_u1270 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1271 : string) (dtb_u_u1272 : string) (dtb_u_u1273 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1274 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1275 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1276 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1270) in (let dtb_u_u1277 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1273)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u1274))) in (let dtb_u_u1278 = ((B_dData_dList.v_append dtb_u_u1273) dtb_u_u1274) in (Obj.repr ((fun (dtb_u_u1283 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1286 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1263) dtb_u_u1270) dtb_u_u1271) dtb_u_u1272) dtb_u_u1277) dtb_u_u1283) in (let dtb_u_u1288 = (match dtb_u_u1286 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1290) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1290))
  | Base_dDiag.C_Check_OkC (dtb_u_u1291) -> (match ((v_filterProjectToImports dtb_u_u1276) dtb_u_u1291) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1292; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1293 } -> (let dtb_u_u1294 = (((v_missingDepModules dtb_u_u1276) dtb_u_u1293) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1278)) in (let dtb_u_u1295 = (if ((B_dData_dList.v_length dtb_u_u1294) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1294) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = false; B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dDriver.v_dtElabInfoEmpty; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1275 })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1270)) ((v_preloadKeepOf dtb_u_u1278) dtb_u_u1293)) dtb_u_u1292) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1296) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1296))
  | Base_dDiag.C_Check_OkC (dtb_u_u1297) -> (match (((((v_dtElabIncrementalCore dtb_u_u1270) dtb_u_u1297) (((v_materializedDeps dtb_u_u1276) (v_resolvedParts dtb_u_u1297)) dtb_u_u1273)) (((v_materializedOwn dtb_u_u1276) (v_resolvedParts dtb_u_u1297)) dtb_u_u1274)) dtb_u_u1275) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1298) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1298))
  | Base_dDiag.C_Check_OkC (dtb_u_u1299) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = true; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1299); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1299) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1288)))))))))

# 1224 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1276 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1277 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1278 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1286 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u1277) _u_ueffTok) in (let dtb_u_u1288 = (match dtb_u_u1286 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1290) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1290))
  | Base_dDiag.C_Check_OkC (dtb_u_u1291) -> (match ((v_filterProjectToImports dtb_u_u1276) dtb_u_u1291) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1292; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1293 } -> (let dtb_u_u1294 = (((v_missingDepModules dtb_u_u1276) dtb_u_u1293) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1278)) in (let dtb_u_u1295 = (if ((B_dData_dList.v_length dtb_u_u1294) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1294) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = false; B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dDriver.v_dtElabInfoEmpty; B_dData_dTuple.f_Tuple3_t3_u2 = cache })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1278) dtb_u_u1293)) dtb_u_u1292) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1296) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1296))
  | Base_dDiag.C_Check_OkC (dtb_u_u1297) -> (match (((((v_dtElabIncrementalCore ctx) dtb_u_u1297) (((v_materializedDeps dtb_u_u1276) (v_resolvedParts dtb_u_u1297)) depIfaces)) (((v_materializedOwn dtb_u_u1276) (v_resolvedParts dtb_u_u1297)) cleanIfaces)) cache) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1298) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1298))
  | Base_dDiag.C_Check_OkC (dtb_u_u1299) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = true; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1299); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1299) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1288))))))

# 1252 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental = (fun (dtb_u_u1300 : string) (dtb_u_u1301 : string) (dtb_u_u1302 : string) (dtb_u_u1307 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1308 : string) (dtb_u_u1309 : string) (dtb_u_u1310 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1311 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1312 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1317 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1320 = ((((((((((v_dtElabSourceIncremental_u_udirect dtb_u_u1300) dtb_u_u1301) dtb_u_u1302) dtb_u_u1307) dtb_u_u1308) dtb_u_u1309) dtb_u_u1310) dtb_u_u1311) dtb_u_u1312) dtb_u_u1317) in (let dtb_u_u1322 = (let dtb_u_u1324 = dtb_u_u1320 in (match dtb_u_u1324 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1325) -> (match dtb_u_u1325 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1326; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1327; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1328 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1326; B_dData_dTuple.f_Tuple3_t3_u1 = (dtb_u_u1327).Elab_dDriver.f_DtElabInfo_dtElabGoals; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1328 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1329) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1329))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u1322))))))

# 1252 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1320 = ((((((((((v_dtElabSourceIncremental_u_udirect nFs) nEnv) nProcess) ctx) label) source) depIfaces) cleanIfaces) cache) _u_ueffTok) in (let dtb_u_u1322 = (let dtb_u_u1324 = dtb_u_u1320 in (match dtb_u_u1324 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1325) -> (match dtb_u_u1325 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1326; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1327; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1328 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1326; B_dData_dTuple.f_Tuple3_t3_u1 = (dtb_u_u1327).Elab_dDriver.f_DtElabInfo_dtElabGoals; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1328 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1329) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1329))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u1322)))

# 1266 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental = (fun (dtb_u_u1330 : string) (dtb_u_u1331 : string) (dtb_u_u1332 : string) (dtb_u_u1333 : string) (dtb_u_u1334 : string) (dtb_u_u1341 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1342 : string) (dtb_u_u1343 : string) (dtb_u_u1344 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1345 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1350 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1353 = (((((((((((((v_dtCheckSourceIncremental_u_udirect dtb_u_u1330) dtb_u_u1331) dtb_u_u1332) dtb_u_u1333) dtb_u_u1334) dtb_u_u1341) dtb_u_u1342) dtb_u_u1343) dtb_u_u1344) B_dData_dList.C_List_Nil) dtb_u_u1345) true) dtb_u_u1350) in (let dtb_u_u1355 = (let dtb_u_u1357 = dtb_u_u1353 in (match dtb_u_u1357 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1358) -> (match dtb_u_u1358 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb_u_u1359; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1360; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1361; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1362 } -> (match dtb_u_u1361 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1363) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u1363).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1364) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1364))
  | Base_dDiag.C_Check_OkC (dtb_u_u1365) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1359; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1365; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1362 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1359; B_dData_dTuple.f_Tuple3_t3_u1 = ""; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1362 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1366) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1366))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u1355))))))

# 1266 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1353 = (((((((((((((v_dtCheckSourceIncremental_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) B_dData_dList.C_List_Nil) cache) true) _u_ueffTok) in (let dtb_u_u1355 = (let dtb_u_u1357 = dtb_u_u1353 in (match dtb_u_u1357 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1358) -> (match dtb_u_u1358 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb_u_u1359; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1360; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1361; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1362 } -> (match dtb_u_u1361 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1363) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u1363).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1364) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1364))
  | Base_dDiag.C_Check_OkC (dtb_u_u1365) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1359; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1365; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1362 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1359; B_dData_dTuple.f_Tuple3_t3_u1 = ""; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1362 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1366) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1366))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u1355)))

# 1366 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental = (fun (dtb_u_u1367 : string) (dtb_u_u1368 : string) (dtb_u_u1369 : string) (dtb_u_u1370 : string) (dtb_u_u1371 : string) (dtb_u_u1372 : string) (dtb_u_u1380 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1381 : string) (dtb_u_u1382 : bool) (dtb_u_u1383 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1384 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1389 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1392 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1367) dtb_u_u1369) dtb_u_u1370) dtb_u_u1380) (C_CheckTarget_TargetEntry (dtb_u_u1381))) dtb_u_u1383) dtb_u_u1384) dtb_u_u1389) in (match dtb_u_u1392 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1393) -> (let dtb_u_u1395 = (Base_dDiag.C_Check_ErrC (dtb_u_u1393)) in dtb_u_u1395)
  | Base_dDiag.C_Check_OkC (dtb_u_u1397) -> (let dtb_u_u1398 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1380) in (let dtb_u_u1399 = (v_resolvedParts dtb_u_u1397) in (let dtb_u_u1400 = (((v_materializedOwn dtb_u_u1398) dtb_u_u1399) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1384)) in (let dtb_u_u1401 = (((v_materializedDeps dtb_u_u1398) dtb_u_u1399) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1383)) in (match ((((v_dtIncrementalChecked dtb_u_u1380) dtb_u_u1397) dtb_u_u1401) dtb_u_u1400) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1402) -> (let dtb_u_u1404 = (Base_dDiag.C_Check_ErrC (dtb_u_u1402)) in dtb_u_u1404)
  | Base_dDiag.C_Check_OkC (dtb_u_u1406) -> ((Obj.magic ((((((((((((v_dtGenerateIncremental dtb_u_u1367) dtb_u_u1368) dtb_u_u1369) dtb_u_u1370) dtb_u_u1380) dtb_u_u1381) dtb_u_u1399) ((B_dData_dList.v_append dtb_u_u1383) dtb_u_u1384)) dtb_u_u1406) dtb_u_u1382) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing)) dtb_u_u1389)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1366 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1392 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) depIfaces) cleanIfaces) _u_ueffTok) in (match dtb_u_u1392 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1393) -> (let dtb_u_u1395 = (Base_dDiag.C_Check_ErrC (dtb_u_u1393)) in dtb_u_u1395)
  | Base_dDiag.C_Check_OkC (dtb_u_u1397) -> (let dtb_u_u1398 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1399 = (v_resolvedParts dtb_u_u1397) in (let dtb_u_u1400 = (((v_materializedOwn dtb_u_u1398) dtb_u_u1399) (Driver_dIface.v_restoreDefLocsSpans cleanIfaces)) in (let dtb_u_u1401 = (((v_materializedDeps dtb_u_u1398) dtb_u_u1399) (Driver_dIface.v_restoreDefLocsSpans depIfaces)) in (match ((((v_dtIncrementalChecked ctx) dtb_u_u1397) dtb_u_u1401) dtb_u_u1400) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1402) -> (let dtb_u_u1404 = (Base_dDiag.C_Check_ErrC (dtb_u_u1402)) in dtb_u_u1404)
  | Base_dDiag.C_Check_OkC (dtb_u_u1406) -> ((Obj.magic ((((((((((((v_dtGenerateIncremental nFs) nConsole) nEnv) nProcess) ctx) entry) dtb_u_u1399) ((B_dData_dList.v_append depIfaces) cleanIfaces)) dtb_u_u1406) printResult) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1441 "Vuna/Compiler/Driver/Dt.vuna"
let v_maybeIfaces = (fun (mm : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe B_dData_dList.C_List_Nil) mm))

# 1445 "Vuna/Compiler/Driver/Dt.vuna"
let v_testEntryOutcome = (fun (entry : string) (prog : Elab_dTypes.t_DtProgram) -> (match ((Driver_dDt_dInterp.v_mainInfoOfDefs entry) (Elab_dTypes.v_dtProgDefs prog)) with
  | Base_dDiag.C_Check_ErrC (dtb__402) -> (Base_dDiag.C_Check_ErrC (dtb__402))
  | Base_dDiag.C_Check_OkC (dtb__403) -> (if (Driver_dDt_dInterp.v_isPureTestKind (dtb__403).Driver_dDt_dInterp.f_MainInfo_miKind) then (match (Driver_dDt_dInterp.v_evalDtMain prog) with
  | Base_dDiag.C_Check_ErrC (dtb__404) -> (Base_dDiag.C_Check_ErrC (dtb__404))
  | Base_dDiag.C_Check_OkC (dtb__405) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__403).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__405 }))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__403).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dTuple.f_Tuple2_t2_u1 = "" })))
  | _ -> failwith "DT: impossible branch"
))

# 1458 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull = (fun (dtb_u_u1414 : string) (dtb_u_u1415 : string) (dtb_u_u1416 : string) (dtb_u_u1421 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1422 : string) -> (Obj.repr ((fun (dtb_u_u1427 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1430 = ((((((v_dtLoadParts_u_udirect dtb_u_u1414) dtb_u_u1415) dtb_u_u1416) dtb_u_u1421) (C_CheckTarget_TargetEntry (dtb_u_u1422))) dtb_u_u1427) in (let dtb_u_u1432 = (match dtb_u_u1430 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1434) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1434))
  | Base_dDiag.C_Check_OkC (dtb_u_u1435) -> (let dtb_u_u1436 = (v_resolvedParts dtb_u_u1435) in (let dtb_u_u1437 = (v_resolvedWarns dtb_u_u1435) in (let dtb_u_u1438 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1436)) in (let dtb_u_u1439 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1438)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1436)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1439)) (fun (dtb_u_u1440 : Elab_dTypes.t_DtProgram) -> (let dtb_u_u1441 = { f_CheckedPackage_checkedProgram = dtb_u_u1440; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1436); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1436); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = ((B_dData_dList.v_append dtb_u_u1437) (Elab_dTypes.v_dtProgWarnings dtb_u_u1440)) } in ((Base_dCommon.v_bind ((v_testEntryOutcome dtb_u_u1422) dtb_u_u1440)) (fun (dtb_u_u1442 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1442); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1442); f_PreparedTestEntry_pteParts = dtb_u_u1436; f_PreparedTestEntry_pteIfaces = B_dData_dList.C_List_Nil; f_PreparedTestEntry_pteChecked = dtb_u_u1441 })))))))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1432))))))

# 1458 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1430 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u1432 = (match dtb_u_u1430 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1434) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1434))
  | Base_dDiag.C_Check_OkC (dtb_u_u1435) -> (let dtb_u_u1436 = (v_resolvedParts dtb_u_u1435) in (let dtb_u_u1437 = (v_resolvedWarns dtb_u_u1435) in (let dtb_u_u1438 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1436)) in (let dtb_u_u1439 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1438)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1436)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1439)) (fun (dtb_u_u1440 : Elab_dTypes.t_DtProgram) -> (let dtb_u_u1441 = { f_CheckedPackage_checkedProgram = dtb_u_u1440; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1436); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1436); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = ((B_dData_dList.v_append dtb_u_u1437) (Elab_dTypes.v_dtProgWarnings dtb_u_u1440)) } in ((Base_dCommon.v_bind ((v_testEntryOutcome entry) dtb_u_u1440)) (fun (dtb_u_u1442 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1442); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1442); f_PreparedTestEntry_pteParts = dtb_u_u1436; f_PreparedTestEntry_pteIfaces = B_dData_dList.C_List_Nil; f_PreparedTestEntry_pteChecked = dtb_u_u1441 })))))))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1432)))

# 1486 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry = (fun (dtb_u_u1443 : string) (dtb_u_u1444 : string) (dtb_u_u1445 : string) (dtb_u_u1450 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1451 : string) (dtb_u_u1452 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1453 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (match dtb_u_u1452 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1454) -> (let dtb_u_u1455 = (v_maybeIfaces dtb_u_u1453) in (Obj.repr ((fun (dtb_u_u1460 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1463 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1443) dtb_u_u1444) dtb_u_u1445) dtb_u_u1450) (C_CheckTarget_TargetEntry (dtb_u_u1451))) dtb_u_u1454) dtb_u_u1455) dtb_u_u1460) in (let dtb_u_u1465 = (match dtb_u_u1463 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1467) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1467))
  | Base_dDiag.C_Check_OkC (dtb_u_u1468) -> (let dtb_u_u1469 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1450) in (let dtb_u_u1470 = (((v_materializedDeps dtb_u_u1469) (v_resolvedParts dtb_u_u1468)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1454)) in (let dtb_u_u1471 = (((v_materializedOwn dtb_u_u1469) (v_resolvedParts dtb_u_u1468)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1455)) in (let dtb_u_u1472 = (((((((v_dtIncrementalCheckedCore dtb_u_u1450) dtb_u_u1468) dtb_u_u1470) dtb_u_u1471) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1472 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1473) -> (match dtb_u_u1473 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1474; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1475; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1476 } -> (match dtb_u_u1475 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1477) -> ((Base_dCommon.v_bind ((v_testEntryOutcome dtb_u_u1451) (dtb_u_u1477).f_CheckedPackage_checkedProgram)) (fun (dtb_u_u1478 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1478); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1478); f_PreparedTestEntry_pteParts = (v_resolvedParts dtb_u_u1468); f_PreparedTestEntry_pteIfaces = ((B_dData_dList.v_append dtb_u_u1454) dtb_u_u1455); f_PreparedTestEntry_pteChecked = dtb_u_u1477 }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1479) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1479))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1465))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_dtEvalTestEntryFull dtb_u_u1443) dtb_u_u1444) dtb_u_u1445) dtb_u_u1450) dtb_u_u1451)
  | _ -> failwith "DT: impossible branch"
))

# 1486 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : string) (mc2 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc3 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1454) -> (let dtb_u_u1455 = (v_maybeIfaces mc3) in (let dtb_u_u1463 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) mc0) (C_CheckTarget_TargetEntry (mc1))) dtb_u_u1454) dtb_u_u1455) _u_ueffTok) in (let dtb_u_u1465 = (match dtb_u_u1463 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1467) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1467))
  | Base_dDiag.C_Check_OkC (dtb_u_u1468) -> (let dtb_u_u1469 = (Frontend_dPackages_dPkg.v_contextPackageName mc0) in (let dtb_u_u1470 = (((v_materializedDeps dtb_u_u1469) (v_resolvedParts dtb_u_u1468)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1454)) in (let dtb_u_u1471 = (((v_materializedOwn dtb_u_u1469) (v_resolvedParts dtb_u_u1468)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1455)) in (let dtb_u_u1472 = (((((((v_dtIncrementalCheckedCore mc0) dtb_u_u1468) dtb_u_u1470) dtb_u_u1471) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1472 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1473) -> (match dtb_u_u1473 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1474; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1475; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1476 } -> (match dtb_u_u1475 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1477) -> ((Base_dCommon.v_bind ((v_testEntryOutcome mc1) (dtb_u_u1477).f_CheckedPackage_checkedProgram)) (fun (dtb_u_u1478 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1478); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1478); f_PreparedTestEntry_pteParts = (v_resolvedParts dtb_u_u1468); f_PreparedTestEntry_pteIfaces = ((B_dData_dList.v_append dtb_u_u1454) dtb_u_u1455); f_PreparedTestEntry_pteChecked = dtb_u_u1477 }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1479) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1479))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1465)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_dtEvalTestEntryFull nFs) nEnv) nProcess) mc0) mc1)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1509 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsWithIfaces = (fun (dtb_u_u1480 : string) (dtb_u_u1481 : string) (dtb_u_u1482 : string) (dtb_u_u1487 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1488 : t_CheckTarget) (dtb_u_u1489 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u1490 = (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1489) in (Obj.repr ((fun (dtb_u_u1495 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1498 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u1495) in (let dtb_u_u1504 = Obj.obj ((match dtb_u_u1488 with
  | C_CheckTarget_TargetEntry (dtb_u_u1506) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded dtb_u_u1480) dtb_u_u1487) dtb_u_u1506) dtb_u_u1490)
  | C_CheckTarget_TargetModules (dtb_u_u1507) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded dtb_u_u1480) dtb_u_u1487) dtb_u_u1507) dtb_u_u1490)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1508 = (dtb_u_u1504 dtb_u_u1495) in (match dtb_u_u1508 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1509) -> (let dtb_u_u1511 = (Base_dDiag.C_Check_ErrC (dtb_u_u1509)) in dtb_u_u1511)
  | Base_dDiag.C_Check_OkC (dtb_u_u1513) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1487)) dtb_u_u1513) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1514; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1515 } -> (let dtb_u_u1523 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1495) in (let dtb_u_u1525 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1487)) ((v_preloadKeepOf dtb_u_u1489) dtb_u_u1515)) dtb_u_u1514) in dtb_u_u1525))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1509 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1490 = (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces) in (let dtb_u_u1498 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u1504 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u1506) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded nFs) ctx) dtb_u_u1506) dtb_u_u1490)
  | C_CheckTarget_TargetModules (dtb_u_u1507) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded nFs) ctx) dtb_u_u1507) dtb_u_u1490)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1508 = (dtb_u_u1504 _u_ueffTok) in (match dtb_u_u1508 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1509) -> (let dtb_u_u1511 = (Base_dDiag.C_Check_ErrC (dtb_u_u1509)) in dtb_u_u1511)
  | Base_dDiag.C_Check_OkC (dtb_u_u1513) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1513) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1514; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1515 } -> (let dtb_u_u1523 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u1525 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1515)) dtb_u_u1514) in dtb_u_u1525))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 1561 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith = (fun (dtb_u_u1527 : string) (dtb_u_u1528 : string) (dtb_u_u1529 : string) (dtb_u_u1530 : string) (dtb_u_u1536 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1537 : string) (dtb_u_u1538 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (dtb_u_u1539 : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (dtb_u_u1540 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1541 : bool) (dtb_u_u1542 : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> (let dtb_u_u1543 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1536) in (let dtb_u_u1544 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1538)) in (let dtb_u_u1545 = ((B_dData_dList.v_filter (fun (dtb_u_u1571 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1571) = dtb_u_u1543))) dtb_u_u1544) in (let dtb_u_u1546 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1545)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1538)) in (let dtb_u_u1547 = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) dtb_u_u1540) in (let dtb_u_u1548 = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) dtb_u_u1540) in (let dtb_u_u1549 = (Driver_dDt_dElabStart.v_depStartOf dtb_u_u1539) in (match (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf dtb_u_u1549)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1549)) dtb_u_u1547) dtb_u_u1548) dtb_u_u1546) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1550) -> (let dtb_u_u1552 = (Base_dDiag.C_Check_ErrC (dtb_u_u1550)) in (Obj.repr ((fun (dtb_u_u1553 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1552))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1554) -> (let dtb_u_u1555 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) dtb_u_u1539)) (Elab_dTypes.v_dtProgDatas dtb_u_u1554)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) dtb_u_u1539)) (Elab_dTypes.v_dtProgDefs dtb_u_u1554)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1554); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1554); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1554); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1554); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1554); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1554).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1554).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1554) } in (let dtb_u_u1556 = ((v_unitOwnersOfModules dtb_u_u1544) dtb_u_u1540) in (let dtb_u_u1557 = { f_CheckedPackage_checkedProgram = dtb_u_u1554; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1538); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1538); f_CheckedPackage_checkedInherited = (v_cachedNamesOf dtb_u_u1539); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1554) } in (Obj.repr ((fun (dtb_u_u1562 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1565 = ((((((((((((v_splitGenerate_u_udirect dtb_u_u1527) dtb_u_u1528) dtb_u_u1529) dtb_u_u1530) dtb_u_u1536) dtb_u_u1556) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1538)) dtb_u_u1555) dtb_u_u1541) dtb_u_u1542) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u1562) in (let dtb_u_u1567 = (match dtb_u_u1565 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1569) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1569))
  | Base_dDiag.C_Check_OkC (dtb_u_u1570) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1570; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1557 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1567))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1561 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (_uentry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1543 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1544 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let dtb_u_u1545 = ((B_dData_dList.v_filter (fun (dtb_u_u1571 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1571) = dtb_u_u1543))) dtb_u_u1544) in (let dtb_u_u1546 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1545)) (B_dData_dTuple_dOps.v_firstOf parts)) in (let dtb_u_u1547 = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let dtb_u_u1548 = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces) in (let dtb_u_u1549 = (Driver_dDt_dElabStart.v_depStartOf deps) in (match (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf dtb_u_u1549)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1549)) dtb_u_u1547) dtb_u_u1548) dtb_u_u1546) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1550) -> (let dtb_u_u1552 = (Base_dDiag.C_Check_ErrC (dtb_u_u1550)) in dtb_u_u1552)
  | Base_dDiag.C_Check_OkC (dtb_u_u1554) -> (let dtb_u_u1555 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas dtb_u_u1554)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps)) (Elab_dTypes.v_dtProgDefs dtb_u_u1554)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1554); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1554); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1554); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1554); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1554); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1554).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1554).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1554) } in (let dtb_u_u1556 = ((v_unitOwnersOfModules dtb_u_u1544) ifaces) in (let dtb_u_u1557 = { f_CheckedPackage_checkedProgram = dtb_u_u1554; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1554) } in (let dtb_u_u1565 = ((((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u1556) (B_dData_dTuple_dOps.v_firstOf parts)) dtb_u_u1555) printResult) extraDefLocs) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok) in (let dtb_u_u1567 = (match dtb_u_u1565 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1569) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1569))
  | Base_dDiag.C_Check_OkC (dtb_u_u1570) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1570; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1557 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1567)))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1544 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces = (fun (dtb_u_u1572 : string) (dtb_u_u1573 : string) (dtb_u_u1574 : string) (dtb_u_u1575 : string) (dtb_u_u1581 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1582 : string) (dtb_u_u1583 : bool) (dtb_u_u1584 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1589 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1592 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1589) in (let dtb_u_u1600 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect dtb_u_u1572) dtb_u_u1574) dtb_u_u1575) dtb_u_u1581) (C_CheckTarget_TargetEntry (dtb_u_u1582))) dtb_u_u1584) dtb_u_u1589) in (let dtb_u_u1606 = Obj.obj ((match dtb_u_u1600 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1608) -> (Obj.magic (let dtb_u_u1610 = (Base_dDiag.C_Check_ErrC (dtb_u_u1608)) in (Obj.repr ((fun (dtb_u_u1611 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1610)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1612) -> (let dtb_u_u1613 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1581)) (v_resolvedParts dtb_u_u1612)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1584))) in (((((((((((v_dtSplitPartsOursWith dtb_u_u1572) dtb_u_u1573) dtb_u_u1574) dtb_u_u1575) dtb_u_u1581) dtb_u_u1582) (v_resolvedParts dtb_u_u1612)) dtb_u_u1613) dtb_u_u1584) dtb_u_u1583) B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1614 = (dtb_u_u1606 dtb_u_u1589) in (let dtb_u_u1622 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1589) in (let dtb_u_u1624 = dtb_u_u1614 in dtb_u_u1624))))))))))

# 1544 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1592 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1600 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) ifaces) _u_ueffTok) in (let dtb_u_u1606 = Obj.obj ((match dtb_u_u1600 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1608) -> (Obj.magic (let dtb_u_u1610 = (Base_dDiag.C_Check_ErrC (dtb_u_u1608)) in (Obj.repr ((fun (dtb_u_u1611 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1610)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1612) -> (let dtb_u_u1613 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1612)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in (((((((((((v_dtSplitPartsOursWith nFs) nConsole) nEnv) nProcess) ctx) entry) (v_resolvedParts dtb_u_u1612)) dtb_u_u1613) ifaces) printResult) B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1614 = (dtb_u_u1606 _u_ueffTok) in (let dtb_u_u1622 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1624 = dtb_u_u1614 in dtb_u_u1624)))))))

# 1606 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts = (fun (dtb_u_u1626 : string) (dtb_u_u1627 : string) (dtb_u_u1628 : string) (dtb_u_u1629 : string) (dtb_u_u1635 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1636 : string) (dtb_u_u1637 : bool) -> (Obj.repr ((fun (dtb_u_u1642 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1645 = ((((((v_dtLoadParts_u_udirect dtb_u_u1626) dtb_u_u1628) dtb_u_u1629) dtb_u_u1635) (C_CheckTarget_TargetEntry (dtb_u_u1636))) dtb_u_u1642) in (match dtb_u_u1645 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1646) -> (let dtb_u_u1648 = (Base_dDiag.C_Check_ErrC (dtb_u_u1646)) in dtb_u_u1648)
  | Base_dDiag.C_Check_OkC (dtb_u_u1650) -> (let dtb_u_u1651 = (v_resolvedParts dtb_u_u1650) in (let dtb_u_u1652 = (v_resolvedWarns dtb_u_u1650) in (let dtb_u_u1653 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1651)) in (let dtb_u_u1654 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1653)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1651)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1654) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1655) -> (let dtb_u_u1657 = (Base_dDiag.C_Check_ErrC (dtb_u_u1655)) in dtb_u_u1657)
  | Base_dDiag.C_Check_OkC (dtb_u_u1659) -> (let dtb_u_u1667 = ((((((((((((v_splitGenerate_u_udirect dtb_u_u1626) dtb_u_u1627) dtb_u_u1628) dtb_u_u1629) dtb_u_u1635) ((v_unitOwnersOfModules dtb_u_u1653) B_dData_dList.C_List_Nil)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1651)) dtb_u_u1659) dtb_u_u1637) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u1642) in (let dtb_u_u1669 = (match dtb_u_u1667 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1671) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1671))
  | Base_dDiag.C_Check_OkC (dtb_u_u1672) -> (let dtb_u_u1673 = ((B_dData_dList.v_append dtb_u_u1652) (Elab_dTypes.v_dtProgWarnings dtb_u_u1659)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1672; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1659; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1651); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1651); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1673 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1669))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1606 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) _u_ueffTok -> (let dtb_u_u1645 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (match dtb_u_u1645 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1646) -> (let dtb_u_u1648 = (Base_dDiag.C_Check_ErrC (dtb_u_u1646)) in dtb_u_u1648)
  | Base_dDiag.C_Check_OkC (dtb_u_u1650) -> (let dtb_u_u1651 = (v_resolvedParts dtb_u_u1650) in (let dtb_u_u1652 = (v_resolvedWarns dtb_u_u1650) in (let dtb_u_u1653 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1651)) in (let dtb_u_u1654 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1653)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1651)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1654) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1655) -> (let dtb_u_u1657 = (Base_dDiag.C_Check_ErrC (dtb_u_u1655)) in dtb_u_u1657)
  | Base_dDiag.C_Check_OkC (dtb_u_u1659) -> (let dtb_u_u1667 = ((((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) ((v_unitOwnersOfModules dtb_u_u1653) B_dData_dList.C_List_Nil)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1651)) dtb_u_u1659) printResult) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok) in (let dtb_u_u1669 = (match dtb_u_u1667 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1671) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1671))
  | Base_dDiag.C_Check_OkC (dtb_u_u1672) -> (let dtb_u_u1673 = ((B_dData_dList.v_append dtb_u_u1652) (Elab_dTypes.v_dtProgWarnings dtb_u_u1659)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1672; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1659; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1651); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1651); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1673 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1669))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1636 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarnsPair = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (let checked = (B_dData_dTuple_dOps.v_secondOf p) in (let prog = (checked).f_CheckedPackage_checkedProgram in (let warns = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) (((((Driver_dDt_dWarn.v_unusedWarns ctx) (checked).f_CheckedPackage_checkedModules) (v_instSymsOf prog)) (Elab_dTypes.v_dtProgDatas prog)) (Elab_dTypes.v_dtProgDefs prog))) in { B_dData_dTuple.f_Tuple2_t2_u0 = warns; B_dData_dTuple.f_Tuple2_t2_u1 = { checked with f_CheckedPackage_checkedWarnings = warns } }))))

# 1295 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetIncrementalParts = (fun (dtb_u_u1679 : string) (dtb_u_u1680 : string) (dtb_u_u1681 : string) (dtb_u_u1686 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1687 : t_CheckTarget) (dtb_u_u1688 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1689 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1694 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1697 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1679) dtb_u_u1680) dtb_u_u1681) dtb_u_u1686) dtb_u_u1687) dtb_u_u1688) dtb_u_u1689) dtb_u_u1694) in (let dtb_u_u1699 = (match dtb_u_u1697 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1701) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1701))
  | Base_dDiag.C_Check_OkC (dtb_u_u1702) -> (match ((((v_dtIncrementalChecked dtb_u_u1686) dtb_u_u1702) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1686)) (v_resolvedParts dtb_u_u1702)) dtb_u_u1688)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1686)) (v_resolvedParts dtb_u_u1702)) dtb_u_u1689)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1703) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1703))
  | Base_dDiag.C_Check_OkC (dtb_u_u1704) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair dtb_u_u1686) { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u1704).f_CheckedPackage_checkedWarnings; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1704 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1699))))))

# 1295 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetIncrementalParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1697 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) target) depIfaces) cleanIfaces) _u_ueffTok) in (let dtb_u_u1699 = (match dtb_u_u1697 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1701) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1701))
  | Base_dDiag.C_Check_OkC (dtb_u_u1702) -> (match ((((v_dtIncrementalChecked ctx) dtb_u_u1702) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1702)) depIfaces)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1702)) cleanIfaces)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1703) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1703))
  | Base_dDiag.C_Check_OkC (dtb_u_u1704) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u1704).f_CheckedPackage_checkedWarnings; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1704 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1699)))

# 1647 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarns = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check) -> ((Base_dCommon.v_bind r) (fun (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) p))))))

# 1654 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering = (fun (dtb_u_u1708 : string) (dtb_u_u1709 : string) (dtb_u_u1710 : string) (dtb_u_u1715 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1716 : string) -> (Obj.repr ((fun (dtb_u_u1721 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1724 = ((((((v_dtLoad_u_udirect dtb_u_u1708) dtb_u_u1709) dtb_u_u1710) dtb_u_u1715) dtb_u_u1716) dtb_u_u1721) in (let dtb_u_u1726 = (match dtb_u_u1724 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1728) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1728))
  | Base_dDiag.C_Check_OkC (dtb_u_u1729) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u1729))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1726))))))

# 1654 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1724 = ((((((v_dtLoad_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u1726 = (match dtb_u_u1724 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1728) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1728))
  | Base_dDiag.C_Check_OkC (dtb_u_u1729) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u1729))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1726)))

# 1665 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering = (fun (dtb_u_u1730 : string) (dtb_u_u1731 : string) (dtb_u_u1732 : string) (dtb_u_u1737 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1738 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1743 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1746 = ((((((v_dtLoadParts_u_udirect dtb_u_u1730) dtb_u_u1731) dtb_u_u1732) dtb_u_u1737) (C_CheckTarget_TargetModules (dtb_u_u1738))) dtb_u_u1743) in (let dtb_u_u1748 = (match dtb_u_u1746 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1750) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1750))
  | Base_dDiag.C_Check_OkC (dtb_u_u1751) -> (Elab_dDriver.v_elabProgramErrors (v_dtProjectDecls (v_resolvedParts dtb_u_u1751)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1748))))))

# 1665 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1746 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetModules (names))) _u_ueffTok) in (let dtb_u_u1748 = (match dtb_u_u1746 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1750) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1750))
  | Base_dDiag.C_Check_OkC (dtb_u_u1751) -> (Elab_dDriver.v_elabProgramErrors (v_dtProjectDecls (v_resolvedParts dtb_u_u1751)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1748)))

# 1678 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkDtProgramOf = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((Lowering_dProgram.v_checkProgramCodegenOf datas) defs) globals))

# 155 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkDeclsWithWarns = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "decls-ready") else 0) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (_u : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (_u : int) -> decls))))) with
  | Base_dDiag.C_Check_ErrC (dtb__473) -> (Base_dDiag.C_Check_ErrC (dtb__473))
  | Base_dDiag.C_Check_OkC (dtb__474) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb__474)) (Elab_dTypes.v_dtProgDefs dtb__474)) (Elab_dTypes.v_dtProgGlobals dtb__474)) with
  | Base_dDiag.C_Check_ErrC (dtb__475) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb__475)))
  | Base_dDiag.C_Check_OkC (dtb__476) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append loaderWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings dtb__474)) (((((Driver_dDt_dWarn.v_unusedWarns ctx) modules) (v_instSymsOf dtb__474)) (Elab_dTypes.v_dtProgDatas dtb__474)) (Elab_dTypes.v_dtProgDefs dtb__474)))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 182 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPartsWithProgram = (fun (dtb_u_u1770 : string) (dtb_u_u1771 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u1776 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1777 = Obj.obj (dtb_u_u1771) in (let dtb_u_u1779 = (dtb_u_u1777 dtb_u_u1776) in (let dtb_u_u1781 = (match dtb_u_u1779 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1783) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1783))
  | Base_dDiag.C_Check_OkC (dtb_u_u1784) -> (match dtb_u_u1784 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1785; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1786; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1787 } -> (let dtb_u_u1788 = ((v_sealOpaqueDecls dtb_u_u1787) dtb_u_u1786) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u1789 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u1790 : int) -> dtb_u_u1788))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1791) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1791))
  | Base_dDiag.C_Check_OkC (dtb_u_u1792) -> (let dtb_u_u1793 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u1794 = ((B_dData_dList.v_append dtb_u_u1785) (Elab_dTypes.v_dtProgWarnings dtb_u_u1792)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u1795 : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u1792)) (Elab_dTypes.v_dtProgDefs dtb_u_u1792)) (Elab_dTypes.v_dtProgGlobals dtb_u_u1792)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1796) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u1796)))
  | Base_dDiag.C_Check_OkC (dtb_u_u1797) -> (let dtb_u_u1798 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1794; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1792; f_CheckedPackage_checkedModules = dtb_u_u1787; f_CheckedPackage_checkedEntryDecls = dtb_u_u1786; f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1794 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1781)))))))

# 182 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPartsWithProgram_u_udirect = (fun (_upkg : string) (loaded : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u1777 = Obj.obj (loaded) in (let dtb_u_u1779 = (dtb_u_u1777 _u_ueffTok) in (let dtb_u_u1781 = (match dtb_u_u1779 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1783) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1783))
  | Base_dDiag.C_Check_OkC (dtb_u_u1784) -> (match dtb_u_u1784 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1785; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1786; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1787 } -> (let dtb_u_u1788 = ((v_sealOpaqueDecls dtb_u_u1787) dtb_u_u1786) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u1789 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u1790 : int) -> dtb_u_u1788))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1791) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1791))
  | Base_dDiag.C_Check_OkC (dtb_u_u1792) -> (let dtb_u_u1793 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u1794 = ((B_dData_dList.v_append dtb_u_u1785) (Elab_dTypes.v_dtProgWarnings dtb_u_u1792)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u1795 : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u1792)) (Elab_dTypes.v_dtProgDefs dtb_u_u1792)) (Elab_dTypes.v_dtProgGlobals dtb_u_u1792)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1796) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u1796)))
  | Base_dDiag.C_Check_OkC (dtb_u_u1797) -> (let dtb_u_u1798 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1794; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1792; f_CheckedPackage_checkedModules = dtb_u_u1787; f_CheckedPackage_checkedEntryDecls = dtb_u_u1786; f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1794 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1781))))

# 176 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetParts = (fun (dtb_u_u1799 : string) (dtb_u_u1800 : string) (dtb_u_u1801 : string) (dtb_u_u1806 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1807 : t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u1812 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1815 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1806)) (((((v_dtLoadParts dtb_u_u1799) dtb_u_u1800) dtb_u_u1801) dtb_u_u1806) dtb_u_u1807)) dtb_u_u1812) in (let dtb_u_u1817 = ((v_addUnusedWarns dtb_u_u1806) dtb_u_u1815) in dtb_u_u1817))))))

# 176 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) _u_ueffTok -> (let dtb_u_u1815 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (((((v_dtLoadParts nFs) nEnv) nProcess) ctx) target)) _u_ueffTok) in (let dtb_u_u1817 = ((v_addUnusedWarns ctx) dtb_u_u1815) in dtb_u_u1817)))

# 258 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck = (fun (dtb_u_u1819 : string) (dtb_u_u1820 : string) (dtb_u_u1821 : string) (dtb_u_u1826 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1827 : string) -> (Obj.repr ((fun (dtb_u_u1832 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1835 = ((((((v_dtLoadParts_u_udirect dtb_u_u1819) dtb_u_u1820) dtb_u_u1821) dtb_u_u1826) (C_CheckTarget_TargetEntry (dtb_u_u1827))) dtb_u_u1832) in (let dtb_u_u1837 = (match dtb_u_u1835 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1839) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1839))
  | Base_dDiag.C_Check_OkC (dtb_u_u1840) -> (match dtb_u_u1840 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1841; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1842; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1843 } -> (let dtb_u_u1844 = dtb_u_u1843 in (let dtb_u_u1845 = ((v_sealOpaqueDecls dtb_u_u1843) dtb_u_u1842) in ((((v_checkDeclsWithWarns dtb_u_u1826) dtb_u_u1844) dtb_u_u1841) dtb_u_u1845)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1837))))))

# 258 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1835 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u1837 = (match dtb_u_u1835 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1839) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1839))
  | Base_dDiag.C_Check_OkC (dtb_u_u1840) -> (match dtb_u_u1840 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1841; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1842; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1843 } -> (let dtb_u_u1844 = dtb_u_u1843 in (let dtb_u_u1845 = ((v_sealOpaqueDecls dtb_u_u1843) dtb_u_u1842) in ((((v_checkDeclsWithWarns ctx) dtb_u_u1844) dtb_u_u1841) dtb_u_u1845)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1837)))

# 913 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckOursParts = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (match resolved with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__497; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__498; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__499 } -> (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder dtb__499) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) ours)) dtb__498) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let preparedAux = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces) in (let start = (Driver_dDt_dElabStart.v_depStartOf deps) in ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf start)) (B_dData_dTuple_dOps.v_secondOf start)) termRecords) preparedAux) decls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas prog)) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (((v_checkDtProgramOf allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))))) (fun (_u : int) -> (let warns = ((B_dData_dList.v_append dtb__497) (Elab_dTypes.v_dtProgWarnings prog)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = warns; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = prog; f_CheckedPackage_checkedModules = dtb__499; f_CheckedPackage_checkedEntryDecls = dtb__498; f_CheckedPackage_checkedInherited = (v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = warns } })))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 405 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces = (fun (dtb_u_u1866 : string) (dtb_u_u1867 : string) (dtb_u_u1868 : string) (dtb_u_u1873 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1874 : string) (dtb_u_u1875 : string) (dtb_u_u1876 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u1877 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1876)))) else 0) in (Obj.repr ((fun (dtb_u_u1882 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1885 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1866) dtb_u_u1873) dtb_u_u1874) dtb_u_u1875) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1876)) dtb_u_u1882) in (match dtb_u_u1885 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1886) -> (let dtb_u_u1888 = (Base_dDiag.C_Check_ErrC (dtb_u_u1886)) in dtb_u_u1888)
  | Base_dDiag.C_Check_OkC (dtb_u_u1890) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1873)) dtb_u_u1890) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1891; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1892 } -> (let dtb_u_u1893 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1873)) dtb_u_u1892) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1876)) in (let dtb_u_u1894 = (if ((B_dData_dList.v_length dtb_u_u1893) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1893))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1893) = 0) then (let dtb_u_u1896 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1873)) ((v_preloadKeepOf dtb_u_u1876) dtb_u_u1892)) dtb_u_u1891) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1898) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1898))
  | Base_dDiag.C_Check_OkC (dtb_u_u1899) -> (let dtb_u_u1900 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1873)) (v_resolvedParts dtb_u_u1899)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1876))) in (match ((((v_dtCheckOursParts dtb_u_u1873) dtb_u_u1899) dtb_u_u1900) dtb_u_u1876) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1901) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1901))
  | Base_dDiag.C_Check_OkC (dtb_u_u1902) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1902)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1896) else ((Obj.magic ((((((v_dtCheckSource dtb_u_u1866) dtb_u_u1867) dtb_u_u1868) dtb_u_u1873) dtb_u_u1874) dtb_u_u1875)) dtb_u_u1882))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 405 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1877 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u1885 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u1885 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1886) -> (let dtb_u_u1888 = (Base_dDiag.C_Check_ErrC (dtb_u_u1886)) in dtb_u_u1888)
  | Base_dDiag.C_Check_OkC (dtb_u_u1890) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1890) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1891; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1892 } -> (let dtb_u_u1893 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1892) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ifaces)) in (let dtb_u_u1894 = (if ((B_dData_dList.v_length dtb_u_u1893) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1893))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1893) = 0) then (let dtb_u_u1896 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1892)) dtb_u_u1891) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1898) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1898))
  | Base_dDiag.C_Check_OkC (dtb_u_u1899) -> (let dtb_u_u1900 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1899)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in (match ((((v_dtCheckOursParts ctx) dtb_u_u1899) dtb_u_u1900) ifaces) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1901) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1901))
  | Base_dDiag.C_Check_OkC (dtb_u_u1902) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1902)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1896) else ((Obj.magic ((((((v_dtCheckSource nFs) nEnv) nProcess) ctx) label) source)) _u_ueffTok))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1284 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceChecked = (fun (dtb_u_u1903 : string) (dtb_u_u1904 : string) (dtb_u_u1905 : string) (dtb_u_u1910 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1911 : string) (dtb_u_u1912 : string) -> (Obj.repr ((fun (dtb_u_u1917 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1920 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u1903) dtb_u_u1910) dtb_u_u1911) dtb_u_u1912) dtb_u_u1917) in (match dtb_u_u1920 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1921) -> (let dtb_u_u1923 = (Base_dDiag.C_Check_ErrC (dtb_u_u1921)) in dtb_u_u1923)
  | Base_dDiag.C_Check_OkC (dtb_u_u1925) -> (let dtb_u_u1933 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1917) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1910)) (let dtb_u_u1935 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1910)) dtb_u_u1925) in (Obj.repr ((fun (dtb_u_u1936 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1935)))))) dtb_u_u1917))
  | _ -> failwith "DT: impossible branch"
))))))

# 1284 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceChecked_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1920 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (match dtb_u_u1920 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1921) -> (let dtb_u_u1923 = (Base_dDiag.C_Check_ErrC (dtb_u_u1921)) in dtb_u_u1923)
  | Base_dDiag.C_Check_OkC (dtb_u_u1925) -> (let dtb_u_u1933 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (let dtb_u_u1935 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u1925) in (Obj.repr ((fun (dtb_u_u1936 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1935)))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))

# 296 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckModuleFile = (fun (dtb_u_u1937 : string) (dtb_u_u1938 : string) (dtb_u_u1939 : string) (dtb_u_u1944 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1945 : string) -> (Obj.repr ((fun (dtb_u_u1950 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1953 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1937) dtb_u_u1945) dtb_u_u1950) in (let dtb_u_u1961 = (((((((v_dtCheckSourceChecked_u_udirect dtb_u_u1937) dtb_u_u1938) dtb_u_u1939) dtb_u_u1944) dtb_u_u1945) dtb_u_u1953) dtb_u_u1950) in (let dtb_u_u1963 = (match dtb_u_u1961 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1965) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1965))
  | Base_dDiag.C_Check_OkC (dtb_u_u1966) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1966)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1963)))))))

# 296 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckModuleFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (let dtb_u_u1953 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u1961 = (((((((v_dtCheckSourceChecked_u_udirect nFs) nEnv) nProcess) ctx) path) dtb_u_u1953) _u_ueffTok) in (let dtb_u_u1963 = (match dtb_u_u1961 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1965) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1965))
  | Base_dDiag.C_Check_OkC (dtb_u_u1966) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1966)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1963))))

# 1528 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetWithIfacesParts = (fun (dtb_u_u1967 : string) (dtb_u_u1968 : string) (dtb_u_u1969 : string) (dtb_u_u1974 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1975 : t_CheckTarget) (dtb_u_u1976 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1981 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1984 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect dtb_u_u1967) dtb_u_u1968) dtb_u_u1969) dtb_u_u1974) dtb_u_u1975) dtb_u_u1976) dtb_u_u1981) in (let dtb_u_u1986 = (match dtb_u_u1984 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1988) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1988))
  | Base_dDiag.C_Check_OkC (dtb_u_u1989) -> (let dtb_u_u1990 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1974)) (v_resolvedParts dtb_u_u1989)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1976))) in ((Base_dCommon.v_bind ((((v_dtCheckOursParts dtb_u_u1974) dtb_u_u1989) dtb_u_u1990) dtb_u_u1976)) (fun (dtb_u_u1991 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair dtb_u_u1974) dtb_u_u1991))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1986))))))

# 1528 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetWithIfacesParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1984 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) target) ifaces) _u_ueffTok) in (let dtb_u_u1986 = (match dtb_u_u1984 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1988) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1988))
  | Base_dDiag.C_Check_OkC (dtb_u_u1989) -> (let dtb_u_u1990 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1989)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in ((Base_dCommon.v_bind ((((v_dtCheckOursParts ctx) dtb_u_u1989) dtb_u_u1990) ifaces)) (fun (dtb_u_u1991 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) dtb_u_u1991))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1986)))

# 63 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedProgram = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__526; f_CheckedPackage_checkedModules = dtb__527; f_CheckedPackage_checkedEntryDecls = dtb__528; f_CheckedPackage_checkedInherited = dtb__529; f_CheckedPackage_checkedWarnings = dtb__530 } -> dtb__526
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedModules = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__531; f_CheckedPackage_checkedModules = dtb__532; f_CheckedPackage_checkedEntryDecls = dtb__533; f_CheckedPackage_checkedInherited = dtb__534; f_CheckedPackage_checkedWarnings = dtb__535 } -> dtb__532
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedEntryDecls = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__536; f_CheckedPackage_checkedModules = dtb__537; f_CheckedPackage_checkedEntryDecls = dtb__538; f_CheckedPackage_checkedInherited = dtb__539; f_CheckedPackage_checkedWarnings = dtb__540 } -> dtb__538
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedInherited = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__541; f_CheckedPackage_checkedModules = dtb__542; f_CheckedPackage_checkedEntryDecls = dtb__543; f_CheckedPackage_checkedInherited = dtb__544; f_CheckedPackage_checkedWarnings = dtb__545 } -> dtb__544
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedWarnings = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__546; f_CheckedPackage_checkedModules = dtb__547; f_CheckedPackage_checkedEntryDecls = dtb__548; f_CheckedPackage_checkedInherited = dtb__549; f_CheckedPackage_checkedWarnings = dtb__550 } -> dtb__550
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteKind = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__551; f_PreparedTestEntry_pteOutput = dtb__552; f_PreparedTestEntry_pteParts = dtb__553; f_PreparedTestEntry_pteIfaces = dtb__554; f_PreparedTestEntry_pteChecked = dtb__555 } -> dtb__551
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteOutput = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__556; f_PreparedTestEntry_pteOutput = dtb__557; f_PreparedTestEntry_pteParts = dtb__558; f_PreparedTestEntry_pteIfaces = dtb__559; f_PreparedTestEntry_pteChecked = dtb__560 } -> dtb__557
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteParts = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__561; f_PreparedTestEntry_pteOutput = dtb__562; f_PreparedTestEntry_pteParts = dtb__563; f_PreparedTestEntry_pteIfaces = dtb__564; f_PreparedTestEntry_pteChecked = dtb__565 } -> dtb__563
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteIfaces = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__566; f_PreparedTestEntry_pteOutput = dtb__567; f_PreparedTestEntry_pteParts = dtb__568; f_PreparedTestEntry_pteIfaces = dtb__569; f_PreparedTestEntry_pteChecked = dtb__570 } -> dtb__569
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteChecked = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__571; f_PreparedTestEntry_pteOutput = dtb__572; f_PreparedTestEntry_pteParts = dtb__573; f_PreparedTestEntry_pteIfaces = dtb__574; f_PreparedTestEntry_pteChecked = dtb__575 } -> dtb__575
  | _ -> failwith "DT: impossible branch"
))

# 570 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaId = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__576; f_GenMeta_genMetaName = dtb__577; f_GenMeta_genMetaKind = dtb__578 } -> dtb__576
  | _ -> failwith "DT: impossible branch"
))

# 571 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaName = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__579; f_GenMeta_genMetaName = dtb__580; f_GenMeta_genMetaKind = dtb__581 } -> dtb__580
  | _ -> failwith "DT: impossible branch"
))

# 572 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaKind = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__582; f_GenMeta_genMetaName = dtb__583; f_GenMeta_genMetaKind = dtb__584 } -> dtb__584
  | _ -> failwith "DT: impossible branch"
))

# 992 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheKey = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__585; f_AuxCache_auxCacheDecls = dtb__586; f_AuxCache_auxCacheStart = dtb__587; f_AuxCache_auxCacheDepCps = dtb__588; f_AuxCache_auxCacheCleanCps = dtb__589 } -> dtb__585
  | _ -> failwith "DT: impossible branch"
))

# 993 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheDecls = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__590; f_AuxCache_auxCacheDecls = dtb__591; f_AuxCache_auxCacheStart = dtb__592; f_AuxCache_auxCacheDepCps = dtb__593; f_AuxCache_auxCacheCleanCps = dtb__594 } -> dtb__591
  | _ -> failwith "DT: impossible branch"
))

# 994 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheStart = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__595; f_AuxCache_auxCacheDecls = dtb__596; f_AuxCache_auxCacheStart = dtb__597; f_AuxCache_auxCacheDepCps = dtb__598; f_AuxCache_auxCacheCleanCps = dtb__599 } -> dtb__597
  | _ -> failwith "DT: impossible branch"
))

# 995 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheDepCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__600; f_AuxCache_auxCacheDecls = dtb__601; f_AuxCache_auxCacheStart = dtb__602; f_AuxCache_auxCacheDepCps = dtb__603; f_AuxCache_auxCacheCleanCps = dtb__604 } -> dtb__603
  | _ -> failwith "DT: impossible branch"
))

# 996 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheCleanCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__605; f_AuxCache_auxCacheDecls = dtb__606; f_AuxCache_auxCacheStart = dtb__607; f_AuxCache_auxCacheDepCps = dtb__608; f_AuxCache_auxCacheCleanCps = dtb__609 } -> dtb__609
  | _ -> failwith "DT: impossible branch"
))

# 1033 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartEc = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__610; f_DtIncrSetup_dsStartGlobals = dtb__611; f_DtIncrSetup_dsTermRecords = dtb__612; f_DtIncrSetup_dsPrepared = dtb__613; f_DtIncrSetup_dsDecls = dtb__614; f_DtIncrSetup_dsWarns = dtb__615; f_DtIncrSetup_dsDepCps = dtb__616; f_DtIncrSetup_dsCleanCps = dtb__617; f_DtIncrSetup_dsNext = dtb__618 } -> dtb__610
  | _ -> failwith "DT: impossible branch"
))

# 1034 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartGlobals = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__619; f_DtIncrSetup_dsStartGlobals = dtb__620; f_DtIncrSetup_dsTermRecords = dtb__621; f_DtIncrSetup_dsPrepared = dtb__622; f_DtIncrSetup_dsDecls = dtb__623; f_DtIncrSetup_dsWarns = dtb__624; f_DtIncrSetup_dsDepCps = dtb__625; f_DtIncrSetup_dsCleanCps = dtb__626; f_DtIncrSetup_dsNext = dtb__627 } -> dtb__620
  | _ -> failwith "DT: impossible branch"
))

# 1035 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsTermRecords = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__628; f_DtIncrSetup_dsStartGlobals = dtb__629; f_DtIncrSetup_dsTermRecords = dtb__630; f_DtIncrSetup_dsPrepared = dtb__631; f_DtIncrSetup_dsDecls = dtb__632; f_DtIncrSetup_dsWarns = dtb__633; f_DtIncrSetup_dsDepCps = dtb__634; f_DtIncrSetup_dsCleanCps = dtb__635; f_DtIncrSetup_dsNext = dtb__636 } -> dtb__630
  | _ -> failwith "DT: impossible branch"
))

# 1036 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsPrepared = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__637; f_DtIncrSetup_dsStartGlobals = dtb__638; f_DtIncrSetup_dsTermRecords = dtb__639; f_DtIncrSetup_dsPrepared = dtb__640; f_DtIncrSetup_dsDecls = dtb__641; f_DtIncrSetup_dsWarns = dtb__642; f_DtIncrSetup_dsDepCps = dtb__643; f_DtIncrSetup_dsCleanCps = dtb__644; f_DtIncrSetup_dsNext = dtb__645 } -> dtb__640
  | _ -> failwith "DT: impossible branch"
))

# 1037 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDecls = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__646; f_DtIncrSetup_dsStartGlobals = dtb__647; f_DtIncrSetup_dsTermRecords = dtb__648; f_DtIncrSetup_dsPrepared = dtb__649; f_DtIncrSetup_dsDecls = dtb__650; f_DtIncrSetup_dsWarns = dtb__651; f_DtIncrSetup_dsDepCps = dtb__652; f_DtIncrSetup_dsCleanCps = dtb__653; f_DtIncrSetup_dsNext = dtb__654 } -> dtb__650
  | _ -> failwith "DT: impossible branch"
))

# 1038 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsWarns = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__655; f_DtIncrSetup_dsStartGlobals = dtb__656; f_DtIncrSetup_dsTermRecords = dtb__657; f_DtIncrSetup_dsPrepared = dtb__658; f_DtIncrSetup_dsDecls = dtb__659; f_DtIncrSetup_dsWarns = dtb__660; f_DtIncrSetup_dsDepCps = dtb__661; f_DtIncrSetup_dsCleanCps = dtb__662; f_DtIncrSetup_dsNext = dtb__663 } -> dtb__660
  | _ -> failwith "DT: impossible branch"
))

# 1039 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDepCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__664; f_DtIncrSetup_dsStartGlobals = dtb__665; f_DtIncrSetup_dsTermRecords = dtb__666; f_DtIncrSetup_dsPrepared = dtb__667; f_DtIncrSetup_dsDecls = dtb__668; f_DtIncrSetup_dsWarns = dtb__669; f_DtIncrSetup_dsDepCps = dtb__670; f_DtIncrSetup_dsCleanCps = dtb__671; f_DtIncrSetup_dsNext = dtb__672 } -> dtb__670
  | _ -> failwith "DT: impossible branch"
))

# 1040 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsCleanCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__673; f_DtIncrSetup_dsStartGlobals = dtb__674; f_DtIncrSetup_dsTermRecords = dtb__675; f_DtIncrSetup_dsPrepared = dtb__676; f_DtIncrSetup_dsDecls = dtb__677; f_DtIncrSetup_dsWarns = dtb__678; f_DtIncrSetup_dsDepCps = dtb__679; f_DtIncrSetup_dsCleanCps = dtb__680; f_DtIncrSetup_dsNext = dtb__681 } -> dtb__680
  | _ -> failwith "DT: impossible branch"
))

# 1041 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsNext = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__682; f_DtIncrSetup_dsStartGlobals = dtb__683; f_DtIncrSetup_dsTermRecords = dtb__684; f_DtIncrSetup_dsPrepared = dtb__685; f_DtIncrSetup_dsDecls = dtb__686; f_DtIncrSetup_dsWarns = dtb__687; f_DtIncrSetup_dsDepCps = dtb__688; f_DtIncrSetup_dsCleanCps = dtb__689; f_DtIncrSetup_dsNext = dtb__690 } -> dtb__690
  | _ -> failwith "DT: impossible branch"
))

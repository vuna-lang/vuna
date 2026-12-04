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
# 764 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfMaybe = (fun (mc0 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__103) -> (v_metaIdsOf dtb__103)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 768 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfArgs = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__104, dtb__105) -> (match dtb__104 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__106; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__107 } -> ((B_dData_dList.v_append (v_metaIdsOf dtb__106)) (v_metaIdsOfArgs dtb__105))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 772 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfAlt = (fun (mc0 : Core_dTerm.t_CaseAlt) -> (match mc0 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__108; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__109; Core_dTerm.f_CaseAlt_caseAltBody = dtb__110 } -> (v_metaIdsOf dtb__110)
  | _ -> failwith "DT: impossible branch"
))

# 775 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_dedupInts = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__111, dtb__112) -> (if ((Elab_dMeta.v_memMetaId dtb__111) dtb__112) then (v_dedupInts dtb__112) else (B_dData_dList.C_List__x58__x58_ (dtb__111, (v_dedupInts dtb__112))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 812 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_headIsMeta = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TMeta (dtb__113) -> (mc0 = dtb__113)
  | Core_dTerm.C_Term_TApp (dtb__114, dtb__115, dtb__116) -> ((v_headIsMeta mc0) dtb__114)
  | _ -> false
))

# 817 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_spineLen = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__117, dtb__118, dtb__119) -> (1 + (v_spineLen dtb__117))
  | _ -> 0
))

# 809 "Vuna/Compiler/Driver/Dt.vuna"
let v_applyArity = (fun (m : int) (t : Core_dTerm.t_Term) -> (if ((v_headIsMeta m) t) then (v_spineLen t) else 0))

# 821 "Vuna/Compiler/Driver/Dt.vuna"
let v_imax = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 780 "Vuna/Compiler/Driver/Dt.vuna"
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
# 797 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityMaybe = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__144) -> ((v_maxMetaArity mc0) dtb__144)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))
# 801 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityArgs = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__145, dtb__146) -> (match dtb__145 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__147; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__148 } -> ((v_imax ((v_maxMetaArity mc0) dtb__147)) ((v_maxMetaArityArgs mc0) dtb__146))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 805 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityAlts = (fun (mc0 : int) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__149, dtb__150) -> ((v_imax ((v_maxMetaArity mc0) (Core_dTerm.v_caseAltBody dtb__149))) ((v_maxMetaArityAlts mc0) dtb__150))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 711 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_buildGenMetas = (fun (mc0 : int B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : int) (mc3 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__151, dtb__152) -> (let name = ((v_freshMetaName ("t" ^ (string_of_int mc2))) mc1) in (let kind = (v_kindOfArity ((v_maxMetaArity dtb__151) mc3)) in (B_dData_dList.C_List__x58__x58_ ({ f_GenMeta_genMetaId = dtb__151; f_GenMeta_genMetaName = name; f_GenMeta_genMetaKind = kind }, ((((v_buildGenMetas dtb__152) (B_dData_dList.C_List__x58__x58_ (name, mc1))) (mc2 + 1)) mc3)))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 824 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_listLen = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__153, dtb__154) -> (1 + (v_listLen dtb__154))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 616 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findArity = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__155, dtb__156) -> (match dtb__155 with
  | Frontend_dAst.C_Decl_DFun (dtb__157, dtb__158, dtb__159, dtb__160) -> (if (dtb__157 = mc0) then (B_dData_dMaybe.C_Maybe_Just ((v_listLen dtb__158))) else ((v_findArity mc0) dtb__156))
  | _ -> ((v_findArity mc0) dtb__156)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 608 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_aritiesOf = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__161, dtb__162) -> (match ((v_findArity dtb__161) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err (String.concat "" ["\232\135\170\229\138\168\231\173\190\229\144\141\239\188\154\230\137\190\228\184\141\229\136\176\229\174\154\228\185\137 "; dtb__161; "\239\188\136\233\156\128\232\166\129 DFun\239\188\137"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__163) -> ((Base_dCommon.v_bind ((v_aritiesOf dtb__162) mc1)) (fun (more : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__161; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__163 }, more))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 695 "Vuna/Compiler/Driver/Dt.vuna"
let v_generalizeSignature = (fun (ty : Core_dTerm.t_Term) (taken : string B_dData_dList.t_List) -> (let metas = (v_dedupInts (v_metaIdsOf ty)) in (if ((B_dData_dList.v_length metas) = 0) then (Base_dDiag.C_Check_OkC ((Core_dTerm.v_showTypeSig ty))) else (if ((B_dData_dList.v_length metas) > 8) then (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\231\154\132\231\177\187\229\158\139\229\143\130\230\149\176\232\182\133\232\191\135 8 \228\184\170\239\188\140\232\175\183\229\133\136\229\134\153\231\177\187\229\158\139\231\173\190\229\144\141") else (let entries = ((((v_buildGenMetas metas) taken) 0) ty) in (let total = (v_listLen entries) in (let body = ((((v_substGenMetas ty) entries) 0) total) in (let sigText = (Core_dTerm.v_showTypeSig ((v_wrapGenMetas entries) body)) in (if ((B_dData_dString.v_contains "?") sigText) then (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\231\154\132\231\187\147\230\158\156\228\187\141\229\144\171\230\156\170\232\167\163\229\133\131\229\143\152\233\135\143\239\188\140\232\175\183\229\133\136\229\134\153\231\177\187\229\158\139\231\173\190\229\144\141") else (Base_dDiag.C_Check_OkC (sigText)))))))))))

# 649 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_inferEachType = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Elab_dTypes.t_DtProgram) (mc2 : Elab_dTypes.t_Ec) (mc3 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__164, dtb__165) -> (match ((v_findDtDef dtb__164) (Elab_dTypes.v_dtProgDefs mc1)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err ("\232\135\170\229\138\168\231\173\190\229\144\141\239\188\154\231\178\190\229\140\150\231\187\147\230\158\156\233\135\140\230\137\190\228\184\141\229\136\176\229\174\154\228\185\137 " ^ dtb__164))
  | B_dData_dMaybe.C_Maybe_Just (dtb__166) -> ((Base_dCommon.v_bind ((v_generalizeSignature (((Elab_dMeta.v_zonkTerm mc2) 0) (Elab_dTypes.v_dtDefType dtb__166))) mc3)) (fun (sigText : string) -> ((Base_dCommon.v_bind ((((v_inferEachType dtb__165) mc1) mc2) mc3)) (fun (more : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__164; B_dData_dTuple.f_Tuple2_t2_u1 = sigText }, more))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 857 "Vuna/Compiler/Driver/Dt.vuna"
let v_replExprName = "vuna_repl_expr"

# 861 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitReplExpr = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let nd_uscrut1 = (B_dData_dList.v_reverse decls) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__167, dtb__168) -> (match dtb__167 with
  | Frontend_dAst.C_Decl_DFun (dtb__169, dtb__170, dtb__171, dtb__172) -> (if (dtb__169 = v_replExprName) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse dtb__168); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__171 })) else (Base_dDiag.v_icInternal "REPL expression definition is not last"))
  | _ -> (Base_dDiag.v_icInternal "REPL expression was not parsed as a definition")
)
  | _ -> (Base_dDiag.v_icInternal "REPL expression was not parsed as a definition")
)))

# 881 "Vuna/Compiler/Driver/Dt.vuna"
let v_cachedNamesOne = (fun (cp : Driver_dCache.t_CachedProgram) -> ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) (Driver_dCache.v_cachedDatas cp))) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_map Elab_dTypes.v_dtCtorName) (Elab_dTypes.v_dtDataCtors d)))) (Driver_dCache.v_cachedDatas cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Driver_dCache.v_cachedDefs cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (Driver_dCache.v_cachedGlobals cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Driver_dCache.v_cachedInsts cp))) ((B_dData_dList.v_map Elab_dTypes.v_dtClassName) (Driver_dCache.v_cachedClasses cp))))))))

# 878 "Vuna/Compiler/Driver/Dt.vuna"
let v_cachedNamesOf = (fun (progs : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap v_cachedNamesOne) progs))

# 888 "Vuna/Compiler/Driver/Dt.vuna"
let v_resolvedParts = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__173; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__174; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__175 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__174; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__175 }
  | _ -> failwith "DT: impossible branch"
))

# 664 "Vuna/Compiler/Driver/Dt.vuna"
let v_loadReplDecls = (fun (dtb_u_u353 : string) (dtb_u_u354 : string) (dtb_u_u355 : string) (dtb_u_u360 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u361 : string) -> (Obj.repr ((fun (dtb_u_u366 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u369 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect dtb_u_u353) dtb_u_u360) "<repl>") dtb_u_u361) dtb_u_u366) in (let dtb_u_u371 = (match dtb_u_u369 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u373) -> (Base_dDiag.C_Check_ErrC (dtb_u_u373))
  | Base_dDiag.C_Check_OkC (dtb_u_u374) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u360)) dtb_u_u374) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u375) -> (Base_dDiag.C_Check_ErrC (dtb_u_u375))
  | Base_dDiag.C_Check_OkC (dtb_u_u376) -> (Base_dDiag.C_Check_OkC ((v_dtProjectDecls (v_resolvedParts dtb_u_u376))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u371))))))

# 664 "Vuna/Compiler/Driver/Dt.vuna"
let v_loadReplDecls_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (source : string) _u_ueffTok -> (let dtb_u_u369 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect nFs) ctx) "<repl>") source) _u_ueffTok) in (let dtb_u_u371 = (match dtb_u_u369 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u373) -> (Base_dDiag.C_Check_ErrC (dtb_u_u373))
  | Base_dDiag.C_Check_OkC (dtb_u_u374) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u374) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u375) -> (Base_dDiag.C_Check_ErrC (dtb_u_u375))
  | Base_dDiag.C_Check_OkC (dtb_u_u376) -> (Base_dDiag.C_Check_OkC ((v_dtProjectDecls (v_resolvedParts dtb_u_u376))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u371)))

# 575 "Vuna/Compiler/Driver/Dt.vuna"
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

# 575 "Vuna/Compiler/Driver/Dt.vuna"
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

# 678 "Vuna/Compiler/Driver/Dt.vuna"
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

# 678 "Vuna/Compiler/Driver/Dt.vuna"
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

# 829 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSource = (fun (dtb_u_u461 : string) (dtb_u_u462 : string) (dtb_u_u463 : string) (dtb_u_u468 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u469 : string) (dtb_u_u470 : string) -> (Obj.repr ((fun (dtb_u_u475 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u478 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u461) dtb_u_u468) dtb_u_u469) dtb_u_u470) dtb_u_u475) in (let dtb_u_u480 = (match dtb_u_u478 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u482) -> (Base_dDiag.C_Check_ErrC (dtb_u_u482))
  | Base_dDiag.C_Check_OkC (dtb_u_u483) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u468)) dtb_u_u483) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u484) -> (Base_dDiag.C_Check_ErrC (dtb_u_u484))
  | Base_dDiag.C_Check_OkC (dtb_u_u485) -> (Elab_dDriver.v_goalsOfProgram (v_dtProjectDecls (v_resolvedParts dtb_u_u485)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u480))))))

# 829 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u478 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u480 = (match dtb_u_u478 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u482) -> (Base_dDiag.C_Check_ErrC (dtb_u_u482))
  | Base_dDiag.C_Check_OkC (dtb_u_u483) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u483) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u484) -> (Base_dDiag.C_Check_ErrC (dtb_u_u484))
  | Base_dDiag.C_Check_OkC (dtb_u_u485) -> (Elab_dDriver.v_goalsOfProgram (v_dtProjectDecls (v_resolvedParts dtb_u_u485)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u480)))

# 843 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceTolerant = (fun (dtb_u_u486 : string) (dtb_u_u487 : string) (dtb_u_u488 : string) (dtb_u_u493 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u494 : string) (dtb_u_u495 : string) -> (Obj.repr ((fun (dtb_u_u500 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u503 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u486) dtb_u_u493) dtb_u_u494) dtb_u_u495) dtb_u_u500) in (let dtb_u_u505 = (match dtb_u_u503 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u507) -> (Base_dDiag.C_Check_ErrC (dtb_u_u507))
  | Base_dDiag.C_Check_OkC (dtb_u_u508) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u493)) dtb_u_u508) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u509) -> (Base_dDiag.C_Check_ErrC (dtb_u_u509))
  | Base_dDiag.C_Check_OkC (dtb_u_u510) -> (Elab_dDriver.v_goalsOfProgramTolerant (v_dtProjectDecls (v_resolvedParts dtb_u_u510)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u505))))))

# 843 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceTolerant_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u503 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u505 = (match dtb_u_u503 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u507) -> (Base_dDiag.C_Check_ErrC (dtb_u_u507))
  | Base_dDiag.C_Check_OkC (dtb_u_u508) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u508) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u509) -> (Base_dDiag.C_Check_ErrC (dtb_u_u509))
  | Base_dDiag.C_Check_OkC (dtb_u_u510) -> (Elab_dDriver.v_goalsOfProgramTolerant (v_dtProjectDecls (v_resolvedParts dtb_u_u510)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u505)))

# 892 "Vuna/Compiler/Driver/Dt.vuna"
let v_resolvedWarns = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__224; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__225; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__226 } -> dtb__224
  | _ -> failwith "DT: impossible branch"
))

# 115 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoad = (fun (dtb_u_u515 : string) (dtb_u_u516 : string) (dtb_u_u517 : string) (dtb_u_u522 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u523 : string) -> (let dtb_u_u524 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-start") else 0) in (Obj.repr ((fun (dtb_u_u529 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u532 = ((((Loader_dFlatten.v_loadProject_u_udirect dtb_u_u515) dtb_u_u522) dtb_u_u523) dtb_u_u529) in (let dtb_u_u534 = (match dtb_u_u532 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u536) -> (Base_dDiag.C_Check_ErrC (dtb_u_u536))
  | Base_dDiag.C_Check_OkC (dtb_u_u537) -> (let dtb_u_u538 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-modules-done") else 0) in (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u522)) dtb_u_u537) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u539) -> (Base_dDiag.C_Check_ErrC (dtb_u_u539))
  | Base_dDiag.C_Check_OkC (dtb_u_u540) -> (let dtb_u_u541 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "resolve-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtProjectDecls (v_resolvedParts dtb_u_u540)); B_dData_dTuple.f_Tuple2_t2_u1 = (v_resolvedWarns dtb_u_u540) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u534)))))))

# 115 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoad_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u524 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-start") else 0) in (let dtb_u_u532 = ((((Loader_dFlatten.v_loadProject_u_udirect nFs) ctx) entry) _u_ueffTok) in (let dtb_u_u534 = (match dtb_u_u532 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u536) -> (Base_dDiag.C_Check_ErrC (dtb_u_u536))
  | Base_dDiag.C_Check_OkC (dtb_u_u537) -> (let dtb_u_u538 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-modules-done") else 0) in (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u537) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u539) -> (Base_dDiag.C_Check_ErrC (dtb_u_u539))
  | Base_dDiag.C_Check_OkC (dtb_u_u540) -> (let dtb_u_u541 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "resolve-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtProjectDecls (v_resolvedParts dtb_u_u540)); B_dData_dTuple.f_Tuple2_t2_u1 = (v_resolvedWarns dtb_u_u540) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u534))))

# 896 "Vuna/Compiler/Driver/Dt.vuna"
let v_resolvedDecls = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__233; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__234; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__235 } -> dtb__234
  | _ -> failwith "DT: impossible branch"
))

# 900 "Vuna/Compiler/Driver/Dt.vuna"
let v_resolvedModules = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__236; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__237; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__238 } -> dtb__238
  | _ -> failwith "DT: impossible branch"
))

# 332 "Vuna/Compiler/Driver/Dt.vuna"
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

# 332 "Vuna/Compiler/Driver/Dt.vuna"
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

# 351 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExpr = (fun (dtb_u_u579 : string) (dtb_u_u580 : string) (dtb_u_u581 : string) (dtb_u_u586 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u587 : string) (dtb_u_u588 : string) -> (Obj.repr ((fun (dtb_u_u593 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u596 = (((((((v_replProgramFull_u_udirect dtb_u_u579) dtb_u_u580) dtb_u_u581) dtb_u_u586) dtb_u_u587) dtb_u_u588) dtb_u_u593) in (let dtb_u_u598 = (match dtb_u_u596 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u600) -> (Base_dDiag.C_Check_ErrC (dtb_u_u600))
  | Base_dDiag.C_Check_OkC (dtb_u_u601) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u601)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u601))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u598))))))

# 351 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExpr_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u596 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u598 = (match dtb_u_u596 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u600) -> (Base_dDiag.C_Check_ErrC (dtb_u_u600))
  | Base_dDiag.C_Check_OkC (dtb_u_u601) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u601)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u601))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u598)))

# 364 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfo = (fun (dtb_u_u602 : string) (dtb_u_u603 : string) (dtb_u_u604 : string) (dtb_u_u609 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u610 : string) (dtb_u_u611 : string) -> (Obj.repr ((fun (dtb_u_u616 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u619 = (((((((v_replProgramFull_u_udirect dtb_u_u602) dtb_u_u603) dtb_u_u604) dtb_u_u609) dtb_u_u610) dtb_u_u611) dtb_u_u616) in (let dtb_u_u621 = (match dtb_u_u619 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u623) -> (Base_dDiag.C_Check_ErrC (dtb_u_u623))
  | Base_dDiag.C_Check_OkC (dtb_u_u624) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u624)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u624))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u621))))))

# 364 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfo_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u619 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u621 = (match dtb_u_u619 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u623) -> (Base_dDiag.C_Check_ErrC (dtb_u_u623))
  | Base_dDiag.C_Check_OkC (dtb_u_u624) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u624)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u624))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u621)))

# 376 "Vuna/Compiler/Driver/Dt.vuna"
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

# 376 "Vuna/Compiler/Driver/Dt.vuna"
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

# 967 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabFullWithPrepared = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (termRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Elab_dRecords.v_prepareDeclsWithRecords termRecords) ((Elab_dDriver.v_maybeAddHasFieldInstances startGlobals) decls))) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__265; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__266 } -> ((Base_dCommon.v_bind (Elab_dDerive.v_expandDerivings dtb__266)) (fun (ds2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((((Elab_dDriver.v_elabProgramGoWithAux startEc) startGlobals) dtb__265) (Driver_dOwner.v_terminationContext preparedAux)) ds2)))
  | _ -> failwith "DT: impossible branch"
))))

# 989 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxKeyOne = (fun (m : Driver_dIface.t_ModuleState) -> (String.concat "" [(Driver_dIface.v_msNameOf m); ":"; (Driver_dIface.v_msIfaceHashOf m)]))

# 992 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtAuxKey = (fun (pkg : string) (deps : Driver_dIface.t_ModuleState B_dData_dList.t_List) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (string_of_int (Driver_dIface.v_hashTextStrong (String.concat "" ["aux|"; pkg; "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) deps)); "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) clean))]))))

# 997 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtAuxOfCache = (fun (mc0 : string) (mc1 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__267) -> (if ((dtb__267).f_AuxCache_auxCacheKey = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__267)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 434 "Vuna/Compiler/Driver/Dt.vuna"
let v_replCheckPartsAux = (fun (start : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (pkgName : string) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let oursOnly = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let ownDecls = ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) oursOnly) in (let sourceDecls = ((B_dData_dList.v_append ownDecls) (B_dData_dTuple_dOps.v_firstOf parts)) in (let key = (((v_dtAuxKey pkgName) ifaces) B_dData_dList.C_List_Nil) in (let cacheable = ((B_dData_dList.v_length ifaces) > 0) in (let cachedDecls = (if cacheable then ((v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let prepared = (match cachedDecls with
  | B_dData_dMaybe.C_Maybe_Just (dtb__268) -> (Base_dDiag.C_Check_OkC ((dtb__268).f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces)))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (v_splitReplExpr sourceDecls)) (fun (p : (Frontend_dAst.t_Decl B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf start)) (B_dData_dTuple_dOps.v_secondOf start)) termRecords) preparedAux) (B_dData_dTuple_dOps.v_firstOf p))) (fun (prog : Elab_dTypes.t_DtProgram) -> (let depDatas = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps) in (let depDefs = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps) in (let depGlobals = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) deps) in (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append depDatas) (Elab_dTypes.v_dtProgDatas prog)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append depDefs) (Elab_dTypes.v_dtProgDefs prog)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append depGlobals) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = assembled; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) }; B_dData_dTuple.f_Tuple2_t2_u1 = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ f_AuxCache_auxCacheKey = key; f_AuxCache_auxCacheDecls = preparedAux; f_AuxCache_auxCacheStart = { B_dData_dTuple.f_Tuple2_t2_u0 = Elab_dTypes.v_ecEmpty; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }; f_AuxCache_auxCacheDepCps = B_dData_dList.C_List_Nil; f_AuxCache_auxCacheCleanCps = B_dData_dList.C_List_Nil })) else B_dData_dMaybe.C_Maybe_Nothing) }))))))))))))))))))))))

# 1002 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedOfCore = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__269; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__270; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__271 } -> dtb__270
  | _ -> failwith "DT: impossible branch"
))

# 1034 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalSetup = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let parts = (v_resolvedParts resolved) in (let loaderWarns = (v_resolvedWarns resolved) in (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let cleanNames = (Driver_dIface.v_moduleNamesOf cleanIfaces) in (let dirtyOurs = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) cleanNames)) false))) ours) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) dirtyOurs)) (B_dData_dTuple_dOps.v_firstOf parts)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.clean") (B_dData_dList.v_length cleanIfaces)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.dirty") (B_dData_dList.v_length dirtyOurs)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.decls") (B_dData_dList.v_length decls)) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in (let key = (((v_dtAuxKey pkgName) depIfaces) cleanIfaces) in (let cacheable = ((bi_natAdd (B_dData_dList.v_length depIfaces) (B_dData_dList.v_length cleanIfaces)) > 0) in (let hit = (if cacheable then ((v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let depCps = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__275) -> (dtb__275).f_AuxCache_auxCacheDepCps
  | B_dData_dMaybe.C_Maybe_Nothing -> (Driver_dDt_dElabStart.v_depProgramsOf depIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let cleanCps = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__274) -> (dtb__274).f_AuxCache_auxCacheCleanCps
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_map Driver_dIface.v_msCachedOf) cleanIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let ifacePrepared = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in (let start = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__273) -> (dtb__273).f_AuxCache_auxCacheStart
  | B_dData_dMaybe.C_Maybe_Nothing -> (Driver_dDt_dElabStart.v_depStartOf ((B_dData_dList.v_append depCps) cleanCps))
  | _ -> failwith "DT: impossible branch"
) in (let prepared = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__272) -> (Base_dDiag.C_Check_OkC ((dtb__272).f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (ifacePrepared))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let next = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ f_AuxCache_auxCacheKey = key; f_AuxCache_auxCacheDecls = preparedAux; f_AuxCache_auxCacheStart = start; f_AuxCache_auxCacheDepCps = depCps; f_AuxCache_auxCacheCleanCps = cleanCps })) else B_dData_dMaybe.C_Maybe_Nothing) in (Base_dDiag.C_Check_OkC ({ f_DtIncrSetup_dsStartEc = (B_dData_dTuple_dOps.v_firstOf start); f_DtIncrSetup_dsStartGlobals = (B_dData_dTuple_dOps.v_secondOf start); f_DtIncrSetup_dsTermRecords = termRecords; f_DtIncrSetup_dsPrepared = preparedAux; f_DtIncrSetup_dsDecls = decls; f_DtIncrSetup_dsWarns = loaderWarns; f_DtIncrSetup_dsDepCps = depCps; f_DtIncrSetup_dsCleanCps = cleanCps; f_DtIncrSetup_dsNext = next }))))))))))))))))))))))))))

# 1097 "Vuna/Compiler/Driver/Dt.vuna"
let v_incrementalUnusedWarns = (fun (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc4 : string B_dData_dMaybe.t_Maybe) (mc5 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__276) -> ((B_dData_dList.v_filter (fun (d : Base_dDiag.t_Diagnostic) -> ((Base_dDiag.v_diagFileOf d) = dtb__276))) (((((Driver_dDt_dWarn.v_unusedWarns mc0) mc1) mc2) mc3) mc5))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1103 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsIncrementalCore = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.setup") (fun (_u : int) -> (((((v_dtIncrementalSetup ctx) resolved) depIfaces) cleanIfaces) cache)))) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.elab") (fun (_u : int) -> ((((Elab_dDriver.v_elabGoalsWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsDecls)))) (fun (gs : Elab_dDriver.t_DtGoalInfo B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = gs; B_dData_dTuple.f_Tuple2_t2_u1 = (s).f_DtIncrSetup_dsNext })))))))

# 1160 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckScoped = (fun (allDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (((Lowering_dProgram.v_checkProgramCodegenOf allDatas) defs) globals))))

# 1116 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFinishPackageScoped = (fun (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (next : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) cleanCps)) (Elab_dTypes.v_dtProgDefs prog))); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) cleanCps)) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (let checked = { f_CheckedPackage_checkedProgram = assembled; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf depCps); f_CheckedPackage_checkedWarnings = warns } in (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in ((Base_dCommon.v_bind (((v_dtCheckScoped allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just (checked)); B_dData_dTuple.f_Tuple2_t2_u1 = next })))))))))

# 1142 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFinishScoped = (fun (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in (let newDefs = (Elab_dTypes.v_dtProgDefs prog) in ((Base_dCommon.v_bind (((v_dtCheckScoped allDatas) newDefs) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = cache })))))))

# 1081 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalCheckedCore = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind (((((v_dtIncrementalSetup ctx) resolved) depIfaces) cleanIfaces) cache)) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsPrepared) (s).f_DtIncrSetup_dsDecls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let warns = ((B_dData_dList.v_append (s).f_DtIncrSetup_dsWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings prog)) ((((((v_incrementalUnusedWarns ctx) (v_resolvedModules resolved)) (v_instSymsOf prog)) (Elab_dTypes.v_dtProgDatas prog)) unusedFile) (Elab_dTypes.v_dtProgDefs prog)))) in ((Base_dCommon.v_bind (if needPackage then ((((((v_dtFinishPackageScoped (s).f_DtIncrSetup_dsWarns) (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (v_resolvedParts resolved)) (s).f_DtIncrSetup_dsNext) else ((((v_dtFinishScoped (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (s).f_DtIncrSetup_dsNext))) (fun (r : (t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = warns; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf r); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf r) }))))))))))

# 1005 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalChecked = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((((v_dtIncrementalCheckedCore ctx) resolved) depIfaces) cleanIfaces) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing)) (fun (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3) -> (match (v_checkedOfCore r) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__277) -> (Base_dDiag.C_Check_OkC (dtb__277))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "incremental check produced no package")
  | _ -> failwith "DT: impossible branch"
))))

# 1289 "Vuna/Compiler/Driver/Dt.vuna"
let v_findModuleNameField = (fun (i : Frontend_dAst.t_Import) -> (i).Frontend_dAst.f_Import_importName)

# 1294 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findModuleIface = (fun (mc0 : string) (mc1 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__278, dtb__279) -> (if ((Driver_dIface.v_msNameOf dtb__278) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__278)) else ((v_findModuleIface mc0) dtb__279))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1299 "Vuna/Compiler/Driver/Dt.vuna"
let v_ownersOfModule = (fun (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (m : Loader_dModules.t_Module) -> (match ((v_findModuleIface (Loader_dModules.v_moduleNameOf m)) ifaces) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__280) -> ((Driver_dOwner.v_unitOwnersOfCached (Loader_dModules.v_moduleNameOf m)) (Driver_dIface.v_msCachedOf dtb__280))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Driver_dOwner.v_unitOwnersOfDecls (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleDeclsOf m))
  | _ -> failwith "DT: impossible branch"
))

# 1305 "Vuna/Compiler/Driver/Dt.vuna"
let v_unitOwnersOfModules = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> ((B_dData_dList.v_map (v_ownersOfModule ifaces)) modules))

# 1310 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) -> (let roots = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) in (let cdir = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in (((((((((Driver_dSplitGen.v_generateDtSplitProgram nFs) moduleParts) entryDecls) prog) printResult) roots) cdir) extraDefLocs) reuse)))))

# 1310 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u811 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) in (let dtb_u_u812 = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let dtb_u_u813 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in ((Obj.magic (((((((((Driver_dSplitGen.v_generateDtSplitProgram nFs) moduleParts) entryDecls) prog) printResult) dtb_u_u811) dtb_u_u812) extraDefLocs) reuse)) _u_ueffTok)))))

# 1318 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental = (fun (dtb_u_u814 : string) (dtb_u_u815 : string) (dtb_u_u816 : string) (dtb_u_u817 : string) (dtb_u_u823 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u824 : string) (dtb_u_u825 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (dtb_u_u826 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u827 : t_CheckedPackage) (dtb_u_u828 : bool) (dtb_u_u829 : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (dtb_u_u830 : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) -> (let dtb_u_u831 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u825)) in (let dtb_u_u832 = ((v_unitOwnersOfModules dtb_u_u831) dtb_u_u826) in (Obj.repr ((fun (dtb_u_u837 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u840 = ((((((((((((v_splitGenerate_u_udirect dtb_u_u814) dtb_u_u815) dtb_u_u816) dtb_u_u817) dtb_u_u823) dtb_u_u832) (B_dData_dTuple_dOps.v_firstOf dtb_u_u825)) (dtb_u_u827).f_CheckedPackage_checkedProgram) dtb_u_u828) dtb_u_u829) dtb_u_u830) dtb_u_u837) in (let dtb_u_u842 = (match dtb_u_u840 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u844) -> (Base_dDiag.C_Check_ErrC (dtb_u_u844))
  | Base_dDiag.C_Check_OkC (dtb_u_u845) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u845; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u827 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u842))))))))

# 1318 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (_uentry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (checked : t_CheckedPackage) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u831 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let dtb_u_u832 = ((v_unitOwnersOfModules dtb_u_u831) ifaces) in (let dtb_u_u840 = ((((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u832) (B_dData_dTuple_dOps.v_firstOf parts)) (checked).f_CheckedPackage_checkedProgram) printResult) extraDefLocs) reuse) _u_ueffTok) in (let dtb_u_u842 = (match dtb_u_u840 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u844) -> (Base_dDiag.C_Check_ErrC (dtb_u_u844))
  | Base_dDiag.C_Check_OkC (dtb_u_u845) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u845; B_dData_dTuple.f_Tuple2_t2_u1 = checked }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u842)))))

# 1341 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPrepared = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (pte : t_PreparedTestEntry) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) -> ((((((((((((v_dtGenerateIncremental nFs) nConsole) nEnv) nProcess) ctx) entry) (pte).f_PreparedTestEntry_pteParts) (pte).f_PreparedTestEntry_pteIfaces) (pte).f_PreparedTestEntry_pteChecked) false) B_dData_dList.C_List_Nil) reuse))

# 1341 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPrepared_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (pte : t_PreparedTestEntry) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic ((((((((((((v_dtGenerateIncremental nFs) nConsole) nEnv) nProcess) ctx) entry) (pte).f_PreparedTestEntry_pteParts) (pte).f_PreparedTestEntry_pteIfaces) (pte).f_PreparedTestEntry_pteChecked) false) B_dData_dList.C_List_Nil) reuse)) _u_ueffTok))

# 1368 "Vuna/Compiler/Driver/Dt.vuna"
let v_importsOfModuleNames = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append (m).Loader_dModules.f_Module_moduleImportsOf) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 1377 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_importsEdgeCount = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__285, dtb__286) -> ((B_dData_dList.v_length (v_importsOfModuleNames dtb__285)) + (v_importsEdgeCount dtb__286))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1374 "Vuna/Compiler/Driver/Dt.vuna"
let v_closureFuel = (fun (mods : Loader_dModules.t_Module B_dData_dList.t_List) (starts : string B_dData_dList.t_List) -> ((((B_dData_dList.v_length starts) + (B_dData_dList.v_length mods)) + (v_importsEdgeCount mods)) + 1))

# 1381 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_closureGo = (fun (mc0 : int) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__287, dtb__288) -> (if (mc0 <= 0) then mc2 else (if ((B_dData_dList.v_memName dtb__287) mc2) then ((((v_closureGo mc0) mc1) mc2) dtb__288) else (match ((Loader_dModules.v_findModule mc1) dtb__287) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__287, mc2))) dtb__288)
  | B_dData_dMaybe.C_Maybe_Just (dtb__289) -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__287, mc2))) ((B_dData_dList.v_append dtb__288) (v_importsOfModuleNames dtb__289)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1393 "Vuna/Compiler/Driver/Dt.vuna"
let v_filterProjectToImports = (fun (mc0 : string) (mc1 : Loader_dModules.t_Project) -> (match mc1 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__290; Loader_dModules.f_Project_projectEntryImports = dtb__291; Loader_dModules.f_Project_projectImplicitImports = dtb__292; Loader_dModules.f_Project_projectModules = dtb__293; Loader_dModules.f_Project_projectEntryPkg = dtb__294; Loader_dModules.f_Project_projectEntryFixities = dtb__295; Loader_dModules.f_Project_projectEntryName = dtb__296; Loader_dModules.f_Project_projectEntryModule = dtb__297; Loader_dModules.f_Project_projectEntryFacts = dtb__298 } -> (let entryStarts = ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append dtb__291) dtb__292)) in (let ownNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = mc0))) dtb__293)) in (let starts = ((B_dData_dList.v_append entryStarts) ownNames) in (let closed = ((((v_closureGo ((v_closureFuel dtb__293) starts)) dtb__293) B_dData_dList.C_List_Nil) starts) in (let kept = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) closed))) dtb__293) in { B_dData_dTuple.f_Tuple2_t2_u0 = { Loader_dModules.f_Project_projectEntryDecls = dtb__290; Loader_dModules.f_Project_projectEntryImports = dtb__291; Loader_dModules.f_Project_projectImplicitImports = dtb__292; Loader_dModules.f_Project_projectModules = kept; Loader_dModules.f_Project_projectEntryPkg = dtb__294; Loader_dModules.f_Project_projectEntryFixities = dtb__295; Loader_dModules.f_Project_projectEntryName = dtb__296; Loader_dModules.f_Project_projectEntryModule = dtb__297; Loader_dModules.f_Project_projectEntryFacts = dtb__298 }; B_dData_dTuple.f_Tuple2_t2_u1 = kept })))))
  | _ -> failwith "DT: impossible branch"
))

# 1403 "Vuna/Compiler/Driver/Dt.vuna"
let v_preloadKeepOf = (fun (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (mods : Loader_dModules.t_Module B_dData_dList.t_List) -> ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) mods)))) ifaces)))

# 944 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsIncremental = (fun (dtb_u_u893 : string) (dtb_u_u894 : string) (dtb_u_u895 : string) (dtb_u_u900 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u901 : t_CheckTarget) (dtb_u_u902 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u903 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u904 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u902)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u903))) in (let dtb_u_u905 = ((B_dData_dList.v_append dtb_u_u902) dtb_u_u903) in (Obj.repr ((fun (dtb_u_u910 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u913 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u910) in (let dtb_u_u919 = Obj.obj ((match dtb_u_u901 with
  | C_CheckTarget_TargetEntry (dtb_u_u921) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded dtb_u_u893) dtb_u_u900) dtb_u_u921) dtb_u_u904)
  | C_CheckTarget_TargetModules (dtb_u_u922) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded dtb_u_u893) dtb_u_u900) dtb_u_u922) dtb_u_u904)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u923 = (dtb_u_u919 dtb_u_u910) in (match dtb_u_u923 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u924) -> (let dtb_u_u926 = (Base_dDiag.C_Check_ErrC (dtb_u_u924)) in dtb_u_u926)
  | Base_dDiag.C_Check_OkC (dtb_u_u928) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u900)) dtb_u_u928) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u929; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u930 } -> (let dtb_u_u938 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u910) in (let dtb_u_u940 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u900)) ((v_preloadKeepOf dtb_u_u905) dtb_u_u930)) dtb_u_u929) in dtb_u_u940))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 944 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u904 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u905 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u913 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u919 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u921) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded nFs) ctx) dtb_u_u921) dtb_u_u904)
  | C_CheckTarget_TargetModules (dtb_u_u922) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded nFs) ctx) dtb_u_u922) dtb_u_u904)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u923 = (dtb_u_u919 _u_ueffTok) in (match dtb_u_u923 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u924) -> (let dtb_u_u926 = (Base_dDiag.C_Check_ErrC (dtb_u_u924)) in dtb_u_u926)
  | Base_dDiag.C_Check_OkC (dtb_u_u928) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u928) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u929; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u930 } -> (let dtb_u_u938 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u940 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u905) dtb_u_u930)) dtb_u_u929) in dtb_u_u940))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1407 "Vuna/Compiler/Driver/Dt.vuna"
let v_materializedDeps = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let depNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) <> pkg))) (B_dData_dTuple_dOps.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) depNames))) ifaces)))

# 478 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux = (fun (dtb_u_u948 : string) (dtb_u_u949 : string) (dtb_u_u950 : string) (dtb_u_u951 : string) (dtb_u_u952 : string) (dtb_u_u959 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u960 : string) (dtb_u_u961 : string) (dtb_u_u962 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u963 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u964 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u962)))) else 0) in (let dtb_u_u965 = (String.concat "" [dtb_u_u960; "\n"; v_replExprName; " = "; dtb_u_u961; "\n"]) in (Obj.repr ((fun (dtb_u_u970 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u973 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect dtb_u_u948) dtb_u_u959) "<repl>") dtb_u_u965) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u962)) dtb_u_u970) in (match dtb_u_u973 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u974) -> (let dtb_u_u976 = (Base_dDiag.C_Check_ErrC (dtb_u_u974)) in dtb_u_u976)
  | Base_dDiag.C_Check_OkC (dtb_u_u978) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u959)) dtb_u_u978) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u979; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u980 } -> (let dtb_u_u981 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u959)) dtb_u_u980) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u962)) in (let dtb_u_u982 = (if ((B_dData_dList.v_length dtb_u_u981) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u981))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u981) = 0) then (let dtb_u_u984 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u959)) ((v_preloadKeepOf dtb_u_u962) dtb_u_u980)) dtb_u_u979) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u986) -> (Base_dDiag.C_Check_ErrC (dtb_u_u986))
  | Base_dDiag.C_Check_OkC (dtb_u_u987) -> (let dtb_u_u988 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u959)) (v_resolvedParts dtb_u_u987)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u962))) in ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u988)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u959)) dtb_u_u988) (v_resolvedParts dtb_u_u987)) dtb_u_u962) dtb_u_u963))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u984) else (let dtb_u_u996 = (((((((v_replProgramFull_u_udirect dtb_u_u948) dtb_u_u949) dtb_u_u950) dtb_u_u959) dtb_u_u960) dtb_u_u961) dtb_u_u970) in (let dtb_u_u998 = (match dtb_u_u996 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1000) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1000))
  | Base_dDiag.C_Check_OkC (dtb_u_u1001) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1001; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u963 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u998)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))

# 478 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u964 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u965 = (String.concat "" [program; "\n"; v_replExprName; " = "; exprSource; "\n"]) in (let dtb_u_u973 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) "<repl>") dtb_u_u965) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u973 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u974) -> (let dtb_u_u976 = (Base_dDiag.C_Check_ErrC (dtb_u_u974)) in dtb_u_u976)
  | Base_dDiag.C_Check_OkC (dtb_u_u978) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u978) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u979; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u980 } -> (let dtb_u_u981 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u980) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ifaces)) in (let dtb_u_u982 = (if ((B_dData_dList.v_length dtb_u_u981) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u981))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u981) = 0) then (let dtb_u_u984 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u980)) dtb_u_u979) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u986) -> (Base_dDiag.C_Check_ErrC (dtb_u_u986))
  | Base_dDiag.C_Check_OkC (dtb_u_u987) -> (let dtb_u_u988 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u987)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u988)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u988) (v_resolvedParts dtb_u_u987)) ifaces) cache))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u984) else (let dtb_u_u996 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u998 = (match dtb_u_u996 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1000) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1000))
  | Base_dDiag.C_Check_OkC (dtb_u_u1001) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1001; B_dData_dTuple.f_Tuple2_t2_u1 = cache }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u998)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 467 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces = (fun (dtb_u_u1002 : string) (dtb_u_u1003 : string) (dtb_u_u1004 : string) (dtb_u_u1005 : string) (dtb_u_u1006 : string) (dtb_u_u1013 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1014 : string) (dtb_u_u1015 : string) (dtb_u_u1016 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1021 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1024 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1002) dtb_u_u1003) dtb_u_u1004) dtb_u_u1005) dtb_u_u1006) dtb_u_u1013) dtb_u_u1014) dtb_u_u1015) dtb_u_u1016) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u1021) in (let dtb_u_u1026 = (match dtb_u_u1024 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1028) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1028))
  | Base_dDiag.C_Check_OkC (dtb_u_u1029) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1029)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1026))))))

# 467 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1024 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok) in (let dtb_u_u1026 = (match dtb_u_u1024 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1028) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1028))
  | Base_dDiag.C_Check_OkC (dtb_u_u1029) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1029)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1026)))

# 512 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache = (fun (dtb_u_u1030 : string) (dtb_u_u1031 : string) (dtb_u_u1032 : string) (dtb_u_u1033 : string) (dtb_u_u1034 : string) (dtb_u_u1041 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1042 : string) (dtb_u_u1043 : string) (dtb_u_u1044 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1045 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1050 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1053 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1030) dtb_u_u1031) dtb_u_u1032) dtb_u_u1033) dtb_u_u1034) dtb_u_u1041) dtb_u_u1042) dtb_u_u1043) dtb_u_u1044) dtb_u_u1045) dtb_u_u1050) in (let dtb_u_u1055 = (match dtb_u_u1053 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1057) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1057))
  | Base_dDiag.C_Check_OkC (dtb_u_u1058) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1058))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1058))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1059) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1059))
  | Base_dDiag.C_Check_OkC (dtb_u_u1060) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1060; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1058) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1055))))))

# 512 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1053 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u1055 = (match dtb_u_u1053 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1057) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1057))
  | Base_dDiag.C_Check_OkC (dtb_u_u1058) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1058))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1058))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1059) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1059))
  | Base_dDiag.C_Check_OkC (dtb_u_u1060) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1060; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1058) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1055)))

# 525 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache = (fun (dtb_u_u1061 : string) (dtb_u_u1062 : string) (dtb_u_u1063 : string) (dtb_u_u1064 : string) (dtb_u_u1065 : string) (dtb_u_u1072 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1073 : string) (dtb_u_u1074 : string) (dtb_u_u1075 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1076 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1081 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1084 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1061) dtb_u_u1062) dtb_u_u1063) dtb_u_u1064) dtb_u_u1065) dtb_u_u1072) dtb_u_u1073) dtb_u_u1074) dtb_u_u1075) dtb_u_u1076) dtb_u_u1081) in (let dtb_u_u1086 = (match dtb_u_u1084 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1088) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1088))
  | Base_dDiag.C_Check_OkC (dtb_u_u1089) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1089))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1089))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1090) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1090))
  | Base_dDiag.C_Check_OkC (dtb_u_u1091) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1091; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1089) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1086))))))

# 525 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1084 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u1086 = (match dtb_u_u1084 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1088) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1088))
  | Base_dDiag.C_Check_OkC (dtb_u_u1089) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1089))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1089))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1090) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1090))
  | Base_dDiag.C_Check_OkC (dtb_u_u1091) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1091; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1089) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1086)))

# 538 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces = (fun (dtb_u_u1092 : string) (dtb_u_u1093 : string) (dtb_u_u1094 : string) (dtb_u_u1095 : string) (dtb_u_u1096 : string) (dtb_u_u1103 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1104 : string) (dtb_u_u1105 : string) (dtb_u_u1106 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1111 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1114 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u1092) dtb_u_u1093) dtb_u_u1094) dtb_u_u1095) dtb_u_u1096) dtb_u_u1103) dtb_u_u1104) dtb_u_u1105) dtb_u_u1106) dtb_u_u1111) in (let dtb_u_u1116 = (match dtb_u_u1114 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1118) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1118))
  | Base_dDiag.C_Check_OkC (dtb_u_u1119) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u1119)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1119))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1116))))))

# 538 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1114 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u1116 = (match dtb_u_u1114 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1118) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1118))
  | Base_dDiag.C_Check_OkC (dtb_u_u1119) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u1119)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1119))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1116)))

# 548 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces = (fun (dtb_u_u1120 : string) (dtb_u_u1121 : string) (dtb_u_u1122 : string) (dtb_u_u1123 : string) (dtb_u_u1124 : string) (dtb_u_u1131 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1132 : string) (dtb_u_u1133 : string) (dtb_u_u1134 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1139 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1142 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u1120) dtb_u_u1121) dtb_u_u1122) dtb_u_u1123) dtb_u_u1124) dtb_u_u1131) dtb_u_u1132) dtb_u_u1133) dtb_u_u1134) dtb_u_u1139) in (let dtb_u_u1144 = (match dtb_u_u1142 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1146) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1146))
  | Base_dDiag.C_Check_OkC (dtb_u_u1147) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u1147)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1147))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1144))))))

# 548 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1142 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u1144 = (match dtb_u_u1142 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1146) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1146))
  | Base_dDiag.C_Check_OkC (dtb_u_u1147) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u1147)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1147))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1144)))

# 1413 "Vuna/Compiler/Driver/Dt.vuna"
let v_materializedOwn = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let ourNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkg))) (B_dData_dTuple_dOps.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) ourNames))) ifaces)))

# 1182 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith = (fun (dtb_u_u1154 : string) (dtb_u_u1155 : string) (dtb_u_u1156 : string) (dtb_u_u1157 : string) (dtb_u_u1158 : string) (dtb_u_u1165 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1166 : string) (dtb_u_u1167 : string) (dtb_u_u1168 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1169 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1170 : t_AuxCache B_dData_dMaybe.t_Maybe) (dtb_u_u1171 : bool) (dtb_u_u1172 : string B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1173 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1165) in (let dtb_u_u1174 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1168)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u1169))) in (let dtb_u_u1175 = ((B_dData_dList.v_append dtb_u_u1168) dtb_u_u1169) in (Obj.repr ((fun (dtb_u_u1180 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1183 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1154) dtb_u_u1165) dtb_u_u1166) dtb_u_u1167) dtb_u_u1174) dtb_u_u1180) in (let dtb_u_u1185 = (match dtb_u_u1183 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1187) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1187))
  | Base_dDiag.C_Check_OkC (dtb_u_u1188) -> (match ((v_filterProjectToImports dtb_u_u1173) dtb_u_u1188) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1189; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1190 } -> (let dtb_u_u1191 = (((v_missingDepModules dtb_u_u1173) dtb_u_u1190) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1175)) in (let dtb_u_u1192 = (if ((B_dData_dList.v_length dtb_u_u1191) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1191))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1191) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = false; B_dData_dTuple.f_Tuple4_t4_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple4_t4_u2 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1170 })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1165)) ((v_preloadKeepOf dtb_u_u1175) dtb_u_u1190)) dtb_u_u1189) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1193) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1193))
  | Base_dDiag.C_Check_OkC (dtb_u_u1194) -> (let dtb_u_u1195 = (((((((v_dtIncrementalCheckedCore dtb_u_u1165) dtb_u_u1194) (((v_materializedDeps dtb_u_u1173) (v_resolvedParts dtb_u_u1194)) dtb_u_u1168)) (((v_materializedOwn dtb_u_u1173) (v_resolvedParts dtb_u_u1194)) dtb_u_u1169)) dtb_u_u1170) dtb_u_u1171) dtb_u_u1172) in (match dtb_u_u1195 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1196) -> (match dtb_u_u1196 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1197; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1198; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1199 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = true; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1197; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1198; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1199 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1200) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1200))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1185)))))))))

# 1182 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1173 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1174 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1175 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1183 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u1174) _u_ueffTok) in (let dtb_u_u1185 = (match dtb_u_u1183 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1187) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1187))
  | Base_dDiag.C_Check_OkC (dtb_u_u1188) -> (match ((v_filterProjectToImports dtb_u_u1173) dtb_u_u1188) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1189; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1190 } -> (let dtb_u_u1191 = (((v_missingDepModules dtb_u_u1173) dtb_u_u1190) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1175)) in (let dtb_u_u1192 = (if ((B_dData_dList.v_length dtb_u_u1191) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1191))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1191) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = false; B_dData_dTuple.f_Tuple4_t4_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple4_t4_u2 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple4_t4_u3 = cache })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1175) dtb_u_u1190)) dtb_u_u1189) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1193) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1193))
  | Base_dDiag.C_Check_OkC (dtb_u_u1194) -> (let dtb_u_u1195 = (((((((v_dtIncrementalCheckedCore ctx) dtb_u_u1194) (((v_materializedDeps dtb_u_u1173) (v_resolvedParts dtb_u_u1194)) depIfaces)) (((v_materializedOwn dtb_u_u1173) (v_resolvedParts dtb_u_u1194)) cleanIfaces)) cache) needPackage) unusedFile) in (match dtb_u_u1195 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1196) -> (match dtb_u_u1196 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1197; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1198; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1199 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = true; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1197; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1198; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1199 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1200) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1200))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1185))))))

# 1171 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing))

# 1171 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok))

# 1178 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label))))

# 1178 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label)))) _u_ueffTok))

# 1213 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental = (fun (dtb_u_u1236 : string) (dtb_u_u1237 : string) (dtb_u_u1238 : string) (dtb_u_u1243 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1244 : string) (dtb_u_u1245 : string) (dtb_u_u1246 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1247 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1248 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1249 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1243) in (let dtb_u_u1250 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1246)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u1247))) in (let dtb_u_u1251 = ((B_dData_dList.v_append dtb_u_u1246) dtb_u_u1247) in (Obj.repr ((fun (dtb_u_u1256 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1259 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1236) dtb_u_u1243) dtb_u_u1244) dtb_u_u1245) dtb_u_u1250) dtb_u_u1256) in (let dtb_u_u1261 = (match dtb_u_u1259 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1263) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1263))
  | Base_dDiag.C_Check_OkC (dtb_u_u1264) -> (match ((v_filterProjectToImports dtb_u_u1249) dtb_u_u1264) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1265; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1266 } -> (let dtb_u_u1267 = (((v_missingDepModules dtb_u_u1249) dtb_u_u1266) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1251)) in (let dtb_u_u1268 = (if ((B_dData_dList.v_length dtb_u_u1267) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1267) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = false; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1248 })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1243)) ((v_preloadKeepOf dtb_u_u1251) dtb_u_u1266)) dtb_u_u1265) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1269) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1269))
  | Base_dDiag.C_Check_OkC (dtb_u_u1270) -> (match (((((v_dtGoalsIncrementalCore dtb_u_u1243) dtb_u_u1270) (((v_materializedDeps dtb_u_u1249) (v_resolvedParts dtb_u_u1270)) dtb_u_u1246)) (((v_materializedOwn dtb_u_u1249) (v_resolvedParts dtb_u_u1270)) dtb_u_u1247)) dtb_u_u1248) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1271) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1271))
  | Base_dDiag.C_Check_OkC (dtb_u_u1272) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = true; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1272); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1272) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1261)))))))))

# 1213 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1249 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1250 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1251 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1259 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u1250) _u_ueffTok) in (let dtb_u_u1261 = (match dtb_u_u1259 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1263) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1263))
  | Base_dDiag.C_Check_OkC (dtb_u_u1264) -> (match ((v_filterProjectToImports dtb_u_u1249) dtb_u_u1264) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1265; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1266 } -> (let dtb_u_u1267 = (((v_missingDepModules dtb_u_u1249) dtb_u_u1266) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1251)) in (let dtb_u_u1268 = (if ((B_dData_dList.v_length dtb_u_u1267) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1267) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = false; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = cache })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1251) dtb_u_u1266)) dtb_u_u1265) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1269) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1269))
  | Base_dDiag.C_Check_OkC (dtb_u_u1270) -> (match (((((v_dtGoalsIncrementalCore ctx) dtb_u_u1270) (((v_materializedDeps dtb_u_u1249) (v_resolvedParts dtb_u_u1270)) depIfaces)) (((v_materializedOwn dtb_u_u1249) (v_resolvedParts dtb_u_u1270)) cleanIfaces)) cache) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1271) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1271))
  | Base_dDiag.C_Check_OkC (dtb_u_u1272) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = true; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1272); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1272) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1261))))))

# 1245 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental = (fun (dtb_u_u1273 : string) (dtb_u_u1274 : string) (dtb_u_u1275 : string) (dtb_u_u1276 : string) (dtb_u_u1277 : string) (dtb_u_u1284 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1285 : string) (dtb_u_u1286 : string) (dtb_u_u1287 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1288 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1293 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1296 = (((((((((((((v_dtCheckSourceIncremental_u_udirect dtb_u_u1273) dtb_u_u1274) dtb_u_u1275) dtb_u_u1276) dtb_u_u1277) dtb_u_u1284) dtb_u_u1285) dtb_u_u1286) dtb_u_u1287) B_dData_dList.C_List_Nil) dtb_u_u1288) true) dtb_u_u1293) in (let dtb_u_u1298 = (let dtb_u_u1300 = dtb_u_u1296 in (match dtb_u_u1300 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1301) -> (match dtb_u_u1301 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb_u_u1302; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1303; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1304; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1305 } -> (match dtb_u_u1304 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1306) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u1306).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1307) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1307))
  | Base_dDiag.C_Check_OkC (dtb_u_u1308) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1302; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1308; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1305 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1302; B_dData_dTuple.f_Tuple3_t3_u1 = ""; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1305 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1309) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1309))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u1298))))))

# 1245 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1296 = (((((((((((((v_dtCheckSourceIncremental_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) B_dData_dList.C_List_Nil) cache) true) _u_ueffTok) in (let dtb_u_u1298 = (let dtb_u_u1300 = dtb_u_u1296 in (match dtb_u_u1300 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1301) -> (match dtb_u_u1301 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb_u_u1302; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1303; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1304; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1305 } -> (match dtb_u_u1304 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1306) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u1306).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1307) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1307))
  | Base_dDiag.C_Check_OkC (dtb_u_u1308) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1302; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1308; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1305 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1302; B_dData_dTuple.f_Tuple3_t3_u1 = ""; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1305 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1309) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1309))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u1298)))

# 1345 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental = (fun (dtb_u_u1310 : string) (dtb_u_u1311 : string) (dtb_u_u1312 : string) (dtb_u_u1313 : string) (dtb_u_u1314 : string) (dtb_u_u1315 : string) (dtb_u_u1323 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1324 : string) (dtb_u_u1325 : bool) (dtb_u_u1326 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1327 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1332 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1335 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1310) dtb_u_u1312) dtb_u_u1313) dtb_u_u1323) (C_CheckTarget_TargetEntry (dtb_u_u1324))) dtb_u_u1326) dtb_u_u1327) dtb_u_u1332) in (match dtb_u_u1335 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1336) -> (let dtb_u_u1338 = (Base_dDiag.C_Check_ErrC (dtb_u_u1336)) in dtb_u_u1338)
  | Base_dDiag.C_Check_OkC (dtb_u_u1340) -> (let dtb_u_u1341 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1323) in (let dtb_u_u1342 = (v_resolvedParts dtb_u_u1340) in (let dtb_u_u1343 = (((v_materializedOwn dtb_u_u1341) dtb_u_u1342) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1327)) in (let dtb_u_u1344 = (((v_materializedDeps dtb_u_u1341) dtb_u_u1342) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1326)) in (match ((((v_dtIncrementalChecked dtb_u_u1323) dtb_u_u1340) dtb_u_u1344) dtb_u_u1343) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1345) -> (let dtb_u_u1347 = (Base_dDiag.C_Check_ErrC (dtb_u_u1345)) in dtb_u_u1347)
  | Base_dDiag.C_Check_OkC (dtb_u_u1349) -> ((Obj.magic ((((((((((((v_dtGenerateIncremental dtb_u_u1310) dtb_u_u1311) dtb_u_u1312) dtb_u_u1313) dtb_u_u1323) dtb_u_u1324) dtb_u_u1342) ((B_dData_dList.v_append dtb_u_u1326) dtb_u_u1327)) dtb_u_u1349) dtb_u_u1325) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing)) dtb_u_u1332)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1345 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1335 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) depIfaces) cleanIfaces) _u_ueffTok) in (match dtb_u_u1335 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1336) -> (let dtb_u_u1338 = (Base_dDiag.C_Check_ErrC (dtb_u_u1336)) in dtb_u_u1338)
  | Base_dDiag.C_Check_OkC (dtb_u_u1340) -> (let dtb_u_u1341 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1342 = (v_resolvedParts dtb_u_u1340) in (let dtb_u_u1343 = (((v_materializedOwn dtb_u_u1341) dtb_u_u1342) (Driver_dIface.v_restoreDefLocsSpans cleanIfaces)) in (let dtb_u_u1344 = (((v_materializedDeps dtb_u_u1341) dtb_u_u1342) (Driver_dIface.v_restoreDefLocsSpans depIfaces)) in (match ((((v_dtIncrementalChecked ctx) dtb_u_u1340) dtb_u_u1344) dtb_u_u1343) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1345) -> (let dtb_u_u1347 = (Base_dDiag.C_Check_ErrC (dtb_u_u1345)) in dtb_u_u1347)
  | Base_dDiag.C_Check_OkC (dtb_u_u1349) -> ((Obj.magic ((((((((((((v_dtGenerateIncremental nFs) nConsole) nEnv) nProcess) ctx) entry) dtb_u_u1342) ((B_dData_dList.v_append depIfaces) cleanIfaces)) dtb_u_u1349) printResult) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1420 "Vuna/Compiler/Driver/Dt.vuna"
let v_maybeIfaces = (fun (mm : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe B_dData_dList.C_List_Nil) mm))

# 1424 "Vuna/Compiler/Driver/Dt.vuna"
let v_testEntryOutcome = (fun (entry : string) (prog : Elab_dTypes.t_DtProgram) -> (match ((Driver_dDt_dInterp.v_mainInfoOfDefs entry) (Elab_dTypes.v_dtProgDefs prog)) with
  | Base_dDiag.C_Check_ErrC (dtb__387) -> (Base_dDiag.C_Check_ErrC (dtb__387))
  | Base_dDiag.C_Check_OkC (dtb__388) -> (if (Driver_dDt_dInterp.v_isPureTestKind (dtb__388).Driver_dDt_dInterp.f_MainInfo_miKind) then (match (Driver_dDt_dInterp.v_evalDtMain prog) with
  | Base_dDiag.C_Check_ErrC (dtb__389) -> (Base_dDiag.C_Check_ErrC (dtb__389))
  | Base_dDiag.C_Check_OkC (dtb__390) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__388).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__390 }))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__388).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dTuple.f_Tuple2_t2_u1 = "" })))
  | _ -> failwith "DT: impossible branch"
))

# 1437 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull = (fun (dtb_u_u1357 : string) (dtb_u_u1358 : string) (dtb_u_u1359 : string) (dtb_u_u1364 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1365 : string) -> (Obj.repr ((fun (dtb_u_u1370 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1373 = ((((((v_dtLoadParts_u_udirect dtb_u_u1357) dtb_u_u1358) dtb_u_u1359) dtb_u_u1364) (C_CheckTarget_TargetEntry (dtb_u_u1365))) dtb_u_u1370) in (let dtb_u_u1375 = (match dtb_u_u1373 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1377) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1377))
  | Base_dDiag.C_Check_OkC (dtb_u_u1378) -> (let dtb_u_u1379 = (v_resolvedParts dtb_u_u1378) in (let dtb_u_u1380 = (v_resolvedWarns dtb_u_u1378) in (let dtb_u_u1381 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1379)) in (let dtb_u_u1382 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1381)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1379)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1382)) (fun (dtb_u_u1383 : Elab_dTypes.t_DtProgram) -> (let dtb_u_u1384 = { f_CheckedPackage_checkedProgram = dtb_u_u1383; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1379); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1379); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = ((B_dData_dList.v_append dtb_u_u1380) (Elab_dTypes.v_dtProgWarnings dtb_u_u1383)) } in ((Base_dCommon.v_bind ((v_testEntryOutcome dtb_u_u1365) dtb_u_u1383)) (fun (dtb_u_u1385 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1385); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1385); f_PreparedTestEntry_pteParts = dtb_u_u1379; f_PreparedTestEntry_pteIfaces = B_dData_dList.C_List_Nil; f_PreparedTestEntry_pteChecked = dtb_u_u1384 })))))))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1375))))))

# 1437 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1373 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u1375 = (match dtb_u_u1373 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1377) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1377))
  | Base_dDiag.C_Check_OkC (dtb_u_u1378) -> (let dtb_u_u1379 = (v_resolvedParts dtb_u_u1378) in (let dtb_u_u1380 = (v_resolvedWarns dtb_u_u1378) in (let dtb_u_u1381 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1379)) in (let dtb_u_u1382 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1381)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1379)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1382)) (fun (dtb_u_u1383 : Elab_dTypes.t_DtProgram) -> (let dtb_u_u1384 = { f_CheckedPackage_checkedProgram = dtb_u_u1383; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1379); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1379); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = ((B_dData_dList.v_append dtb_u_u1380) (Elab_dTypes.v_dtProgWarnings dtb_u_u1383)) } in ((Base_dCommon.v_bind ((v_testEntryOutcome entry) dtb_u_u1383)) (fun (dtb_u_u1385 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1385); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1385); f_PreparedTestEntry_pteParts = dtb_u_u1379; f_PreparedTestEntry_pteIfaces = B_dData_dList.C_List_Nil; f_PreparedTestEntry_pteChecked = dtb_u_u1384 })))))))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1375)))

# 1465 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry = (fun (dtb_u_u1386 : string) (dtb_u_u1387 : string) (dtb_u_u1388 : string) (dtb_u_u1393 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1394 : string) (dtb_u_u1395 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1396 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (match dtb_u_u1395 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1397) -> (let dtb_u_u1398 = (v_maybeIfaces dtb_u_u1396) in (Obj.repr ((fun (dtb_u_u1403 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1406 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1386) dtb_u_u1387) dtb_u_u1388) dtb_u_u1393) (C_CheckTarget_TargetEntry (dtb_u_u1394))) dtb_u_u1397) dtb_u_u1398) dtb_u_u1403) in (let dtb_u_u1408 = (match dtb_u_u1406 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1410) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1410))
  | Base_dDiag.C_Check_OkC (dtb_u_u1411) -> (let dtb_u_u1412 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1393) in (let dtb_u_u1413 = (((v_materializedDeps dtb_u_u1412) (v_resolvedParts dtb_u_u1411)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1397)) in (let dtb_u_u1414 = (((v_materializedOwn dtb_u_u1412) (v_resolvedParts dtb_u_u1411)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1398)) in (let dtb_u_u1415 = (((((((v_dtIncrementalCheckedCore dtb_u_u1393) dtb_u_u1411) dtb_u_u1413) dtb_u_u1414) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1415 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1416) -> (match dtb_u_u1416 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1417; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1418; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1419 } -> (match dtb_u_u1418 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1420) -> ((Base_dCommon.v_bind ((v_testEntryOutcome dtb_u_u1394) (dtb_u_u1420).f_CheckedPackage_checkedProgram)) (fun (dtb_u_u1421 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1421); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1421); f_PreparedTestEntry_pteParts = (v_resolvedParts dtb_u_u1411); f_PreparedTestEntry_pteIfaces = ((B_dData_dList.v_append dtb_u_u1397) dtb_u_u1398); f_PreparedTestEntry_pteChecked = dtb_u_u1420 }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1422) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1422))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1408))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_dtEvalTestEntryFull dtb_u_u1386) dtb_u_u1387) dtb_u_u1388) dtb_u_u1393) dtb_u_u1394)
  | _ -> failwith "DT: impossible branch"
))

# 1465 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : string) (mc2 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc3 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1397) -> (let dtb_u_u1398 = (v_maybeIfaces mc3) in (let dtb_u_u1406 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) mc0) (C_CheckTarget_TargetEntry (mc1))) dtb_u_u1397) dtb_u_u1398) _u_ueffTok) in (let dtb_u_u1408 = (match dtb_u_u1406 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1410) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1410))
  | Base_dDiag.C_Check_OkC (dtb_u_u1411) -> (let dtb_u_u1412 = (Frontend_dPackages_dPkg.v_contextPackageName mc0) in (let dtb_u_u1413 = (((v_materializedDeps dtb_u_u1412) (v_resolvedParts dtb_u_u1411)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1397)) in (let dtb_u_u1414 = (((v_materializedOwn dtb_u_u1412) (v_resolvedParts dtb_u_u1411)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1398)) in (let dtb_u_u1415 = (((((((v_dtIncrementalCheckedCore mc0) dtb_u_u1411) dtb_u_u1413) dtb_u_u1414) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1415 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1416) -> (match dtb_u_u1416 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1417; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1418; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1419 } -> (match dtb_u_u1418 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1420) -> ((Base_dCommon.v_bind ((v_testEntryOutcome mc1) (dtb_u_u1420).f_CheckedPackage_checkedProgram)) (fun (dtb_u_u1421 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1421); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1421); f_PreparedTestEntry_pteParts = (v_resolvedParts dtb_u_u1411); f_PreparedTestEntry_pteIfaces = ((B_dData_dList.v_append dtb_u_u1397) dtb_u_u1398); f_PreparedTestEntry_pteChecked = dtb_u_u1420 }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1422) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1422))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1408)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_dtEvalTestEntryFull nFs) nEnv) nProcess) mc0) mc1)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1488 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsWithIfaces = (fun (dtb_u_u1423 : string) (dtb_u_u1424 : string) (dtb_u_u1425 : string) (dtb_u_u1430 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1431 : t_CheckTarget) (dtb_u_u1432 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u1433 = (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1432) in (Obj.repr ((fun (dtb_u_u1438 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1441 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u1438) in (let dtb_u_u1447 = Obj.obj ((match dtb_u_u1431 with
  | C_CheckTarget_TargetEntry (dtb_u_u1449) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded dtb_u_u1423) dtb_u_u1430) dtb_u_u1449) dtb_u_u1433)
  | C_CheckTarget_TargetModules (dtb_u_u1450) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded dtb_u_u1423) dtb_u_u1430) dtb_u_u1450) dtb_u_u1433)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1451 = (dtb_u_u1447 dtb_u_u1438) in (match dtb_u_u1451 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1452) -> (let dtb_u_u1454 = (Base_dDiag.C_Check_ErrC (dtb_u_u1452)) in dtb_u_u1454)
  | Base_dDiag.C_Check_OkC (dtb_u_u1456) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1430)) dtb_u_u1456) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1457; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1458 } -> (let dtb_u_u1466 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1438) in (let dtb_u_u1468 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1430)) ((v_preloadKeepOf dtb_u_u1432) dtb_u_u1458)) dtb_u_u1457) in dtb_u_u1468))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1488 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1433 = (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces) in (let dtb_u_u1441 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u1447 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u1449) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded nFs) ctx) dtb_u_u1449) dtb_u_u1433)
  | C_CheckTarget_TargetModules (dtb_u_u1450) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded nFs) ctx) dtb_u_u1450) dtb_u_u1433)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1451 = (dtb_u_u1447 _u_ueffTok) in (match dtb_u_u1451 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1452) -> (let dtb_u_u1454 = (Base_dDiag.C_Check_ErrC (dtb_u_u1452)) in dtb_u_u1454)
  | Base_dDiag.C_Check_OkC (dtb_u_u1456) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1456) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1457; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1458 } -> (let dtb_u_u1466 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u1468 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1458)) dtb_u_u1457) in dtb_u_u1468))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 1540 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith = (fun (dtb_u_u1470 : string) (dtb_u_u1471 : string) (dtb_u_u1472 : string) (dtb_u_u1473 : string) (dtb_u_u1479 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1480 : string) (dtb_u_u1481 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (dtb_u_u1482 : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (dtb_u_u1483 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1484 : bool) (dtb_u_u1485 : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> (let dtb_u_u1486 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1479) in (let dtb_u_u1487 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1481)) in (let dtb_u_u1488 = ((B_dData_dList.v_filter (fun (dtb_u_u1514 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1514) = dtb_u_u1486))) dtb_u_u1487) in (let dtb_u_u1489 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1488)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1481)) in (let dtb_u_u1490 = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) dtb_u_u1483) in (let dtb_u_u1491 = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) dtb_u_u1483) in (let dtb_u_u1492 = (Driver_dDt_dElabStart.v_depStartOf dtb_u_u1482) in (match (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf dtb_u_u1492)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1492)) dtb_u_u1490) dtb_u_u1491) dtb_u_u1489) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1493) -> (let dtb_u_u1495 = (Base_dDiag.C_Check_ErrC (dtb_u_u1493)) in (Obj.repr ((fun (dtb_u_u1496 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1495))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1497) -> (let dtb_u_u1498 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) dtb_u_u1482)) (Elab_dTypes.v_dtProgDatas dtb_u_u1497)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) dtb_u_u1482)) (Elab_dTypes.v_dtProgDefs dtb_u_u1497)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1497); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1497); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1497); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1497); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1497); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1497).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1497).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1497) } in (let dtb_u_u1499 = ((v_unitOwnersOfModules dtb_u_u1487) dtb_u_u1483) in (let dtb_u_u1500 = { f_CheckedPackage_checkedProgram = dtb_u_u1497; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1481); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1481); f_CheckedPackage_checkedInherited = (v_cachedNamesOf dtb_u_u1482); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1497) } in (Obj.repr ((fun (dtb_u_u1505 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1508 = ((((((((((((v_splitGenerate_u_udirect dtb_u_u1470) dtb_u_u1471) dtb_u_u1472) dtb_u_u1473) dtb_u_u1479) dtb_u_u1499) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1481)) dtb_u_u1498) dtb_u_u1484) dtb_u_u1485) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u1505) in (let dtb_u_u1510 = (match dtb_u_u1508 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1512) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1512))
  | Base_dDiag.C_Check_OkC (dtb_u_u1513) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1513; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1500 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1510))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1540 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (_uentry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1486 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1487 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let dtb_u_u1488 = ((B_dData_dList.v_filter (fun (dtb_u_u1514 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1514) = dtb_u_u1486))) dtb_u_u1487) in (let dtb_u_u1489 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1488)) (B_dData_dTuple_dOps.v_firstOf parts)) in (let dtb_u_u1490 = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let dtb_u_u1491 = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces) in (let dtb_u_u1492 = (Driver_dDt_dElabStart.v_depStartOf deps) in (match (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf dtb_u_u1492)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1492)) dtb_u_u1490) dtb_u_u1491) dtb_u_u1489) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1493) -> (let dtb_u_u1495 = (Base_dDiag.C_Check_ErrC (dtb_u_u1493)) in dtb_u_u1495)
  | Base_dDiag.C_Check_OkC (dtb_u_u1497) -> (let dtb_u_u1498 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas dtb_u_u1497)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps)) (Elab_dTypes.v_dtProgDefs dtb_u_u1497)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1497); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1497); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1497); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1497); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1497); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1497).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1497).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1497) } in (let dtb_u_u1499 = ((v_unitOwnersOfModules dtb_u_u1487) ifaces) in (let dtb_u_u1500 = { f_CheckedPackage_checkedProgram = dtb_u_u1497; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1497) } in (let dtb_u_u1508 = ((((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u1499) (B_dData_dTuple_dOps.v_firstOf parts)) dtb_u_u1498) printResult) extraDefLocs) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok) in (let dtb_u_u1510 = (match dtb_u_u1508 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1512) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1512))
  | Base_dDiag.C_Check_OkC (dtb_u_u1513) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1513; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1500 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1510)))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1523 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces = (fun (dtb_u_u1515 : string) (dtb_u_u1516 : string) (dtb_u_u1517 : string) (dtb_u_u1518 : string) (dtb_u_u1524 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1525 : string) (dtb_u_u1526 : bool) (dtb_u_u1527 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1532 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1535 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1532) in (let dtb_u_u1543 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect dtb_u_u1515) dtb_u_u1517) dtb_u_u1518) dtb_u_u1524) (C_CheckTarget_TargetEntry (dtb_u_u1525))) dtb_u_u1527) dtb_u_u1532) in (let dtb_u_u1549 = Obj.obj ((match dtb_u_u1543 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1551) -> (Obj.magic (let dtb_u_u1553 = (Base_dDiag.C_Check_ErrC (dtb_u_u1551)) in (Obj.repr ((fun (dtb_u_u1554 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1553)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1555) -> (let dtb_u_u1556 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1524)) (v_resolvedParts dtb_u_u1555)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1527))) in (((((((((((v_dtSplitPartsOursWith dtb_u_u1515) dtb_u_u1516) dtb_u_u1517) dtb_u_u1518) dtb_u_u1524) dtb_u_u1525) (v_resolvedParts dtb_u_u1555)) dtb_u_u1556) dtb_u_u1527) dtb_u_u1526) B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1557 = (dtb_u_u1549 dtb_u_u1532) in (let dtb_u_u1565 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1532) in (let dtb_u_u1567 = dtb_u_u1557 in dtb_u_u1567))))))))))

# 1523 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1535 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1543 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) ifaces) _u_ueffTok) in (let dtb_u_u1549 = Obj.obj ((match dtb_u_u1543 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1551) -> (Obj.magic (let dtb_u_u1553 = (Base_dDiag.C_Check_ErrC (dtb_u_u1551)) in (Obj.repr ((fun (dtb_u_u1554 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1553)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1555) -> (let dtb_u_u1556 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1555)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in (((((((((((v_dtSplitPartsOursWith nFs) nConsole) nEnv) nProcess) ctx) entry) (v_resolvedParts dtb_u_u1555)) dtb_u_u1556) ifaces) printResult) B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1557 = (dtb_u_u1549 _u_ueffTok) in (let dtb_u_u1565 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1567 = dtb_u_u1557 in dtb_u_u1567)))))))

# 1585 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts = (fun (dtb_u_u1569 : string) (dtb_u_u1570 : string) (dtb_u_u1571 : string) (dtb_u_u1572 : string) (dtb_u_u1578 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1579 : string) (dtb_u_u1580 : bool) -> (Obj.repr ((fun (dtb_u_u1585 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1588 = ((((((v_dtLoadParts_u_udirect dtb_u_u1569) dtb_u_u1571) dtb_u_u1572) dtb_u_u1578) (C_CheckTarget_TargetEntry (dtb_u_u1579))) dtb_u_u1585) in (match dtb_u_u1588 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1589) -> (let dtb_u_u1591 = (Base_dDiag.C_Check_ErrC (dtb_u_u1589)) in dtb_u_u1591)
  | Base_dDiag.C_Check_OkC (dtb_u_u1593) -> (let dtb_u_u1594 = (v_resolvedParts dtb_u_u1593) in (let dtb_u_u1595 = (v_resolvedWarns dtb_u_u1593) in (let dtb_u_u1596 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1594)) in (let dtb_u_u1597 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1596)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1594)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1597) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1598) -> (let dtb_u_u1600 = (Base_dDiag.C_Check_ErrC (dtb_u_u1598)) in dtb_u_u1600)
  | Base_dDiag.C_Check_OkC (dtb_u_u1602) -> (let dtb_u_u1610 = ((((((((((((v_splitGenerate_u_udirect dtb_u_u1569) dtb_u_u1570) dtb_u_u1571) dtb_u_u1572) dtb_u_u1578) ((v_unitOwnersOfModules dtb_u_u1596) B_dData_dList.C_List_Nil)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1594)) dtb_u_u1602) dtb_u_u1580) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u1585) in (let dtb_u_u1612 = (match dtb_u_u1610 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1614) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1614))
  | Base_dDiag.C_Check_OkC (dtb_u_u1615) -> (let dtb_u_u1616 = ((B_dData_dList.v_append dtb_u_u1595) (Elab_dTypes.v_dtProgWarnings dtb_u_u1602)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1615; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1602; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1594); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1594); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1616 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1612))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1585 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) _u_ueffTok -> (let dtb_u_u1588 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (match dtb_u_u1588 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1589) -> (let dtb_u_u1591 = (Base_dDiag.C_Check_ErrC (dtb_u_u1589)) in dtb_u_u1591)
  | Base_dDiag.C_Check_OkC (dtb_u_u1593) -> (let dtb_u_u1594 = (v_resolvedParts dtb_u_u1593) in (let dtb_u_u1595 = (v_resolvedWarns dtb_u_u1593) in (let dtb_u_u1596 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1594)) in (let dtb_u_u1597 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1596)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1594)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1597) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1598) -> (let dtb_u_u1600 = (Base_dDiag.C_Check_ErrC (dtb_u_u1598)) in dtb_u_u1600)
  | Base_dDiag.C_Check_OkC (dtb_u_u1602) -> (let dtb_u_u1610 = ((((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) ((v_unitOwnersOfModules dtb_u_u1596) B_dData_dList.C_List_Nil)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1594)) dtb_u_u1602) printResult) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok) in (let dtb_u_u1612 = (match dtb_u_u1610 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1614) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1614))
  | Base_dDiag.C_Check_OkC (dtb_u_u1615) -> (let dtb_u_u1616 = ((B_dData_dList.v_append dtb_u_u1595) (Elab_dTypes.v_dtProgWarnings dtb_u_u1602)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1615; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1602; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1594); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1594); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1616 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1612))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1615 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarnsPair = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (let checked = (B_dData_dTuple_dOps.v_secondOf p) in (let prog = (checked).f_CheckedPackage_checkedProgram in (let warns = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) (((((Driver_dDt_dWarn.v_unusedWarns ctx) (checked).f_CheckedPackage_checkedModules) (v_instSymsOf prog)) (Elab_dTypes.v_dtProgDatas prog)) (Elab_dTypes.v_dtProgDefs prog))) in { B_dData_dTuple.f_Tuple2_t2_u0 = warns; B_dData_dTuple.f_Tuple2_t2_u1 = { checked with f_CheckedPackage_checkedWarnings = warns } }))))

# 1274 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetIncrementalParts = (fun (dtb_u_u1622 : string) (dtb_u_u1623 : string) (dtb_u_u1624 : string) (dtb_u_u1629 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1630 : t_CheckTarget) (dtb_u_u1631 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1632 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1637 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1640 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1622) dtb_u_u1623) dtb_u_u1624) dtb_u_u1629) dtb_u_u1630) dtb_u_u1631) dtb_u_u1632) dtb_u_u1637) in (let dtb_u_u1642 = (match dtb_u_u1640 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1644) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1644))
  | Base_dDiag.C_Check_OkC (dtb_u_u1645) -> (match ((((v_dtIncrementalChecked dtb_u_u1629) dtb_u_u1645) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1629)) (v_resolvedParts dtb_u_u1645)) dtb_u_u1631)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1629)) (v_resolvedParts dtb_u_u1645)) dtb_u_u1632)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1646) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1646))
  | Base_dDiag.C_Check_OkC (dtb_u_u1647) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair dtb_u_u1629) { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u1647).f_CheckedPackage_checkedWarnings; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1647 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1642))))))

# 1274 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetIncrementalParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1640 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) target) depIfaces) cleanIfaces) _u_ueffTok) in (let dtb_u_u1642 = (match dtb_u_u1640 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1644) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1644))
  | Base_dDiag.C_Check_OkC (dtb_u_u1645) -> (match ((((v_dtIncrementalChecked ctx) dtb_u_u1645) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1645)) depIfaces)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1645)) cleanIfaces)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1646) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1646))
  | Base_dDiag.C_Check_OkC (dtb_u_u1647) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u1647).f_CheckedPackage_checkedWarnings; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1647 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1642)))

# 1626 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarns = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check) -> ((Base_dCommon.v_bind r) (fun (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) p))))))

# 1633 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering = (fun (dtb_u_u1651 : string) (dtb_u_u1652 : string) (dtb_u_u1653 : string) (dtb_u_u1658 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1659 : string) -> (Obj.repr ((fun (dtb_u_u1664 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1667 = ((((((v_dtLoad_u_udirect dtb_u_u1651) dtb_u_u1652) dtb_u_u1653) dtb_u_u1658) dtb_u_u1659) dtb_u_u1664) in (let dtb_u_u1669 = (match dtb_u_u1667 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1671) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1671))
  | Base_dDiag.C_Check_OkC (dtb_u_u1672) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u1672))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1669))))))

# 1633 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1667 = ((((((v_dtLoad_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u1669 = (match dtb_u_u1667 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1671) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1671))
  | Base_dDiag.C_Check_OkC (dtb_u_u1672) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u1672))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1669)))

# 1644 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering = (fun (dtb_u_u1673 : string) (dtb_u_u1674 : string) (dtb_u_u1675 : string) (dtb_u_u1680 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1681 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1686 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1689 = ((((((v_dtLoadParts_u_udirect dtb_u_u1673) dtb_u_u1674) dtb_u_u1675) dtb_u_u1680) (C_CheckTarget_TargetModules (dtb_u_u1681))) dtb_u_u1686) in (let dtb_u_u1691 = (match dtb_u_u1689 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1693) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1693))
  | Base_dDiag.C_Check_OkC (dtb_u_u1694) -> (Elab_dDriver.v_elabProgramErrors (v_dtProjectDecls (v_resolvedParts dtb_u_u1694)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1691))))))

# 1644 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1689 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetModules (names))) _u_ueffTok) in (let dtb_u_u1691 = (match dtb_u_u1689 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1693) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1693))
  | Base_dDiag.C_Check_OkC (dtb_u_u1694) -> (Elab_dDriver.v_elabProgramErrors (v_dtProjectDecls (v_resolvedParts dtb_u_u1694)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1691)))

# 1657 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkDtProgramOf = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((Lowering_dProgram.v_checkProgramCodegenOf datas) defs) globals))

# 155 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkDeclsWithWarns = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "decls-ready") else 0) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (_u : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (_u : int) -> decls))))) with
  | Base_dDiag.C_Check_ErrC (dtb__458) -> (Base_dDiag.C_Check_ErrC (dtb__458))
  | Base_dDiag.C_Check_OkC (dtb__459) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb__459)) (Elab_dTypes.v_dtProgDefs dtb__459)) (Elab_dTypes.v_dtProgGlobals dtb__459)) with
  | Base_dDiag.C_Check_ErrC (dtb__460) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb__460)))
  | Base_dDiag.C_Check_OkC (dtb__461) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append loaderWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings dtb__459)) (((((Driver_dDt_dWarn.v_unusedWarns ctx) modules) (v_instSymsOf dtb__459)) (Elab_dTypes.v_dtProgDatas dtb__459)) (Elab_dTypes.v_dtProgDefs dtb__459)))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 182 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPartsWithProgram = (fun (dtb_u_u1713 : string) (dtb_u_u1714 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u1719 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1720 = Obj.obj (dtb_u_u1714) in (let dtb_u_u1722 = (dtb_u_u1720 dtb_u_u1719) in (let dtb_u_u1724 = (match dtb_u_u1722 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1726) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1726))
  | Base_dDiag.C_Check_OkC (dtb_u_u1727) -> (match dtb_u_u1727 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1728; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1729; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1730 } -> (let dtb_u_u1731 = ((v_sealOpaqueDecls dtb_u_u1730) dtb_u_u1729) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u1732 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u1733 : int) -> dtb_u_u1731))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1734) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1734))
  | Base_dDiag.C_Check_OkC (dtb_u_u1735) -> (let dtb_u_u1736 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u1737 = ((B_dData_dList.v_append dtb_u_u1728) (Elab_dTypes.v_dtProgWarnings dtb_u_u1735)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u1738 : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u1735)) (Elab_dTypes.v_dtProgDefs dtb_u_u1735)) (Elab_dTypes.v_dtProgGlobals dtb_u_u1735)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1739) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u1739)))
  | Base_dDiag.C_Check_OkC (dtb_u_u1740) -> (let dtb_u_u1741 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1737; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1735; f_CheckedPackage_checkedModules = dtb_u_u1730; f_CheckedPackage_checkedEntryDecls = dtb_u_u1729; f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1737 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1724)))))))

# 182 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPartsWithProgram_u_udirect = (fun (_upkg : string) (loaded : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u1720 = Obj.obj (loaded) in (let dtb_u_u1722 = (dtb_u_u1720 _u_ueffTok) in (let dtb_u_u1724 = (match dtb_u_u1722 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1726) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1726))
  | Base_dDiag.C_Check_OkC (dtb_u_u1727) -> (match dtb_u_u1727 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1728; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1729; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1730 } -> (let dtb_u_u1731 = ((v_sealOpaqueDecls dtb_u_u1730) dtb_u_u1729) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u1732 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u1733 : int) -> dtb_u_u1731))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1734) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1734))
  | Base_dDiag.C_Check_OkC (dtb_u_u1735) -> (let dtb_u_u1736 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u1737 = ((B_dData_dList.v_append dtb_u_u1728) (Elab_dTypes.v_dtProgWarnings dtb_u_u1735)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u1738 : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u1735)) (Elab_dTypes.v_dtProgDefs dtb_u_u1735)) (Elab_dTypes.v_dtProgGlobals dtb_u_u1735)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1739) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u1739)))
  | Base_dDiag.C_Check_OkC (dtb_u_u1740) -> (let dtb_u_u1741 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1737; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1735; f_CheckedPackage_checkedModules = dtb_u_u1730; f_CheckedPackage_checkedEntryDecls = dtb_u_u1729; f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1737 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1724))))

# 176 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetParts = (fun (dtb_u_u1742 : string) (dtb_u_u1743 : string) (dtb_u_u1744 : string) (dtb_u_u1749 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1750 : t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u1755 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1758 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1749)) (((((v_dtLoadParts dtb_u_u1742) dtb_u_u1743) dtb_u_u1744) dtb_u_u1749) dtb_u_u1750)) dtb_u_u1755) in (let dtb_u_u1760 = ((v_addUnusedWarns dtb_u_u1749) dtb_u_u1758) in dtb_u_u1760))))))

# 176 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) _u_ueffTok -> (let dtb_u_u1758 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (((((v_dtLoadParts nFs) nEnv) nProcess) ctx) target)) _u_ueffTok) in (let dtb_u_u1760 = ((v_addUnusedWarns ctx) dtb_u_u1758) in dtb_u_u1760)))

# 258 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck = (fun (dtb_u_u1762 : string) (dtb_u_u1763 : string) (dtb_u_u1764 : string) (dtb_u_u1769 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1770 : string) -> (Obj.repr ((fun (dtb_u_u1775 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1778 = ((((((v_dtLoadParts_u_udirect dtb_u_u1762) dtb_u_u1763) dtb_u_u1764) dtb_u_u1769) (C_CheckTarget_TargetEntry (dtb_u_u1770))) dtb_u_u1775) in (let dtb_u_u1780 = (match dtb_u_u1778 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1782) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1782))
  | Base_dDiag.C_Check_OkC (dtb_u_u1783) -> (match dtb_u_u1783 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1784; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1785; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1786 } -> (let dtb_u_u1787 = dtb_u_u1786 in (let dtb_u_u1788 = ((v_sealOpaqueDecls dtb_u_u1786) dtb_u_u1785) in ((((v_checkDeclsWithWarns dtb_u_u1769) dtb_u_u1787) dtb_u_u1784) dtb_u_u1788)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1780))))))

# 258 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1778 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u1780 = (match dtb_u_u1778 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1782) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1782))
  | Base_dDiag.C_Check_OkC (dtb_u_u1783) -> (match dtb_u_u1783 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1784; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1785; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1786 } -> (let dtb_u_u1787 = dtb_u_u1786 in (let dtb_u_u1788 = ((v_sealOpaqueDecls dtb_u_u1786) dtb_u_u1785) in ((((v_checkDeclsWithWarns ctx) dtb_u_u1787) dtb_u_u1784) dtb_u_u1788)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1780)))

# 903 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckOursParts = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (match resolved with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__482; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__483; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__484 } -> (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder dtb__484) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) ours)) dtb__483) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let preparedAux = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces) in (let start = (Driver_dDt_dElabStart.v_depStartOf deps) in ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf start)) (B_dData_dTuple_dOps.v_secondOf start)) termRecords) preparedAux) decls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas prog)) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (((v_checkDtProgramOf allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))))) (fun (_u : int) -> (let warns = ((B_dData_dList.v_append dtb__482) (Elab_dTypes.v_dtProgWarnings prog)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = warns; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = prog; f_CheckedPackage_checkedModules = dtb__484; f_CheckedPackage_checkedEntryDecls = dtb__483; f_CheckedPackage_checkedInherited = (v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = warns } })))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 405 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces = (fun (dtb_u_u1809 : string) (dtb_u_u1810 : string) (dtb_u_u1811 : string) (dtb_u_u1816 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1817 : string) (dtb_u_u1818 : string) (dtb_u_u1819 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u1820 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1819)))) else 0) in (Obj.repr ((fun (dtb_u_u1825 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1828 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1809) dtb_u_u1816) dtb_u_u1817) dtb_u_u1818) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1819)) dtb_u_u1825) in (match dtb_u_u1828 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1829) -> (let dtb_u_u1831 = (Base_dDiag.C_Check_ErrC (dtb_u_u1829)) in dtb_u_u1831)
  | Base_dDiag.C_Check_OkC (dtb_u_u1833) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1816)) dtb_u_u1833) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1834; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1835 } -> (let dtb_u_u1836 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1816)) dtb_u_u1835) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1819)) in (let dtb_u_u1837 = (if ((B_dData_dList.v_length dtb_u_u1836) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1836))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1836) = 0) then (let dtb_u_u1839 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1816)) ((v_preloadKeepOf dtb_u_u1819) dtb_u_u1835)) dtb_u_u1834) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1841) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1841))
  | Base_dDiag.C_Check_OkC (dtb_u_u1842) -> (let dtb_u_u1843 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1816)) (v_resolvedParts dtb_u_u1842)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1819))) in (match ((((v_dtCheckOursParts dtb_u_u1816) dtb_u_u1842) dtb_u_u1843) dtb_u_u1819) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1844) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1844))
  | Base_dDiag.C_Check_OkC (dtb_u_u1845) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1845)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1839) else ((Obj.magic ((((((v_dtCheckSource dtb_u_u1809) dtb_u_u1810) dtb_u_u1811) dtb_u_u1816) dtb_u_u1817) dtb_u_u1818)) dtb_u_u1825))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 405 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1820 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u1828 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u1828 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1829) -> (let dtb_u_u1831 = (Base_dDiag.C_Check_ErrC (dtb_u_u1829)) in dtb_u_u1831)
  | Base_dDiag.C_Check_OkC (dtb_u_u1833) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1833) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1834; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1835 } -> (let dtb_u_u1836 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1835) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ifaces)) in (let dtb_u_u1837 = (if ((B_dData_dList.v_length dtb_u_u1836) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1836))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1836) = 0) then (let dtb_u_u1839 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1835)) dtb_u_u1834) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1841) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1841))
  | Base_dDiag.C_Check_OkC (dtb_u_u1842) -> (let dtb_u_u1843 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1842)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in (match ((((v_dtCheckOursParts ctx) dtb_u_u1842) dtb_u_u1843) ifaces) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1844) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1844))
  | Base_dDiag.C_Check_OkC (dtb_u_u1845) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1845)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1839) else ((Obj.magic ((((((v_dtCheckSource nFs) nEnv) nProcess) ctx) label) source)) _u_ueffTok))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1263 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceChecked = (fun (dtb_u_u1846 : string) (dtb_u_u1847 : string) (dtb_u_u1848 : string) (dtb_u_u1853 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1854 : string) (dtb_u_u1855 : string) -> (Obj.repr ((fun (dtb_u_u1860 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1863 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u1846) dtb_u_u1853) dtb_u_u1854) dtb_u_u1855) dtb_u_u1860) in (match dtb_u_u1863 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1864) -> (let dtb_u_u1866 = (Base_dDiag.C_Check_ErrC (dtb_u_u1864)) in dtb_u_u1866)
  | Base_dDiag.C_Check_OkC (dtb_u_u1868) -> (let dtb_u_u1876 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1860) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1853)) (let dtb_u_u1878 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1853)) dtb_u_u1868) in (Obj.repr ((fun (dtb_u_u1879 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1878)))))) dtb_u_u1860))
  | _ -> failwith "DT: impossible branch"
))))))

# 1263 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceChecked_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1863 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (match dtb_u_u1863 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1864) -> (let dtb_u_u1866 = (Base_dDiag.C_Check_ErrC (dtb_u_u1864)) in dtb_u_u1866)
  | Base_dDiag.C_Check_OkC (dtb_u_u1868) -> (let dtb_u_u1876 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (let dtb_u_u1878 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u1868) in (Obj.repr ((fun (dtb_u_u1879 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1878)))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))

# 296 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckModuleFile = (fun (dtb_u_u1880 : string) (dtb_u_u1881 : string) (dtb_u_u1882 : string) (dtb_u_u1887 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1888 : string) -> (Obj.repr ((fun (dtb_u_u1893 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1896 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1880) dtb_u_u1888) dtb_u_u1893) in (let dtb_u_u1904 = (((((((v_dtCheckSourceChecked_u_udirect dtb_u_u1880) dtb_u_u1881) dtb_u_u1882) dtb_u_u1887) dtb_u_u1888) dtb_u_u1896) dtb_u_u1893) in (let dtb_u_u1906 = (match dtb_u_u1904 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1908) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1908))
  | Base_dDiag.C_Check_OkC (dtb_u_u1909) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1909)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1906)))))))

# 296 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckModuleFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (let dtb_u_u1896 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u1904 = (((((((v_dtCheckSourceChecked_u_udirect nFs) nEnv) nProcess) ctx) path) dtb_u_u1896) _u_ueffTok) in (let dtb_u_u1906 = (match dtb_u_u1904 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1908) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1908))
  | Base_dDiag.C_Check_OkC (dtb_u_u1909) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1909)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1906))))

# 1507 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetWithIfacesParts = (fun (dtb_u_u1910 : string) (dtb_u_u1911 : string) (dtb_u_u1912 : string) (dtb_u_u1917 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1918 : t_CheckTarget) (dtb_u_u1919 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1924 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1927 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect dtb_u_u1910) dtb_u_u1911) dtb_u_u1912) dtb_u_u1917) dtb_u_u1918) dtb_u_u1919) dtb_u_u1924) in (let dtb_u_u1929 = (match dtb_u_u1927 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1931) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1931))
  | Base_dDiag.C_Check_OkC (dtb_u_u1932) -> (let dtb_u_u1933 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1917)) (v_resolvedParts dtb_u_u1932)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1919))) in ((Base_dCommon.v_bind ((((v_dtCheckOursParts dtb_u_u1917) dtb_u_u1932) dtb_u_u1933) dtb_u_u1919)) (fun (dtb_u_u1934 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair dtb_u_u1917) dtb_u_u1934))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1929))))))

# 1507 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetWithIfacesParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1927 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) target) ifaces) _u_ueffTok) in (let dtb_u_u1929 = (match dtb_u_u1927 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1931) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1931))
  | Base_dDiag.C_Check_OkC (dtb_u_u1932) -> (let dtb_u_u1933 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1932)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in ((Base_dCommon.v_bind ((((v_dtCheckOursParts ctx) dtb_u_u1932) dtb_u_u1933) ifaces)) (fun (dtb_u_u1934 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) dtb_u_u1934))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1929)))

# 63 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedProgram = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__511; f_CheckedPackage_checkedModules = dtb__512; f_CheckedPackage_checkedEntryDecls = dtb__513; f_CheckedPackage_checkedInherited = dtb__514; f_CheckedPackage_checkedWarnings = dtb__515 } -> dtb__511
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedModules = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__516; f_CheckedPackage_checkedModules = dtb__517; f_CheckedPackage_checkedEntryDecls = dtb__518; f_CheckedPackage_checkedInherited = dtb__519; f_CheckedPackage_checkedWarnings = dtb__520 } -> dtb__517
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedEntryDecls = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__521; f_CheckedPackage_checkedModules = dtb__522; f_CheckedPackage_checkedEntryDecls = dtb__523; f_CheckedPackage_checkedInherited = dtb__524; f_CheckedPackage_checkedWarnings = dtb__525 } -> dtb__523
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedInherited = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__526; f_CheckedPackage_checkedModules = dtb__527; f_CheckedPackage_checkedEntryDecls = dtb__528; f_CheckedPackage_checkedInherited = dtb__529; f_CheckedPackage_checkedWarnings = dtb__530 } -> dtb__529
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedWarnings = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__531; f_CheckedPackage_checkedModules = dtb__532; f_CheckedPackage_checkedEntryDecls = dtb__533; f_CheckedPackage_checkedInherited = dtb__534; f_CheckedPackage_checkedWarnings = dtb__535 } -> dtb__535
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteKind = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__536; f_PreparedTestEntry_pteOutput = dtb__537; f_PreparedTestEntry_pteParts = dtb__538; f_PreparedTestEntry_pteIfaces = dtb__539; f_PreparedTestEntry_pteChecked = dtb__540 } -> dtb__536
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteOutput = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__541; f_PreparedTestEntry_pteOutput = dtb__542; f_PreparedTestEntry_pteParts = dtb__543; f_PreparedTestEntry_pteIfaces = dtb__544; f_PreparedTestEntry_pteChecked = dtb__545 } -> dtb__542
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteParts = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__546; f_PreparedTestEntry_pteOutput = dtb__547; f_PreparedTestEntry_pteParts = dtb__548; f_PreparedTestEntry_pteIfaces = dtb__549; f_PreparedTestEntry_pteChecked = dtb__550 } -> dtb__548
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteIfaces = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__551; f_PreparedTestEntry_pteOutput = dtb__552; f_PreparedTestEntry_pteParts = dtb__553; f_PreparedTestEntry_pteIfaces = dtb__554; f_PreparedTestEntry_pteChecked = dtb__555 } -> dtb__554
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteChecked = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__556; f_PreparedTestEntry_pteOutput = dtb__557; f_PreparedTestEntry_pteParts = dtb__558; f_PreparedTestEntry_pteIfaces = dtb__559; f_PreparedTestEntry_pteChecked = dtb__560 } -> dtb__560
  | _ -> failwith "DT: impossible branch"
))

# 570 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaId = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__561; f_GenMeta_genMetaName = dtb__562; f_GenMeta_genMetaKind = dtb__563 } -> dtb__561
  | _ -> failwith "DT: impossible branch"
))

# 571 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaName = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__564; f_GenMeta_genMetaName = dtb__565; f_GenMeta_genMetaKind = dtb__566 } -> dtb__565
  | _ -> failwith "DT: impossible branch"
))

# 572 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaKind = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__567; f_GenMeta_genMetaName = dtb__568; f_GenMeta_genMetaKind = dtb__569 } -> dtb__569
  | _ -> failwith "DT: impossible branch"
))

# 982 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheKey = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__570; f_AuxCache_auxCacheDecls = dtb__571; f_AuxCache_auxCacheStart = dtb__572; f_AuxCache_auxCacheDepCps = dtb__573; f_AuxCache_auxCacheCleanCps = dtb__574 } -> dtb__570
  | _ -> failwith "DT: impossible branch"
))

# 983 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheDecls = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__575; f_AuxCache_auxCacheDecls = dtb__576; f_AuxCache_auxCacheStart = dtb__577; f_AuxCache_auxCacheDepCps = dtb__578; f_AuxCache_auxCacheCleanCps = dtb__579 } -> dtb__576
  | _ -> failwith "DT: impossible branch"
))

# 984 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheStart = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__580; f_AuxCache_auxCacheDecls = dtb__581; f_AuxCache_auxCacheStart = dtb__582; f_AuxCache_auxCacheDepCps = dtb__583; f_AuxCache_auxCacheCleanCps = dtb__584 } -> dtb__582
  | _ -> failwith "DT: impossible branch"
))

# 985 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheDepCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__585; f_AuxCache_auxCacheDecls = dtb__586; f_AuxCache_auxCacheStart = dtb__587; f_AuxCache_auxCacheDepCps = dtb__588; f_AuxCache_auxCacheCleanCps = dtb__589 } -> dtb__588
  | _ -> failwith "DT: impossible branch"
))

# 986 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheCleanCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__590; f_AuxCache_auxCacheDecls = dtb__591; f_AuxCache_auxCacheStart = dtb__592; f_AuxCache_auxCacheDepCps = dtb__593; f_AuxCache_auxCacheCleanCps = dtb__594 } -> dtb__594
  | _ -> failwith "DT: impossible branch"
))

# 1023 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartEc = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__595; f_DtIncrSetup_dsStartGlobals = dtb__596; f_DtIncrSetup_dsTermRecords = dtb__597; f_DtIncrSetup_dsPrepared = dtb__598; f_DtIncrSetup_dsDecls = dtb__599; f_DtIncrSetup_dsWarns = dtb__600; f_DtIncrSetup_dsDepCps = dtb__601; f_DtIncrSetup_dsCleanCps = dtb__602; f_DtIncrSetup_dsNext = dtb__603 } -> dtb__595
  | _ -> failwith "DT: impossible branch"
))

# 1024 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartGlobals = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__604; f_DtIncrSetup_dsStartGlobals = dtb__605; f_DtIncrSetup_dsTermRecords = dtb__606; f_DtIncrSetup_dsPrepared = dtb__607; f_DtIncrSetup_dsDecls = dtb__608; f_DtIncrSetup_dsWarns = dtb__609; f_DtIncrSetup_dsDepCps = dtb__610; f_DtIncrSetup_dsCleanCps = dtb__611; f_DtIncrSetup_dsNext = dtb__612 } -> dtb__605
  | _ -> failwith "DT: impossible branch"
))

# 1025 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsTermRecords = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__613; f_DtIncrSetup_dsStartGlobals = dtb__614; f_DtIncrSetup_dsTermRecords = dtb__615; f_DtIncrSetup_dsPrepared = dtb__616; f_DtIncrSetup_dsDecls = dtb__617; f_DtIncrSetup_dsWarns = dtb__618; f_DtIncrSetup_dsDepCps = dtb__619; f_DtIncrSetup_dsCleanCps = dtb__620; f_DtIncrSetup_dsNext = dtb__621 } -> dtb__615
  | _ -> failwith "DT: impossible branch"
))

# 1026 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsPrepared = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__622; f_DtIncrSetup_dsStartGlobals = dtb__623; f_DtIncrSetup_dsTermRecords = dtb__624; f_DtIncrSetup_dsPrepared = dtb__625; f_DtIncrSetup_dsDecls = dtb__626; f_DtIncrSetup_dsWarns = dtb__627; f_DtIncrSetup_dsDepCps = dtb__628; f_DtIncrSetup_dsCleanCps = dtb__629; f_DtIncrSetup_dsNext = dtb__630 } -> dtb__625
  | _ -> failwith "DT: impossible branch"
))

# 1027 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDecls = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__631; f_DtIncrSetup_dsStartGlobals = dtb__632; f_DtIncrSetup_dsTermRecords = dtb__633; f_DtIncrSetup_dsPrepared = dtb__634; f_DtIncrSetup_dsDecls = dtb__635; f_DtIncrSetup_dsWarns = dtb__636; f_DtIncrSetup_dsDepCps = dtb__637; f_DtIncrSetup_dsCleanCps = dtb__638; f_DtIncrSetup_dsNext = dtb__639 } -> dtb__635
  | _ -> failwith "DT: impossible branch"
))

# 1028 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsWarns = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__640; f_DtIncrSetup_dsStartGlobals = dtb__641; f_DtIncrSetup_dsTermRecords = dtb__642; f_DtIncrSetup_dsPrepared = dtb__643; f_DtIncrSetup_dsDecls = dtb__644; f_DtIncrSetup_dsWarns = dtb__645; f_DtIncrSetup_dsDepCps = dtb__646; f_DtIncrSetup_dsCleanCps = dtb__647; f_DtIncrSetup_dsNext = dtb__648 } -> dtb__645
  | _ -> failwith "DT: impossible branch"
))

# 1029 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDepCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__649; f_DtIncrSetup_dsStartGlobals = dtb__650; f_DtIncrSetup_dsTermRecords = dtb__651; f_DtIncrSetup_dsPrepared = dtb__652; f_DtIncrSetup_dsDecls = dtb__653; f_DtIncrSetup_dsWarns = dtb__654; f_DtIncrSetup_dsDepCps = dtb__655; f_DtIncrSetup_dsCleanCps = dtb__656; f_DtIncrSetup_dsNext = dtb__657 } -> dtb__655
  | _ -> failwith "DT: impossible branch"
))

# 1030 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsCleanCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__658; f_DtIncrSetup_dsStartGlobals = dtb__659; f_DtIncrSetup_dsTermRecords = dtb__660; f_DtIncrSetup_dsPrepared = dtb__661; f_DtIncrSetup_dsDecls = dtb__662; f_DtIncrSetup_dsWarns = dtb__663; f_DtIncrSetup_dsDepCps = dtb__664; f_DtIncrSetup_dsCleanCps = dtb__665; f_DtIncrSetup_dsNext = dtb__666 } -> dtb__665
  | _ -> failwith "DT: impossible branch"
))

# 1031 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsNext = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__667; f_DtIncrSetup_dsStartGlobals = dtb__668; f_DtIncrSetup_dsTermRecords = dtb__669; f_DtIncrSetup_dsPrepared = dtb__670; f_DtIncrSetup_dsDecls = dtb__671; f_DtIncrSetup_dsWarns = dtb__672; f_DtIncrSetup_dsDepCps = dtb__673; f_DtIncrSetup_dsCleanCps = dtb__674; f_DtIncrSetup_dsNext = dtb__675 } -> dtb__675
  | _ -> failwith "DT: impossible branch"
))

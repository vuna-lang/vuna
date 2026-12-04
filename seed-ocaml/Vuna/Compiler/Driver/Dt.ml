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

# 857 "Vuna/Compiler/Driver/Dt.vuna"
let v_replExprName = "vuna_repl_expr"

# 861 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitReplExpr = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let nd_uscrut1 = (B_dData_dList.v_reverse decls) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__171, dtb__172) -> (match dtb__171 with
  | Frontend_dAst.C_Decl_DFun (dtb__173, dtb__174, dtb__175, dtb__176) -> (if (dtb__173 = v_replExprName) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse dtb__172); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__175 })) else (Base_dDiag.v_icInternal "REPL expression definition is not last"))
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
let v_dtGoalsSourceTolerant = (fun (dtb_u_u490 : string) (dtb_u_u491 : string) (dtb_u_u492 : string) (dtb_u_u497 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u498 : string) (dtb_u_u499 : string) -> (Obj.repr ((fun (dtb_u_u504 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u507 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u490) dtb_u_u497) dtb_u_u498) dtb_u_u499) dtb_u_u504) in (let dtb_u_u509 = (match dtb_u_u507 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u511) -> (Base_dDiag.C_Check_ErrC (dtb_u_u511))
  | Base_dDiag.C_Check_OkC (dtb_u_u512) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u497)) dtb_u_u512) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u513) -> (Base_dDiag.C_Check_ErrC (dtb_u_u513))
  | Base_dDiag.C_Check_OkC (dtb_u_u514) -> (Elab_dDriver.v_goalsOfProgramTolerant (v_dtProjectDecls (v_resolvedParts dtb_u_u514)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u509))))))

# 843 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceTolerant_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u507 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u509 = (match dtb_u_u507 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u511) -> (Base_dDiag.C_Check_ErrC (dtb_u_u511))
  | Base_dDiag.C_Check_OkC (dtb_u_u512) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u512) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u513) -> (Base_dDiag.C_Check_ErrC (dtb_u_u513))
  | Base_dDiag.C_Check_OkC (dtb_u_u514) -> (Elab_dDriver.v_goalsOfProgramTolerant (v_dtProjectDecls (v_resolvedParts dtb_u_u514)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u509)))

# 892 "Vuna/Compiler/Driver/Dt.vuna"
let v_resolvedWarns = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__228; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__229; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__230 } -> dtb__228
  | _ -> failwith "DT: impossible branch"
))

# 115 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoad = (fun (dtb_u_u519 : string) (dtb_u_u520 : string) (dtb_u_u521 : string) (dtb_u_u526 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u527 : string) -> (let dtb_u_u528 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-start") else 0) in (Obj.repr ((fun (dtb_u_u533 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u536 = ((((Loader_dFlatten.v_loadProject_u_udirect dtb_u_u519) dtb_u_u526) dtb_u_u527) dtb_u_u533) in (let dtb_u_u538 = (match dtb_u_u536 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u540) -> (Base_dDiag.C_Check_ErrC (dtb_u_u540))
  | Base_dDiag.C_Check_OkC (dtb_u_u541) -> (let dtb_u_u542 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-modules-done") else 0) in (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u526)) dtb_u_u541) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u543) -> (Base_dDiag.C_Check_ErrC (dtb_u_u543))
  | Base_dDiag.C_Check_OkC (dtb_u_u544) -> (let dtb_u_u545 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "resolve-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtProjectDecls (v_resolvedParts dtb_u_u544)); B_dData_dTuple.f_Tuple2_t2_u1 = (v_resolvedWarns dtb_u_u544) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u538)))))))

# 115 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoad_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u528 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-start") else 0) in (let dtb_u_u536 = ((((Loader_dFlatten.v_loadProject_u_udirect nFs) ctx) entry) _u_ueffTok) in (let dtb_u_u538 = (match dtb_u_u536 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u540) -> (Base_dDiag.C_Check_ErrC (dtb_u_u540))
  | Base_dDiag.C_Check_OkC (dtb_u_u541) -> (let dtb_u_u542 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-modules-done") else 0) in (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u541) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u543) -> (Base_dDiag.C_Check_ErrC (dtb_u_u543))
  | Base_dDiag.C_Check_OkC (dtb_u_u544) -> (let dtb_u_u545 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "resolve-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtProjectDecls (v_resolvedParts dtb_u_u544)); B_dData_dTuple.f_Tuple2_t2_u1 = (v_resolvedWarns dtb_u_u544) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u538))))

# 896 "Vuna/Compiler/Driver/Dt.vuna"
let v_resolvedDecls = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__237; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__238; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__239 } -> dtb__238
  | _ -> failwith "DT: impossible branch"
))

# 900 "Vuna/Compiler/Driver/Dt.vuna"
let v_resolvedModules = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__240; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__241; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__242 } -> dtb__242
  | _ -> failwith "DT: impossible branch"
))

# 332 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramFull = (fun (dtb_u_u554 : string) (dtb_u_u555 : string) (dtb_u_u556 : string) (dtb_u_u561 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u562 : string) (dtb_u_u563 : string) -> (Obj.repr ((fun (dtb_u_u568 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u571 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect dtb_u_u554) dtb_u_u561) "<repl>") (String.concat "" [dtb_u_u562; "\n"; v_replExprName; " = "; dtb_u_u563; "\n"])) dtb_u_u568) in (let dtb_u_u573 = (match dtb_u_u571 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u575) -> (Base_dDiag.C_Check_ErrC (dtb_u_u575))
  | Base_dDiag.C_Check_OkC (dtb_u_u576) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u561)) dtb_u_u576) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u577) -> (Base_dDiag.C_Check_ErrC (dtb_u_u577))
  | Base_dDiag.C_Check_OkC (dtb_u_u578) -> (match (v_splitReplExpr ((v_sealOpaqueDecls (v_resolvedModules dtb_u_u578)) (v_resolvedDecls dtb_u_u578))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u579) -> (Base_dDiag.C_Check_ErrC (dtb_u_u579))
  | Base_dDiag.C_Check_OkC (dtb_u_u580) -> (match (Elab_dDriver.v_elabProgramFull (B_dData_dTuple_dOps.v_firstOf dtb_u_u580)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u581) -> (Base_dDiag.C_Check_ErrC (dtb_u_u581))
  | Base_dDiag.C_Check_OkC (dtb_u_u582) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u582; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u580) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u573))))))

# 332 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u571 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect nFs) ctx) "<repl>") (String.concat "" [program; "\n"; v_replExprName; " = "; exprSource; "\n"])) _u_ueffTok) in (let dtb_u_u573 = (match dtb_u_u571 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u575) -> (Base_dDiag.C_Check_ErrC (dtb_u_u575))
  | Base_dDiag.C_Check_OkC (dtb_u_u576) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u576) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u577) -> (Base_dDiag.C_Check_ErrC (dtb_u_u577))
  | Base_dDiag.C_Check_OkC (dtb_u_u578) -> (match (v_splitReplExpr ((v_sealOpaqueDecls (v_resolvedModules dtb_u_u578)) (v_resolvedDecls dtb_u_u578))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u579) -> (Base_dDiag.C_Check_ErrC (dtb_u_u579))
  | Base_dDiag.C_Check_OkC (dtb_u_u580) -> (match (Elab_dDriver.v_elabProgramFull (B_dData_dTuple_dOps.v_firstOf dtb_u_u580)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u581) -> (Base_dDiag.C_Check_ErrC (dtb_u_u581))
  | Base_dDiag.C_Check_OkC (dtb_u_u582) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u582; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u580) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u573)))

# 351 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExpr = (fun (dtb_u_u583 : string) (dtb_u_u584 : string) (dtb_u_u585 : string) (dtb_u_u590 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u591 : string) (dtb_u_u592 : string) -> (Obj.repr ((fun (dtb_u_u597 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u600 = (((((((v_replProgramFull_u_udirect dtb_u_u583) dtb_u_u584) dtb_u_u585) dtb_u_u590) dtb_u_u591) dtb_u_u592) dtb_u_u597) in (let dtb_u_u602 = (match dtb_u_u600 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u604) -> (Base_dDiag.C_Check_ErrC (dtb_u_u604))
  | Base_dDiag.C_Check_OkC (dtb_u_u605) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u605)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u605))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u602))))))

# 351 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExpr_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u600 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u602 = (match dtb_u_u600 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u604) -> (Base_dDiag.C_Check_ErrC (dtb_u_u604))
  | Base_dDiag.C_Check_OkC (dtb_u_u605) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u605)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u605))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u602)))

# 364 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfo = (fun (dtb_u_u606 : string) (dtb_u_u607 : string) (dtb_u_u608 : string) (dtb_u_u613 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u614 : string) (dtb_u_u615 : string) -> (Obj.repr ((fun (dtb_u_u620 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u623 = (((((((v_replProgramFull_u_udirect dtb_u_u606) dtb_u_u607) dtb_u_u608) dtb_u_u613) dtb_u_u614) dtb_u_u615) dtb_u_u620) in (let dtb_u_u625 = (match dtb_u_u623 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u627) -> (Base_dDiag.C_Check_ErrC (dtb_u_u627))
  | Base_dDiag.C_Check_OkC (dtb_u_u628) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u628)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u628))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u625))))))

# 364 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfo_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u623 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u625 = (match dtb_u_u623 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u627) -> (Base_dDiag.C_Check_ErrC (dtb_u_u627))
  | Base_dDiag.C_Check_OkC (dtb_u_u628) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u628)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u628))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u625)))

# 376 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSource = (fun (dtb_u_u629 : string) (dtb_u_u630 : string) (dtb_u_u631 : string) (dtb_u_u636 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u637 : string) (dtb_u_u638 : string) -> (Obj.repr ((fun (dtb_u_u643 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u646 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u629) dtb_u_u636) dtb_u_u637) dtb_u_u638) dtb_u_u643) in (let dtb_u_u648 = (match dtb_u_u646 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u650) -> (Base_dDiag.C_Check_ErrC (dtb_u_u650))
  | Base_dDiag.C_Check_OkC (dtb_u_u651) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u636)) dtb_u_u651) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u652) -> (Base_dDiag.C_Check_ErrC (dtb_u_u652))
  | Base_dDiag.C_Check_OkC (dtb_u_u653) -> (match (Elab_dDriver.v_elabProgramFull ((v_sealOpaqueDecls (v_resolvedModules dtb_u_u653)) (v_resolvedDecls dtb_u_u653))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u654) -> (Base_dDiag.C_Check_ErrC (dtb_u_u654))
  | Base_dDiag.C_Check_OkC (dtb_u_u655) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append (v_resolvedWarns dtb_u_u653)) (Elab_dTypes.v_dtProgWarnings dtb_u_u655))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u648))))))

# 376 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u646 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u648 = (match dtb_u_u646 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u650) -> (Base_dDiag.C_Check_ErrC (dtb_u_u650))
  | Base_dDiag.C_Check_OkC (dtb_u_u651) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u651) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u652) -> (Base_dDiag.C_Check_ErrC (dtb_u_u652))
  | Base_dDiag.C_Check_OkC (dtb_u_u653) -> (match (Elab_dDriver.v_elabProgramFull ((v_sealOpaqueDecls (v_resolvedModules dtb_u_u653)) (v_resolvedDecls dtb_u_u653))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u654) -> (Base_dDiag.C_Check_ErrC (dtb_u_u654))
  | Base_dDiag.C_Check_OkC (dtb_u_u655) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append (v_resolvedWarns dtb_u_u653)) (Elab_dTypes.v_dtProgWarnings dtb_u_u655))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u648)))

# 967 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabFullWithPrepared = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (termRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Elab_dRecords.v_prepareDeclsWithRecords termRecords) ((Elab_dDriver.v_maybeAddHasFieldInstances startGlobals) decls))) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__269; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__270 } -> ((Base_dCommon.v_bind (Elab_dDerive.v_expandDerivings dtb__270)) (fun (ds2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((((Elab_dDriver.v_elabProgramGoWithAux startEc) startGlobals) dtb__269) (Driver_dOwner.v_terminationContext preparedAux)) ds2)))
  | _ -> failwith "DT: impossible branch"
))))

# 989 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxKeyOne = (fun (m : Driver_dIface.t_ModuleState) -> (String.concat "" [(Driver_dIface.v_msNameOf m); ":"; (Driver_dIface.v_msIfaceHashOf m)]))

# 992 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtAuxKey = (fun (pkg : string) (deps : Driver_dIface.t_ModuleState B_dData_dList.t_List) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (string_of_int (Driver_dIface.v_hashTextStrong (String.concat "" ["aux|"; pkg; "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) deps)); "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) clean))]))))

# 997 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtAuxOfCache = (fun (mc0 : string) (mc1 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__271) -> (if ((dtb__271).f_AuxCache_auxCacheKey = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__271)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 434 "Vuna/Compiler/Driver/Dt.vuna"
let v_replCheckPartsAux = (fun (start : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (pkgName : string) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let oursOnly = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let ownDecls = ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) oursOnly) in (let sourceDecls = ((B_dData_dList.v_append ownDecls) (B_dData_dTuple_dOps.v_firstOf parts)) in (let key = (((v_dtAuxKey pkgName) ifaces) B_dData_dList.C_List_Nil) in (let cacheable = ((B_dData_dList.v_length ifaces) > 0) in (let cachedDecls = (if cacheable then ((v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let prepared = (match cachedDecls with
  | B_dData_dMaybe.C_Maybe_Just (dtb__272) -> (Base_dDiag.C_Check_OkC ((dtb__272).f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces)))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (v_splitReplExpr sourceDecls)) (fun (p : (Frontend_dAst.t_Decl B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf start)) (B_dData_dTuple_dOps.v_secondOf start)) termRecords) preparedAux) (B_dData_dTuple_dOps.v_firstOf p))) (fun (prog : Elab_dTypes.t_DtProgram) -> (let depDatas = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps) in (let depDefs = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps) in (let depGlobals = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) deps) in (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append depDatas) (Elab_dTypes.v_dtProgDatas prog)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append depDefs) (Elab_dTypes.v_dtProgDefs prog)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append depGlobals) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = assembled; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) }; B_dData_dTuple.f_Tuple2_t2_u1 = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ f_AuxCache_auxCacheKey = key; f_AuxCache_auxCacheDecls = preparedAux; f_AuxCache_auxCacheStart = { B_dData_dTuple.f_Tuple2_t2_u0 = Elab_dTypes.v_ecEmpty; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }; f_AuxCache_auxCacheDepCps = B_dData_dList.C_List_Nil; f_AuxCache_auxCacheCleanCps = B_dData_dList.C_List_Nil })) else B_dData_dMaybe.C_Maybe_Nothing) }))))))))))))))))))))))

# 1002 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedOfCore = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__273; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__274; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__275 } -> dtb__274
  | _ -> failwith "DT: impossible branch"
))

# 1034 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalSetup = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let parts = (v_resolvedParts resolved) in (let loaderWarns = (v_resolvedWarns resolved) in (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let cleanNames = (Driver_dIface.v_moduleNamesOf cleanIfaces) in (let dirtyOurs = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) cleanNames)) false))) ours) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) dirtyOurs)) (B_dData_dTuple_dOps.v_firstOf parts)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.clean") (B_dData_dList.v_length cleanIfaces)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.dirty") (B_dData_dList.v_length dirtyOurs)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.decls") (B_dData_dList.v_length decls)) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in (let key = (((v_dtAuxKey pkgName) depIfaces) cleanIfaces) in (let cacheable = ((bi_natAdd (B_dData_dList.v_length depIfaces) (B_dData_dList.v_length cleanIfaces)) > 0) in (let hit = (if cacheable then ((v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let depCps = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__279) -> (dtb__279).f_AuxCache_auxCacheDepCps
  | B_dData_dMaybe.C_Maybe_Nothing -> (Driver_dDt_dElabStart.v_depProgramsOf depIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let cleanCps = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__278) -> (dtb__278).f_AuxCache_auxCacheCleanCps
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_map Driver_dIface.v_msCachedOf) cleanIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let ifacePrepared = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in (let start = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__277) -> (dtb__277).f_AuxCache_auxCacheStart
  | B_dData_dMaybe.C_Maybe_Nothing -> (Driver_dDt_dElabStart.v_depStartOf ((B_dData_dList.v_append depCps) cleanCps))
  | _ -> failwith "DT: impossible branch"
) in (let prepared = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__276) -> (Base_dDiag.C_Check_OkC ((dtb__276).f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (ifacePrepared))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let next = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ f_AuxCache_auxCacheKey = key; f_AuxCache_auxCacheDecls = preparedAux; f_AuxCache_auxCacheStart = start; f_AuxCache_auxCacheDepCps = depCps; f_AuxCache_auxCacheCleanCps = cleanCps })) else B_dData_dMaybe.C_Maybe_Nothing) in (Base_dDiag.C_Check_OkC ({ f_DtIncrSetup_dsStartEc = (B_dData_dTuple_dOps.v_firstOf start); f_DtIncrSetup_dsStartGlobals = (B_dData_dTuple_dOps.v_secondOf start); f_DtIncrSetup_dsTermRecords = termRecords; f_DtIncrSetup_dsPrepared = preparedAux; f_DtIncrSetup_dsDecls = decls; f_DtIncrSetup_dsWarns = loaderWarns; f_DtIncrSetup_dsDepCps = depCps; f_DtIncrSetup_dsCleanCps = cleanCps; f_DtIncrSetup_dsNext = next }))))))))))))))))))))))))))

# 1097 "Vuna/Compiler/Driver/Dt.vuna"
let v_incrementalUnusedWarns = (fun (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc4 : string B_dData_dMaybe.t_Maybe) (mc5 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__280) -> ((B_dData_dList.v_filter (fun (d : Base_dDiag.t_Diagnostic) -> ((Base_dDiag.v_diagFileOf d) = dtb__280))) (((((Driver_dDt_dWarn.v_unusedWarns mc0) mc1) mc2) mc3) mc5))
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
  | B_dData_dMaybe.C_Maybe_Just (dtb__281) -> (Base_dDiag.C_Check_OkC (dtb__281))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "incremental check produced no package")
  | _ -> failwith "DT: impossible branch"
))))

# 1289 "Vuna/Compiler/Driver/Dt.vuna"
let v_findModuleNameField = (fun (i : Frontend_dAst.t_Import) -> (i).Frontend_dAst.f_Import_importName)

# 1294 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findModuleIface = (fun (mc0 : string) (mc1 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__282, dtb__283) -> (if ((Driver_dIface.v_msNameOf dtb__282) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__282)) else ((v_findModuleIface mc0) dtb__283))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1299 "Vuna/Compiler/Driver/Dt.vuna"
let v_ownersOfModule = (fun (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (m : Loader_dModules.t_Module) -> (match ((v_findModuleIface (Loader_dModules.v_moduleNameOf m)) ifaces) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__284) -> ((Driver_dOwner.v_unitOwnersOfCached (Loader_dModules.v_moduleNameOf m)) (Driver_dIface.v_msCachedOf dtb__284))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Driver_dOwner.v_unitOwnersOfDecls (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleDeclsOf m))
  | _ -> failwith "DT: impossible branch"
))

# 1305 "Vuna/Compiler/Driver/Dt.vuna"
let v_unitOwnersOfModules = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> ((B_dData_dList.v_map (v_ownersOfModule ifaces)) modules))

# 1310 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) -> (let roots = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) in (let cdir = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in (((((((((Driver_dSplitGen.v_generateDtSplitProgram nFs) moduleParts) entryDecls) prog) printResult) roots) cdir) extraDefLocs) reuse)))))

# 1310 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u815 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) in (let dtb_u_u816 = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let dtb_u_u817 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in ((Obj.magic (((((((((Driver_dSplitGen.v_generateDtSplitProgram nFs) moduleParts) entryDecls) prog) printResult) dtb_u_u815) dtb_u_u816) extraDefLocs) reuse)) _u_ueffTok)))))

# 1318 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental = (fun (dtb_u_u818 : string) (dtb_u_u819 : string) (dtb_u_u820 : string) (dtb_u_u821 : string) (dtb_u_u827 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u828 : string) (dtb_u_u829 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (dtb_u_u830 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u831 : t_CheckedPackage) (dtb_u_u832 : bool) (dtb_u_u833 : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (dtb_u_u834 : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) -> (let dtb_u_u835 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u829)) in (let dtb_u_u836 = ((v_unitOwnersOfModules dtb_u_u835) dtb_u_u830) in (Obj.repr ((fun (dtb_u_u841 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u844 = ((((((((((((v_splitGenerate_u_udirect dtb_u_u818) dtb_u_u819) dtb_u_u820) dtb_u_u821) dtb_u_u827) dtb_u_u836) (B_dData_dTuple_dOps.v_firstOf dtb_u_u829)) (dtb_u_u831).f_CheckedPackage_checkedProgram) dtb_u_u832) dtb_u_u833) dtb_u_u834) dtb_u_u841) in (let dtb_u_u846 = (match dtb_u_u844 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u848) -> (Base_dDiag.C_Check_ErrC (dtb_u_u848))
  | Base_dDiag.C_Check_OkC (dtb_u_u849) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u849; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u831 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u846))))))))

# 1318 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (_uentry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (checked : t_CheckedPackage) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u835 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let dtb_u_u836 = ((v_unitOwnersOfModules dtb_u_u835) ifaces) in (let dtb_u_u844 = ((((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u836) (B_dData_dTuple_dOps.v_firstOf parts)) (checked).f_CheckedPackage_checkedProgram) printResult) extraDefLocs) reuse) _u_ueffTok) in (let dtb_u_u846 = (match dtb_u_u844 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u848) -> (Base_dDiag.C_Check_ErrC (dtb_u_u848))
  | Base_dDiag.C_Check_OkC (dtb_u_u849) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u849; B_dData_dTuple.f_Tuple2_t2_u1 = checked }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u846)))))

# 1341 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPrepared = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (pte : t_PreparedTestEntry) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) -> ((((((((((((v_dtGenerateIncremental nFs) nConsole) nEnv) nProcess) ctx) entry) (pte).f_PreparedTestEntry_pteParts) (pte).f_PreparedTestEntry_pteIfaces) (pte).f_PreparedTestEntry_pteChecked) false) B_dData_dList.C_List_Nil) reuse))

# 1341 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPrepared_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (pte : t_PreparedTestEntry) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic ((((((((((((v_dtGenerateIncremental nFs) nConsole) nEnv) nProcess) ctx) entry) (pte).f_PreparedTestEntry_pteParts) (pte).f_PreparedTestEntry_pteIfaces) (pte).f_PreparedTestEntry_pteChecked) false) B_dData_dList.C_List_Nil) reuse)) _u_ueffTok))

# 1368 "Vuna/Compiler/Driver/Dt.vuna"
let v_importsOfModuleNames = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append (m).Loader_dModules.f_Module_moduleImportsOf) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 1377 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_importsEdgeCount = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__289, dtb__290) -> ((B_dData_dList.v_length (v_importsOfModuleNames dtb__289)) + (v_importsEdgeCount dtb__290))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1374 "Vuna/Compiler/Driver/Dt.vuna"
let v_closureFuel = (fun (mods : Loader_dModules.t_Module B_dData_dList.t_List) (starts : string B_dData_dList.t_List) -> ((((B_dData_dList.v_length starts) + (B_dData_dList.v_length mods)) + (v_importsEdgeCount mods)) + 1))

# 1381 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_closureGo = (fun (mc0 : int) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__291, dtb__292) -> (if (mc0 <= 0) then mc2 else (if ((B_dData_dList.v_memName dtb__291) mc2) then ((((v_closureGo mc0) mc1) mc2) dtb__292) else (match ((Loader_dModules.v_findModule mc1) dtb__291) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__291, mc2))) dtb__292)
  | B_dData_dMaybe.C_Maybe_Just (dtb__293) -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__291, mc2))) ((B_dData_dList.v_append dtb__292) (v_importsOfModuleNames dtb__293)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1393 "Vuna/Compiler/Driver/Dt.vuna"
let v_filterProjectToImports = (fun (mc0 : string) (mc1 : Loader_dModules.t_Project) -> (match mc1 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__294; Loader_dModules.f_Project_projectEntryImports = dtb__295; Loader_dModules.f_Project_projectImplicitImports = dtb__296; Loader_dModules.f_Project_projectModules = dtb__297; Loader_dModules.f_Project_projectEntryPkg = dtb__298; Loader_dModules.f_Project_projectEntryFixities = dtb__299; Loader_dModules.f_Project_projectEntryName = dtb__300; Loader_dModules.f_Project_projectEntryModule = dtb__301; Loader_dModules.f_Project_projectEntryFacts = dtb__302 } -> (let entryStarts = ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append dtb__295) dtb__296)) in (let ownNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = mc0))) dtb__297)) in (let starts = ((B_dData_dList.v_append entryStarts) ownNames) in (let closed = ((((v_closureGo ((v_closureFuel dtb__297) starts)) dtb__297) B_dData_dList.C_List_Nil) starts) in (let kept = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) closed))) dtb__297) in { B_dData_dTuple.f_Tuple2_t2_u0 = { Loader_dModules.f_Project_projectEntryDecls = dtb__294; Loader_dModules.f_Project_projectEntryImports = dtb__295; Loader_dModules.f_Project_projectImplicitImports = dtb__296; Loader_dModules.f_Project_projectModules = kept; Loader_dModules.f_Project_projectEntryPkg = dtb__298; Loader_dModules.f_Project_projectEntryFixities = dtb__299; Loader_dModules.f_Project_projectEntryName = dtb__300; Loader_dModules.f_Project_projectEntryModule = dtb__301; Loader_dModules.f_Project_projectEntryFacts = dtb__302 }; B_dData_dTuple.f_Tuple2_t2_u1 = kept })))))
  | _ -> failwith "DT: impossible branch"
))

# 1403 "Vuna/Compiler/Driver/Dt.vuna"
let v_preloadKeepOf = (fun (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (mods : Loader_dModules.t_Module B_dData_dList.t_List) -> ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) mods)))) ifaces)))

# 944 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsIncremental = (fun (dtb_u_u897 : string) (dtb_u_u898 : string) (dtb_u_u899 : string) (dtb_u_u904 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u905 : t_CheckTarget) (dtb_u_u906 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u907 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u908 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u906)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u907))) in (let dtb_u_u909 = ((B_dData_dList.v_append dtb_u_u906) dtb_u_u907) in (Obj.repr ((fun (dtb_u_u914 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u917 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u914) in (let dtb_u_u923 = Obj.obj ((match dtb_u_u905 with
  | C_CheckTarget_TargetEntry (dtb_u_u925) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded dtb_u_u897) dtb_u_u904) dtb_u_u925) dtb_u_u908)
  | C_CheckTarget_TargetModules (dtb_u_u926) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded dtb_u_u897) dtb_u_u904) dtb_u_u926) dtb_u_u908)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u927 = (dtb_u_u923 dtb_u_u914) in (match dtb_u_u927 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u928) -> (let dtb_u_u930 = (Base_dDiag.C_Check_ErrC (dtb_u_u928)) in dtb_u_u930)
  | Base_dDiag.C_Check_OkC (dtb_u_u932) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u904)) dtb_u_u932) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u933; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u934 } -> (let dtb_u_u942 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u914) in (let dtb_u_u944 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u904)) ((v_preloadKeepOf dtb_u_u909) dtb_u_u934)) dtb_u_u933) in dtb_u_u944))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 944 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u908 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u909 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u917 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u923 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u925) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded nFs) ctx) dtb_u_u925) dtb_u_u908)
  | C_CheckTarget_TargetModules (dtb_u_u926) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded nFs) ctx) dtb_u_u926) dtb_u_u908)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u927 = (dtb_u_u923 _u_ueffTok) in (match dtb_u_u927 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u928) -> (let dtb_u_u930 = (Base_dDiag.C_Check_ErrC (dtb_u_u928)) in dtb_u_u930)
  | Base_dDiag.C_Check_OkC (dtb_u_u932) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u932) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u933; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u934 } -> (let dtb_u_u942 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u944 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u909) dtb_u_u934)) dtb_u_u933) in dtb_u_u944))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1407 "Vuna/Compiler/Driver/Dt.vuna"
let v_materializedDeps = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let depNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) <> pkg))) (B_dData_dTuple_dOps.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) depNames))) ifaces)))

# 478 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux = (fun (dtb_u_u952 : string) (dtb_u_u953 : string) (dtb_u_u954 : string) (dtb_u_u955 : string) (dtb_u_u956 : string) (dtb_u_u963 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u964 : string) (dtb_u_u965 : string) (dtb_u_u966 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u967 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u968 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u966)))) else 0) in (let dtb_u_u969 = (String.concat "" [dtb_u_u964; "\n"; v_replExprName; " = "; dtb_u_u965; "\n"]) in (Obj.repr ((fun (dtb_u_u974 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u977 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect dtb_u_u952) dtb_u_u963) "<repl>") dtb_u_u969) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u966)) dtb_u_u974) in (match dtb_u_u977 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u978) -> (let dtb_u_u980 = (Base_dDiag.C_Check_ErrC (dtb_u_u978)) in dtb_u_u980)
  | Base_dDiag.C_Check_OkC (dtb_u_u982) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u963)) dtb_u_u982) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u983; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u984 } -> (let dtb_u_u985 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u963)) dtb_u_u984) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u966)) in (let dtb_u_u986 = (if ((B_dData_dList.v_length dtb_u_u985) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u985))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u985) = 0) then (let dtb_u_u988 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u963)) ((v_preloadKeepOf dtb_u_u966) dtb_u_u984)) dtb_u_u983) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u990) -> (Base_dDiag.C_Check_ErrC (dtb_u_u990))
  | Base_dDiag.C_Check_OkC (dtb_u_u991) -> (let dtb_u_u992 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u963)) (v_resolvedParts dtb_u_u991)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u966))) in ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u992)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u963)) dtb_u_u992) (v_resolvedParts dtb_u_u991)) dtb_u_u966) dtb_u_u967))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u988) else (let dtb_u_u1000 = (((((((v_replProgramFull_u_udirect dtb_u_u952) dtb_u_u953) dtb_u_u954) dtb_u_u963) dtb_u_u964) dtb_u_u965) dtb_u_u974) in (let dtb_u_u1002 = (match dtb_u_u1000 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1004) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1004))
  | Base_dDiag.C_Check_OkC (dtb_u_u1005) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1005; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u967 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1002)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))

# 478 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u968 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u969 = (String.concat "" [program; "\n"; v_replExprName; " = "; exprSource; "\n"]) in (let dtb_u_u977 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) "<repl>") dtb_u_u969) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u977 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u978) -> (let dtb_u_u980 = (Base_dDiag.C_Check_ErrC (dtb_u_u978)) in dtb_u_u980)
  | Base_dDiag.C_Check_OkC (dtb_u_u982) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u982) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u983; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u984 } -> (let dtb_u_u985 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u984) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ifaces)) in (let dtb_u_u986 = (if ((B_dData_dList.v_length dtb_u_u985) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u985))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u985) = 0) then (let dtb_u_u988 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u984)) dtb_u_u983) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u990) -> (Base_dDiag.C_Check_ErrC (dtb_u_u990))
  | Base_dDiag.C_Check_OkC (dtb_u_u991) -> (let dtb_u_u992 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u991)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u992)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u992) (v_resolvedParts dtb_u_u991)) ifaces) cache))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u988) else (let dtb_u_u1000 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u1002 = (match dtb_u_u1000 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1004) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1004))
  | Base_dDiag.C_Check_OkC (dtb_u_u1005) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1005; B_dData_dTuple.f_Tuple2_t2_u1 = cache }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1002)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 467 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces = (fun (dtb_u_u1006 : string) (dtb_u_u1007 : string) (dtb_u_u1008 : string) (dtb_u_u1009 : string) (dtb_u_u1010 : string) (dtb_u_u1017 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1018 : string) (dtb_u_u1019 : string) (dtb_u_u1020 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1025 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1028 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1006) dtb_u_u1007) dtb_u_u1008) dtb_u_u1009) dtb_u_u1010) dtb_u_u1017) dtb_u_u1018) dtb_u_u1019) dtb_u_u1020) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u1025) in (let dtb_u_u1030 = (match dtb_u_u1028 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1032) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1032))
  | Base_dDiag.C_Check_OkC (dtb_u_u1033) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1033)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1030))))))

# 467 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1028 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok) in (let dtb_u_u1030 = (match dtb_u_u1028 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1032) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1032))
  | Base_dDiag.C_Check_OkC (dtb_u_u1033) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1033)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1030)))

# 512 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache = (fun (dtb_u_u1034 : string) (dtb_u_u1035 : string) (dtb_u_u1036 : string) (dtb_u_u1037 : string) (dtb_u_u1038 : string) (dtb_u_u1045 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1046 : string) (dtb_u_u1047 : string) (dtb_u_u1048 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1049 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1054 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1057 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1034) dtb_u_u1035) dtb_u_u1036) dtb_u_u1037) dtb_u_u1038) dtb_u_u1045) dtb_u_u1046) dtb_u_u1047) dtb_u_u1048) dtb_u_u1049) dtb_u_u1054) in (let dtb_u_u1059 = (match dtb_u_u1057 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1061) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1061))
  | Base_dDiag.C_Check_OkC (dtb_u_u1062) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1062))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1062))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1063) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1063))
  | Base_dDiag.C_Check_OkC (dtb_u_u1064) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1064; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1062) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1059))))))

# 512 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1057 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u1059 = (match dtb_u_u1057 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1061) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1061))
  | Base_dDiag.C_Check_OkC (dtb_u_u1062) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1062))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1062))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1063) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1063))
  | Base_dDiag.C_Check_OkC (dtb_u_u1064) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1064; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1062) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1059)))

# 525 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache = (fun (dtb_u_u1065 : string) (dtb_u_u1066 : string) (dtb_u_u1067 : string) (dtb_u_u1068 : string) (dtb_u_u1069 : string) (dtb_u_u1076 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1077 : string) (dtb_u_u1078 : string) (dtb_u_u1079 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1080 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1085 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1088 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1065) dtb_u_u1066) dtb_u_u1067) dtb_u_u1068) dtb_u_u1069) dtb_u_u1076) dtb_u_u1077) dtb_u_u1078) dtb_u_u1079) dtb_u_u1080) dtb_u_u1085) in (let dtb_u_u1090 = (match dtb_u_u1088 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1092) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1092))
  | Base_dDiag.C_Check_OkC (dtb_u_u1093) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1093))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1093))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1094) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1094))
  | Base_dDiag.C_Check_OkC (dtb_u_u1095) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1095; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1093) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1090))))))

# 525 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1088 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u1090 = (match dtb_u_u1088 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1092) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1092))
  | Base_dDiag.C_Check_OkC (dtb_u_u1093) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1093))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1093))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1094) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1094))
  | Base_dDiag.C_Check_OkC (dtb_u_u1095) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1095; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1093) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1090)))

# 538 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces = (fun (dtb_u_u1096 : string) (dtb_u_u1097 : string) (dtb_u_u1098 : string) (dtb_u_u1099 : string) (dtb_u_u1100 : string) (dtb_u_u1107 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1108 : string) (dtb_u_u1109 : string) (dtb_u_u1110 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1115 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1118 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u1096) dtb_u_u1097) dtb_u_u1098) dtb_u_u1099) dtb_u_u1100) dtb_u_u1107) dtb_u_u1108) dtb_u_u1109) dtb_u_u1110) dtb_u_u1115) in (let dtb_u_u1120 = (match dtb_u_u1118 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1122) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1122))
  | Base_dDiag.C_Check_OkC (dtb_u_u1123) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u1123)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1123))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1120))))))

# 538 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1118 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u1120 = (match dtb_u_u1118 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1122) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1122))
  | Base_dDiag.C_Check_OkC (dtb_u_u1123) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u1123)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1123))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1120)))

# 548 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces = (fun (dtb_u_u1124 : string) (dtb_u_u1125 : string) (dtb_u_u1126 : string) (dtb_u_u1127 : string) (dtb_u_u1128 : string) (dtb_u_u1135 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1136 : string) (dtb_u_u1137 : string) (dtb_u_u1138 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1143 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1146 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u1124) dtb_u_u1125) dtb_u_u1126) dtb_u_u1127) dtb_u_u1128) dtb_u_u1135) dtb_u_u1136) dtb_u_u1137) dtb_u_u1138) dtb_u_u1143) in (let dtb_u_u1148 = (match dtb_u_u1146 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1150) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1150))
  | Base_dDiag.C_Check_OkC (dtb_u_u1151) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u1151)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1151))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1148))))))

# 548 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1146 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u1148 = (match dtb_u_u1146 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1150) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1150))
  | Base_dDiag.C_Check_OkC (dtb_u_u1151) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u1151)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1151))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1148)))

# 1413 "Vuna/Compiler/Driver/Dt.vuna"
let v_materializedOwn = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let ourNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkg))) (B_dData_dTuple_dOps.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) ourNames))) ifaces)))

# 1182 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith = (fun (dtb_u_u1158 : string) (dtb_u_u1159 : string) (dtb_u_u1160 : string) (dtb_u_u1161 : string) (dtb_u_u1162 : string) (dtb_u_u1169 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1170 : string) (dtb_u_u1171 : string) (dtb_u_u1172 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1173 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1174 : t_AuxCache B_dData_dMaybe.t_Maybe) (dtb_u_u1175 : bool) (dtb_u_u1176 : string B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1177 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1169) in (let dtb_u_u1178 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1172)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u1173))) in (let dtb_u_u1179 = ((B_dData_dList.v_append dtb_u_u1172) dtb_u_u1173) in (Obj.repr ((fun (dtb_u_u1184 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1187 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1158) dtb_u_u1169) dtb_u_u1170) dtb_u_u1171) dtb_u_u1178) dtb_u_u1184) in (let dtb_u_u1189 = (match dtb_u_u1187 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1191) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1191))
  | Base_dDiag.C_Check_OkC (dtb_u_u1192) -> (match ((v_filterProjectToImports dtb_u_u1177) dtb_u_u1192) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1193; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1194 } -> (let dtb_u_u1195 = (((v_missingDepModules dtb_u_u1177) dtb_u_u1194) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1179)) in (let dtb_u_u1196 = (if ((B_dData_dList.v_length dtb_u_u1195) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1195))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1195) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = false; B_dData_dTuple.f_Tuple4_t4_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple4_t4_u2 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1174 })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1169)) ((v_preloadKeepOf dtb_u_u1179) dtb_u_u1194)) dtb_u_u1193) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1197) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1197))
  | Base_dDiag.C_Check_OkC (dtb_u_u1198) -> (let dtb_u_u1199 = (((((((v_dtIncrementalCheckedCore dtb_u_u1169) dtb_u_u1198) (((v_materializedDeps dtb_u_u1177) (v_resolvedParts dtb_u_u1198)) dtb_u_u1172)) (((v_materializedOwn dtb_u_u1177) (v_resolvedParts dtb_u_u1198)) dtb_u_u1173)) dtb_u_u1174) dtb_u_u1175) dtb_u_u1176) in (match dtb_u_u1199 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1200) -> (match dtb_u_u1200 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1201; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1202; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1203 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = true; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1201; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1202; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1203 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1204) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1204))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1189)))))))))

# 1182 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1177 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1178 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1179 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1187 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u1178) _u_ueffTok) in (let dtb_u_u1189 = (match dtb_u_u1187 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1191) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1191))
  | Base_dDiag.C_Check_OkC (dtb_u_u1192) -> (match ((v_filterProjectToImports dtb_u_u1177) dtb_u_u1192) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1193; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1194 } -> (let dtb_u_u1195 = (((v_missingDepModules dtb_u_u1177) dtb_u_u1194) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1179)) in (let dtb_u_u1196 = (if ((B_dData_dList.v_length dtb_u_u1195) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1195))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1195) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = false; B_dData_dTuple.f_Tuple4_t4_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple4_t4_u2 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple4_t4_u3 = cache })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1179) dtb_u_u1194)) dtb_u_u1193) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1197) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1197))
  | Base_dDiag.C_Check_OkC (dtb_u_u1198) -> (let dtb_u_u1199 = (((((((v_dtIncrementalCheckedCore ctx) dtb_u_u1198) (((v_materializedDeps dtb_u_u1177) (v_resolvedParts dtb_u_u1198)) depIfaces)) (((v_materializedOwn dtb_u_u1177) (v_resolvedParts dtb_u_u1198)) cleanIfaces)) cache) needPackage) unusedFile) in (match dtb_u_u1199 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1200) -> (match dtb_u_u1200 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1201; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1202; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1203 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = true; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1201; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1202; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1203 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1204) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1204))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1189))))))

# 1171 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing))

# 1171 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok))

# 1178 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label))))

# 1178 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label)))) _u_ueffTok))

# 1213 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental = (fun (dtb_u_u1240 : string) (dtb_u_u1241 : string) (dtb_u_u1242 : string) (dtb_u_u1247 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1248 : string) (dtb_u_u1249 : string) (dtb_u_u1250 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1251 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1252 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1253 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1247) in (let dtb_u_u1254 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1250)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u1251))) in (let dtb_u_u1255 = ((B_dData_dList.v_append dtb_u_u1250) dtb_u_u1251) in (Obj.repr ((fun (dtb_u_u1260 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1263 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1240) dtb_u_u1247) dtb_u_u1248) dtb_u_u1249) dtb_u_u1254) dtb_u_u1260) in (let dtb_u_u1265 = (match dtb_u_u1263 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1267) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1267))
  | Base_dDiag.C_Check_OkC (dtb_u_u1268) -> (match ((v_filterProjectToImports dtb_u_u1253) dtb_u_u1268) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1269; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1270 } -> (let dtb_u_u1271 = (((v_missingDepModules dtb_u_u1253) dtb_u_u1270) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1255)) in (let dtb_u_u1272 = (if ((B_dData_dList.v_length dtb_u_u1271) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1271) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = false; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1252 })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1247)) ((v_preloadKeepOf dtb_u_u1255) dtb_u_u1270)) dtb_u_u1269) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1273) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1273))
  | Base_dDiag.C_Check_OkC (dtb_u_u1274) -> (match (((((v_dtGoalsIncrementalCore dtb_u_u1247) dtb_u_u1274) (((v_materializedDeps dtb_u_u1253) (v_resolvedParts dtb_u_u1274)) dtb_u_u1250)) (((v_materializedOwn dtb_u_u1253) (v_resolvedParts dtb_u_u1274)) dtb_u_u1251)) dtb_u_u1252) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1275) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1275))
  | Base_dDiag.C_Check_OkC (dtb_u_u1276) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = true; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1276); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1276) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1265)))))))))

# 1213 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1253 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1254 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1255 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1263 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u1254) _u_ueffTok) in (let dtb_u_u1265 = (match dtb_u_u1263 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1267) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1267))
  | Base_dDiag.C_Check_OkC (dtb_u_u1268) -> (match ((v_filterProjectToImports dtb_u_u1253) dtb_u_u1268) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1269; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1270 } -> (let dtb_u_u1271 = (((v_missingDepModules dtb_u_u1253) dtb_u_u1270) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1255)) in (let dtb_u_u1272 = (if ((B_dData_dList.v_length dtb_u_u1271) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1271) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = false; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = cache })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1255) dtb_u_u1270)) dtb_u_u1269) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1273) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1273))
  | Base_dDiag.C_Check_OkC (dtb_u_u1274) -> (match (((((v_dtGoalsIncrementalCore ctx) dtb_u_u1274) (((v_materializedDeps dtb_u_u1253) (v_resolvedParts dtb_u_u1274)) depIfaces)) (((v_materializedOwn dtb_u_u1253) (v_resolvedParts dtb_u_u1274)) cleanIfaces)) cache) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1275) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1275))
  | Base_dDiag.C_Check_OkC (dtb_u_u1276) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = true; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1276); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1276) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1265))))))

# 1245 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental = (fun (dtb_u_u1277 : string) (dtb_u_u1278 : string) (dtb_u_u1279 : string) (dtb_u_u1280 : string) (dtb_u_u1281 : string) (dtb_u_u1288 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1289 : string) (dtb_u_u1290 : string) (dtb_u_u1291 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1292 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1297 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1300 = (((((((((((((v_dtCheckSourceIncremental_u_udirect dtb_u_u1277) dtb_u_u1278) dtb_u_u1279) dtb_u_u1280) dtb_u_u1281) dtb_u_u1288) dtb_u_u1289) dtb_u_u1290) dtb_u_u1291) B_dData_dList.C_List_Nil) dtb_u_u1292) true) dtb_u_u1297) in (let dtb_u_u1302 = (let dtb_u_u1304 = dtb_u_u1300 in (match dtb_u_u1304 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1305) -> (match dtb_u_u1305 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb_u_u1306; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1307; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1308; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1309 } -> (match dtb_u_u1308 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1310) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u1310).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1311) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1311))
  | Base_dDiag.C_Check_OkC (dtb_u_u1312) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1306; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1312; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1309 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1306; B_dData_dTuple.f_Tuple3_t3_u1 = ""; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1309 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1313) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1313))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u1302))))))

# 1245 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1300 = (((((((((((((v_dtCheckSourceIncremental_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) B_dData_dList.C_List_Nil) cache) true) _u_ueffTok) in (let dtb_u_u1302 = (let dtb_u_u1304 = dtb_u_u1300 in (match dtb_u_u1304 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1305) -> (match dtb_u_u1305 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb_u_u1306; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1307; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1308; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1309 } -> (match dtb_u_u1308 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1310) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u1310).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1311) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1311))
  | Base_dDiag.C_Check_OkC (dtb_u_u1312) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1306; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1312; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1309 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1306; B_dData_dTuple.f_Tuple3_t3_u1 = ""; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1309 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1313) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1313))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u1302)))

# 1345 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental = (fun (dtb_u_u1314 : string) (dtb_u_u1315 : string) (dtb_u_u1316 : string) (dtb_u_u1317 : string) (dtb_u_u1318 : string) (dtb_u_u1319 : string) (dtb_u_u1327 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1328 : string) (dtb_u_u1329 : bool) (dtb_u_u1330 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1331 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1336 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1339 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1314) dtb_u_u1316) dtb_u_u1317) dtb_u_u1327) (C_CheckTarget_TargetEntry (dtb_u_u1328))) dtb_u_u1330) dtb_u_u1331) dtb_u_u1336) in (match dtb_u_u1339 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1340) -> (let dtb_u_u1342 = (Base_dDiag.C_Check_ErrC (dtb_u_u1340)) in dtb_u_u1342)
  | Base_dDiag.C_Check_OkC (dtb_u_u1344) -> (let dtb_u_u1345 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1327) in (let dtb_u_u1346 = (v_resolvedParts dtb_u_u1344) in (let dtb_u_u1347 = (((v_materializedOwn dtb_u_u1345) dtb_u_u1346) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1331)) in (let dtb_u_u1348 = (((v_materializedDeps dtb_u_u1345) dtb_u_u1346) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1330)) in (match ((((v_dtIncrementalChecked dtb_u_u1327) dtb_u_u1344) dtb_u_u1348) dtb_u_u1347) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1349) -> (let dtb_u_u1351 = (Base_dDiag.C_Check_ErrC (dtb_u_u1349)) in dtb_u_u1351)
  | Base_dDiag.C_Check_OkC (dtb_u_u1353) -> ((Obj.magic ((((((((((((v_dtGenerateIncremental dtb_u_u1314) dtb_u_u1315) dtb_u_u1316) dtb_u_u1317) dtb_u_u1327) dtb_u_u1328) dtb_u_u1346) ((B_dData_dList.v_append dtb_u_u1330) dtb_u_u1331)) dtb_u_u1353) dtb_u_u1329) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing)) dtb_u_u1336)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1345 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1339 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) depIfaces) cleanIfaces) _u_ueffTok) in (match dtb_u_u1339 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1340) -> (let dtb_u_u1342 = (Base_dDiag.C_Check_ErrC (dtb_u_u1340)) in dtb_u_u1342)
  | Base_dDiag.C_Check_OkC (dtb_u_u1344) -> (let dtb_u_u1345 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1346 = (v_resolvedParts dtb_u_u1344) in (let dtb_u_u1347 = (((v_materializedOwn dtb_u_u1345) dtb_u_u1346) (Driver_dIface.v_restoreDefLocsSpans cleanIfaces)) in (let dtb_u_u1348 = (((v_materializedDeps dtb_u_u1345) dtb_u_u1346) (Driver_dIface.v_restoreDefLocsSpans depIfaces)) in (match ((((v_dtIncrementalChecked ctx) dtb_u_u1344) dtb_u_u1348) dtb_u_u1347) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1349) -> (let dtb_u_u1351 = (Base_dDiag.C_Check_ErrC (dtb_u_u1349)) in dtb_u_u1351)
  | Base_dDiag.C_Check_OkC (dtb_u_u1353) -> ((Obj.magic ((((((((((((v_dtGenerateIncremental nFs) nConsole) nEnv) nProcess) ctx) entry) dtb_u_u1346) ((B_dData_dList.v_append depIfaces) cleanIfaces)) dtb_u_u1353) printResult) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1420 "Vuna/Compiler/Driver/Dt.vuna"
let v_maybeIfaces = (fun (mm : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe B_dData_dList.C_List_Nil) mm))

# 1424 "Vuna/Compiler/Driver/Dt.vuna"
let v_testEntryOutcome = (fun (entry : string) (prog : Elab_dTypes.t_DtProgram) -> (match ((Driver_dDt_dInterp.v_mainInfoOfDefs entry) (Elab_dTypes.v_dtProgDefs prog)) with
  | Base_dDiag.C_Check_ErrC (dtb__391) -> (Base_dDiag.C_Check_ErrC (dtb__391))
  | Base_dDiag.C_Check_OkC (dtb__392) -> (if (Driver_dDt_dInterp.v_isPureTestKind (dtb__392).Driver_dDt_dInterp.f_MainInfo_miKind) then (match (Driver_dDt_dInterp.v_evalDtMain prog) with
  | Base_dDiag.C_Check_ErrC (dtb__393) -> (Base_dDiag.C_Check_ErrC (dtb__393))
  | Base_dDiag.C_Check_OkC (dtb__394) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__392).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__394 }))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__392).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dTuple.f_Tuple2_t2_u1 = "" })))
  | _ -> failwith "DT: impossible branch"
))

# 1437 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull = (fun (dtb_u_u1361 : string) (dtb_u_u1362 : string) (dtb_u_u1363 : string) (dtb_u_u1368 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1369 : string) -> (Obj.repr ((fun (dtb_u_u1374 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1377 = ((((((v_dtLoadParts_u_udirect dtb_u_u1361) dtb_u_u1362) dtb_u_u1363) dtb_u_u1368) (C_CheckTarget_TargetEntry (dtb_u_u1369))) dtb_u_u1374) in (let dtb_u_u1379 = (match dtb_u_u1377 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1381) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1381))
  | Base_dDiag.C_Check_OkC (dtb_u_u1382) -> (let dtb_u_u1383 = (v_resolvedParts dtb_u_u1382) in (let dtb_u_u1384 = (v_resolvedWarns dtb_u_u1382) in (let dtb_u_u1385 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1383)) in (let dtb_u_u1386 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1385)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1383)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1386)) (fun (dtb_u_u1387 : Elab_dTypes.t_DtProgram) -> (let dtb_u_u1388 = { f_CheckedPackage_checkedProgram = dtb_u_u1387; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1383); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1383); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = ((B_dData_dList.v_append dtb_u_u1384) (Elab_dTypes.v_dtProgWarnings dtb_u_u1387)) } in ((Base_dCommon.v_bind ((v_testEntryOutcome dtb_u_u1369) dtb_u_u1387)) (fun (dtb_u_u1389 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1389); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1389); f_PreparedTestEntry_pteParts = dtb_u_u1383; f_PreparedTestEntry_pteIfaces = B_dData_dList.C_List_Nil; f_PreparedTestEntry_pteChecked = dtb_u_u1388 })))))))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1379))))))

# 1437 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1377 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u1379 = (match dtb_u_u1377 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1381) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1381))
  | Base_dDiag.C_Check_OkC (dtb_u_u1382) -> (let dtb_u_u1383 = (v_resolvedParts dtb_u_u1382) in (let dtb_u_u1384 = (v_resolvedWarns dtb_u_u1382) in (let dtb_u_u1385 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1383)) in (let dtb_u_u1386 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1385)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1383)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1386)) (fun (dtb_u_u1387 : Elab_dTypes.t_DtProgram) -> (let dtb_u_u1388 = { f_CheckedPackage_checkedProgram = dtb_u_u1387; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1383); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1383); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = ((B_dData_dList.v_append dtb_u_u1384) (Elab_dTypes.v_dtProgWarnings dtb_u_u1387)) } in ((Base_dCommon.v_bind ((v_testEntryOutcome entry) dtb_u_u1387)) (fun (dtb_u_u1389 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1389); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1389); f_PreparedTestEntry_pteParts = dtb_u_u1383; f_PreparedTestEntry_pteIfaces = B_dData_dList.C_List_Nil; f_PreparedTestEntry_pteChecked = dtb_u_u1388 })))))))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1379)))

# 1465 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry = (fun (dtb_u_u1390 : string) (dtb_u_u1391 : string) (dtb_u_u1392 : string) (dtb_u_u1397 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1398 : string) (dtb_u_u1399 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1400 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (match dtb_u_u1399 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1401) -> (let dtb_u_u1402 = (v_maybeIfaces dtb_u_u1400) in (Obj.repr ((fun (dtb_u_u1407 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1410 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1390) dtb_u_u1391) dtb_u_u1392) dtb_u_u1397) (C_CheckTarget_TargetEntry (dtb_u_u1398))) dtb_u_u1401) dtb_u_u1402) dtb_u_u1407) in (let dtb_u_u1412 = (match dtb_u_u1410 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1414) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1414))
  | Base_dDiag.C_Check_OkC (dtb_u_u1415) -> (let dtb_u_u1416 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1397) in (let dtb_u_u1417 = (((v_materializedDeps dtb_u_u1416) (v_resolvedParts dtb_u_u1415)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1401)) in (let dtb_u_u1418 = (((v_materializedOwn dtb_u_u1416) (v_resolvedParts dtb_u_u1415)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1402)) in (let dtb_u_u1419 = (((((((v_dtIncrementalCheckedCore dtb_u_u1397) dtb_u_u1415) dtb_u_u1417) dtb_u_u1418) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1419 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1420) -> (match dtb_u_u1420 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1421; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1422; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1423 } -> (match dtb_u_u1422 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1424) -> ((Base_dCommon.v_bind ((v_testEntryOutcome dtb_u_u1398) (dtb_u_u1424).f_CheckedPackage_checkedProgram)) (fun (dtb_u_u1425 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1425); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1425); f_PreparedTestEntry_pteParts = (v_resolvedParts dtb_u_u1415); f_PreparedTestEntry_pteIfaces = ((B_dData_dList.v_append dtb_u_u1401) dtb_u_u1402); f_PreparedTestEntry_pteChecked = dtb_u_u1424 }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1426) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1426))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1412))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_dtEvalTestEntryFull dtb_u_u1390) dtb_u_u1391) dtb_u_u1392) dtb_u_u1397) dtb_u_u1398)
  | _ -> failwith "DT: impossible branch"
))

# 1465 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : string) (mc2 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc3 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1401) -> (let dtb_u_u1402 = (v_maybeIfaces mc3) in (let dtb_u_u1410 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) mc0) (C_CheckTarget_TargetEntry (mc1))) dtb_u_u1401) dtb_u_u1402) _u_ueffTok) in (let dtb_u_u1412 = (match dtb_u_u1410 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1414) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1414))
  | Base_dDiag.C_Check_OkC (dtb_u_u1415) -> (let dtb_u_u1416 = (Frontend_dPackages_dPkg.v_contextPackageName mc0) in (let dtb_u_u1417 = (((v_materializedDeps dtb_u_u1416) (v_resolvedParts dtb_u_u1415)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1401)) in (let dtb_u_u1418 = (((v_materializedOwn dtb_u_u1416) (v_resolvedParts dtb_u_u1415)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1402)) in (let dtb_u_u1419 = (((((((v_dtIncrementalCheckedCore mc0) dtb_u_u1415) dtb_u_u1417) dtb_u_u1418) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1419 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1420) -> (match dtb_u_u1420 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1421; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1422; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1423 } -> (match dtb_u_u1422 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1424) -> ((Base_dCommon.v_bind ((v_testEntryOutcome mc1) (dtb_u_u1424).f_CheckedPackage_checkedProgram)) (fun (dtb_u_u1425 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1425); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1425); f_PreparedTestEntry_pteParts = (v_resolvedParts dtb_u_u1415); f_PreparedTestEntry_pteIfaces = ((B_dData_dList.v_append dtb_u_u1401) dtb_u_u1402); f_PreparedTestEntry_pteChecked = dtb_u_u1424 }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1426) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1426))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1412)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_dtEvalTestEntryFull nFs) nEnv) nProcess) mc0) mc1)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1488 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsWithIfaces = (fun (dtb_u_u1427 : string) (dtb_u_u1428 : string) (dtb_u_u1429 : string) (dtb_u_u1434 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1435 : t_CheckTarget) (dtb_u_u1436 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u1437 = (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1436) in (Obj.repr ((fun (dtb_u_u1442 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1445 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u1442) in (let dtb_u_u1451 = Obj.obj ((match dtb_u_u1435 with
  | C_CheckTarget_TargetEntry (dtb_u_u1453) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded dtb_u_u1427) dtb_u_u1434) dtb_u_u1453) dtb_u_u1437)
  | C_CheckTarget_TargetModules (dtb_u_u1454) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded dtb_u_u1427) dtb_u_u1434) dtb_u_u1454) dtb_u_u1437)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1455 = (dtb_u_u1451 dtb_u_u1442) in (match dtb_u_u1455 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1456) -> (let dtb_u_u1458 = (Base_dDiag.C_Check_ErrC (dtb_u_u1456)) in dtb_u_u1458)
  | Base_dDiag.C_Check_OkC (dtb_u_u1460) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1434)) dtb_u_u1460) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1461; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1462 } -> (let dtb_u_u1470 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1442) in (let dtb_u_u1472 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1434)) ((v_preloadKeepOf dtb_u_u1436) dtb_u_u1462)) dtb_u_u1461) in dtb_u_u1472))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1488 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1437 = (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces) in (let dtb_u_u1445 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u1451 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u1453) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded nFs) ctx) dtb_u_u1453) dtb_u_u1437)
  | C_CheckTarget_TargetModules (dtb_u_u1454) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded nFs) ctx) dtb_u_u1454) dtb_u_u1437)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1455 = (dtb_u_u1451 _u_ueffTok) in (match dtb_u_u1455 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1456) -> (let dtb_u_u1458 = (Base_dDiag.C_Check_ErrC (dtb_u_u1456)) in dtb_u_u1458)
  | Base_dDiag.C_Check_OkC (dtb_u_u1460) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1460) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1461; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1462 } -> (let dtb_u_u1470 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u1472 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1462)) dtb_u_u1461) in dtb_u_u1472))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 1540 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith = (fun (dtb_u_u1474 : string) (dtb_u_u1475 : string) (dtb_u_u1476 : string) (dtb_u_u1477 : string) (dtb_u_u1483 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1484 : string) (dtb_u_u1485 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (dtb_u_u1486 : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (dtb_u_u1487 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1488 : bool) (dtb_u_u1489 : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> (let dtb_u_u1490 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1483) in (let dtb_u_u1491 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1485)) in (let dtb_u_u1492 = ((B_dData_dList.v_filter (fun (dtb_u_u1518 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1518) = dtb_u_u1490))) dtb_u_u1491) in (let dtb_u_u1493 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1492)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1485)) in (let dtb_u_u1494 = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) dtb_u_u1487) in (let dtb_u_u1495 = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) dtb_u_u1487) in (let dtb_u_u1496 = (Driver_dDt_dElabStart.v_depStartOf dtb_u_u1486) in (match (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf dtb_u_u1496)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1496)) dtb_u_u1494) dtb_u_u1495) dtb_u_u1493) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1497) -> (let dtb_u_u1499 = (Base_dDiag.C_Check_ErrC (dtb_u_u1497)) in (Obj.repr ((fun (dtb_u_u1500 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1499))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1501) -> (let dtb_u_u1502 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) dtb_u_u1486)) (Elab_dTypes.v_dtProgDatas dtb_u_u1501)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) dtb_u_u1486)) (Elab_dTypes.v_dtProgDefs dtb_u_u1501)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1501); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1501); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1501); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1501); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1501); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1501).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1501).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1501) } in (let dtb_u_u1503 = ((v_unitOwnersOfModules dtb_u_u1491) dtb_u_u1487) in (let dtb_u_u1504 = { f_CheckedPackage_checkedProgram = dtb_u_u1501; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1485); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1485); f_CheckedPackage_checkedInherited = (v_cachedNamesOf dtb_u_u1486); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1501) } in (Obj.repr ((fun (dtb_u_u1509 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1512 = ((((((((((((v_splitGenerate_u_udirect dtb_u_u1474) dtb_u_u1475) dtb_u_u1476) dtb_u_u1477) dtb_u_u1483) dtb_u_u1503) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1485)) dtb_u_u1502) dtb_u_u1488) dtb_u_u1489) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u1509) in (let dtb_u_u1514 = (match dtb_u_u1512 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1516) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1516))
  | Base_dDiag.C_Check_OkC (dtb_u_u1517) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1517; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1504 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1514))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1540 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (_uentry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1490 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1491 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let dtb_u_u1492 = ((B_dData_dList.v_filter (fun (dtb_u_u1518 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1518) = dtb_u_u1490))) dtb_u_u1491) in (let dtb_u_u1493 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1492)) (B_dData_dTuple_dOps.v_firstOf parts)) in (let dtb_u_u1494 = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let dtb_u_u1495 = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces) in (let dtb_u_u1496 = (Driver_dDt_dElabStart.v_depStartOf deps) in (match (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf dtb_u_u1496)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1496)) dtb_u_u1494) dtb_u_u1495) dtb_u_u1493) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1497) -> (let dtb_u_u1499 = (Base_dDiag.C_Check_ErrC (dtb_u_u1497)) in dtb_u_u1499)
  | Base_dDiag.C_Check_OkC (dtb_u_u1501) -> (let dtb_u_u1502 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas dtb_u_u1501)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps)) (Elab_dTypes.v_dtProgDefs dtb_u_u1501)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1501); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1501); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1501); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1501); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1501); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1501).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1501).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1501) } in (let dtb_u_u1503 = ((v_unitOwnersOfModules dtb_u_u1491) ifaces) in (let dtb_u_u1504 = { f_CheckedPackage_checkedProgram = dtb_u_u1501; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1501) } in (let dtb_u_u1512 = ((((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u1503) (B_dData_dTuple_dOps.v_firstOf parts)) dtb_u_u1502) printResult) extraDefLocs) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok) in (let dtb_u_u1514 = (match dtb_u_u1512 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1516) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1516))
  | Base_dDiag.C_Check_OkC (dtb_u_u1517) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1517; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1504 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1514)))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1523 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces = (fun (dtb_u_u1519 : string) (dtb_u_u1520 : string) (dtb_u_u1521 : string) (dtb_u_u1522 : string) (dtb_u_u1528 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1529 : string) (dtb_u_u1530 : bool) (dtb_u_u1531 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1536 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1539 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1536) in (let dtb_u_u1547 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect dtb_u_u1519) dtb_u_u1521) dtb_u_u1522) dtb_u_u1528) (C_CheckTarget_TargetEntry (dtb_u_u1529))) dtb_u_u1531) dtb_u_u1536) in (let dtb_u_u1553 = Obj.obj ((match dtb_u_u1547 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1555) -> (Obj.magic (let dtb_u_u1557 = (Base_dDiag.C_Check_ErrC (dtb_u_u1555)) in (Obj.repr ((fun (dtb_u_u1558 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1557)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1559) -> (let dtb_u_u1560 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1528)) (v_resolvedParts dtb_u_u1559)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1531))) in (((((((((((v_dtSplitPartsOursWith dtb_u_u1519) dtb_u_u1520) dtb_u_u1521) dtb_u_u1522) dtb_u_u1528) dtb_u_u1529) (v_resolvedParts dtb_u_u1559)) dtb_u_u1560) dtb_u_u1531) dtb_u_u1530) B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1561 = (dtb_u_u1553 dtb_u_u1536) in (let dtb_u_u1569 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1536) in (let dtb_u_u1571 = dtb_u_u1561 in dtb_u_u1571))))))))))

# 1523 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1539 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1547 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) ifaces) _u_ueffTok) in (let dtb_u_u1553 = Obj.obj ((match dtb_u_u1547 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1555) -> (Obj.magic (let dtb_u_u1557 = (Base_dDiag.C_Check_ErrC (dtb_u_u1555)) in (Obj.repr ((fun (dtb_u_u1558 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1557)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1559) -> (let dtb_u_u1560 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1559)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in (((((((((((v_dtSplitPartsOursWith nFs) nConsole) nEnv) nProcess) ctx) entry) (v_resolvedParts dtb_u_u1559)) dtb_u_u1560) ifaces) printResult) B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1561 = (dtb_u_u1553 _u_ueffTok) in (let dtb_u_u1569 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1571 = dtb_u_u1561 in dtb_u_u1571)))))))

# 1585 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts = (fun (dtb_u_u1573 : string) (dtb_u_u1574 : string) (dtb_u_u1575 : string) (dtb_u_u1576 : string) (dtb_u_u1582 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1583 : string) (dtb_u_u1584 : bool) -> (Obj.repr ((fun (dtb_u_u1589 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1592 = ((((((v_dtLoadParts_u_udirect dtb_u_u1573) dtb_u_u1575) dtb_u_u1576) dtb_u_u1582) (C_CheckTarget_TargetEntry (dtb_u_u1583))) dtb_u_u1589) in (match dtb_u_u1592 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1593) -> (let dtb_u_u1595 = (Base_dDiag.C_Check_ErrC (dtb_u_u1593)) in dtb_u_u1595)
  | Base_dDiag.C_Check_OkC (dtb_u_u1597) -> (let dtb_u_u1598 = (v_resolvedParts dtb_u_u1597) in (let dtb_u_u1599 = (v_resolvedWarns dtb_u_u1597) in (let dtb_u_u1600 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1598)) in (let dtb_u_u1601 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1600)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1598)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1601) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1602) -> (let dtb_u_u1604 = (Base_dDiag.C_Check_ErrC (dtb_u_u1602)) in dtb_u_u1604)
  | Base_dDiag.C_Check_OkC (dtb_u_u1606) -> (let dtb_u_u1614 = ((((((((((((v_splitGenerate_u_udirect dtb_u_u1573) dtb_u_u1574) dtb_u_u1575) dtb_u_u1576) dtb_u_u1582) ((v_unitOwnersOfModules dtb_u_u1600) B_dData_dList.C_List_Nil)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1598)) dtb_u_u1606) dtb_u_u1584) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u1589) in (let dtb_u_u1616 = (match dtb_u_u1614 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1618) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1618))
  | Base_dDiag.C_Check_OkC (dtb_u_u1619) -> (let dtb_u_u1620 = ((B_dData_dList.v_append dtb_u_u1599) (Elab_dTypes.v_dtProgWarnings dtb_u_u1606)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1619; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1606; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1598); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1598); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1620 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1616))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1585 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) _u_ueffTok -> (let dtb_u_u1592 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (match dtb_u_u1592 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1593) -> (let dtb_u_u1595 = (Base_dDiag.C_Check_ErrC (dtb_u_u1593)) in dtb_u_u1595)
  | Base_dDiag.C_Check_OkC (dtb_u_u1597) -> (let dtb_u_u1598 = (v_resolvedParts dtb_u_u1597) in (let dtb_u_u1599 = (v_resolvedWarns dtb_u_u1597) in (let dtb_u_u1600 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1598)) in (let dtb_u_u1601 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1600)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1598)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1601) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1602) -> (let dtb_u_u1604 = (Base_dDiag.C_Check_ErrC (dtb_u_u1602)) in dtb_u_u1604)
  | Base_dDiag.C_Check_OkC (dtb_u_u1606) -> (let dtb_u_u1614 = ((((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) ((v_unitOwnersOfModules dtb_u_u1600) B_dData_dList.C_List_Nil)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1598)) dtb_u_u1606) printResult) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok) in (let dtb_u_u1616 = (match dtb_u_u1614 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1618) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1618))
  | Base_dDiag.C_Check_OkC (dtb_u_u1619) -> (let dtb_u_u1620 = ((B_dData_dList.v_append dtb_u_u1599) (Elab_dTypes.v_dtProgWarnings dtb_u_u1606)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1619; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1606; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1598); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1598); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1620 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1616))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1615 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarnsPair = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (let checked = (B_dData_dTuple_dOps.v_secondOf p) in (let prog = (checked).f_CheckedPackage_checkedProgram in (let warns = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) (((((Driver_dDt_dWarn.v_unusedWarns ctx) (checked).f_CheckedPackage_checkedModules) (v_instSymsOf prog)) (Elab_dTypes.v_dtProgDatas prog)) (Elab_dTypes.v_dtProgDefs prog))) in { B_dData_dTuple.f_Tuple2_t2_u0 = warns; B_dData_dTuple.f_Tuple2_t2_u1 = { checked with f_CheckedPackage_checkedWarnings = warns } }))))

# 1274 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetIncrementalParts = (fun (dtb_u_u1626 : string) (dtb_u_u1627 : string) (dtb_u_u1628 : string) (dtb_u_u1633 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1634 : t_CheckTarget) (dtb_u_u1635 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1636 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1641 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1644 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1626) dtb_u_u1627) dtb_u_u1628) dtb_u_u1633) dtb_u_u1634) dtb_u_u1635) dtb_u_u1636) dtb_u_u1641) in (let dtb_u_u1646 = (match dtb_u_u1644 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1648) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1648))
  | Base_dDiag.C_Check_OkC (dtb_u_u1649) -> (match ((((v_dtIncrementalChecked dtb_u_u1633) dtb_u_u1649) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1633)) (v_resolvedParts dtb_u_u1649)) dtb_u_u1635)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1633)) (v_resolvedParts dtb_u_u1649)) dtb_u_u1636)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1650) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1650))
  | Base_dDiag.C_Check_OkC (dtb_u_u1651) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair dtb_u_u1633) { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u1651).f_CheckedPackage_checkedWarnings; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1651 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1646))))))

# 1274 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetIncrementalParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1644 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) target) depIfaces) cleanIfaces) _u_ueffTok) in (let dtb_u_u1646 = (match dtb_u_u1644 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1648) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1648))
  | Base_dDiag.C_Check_OkC (dtb_u_u1649) -> (match ((((v_dtIncrementalChecked ctx) dtb_u_u1649) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1649)) depIfaces)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1649)) cleanIfaces)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1650) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1650))
  | Base_dDiag.C_Check_OkC (dtb_u_u1651) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u1651).f_CheckedPackage_checkedWarnings; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1651 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1646)))

# 1626 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarns = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check) -> ((Base_dCommon.v_bind r) (fun (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) p))))))

# 1633 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering = (fun (dtb_u_u1655 : string) (dtb_u_u1656 : string) (dtb_u_u1657 : string) (dtb_u_u1662 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1663 : string) -> (Obj.repr ((fun (dtb_u_u1668 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1671 = ((((((v_dtLoad_u_udirect dtb_u_u1655) dtb_u_u1656) dtb_u_u1657) dtb_u_u1662) dtb_u_u1663) dtb_u_u1668) in (let dtb_u_u1673 = (match dtb_u_u1671 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1675) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1675))
  | Base_dDiag.C_Check_OkC (dtb_u_u1676) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u1676))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1673))))))

# 1633 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1671 = ((((((v_dtLoad_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u1673 = (match dtb_u_u1671 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1675) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1675))
  | Base_dDiag.C_Check_OkC (dtb_u_u1676) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u1676))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1673)))

# 1644 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering = (fun (dtb_u_u1677 : string) (dtb_u_u1678 : string) (dtb_u_u1679 : string) (dtb_u_u1684 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1685 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1690 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1693 = ((((((v_dtLoadParts_u_udirect dtb_u_u1677) dtb_u_u1678) dtb_u_u1679) dtb_u_u1684) (C_CheckTarget_TargetModules (dtb_u_u1685))) dtb_u_u1690) in (let dtb_u_u1695 = (match dtb_u_u1693 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1697) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1697))
  | Base_dDiag.C_Check_OkC (dtb_u_u1698) -> (Elab_dDriver.v_elabProgramErrors (v_dtProjectDecls (v_resolvedParts dtb_u_u1698)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1695))))))

# 1644 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1693 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetModules (names))) _u_ueffTok) in (let dtb_u_u1695 = (match dtb_u_u1693 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1697) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1697))
  | Base_dDiag.C_Check_OkC (dtb_u_u1698) -> (Elab_dDriver.v_elabProgramErrors (v_dtProjectDecls (v_resolvedParts dtb_u_u1698)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1695)))

# 1657 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkDtProgramOf = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((Lowering_dProgram.v_checkProgramCodegenOf datas) defs) globals))

# 155 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkDeclsWithWarns = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "decls-ready") else 0) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (_u : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (_u : int) -> decls))))) with
  | Base_dDiag.C_Check_ErrC (dtb__462) -> (Base_dDiag.C_Check_ErrC (dtb__462))
  | Base_dDiag.C_Check_OkC (dtb__463) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb__463)) (Elab_dTypes.v_dtProgDefs dtb__463)) (Elab_dTypes.v_dtProgGlobals dtb__463)) with
  | Base_dDiag.C_Check_ErrC (dtb__464) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb__464)))
  | Base_dDiag.C_Check_OkC (dtb__465) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append loaderWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings dtb__463)) (((((Driver_dDt_dWarn.v_unusedWarns ctx) modules) (v_instSymsOf dtb__463)) (Elab_dTypes.v_dtProgDatas dtb__463)) (Elab_dTypes.v_dtProgDefs dtb__463)))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 182 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPartsWithProgram = (fun (dtb_u_u1717 : string) (dtb_u_u1718 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u1723 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1724 = Obj.obj (dtb_u_u1718) in (let dtb_u_u1726 = (dtb_u_u1724 dtb_u_u1723) in (let dtb_u_u1728 = (match dtb_u_u1726 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1730) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1730))
  | Base_dDiag.C_Check_OkC (dtb_u_u1731) -> (match dtb_u_u1731 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1732; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1733; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1734 } -> (let dtb_u_u1735 = ((v_sealOpaqueDecls dtb_u_u1734) dtb_u_u1733) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u1736 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u1737 : int) -> dtb_u_u1735))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1738) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1738))
  | Base_dDiag.C_Check_OkC (dtb_u_u1739) -> (let dtb_u_u1740 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u1741 = ((B_dData_dList.v_append dtb_u_u1732) (Elab_dTypes.v_dtProgWarnings dtb_u_u1739)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u1742 : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u1739)) (Elab_dTypes.v_dtProgDefs dtb_u_u1739)) (Elab_dTypes.v_dtProgGlobals dtb_u_u1739)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1743) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u1743)))
  | Base_dDiag.C_Check_OkC (dtb_u_u1744) -> (let dtb_u_u1745 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1741; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1739; f_CheckedPackage_checkedModules = dtb_u_u1734; f_CheckedPackage_checkedEntryDecls = dtb_u_u1733; f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1741 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1728)))))))

# 182 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPartsWithProgram_u_udirect = (fun (_upkg : string) (loaded : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u1724 = Obj.obj (loaded) in (let dtb_u_u1726 = (dtb_u_u1724 _u_ueffTok) in (let dtb_u_u1728 = (match dtb_u_u1726 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1730) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1730))
  | Base_dDiag.C_Check_OkC (dtb_u_u1731) -> (match dtb_u_u1731 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1732; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1733; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1734 } -> (let dtb_u_u1735 = ((v_sealOpaqueDecls dtb_u_u1734) dtb_u_u1733) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u1736 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u1737 : int) -> dtb_u_u1735))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1738) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1738))
  | Base_dDiag.C_Check_OkC (dtb_u_u1739) -> (let dtb_u_u1740 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u1741 = ((B_dData_dList.v_append dtb_u_u1732) (Elab_dTypes.v_dtProgWarnings dtb_u_u1739)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u1742 : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u1739)) (Elab_dTypes.v_dtProgDefs dtb_u_u1739)) (Elab_dTypes.v_dtProgGlobals dtb_u_u1739)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1743) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u1743)))
  | Base_dDiag.C_Check_OkC (dtb_u_u1744) -> (let dtb_u_u1745 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1741; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1739; f_CheckedPackage_checkedModules = dtb_u_u1734; f_CheckedPackage_checkedEntryDecls = dtb_u_u1733; f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1741 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1728))))

# 176 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetParts = (fun (dtb_u_u1746 : string) (dtb_u_u1747 : string) (dtb_u_u1748 : string) (dtb_u_u1753 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1754 : t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u1759 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1762 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1753)) (((((v_dtLoadParts dtb_u_u1746) dtb_u_u1747) dtb_u_u1748) dtb_u_u1753) dtb_u_u1754)) dtb_u_u1759) in (let dtb_u_u1764 = ((v_addUnusedWarns dtb_u_u1753) dtb_u_u1762) in dtb_u_u1764))))))

# 176 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) _u_ueffTok -> (let dtb_u_u1762 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (((((v_dtLoadParts nFs) nEnv) nProcess) ctx) target)) _u_ueffTok) in (let dtb_u_u1764 = ((v_addUnusedWarns ctx) dtb_u_u1762) in dtb_u_u1764)))

# 258 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck = (fun (dtb_u_u1766 : string) (dtb_u_u1767 : string) (dtb_u_u1768 : string) (dtb_u_u1773 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1774 : string) -> (Obj.repr ((fun (dtb_u_u1779 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1782 = ((((((v_dtLoadParts_u_udirect dtb_u_u1766) dtb_u_u1767) dtb_u_u1768) dtb_u_u1773) (C_CheckTarget_TargetEntry (dtb_u_u1774))) dtb_u_u1779) in (let dtb_u_u1784 = (match dtb_u_u1782 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1786) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1786))
  | Base_dDiag.C_Check_OkC (dtb_u_u1787) -> (match dtb_u_u1787 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1788; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1789; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1790 } -> (let dtb_u_u1791 = dtb_u_u1790 in (let dtb_u_u1792 = ((v_sealOpaqueDecls dtb_u_u1790) dtb_u_u1789) in ((((v_checkDeclsWithWarns dtb_u_u1773) dtb_u_u1791) dtb_u_u1788) dtb_u_u1792)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1784))))))

# 258 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1782 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u1784 = (match dtb_u_u1782 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1786) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1786))
  | Base_dDiag.C_Check_OkC (dtb_u_u1787) -> (match dtb_u_u1787 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1788; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1789; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1790 } -> (let dtb_u_u1791 = dtb_u_u1790 in (let dtb_u_u1792 = ((v_sealOpaqueDecls dtb_u_u1790) dtb_u_u1789) in ((((v_checkDeclsWithWarns ctx) dtb_u_u1791) dtb_u_u1788) dtb_u_u1792)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1784)))

# 903 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckOursParts = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (match resolved with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__486; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__487; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__488 } -> (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder dtb__488) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) ours)) dtb__487) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let preparedAux = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces) in (let start = (Driver_dDt_dElabStart.v_depStartOf deps) in ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf start)) (B_dData_dTuple_dOps.v_secondOf start)) termRecords) preparedAux) decls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas prog)) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (((v_checkDtProgramOf allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))))) (fun (_u : int) -> (let warns = ((B_dData_dList.v_append dtb__486) (Elab_dTypes.v_dtProgWarnings prog)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = warns; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = prog; f_CheckedPackage_checkedModules = dtb__488; f_CheckedPackage_checkedEntryDecls = dtb__487; f_CheckedPackage_checkedInherited = (v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = warns } })))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 405 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces = (fun (dtb_u_u1813 : string) (dtb_u_u1814 : string) (dtb_u_u1815 : string) (dtb_u_u1820 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1821 : string) (dtb_u_u1822 : string) (dtb_u_u1823 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u1824 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1823)))) else 0) in (Obj.repr ((fun (dtb_u_u1829 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1832 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1813) dtb_u_u1820) dtb_u_u1821) dtb_u_u1822) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1823)) dtb_u_u1829) in (match dtb_u_u1832 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1833) -> (let dtb_u_u1835 = (Base_dDiag.C_Check_ErrC (dtb_u_u1833)) in dtb_u_u1835)
  | Base_dDiag.C_Check_OkC (dtb_u_u1837) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1820)) dtb_u_u1837) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1838; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1839 } -> (let dtb_u_u1840 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1820)) dtb_u_u1839) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1823)) in (let dtb_u_u1841 = (if ((B_dData_dList.v_length dtb_u_u1840) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1840))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1840) = 0) then (let dtb_u_u1843 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1820)) ((v_preloadKeepOf dtb_u_u1823) dtb_u_u1839)) dtb_u_u1838) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1845) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1845))
  | Base_dDiag.C_Check_OkC (dtb_u_u1846) -> (let dtb_u_u1847 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1820)) (v_resolvedParts dtb_u_u1846)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1823))) in (match ((((v_dtCheckOursParts dtb_u_u1820) dtb_u_u1846) dtb_u_u1847) dtb_u_u1823) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1848) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1848))
  | Base_dDiag.C_Check_OkC (dtb_u_u1849) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1849)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1843) else ((Obj.magic ((((((v_dtCheckSource dtb_u_u1813) dtb_u_u1814) dtb_u_u1815) dtb_u_u1820) dtb_u_u1821) dtb_u_u1822)) dtb_u_u1829))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 405 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1824 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u1832 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u1832 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1833) -> (let dtb_u_u1835 = (Base_dDiag.C_Check_ErrC (dtb_u_u1833)) in dtb_u_u1835)
  | Base_dDiag.C_Check_OkC (dtb_u_u1837) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1837) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1838; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1839 } -> (let dtb_u_u1840 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1839) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ifaces)) in (let dtb_u_u1841 = (if ((B_dData_dList.v_length dtb_u_u1840) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1840))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1840) = 0) then (let dtb_u_u1843 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1839)) dtb_u_u1838) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1845) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1845))
  | Base_dDiag.C_Check_OkC (dtb_u_u1846) -> (let dtb_u_u1847 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1846)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in (match ((((v_dtCheckOursParts ctx) dtb_u_u1846) dtb_u_u1847) ifaces) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1848) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1848))
  | Base_dDiag.C_Check_OkC (dtb_u_u1849) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1849)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1843) else ((Obj.magic ((((((v_dtCheckSource nFs) nEnv) nProcess) ctx) label) source)) _u_ueffTok))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1263 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceChecked = (fun (dtb_u_u1850 : string) (dtb_u_u1851 : string) (dtb_u_u1852 : string) (dtb_u_u1857 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1858 : string) (dtb_u_u1859 : string) -> (Obj.repr ((fun (dtb_u_u1864 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1867 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u1850) dtb_u_u1857) dtb_u_u1858) dtb_u_u1859) dtb_u_u1864) in (match dtb_u_u1867 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1868) -> (let dtb_u_u1870 = (Base_dDiag.C_Check_ErrC (dtb_u_u1868)) in dtb_u_u1870)
  | Base_dDiag.C_Check_OkC (dtb_u_u1872) -> (let dtb_u_u1880 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1864) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1857)) (let dtb_u_u1882 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1857)) dtb_u_u1872) in (Obj.repr ((fun (dtb_u_u1883 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1882)))))) dtb_u_u1864))
  | _ -> failwith "DT: impossible branch"
))))))

# 1263 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceChecked_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1867 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (match dtb_u_u1867 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1868) -> (let dtb_u_u1870 = (Base_dDiag.C_Check_ErrC (dtb_u_u1868)) in dtb_u_u1870)
  | Base_dDiag.C_Check_OkC (dtb_u_u1872) -> (let dtb_u_u1880 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (let dtb_u_u1882 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u1872) in (Obj.repr ((fun (dtb_u_u1883 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1882)))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))

# 296 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckModuleFile = (fun (dtb_u_u1884 : string) (dtb_u_u1885 : string) (dtb_u_u1886 : string) (dtb_u_u1891 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1892 : string) -> (Obj.repr ((fun (dtb_u_u1897 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1900 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1884) dtb_u_u1892) dtb_u_u1897) in (let dtb_u_u1908 = (((((((v_dtCheckSourceChecked_u_udirect dtb_u_u1884) dtb_u_u1885) dtb_u_u1886) dtb_u_u1891) dtb_u_u1892) dtb_u_u1900) dtb_u_u1897) in (let dtb_u_u1910 = (match dtb_u_u1908 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1912) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1912))
  | Base_dDiag.C_Check_OkC (dtb_u_u1913) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1913)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1910)))))))

# 296 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckModuleFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (let dtb_u_u1900 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u1908 = (((((((v_dtCheckSourceChecked_u_udirect nFs) nEnv) nProcess) ctx) path) dtb_u_u1900) _u_ueffTok) in (let dtb_u_u1910 = (match dtb_u_u1908 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1912) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1912))
  | Base_dDiag.C_Check_OkC (dtb_u_u1913) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1913)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1910))))

# 1507 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetWithIfacesParts = (fun (dtb_u_u1914 : string) (dtb_u_u1915 : string) (dtb_u_u1916 : string) (dtb_u_u1921 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1922 : t_CheckTarget) (dtb_u_u1923 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1928 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1931 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect dtb_u_u1914) dtb_u_u1915) dtb_u_u1916) dtb_u_u1921) dtb_u_u1922) dtb_u_u1923) dtb_u_u1928) in (let dtb_u_u1933 = (match dtb_u_u1931 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1935) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1935))
  | Base_dDiag.C_Check_OkC (dtb_u_u1936) -> (let dtb_u_u1937 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1921)) (v_resolvedParts dtb_u_u1936)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1923))) in ((Base_dCommon.v_bind ((((v_dtCheckOursParts dtb_u_u1921) dtb_u_u1936) dtb_u_u1937) dtb_u_u1923)) (fun (dtb_u_u1938 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair dtb_u_u1921) dtb_u_u1938))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1933))))))

# 1507 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetWithIfacesParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1931 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) target) ifaces) _u_ueffTok) in (let dtb_u_u1933 = (match dtb_u_u1931 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1935) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1935))
  | Base_dDiag.C_Check_OkC (dtb_u_u1936) -> (let dtb_u_u1937 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1936)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in ((Base_dCommon.v_bind ((((v_dtCheckOursParts ctx) dtb_u_u1936) dtb_u_u1937) ifaces)) (fun (dtb_u_u1938 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) dtb_u_u1938))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1933)))

# 63 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedProgram = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__515; f_CheckedPackage_checkedModules = dtb__516; f_CheckedPackage_checkedEntryDecls = dtb__517; f_CheckedPackage_checkedInherited = dtb__518; f_CheckedPackage_checkedWarnings = dtb__519 } -> dtb__515
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedModules = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__520; f_CheckedPackage_checkedModules = dtb__521; f_CheckedPackage_checkedEntryDecls = dtb__522; f_CheckedPackage_checkedInherited = dtb__523; f_CheckedPackage_checkedWarnings = dtb__524 } -> dtb__521
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedEntryDecls = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__525; f_CheckedPackage_checkedModules = dtb__526; f_CheckedPackage_checkedEntryDecls = dtb__527; f_CheckedPackage_checkedInherited = dtb__528; f_CheckedPackage_checkedWarnings = dtb__529 } -> dtb__527
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedInherited = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__530; f_CheckedPackage_checkedModules = dtb__531; f_CheckedPackage_checkedEntryDecls = dtb__532; f_CheckedPackage_checkedInherited = dtb__533; f_CheckedPackage_checkedWarnings = dtb__534 } -> dtb__533
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedWarnings = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__535; f_CheckedPackage_checkedModules = dtb__536; f_CheckedPackage_checkedEntryDecls = dtb__537; f_CheckedPackage_checkedInherited = dtb__538; f_CheckedPackage_checkedWarnings = dtb__539 } -> dtb__539
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteKind = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__540; f_PreparedTestEntry_pteOutput = dtb__541; f_PreparedTestEntry_pteParts = dtb__542; f_PreparedTestEntry_pteIfaces = dtb__543; f_PreparedTestEntry_pteChecked = dtb__544 } -> dtb__540
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteOutput = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__545; f_PreparedTestEntry_pteOutput = dtb__546; f_PreparedTestEntry_pteParts = dtb__547; f_PreparedTestEntry_pteIfaces = dtb__548; f_PreparedTestEntry_pteChecked = dtb__549 } -> dtb__546
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteParts = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__550; f_PreparedTestEntry_pteOutput = dtb__551; f_PreparedTestEntry_pteParts = dtb__552; f_PreparedTestEntry_pteIfaces = dtb__553; f_PreparedTestEntry_pteChecked = dtb__554 } -> dtb__552
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteIfaces = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__555; f_PreparedTestEntry_pteOutput = dtb__556; f_PreparedTestEntry_pteParts = dtb__557; f_PreparedTestEntry_pteIfaces = dtb__558; f_PreparedTestEntry_pteChecked = dtb__559 } -> dtb__558
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteChecked = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__560; f_PreparedTestEntry_pteOutput = dtb__561; f_PreparedTestEntry_pteParts = dtb__562; f_PreparedTestEntry_pteIfaces = dtb__563; f_PreparedTestEntry_pteChecked = dtb__564 } -> dtb__564
  | _ -> failwith "DT: impossible branch"
))

# 570 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaId = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__565; f_GenMeta_genMetaName = dtb__566; f_GenMeta_genMetaKind = dtb__567 } -> dtb__565
  | _ -> failwith "DT: impossible branch"
))

# 571 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaName = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__568; f_GenMeta_genMetaName = dtb__569; f_GenMeta_genMetaKind = dtb__570 } -> dtb__569
  | _ -> failwith "DT: impossible branch"
))

# 572 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaKind = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__571; f_GenMeta_genMetaName = dtb__572; f_GenMeta_genMetaKind = dtb__573 } -> dtb__573
  | _ -> failwith "DT: impossible branch"
))

# 982 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheKey = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__574; f_AuxCache_auxCacheDecls = dtb__575; f_AuxCache_auxCacheStart = dtb__576; f_AuxCache_auxCacheDepCps = dtb__577; f_AuxCache_auxCacheCleanCps = dtb__578 } -> dtb__574
  | _ -> failwith "DT: impossible branch"
))

# 983 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheDecls = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__579; f_AuxCache_auxCacheDecls = dtb__580; f_AuxCache_auxCacheStart = dtb__581; f_AuxCache_auxCacheDepCps = dtb__582; f_AuxCache_auxCacheCleanCps = dtb__583 } -> dtb__580
  | _ -> failwith "DT: impossible branch"
))

# 984 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheStart = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__584; f_AuxCache_auxCacheDecls = dtb__585; f_AuxCache_auxCacheStart = dtb__586; f_AuxCache_auxCacheDepCps = dtb__587; f_AuxCache_auxCacheCleanCps = dtb__588 } -> dtb__586
  | _ -> failwith "DT: impossible branch"
))

# 985 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheDepCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__589; f_AuxCache_auxCacheDecls = dtb__590; f_AuxCache_auxCacheStart = dtb__591; f_AuxCache_auxCacheDepCps = dtb__592; f_AuxCache_auxCacheCleanCps = dtb__593 } -> dtb__592
  | _ -> failwith "DT: impossible branch"
))

# 986 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheCleanCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__594; f_AuxCache_auxCacheDecls = dtb__595; f_AuxCache_auxCacheStart = dtb__596; f_AuxCache_auxCacheDepCps = dtb__597; f_AuxCache_auxCacheCleanCps = dtb__598 } -> dtb__598
  | _ -> failwith "DT: impossible branch"
))

# 1023 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartEc = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__599; f_DtIncrSetup_dsStartGlobals = dtb__600; f_DtIncrSetup_dsTermRecords = dtb__601; f_DtIncrSetup_dsPrepared = dtb__602; f_DtIncrSetup_dsDecls = dtb__603; f_DtIncrSetup_dsWarns = dtb__604; f_DtIncrSetup_dsDepCps = dtb__605; f_DtIncrSetup_dsCleanCps = dtb__606; f_DtIncrSetup_dsNext = dtb__607 } -> dtb__599
  | _ -> failwith "DT: impossible branch"
))

# 1024 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartGlobals = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__608; f_DtIncrSetup_dsStartGlobals = dtb__609; f_DtIncrSetup_dsTermRecords = dtb__610; f_DtIncrSetup_dsPrepared = dtb__611; f_DtIncrSetup_dsDecls = dtb__612; f_DtIncrSetup_dsWarns = dtb__613; f_DtIncrSetup_dsDepCps = dtb__614; f_DtIncrSetup_dsCleanCps = dtb__615; f_DtIncrSetup_dsNext = dtb__616 } -> dtb__609
  | _ -> failwith "DT: impossible branch"
))

# 1025 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsTermRecords = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__617; f_DtIncrSetup_dsStartGlobals = dtb__618; f_DtIncrSetup_dsTermRecords = dtb__619; f_DtIncrSetup_dsPrepared = dtb__620; f_DtIncrSetup_dsDecls = dtb__621; f_DtIncrSetup_dsWarns = dtb__622; f_DtIncrSetup_dsDepCps = dtb__623; f_DtIncrSetup_dsCleanCps = dtb__624; f_DtIncrSetup_dsNext = dtb__625 } -> dtb__619
  | _ -> failwith "DT: impossible branch"
))

# 1026 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsPrepared = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__626; f_DtIncrSetup_dsStartGlobals = dtb__627; f_DtIncrSetup_dsTermRecords = dtb__628; f_DtIncrSetup_dsPrepared = dtb__629; f_DtIncrSetup_dsDecls = dtb__630; f_DtIncrSetup_dsWarns = dtb__631; f_DtIncrSetup_dsDepCps = dtb__632; f_DtIncrSetup_dsCleanCps = dtb__633; f_DtIncrSetup_dsNext = dtb__634 } -> dtb__629
  | _ -> failwith "DT: impossible branch"
))

# 1027 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDecls = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__635; f_DtIncrSetup_dsStartGlobals = dtb__636; f_DtIncrSetup_dsTermRecords = dtb__637; f_DtIncrSetup_dsPrepared = dtb__638; f_DtIncrSetup_dsDecls = dtb__639; f_DtIncrSetup_dsWarns = dtb__640; f_DtIncrSetup_dsDepCps = dtb__641; f_DtIncrSetup_dsCleanCps = dtb__642; f_DtIncrSetup_dsNext = dtb__643 } -> dtb__639
  | _ -> failwith "DT: impossible branch"
))

# 1028 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsWarns = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__644; f_DtIncrSetup_dsStartGlobals = dtb__645; f_DtIncrSetup_dsTermRecords = dtb__646; f_DtIncrSetup_dsPrepared = dtb__647; f_DtIncrSetup_dsDecls = dtb__648; f_DtIncrSetup_dsWarns = dtb__649; f_DtIncrSetup_dsDepCps = dtb__650; f_DtIncrSetup_dsCleanCps = dtb__651; f_DtIncrSetup_dsNext = dtb__652 } -> dtb__649
  | _ -> failwith "DT: impossible branch"
))

# 1029 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDepCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__653; f_DtIncrSetup_dsStartGlobals = dtb__654; f_DtIncrSetup_dsTermRecords = dtb__655; f_DtIncrSetup_dsPrepared = dtb__656; f_DtIncrSetup_dsDecls = dtb__657; f_DtIncrSetup_dsWarns = dtb__658; f_DtIncrSetup_dsDepCps = dtb__659; f_DtIncrSetup_dsCleanCps = dtb__660; f_DtIncrSetup_dsNext = dtb__661 } -> dtb__659
  | _ -> failwith "DT: impossible branch"
))

# 1030 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsCleanCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__662; f_DtIncrSetup_dsStartGlobals = dtb__663; f_DtIncrSetup_dsTermRecords = dtb__664; f_DtIncrSetup_dsPrepared = dtb__665; f_DtIncrSetup_dsDecls = dtb__666; f_DtIncrSetup_dsWarns = dtb__667; f_DtIncrSetup_dsDepCps = dtb__668; f_DtIncrSetup_dsCleanCps = dtb__669; f_DtIncrSetup_dsNext = dtb__670 } -> dtb__669
  | _ -> failwith "DT: impossible branch"
))

# 1031 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsNext = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__671; f_DtIncrSetup_dsStartGlobals = dtb__672; f_DtIncrSetup_dsTermRecords = dtb__673; f_DtIncrSetup_dsPrepared = dtb__674; f_DtIncrSetup_dsDecls = dtb__675; f_DtIncrSetup_dsWarns = dtb__676; f_DtIncrSetup_dsDepCps = dtb__677; f_DtIncrSetup_dsCleanCps = dtb__678; f_DtIncrSetup_dsNext = dtb__679 } -> dtb__679
  | _ -> failwith "DT: impossible branch"
))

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

# 638 "Vuna/Compiler/Driver/Dt.vuna"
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

# 646 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_buildPi = (fun (mc0 : Core_dTerm.t_Term B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__54, dtb__55) -> (Core_dTerm.C_Term_TPi ("_", false, Core_dTerm.C_Rig_RigOmega, dtb__54, ((v_buildPi dtb__55) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 625 "Vuna/Compiler/Driver/Dt.vuna"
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

# 660 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findDtDef = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__68, dtb__69) -> (if ((Elab_dTypes.v_dtDefName dtb__68) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__68)) else ((v_findDtDef mc0) dtb__69))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 723 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_pickFreshName = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : int B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__70, dtb__71) -> (let cand = (if (dtb__70 = 0) then mc0 else (String.concat "" [mc0; "_"; (string_of_int dtb__70)])) in (if ((B_dData_dList.v_memName cand) mc1) then (((v_pickFreshName mc0) mc1) dtb__71) else cand))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 720 "Vuna/Compiler/Driver/Dt.vuna"
let v_freshMetaName = (fun (base : string) (taken : string B_dData_dList.t_List) -> (((v_pickFreshName base) taken) (B_dData_dList.C_List__x58__x58_ (0, ((B_dData_dList.v_range 1) 64)))))

# 732 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_substGenMetas = (fun (mc0 : Core_dTerm.t_Term) (mc1 : t_GenMeta B_dData_dList.t_List) (mc2 : int) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__72, dtb__73) -> ((((v_substGenMetas ((((Core_dTerm.v_substMetaVar (dtb__72).f_GenMeta_genMetaId) (dtb__72).f_GenMeta_genMetaName) ((mc2 + 1) - mc3)) mc0)) dtb__73) (mc2 + 1)) mc3)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 737 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_wrapGenMetas = (fun (mc0 : t_GenMeta B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__74, dtb__75) -> (Core_dTerm.C_Term_TPi ((dtb__74).f_GenMeta_genMetaName, true, Core_dTerm.C_Rig_RigOmega, (dtb__74).f_GenMeta_genMetaKind, ((v_wrapGenMetas dtb__75) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 744 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_kindArrows = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__76, dtb__77) -> (Core_dTerm.C_Term_TPi ("_", false, Core_dTerm.C_Rig_RigOmega, (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)), (v_kindArrows dtb__77)))
  | B_dData_dList.C_List_Nil -> (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero))
  | _ -> failwith "DT: impossible branch"
))

# 741 "Vuna/Compiler/Driver/Dt.vuna"
let v_kindOfArity = (fun (k : int) -> (v_kindArrows ((B_dData_dList.v_range 0) k)))

# 749 "Vuna/Compiler/Driver/Dt.vuna"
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
# 765 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfMaybe = (fun (mc0 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__103) -> (v_metaIdsOf dtb__103)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 769 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfArgs = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__104, dtb__105) -> (match dtb__104 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__106; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__107 } -> ((B_dData_dList.v_append (v_metaIdsOf dtb__106)) (v_metaIdsOfArgs dtb__105))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 773 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfAlt = (fun (mc0 : Core_dTerm.t_CaseAlt) -> (match mc0 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__108; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__109; Core_dTerm.f_CaseAlt_caseAltBody = dtb__110 } -> (v_metaIdsOf dtb__110)
  | _ -> failwith "DT: impossible branch"
))

# 776 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_dedupInts = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__111, dtb__112) -> (if ((Elab_dMeta.v_memMetaId dtb__111) dtb__112) then (v_dedupInts dtb__112) else (B_dData_dList.C_List__x58__x58_ (dtb__111, (v_dedupInts dtb__112))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 813 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_headIsMeta = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TMeta (dtb__113) -> (mc0 = dtb__113)
  | Core_dTerm.C_Term_TApp (dtb__114, dtb__115, dtb__116) -> ((v_headIsMeta mc0) dtb__114)
  | _ -> false
))

# 818 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_spineLen = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__117, dtb__118, dtb__119) -> (1 + (v_spineLen dtb__117))
  | _ -> 0
))

# 810 "Vuna/Compiler/Driver/Dt.vuna"
let v_applyArity = (fun (m : int) (t : Core_dTerm.t_Term) -> (if ((v_headIsMeta m) t) then (v_spineLen t) else 0))

# 822 "Vuna/Compiler/Driver/Dt.vuna"
let v_imax = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 781 "Vuna/Compiler/Driver/Dt.vuna"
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
# 798 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityMaybe = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__144) -> ((v_maxMetaArity mc0) dtb__144)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))
# 802 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityArgs = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__145, dtb__146) -> (match dtb__145 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__147; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__148 } -> ((v_imax ((v_maxMetaArity mc0) dtb__147)) ((v_maxMetaArityArgs mc0) dtb__146))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 806 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityAlts = (fun (mc0 : int) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__149, dtb__150) -> ((v_imax ((v_maxMetaArity mc0) (Core_dTerm.v_caseAltBody dtb__149))) ((v_maxMetaArityAlts mc0) dtb__150))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 712 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_buildGenMetas = (fun (mc0 : int B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : int) (mc3 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__151, dtb__152) -> (let name = ((v_freshMetaName ("t" ^ (string_of_int mc2))) mc1) in (let kind = (v_kindOfArity ((v_maxMetaArity dtb__151) mc3)) in (B_dData_dList.C_List__x58__x58_ ({ f_GenMeta_genMetaId = dtb__151; f_GenMeta_genMetaName = name; f_GenMeta_genMetaKind = kind }, ((((v_buildGenMetas dtb__152) (B_dData_dList.C_List__x58__x58_ (name, mc1))) (mc2 + 1)) mc3)))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 825 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_listLen = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__153, dtb__154) -> (1 + (v_listLen dtb__154))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 617 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findArity = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__155, dtb__156) -> (match dtb__155 with
  | Frontend_dAst.C_Decl_DFun (dtb__157, dtb__158, dtb__159, dtb__160) -> (if (dtb__157 = mc0) then (B_dData_dMaybe.C_Maybe_Just ((v_listLen dtb__158))) else ((v_findArity mc0) dtb__156))
  | _ -> ((v_findArity mc0) dtb__156)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 609 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_aritiesOf = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__161, dtb__162) -> (match ((v_findArity dtb__161) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err (String.concat "" ["\232\135\170\229\138\168\231\173\190\229\144\141\239\188\154\230\137\190\228\184\141\229\136\176\229\174\154\228\185\137 "; dtb__161; "\239\188\136\233\156\128\232\166\129 DFun\239\188\137"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__163) -> ((Base_dCommon.v_bind ((v_aritiesOf dtb__162) mc1)) (fun (more : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__161; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__163 }, more))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 696 "Vuna/Compiler/Driver/Dt.vuna"
let v_generalizeSignature = (fun (ty : Core_dTerm.t_Term) (taken : string B_dData_dList.t_List) -> (let metas = (v_dedupInts (v_metaIdsOf ty)) in (if ((B_dData_dList.v_length metas) = 0) then (Base_dDiag.C_Check_OkC ((Core_dTerm.v_showTypeSig ty))) else (if ((B_dData_dList.v_length metas) > 8) then (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\231\154\132\231\177\187\229\158\139\229\143\130\230\149\176\232\182\133\232\191\135 8 \228\184\170\239\188\140\232\175\183\229\133\136\229\134\153\231\177\187\229\158\139\231\173\190\229\144\141") else (let entries = ((((v_buildGenMetas metas) taken) 0) ty) in (let total = (v_listLen entries) in (let body = ((((v_substGenMetas ty) entries) 0) total) in (let sigText = (Core_dTerm.v_showTypeSig ((v_wrapGenMetas entries) body)) in (if ((B_dData_dString.v_contains "?") sigText) then (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\231\154\132\231\187\147\230\158\156\228\187\141\229\144\171\230\156\170\232\167\163\229\133\131\229\143\152\233\135\143\239\188\140\232\175\183\229\133\136\229\134\153\231\177\187\229\158\139\231\173\190\229\144\141") else (Base_dDiag.C_Check_OkC (sigText)))))))))))

# 650 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_inferEachType = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Elab_dTypes.t_DtProgram) (mc2 : Elab_dTypes.t_Ec) (mc3 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__164, dtb__165) -> (match ((v_findDtDef dtb__164) (Elab_dTypes.v_dtProgDefs mc1)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err ("\232\135\170\229\138\168\231\173\190\229\144\141\239\188\154\231\178\190\229\140\150\231\187\147\230\158\156\233\135\140\230\137\190\228\184\141\229\136\176\229\174\154\228\185\137 " ^ dtb__164))
  | B_dData_dMaybe.C_Maybe_Just (dtb__166) -> ((Base_dCommon.v_bind ((v_generalizeSignature (((Elab_dMeta.v_zonkTerm mc2) 0) (Elab_dTypes.v_dtDefType dtb__166))) mc3)) (fun (sigText : string) -> ((Base_dCommon.v_bind ((((v_inferEachType dtb__165) mc1) mc2) mc3)) (fun (more : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__164; B_dData_dTuple.f_Tuple2_t2_u1 = sigText }, more))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 858 "Vuna/Compiler/Driver/Dt.vuna"
let v_replExprName = "vuna_repl_expr"

# 862 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitReplExpr = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let nd_uscrut1 = (B_dData_dList.v_reverse decls) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__167, dtb__168) -> (match dtb__167 with
  | Frontend_dAst.C_Decl_DFun (dtb__169, dtb__170, dtb__171, dtb__172) -> (if (dtb__169 = v_replExprName) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse dtb__168); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__171 })) else (Base_dDiag.v_icInternal "REPL expression definition is not last"))
  | _ -> (Base_dDiag.v_icInternal "REPL expression was not parsed as a definition")
)
  | _ -> (Base_dDiag.v_icInternal "REPL expression was not parsed as a definition")
)))

# 882 "Vuna/Compiler/Driver/Dt.vuna"
let v_cachedNamesOne = (fun (cp : Driver_dCache.t_CachedProgram) -> ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) (Driver_dCache.v_cachedDatas cp))) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_map Elab_dTypes.v_dtCtorName) (Elab_dTypes.v_dtDataCtors d)))) (Driver_dCache.v_cachedDatas cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Driver_dCache.v_cachedDefs cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (Driver_dCache.v_cachedGlobals cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Driver_dCache.v_cachedInsts cp))) ((B_dData_dList.v_map Elab_dTypes.v_dtClassName) (Driver_dCache.v_cachedClasses cp))))))))

# 879 "Vuna/Compiler/Driver/Dt.vuna"
let v_cachedNamesOf = (fun (progs : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap v_cachedNamesOne) progs))

# 889 "Vuna/Compiler/Driver/Dt.vuna"
let v_resolvedParts = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__173; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__174; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__175 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__174; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__175 }
  | _ -> failwith "DT: impossible branch"
))

# 665 "Vuna/Compiler/Driver/Dt.vuna"
let v_loadReplDecls = (fun (dtb_u_u353 : string) (dtb_u_u354 : string) (dtb_u_u355 : string) (dtb_u_u360 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u361 : string) -> (Obj.repr ((fun (dtb_u_u366 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u369 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect dtb_u_u353) dtb_u_u360) "<repl>") dtb_u_u361) dtb_u_u366) in (let dtb_u_u371 = (match dtb_u_u369 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u373) -> (Base_dDiag.C_Check_ErrC (dtb_u_u373))
  | Base_dDiag.C_Check_OkC (dtb_u_u374) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u360)) dtb_u_u374) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u375) -> (Base_dDiag.C_Check_ErrC (dtb_u_u375))
  | Base_dDiag.C_Check_OkC (dtb_u_u376) -> (Base_dDiag.C_Check_OkC ((v_dtProjectDecls (v_resolvedParts dtb_u_u376))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u371))))))

# 665 "Vuna/Compiler/Driver/Dt.vuna"
let v_loadReplDecls_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (source : string) _u_ueffTok -> (let dtb_u_u369 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect nFs) ctx) "<repl>") source) _u_ueffTok) in (let dtb_u_u371 = (match dtb_u_u369 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u373) -> (Base_dDiag.C_Check_ErrC (dtb_u_u373))
  | Base_dDiag.C_Check_OkC (dtb_u_u374) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u374) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u375) -> (Base_dDiag.C_Check_ErrC (dtb_u_u375))
  | Base_dDiag.C_Check_OkC (dtb_u_u376) -> (Base_dDiag.C_Check_OkC ((v_dtProjectDecls (v_resolvedParts dtb_u_u376))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u371)))

# 576 "Vuna/Compiler/Driver/Dt.vuna"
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

# 576 "Vuna/Compiler/Driver/Dt.vuna"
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

# 679 "Vuna/Compiler/Driver/Dt.vuna"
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

# 679 "Vuna/Compiler/Driver/Dt.vuna"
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

# 830 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSource = (fun (dtb_u_u461 : string) (dtb_u_u462 : string) (dtb_u_u463 : string) (dtb_u_u468 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u469 : string) (dtb_u_u470 : string) -> (Obj.repr ((fun (dtb_u_u475 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u478 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u461) dtb_u_u468) dtb_u_u469) dtb_u_u470) dtb_u_u475) in (let dtb_u_u480 = (match dtb_u_u478 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u482) -> (Base_dDiag.C_Check_ErrC (dtb_u_u482))
  | Base_dDiag.C_Check_OkC (dtb_u_u483) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u468)) dtb_u_u483) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u484) -> (Base_dDiag.C_Check_ErrC (dtb_u_u484))
  | Base_dDiag.C_Check_OkC (dtb_u_u485) -> (Elab_dDriver.v_goalsOfProgram (v_dtProjectDecls (v_resolvedParts dtb_u_u485)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u480))))))

# 830 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u478 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u480 = (match dtb_u_u478 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u482) -> (Base_dDiag.C_Check_ErrC (dtb_u_u482))
  | Base_dDiag.C_Check_OkC (dtb_u_u483) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u483) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u484) -> (Base_dDiag.C_Check_ErrC (dtb_u_u484))
  | Base_dDiag.C_Check_OkC (dtb_u_u485) -> (Elab_dDriver.v_goalsOfProgram (v_dtProjectDecls (v_resolvedParts dtb_u_u485)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u480)))

# 844 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceTolerant = (fun (dtb_u_u486 : string) (dtb_u_u487 : string) (dtb_u_u488 : string) (dtb_u_u493 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u494 : string) (dtb_u_u495 : string) -> (Obj.repr ((fun (dtb_u_u500 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u503 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u486) dtb_u_u493) dtb_u_u494) dtb_u_u495) dtb_u_u500) in (let dtb_u_u505 = (match dtb_u_u503 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u507) -> (Base_dDiag.C_Check_ErrC (dtb_u_u507))
  | Base_dDiag.C_Check_OkC (dtb_u_u508) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u493)) dtb_u_u508) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u509) -> (Base_dDiag.C_Check_ErrC (dtb_u_u509))
  | Base_dDiag.C_Check_OkC (dtb_u_u510) -> (Elab_dDriver.v_goalsOfProgramTolerant (v_dtProjectDecls (v_resolvedParts dtb_u_u510)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u505))))))

# 844 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceTolerant_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u503 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u505 = (match dtb_u_u503 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u507) -> (Base_dDiag.C_Check_ErrC (dtb_u_u507))
  | Base_dDiag.C_Check_OkC (dtb_u_u508) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u508) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u509) -> (Base_dDiag.C_Check_ErrC (dtb_u_u509))
  | Base_dDiag.C_Check_OkC (dtb_u_u510) -> (Elab_dDriver.v_goalsOfProgramTolerant (v_dtProjectDecls (v_resolvedParts dtb_u_u510)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u505)))

# 893 "Vuna/Compiler/Driver/Dt.vuna"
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

# 897 "Vuna/Compiler/Driver/Dt.vuna"
let v_resolvedDecls = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__233; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__234; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__235 } -> dtb__234
  | _ -> failwith "DT: impossible branch"
))

# 901 "Vuna/Compiler/Driver/Dt.vuna"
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

# 968 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabFullWithPrepared = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (termRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Elab_dRecords.v_prepareDeclsWithRecords termRecords) ((Elab_dDriver.v_maybeAddHasFieldInstances startGlobals) decls))) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__265; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__266 } -> ((Base_dCommon.v_bind (Elab_dDerive.v_expandDerivings dtb__266)) (fun (ds2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((((Elab_dDriver.v_elabProgramGoWithAux startEc) startGlobals) dtb__265) (Driver_dOwner.v_terminationContext preparedAux)) ds2)))
  | _ -> failwith "DT: impossible branch"
))))

# 990 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxKeyOne = (fun (m : Driver_dIface.t_ModuleState) -> (String.concat "" [(Driver_dIface.v_msNameOf m); ":"; (Driver_dIface.v_msIfaceHashOf m)]))

# 993 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtAuxKey = (fun (pkg : string) (deps : Driver_dIface.t_ModuleState B_dData_dList.t_List) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (string_of_int (Driver_dIface.v_hashTextStrong (String.concat "" ["aux|"; pkg; "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) deps)); "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) clean))]))))

# 998 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtAuxOfCache = (fun (mc0 : string) (mc1 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__267) -> (if ((dtb__267).f_AuxCache_auxCacheKey = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__267)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 435 "Vuna/Compiler/Driver/Dt.vuna"
let v_replCheckPartsAux = (fun (start : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (pkgName : string) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let oursOnly = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let ownDecls = ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) oursOnly) in (let sourceDecls = ((B_dData_dList.v_append ownDecls) (B_dData_dTuple_dOps.v_firstOf parts)) in (let key = (((v_dtAuxKey pkgName) ifaces) B_dData_dList.C_List_Nil) in (let cacheable = ((B_dData_dList.v_length ifaces) > 0) in (let cachedDecls = (if cacheable then ((v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let prepared = (match cachedDecls with
  | B_dData_dMaybe.C_Maybe_Just (dtb__268) -> (Base_dDiag.C_Check_OkC ((dtb__268).f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces)))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (v_splitReplExpr sourceDecls)) (fun (p : (Frontend_dAst.t_Decl B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf start)) (B_dData_dTuple_dOps.v_secondOf start)) termRecords) preparedAux) (B_dData_dTuple_dOps.v_firstOf p))) (fun (prog : Elab_dTypes.t_DtProgram) -> (let depDatas = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps) in (let depDefs = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps) in (let depGlobals = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) deps) in (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append depDatas) (Elab_dTypes.v_dtProgDatas prog)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append depDefs) (Elab_dTypes.v_dtProgDefs prog)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append depGlobals) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = assembled; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) }; B_dData_dTuple.f_Tuple2_t2_u1 = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ f_AuxCache_auxCacheKey = key; f_AuxCache_auxCacheDecls = preparedAux; f_AuxCache_auxCacheStart = { B_dData_dTuple.f_Tuple2_t2_u0 = Elab_dTypes.v_ecEmpty; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }; f_AuxCache_auxCacheDepCps = B_dData_dList.C_List_Nil; f_AuxCache_auxCacheCleanCps = B_dData_dList.C_List_Nil })) else B_dData_dMaybe.C_Maybe_Nothing) }))))))))))))))))))))))

# 1003 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedOfCore = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__269; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__270; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__271 } -> dtb__270
  | _ -> failwith "DT: impossible branch"
))

# 1035 "Vuna/Compiler/Driver/Dt.vuna"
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

# 1102 "Vuna/Compiler/Driver/Dt.vuna"
let v_incrementalUnusedWarns = (fun (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc4 : string B_dData_dMaybe.t_Maybe) (mc5 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__276) -> ((B_dData_dList.v_filter (fun (d : Base_dDiag.t_Diagnostic) -> ((Base_dDiag.v_diagFileOf d) = dtb__276))) (((((Driver_dDt_dWarn.v_unusedWarns mc0) mc1) mc2) mc3) mc5))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1108 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsIncrementalCore = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.setup") (fun (_u : int) -> (((((v_dtIncrementalSetup ctx) resolved) depIfaces) cleanIfaces) cache)))) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.elab") (fun (_u : int) -> ((((Elab_dDriver.v_elabGoalsWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsDecls)))) (fun (gs : Elab_dDriver.t_DtGoalInfo B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = gs; B_dData_dTuple.f_Tuple2_t2_u1 = (s).f_DtIncrSetup_dsNext })))))))

# 1165 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckScoped = (fun (allDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (((Lowering_dProgram.v_checkProgramCodegenOf allDatas) defs) globals))))

# 1121 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFinishPackageScoped = (fun (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (next : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) cleanCps)) (Elab_dTypes.v_dtProgDefs prog))); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) cleanCps)) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (let checked = { f_CheckedPackage_checkedProgram = assembled; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf depCps); f_CheckedPackage_checkedWarnings = warns } in (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in ((Base_dCommon.v_bind (((v_dtCheckScoped allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just (checked)); B_dData_dTuple.f_Tuple2_t2_u1 = next })))))))))

# 1147 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFinishScoped = (fun (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in (let newDefs = (Elab_dTypes.v_dtProgDefs prog) in ((Base_dCommon.v_bind (((v_dtCheckScoped allDatas) newDefs) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = cache })))))))

# 1086 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalCheckedCore = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind (((((v_dtIncrementalSetup ctx) resolved) depIfaces) cleanIfaces) cache)) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsPrepared) (s).f_DtIncrSetup_dsDecls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let warns = ((B_dData_dList.v_append (s).f_DtIncrSetup_dsWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings prog)) ((((((v_incrementalUnusedWarns ctx) (v_resolvedModules resolved)) (v_instSymsOf prog)) (Elab_dTypes.v_dtProgDatas prog)) unusedFile) (Elab_dTypes.v_dtProgDefs prog)))) in ((Base_dCommon.v_bind (if needPackage then ((((((v_dtFinishPackageScoped (s).f_DtIncrSetup_dsWarns) (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (v_resolvedParts resolved)) (s).f_DtIncrSetup_dsNext) else ((((v_dtFinishScoped (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (s).f_DtIncrSetup_dsNext))) (fun (r : (t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = warns; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf r); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf r) }))))))))))

# 1006 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalChecked = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((((v_dtIncrementalCheckedCore ctx) resolved) depIfaces) cleanIfaces) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing)) (fun (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3) -> (match (v_checkedOfCore r) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__277) -> (Base_dDiag.C_Check_OkC (dtb__277))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "incremental check produced no package")
  | _ -> failwith "DT: impossible branch"
))))

# 1294 "Vuna/Compiler/Driver/Dt.vuna"
let v_findModuleNameField = (fun (i : Frontend_dAst.t_Import) -> (i).Frontend_dAst.f_Import_importName)

# 1299 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findModuleIface = (fun (mc0 : string) (mc1 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__278, dtb__279) -> (if ((Driver_dIface.v_msNameOf dtb__278) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__278)) else ((v_findModuleIface mc0) dtb__279))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1304 "Vuna/Compiler/Driver/Dt.vuna"
let v_ownersOfModule = (fun (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (m : Loader_dModules.t_Module) -> (match ((v_findModuleIface (Loader_dModules.v_moduleNameOf m)) ifaces) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__280) -> ((Driver_dOwner.v_unitOwnersOfCached (Loader_dModules.v_moduleNameOf m)) (Driver_dIface.v_msCachedOf dtb__280))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Driver_dOwner.v_unitOwnersOfDecls (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleDeclsOf m))
  | _ -> failwith "DT: impossible branch"
))

# 1310 "Vuna/Compiler/Driver/Dt.vuna"
let v_unitOwnersOfModules = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> ((B_dData_dList.v_map (v_ownersOfModule ifaces)) modules))

# 1315 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> (let roots = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) in (let cdir = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in (((((((Driver_dSplitGen.v_generateDtSplitProgram moduleParts) entryDecls) prog) printResult) roots) cdir) extraDefLocs)))))

# 1315 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u811 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) in (let dtb_u_u812 = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let dtb_u_u813 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in ((Obj.magic (((((((Driver_dSplitGen.v_generateDtSplitProgram moduleParts) entryDecls) prog) printResult) dtb_u_u811) dtb_u_u812) extraDefLocs)) _u_ueffTok)))))

# 1323 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental = (fun (dtb_u_u814 : string) (dtb_u_u815 : string) (dtb_u_u816 : string) (dtb_u_u817 : string) (dtb_u_u823 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u824 : string) (dtb_u_u825 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (dtb_u_u826 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u827 : t_CheckedPackage) (dtb_u_u828 : bool) (dtb_u_u829 : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> (let dtb_u_u830 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u825)) in (let dtb_u_u831 = ((v_unitOwnersOfModules dtb_u_u830) dtb_u_u826) in (Obj.repr ((fun (dtb_u_u836 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u839 = (((((((((((v_splitGenerate_u_udirect dtb_u_u814) dtb_u_u815) dtb_u_u816) dtb_u_u817) dtb_u_u823) dtb_u_u831) (B_dData_dTuple_dOps.v_firstOf dtb_u_u825)) (dtb_u_u827).f_CheckedPackage_checkedProgram) dtb_u_u828) dtb_u_u829) dtb_u_u836) in (let dtb_u_u841 = (match dtb_u_u839 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u843) -> (Base_dDiag.C_Check_ErrC (dtb_u_u843))
  | Base_dDiag.C_Check_OkC (dtb_u_u844) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u844; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u827 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u841))))))))

# 1323 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (_uentry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (checked : t_CheckedPackage) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u830 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let dtb_u_u831 = ((v_unitOwnersOfModules dtb_u_u830) ifaces) in (let dtb_u_u839 = (((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u831) (B_dData_dTuple_dOps.v_firstOf parts)) (checked).f_CheckedPackage_checkedProgram) printResult) extraDefLocs) _u_ueffTok) in (let dtb_u_u841 = (match dtb_u_u839 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u843) -> (Base_dDiag.C_Check_ErrC (dtb_u_u843))
  | Base_dDiag.C_Check_OkC (dtb_u_u844) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u844; B_dData_dTuple.f_Tuple2_t2_u1 = checked }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u841)))))

# 1339 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPrepared = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (pte : t_PreparedTestEntry) -> (((((((((((v_dtGenerateIncremental nFs) nConsole) nEnv) nProcess) ctx) entry) (pte).f_PreparedTestEntry_pteParts) (pte).f_PreparedTestEntry_pteIfaces) (pte).f_PreparedTestEntry_pteChecked) false) B_dData_dList.C_List_Nil))

# 1339 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPrepared_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (pte : t_PreparedTestEntry) _u_ueffTok -> ((Obj.magic (((((((((((v_dtGenerateIncremental nFs) nConsole) nEnv) nProcess) ctx) entry) (pte).f_PreparedTestEntry_pteParts) (pte).f_PreparedTestEntry_pteIfaces) (pte).f_PreparedTestEntry_pteChecked) false) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 1366 "Vuna/Compiler/Driver/Dt.vuna"
let v_importsOfModuleNames = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append (m).Loader_dModules.f_Module_moduleImportsOf) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 1375 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_importsEdgeCount = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__285, dtb__286) -> ((B_dData_dList.v_length (v_importsOfModuleNames dtb__285)) + (v_importsEdgeCount dtb__286))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1372 "Vuna/Compiler/Driver/Dt.vuna"
let v_closureFuel = (fun (mods : Loader_dModules.t_Module B_dData_dList.t_List) (starts : string B_dData_dList.t_List) -> ((((B_dData_dList.v_length starts) + (B_dData_dList.v_length mods)) + (v_importsEdgeCount mods)) + 1))

# 1379 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_closureGo = (fun (mc0 : int) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__287, dtb__288) -> (if (mc0 <= 0) then mc2 else (if ((B_dData_dList.v_memName dtb__287) mc2) then ((((v_closureGo mc0) mc1) mc2) dtb__288) else (match ((Loader_dModules.v_findModule mc1) dtb__287) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__287, mc2))) dtb__288)
  | B_dData_dMaybe.C_Maybe_Just (dtb__289) -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__287, mc2))) ((B_dData_dList.v_append dtb__288) (v_importsOfModuleNames dtb__289)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1391 "Vuna/Compiler/Driver/Dt.vuna"
let v_filterProjectToImports = (fun (mc0 : string) (mc1 : Loader_dModules.t_Project) -> (match mc1 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__290; Loader_dModules.f_Project_projectEntryImports = dtb__291; Loader_dModules.f_Project_projectImplicitImports = dtb__292; Loader_dModules.f_Project_projectModules = dtb__293; Loader_dModules.f_Project_projectEntryPkg = dtb__294; Loader_dModules.f_Project_projectEntryFixities = dtb__295; Loader_dModules.f_Project_projectEntryName = dtb__296; Loader_dModules.f_Project_projectEntryModule = dtb__297; Loader_dModules.f_Project_projectEntryFacts = dtb__298 } -> (let entryStarts = ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append dtb__291) dtb__292)) in (let ownNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = mc0))) dtb__293)) in (let starts = ((B_dData_dList.v_append entryStarts) ownNames) in (let closed = ((((v_closureGo ((v_closureFuel dtb__293) starts)) dtb__293) B_dData_dList.C_List_Nil) starts) in (let kept = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) closed))) dtb__293) in { B_dData_dTuple.f_Tuple2_t2_u0 = { Loader_dModules.f_Project_projectEntryDecls = dtb__290; Loader_dModules.f_Project_projectEntryImports = dtb__291; Loader_dModules.f_Project_projectImplicitImports = dtb__292; Loader_dModules.f_Project_projectModules = kept; Loader_dModules.f_Project_projectEntryPkg = dtb__294; Loader_dModules.f_Project_projectEntryFixities = dtb__295; Loader_dModules.f_Project_projectEntryName = dtb__296; Loader_dModules.f_Project_projectEntryModule = dtb__297; Loader_dModules.f_Project_projectEntryFacts = dtb__298 }; B_dData_dTuple.f_Tuple2_t2_u1 = kept })))))
  | _ -> failwith "DT: impossible branch"
))

# 1401 "Vuna/Compiler/Driver/Dt.vuna"
let v_preloadKeepOf = (fun (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (mods : Loader_dModules.t_Module B_dData_dList.t_List) -> ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) mods)))) ifaces)))

# 945 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsIncremental = (fun (dtb_u_u891 : string) (dtb_u_u892 : string) (dtb_u_u893 : string) (dtb_u_u898 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u899 : t_CheckTarget) (dtb_u_u900 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u901 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u902 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u900)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u901))) in (let dtb_u_u903 = ((B_dData_dList.v_append dtb_u_u900) dtb_u_u901) in (Obj.repr ((fun (dtb_u_u908 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u911 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u908) in (let dtb_u_u917 = Obj.obj ((match dtb_u_u899 with
  | C_CheckTarget_TargetEntry (dtb_u_u919) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded dtb_u_u891) dtb_u_u898) dtb_u_u919) dtb_u_u902)
  | C_CheckTarget_TargetModules (dtb_u_u920) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded dtb_u_u891) dtb_u_u898) dtb_u_u920) dtb_u_u902)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u921 = (dtb_u_u917 dtb_u_u908) in (match dtb_u_u921 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u922) -> (let dtb_u_u924 = (Base_dDiag.C_Check_ErrC (dtb_u_u922)) in dtb_u_u924)
  | Base_dDiag.C_Check_OkC (dtb_u_u926) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u898)) dtb_u_u926) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u927; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u928 } -> (let dtb_u_u936 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u908) in (let dtb_u_u938 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u898)) ((v_preloadKeepOf dtb_u_u903) dtb_u_u928)) dtb_u_u927) in dtb_u_u938))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 945 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u902 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u903 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u911 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u917 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u919) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded nFs) ctx) dtb_u_u919) dtb_u_u902)
  | C_CheckTarget_TargetModules (dtb_u_u920) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded nFs) ctx) dtb_u_u920) dtb_u_u902)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u921 = (dtb_u_u917 _u_ueffTok) in (match dtb_u_u921 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u922) -> (let dtb_u_u924 = (Base_dDiag.C_Check_ErrC (dtb_u_u922)) in dtb_u_u924)
  | Base_dDiag.C_Check_OkC (dtb_u_u926) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u926) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u927; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u928 } -> (let dtb_u_u936 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u938 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u903) dtb_u_u928)) dtb_u_u927) in dtb_u_u938))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1405 "Vuna/Compiler/Driver/Dt.vuna"
let v_materializedDeps = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let depNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) <> pkg))) (B_dData_dTuple_dOps.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) depNames))) ifaces)))

# 479 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux = (fun (dtb_u_u946 : string) (dtb_u_u947 : string) (dtb_u_u948 : string) (dtb_u_u949 : string) (dtb_u_u950 : string) (dtb_u_u957 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u958 : string) (dtb_u_u959 : string) (dtb_u_u960 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u961 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u962 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u960)))) else 0) in (let dtb_u_u963 = (String.concat "" [dtb_u_u958; "\n"; v_replExprName; " = "; dtb_u_u959; "\n"]) in (Obj.repr ((fun (dtb_u_u968 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u971 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect dtb_u_u946) dtb_u_u957) "<repl>") dtb_u_u963) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u960)) dtb_u_u968) in (match dtb_u_u971 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u972) -> (let dtb_u_u974 = (Base_dDiag.C_Check_ErrC (dtb_u_u972)) in dtb_u_u974)
  | Base_dDiag.C_Check_OkC (dtb_u_u976) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u957)) dtb_u_u976) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u977; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u978 } -> (let dtb_u_u979 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u957)) dtb_u_u978) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u960)) in (let dtb_u_u980 = (if ((B_dData_dList.v_length dtb_u_u979) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u979))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u979) = 0) then (let dtb_u_u982 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u957)) ((v_preloadKeepOf dtb_u_u960) dtb_u_u978)) dtb_u_u977) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u984) -> (Base_dDiag.C_Check_ErrC (dtb_u_u984))
  | Base_dDiag.C_Check_OkC (dtb_u_u985) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u957)) (v_resolvedParts dtb_u_u985)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u960))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u986) -> (Base_dDiag.C_Check_ErrC (dtb_u_u986))
  | Base_dDiag.C_Check_OkC (dtb_u_u987) -> ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u987)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u957)) dtb_u_u987) (v_resolvedParts dtb_u_u985)) dtb_u_u960) dtb_u_u961)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u982) else (let dtb_u_u995 = (((((((v_replProgramFull_u_udirect dtb_u_u946) dtb_u_u947) dtb_u_u948) dtb_u_u957) dtb_u_u958) dtb_u_u959) dtb_u_u968) in (let dtb_u_u997 = (match dtb_u_u995 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u999) -> (Base_dDiag.C_Check_ErrC (dtb_u_u999))
  | Base_dDiag.C_Check_OkC (dtb_u_u1000) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1000; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u961 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u997)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))

# 479 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u962 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u963 = (String.concat "" [program; "\n"; v_replExprName; " = "; exprSource; "\n"]) in (let dtb_u_u971 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) "<repl>") dtb_u_u963) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u971 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u972) -> (let dtb_u_u974 = (Base_dDiag.C_Check_ErrC (dtb_u_u972)) in dtb_u_u974)
  | Base_dDiag.C_Check_OkC (dtb_u_u976) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u976) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u977; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u978 } -> (let dtb_u_u979 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u978) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ifaces)) in (let dtb_u_u980 = (if ((B_dData_dList.v_length dtb_u_u979) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u979))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u979) = 0) then (let dtb_u_u982 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u978)) dtb_u_u977) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u984) -> (Base_dDiag.C_Check_ErrC (dtb_u_u984))
  | Base_dDiag.C_Check_OkC (dtb_u_u985) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u985)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u986) -> (Base_dDiag.C_Check_ErrC (dtb_u_u986))
  | Base_dDiag.C_Check_OkC (dtb_u_u987) -> ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u987)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u987) (v_resolvedParts dtb_u_u985)) ifaces) cache)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u982) else (let dtb_u_u995 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u997 = (match dtb_u_u995 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u999) -> (Base_dDiag.C_Check_ErrC (dtb_u_u999))
  | Base_dDiag.C_Check_OkC (dtb_u_u1000) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1000; B_dData_dTuple.f_Tuple2_t2_u1 = cache }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u997)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 468 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces = (fun (dtb_u_u1001 : string) (dtb_u_u1002 : string) (dtb_u_u1003 : string) (dtb_u_u1004 : string) (dtb_u_u1005 : string) (dtb_u_u1012 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1013 : string) (dtb_u_u1014 : string) (dtb_u_u1015 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1020 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1023 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1001) dtb_u_u1002) dtb_u_u1003) dtb_u_u1004) dtb_u_u1005) dtb_u_u1012) dtb_u_u1013) dtb_u_u1014) dtb_u_u1015) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u1020) in (let dtb_u_u1025 = (match dtb_u_u1023 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1027) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1027))
  | Base_dDiag.C_Check_OkC (dtb_u_u1028) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1028)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1025))))))

# 468 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1023 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok) in (let dtb_u_u1025 = (match dtb_u_u1023 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1027) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1027))
  | Base_dDiag.C_Check_OkC (dtb_u_u1028) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1028)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1025)))

# 513 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache = (fun (dtb_u_u1029 : string) (dtb_u_u1030 : string) (dtb_u_u1031 : string) (dtb_u_u1032 : string) (dtb_u_u1033 : string) (dtb_u_u1040 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1041 : string) (dtb_u_u1042 : string) (dtb_u_u1043 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1044 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1049 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1052 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1029) dtb_u_u1030) dtb_u_u1031) dtb_u_u1032) dtb_u_u1033) dtb_u_u1040) dtb_u_u1041) dtb_u_u1042) dtb_u_u1043) dtb_u_u1044) dtb_u_u1049) in (let dtb_u_u1054 = (match dtb_u_u1052 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1056) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1056))
  | Base_dDiag.C_Check_OkC (dtb_u_u1057) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1057))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1057))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1058) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1058))
  | Base_dDiag.C_Check_OkC (dtb_u_u1059) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1059; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1057) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1054))))))

# 513 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1052 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u1054 = (match dtb_u_u1052 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1056) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1056))
  | Base_dDiag.C_Check_OkC (dtb_u_u1057) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1057))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1057))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1058) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1058))
  | Base_dDiag.C_Check_OkC (dtb_u_u1059) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1059; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1057) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1054)))

# 526 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache = (fun (dtb_u_u1060 : string) (dtb_u_u1061 : string) (dtb_u_u1062 : string) (dtb_u_u1063 : string) (dtb_u_u1064 : string) (dtb_u_u1071 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1072 : string) (dtb_u_u1073 : string) (dtb_u_u1074 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1075 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1080 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1083 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1060) dtb_u_u1061) dtb_u_u1062) dtb_u_u1063) dtb_u_u1064) dtb_u_u1071) dtb_u_u1072) dtb_u_u1073) dtb_u_u1074) dtb_u_u1075) dtb_u_u1080) in (let dtb_u_u1085 = (match dtb_u_u1083 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1087) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1087))
  | Base_dDiag.C_Check_OkC (dtb_u_u1088) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1088))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1088))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1089) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1089))
  | Base_dDiag.C_Check_OkC (dtb_u_u1090) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1090; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1088) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1085))))))

# 526 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1083 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u1085 = (match dtb_u_u1083 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1087) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1087))
  | Base_dDiag.C_Check_OkC (dtb_u_u1088) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1088))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1088))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1089) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1089))
  | Base_dDiag.C_Check_OkC (dtb_u_u1090) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1090; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1088) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1085)))

# 539 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces = (fun (dtb_u_u1091 : string) (dtb_u_u1092 : string) (dtb_u_u1093 : string) (dtb_u_u1094 : string) (dtb_u_u1095 : string) (dtb_u_u1102 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1103 : string) (dtb_u_u1104 : string) (dtb_u_u1105 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1110 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1113 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u1091) dtb_u_u1092) dtb_u_u1093) dtb_u_u1094) dtb_u_u1095) dtb_u_u1102) dtb_u_u1103) dtb_u_u1104) dtb_u_u1105) dtb_u_u1110) in (let dtb_u_u1115 = (match dtb_u_u1113 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1117) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1117))
  | Base_dDiag.C_Check_OkC (dtb_u_u1118) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u1118)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1118))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1115))))))

# 539 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1113 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u1115 = (match dtb_u_u1113 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1117) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1117))
  | Base_dDiag.C_Check_OkC (dtb_u_u1118) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u1118)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1118))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1115)))

# 549 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces = (fun (dtb_u_u1119 : string) (dtb_u_u1120 : string) (dtb_u_u1121 : string) (dtb_u_u1122 : string) (dtb_u_u1123 : string) (dtb_u_u1130 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1131 : string) (dtb_u_u1132 : string) (dtb_u_u1133 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1138 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1141 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u1119) dtb_u_u1120) dtb_u_u1121) dtb_u_u1122) dtb_u_u1123) dtb_u_u1130) dtb_u_u1131) dtb_u_u1132) dtb_u_u1133) dtb_u_u1138) in (let dtb_u_u1143 = (match dtb_u_u1141 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1145) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1145))
  | Base_dDiag.C_Check_OkC (dtb_u_u1146) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u1146)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1146))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1143))))))

# 549 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1141 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u1143 = (match dtb_u_u1141 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1145) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1145))
  | Base_dDiag.C_Check_OkC (dtb_u_u1146) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u1146)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1146))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1143)))

# 1411 "Vuna/Compiler/Driver/Dt.vuna"
let v_materializedOwn = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let ourNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkg))) (B_dData_dTuple_dOps.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) ourNames))) ifaces)))

# 1187 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith = (fun (dtb_u_u1153 : string) (dtb_u_u1154 : string) (dtb_u_u1155 : string) (dtb_u_u1156 : string) (dtb_u_u1157 : string) (dtb_u_u1164 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1165 : string) (dtb_u_u1166 : string) (dtb_u_u1167 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1168 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1169 : t_AuxCache B_dData_dMaybe.t_Maybe) (dtb_u_u1170 : bool) (dtb_u_u1171 : string B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1172 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1164) in (let dtb_u_u1173 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1167)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u1168))) in (let dtb_u_u1174 = ((B_dData_dList.v_append dtb_u_u1167) dtb_u_u1168) in (Obj.repr ((fun (dtb_u_u1179 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1182 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1153) dtb_u_u1164) dtb_u_u1165) dtb_u_u1166) dtb_u_u1173) dtb_u_u1179) in (let dtb_u_u1184 = (match dtb_u_u1182 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1186) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1186))
  | Base_dDiag.C_Check_OkC (dtb_u_u1187) -> (match ((v_filterProjectToImports dtb_u_u1172) dtb_u_u1187) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1188; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1189 } -> (let dtb_u_u1190 = (((v_missingDepModules dtb_u_u1172) dtb_u_u1189) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1174)) in (let dtb_u_u1191 = (if ((B_dData_dList.v_length dtb_u_u1190) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1190))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1190) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = false; B_dData_dTuple.f_Tuple4_t4_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple4_t4_u2 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1169 })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1164)) ((v_preloadKeepOf dtb_u_u1174) dtb_u_u1189)) dtb_u_u1188) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1192) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1192))
  | Base_dDiag.C_Check_OkC (dtb_u_u1193) -> (let dtb_u_u1194 = (((((((v_dtIncrementalCheckedCore dtb_u_u1164) dtb_u_u1193) (((v_materializedDeps dtb_u_u1172) (v_resolvedParts dtb_u_u1193)) dtb_u_u1167)) (((v_materializedOwn dtb_u_u1172) (v_resolvedParts dtb_u_u1193)) dtb_u_u1168)) dtb_u_u1169) dtb_u_u1170) dtb_u_u1171) in (match dtb_u_u1194 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1195) -> (match dtb_u_u1195 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1196; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1197; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1198 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = true; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1196; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1197; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1198 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1199) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1199))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1184)))))))))

# 1187 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1172 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1173 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1174 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1182 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u1173) _u_ueffTok) in (let dtb_u_u1184 = (match dtb_u_u1182 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1186) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1186))
  | Base_dDiag.C_Check_OkC (dtb_u_u1187) -> (match ((v_filterProjectToImports dtb_u_u1172) dtb_u_u1187) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1188; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1189 } -> (let dtb_u_u1190 = (((v_missingDepModules dtb_u_u1172) dtb_u_u1189) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1174)) in (let dtb_u_u1191 = (if ((B_dData_dList.v_length dtb_u_u1190) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1190))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1190) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = false; B_dData_dTuple.f_Tuple4_t4_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple4_t4_u2 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple4_t4_u3 = cache })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1174) dtb_u_u1189)) dtb_u_u1188) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1192) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1192))
  | Base_dDiag.C_Check_OkC (dtb_u_u1193) -> (let dtb_u_u1194 = (((((((v_dtIncrementalCheckedCore ctx) dtb_u_u1193) (((v_materializedDeps dtb_u_u1172) (v_resolvedParts dtb_u_u1193)) depIfaces)) (((v_materializedOwn dtb_u_u1172) (v_resolvedParts dtb_u_u1193)) cleanIfaces)) cache) needPackage) unusedFile) in (match dtb_u_u1194 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1195) -> (match dtb_u_u1195 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1196; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1197; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1198 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = true; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1196; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1197; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1198 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1199) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1199))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1184))))))

# 1176 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing))

# 1176 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok))

# 1183 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label))))

# 1183 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label)))) _u_ueffTok))

# 1218 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental = (fun (dtb_u_u1235 : string) (dtb_u_u1236 : string) (dtb_u_u1237 : string) (dtb_u_u1242 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1243 : string) (dtb_u_u1244 : string) (dtb_u_u1245 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1246 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1247 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1248 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1242) in (let dtb_u_u1249 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1245)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u1246))) in (let dtb_u_u1250 = ((B_dData_dList.v_append dtb_u_u1245) dtb_u_u1246) in (Obj.repr ((fun (dtb_u_u1255 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1258 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1235) dtb_u_u1242) dtb_u_u1243) dtb_u_u1244) dtb_u_u1249) dtb_u_u1255) in (let dtb_u_u1260 = (match dtb_u_u1258 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1262) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1262))
  | Base_dDiag.C_Check_OkC (dtb_u_u1263) -> (match ((v_filterProjectToImports dtb_u_u1248) dtb_u_u1263) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1264; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1265 } -> (let dtb_u_u1266 = (((v_missingDepModules dtb_u_u1248) dtb_u_u1265) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1250)) in (let dtb_u_u1267 = (if ((B_dData_dList.v_length dtb_u_u1266) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1266) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = false; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1247 })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1242)) ((v_preloadKeepOf dtb_u_u1250) dtb_u_u1265)) dtb_u_u1264) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1268) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1268))
  | Base_dDiag.C_Check_OkC (dtb_u_u1269) -> (match (((((v_dtGoalsIncrementalCore dtb_u_u1242) dtb_u_u1269) (((v_materializedDeps dtb_u_u1248) (v_resolvedParts dtb_u_u1269)) dtb_u_u1245)) (((v_materializedOwn dtb_u_u1248) (v_resolvedParts dtb_u_u1269)) dtb_u_u1246)) dtb_u_u1247) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1270) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1270))
  | Base_dDiag.C_Check_OkC (dtb_u_u1271) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = true; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1271); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1271) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1260)))))))))

# 1218 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1248 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1249 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1250 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1258 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u1249) _u_ueffTok) in (let dtb_u_u1260 = (match dtb_u_u1258 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1262) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1262))
  | Base_dDiag.C_Check_OkC (dtb_u_u1263) -> (match ((v_filterProjectToImports dtb_u_u1248) dtb_u_u1263) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1264; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1265 } -> (let dtb_u_u1266 = (((v_missingDepModules dtb_u_u1248) dtb_u_u1265) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1250)) in (let dtb_u_u1267 = (if ((B_dData_dList.v_length dtb_u_u1266) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1266) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = false; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = cache })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1250) dtb_u_u1265)) dtb_u_u1264) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1268) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1268))
  | Base_dDiag.C_Check_OkC (dtb_u_u1269) -> (match (((((v_dtGoalsIncrementalCore ctx) dtb_u_u1269) (((v_materializedDeps dtb_u_u1248) (v_resolvedParts dtb_u_u1269)) depIfaces)) (((v_materializedOwn dtb_u_u1248) (v_resolvedParts dtb_u_u1269)) cleanIfaces)) cache) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1270) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1270))
  | Base_dDiag.C_Check_OkC (dtb_u_u1271) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = true; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1271); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1271) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1260))))))

# 1250 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental = (fun (dtb_u_u1272 : string) (dtb_u_u1273 : string) (dtb_u_u1274 : string) (dtb_u_u1275 : string) (dtb_u_u1276 : string) (dtb_u_u1283 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1284 : string) (dtb_u_u1285 : string) (dtb_u_u1286 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1287 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1292 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1295 = (((((((((((((v_dtCheckSourceIncremental_u_udirect dtb_u_u1272) dtb_u_u1273) dtb_u_u1274) dtb_u_u1275) dtb_u_u1276) dtb_u_u1283) dtb_u_u1284) dtb_u_u1285) dtb_u_u1286) B_dData_dList.C_List_Nil) dtb_u_u1287) true) dtb_u_u1292) in (let dtb_u_u1297 = (let dtb_u_u1299 = dtb_u_u1295 in (match dtb_u_u1299 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1300) -> (match dtb_u_u1300 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb_u_u1301; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1302; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1303; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1304 } -> (match dtb_u_u1303 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1305) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u1305).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1306) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1306))
  | Base_dDiag.C_Check_OkC (dtb_u_u1307) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1301; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1307; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1304 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1301; B_dData_dTuple.f_Tuple3_t3_u1 = ""; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1304 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1308) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1308))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u1297))))))

# 1250 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1295 = (((((((((((((v_dtCheckSourceIncremental_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) B_dData_dList.C_List_Nil) cache) true) _u_ueffTok) in (let dtb_u_u1297 = (let dtb_u_u1299 = dtb_u_u1295 in (match dtb_u_u1299 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1300) -> (match dtb_u_u1300 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb_u_u1301; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1302; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1303; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1304 } -> (match dtb_u_u1303 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1305) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u1305).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1306) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1306))
  | Base_dDiag.C_Check_OkC (dtb_u_u1307) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1301; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1307; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1304 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1301; B_dData_dTuple.f_Tuple3_t3_u1 = ""; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1304 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1308) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1308))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u1297)))

# 1343 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental = (fun (dtb_u_u1309 : string) (dtb_u_u1310 : string) (dtb_u_u1311 : string) (dtb_u_u1312 : string) (dtb_u_u1313 : string) (dtb_u_u1314 : string) (dtb_u_u1322 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1323 : string) (dtb_u_u1324 : bool) (dtb_u_u1325 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1326 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1331 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1334 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1309) dtb_u_u1311) dtb_u_u1312) dtb_u_u1322) (C_CheckTarget_TargetEntry (dtb_u_u1323))) dtb_u_u1325) dtb_u_u1326) dtb_u_u1331) in (match dtb_u_u1334 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1335) -> (let dtb_u_u1337 = (Base_dDiag.C_Check_ErrC (dtb_u_u1335)) in dtb_u_u1337)
  | Base_dDiag.C_Check_OkC (dtb_u_u1339) -> (let dtb_u_u1340 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1322) in (let dtb_u_u1341 = (v_resolvedParts dtb_u_u1339) in (let dtb_u_u1342 = (((v_materializedOwn dtb_u_u1340) dtb_u_u1341) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1326)) in (let dtb_u_u1343 = (((v_materializedDeps dtb_u_u1340) dtb_u_u1341) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1325)) in (match ((((v_dtIncrementalChecked dtb_u_u1322) dtb_u_u1339) dtb_u_u1343) dtb_u_u1342) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1344) -> (let dtb_u_u1346 = (Base_dDiag.C_Check_ErrC (dtb_u_u1344)) in dtb_u_u1346)
  | Base_dDiag.C_Check_OkC (dtb_u_u1348) -> ((Obj.magic (((((((((((v_dtGenerateIncremental dtb_u_u1309) dtb_u_u1310) dtb_u_u1311) dtb_u_u1312) dtb_u_u1322) dtb_u_u1323) dtb_u_u1341) ((B_dData_dList.v_append dtb_u_u1325) dtb_u_u1326)) dtb_u_u1348) dtb_u_u1324) B_dData_dList.C_List_Nil)) dtb_u_u1331)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1343 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1334 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) depIfaces) cleanIfaces) _u_ueffTok) in (match dtb_u_u1334 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1335) -> (let dtb_u_u1337 = (Base_dDiag.C_Check_ErrC (dtb_u_u1335)) in dtb_u_u1337)
  | Base_dDiag.C_Check_OkC (dtb_u_u1339) -> (let dtb_u_u1340 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1341 = (v_resolvedParts dtb_u_u1339) in (let dtb_u_u1342 = (((v_materializedOwn dtb_u_u1340) dtb_u_u1341) (Driver_dIface.v_restoreDefLocsSpans cleanIfaces)) in (let dtb_u_u1343 = (((v_materializedDeps dtb_u_u1340) dtb_u_u1341) (Driver_dIface.v_restoreDefLocsSpans depIfaces)) in (match ((((v_dtIncrementalChecked ctx) dtb_u_u1339) dtb_u_u1343) dtb_u_u1342) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1344) -> (let dtb_u_u1346 = (Base_dDiag.C_Check_ErrC (dtb_u_u1344)) in dtb_u_u1346)
  | Base_dDiag.C_Check_OkC (dtb_u_u1348) -> ((Obj.magic (((((((((((v_dtGenerateIncremental nFs) nConsole) nEnv) nProcess) ctx) entry) dtb_u_u1341) ((B_dData_dList.v_append depIfaces) cleanIfaces)) dtb_u_u1348) printResult) B_dData_dList.C_List_Nil)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1418 "Vuna/Compiler/Driver/Dt.vuna"
let v_maybeIfaces = (fun (mm : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe B_dData_dList.C_List_Nil) mm))

# 1422 "Vuna/Compiler/Driver/Dt.vuna"
let v_testEntryOutcome = (fun (entry : string) (prog : Elab_dTypes.t_DtProgram) -> (match ((Driver_dDt_dInterp.v_mainInfoOfDefs entry) (Elab_dTypes.v_dtProgDefs prog)) with
  | Base_dDiag.C_Check_ErrC (dtb__389) -> (Base_dDiag.C_Check_ErrC (dtb__389))
  | Base_dDiag.C_Check_OkC (dtb__390) -> (if (Driver_dDt_dInterp.v_isPureTestKind (dtb__390).Driver_dDt_dInterp.f_MainInfo_miKind) then (match (Driver_dDt_dInterp.v_evalDtMain prog) with
  | Base_dDiag.C_Check_ErrC (dtb__391) -> (Base_dDiag.C_Check_ErrC (dtb__391))
  | Base_dDiag.C_Check_OkC (dtb__392) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__390).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__392 }))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__390).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dTuple.f_Tuple2_t2_u1 = "" })))
  | _ -> failwith "DT: impossible branch"
))

# 1435 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull = (fun (dtb_u_u1356 : string) (dtb_u_u1357 : string) (dtb_u_u1358 : string) (dtb_u_u1363 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1364 : string) -> (Obj.repr ((fun (dtb_u_u1369 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1372 = ((((((v_dtLoadParts_u_udirect dtb_u_u1356) dtb_u_u1357) dtb_u_u1358) dtb_u_u1363) (C_CheckTarget_TargetEntry (dtb_u_u1364))) dtb_u_u1369) in (let dtb_u_u1374 = (match dtb_u_u1372 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1376) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1376))
  | Base_dDiag.C_Check_OkC (dtb_u_u1377) -> (let dtb_u_u1378 = (v_resolvedParts dtb_u_u1377) in (let dtb_u_u1379 = (v_resolvedWarns dtb_u_u1377) in (let dtb_u_u1380 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1378)) in (let dtb_u_u1381 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1380)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1378)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1381)) (fun (dtb_u_u1382 : Elab_dTypes.t_DtProgram) -> (let dtb_u_u1383 = { f_CheckedPackage_checkedProgram = dtb_u_u1382; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1378); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1378); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = ((B_dData_dList.v_append dtb_u_u1379) (Elab_dTypes.v_dtProgWarnings dtb_u_u1382)) } in ((Base_dCommon.v_bind ((v_testEntryOutcome dtb_u_u1364) dtb_u_u1382)) (fun (dtb_u_u1384 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1384); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1384); f_PreparedTestEntry_pteParts = dtb_u_u1378; f_PreparedTestEntry_pteIfaces = B_dData_dList.C_List_Nil; f_PreparedTestEntry_pteChecked = dtb_u_u1383 })))))))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1374))))))

# 1435 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1372 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u1374 = (match dtb_u_u1372 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1376) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1376))
  | Base_dDiag.C_Check_OkC (dtb_u_u1377) -> (let dtb_u_u1378 = (v_resolvedParts dtb_u_u1377) in (let dtb_u_u1379 = (v_resolvedWarns dtb_u_u1377) in (let dtb_u_u1380 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1378)) in (let dtb_u_u1381 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1380)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1378)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1381)) (fun (dtb_u_u1382 : Elab_dTypes.t_DtProgram) -> (let dtb_u_u1383 = { f_CheckedPackage_checkedProgram = dtb_u_u1382; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1378); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1378); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = ((B_dData_dList.v_append dtb_u_u1379) (Elab_dTypes.v_dtProgWarnings dtb_u_u1382)) } in ((Base_dCommon.v_bind ((v_testEntryOutcome entry) dtb_u_u1382)) (fun (dtb_u_u1384 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1384); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1384); f_PreparedTestEntry_pteParts = dtb_u_u1378; f_PreparedTestEntry_pteIfaces = B_dData_dList.C_List_Nil; f_PreparedTestEntry_pteChecked = dtb_u_u1383 })))))))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1374)))

# 1463 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry = (fun (dtb_u_u1385 : string) (dtb_u_u1386 : string) (dtb_u_u1387 : string) (dtb_u_u1392 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1393 : string) (dtb_u_u1394 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1395 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (match dtb_u_u1394 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1396) -> (let dtb_u_u1397 = (v_maybeIfaces dtb_u_u1395) in (Obj.repr ((fun (dtb_u_u1402 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1405 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1385) dtb_u_u1386) dtb_u_u1387) dtb_u_u1392) (C_CheckTarget_TargetEntry (dtb_u_u1393))) dtb_u_u1396) dtb_u_u1397) dtb_u_u1402) in (let dtb_u_u1407 = (match dtb_u_u1405 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1409) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1409))
  | Base_dDiag.C_Check_OkC (dtb_u_u1410) -> (let dtb_u_u1411 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1392) in (let dtb_u_u1412 = (((v_materializedDeps dtb_u_u1411) (v_resolvedParts dtb_u_u1410)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1396)) in (let dtb_u_u1413 = (((v_materializedOwn dtb_u_u1411) (v_resolvedParts dtb_u_u1410)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1397)) in (let dtb_u_u1414 = (((((((v_dtIncrementalCheckedCore dtb_u_u1392) dtb_u_u1410) dtb_u_u1412) dtb_u_u1413) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1414 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1415) -> (match dtb_u_u1415 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1416; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1417; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1418 } -> (match dtb_u_u1417 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1419) -> ((Base_dCommon.v_bind ((v_testEntryOutcome dtb_u_u1393) (dtb_u_u1419).f_CheckedPackage_checkedProgram)) (fun (dtb_u_u1420 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1420); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1420); f_PreparedTestEntry_pteParts = (v_resolvedParts dtb_u_u1410); f_PreparedTestEntry_pteIfaces = ((B_dData_dList.v_append dtb_u_u1396) dtb_u_u1397); f_PreparedTestEntry_pteChecked = dtb_u_u1419 }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1421) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1421))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1407))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_dtEvalTestEntryFull dtb_u_u1385) dtb_u_u1386) dtb_u_u1387) dtb_u_u1392) dtb_u_u1393)
  | _ -> failwith "DT: impossible branch"
))

# 1463 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : string) (mc2 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc3 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1396) -> (let dtb_u_u1397 = (v_maybeIfaces mc3) in (let dtb_u_u1405 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) mc0) (C_CheckTarget_TargetEntry (mc1))) dtb_u_u1396) dtb_u_u1397) _u_ueffTok) in (let dtb_u_u1407 = (match dtb_u_u1405 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1409) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1409))
  | Base_dDiag.C_Check_OkC (dtb_u_u1410) -> (let dtb_u_u1411 = (Frontend_dPackages_dPkg.v_contextPackageName mc0) in (let dtb_u_u1412 = (((v_materializedDeps dtb_u_u1411) (v_resolvedParts dtb_u_u1410)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1396)) in (let dtb_u_u1413 = (((v_materializedOwn dtb_u_u1411) (v_resolvedParts dtb_u_u1410)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1397)) in (let dtb_u_u1414 = (((((((v_dtIncrementalCheckedCore mc0) dtb_u_u1410) dtb_u_u1412) dtb_u_u1413) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1414 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1415) -> (match dtb_u_u1415 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1416; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1417; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1418 } -> (match dtb_u_u1417 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1419) -> ((Base_dCommon.v_bind ((v_testEntryOutcome mc1) (dtb_u_u1419).f_CheckedPackage_checkedProgram)) (fun (dtb_u_u1420 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1420); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1420); f_PreparedTestEntry_pteParts = (v_resolvedParts dtb_u_u1410); f_PreparedTestEntry_pteIfaces = ((B_dData_dList.v_append dtb_u_u1396) dtb_u_u1397); f_PreparedTestEntry_pteChecked = dtb_u_u1419 }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1421) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1421))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1407)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_dtEvalTestEntryFull nFs) nEnv) nProcess) mc0) mc1)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1486 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsWithIfaces = (fun (dtb_u_u1422 : string) (dtb_u_u1423 : string) (dtb_u_u1424 : string) (dtb_u_u1429 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1430 : t_CheckTarget) (dtb_u_u1431 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u1432 = (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1431) in (Obj.repr ((fun (dtb_u_u1437 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1440 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u1437) in (let dtb_u_u1446 = Obj.obj ((match dtb_u_u1430 with
  | C_CheckTarget_TargetEntry (dtb_u_u1448) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded dtb_u_u1422) dtb_u_u1429) dtb_u_u1448) dtb_u_u1432)
  | C_CheckTarget_TargetModules (dtb_u_u1449) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded dtb_u_u1422) dtb_u_u1429) dtb_u_u1449) dtb_u_u1432)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1450 = (dtb_u_u1446 dtb_u_u1437) in (match dtb_u_u1450 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1451) -> (let dtb_u_u1453 = (Base_dDiag.C_Check_ErrC (dtb_u_u1451)) in dtb_u_u1453)
  | Base_dDiag.C_Check_OkC (dtb_u_u1455) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1429)) dtb_u_u1455) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1456; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1457 } -> (let dtb_u_u1465 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1437) in (let dtb_u_u1467 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1429)) ((v_preloadKeepOf dtb_u_u1431) dtb_u_u1457)) dtb_u_u1456) in dtb_u_u1467))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1486 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1432 = (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces) in (let dtb_u_u1440 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u1446 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u1448) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded nFs) ctx) dtb_u_u1448) dtb_u_u1432)
  | C_CheckTarget_TargetModules (dtb_u_u1449) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded nFs) ctx) dtb_u_u1449) dtb_u_u1432)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1450 = (dtb_u_u1446 _u_ueffTok) in (match dtb_u_u1450 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1451) -> (let dtb_u_u1453 = (Base_dDiag.C_Check_ErrC (dtb_u_u1451)) in dtb_u_u1453)
  | Base_dDiag.C_Check_OkC (dtb_u_u1455) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1455) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1456; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1457 } -> (let dtb_u_u1465 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u1467 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1457)) dtb_u_u1456) in dtb_u_u1467))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 1537 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith = (fun (dtb_u_u1469 : string) (dtb_u_u1470 : string) (dtb_u_u1471 : string) (dtb_u_u1472 : string) (dtb_u_u1478 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1479 : string) (dtb_u_u1480 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (dtb_u_u1481 : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (dtb_u_u1482 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1483 : bool) (dtb_u_u1484 : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> (let dtb_u_u1485 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1478) in (let dtb_u_u1486 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1480)) in (let dtb_u_u1487 = ((B_dData_dList.v_filter (fun (dtb_u_u1513 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1513) = dtb_u_u1485))) dtb_u_u1486) in (let dtb_u_u1488 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1487)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1480)) in (let dtb_u_u1489 = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) dtb_u_u1482) in (let dtb_u_u1490 = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) dtb_u_u1482) in (let dtb_u_u1491 = (Driver_dDt_dElabStart.v_depStartOf dtb_u_u1481) in (match (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf dtb_u_u1491)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1491)) dtb_u_u1489) dtb_u_u1490) dtb_u_u1488) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1492) -> (let dtb_u_u1494 = (Base_dDiag.C_Check_ErrC (dtb_u_u1492)) in (Obj.repr ((fun (dtb_u_u1495 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1494))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1496) -> (let dtb_u_u1497 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) dtb_u_u1481)) (Elab_dTypes.v_dtProgDatas dtb_u_u1496)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) dtb_u_u1481)) (Elab_dTypes.v_dtProgDefs dtb_u_u1496)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1496); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1496); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1496); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1496); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1496); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1496).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1496).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1496) } in (let dtb_u_u1498 = ((v_unitOwnersOfModules dtb_u_u1486) dtb_u_u1482) in (let dtb_u_u1499 = { f_CheckedPackage_checkedProgram = dtb_u_u1496; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1480); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1480); f_CheckedPackage_checkedInherited = (v_cachedNamesOf dtb_u_u1481); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1496) } in (Obj.repr ((fun (dtb_u_u1504 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1507 = (((((((((((v_splitGenerate_u_udirect dtb_u_u1469) dtb_u_u1470) dtb_u_u1471) dtb_u_u1472) dtb_u_u1478) dtb_u_u1498) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1480)) dtb_u_u1497) dtb_u_u1483) dtb_u_u1484) dtb_u_u1504) in (let dtb_u_u1509 = (match dtb_u_u1507 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1511) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1511))
  | Base_dDiag.C_Check_OkC (dtb_u_u1512) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1512; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1499 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1509))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1537 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (_uentry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1485 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1486 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let dtb_u_u1487 = ((B_dData_dList.v_filter (fun (dtb_u_u1513 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1513) = dtb_u_u1485))) dtb_u_u1486) in (let dtb_u_u1488 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1487)) (B_dData_dTuple_dOps.v_firstOf parts)) in (let dtb_u_u1489 = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let dtb_u_u1490 = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces) in (let dtb_u_u1491 = (Driver_dDt_dElabStart.v_depStartOf deps) in (match (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf dtb_u_u1491)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1491)) dtb_u_u1489) dtb_u_u1490) dtb_u_u1488) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1492) -> (let dtb_u_u1494 = (Base_dDiag.C_Check_ErrC (dtb_u_u1492)) in dtb_u_u1494)
  | Base_dDiag.C_Check_OkC (dtb_u_u1496) -> (let dtb_u_u1497 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas dtb_u_u1496)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps)) (Elab_dTypes.v_dtProgDefs dtb_u_u1496)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1496); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1496); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1496); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1496); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1496); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1496).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1496).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1496) } in (let dtb_u_u1498 = ((v_unitOwnersOfModules dtb_u_u1486) ifaces) in (let dtb_u_u1499 = { f_CheckedPackage_checkedProgram = dtb_u_u1496; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1496) } in (let dtb_u_u1507 = (((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u1498) (B_dData_dTuple_dOps.v_firstOf parts)) dtb_u_u1497) printResult) extraDefLocs) _u_ueffTok) in (let dtb_u_u1509 = (match dtb_u_u1507 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1511) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1511))
  | Base_dDiag.C_Check_OkC (dtb_u_u1512) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1512; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1499 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1509)))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1521 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces = (fun (dtb_u_u1514 : string) (dtb_u_u1515 : string) (dtb_u_u1516 : string) (dtb_u_u1517 : string) (dtb_u_u1523 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1524 : string) (dtb_u_u1525 : bool) (dtb_u_u1526 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1531 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1534 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1531) in (let dtb_u_u1542 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect dtb_u_u1514) dtb_u_u1516) dtb_u_u1517) dtb_u_u1523) (C_CheckTarget_TargetEntry (dtb_u_u1524))) dtb_u_u1526) dtb_u_u1531) in (let dtb_u_u1548 = Obj.obj ((match dtb_u_u1542 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1550) -> (Obj.magic (let dtb_u_u1552 = (Base_dDiag.C_Check_ErrC (dtb_u_u1550)) in (Obj.repr ((fun (dtb_u_u1553 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1552)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1554) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1523)) (v_resolvedParts dtb_u_u1554)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1526))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1555) -> (Obj.magic (let dtb_u_u1557 = (Base_dDiag.C_Check_ErrC (dtb_u_u1555)) in (Obj.repr ((fun (dtb_u_u1558 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1557)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1559) -> (((((((((((v_dtSplitPartsOursWith dtb_u_u1514) dtb_u_u1515) dtb_u_u1516) dtb_u_u1517) dtb_u_u1523) dtb_u_u1524) (v_resolvedParts dtb_u_u1554)) dtb_u_u1559) dtb_u_u1526) dtb_u_u1525) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1560 = (dtb_u_u1548 dtb_u_u1531) in (let dtb_u_u1568 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1531) in (let dtb_u_u1570 = dtb_u_u1560 in dtb_u_u1570))))))))))

# 1521 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1534 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1542 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) ifaces) _u_ueffTok) in (let dtb_u_u1548 = Obj.obj ((match dtb_u_u1542 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1550) -> (Obj.magic (let dtb_u_u1552 = (Base_dDiag.C_Check_ErrC (dtb_u_u1550)) in (Obj.repr ((fun (dtb_u_u1553 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1552)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1554) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1554)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1555) -> (Obj.magic (let dtb_u_u1557 = (Base_dDiag.C_Check_ErrC (dtb_u_u1555)) in (Obj.repr ((fun (dtb_u_u1558 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1557)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1559) -> (((((((((((v_dtSplitPartsOursWith nFs) nConsole) nEnv) nProcess) ctx) entry) (v_resolvedParts dtb_u_u1554)) dtb_u_u1559) ifaces) printResult) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1560 = (dtb_u_u1548 _u_ueffTok) in (let dtb_u_u1568 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1570 = dtb_u_u1560 in dtb_u_u1570)))))))

# 1581 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts = (fun (dtb_u_u1572 : string) (dtb_u_u1573 : string) (dtb_u_u1574 : string) (dtb_u_u1575 : string) (dtb_u_u1581 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1582 : string) (dtb_u_u1583 : bool) -> (Obj.repr ((fun (dtb_u_u1588 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1591 = ((((((v_dtLoadParts_u_udirect dtb_u_u1572) dtb_u_u1574) dtb_u_u1575) dtb_u_u1581) (C_CheckTarget_TargetEntry (dtb_u_u1582))) dtb_u_u1588) in (match dtb_u_u1591 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1592) -> (let dtb_u_u1594 = (Base_dDiag.C_Check_ErrC (dtb_u_u1592)) in dtb_u_u1594)
  | Base_dDiag.C_Check_OkC (dtb_u_u1596) -> (let dtb_u_u1597 = (v_resolvedParts dtb_u_u1596) in (let dtb_u_u1598 = (v_resolvedWarns dtb_u_u1596) in (let dtb_u_u1599 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1597)) in (let dtb_u_u1600 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1599)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1597)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1600) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1601) -> (let dtb_u_u1603 = (Base_dDiag.C_Check_ErrC (dtb_u_u1601)) in dtb_u_u1603)
  | Base_dDiag.C_Check_OkC (dtb_u_u1605) -> (let dtb_u_u1613 = (((((((((((v_splitGenerate_u_udirect dtb_u_u1572) dtb_u_u1573) dtb_u_u1574) dtb_u_u1575) dtb_u_u1581) ((v_unitOwnersOfModules dtb_u_u1599) B_dData_dList.C_List_Nil)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1597)) dtb_u_u1605) dtb_u_u1583) B_dData_dList.C_List_Nil) dtb_u_u1588) in (let dtb_u_u1615 = (match dtb_u_u1613 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1617) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1617))
  | Base_dDiag.C_Check_OkC (dtb_u_u1618) -> (let dtb_u_u1619 = ((B_dData_dList.v_append dtb_u_u1598) (Elab_dTypes.v_dtProgWarnings dtb_u_u1605)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1618; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1605; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1597); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1597); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1619 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1615))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1581 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) _u_ueffTok -> (let dtb_u_u1591 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (match dtb_u_u1591 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1592) -> (let dtb_u_u1594 = (Base_dDiag.C_Check_ErrC (dtb_u_u1592)) in dtb_u_u1594)
  | Base_dDiag.C_Check_OkC (dtb_u_u1596) -> (let dtb_u_u1597 = (v_resolvedParts dtb_u_u1596) in (let dtb_u_u1598 = (v_resolvedWarns dtb_u_u1596) in (let dtb_u_u1599 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1597)) in (let dtb_u_u1600 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1599)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1597)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1600) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1601) -> (let dtb_u_u1603 = (Base_dDiag.C_Check_ErrC (dtb_u_u1601)) in dtb_u_u1603)
  | Base_dDiag.C_Check_OkC (dtb_u_u1605) -> (let dtb_u_u1613 = (((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) ((v_unitOwnersOfModules dtb_u_u1599) B_dData_dList.C_List_Nil)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1597)) dtb_u_u1605) printResult) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u1615 = (match dtb_u_u1613 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1617) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1617))
  | Base_dDiag.C_Check_OkC (dtb_u_u1618) -> (let dtb_u_u1619 = ((B_dData_dList.v_append dtb_u_u1598) (Elab_dTypes.v_dtProgWarnings dtb_u_u1605)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1618; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1605; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1597); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1597); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1619 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1615))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1611 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarnsPair = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (let checked = (B_dData_dTuple_dOps.v_secondOf p) in (let prog = (checked).f_CheckedPackage_checkedProgram in (let warns = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) (((((Driver_dDt_dWarn.v_unusedWarns ctx) (checked).f_CheckedPackage_checkedModules) (v_instSymsOf prog)) (Elab_dTypes.v_dtProgDatas prog)) (Elab_dTypes.v_dtProgDefs prog))) in { B_dData_dTuple.f_Tuple2_t2_u0 = warns; B_dData_dTuple.f_Tuple2_t2_u1 = { checked with f_CheckedPackage_checkedWarnings = warns } }))))

# 1279 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetIncrementalParts = (fun (dtb_u_u1625 : string) (dtb_u_u1626 : string) (dtb_u_u1627 : string) (dtb_u_u1632 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1633 : t_CheckTarget) (dtb_u_u1634 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1635 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1640 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1643 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1625) dtb_u_u1626) dtb_u_u1627) dtb_u_u1632) dtb_u_u1633) dtb_u_u1634) dtb_u_u1635) dtb_u_u1640) in (let dtb_u_u1645 = (match dtb_u_u1643 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1647) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1647))
  | Base_dDiag.C_Check_OkC (dtb_u_u1648) -> (match ((((v_dtIncrementalChecked dtb_u_u1632) dtb_u_u1648) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1632)) (v_resolvedParts dtb_u_u1648)) dtb_u_u1634)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1632)) (v_resolvedParts dtb_u_u1648)) dtb_u_u1635)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1649) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1649))
  | Base_dDiag.C_Check_OkC (dtb_u_u1650) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair dtb_u_u1632) { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u1650).f_CheckedPackage_checkedWarnings; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1650 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1645))))))

# 1279 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetIncrementalParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1643 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) target) depIfaces) cleanIfaces) _u_ueffTok) in (let dtb_u_u1645 = (match dtb_u_u1643 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1647) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1647))
  | Base_dDiag.C_Check_OkC (dtb_u_u1648) -> (match ((((v_dtIncrementalChecked ctx) dtb_u_u1648) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1648)) depIfaces)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1648)) cleanIfaces)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1649) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1649))
  | Base_dDiag.C_Check_OkC (dtb_u_u1650) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u1650).f_CheckedPackage_checkedWarnings; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1650 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1645)))

# 1622 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarns = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check) -> ((Base_dCommon.v_bind r) (fun (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) p))))))

# 1629 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering = (fun (dtb_u_u1654 : string) (dtb_u_u1655 : string) (dtb_u_u1656 : string) (dtb_u_u1661 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1662 : string) -> (Obj.repr ((fun (dtb_u_u1667 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1670 = ((((((v_dtLoad_u_udirect dtb_u_u1654) dtb_u_u1655) dtb_u_u1656) dtb_u_u1661) dtb_u_u1662) dtb_u_u1667) in (let dtb_u_u1672 = (match dtb_u_u1670 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1674) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1674))
  | Base_dDiag.C_Check_OkC (dtb_u_u1675) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u1675))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1672))))))

# 1629 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1670 = ((((((v_dtLoad_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u1672 = (match dtb_u_u1670 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1674) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1674))
  | Base_dDiag.C_Check_OkC (dtb_u_u1675) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u1675))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1672)))

# 1640 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering = (fun (dtb_u_u1676 : string) (dtb_u_u1677 : string) (dtb_u_u1678 : string) (dtb_u_u1683 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1684 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1689 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1692 = ((((((v_dtLoadParts_u_udirect dtb_u_u1676) dtb_u_u1677) dtb_u_u1678) dtb_u_u1683) (C_CheckTarget_TargetModules (dtb_u_u1684))) dtb_u_u1689) in (let dtb_u_u1694 = (match dtb_u_u1692 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1696) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1696))
  | Base_dDiag.C_Check_OkC (dtb_u_u1697) -> (Elab_dDriver.v_elabProgramErrors (v_dtProjectDecls (v_resolvedParts dtb_u_u1697)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1694))))))

# 1640 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1692 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetModules (names))) _u_ueffTok) in (let dtb_u_u1694 = (match dtb_u_u1692 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1696) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1696))
  | Base_dDiag.C_Check_OkC (dtb_u_u1697) -> (Elab_dDriver.v_elabProgramErrors (v_dtProjectDecls (v_resolvedParts dtb_u_u1697)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1694)))

# 1653 "Vuna/Compiler/Driver/Dt.vuna"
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
let v_dtCheckPartsWithProgram = (fun (dtb_u_u1716 : string) (dtb_u_u1717 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u1722 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1723 = Obj.obj (dtb_u_u1717) in (let dtb_u_u1725 = (dtb_u_u1723 dtb_u_u1722) in (let dtb_u_u1727 = (match dtb_u_u1725 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1729) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1729))
  | Base_dDiag.C_Check_OkC (dtb_u_u1730) -> (match dtb_u_u1730 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1731; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1732; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1733 } -> (let dtb_u_u1734 = ((v_sealOpaqueDecls dtb_u_u1733) dtb_u_u1732) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u1735 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u1736 : int) -> dtb_u_u1734))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1737) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1737))
  | Base_dDiag.C_Check_OkC (dtb_u_u1738) -> (let dtb_u_u1739 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u1740 = ((B_dData_dList.v_append dtb_u_u1731) (Elab_dTypes.v_dtProgWarnings dtb_u_u1738)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u1741 : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u1738)) (Elab_dTypes.v_dtProgDefs dtb_u_u1738)) (Elab_dTypes.v_dtProgGlobals dtb_u_u1738)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1742) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u1742)))
  | Base_dDiag.C_Check_OkC (dtb_u_u1743) -> (let dtb_u_u1744 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1740; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1738; f_CheckedPackage_checkedModules = dtb_u_u1733; f_CheckedPackage_checkedEntryDecls = dtb_u_u1732; f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1740 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1727)))))))

# 182 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPartsWithProgram_u_udirect = (fun (_upkg : string) (loaded : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u1723 = Obj.obj (loaded) in (let dtb_u_u1725 = (dtb_u_u1723 _u_ueffTok) in (let dtb_u_u1727 = (match dtb_u_u1725 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1729) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1729))
  | Base_dDiag.C_Check_OkC (dtb_u_u1730) -> (match dtb_u_u1730 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1731; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1732; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1733 } -> (let dtb_u_u1734 = ((v_sealOpaqueDecls dtb_u_u1733) dtb_u_u1732) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u1735 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u1736 : int) -> dtb_u_u1734))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1737) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1737))
  | Base_dDiag.C_Check_OkC (dtb_u_u1738) -> (let dtb_u_u1739 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u1740 = ((B_dData_dList.v_append dtb_u_u1731) (Elab_dTypes.v_dtProgWarnings dtb_u_u1738)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u1741 : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u1738)) (Elab_dTypes.v_dtProgDefs dtb_u_u1738)) (Elab_dTypes.v_dtProgGlobals dtb_u_u1738)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1742) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u1742)))
  | Base_dDiag.C_Check_OkC (dtb_u_u1743) -> (let dtb_u_u1744 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1740; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1738; f_CheckedPackage_checkedModules = dtb_u_u1733; f_CheckedPackage_checkedEntryDecls = dtb_u_u1732; f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1740 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1727))))

# 176 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetParts = (fun (dtb_u_u1745 : string) (dtb_u_u1746 : string) (dtb_u_u1747 : string) (dtb_u_u1752 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1753 : t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u1758 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1761 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1752)) (((((v_dtLoadParts dtb_u_u1745) dtb_u_u1746) dtb_u_u1747) dtb_u_u1752) dtb_u_u1753)) dtb_u_u1758) in (let dtb_u_u1763 = ((v_addUnusedWarns dtb_u_u1752) dtb_u_u1761) in dtb_u_u1763))))))

# 176 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) _u_ueffTok -> (let dtb_u_u1761 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (((((v_dtLoadParts nFs) nEnv) nProcess) ctx) target)) _u_ueffTok) in (let dtb_u_u1763 = ((v_addUnusedWarns ctx) dtb_u_u1761) in dtb_u_u1763)))

# 258 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck = (fun (dtb_u_u1765 : string) (dtb_u_u1766 : string) (dtb_u_u1767 : string) (dtb_u_u1772 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1773 : string) -> (Obj.repr ((fun (dtb_u_u1778 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1781 = ((((((v_dtLoadParts_u_udirect dtb_u_u1765) dtb_u_u1766) dtb_u_u1767) dtb_u_u1772) (C_CheckTarget_TargetEntry (dtb_u_u1773))) dtb_u_u1778) in (let dtb_u_u1783 = (match dtb_u_u1781 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1785) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1785))
  | Base_dDiag.C_Check_OkC (dtb_u_u1786) -> (match dtb_u_u1786 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1787; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1788; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1789 } -> (let dtb_u_u1790 = dtb_u_u1789 in (let dtb_u_u1791 = ((v_sealOpaqueDecls dtb_u_u1789) dtb_u_u1788) in ((((v_checkDeclsWithWarns dtb_u_u1772) dtb_u_u1790) dtb_u_u1787) dtb_u_u1791)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1783))))))

# 258 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1781 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u1783 = (match dtb_u_u1781 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1785) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1785))
  | Base_dDiag.C_Check_OkC (dtb_u_u1786) -> (match dtb_u_u1786 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1787; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1788; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1789 } -> (let dtb_u_u1790 = dtb_u_u1789 in (let dtb_u_u1791 = ((v_sealOpaqueDecls dtb_u_u1789) dtb_u_u1788) in ((((v_checkDeclsWithWarns ctx) dtb_u_u1790) dtb_u_u1787) dtb_u_u1791)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1783)))

# 904 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckOursParts = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (match resolved with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__486; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__487; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__488 } -> (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder dtb__488) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) ours)) dtb__487) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let preparedAux = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces) in (let start = (Driver_dDt_dElabStart.v_depStartOf deps) in ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf start)) (B_dData_dTuple_dOps.v_secondOf start)) termRecords) preparedAux) decls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas prog)) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (((v_checkDtProgramOf allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))))) (fun (_u : int) -> (let warns = ((B_dData_dList.v_append dtb__486) (Elab_dTypes.v_dtProgWarnings prog)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = warns; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = prog; f_CheckedPackage_checkedModules = dtb__488; f_CheckedPackage_checkedEntryDecls = dtb__487; f_CheckedPackage_checkedInherited = (v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = warns } })))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 405 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces = (fun (dtb_u_u1812 : string) (dtb_u_u1813 : string) (dtb_u_u1814 : string) (dtb_u_u1819 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1820 : string) (dtb_u_u1821 : string) (dtb_u_u1822 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u1823 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1822)))) else 0) in (Obj.repr ((fun (dtb_u_u1828 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1831 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1812) dtb_u_u1819) dtb_u_u1820) dtb_u_u1821) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1822)) dtb_u_u1828) in (match dtb_u_u1831 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1832) -> (let dtb_u_u1834 = (Base_dDiag.C_Check_ErrC (dtb_u_u1832)) in dtb_u_u1834)
  | Base_dDiag.C_Check_OkC (dtb_u_u1836) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1819)) dtb_u_u1836) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1837; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1838 } -> (let dtb_u_u1839 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1819)) dtb_u_u1838) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1822)) in (let dtb_u_u1840 = (if ((B_dData_dList.v_length dtb_u_u1839) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1839))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1839) = 0) then (let dtb_u_u1842 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1819)) ((v_preloadKeepOf dtb_u_u1822) dtb_u_u1838)) dtb_u_u1837) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1844) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1844))
  | Base_dDiag.C_Check_OkC (dtb_u_u1845) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1819)) (v_resolvedParts dtb_u_u1845)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1822))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1846) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1846))
  | Base_dDiag.C_Check_OkC (dtb_u_u1847) -> (match ((((v_dtCheckOursParts dtb_u_u1819) dtb_u_u1845) dtb_u_u1847) dtb_u_u1822) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1848) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1848))
  | Base_dDiag.C_Check_OkC (dtb_u_u1849) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1849)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1842) else ((Obj.magic ((((((v_dtCheckSource dtb_u_u1812) dtb_u_u1813) dtb_u_u1814) dtb_u_u1819) dtb_u_u1820) dtb_u_u1821)) dtb_u_u1828))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 405 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1823 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u1831 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u1831 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1832) -> (let dtb_u_u1834 = (Base_dDiag.C_Check_ErrC (dtb_u_u1832)) in dtb_u_u1834)
  | Base_dDiag.C_Check_OkC (dtb_u_u1836) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1836) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1837; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1838 } -> (let dtb_u_u1839 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1838) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ifaces)) in (let dtb_u_u1840 = (if ((B_dData_dList.v_length dtb_u_u1839) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1839))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1839) = 0) then (let dtb_u_u1842 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1838)) dtb_u_u1837) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1844) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1844))
  | Base_dDiag.C_Check_OkC (dtb_u_u1845) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1845)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1846) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1846))
  | Base_dDiag.C_Check_OkC (dtb_u_u1847) -> (match ((((v_dtCheckOursParts ctx) dtb_u_u1845) dtb_u_u1847) ifaces) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1848) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1848))
  | Base_dDiag.C_Check_OkC (dtb_u_u1849) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1849)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1842) else ((Obj.magic ((((((v_dtCheckSource nFs) nEnv) nProcess) ctx) label) source)) _u_ueffTok))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1268 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceChecked = (fun (dtb_u_u1850 : string) (dtb_u_u1851 : string) (dtb_u_u1852 : string) (dtb_u_u1857 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1858 : string) (dtb_u_u1859 : string) -> (Obj.repr ((fun (dtb_u_u1864 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1867 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u1850) dtb_u_u1857) dtb_u_u1858) dtb_u_u1859) dtb_u_u1864) in (match dtb_u_u1867 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1868) -> (let dtb_u_u1870 = (Base_dDiag.C_Check_ErrC (dtb_u_u1868)) in dtb_u_u1870)
  | Base_dDiag.C_Check_OkC (dtb_u_u1872) -> (let dtb_u_u1880 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1864) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1857)) (let dtb_u_u1882 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1857)) dtb_u_u1872) in (Obj.repr ((fun (dtb_u_u1883 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1882)))))) dtb_u_u1864))
  | _ -> failwith "DT: impossible branch"
))))))

# 1268 "Vuna/Compiler/Driver/Dt.vuna"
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

# 1505 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetWithIfacesParts = (fun (dtb_u_u1914 : string) (dtb_u_u1915 : string) (dtb_u_u1916 : string) (dtb_u_u1921 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1922 : t_CheckTarget) (dtb_u_u1923 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1928 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1931 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect dtb_u_u1914) dtb_u_u1915) dtb_u_u1916) dtb_u_u1921) dtb_u_u1922) dtb_u_u1923) dtb_u_u1928) in (let dtb_u_u1933 = (match dtb_u_u1931 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1935) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1935))
  | Base_dDiag.C_Check_OkC (dtb_u_u1936) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1921)) (v_resolvedParts dtb_u_u1936)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1923))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1937) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1937))
  | Base_dDiag.C_Check_OkC (dtb_u_u1938) -> ((Base_dCommon.v_bind ((((v_dtCheckOursParts dtb_u_u1921) dtb_u_u1936) dtb_u_u1938) dtb_u_u1923)) (fun (dtb_u_u1939 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair dtb_u_u1921) dtb_u_u1939)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1933))))))

# 1505 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetWithIfacesParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1931 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) target) ifaces) _u_ueffTok) in (let dtb_u_u1933 = (match dtb_u_u1931 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1935) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1935))
  | Base_dDiag.C_Check_OkC (dtb_u_u1936) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1936)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1937) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1937))
  | Base_dDiag.C_Check_OkC (dtb_u_u1938) -> ((Base_dCommon.v_bind ((((v_dtCheckOursParts ctx) dtb_u_u1936) dtb_u_u1938) ifaces)) (fun (dtb_u_u1939 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) dtb_u_u1939)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1933)))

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

# 77 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteKind = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__544; f_PreparedTestEntry_pteOutput = dtb__545; f_PreparedTestEntry_pteParts = dtb__546; f_PreparedTestEntry_pteIfaces = dtb__547; f_PreparedTestEntry_pteChecked = dtb__548 } -> dtb__544
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteOutput = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__549; f_PreparedTestEntry_pteOutput = dtb__550; f_PreparedTestEntry_pteParts = dtb__551; f_PreparedTestEntry_pteIfaces = dtb__552; f_PreparedTestEntry_pteChecked = dtb__553 } -> dtb__550
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteParts = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__554; f_PreparedTestEntry_pteOutput = dtb__555; f_PreparedTestEntry_pteParts = dtb__556; f_PreparedTestEntry_pteIfaces = dtb__557; f_PreparedTestEntry_pteChecked = dtb__558 } -> dtb__556
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteIfaces = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__559; f_PreparedTestEntry_pteOutput = dtb__560; f_PreparedTestEntry_pteParts = dtb__561; f_PreparedTestEntry_pteIfaces = dtb__562; f_PreparedTestEntry_pteChecked = dtb__563 } -> dtb__562
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteChecked = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__564; f_PreparedTestEntry_pteOutput = dtb__565; f_PreparedTestEntry_pteParts = dtb__566; f_PreparedTestEntry_pteIfaces = dtb__567; f_PreparedTestEntry_pteChecked = dtb__568 } -> dtb__568
  | _ -> failwith "DT: impossible branch"
))

# 571 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaId = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__569; f_GenMeta_genMetaName = dtb__570; f_GenMeta_genMetaKind = dtb__571 } -> dtb__569
  | _ -> failwith "DT: impossible branch"
))

# 572 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaName = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__572; f_GenMeta_genMetaName = dtb__573; f_GenMeta_genMetaKind = dtb__574 } -> dtb__573
  | _ -> failwith "DT: impossible branch"
))

# 573 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaKind = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__575; f_GenMeta_genMetaName = dtb__576; f_GenMeta_genMetaKind = dtb__577 } -> dtb__577
  | _ -> failwith "DT: impossible branch"
))

# 983 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheKey = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__578; f_AuxCache_auxCacheDecls = dtb__579; f_AuxCache_auxCacheStart = dtb__580; f_AuxCache_auxCacheDepCps = dtb__581; f_AuxCache_auxCacheCleanCps = dtb__582 } -> dtb__578
  | _ -> failwith "DT: impossible branch"
))

# 984 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheDecls = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__583; f_AuxCache_auxCacheDecls = dtb__584; f_AuxCache_auxCacheStart = dtb__585; f_AuxCache_auxCacheDepCps = dtb__586; f_AuxCache_auxCacheCleanCps = dtb__587 } -> dtb__584
  | _ -> failwith "DT: impossible branch"
))

# 985 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheStart = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__588; f_AuxCache_auxCacheDecls = dtb__589; f_AuxCache_auxCacheStart = dtb__590; f_AuxCache_auxCacheDepCps = dtb__591; f_AuxCache_auxCacheCleanCps = dtb__592 } -> dtb__590
  | _ -> failwith "DT: impossible branch"
))

# 986 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheDepCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__593; f_AuxCache_auxCacheDecls = dtb__594; f_AuxCache_auxCacheStart = dtb__595; f_AuxCache_auxCacheDepCps = dtb__596; f_AuxCache_auxCacheCleanCps = dtb__597 } -> dtb__596
  | _ -> failwith "DT: impossible branch"
))

# 987 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheCleanCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__598; f_AuxCache_auxCacheDecls = dtb__599; f_AuxCache_auxCacheStart = dtb__600; f_AuxCache_auxCacheDepCps = dtb__601; f_AuxCache_auxCacheCleanCps = dtb__602 } -> dtb__602
  | _ -> failwith "DT: impossible branch"
))

# 1024 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartEc = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__603; f_DtIncrSetup_dsStartGlobals = dtb__604; f_DtIncrSetup_dsTermRecords = dtb__605; f_DtIncrSetup_dsPrepared = dtb__606; f_DtIncrSetup_dsDecls = dtb__607; f_DtIncrSetup_dsWarns = dtb__608; f_DtIncrSetup_dsDepCps = dtb__609; f_DtIncrSetup_dsCleanCps = dtb__610; f_DtIncrSetup_dsNext = dtb__611 } -> dtb__603
  | _ -> failwith "DT: impossible branch"
))

# 1025 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartGlobals = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__612; f_DtIncrSetup_dsStartGlobals = dtb__613; f_DtIncrSetup_dsTermRecords = dtb__614; f_DtIncrSetup_dsPrepared = dtb__615; f_DtIncrSetup_dsDecls = dtb__616; f_DtIncrSetup_dsWarns = dtb__617; f_DtIncrSetup_dsDepCps = dtb__618; f_DtIncrSetup_dsCleanCps = dtb__619; f_DtIncrSetup_dsNext = dtb__620 } -> dtb__613
  | _ -> failwith "DT: impossible branch"
))

# 1026 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsTermRecords = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__621; f_DtIncrSetup_dsStartGlobals = dtb__622; f_DtIncrSetup_dsTermRecords = dtb__623; f_DtIncrSetup_dsPrepared = dtb__624; f_DtIncrSetup_dsDecls = dtb__625; f_DtIncrSetup_dsWarns = dtb__626; f_DtIncrSetup_dsDepCps = dtb__627; f_DtIncrSetup_dsCleanCps = dtb__628; f_DtIncrSetup_dsNext = dtb__629 } -> dtb__623
  | _ -> failwith "DT: impossible branch"
))

# 1027 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsPrepared = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__630; f_DtIncrSetup_dsStartGlobals = dtb__631; f_DtIncrSetup_dsTermRecords = dtb__632; f_DtIncrSetup_dsPrepared = dtb__633; f_DtIncrSetup_dsDecls = dtb__634; f_DtIncrSetup_dsWarns = dtb__635; f_DtIncrSetup_dsDepCps = dtb__636; f_DtIncrSetup_dsCleanCps = dtb__637; f_DtIncrSetup_dsNext = dtb__638 } -> dtb__633
  | _ -> failwith "DT: impossible branch"
))

# 1028 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDecls = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__639; f_DtIncrSetup_dsStartGlobals = dtb__640; f_DtIncrSetup_dsTermRecords = dtb__641; f_DtIncrSetup_dsPrepared = dtb__642; f_DtIncrSetup_dsDecls = dtb__643; f_DtIncrSetup_dsWarns = dtb__644; f_DtIncrSetup_dsDepCps = dtb__645; f_DtIncrSetup_dsCleanCps = dtb__646; f_DtIncrSetup_dsNext = dtb__647 } -> dtb__643
  | _ -> failwith "DT: impossible branch"
))

# 1029 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsWarns = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__648; f_DtIncrSetup_dsStartGlobals = dtb__649; f_DtIncrSetup_dsTermRecords = dtb__650; f_DtIncrSetup_dsPrepared = dtb__651; f_DtIncrSetup_dsDecls = dtb__652; f_DtIncrSetup_dsWarns = dtb__653; f_DtIncrSetup_dsDepCps = dtb__654; f_DtIncrSetup_dsCleanCps = dtb__655; f_DtIncrSetup_dsNext = dtb__656 } -> dtb__653
  | _ -> failwith "DT: impossible branch"
))

# 1030 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDepCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__657; f_DtIncrSetup_dsStartGlobals = dtb__658; f_DtIncrSetup_dsTermRecords = dtb__659; f_DtIncrSetup_dsPrepared = dtb__660; f_DtIncrSetup_dsDecls = dtb__661; f_DtIncrSetup_dsWarns = dtb__662; f_DtIncrSetup_dsDepCps = dtb__663; f_DtIncrSetup_dsCleanCps = dtb__664; f_DtIncrSetup_dsNext = dtb__665 } -> dtb__663
  | _ -> failwith "DT: impossible branch"
))

# 1031 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsCleanCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__666; f_DtIncrSetup_dsStartGlobals = dtb__667; f_DtIncrSetup_dsTermRecords = dtb__668; f_DtIncrSetup_dsPrepared = dtb__669; f_DtIncrSetup_dsDecls = dtb__670; f_DtIncrSetup_dsWarns = dtb__671; f_DtIncrSetup_dsDepCps = dtb__672; f_DtIncrSetup_dsCleanCps = dtb__673; f_DtIncrSetup_dsNext = dtb__674 } -> dtb__673
  | _ -> failwith "DT: impossible branch"
))

# 1032 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsNext = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__675; f_DtIncrSetup_dsStartGlobals = dtb__676; f_DtIncrSetup_dsTermRecords = dtb__677; f_DtIncrSetup_dsPrepared = dtb__678; f_DtIncrSetup_dsDecls = dtb__679; f_DtIncrSetup_dsWarns = dtb__680; f_DtIncrSetup_dsDepCps = dtb__681; f_DtIncrSetup_dsCleanCps = dtb__682; f_DtIncrSetup_dsNext = dtb__683 } -> dtb__683
  | _ -> failwith "DT: impossible branch"
))

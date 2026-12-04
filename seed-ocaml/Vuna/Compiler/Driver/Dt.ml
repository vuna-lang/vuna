open Vuna_runtime
type t_CheckedPackage = { f_CheckedPackage_checkedProgram : Elab_dTypes.t_DtProgram; f_CheckedPackage_checkedModules : Loader_dModules.t_Module B_dData_dList.t_List; f_CheckedPackage_checkedEntryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_CheckedPackage_checkedInherited : string B_dData_dList.t_List; f_CheckedPackage_checkedWarnings : Base_dDiag.t_Diagnostic B_dData_dList.t_List }
and t_PreparedTestEntry = { f_PreparedTestEntry_pteKind : string; f_PreparedTestEntry_pteOutput : string; f_PreparedTestEntry_pteParts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2; f_PreparedTestEntry_pteIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List; f_PreparedTestEntry_pteChecked : t_CheckedPackage }
and t_CheckTarget = C_CheckTarget_TargetEntry of (string) | C_CheckTarget_TargetEntryNoExports of (string) | C_CheckTarget_TargetModules of (string B_dData_dList.t_List)
and t_GenMeta = { f_GenMeta_genMetaId : int; f_GenMeta_genMetaName : string; f_GenMeta_genMetaKind : Core_dTerm.t_Term }
and t_AuxCache = { f_AuxCache_auxCacheKey : string; f_AuxCache_auxCacheDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_AuxCache_auxCacheStart : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2; f_AuxCache_auxCacheDepCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_AuxCache_auxCacheCleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List }
and t_DtIncrSetup = { f_DtIncrSetup_dsStartEc : Elab_dTypes.t_Ec; f_DtIncrSetup_dsStartGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_DtIncrSetup_dsTermRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List; f_DtIncrSetup_dsPrepared : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List; f_DtIncrSetup_dsDepCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_DtIncrSetup_dsCleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_DtIncrSetup_dsNext : t_AuxCache B_dData_dMaybe.t_Maybe }

# 96 "Vuna/Compiler/Driver/Dt.vuna"
let v_targetSubject = (fun (mc0 : t_CheckTarget) -> (match mc0 with
  | C_CheckTarget_TargetModules (dtb__0) -> ((B_dData_dString.v_join "\n") dtb__0)
  | C_CheckTarget_TargetEntryNoExports (dtb__1) -> dtb__1
  | C_CheckTarget_TargetEntry (dtb__2) -> dtb__2
  | _ -> failwith "DT: impossible branch"
))

# 102 "Vuna/Compiler/Driver/Dt.vuna"
let v_targetSubjectKind = (fun (mc0 : t_CheckTarget) -> (match mc0 with
  | C_CheckTarget_TargetModules (dtb__3) -> "check-lib"
  | C_CheckTarget_TargetEntryNoExports (dtb__4) -> "check"
  | C_CheckTarget_TargetEntry (dtb__5) -> "check"
  | _ -> failwith "DT: impossible branch"
))

# 111 "Vuna/Compiler/Driver/Dt.vuna"
let v_instSymsOf = (fun (program : Elab_dTypes.t_DtProgram) -> ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Elab_dTypes.v_dtProgInsts program)))

# 116 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtProjectDecls = (fun (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> ((Loader_dModules.v_moduleTopoDecls (B_dData_dTuple_dOps.v_firstOf parts)) (B_dData_dTuple_dOps.v_secondOf parts)))

# 145 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadParts = (fun (dtb_u_u11 : string) (dtb_u_u12 : string) (dtb_u_u13 : string) (dtb_u_u18 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u19 : t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u24 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u27 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u24) in (let dtb_u_u33 = Obj.obj ((match dtb_u_u19 with
  | C_CheckTarget_TargetEntry (dtb_u_u35) -> (((Loader_dFlatten.v_loadProject dtb_u_u11) dtb_u_u18) dtb_u_u35)
  | C_CheckTarget_TargetEntryNoExports (dtb_u_u36) -> ((((Loader_dFlatten.v_loadProjectWithPreloadedNoExports dtb_u_u11) dtb_u_u18) dtb_u_u36) B_dData_dList.C_List_Nil)
  | C_CheckTarget_TargetModules (dtb_u_u37) -> (((Loader_dFlatten.v_loadProjectModules dtb_u_u11) dtb_u_u18) dtb_u_u37)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u38 = (dtb_u_u33 dtb_u_u24) in (match dtb_u_u38 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u39) -> (let dtb_u_u41 = (Base_dDiag.C_Check_ErrC (dtb_u_u39)) in dtb_u_u41)
  | Base_dDiag.C_Check_OkC (dtb_u_u43) -> (let dtb_u_u51 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u24) in (let dtb_u_u53 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u18)) dtb_u_u43) in dtb_u_u53))
  | _ -> failwith "DT: impossible branch"
))))))))

# 145 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) _u_ueffTok -> (let dtb_u_u27 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u33 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u35) -> (((Loader_dFlatten.v_loadProject nFs) ctx) dtb_u_u35)
  | C_CheckTarget_TargetEntryNoExports (dtb_u_u36) -> ((((Loader_dFlatten.v_loadProjectWithPreloadedNoExports nFs) ctx) dtb_u_u36) B_dData_dList.C_List_Nil)
  | C_CheckTarget_TargetModules (dtb_u_u37) -> (((Loader_dFlatten.v_loadProjectModules nFs) ctx) dtb_u_u37)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u38 = (dtb_u_u33 _u_ueffTok) in (match dtb_u_u38 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u39) -> (let dtb_u_u41 = (Base_dDiag.C_Check_ErrC (dtb_u_u39)) in dtb_u_u41)
  | Base_dDiag.C_Check_OkC (dtb_u_u43) -> (let dtb_u_u51 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u53 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u43) in dtb_u_u53))
  | _ -> failwith "DT: impossible branch"
)))))

# 253 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealSpan = { Base_dSource.f_Span_spanFile = "<seal>"; Base_dSource.f_Span_spanStartLine = 1; Base_dSource.f_Span_spanStartCol = 1; Base_dSource.f_Span_spanEndLine = 1; Base_dSource.f_Span_spanEndCol = 1; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }

# 256 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_opaqueSigType = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__17, dtb__18) -> (match dtb__17 with
  | Frontend_dAst.C_Decl_DSig (dtb__19, dtb__20, dtb__21, dtb__22) -> (if (dtb__19 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__21)) else ((v_opaqueSigType mc0) dtb__18))
  | _ -> ((v_opaqueSigType mc0) dtb__18)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 244 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealDeclOf = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (name : string) -> (let ty = (match ((v_opaqueSigType name) decls) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__23) -> dtb__23
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar ("Type", (Frontend_dAst.v_detachedNodeRef v_sealSpan)))
  | _ -> failwith "DT: impossible branch"
) in (Frontend_dAst.C_Decl_DAxiom (("vuna_seal_" ^ name), ty, (Frontend_dAst.v_detachedNodeRef v_sealSpan)))))

# 233 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_sealAbstractAfter = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__24, dtb__25) -> (match dtb__24 with
  | Frontend_dAst.C_Decl_DFun (dtb__26, dtb__27, dtb__28, dtb__29) -> (if ((B_dData_dList.v_memName dtb__26) mc1) then (B_dData_dList.C_List__x58__x58_ (dtb__24, (B_dData_dList.C_List__x58__x58_ (((v_sealDeclOf (B_dData_dList.C_List__x58__x58_ (dtb__24, dtb__25))) dtb__26), ((v_sealAbstractAfter dtb__25) mc1))))) else (B_dData_dList.C_List__x58__x58_ (dtb__24, ((v_sealAbstractAfter dtb__25) mc1))))
  | _ -> (B_dData_dList.C_List__x58__x58_ (dtb__24, ((v_sealAbstractAfter dtb__25) mc1)))
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 223 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealModule = (fun (m : Loader_dModules.t_Module) -> (let decls = (Loader_dModules.v_moduleDeclsOf m) in (let names = (Loader_dModules.v_moduleOpaqueOf m) in (let abstracts = ((B_dData_dList.v_map Loader_dFlatten.v_opaqueBaseName) ((B_dData_dList.v_filter Loader_dFlatten.v_isAbstractOpaqueName) names)) in (let opaques = ((B_dData_dList.v_map Loader_dFlatten.v_opaqueBaseName) ((B_dData_dList.v_filter (fun (n : string) -> (B_dData_dBool.v_not (Loader_dFlatten.v_isAbstractOpaqueName n)))) names)) in (let body = ((v_sealAbstractAfter decls) abstracts) in ((B_dData_dList.v_append body) ((B_dData_dList.v_map (v_sealDeclOf decls)) opaques))))))))

# 219 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealOpaqueDecls = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) (Loader_dModules.v_moduleTopoOrder modules))) entryDecls))

# 292 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSourceHasModuleHeader = (fun (path : string) (text : string) -> (match ((Frontend_dParser.v_parseSource path) text) with
  | Base_dDiag.C_Check_ErrC (dtb__30) -> false
  | Base_dDiag.C_Check_OkC (dtb__31) -> (let nd_uscrut4 = dtb__31 in (match nd_uscrut4 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb__32; Frontend_dAst.f_SourceFile_sourceFileImports = dtb__33; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb__34; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb__35; Frontend_dAst.f_SourceFile_sourceFileExports = dtb__36; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb__37; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb__38 } -> (match dtb__32 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__39) -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 285 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFileHasModuleHeader = (fun (dtb_u_u97 : string) (dtb_u_u98 : string) (dtb_u_u99 : string) (dtb_u_u104 : string) -> (Obj.repr ((fun (dtb_u_u109 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u112 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u97) dtb_u_u104) dtb_u_u109) in (let dtb_u_u114 = ((v_dtSourceHasModuleHeader dtb_u_u104) dtb_u_u112) in dtb_u_u114))))))

# 285 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFileHasModuleHeader_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (path : string) _u_ueffTok -> (let dtb_u_u112 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u114 = ((v_dtSourceHasModuleHeader path) dtb_u_u112) in dtb_u_u114)))

# 314 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalFile = (fun (dtb_u_u116 : string) (dtb_u_u117 : string) (dtb_u_u118 : string) (dtb_u_u123 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u124 : string) -> (Obj.repr ((fun (dtb_u_u129 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u132 = ((((((v_dtLoadParts_u_udirect dtb_u_u116) dtb_u_u117) dtb_u_u118) dtb_u_u123) (C_CheckTarget_TargetEntry (dtb_u_u124))) dtb_u_u129) in (let dtb_u_u134 = (match dtb_u_u132 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u136) -> (Base_dDiag.C_Check_ErrC (dtb_u_u136))
  | Base_dDiag.C_Check_OkC (dtb_u_u137) -> (match dtb_u_u137 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u138; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u139; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u140 } -> (let dtb_u_u141 = ((v_sealOpaqueDecls dtb_u_u140) dtb_u_u139) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u141)) Driver_dDt_dInterp.v_evalDtMain))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u134))))))

# 314 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u132 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u134 = (match dtb_u_u132 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u136) -> (Base_dDiag.C_Check_ErrC (dtb_u_u136))
  | Base_dDiag.C_Check_OkC (dtb_u_u137) -> (match dtb_u_u137 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u138; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u139; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u140 } -> (let dtb_u_u141 = ((v_sealOpaqueDecls dtb_u_u140) dtb_u_u139) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u141)) Driver_dDt_dInterp.v_evalDtMain))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u134)))

# 403 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_missingDepModules = (fun (mc0 : string) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__49, dtb__50) -> (if (if ((Loader_dModules.v_modulePackageOf dtb__49) <> mc0) then (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb__49)) mc2)) false) else false) then (B_dData_dList.C_List__x58__x58_ ((Loader_dModules.v_moduleNameOf dtb__49), (((v_missingDepModules mc0) dtb__50) mc2))) else (((v_missingDepModules mc0) dtb__50) mc2))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 643 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_allocMetas = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Elab_dTypes.t_Ec) (mc2 : int B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__51, dtb__52) -> (match ((Elab_dTypes.v_newMeta mc0) mc1) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__53; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__54 } -> (match (((v_allocMetas mc0) dtb__54) dtb__52) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__55; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__56 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__53, dtb__55)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__56 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 651 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_buildPi = (fun (mc0 : Core_dTerm.t_Term B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__57, dtb__58) -> (Core_dTerm.C_Term_TPi ("_", false, Core_dTerm.C_Rig_RigOmega, dtb__57, ((v_buildPi dtb__58) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 630 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_allocTelescopes = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Elab_dTypes.t_Ec) (mc2 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__59, dtb__60) -> (match dtb__59 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__61; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__62 } -> (match (((v_allocMetas mc0) mc1) ((B_dData_dList.v_range 0) dtb__62)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__63; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__64 } -> (match (((v_allocMetas mc0) dtb__64) ((B_dData_dList.v_range 0) 1)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__65; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__66 } -> (let nd_uscrut18 = dtb__65 in (match nd_uscrut18 with
  | B_dData_dList.C_List__x58__x58_ (dtb__67, dtb__68) -> (match dtb__68 with
  | B_dData_dList.C_List_Nil -> (match (((v_allocTelescopes mc0) dtb__66) dtb__60) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__69; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__70 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__61; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_buildPi dtb__63) dtb__67) }, dtb__69)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__70 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__66 }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__66 }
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

# 665 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findDtDef = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__71, dtb__72) -> (if ((Elab_dTypes.v_dtDefName dtb__71) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__71)) else ((v_findDtDef mc0) dtb__72))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 728 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_pickFreshName = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : int B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__73, dtb__74) -> (let cand = (if (dtb__73 = 0) then mc0 else (String.concat "" [mc0; "_"; (string_of_int dtb__73)])) in (if ((B_dData_dList.v_memName cand) mc1) then (((v_pickFreshName mc0) mc1) dtb__74) else cand))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 725 "Vuna/Compiler/Driver/Dt.vuna"
let v_freshMetaName = (fun (base : string) (taken : string B_dData_dList.t_List) -> (((v_pickFreshName base) taken) (B_dData_dList.C_List__x58__x58_ (0, ((B_dData_dList.v_range 1) 64)))))

# 737 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_substGenMetas = (fun (mc0 : Core_dTerm.t_Term) (mc1 : t_GenMeta B_dData_dList.t_List) (mc2 : int) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__75, dtb__76) -> ((((v_substGenMetas ((((Core_dTerm.v_substMetaVar (dtb__75).f_GenMeta_genMetaId) (dtb__75).f_GenMeta_genMetaName) ((mc2 + 1) - mc3)) mc0)) dtb__76) (mc2 + 1)) mc3)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 742 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_wrapGenMetas = (fun (mc0 : t_GenMeta B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__77, dtb__78) -> (Core_dTerm.C_Term_TPi ((dtb__77).f_GenMeta_genMetaName, true, Core_dTerm.C_Rig_RigOmega, (dtb__77).f_GenMeta_genMetaKind, ((v_wrapGenMetas dtb__78) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 749 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_kindArrows = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__79, dtb__80) -> (Core_dTerm.C_Term_TPi ("_", false, Core_dTerm.C_Rig_RigOmega, (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)), (v_kindArrows dtb__80)))
  | B_dData_dList.C_List_Nil -> (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero))
  | _ -> failwith "DT: impossible branch"
))

# 746 "Vuna/Compiler/Driver/Dt.vuna"
let v_kindOfArity = (fun (k : int) -> (v_kindArrows ((B_dData_dList.v_range 0) k)))

# 754 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_metaIdsOf = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TIf (dtb__81, dtb__82, dtb__83) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__81)) ((B_dData_dList.v_append (v_metaIdsOf dtb__82)) (v_metaIdsOf dtb__83)))
  | Core_dTerm.C_Term_TCase (dtb__84, dtb__85) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__84)) ((B_dData_dList.v_concatMap v_metaIdsOfAlt) dtb__85))
  | Core_dTerm.C_Term_TCon (dtb__86, dtb__87) -> (v_metaIdsOfArgs dtb__87)
  | Core_dTerm.C_Term_TApp (dtb__88, dtb__89, dtb__90, dtb__91) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__88)) (v_metaIdsOf dtb__89))
  | Core_dTerm.C_Term_TLam (dtb__92, dtb__93, dtb__94, dtb__95, dtb__96) -> (let tys = (let nd_uscrut6 = dtb__94 in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__97) -> (match dtb__97 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__98; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__99; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__100 } -> ((B_dData_dList.v_append (v_metaIdsOfMaybe dtb__99)) (v_metaIdsOfMaybe dtb__100))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)) in ((B_dData_dList.v_append tys) (v_metaIdsOf dtb__96)))
  | Core_dTerm.C_Term_TPi (dtb__101, dtb__102, dtb__103, dtb__104, dtb__105) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__104)) (v_metaIdsOf dtb__105))
  | Core_dTerm.C_Term_TMeta (dtb__106) -> (B_dData_dList.C_List__x58__x58_ (dtb__106, B_dData_dList.C_List_Nil))
  | _ -> B_dData_dList.C_List_Nil
))
# 770 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfMaybe = (fun (mc0 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__107) -> (v_metaIdsOf dtb__107)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 774 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfArgs = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__108, dtb__109) -> (match dtb__108 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__110; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__111 } -> ((B_dData_dList.v_append (v_metaIdsOf dtb__110)) (v_metaIdsOfArgs dtb__109))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 778 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfAlt = (fun (mc0 : Core_dTerm.t_CaseAlt) -> (match mc0 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__112; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__113; Core_dTerm.f_CaseAlt_caseAltBody = dtb__114 } -> (v_metaIdsOf dtb__114)
  | _ -> failwith "DT: impossible branch"
))

# 781 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_dedupInts = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__115, dtb__116) -> (if ((Elab_dMeta.v_memMetaId dtb__115) dtb__116) then (v_dedupInts dtb__116) else (B_dData_dList.C_List__x58__x58_ (dtb__115, (v_dedupInts dtb__116))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 818 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_headIsMeta = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TMeta (dtb__117) -> (mc0 = dtb__117)
  | Core_dTerm.C_Term_TApp (dtb__118, dtb__119, dtb__120, dtb__121) -> ((v_headIsMeta mc0) dtb__118)
  | _ -> false
))

# 823 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_spineLen = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__122, dtb__123, dtb__124, dtb__125) -> (1 + (v_spineLen dtb__122))
  | _ -> 0
))

# 815 "Vuna/Compiler/Driver/Dt.vuna"
let v_applyArity = (fun (m : int) (t : Core_dTerm.t_Term) -> (if ((v_headIsMeta m) t) then (v_spineLen t) else 0))

# 827 "Vuna/Compiler/Driver/Dt.vuna"
let v_imax = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 786 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_maxMetaArity = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TIf (dtb__126, dtb__127, dtb__128) -> ((v_imax ((v_maxMetaArity mc0) dtb__126)) ((v_imax ((v_maxMetaArity mc0) dtb__127)) ((v_maxMetaArity mc0) dtb__128)))
  | Core_dTerm.C_Term_TCase (dtb__129, dtb__130) -> ((v_imax ((v_maxMetaArity mc0) dtb__129)) ((v_maxMetaArityAlts mc0) dtb__130))
  | Core_dTerm.C_Term_TCon (dtb__131, dtb__132) -> ((v_maxMetaArityArgs mc0) dtb__132)
  | Core_dTerm.C_Term_TLam (dtb__133, dtb__134, dtb__135, dtb__136, dtb__137) -> (let tys = (let nd_uscrut7 = dtb__135 in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__138) -> (match dtb__138 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__139; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__140; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__141 } -> ((v_imax ((v_maxMetaArityMaybe mc0) dtb__140)) ((v_maxMetaArityMaybe mc0) dtb__141))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
)) in ((v_imax tys) ((v_maxMetaArity mc0) dtb__137)))
  | Core_dTerm.C_Term_TPi (dtb__142, dtb__143, dtb__144, dtb__145, dtb__146) -> ((v_imax ((v_maxMetaArity mc0) dtb__145)) ((v_maxMetaArity mc0) dtb__146))
  | Core_dTerm.C_Term_TApp (dtb__147, dtb__148, dtb__149, dtb__150) -> ((v_imax ((v_applyArity mc0) (Core_dTerm.C_Term_TApp (dtb__147, dtb__148, dtb__149, dtb__150)))) ((v_imax ((v_maxMetaArity mc0) dtb__147)) ((v_maxMetaArity mc0) dtb__148)))
  | _ -> 0
))
# 803 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityMaybe = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__151) -> ((v_maxMetaArity mc0) dtb__151)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))
# 807 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityArgs = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__152, dtb__153) -> (match dtb__152 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__154; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__155 } -> ((v_imax ((v_maxMetaArity mc0) dtb__154)) ((v_maxMetaArityArgs mc0) dtb__153))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 811 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityAlts = (fun (mc0 : int) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__156, dtb__157) -> ((v_imax ((v_maxMetaArity mc0) (Core_dTerm.v_caseAltBody dtb__156))) ((v_maxMetaArityAlts mc0) dtb__157))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 717 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_buildGenMetas = (fun (mc0 : int B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : int) (mc3 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__158, dtb__159) -> (let name = ((v_freshMetaName ("t" ^ (string_of_int mc2))) mc1) in (let kind = (v_kindOfArity ((v_maxMetaArity dtb__158) mc3)) in (B_dData_dList.C_List__x58__x58_ ({ f_GenMeta_genMetaId = dtb__158; f_GenMeta_genMetaName = name; f_GenMeta_genMetaKind = kind }, ((((v_buildGenMetas dtb__159) (B_dData_dList.C_List__x58__x58_ (name, mc1))) (mc2 + 1)) mc3)))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 830 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_listLen = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__160, dtb__161) -> (1 + (v_listLen dtb__161))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 622 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findArity = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__162, dtb__163) -> (match dtb__162 with
  | Frontend_dAst.C_Decl_DFun (dtb__164, dtb__165, dtb__166, dtb__167) -> (if (dtb__164 = mc0) then (B_dData_dMaybe.C_Maybe_Just ((v_listLen dtb__165))) else ((v_findArity mc0) dtb__163))
  | _ -> ((v_findArity mc0) dtb__163)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 614 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_aritiesOf = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__168, dtb__169) -> (match ((v_findArity dtb__168) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err (String.concat "" ["\232\135\170\229\138\168\231\173\190\229\144\141\239\188\154\230\137\190\228\184\141\229\136\176\229\174\154\228\185\137 "; dtb__168; "\239\188\136\233\156\128\232\166\129 DFun\239\188\137"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__170) -> ((Base_dCommon.v_bind ((v_aritiesOf dtb__169) mc1)) (fun (more : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__168; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__170 }, more))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 701 "Vuna/Compiler/Driver/Dt.vuna"
let v_generalizeSignature = (fun (ty : Core_dTerm.t_Term) (taken : string B_dData_dList.t_List) -> (let metas = (v_dedupInts (v_metaIdsOf ty)) in (if ((B_dData_dList.v_length metas) = 0) then (Base_dDiag.C_Check_OkC ((Core_dTerm.v_showTypeSig ty))) else (if ((B_dData_dList.v_length metas) > 8) then (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\231\154\132\231\177\187\229\158\139\229\143\130\230\149\176\232\182\133\232\191\135 8 \228\184\170\239\188\140\232\175\183\229\133\136\229\134\153\231\177\187\229\158\139\231\173\190\229\144\141") else (let entries = ((((v_buildGenMetas metas) taken) 0) ty) in (let total = (v_listLen entries) in (let body = ((((v_substGenMetas ty) entries) 0) total) in (let sigText = (Core_dTerm.v_showTypeSig ((v_wrapGenMetas entries) body)) in (if ((B_dData_dString.v_contains "?") sigText) then (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\231\154\132\231\187\147\230\158\156\228\187\141\229\144\171\230\156\170\232\167\163\229\133\131\229\143\152\233\135\143\239\188\140\232\175\183\229\133\136\229\134\153\231\177\187\229\158\139\231\173\190\229\144\141") else (Base_dDiag.C_Check_OkC (sigText)))))))))))

# 655 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_inferEachType = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Elab_dTypes.t_DtProgram) (mc2 : Elab_dTypes.t_Ec) (mc3 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__171, dtb__172) -> (match ((v_findDtDef dtb__171) (Elab_dTypes.v_dtProgDefs mc1)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err ("\232\135\170\229\138\168\231\173\190\229\144\141\239\188\154\231\178\190\229\140\150\231\187\147\230\158\156\233\135\140\230\137\190\228\184\141\229\136\176\229\174\154\228\185\137 " ^ dtb__171))
  | B_dData_dMaybe.C_Maybe_Just (dtb__173) -> ((Base_dCommon.v_bind ((v_generalizeSignature (((Elab_dMeta.v_zonkTerm mc2) 0) (Elab_dTypes.v_dtDefType dtb__173))) mc3)) (fun (sigText : string) -> ((Base_dCommon.v_bind ((((v_inferEachType dtb__172) mc1) mc2) mc3)) (fun (more : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__171; B_dData_dTuple.f_Tuple2_t2_u1 = sigText }, more))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 873 "Vuna/Compiler/Driver/Dt.vuna"
let v_replExprName = "vuna_repl_expr"

# 877 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitReplExpr = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let nd_uscrut1 = (B_dData_dList.v_reverse decls) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__174, dtb__175) -> (match dtb__174 with
  | Frontend_dAst.C_Decl_DFun (dtb__176, dtb__177, dtb__178, dtb__179) -> (if (dtb__176 = v_replExprName) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse dtb__175); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__178 })) else (Base_dDiag.v_icInternal "REPL expression definition is not last"))
  | _ -> (Base_dDiag.v_icInternal "REPL expression was not parsed as a definition")
)
  | _ -> (Base_dDiag.v_icInternal "REPL expression was not parsed as a definition")
)))

# 897 "Vuna/Compiler/Driver/Dt.vuna"
let v_cachedNamesOne = (fun (cp : Driver_dCache.t_CachedProgram) -> ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) (Driver_dCache.v_cachedDatas cp))) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_map Elab_dTypes.v_dtCtorName) (Elab_dTypes.v_dtDataCtors d)))) (Driver_dCache.v_cachedDatas cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Driver_dCache.v_cachedDefs cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (Driver_dCache.v_cachedGlobals cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Driver_dCache.v_cachedInsts cp))) ((B_dData_dList.v_map Elab_dTypes.v_dtClassName) (Driver_dCache.v_cachedClasses cp))))))))

# 894 "Vuna/Compiler/Driver/Dt.vuna"
let v_cachedNamesOf = (fun (progs : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap v_cachedNamesOne) progs))

# 904 "Vuna/Compiler/Driver/Dt.vuna"
let v_resolvedParts = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__180; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__181; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__182 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__181; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__182 }
  | _ -> failwith "DT: impossible branch"
))

# 670 "Vuna/Compiler/Driver/Dt.vuna"
let v_loadReplDecls = (fun (dtb_u_u360 : string) (dtb_u_u361 : string) (dtb_u_u362 : string) (dtb_u_u367 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u368 : string) -> (Obj.repr ((fun (dtb_u_u373 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u376 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect dtb_u_u360) dtb_u_u367) "<repl>") dtb_u_u368) dtb_u_u373) in (let dtb_u_u378 = (match dtb_u_u376 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u380) -> (Base_dDiag.C_Check_ErrC (dtb_u_u380))
  | Base_dDiag.C_Check_OkC (dtb_u_u381) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u367)) dtb_u_u381) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u382) -> (Base_dDiag.C_Check_ErrC (dtb_u_u382))
  | Base_dDiag.C_Check_OkC (dtb_u_u383) -> (Base_dDiag.C_Check_OkC ((v_dtProjectDecls (v_resolvedParts dtb_u_u383))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u378))))))

# 670 "Vuna/Compiler/Driver/Dt.vuna"
let v_loadReplDecls_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (source : string) _u_ueffTok -> (let dtb_u_u376 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect nFs) ctx) "<repl>") source) _u_ueffTok) in (let dtb_u_u378 = (match dtb_u_u376 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u380) -> (Base_dDiag.C_Check_ErrC (dtb_u_u380))
  | Base_dDiag.C_Check_OkC (dtb_u_u381) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u381) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u382) -> (Base_dDiag.C_Check_ErrC (dtb_u_u382))
  | Base_dDiag.C_Check_OkC (dtb_u_u383) -> (Base_dDiag.C_Check_OkC ((v_dtProjectDecls (v_resolvedParts dtb_u_u383))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u378)))

# 581 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtInferDefTypes = (fun (dtb_u_u384 : string) (dtb_u_u385 : string) (dtb_u_u386 : string) (dtb_u_u391 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u392 : string) (dtb_u_u393 : string B_dData_dList.t_List) (dtb_u_u394 : string) -> (if ((B_dData_dList.v_length dtb_u_u393) = 0) then (let dtb_u_u396 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u397 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u396)))) else (let dtb_u_u398 = ((Frontend_dParser.v_parseSource "<repl>") dtb_u_u394) in (match dtb_u_u398 with
  | Base_dDiag.C_Check_OkC (dtb_u_u399) -> (match dtb_u_u399 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u400; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u401; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u402; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u403; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u404; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u405; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u406 } -> (match dtb_u_u400 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u407) -> (let dtb_u_u409 = (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\228\184\141\230\148\175\230\140\129\230\168\161\229\157\151\230\150\135\228\187\182") in (Obj.repr ((fun (dtb_u_u410 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u409))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_aritiesOf dtb_u_u393) dtb_u_u403) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u411) -> (let dtb_u_u413 = (Base_dDiag.C_Check_ErrC (dtb_u_u411)) in (Obj.repr ((fun (dtb_u_u414 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u413))))
  | Base_dDiag.C_Check_OkC (dtb_u_u415) -> (match (((v_allocTelescopes Elab_dTypes.v_emptyCtx) Elab_dTypes.v_ecEmpty) dtb_u_u415) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u416; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u417 } -> (let dtb_u_u418 = ((B_dData_dList.v_append dtb_u_u416) Elab_dPrelude.v_preludeGlobals) in (Obj.repr ((fun (dtb_u_u423 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u426 = ((((((v_loadReplDecls_u_udirect dtb_u_u384) dtb_u_u385) dtb_u_u386) dtb_u_u391) (String.concat "" [dtb_u_u392; "\n"; dtb_u_u394; "\n"])) dtb_u_u423) in (let dtb_u_u428 = (match dtb_u_u426 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u430) -> (Base_dDiag.C_Check_ErrC (dtb_u_u430))
  | Base_dDiag.C_Check_OkC (dtb_u_u431) -> (match (((Elab_dDriver.v_elabProgramFullWith dtb_u_u417) dtb_u_u418) dtb_u_u431) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u432) -> (Base_dDiag.C_Check_ErrC (dtb_u_u432))
  | Base_dDiag.C_Check_OkC (dtb_u_u433) -> (let dtb_u_u434 = (Frontend_dAst.v_topNames dtb_u_u431) in (match (Elab_dDriver.v_ecOfProgram dtb_u_u433) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u435; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u436 } -> ((((v_inferEachType dtb_u_u393) dtb_u_u433) dtb_u_u435) dtb_u_u434)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u428))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u437) -> (let dtb_u_u439 = (Base_dDiag.C_Check_ErrC (dtb_u_u437)) in (Obj.repr ((fun (dtb_u_u440 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u439))))
  | _ -> failwith "DT: impossible branch"
))))

# 581 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtInferDefTypes_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (targets : string B_dData_dList.t_List) (defSource : string) _u_ueffTok -> (if ((B_dData_dList.v_length targets) = 0) then (let dtb_u_u396 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u396) else (let dtb_u_u398 = ((Frontend_dParser.v_parseSource "<repl>") defSource) in (match dtb_u_u398 with
  | Base_dDiag.C_Check_OkC (dtb_u_u399) -> (match dtb_u_u399 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u400; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u401; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u402; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u403; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u404; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u405; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u406 } -> (match dtb_u_u400 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u407) -> (let dtb_u_u409 = (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\228\184\141\230\148\175\230\140\129\230\168\161\229\157\151\230\150\135\228\187\182") in dtb_u_u409)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_aritiesOf targets) dtb_u_u403) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u411) -> (let dtb_u_u413 = (Base_dDiag.C_Check_ErrC (dtb_u_u411)) in dtb_u_u413)
  | Base_dDiag.C_Check_OkC (dtb_u_u415) -> (match (((v_allocTelescopes Elab_dTypes.v_emptyCtx) Elab_dTypes.v_ecEmpty) dtb_u_u415) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u416; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u417 } -> (let dtb_u_u418 = ((B_dData_dList.v_append dtb_u_u416) Elab_dPrelude.v_preludeGlobals) in (let dtb_u_u426 = ((((((v_loadReplDecls_u_udirect nFs) nEnv) nProcess) ctx) (String.concat "" [program; "\n"; defSource; "\n"])) _u_ueffTok) in (let dtb_u_u428 = (match dtb_u_u426 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u430) -> (Base_dDiag.C_Check_ErrC (dtb_u_u430))
  | Base_dDiag.C_Check_OkC (dtb_u_u431) -> (match (((Elab_dDriver.v_elabProgramFullWith dtb_u_u417) dtb_u_u418) dtb_u_u431) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u432) -> (Base_dDiag.C_Check_ErrC (dtb_u_u432))
  | Base_dDiag.C_Check_OkC (dtb_u_u433) -> (let dtb_u_u434 = (Frontend_dAst.v_topNames dtb_u_u431) in (match (Elab_dDriver.v_ecOfProgram dtb_u_u433) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u435; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u436 } -> ((((v_inferEachType targets) dtb_u_u433) dtb_u_u435) dtb_u_u434)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u428)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u437) -> (let dtb_u_u439 = (Base_dDiag.C_Check_ErrC (dtb_u_u437)) in dtb_u_u439)
  | _ -> failwith "DT: impossible branch"
))))

# 684 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtBindingTypes = (fun (dtb_u_u441 : string) (dtb_u_u442 : string) (dtb_u_u443 : string) (dtb_u_u448 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u449 : string) -> (Obj.repr ((fun (dtb_u_u454 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u457 = ((((((v_loadReplDecls_u_udirect dtb_u_u441) dtb_u_u442) dtb_u_u443) dtb_u_u448) dtb_u_u449) dtb_u_u454) in (let dtb_u_u459 = (match dtb_u_u457 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u461) -> (Base_dDiag.C_Check_ErrC (dtb_u_u461))
  | Base_dDiag.C_Check_OkC (dtb_u_u462) -> (match (Elab_dDriver.v_elabProgramFull dtb_u_u462) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u463) -> (Base_dDiag.C_Check_ErrC (dtb_u_u463))
  | Base_dDiag.C_Check_OkC (dtb_u_u464) -> (match (Elab_dDriver.v_ecOfProgram dtb_u_u464) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u465; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u466 } -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_map (fun (dtb_u_u467 : Elab_dTypes.t_DtDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName dtb_u_u467); B_dData_dTuple.f_Tuple2_t2_u1 = (Core_dTerm.v_showTypeSig (((Elab_dMeta.v_zonkTerm dtb_u_u465) 0) (Elab_dTypes.v_dtDefType dtb_u_u467))) })) (Elab_dTypes.v_dtProgDefs dtb_u_u464))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u459))))))

# 684 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtBindingTypes_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) _u_ueffTok -> (let dtb_u_u457 = ((((((v_loadReplDecls_u_udirect nFs) nEnv) nProcess) ctx) program) _u_ueffTok) in (let dtb_u_u459 = (match dtb_u_u457 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u461) -> (Base_dDiag.C_Check_ErrC (dtb_u_u461))
  | Base_dDiag.C_Check_OkC (dtb_u_u462) -> (match (Elab_dDriver.v_elabProgramFull dtb_u_u462) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u463) -> (Base_dDiag.C_Check_ErrC (dtb_u_u463))
  | Base_dDiag.C_Check_OkC (dtb_u_u464) -> (match (Elab_dDriver.v_ecOfProgram dtb_u_u464) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u465; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u466 } -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_map (fun (dtb_u_u467 : Elab_dTypes.t_DtDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName dtb_u_u467); B_dData_dTuple.f_Tuple2_t2_u1 = (Core_dTerm.v_showTypeSig (((Elab_dMeta.v_zonkTerm dtb_u_u465) 0) (Elab_dTypes.v_dtDefType dtb_u_u467))) })) (Elab_dTypes.v_dtProgDefs dtb_u_u464))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u459)))

# 835 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSource = (fun (dtb_u_u468 : string) (dtb_u_u469 : string) (dtb_u_u470 : string) (dtb_u_u475 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u476 : string) (dtb_u_u477 : string) -> (Obj.repr ((fun (dtb_u_u482 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u485 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u468) dtb_u_u475) dtb_u_u476) dtb_u_u477) dtb_u_u482) in (let dtb_u_u487 = (match dtb_u_u485 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u489) -> (Base_dDiag.C_Check_ErrC (dtb_u_u489))
  | Base_dDiag.C_Check_OkC (dtb_u_u490) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u475)) dtb_u_u490) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u491) -> (Base_dDiag.C_Check_ErrC (dtb_u_u491))
  | Base_dDiag.C_Check_OkC (dtb_u_u492) -> (Elab_dDriver.v_goalsOfProgram (v_dtProjectDecls (v_resolvedParts dtb_u_u492)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u487))))))

# 835 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u485 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u487 = (match dtb_u_u485 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u489) -> (Base_dDiag.C_Check_ErrC (dtb_u_u489))
  | Base_dDiag.C_Check_OkC (dtb_u_u490) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u490) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u491) -> (Base_dDiag.C_Check_ErrC (dtb_u_u491))
  | Base_dDiag.C_Check_OkC (dtb_u_u492) -> (Elab_dDriver.v_goalsOfProgram (v_dtProjectDecls (v_resolvedParts dtb_u_u492)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u487)))

# 849 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabSourceTolerant = (fun (dtb_u_u493 : string) (dtb_u_u494 : string) (dtb_u_u495 : string) (dtb_u_u500 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u501 : string) (dtb_u_u502 : string) -> (Obj.repr ((fun (dtb_u_u507 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u510 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u493) dtb_u_u500) dtb_u_u501) dtb_u_u502) dtb_u_u507) in (let dtb_u_u512 = (match dtb_u_u510 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u514) -> (Base_dDiag.C_Check_ErrC (dtb_u_u514))
  | Base_dDiag.C_Check_OkC (dtb_u_u515) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u500)) dtb_u_u515) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u516) -> (Base_dDiag.C_Check_ErrC (dtb_u_u516))
  | Base_dDiag.C_Check_OkC (dtb_u_u517) -> (Elab_dDriver.v_elabOfProgramTolerant (v_dtProjectDecls (v_resolvedParts dtb_u_u517)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u512))))))

# 849 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabSourceTolerant_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u510 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u512 = (match dtb_u_u510 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u514) -> (Base_dDiag.C_Check_ErrC (dtb_u_u514))
  | Base_dDiag.C_Check_OkC (dtb_u_u515) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u515) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u516) -> (Base_dDiag.C_Check_ErrC (dtb_u_u516))
  | Base_dDiag.C_Check_OkC (dtb_u_u517) -> (Elab_dDriver.v_elabOfProgramTolerant (v_dtProjectDecls (v_resolvedParts dtb_u_u517)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u512)))

# 862 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceTolerant = (fun (dtb_u_u518 : string) (dtb_u_u519 : string) (dtb_u_u520 : string) (dtb_u_u525 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u526 : string) (dtb_u_u527 : string) -> (Obj.repr ((fun (dtb_u_u532 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u535 = (((((((v_dtElabSourceTolerant_u_udirect dtb_u_u518) dtb_u_u519) dtb_u_u520) dtb_u_u525) dtb_u_u526) dtb_u_u527) dtb_u_u532) in (let dtb_u_u537 = (match dtb_u_u535 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u539) -> (Base_dDiag.C_Check_ErrC (dtb_u_u539))
  | Base_dDiag.C_Check_OkC (dtb_u_u540) -> (Base_dDiag.C_Check_OkC ((dtb_u_u540).Elab_dDriver.f_DtElabInfo_dtElabGoals))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u537))))))

# 862 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceTolerant_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u535 = (((((((v_dtElabSourceTolerant_u_udirect nFs) nEnv) nProcess) ctx) label) source) _u_ueffTok) in (let dtb_u_u537 = (match dtb_u_u535 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u539) -> (Base_dDiag.C_Check_ErrC (dtb_u_u539))
  | Base_dDiag.C_Check_OkC (dtb_u_u540) -> (Base_dDiag.C_Check_OkC ((dtb_u_u540).Elab_dDriver.f_DtElabInfo_dtElabGoals))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u537)))

# 908 "Vuna/Compiler/Driver/Dt.vuna"
let v_resolvedWarns = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__235; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__236; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__237 } -> dtb__235
  | _ -> failwith "DT: impossible branch"
))

# 120 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoad = (fun (dtb_u_u545 : string) (dtb_u_u546 : string) (dtb_u_u547 : string) (dtb_u_u552 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u553 : string) -> (let dtb_u_u554 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-start") else 0) in (Obj.repr ((fun (dtb_u_u559 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u562 = ((((Loader_dFlatten.v_loadProject_u_udirect dtb_u_u545) dtb_u_u552) dtb_u_u553) dtb_u_u559) in (let dtb_u_u564 = (match dtb_u_u562 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u566) -> (Base_dDiag.C_Check_ErrC (dtb_u_u566))
  | Base_dDiag.C_Check_OkC (dtb_u_u567) -> (let dtb_u_u568 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-modules-done") else 0) in (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u552)) dtb_u_u567) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u569) -> (Base_dDiag.C_Check_ErrC (dtb_u_u569))
  | Base_dDiag.C_Check_OkC (dtb_u_u570) -> (let dtb_u_u571 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "resolve-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtProjectDecls (v_resolvedParts dtb_u_u570)); B_dData_dTuple.f_Tuple2_t2_u1 = (v_resolvedWarns dtb_u_u570) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u564)))))))

# 120 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoad_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u554 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-start") else 0) in (let dtb_u_u562 = ((((Loader_dFlatten.v_loadProject_u_udirect nFs) ctx) entry) _u_ueffTok) in (let dtb_u_u564 = (match dtb_u_u562 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u566) -> (Base_dDiag.C_Check_ErrC (dtb_u_u566))
  | Base_dDiag.C_Check_OkC (dtb_u_u567) -> (let dtb_u_u568 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-modules-done") else 0) in (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u567) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u569) -> (Base_dDiag.C_Check_ErrC (dtb_u_u569))
  | Base_dDiag.C_Check_OkC (dtb_u_u570) -> (let dtb_u_u571 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "resolve-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtProjectDecls (v_resolvedParts dtb_u_u570)); B_dData_dTuple.f_Tuple2_t2_u1 = (v_resolvedWarns dtb_u_u570) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u564))))

# 912 "Vuna/Compiler/Driver/Dt.vuna"
let v_resolvedDecls = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__244; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__245; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__246 } -> dtb__245
  | _ -> failwith "DT: impossible branch"
))

# 916 "Vuna/Compiler/Driver/Dt.vuna"
let v_resolvedModules = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__247; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__248; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__249 } -> dtb__249
  | _ -> failwith "DT: impossible branch"
))

# 338 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramFull = (fun (dtb_u_u580 : string) (dtb_u_u581 : string) (dtb_u_u582 : string) (dtb_u_u587 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u588 : string) (dtb_u_u589 : string) -> (Obj.repr ((fun (dtb_u_u594 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u597 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect dtb_u_u580) dtb_u_u587) "<repl>") (String.concat "" [dtb_u_u588; "\n"; v_replExprName; " = "; dtb_u_u589; "\n"])) dtb_u_u594) in (let dtb_u_u599 = (match dtb_u_u597 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u601) -> (Base_dDiag.C_Check_ErrC (dtb_u_u601))
  | Base_dDiag.C_Check_OkC (dtb_u_u602) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u587)) dtb_u_u602) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u603) -> (Base_dDiag.C_Check_ErrC (dtb_u_u603))
  | Base_dDiag.C_Check_OkC (dtb_u_u604) -> (match (v_splitReplExpr ((v_sealOpaqueDecls (v_resolvedModules dtb_u_u604)) (v_resolvedDecls dtb_u_u604))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u605) -> (Base_dDiag.C_Check_ErrC (dtb_u_u605))
  | Base_dDiag.C_Check_OkC (dtb_u_u606) -> (match (Elab_dDriver.v_elabProgramFull (B_dData_dTuple_dOps.v_firstOf dtb_u_u606)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u607) -> (Base_dDiag.C_Check_ErrC (dtb_u_u607))
  | Base_dDiag.C_Check_OkC (dtb_u_u608) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u608; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u606) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u599))))))

# 338 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u597 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect nFs) ctx) "<repl>") (String.concat "" [program; "\n"; v_replExprName; " = "; exprSource; "\n"])) _u_ueffTok) in (let dtb_u_u599 = (match dtb_u_u597 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u601) -> (Base_dDiag.C_Check_ErrC (dtb_u_u601))
  | Base_dDiag.C_Check_OkC (dtb_u_u602) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u602) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u603) -> (Base_dDiag.C_Check_ErrC (dtb_u_u603))
  | Base_dDiag.C_Check_OkC (dtb_u_u604) -> (match (v_splitReplExpr ((v_sealOpaqueDecls (v_resolvedModules dtb_u_u604)) (v_resolvedDecls dtb_u_u604))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u605) -> (Base_dDiag.C_Check_ErrC (dtb_u_u605))
  | Base_dDiag.C_Check_OkC (dtb_u_u606) -> (match (Elab_dDriver.v_elabProgramFull (B_dData_dTuple_dOps.v_firstOf dtb_u_u606)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u607) -> (Base_dDiag.C_Check_ErrC (dtb_u_u607))
  | Base_dDiag.C_Check_OkC (dtb_u_u608) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u608; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u606) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u599)))

# 357 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExpr = (fun (dtb_u_u609 : string) (dtb_u_u610 : string) (dtb_u_u611 : string) (dtb_u_u616 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u617 : string) (dtb_u_u618 : string) -> (Obj.repr ((fun (dtb_u_u623 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u626 = (((((((v_replProgramFull_u_udirect dtb_u_u609) dtb_u_u610) dtb_u_u611) dtb_u_u616) dtb_u_u617) dtb_u_u618) dtb_u_u623) in (let dtb_u_u628 = (match dtb_u_u626 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u630) -> (Base_dDiag.C_Check_ErrC (dtb_u_u630))
  | Base_dDiag.C_Check_OkC (dtb_u_u631) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u631)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u631))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u628))))))

# 357 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExpr_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u626 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u628 = (match dtb_u_u626 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u630) -> (Base_dDiag.C_Check_ErrC (dtb_u_u630))
  | Base_dDiag.C_Check_OkC (dtb_u_u631) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u631)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u631))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u628)))

# 370 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfo = (fun (dtb_u_u632 : string) (dtb_u_u633 : string) (dtb_u_u634 : string) (dtb_u_u639 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u640 : string) (dtb_u_u641 : string) -> (Obj.repr ((fun (dtb_u_u646 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u649 = (((((((v_replProgramFull_u_udirect dtb_u_u632) dtb_u_u633) dtb_u_u634) dtb_u_u639) dtb_u_u640) dtb_u_u641) dtb_u_u646) in (let dtb_u_u651 = (match dtb_u_u649 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u653) -> (Base_dDiag.C_Check_ErrC (dtb_u_u653))
  | Base_dDiag.C_Check_OkC (dtb_u_u654) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u654)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u654))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u651))))))

# 370 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfo_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u649 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u651 = (match dtb_u_u649 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u653) -> (Base_dDiag.C_Check_ErrC (dtb_u_u653))
  | Base_dDiag.C_Check_OkC (dtb_u_u654) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u654)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u654))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u651)))

# 382 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSource = (fun (dtb_u_u655 : string) (dtb_u_u656 : string) (dtb_u_u657 : string) (dtb_u_u662 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u663 : string) (dtb_u_u664 : string) -> (Obj.repr ((fun (dtb_u_u669 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u672 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u655) dtb_u_u662) dtb_u_u663) dtb_u_u664) dtb_u_u669) in (let dtb_u_u674 = (match dtb_u_u672 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u676) -> (Base_dDiag.C_Check_ErrC (dtb_u_u676))
  | Base_dDiag.C_Check_OkC (dtb_u_u677) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u662)) dtb_u_u677) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u678) -> (Base_dDiag.C_Check_ErrC (dtb_u_u678))
  | Base_dDiag.C_Check_OkC (dtb_u_u679) -> (match (Elab_dDriver.v_elabProgramFull ((v_sealOpaqueDecls (v_resolvedModules dtb_u_u679)) (v_resolvedDecls dtb_u_u679))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u680) -> (Base_dDiag.C_Check_ErrC (dtb_u_u680))
  | Base_dDiag.C_Check_OkC (dtb_u_u681) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append (v_resolvedWarns dtb_u_u679)) (Elab_dTypes.v_dtProgWarnings dtb_u_u681))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u674))))))

# 382 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u672 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u674 = (match dtb_u_u672 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u676) -> (Base_dDiag.C_Check_ErrC (dtb_u_u676))
  | Base_dDiag.C_Check_OkC (dtb_u_u677) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u677) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u678) -> (Base_dDiag.C_Check_ErrC (dtb_u_u678))
  | Base_dDiag.C_Check_OkC (dtb_u_u679) -> (match (Elab_dDriver.v_elabProgramFull ((v_sealOpaqueDecls (v_resolvedModules dtb_u_u679)) (v_resolvedDecls dtb_u_u679))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u680) -> (Base_dDiag.C_Check_ErrC (dtb_u_u680))
  | Base_dDiag.C_Check_OkC (dtb_u_u681) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append (v_resolvedWarns dtb_u_u679)) (Elab_dTypes.v_dtProgWarnings dtb_u_u681))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u674)))

# 984 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabFullWithPrepared = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (termRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Elab_dRecords.v_prepareDeclsWithRecords termRecords) ((Elab_dDriver.v_maybeAddHasFieldInstances startGlobals) decls))) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__276; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__277 } -> ((Base_dCommon.v_bind (Elab_dDerive.v_expandDerivings dtb__277)) (fun (ds2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((((Elab_dDriver.v_elabProgramGoWithAux startEc) startGlobals) dtb__276) (Driver_dOwner.v_terminationContext preparedAux)) ds2)))
  | _ -> failwith "DT: impossible branch"
))))

# 1006 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxKeyOne = (fun (m : Driver_dIface.t_ModuleState) -> (String.concat "" [(Driver_dIface.v_msNameOf m); ":"; (Driver_dIface.v_msIfaceHashOf m)]))

# 1009 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtAuxKey = (fun (pkg : string) (deps : Driver_dIface.t_ModuleState B_dData_dList.t_List) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (string_of_int (Driver_dIface.v_hashTextStrong (String.concat "" ["aux|"; pkg; "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) deps)); "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) clean))]))))

# 1014 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtAuxOfCache = (fun (mc0 : string) (mc1 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__278) -> (if ((dtb__278).f_AuxCache_auxCacheKey = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__278)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 440 "Vuna/Compiler/Driver/Dt.vuna"
let v_replCheckPartsAux = (fun (start : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (pkgName : string) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let oursOnly = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let ownDecls = ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) oursOnly) in (let sourceDecls = ((B_dData_dList.v_append ownDecls) (B_dData_dTuple_dOps.v_firstOf parts)) in (let key = (((v_dtAuxKey pkgName) ifaces) B_dData_dList.C_List_Nil) in (let cacheable = ((B_dData_dList.v_length ifaces) > 0) in (let cachedDecls = (if cacheable then ((v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let prepared = (match cachedDecls with
  | B_dData_dMaybe.C_Maybe_Just (dtb__279) -> (Base_dDiag.C_Check_OkC ((dtb__279).f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces)))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (v_splitReplExpr sourceDecls)) (fun (p : (Frontend_dAst.t_Decl B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf start)) (B_dData_dTuple_dOps.v_secondOf start)) termRecords) preparedAux) (B_dData_dTuple_dOps.v_firstOf p))) (fun (prog : Elab_dTypes.t_DtProgram) -> (let depDatas = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps) in (let depDefs = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps) in (let depGlobals = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) deps) in (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append depDatas) (Elab_dTypes.v_dtProgDatas prog)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append depDefs) (Elab_dTypes.v_dtProgDefs prog)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append depGlobals) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = assembled; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) }; B_dData_dTuple.f_Tuple2_t2_u1 = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ f_AuxCache_auxCacheKey = key; f_AuxCache_auxCacheDecls = preparedAux; f_AuxCache_auxCacheStart = { B_dData_dTuple.f_Tuple2_t2_u0 = Elab_dTypes.v_ecEmpty; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }; f_AuxCache_auxCacheDepCps = B_dData_dList.C_List_Nil; f_AuxCache_auxCacheCleanCps = B_dData_dList.C_List_Nil })) else B_dData_dMaybe.C_Maybe_Nothing) }))))))))))))))))))))))

# 1019 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedOfCore = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__280; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__281; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__282 } -> dtb__281
  | _ -> failwith "DT: impossible branch"
))

# 1051 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalSetup = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let parts = (v_resolvedParts resolved) in (let loaderWarns = (v_resolvedWarns resolved) in (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let cleanNames = (Driver_dIface.v_moduleNamesOf cleanIfaces) in (let dirtyOurs = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) cleanNames)) false))) ours) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) dirtyOurs)) (B_dData_dTuple_dOps.v_firstOf parts)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.clean") (B_dData_dList.v_length cleanIfaces)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.dirty") (B_dData_dList.v_length dirtyOurs)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.decls") (B_dData_dList.v_length decls)) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in (let key = (((v_dtAuxKey pkgName) depIfaces) cleanIfaces) in (let cacheable = ((bi_natAdd (B_dData_dList.v_length depIfaces) (B_dData_dList.v_length cleanIfaces)) > 0) in (let hit = (if cacheable then ((v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let depCps = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__286) -> (dtb__286).f_AuxCache_auxCacheDepCps
  | B_dData_dMaybe.C_Maybe_Nothing -> (Driver_dDt_dElabStart.v_depProgramsOf depIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let cleanCps = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__285) -> (dtb__285).f_AuxCache_auxCacheCleanCps
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_map Driver_dIface.v_msCachedOf) cleanIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let ifacePrepared = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in (let start = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__284) -> (dtb__284).f_AuxCache_auxCacheStart
  | B_dData_dMaybe.C_Maybe_Nothing -> (Driver_dDt_dElabStart.v_depStartOf ((B_dData_dList.v_append depCps) cleanCps))
  | _ -> failwith "DT: impossible branch"
) in (let prepared = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__283) -> (Base_dDiag.C_Check_OkC ((dtb__283).f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (ifacePrepared))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let next = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ f_AuxCache_auxCacheKey = key; f_AuxCache_auxCacheDecls = preparedAux; f_AuxCache_auxCacheStart = start; f_AuxCache_auxCacheDepCps = depCps; f_AuxCache_auxCacheCleanCps = cleanCps })) else B_dData_dMaybe.C_Maybe_Nothing) in (Base_dDiag.C_Check_OkC ({ f_DtIncrSetup_dsStartEc = (B_dData_dTuple_dOps.v_firstOf start); f_DtIncrSetup_dsStartGlobals = (B_dData_dTuple_dOps.v_secondOf start); f_DtIncrSetup_dsTermRecords = termRecords; f_DtIncrSetup_dsPrepared = preparedAux; f_DtIncrSetup_dsDecls = decls; f_DtIncrSetup_dsWarns = loaderWarns; f_DtIncrSetup_dsDepCps = depCps; f_DtIncrSetup_dsCleanCps = cleanCps; f_DtIncrSetup_dsNext = next }))))))))))))))))))))))))))

# 1114 "Vuna/Compiler/Driver/Dt.vuna"
let v_incrementalUnusedWarns = (fun (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc4 : string B_dData_dMaybe.t_Maybe) (mc5 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__287) -> ((B_dData_dList.v_filter (fun (d : Base_dDiag.t_Diagnostic) -> ((Base_dDiag.v_diagFileOf d) = dtb__287))) (((((Driver_dDt_dWarn.v_unusedWarns mc0) mc1) mc2) mc3) mc5))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1120 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabIncrementalCore = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.setup") (fun (_u : int) -> (((((v_dtIncrementalSetup ctx) resolved) depIfaces) cleanIfaces) cache)))) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.elab") (fun (_u : int) -> ((((Elab_dDriver.v_elabInfoWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsDecls)))) (fun (info : Elab_dDriver.t_DtElabInfo) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = info; B_dData_dTuple.f_Tuple2_t2_u1 = (s).f_DtIncrSetup_dsNext })))))))

# 1177 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckScoped = (fun (allDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (((Lowering_dProgram.v_checkProgramCodegenOf allDatas) defs) globals))))

# 1133 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFinishPackageScoped = (fun (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (next : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) cleanCps)) (Elab_dTypes.v_dtProgDefs prog))); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) cleanCps)) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (let checked = { f_CheckedPackage_checkedProgram = assembled; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf depCps); f_CheckedPackage_checkedWarnings = warns } in (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in ((Base_dCommon.v_bind (((v_dtCheckScoped allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just (checked)); B_dData_dTuple.f_Tuple2_t2_u1 = next })))))))))

# 1159 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFinishScoped = (fun (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in (let newDefs = (Elab_dTypes.v_dtProgDefs prog) in ((Base_dCommon.v_bind (((v_dtCheckScoped allDatas) newDefs) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = cache })))))))

# 1098 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalCheckedCore = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind (((((v_dtIncrementalSetup ctx) resolved) depIfaces) cleanIfaces) cache)) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsPrepared) (s).f_DtIncrSetup_dsDecls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let warns = ((B_dData_dList.v_append (s).f_DtIncrSetup_dsWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings prog)) ((((((v_incrementalUnusedWarns ctx) (v_resolvedModules resolved)) (v_instSymsOf prog)) (Elab_dTypes.v_dtProgDatas prog)) unusedFile) (Elab_dTypes.v_dtProgDefs prog)))) in ((Base_dCommon.v_bind (if needPackage then ((((((v_dtFinishPackageScoped (s).f_DtIncrSetup_dsWarns) (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (v_resolvedParts resolved)) (s).f_DtIncrSetup_dsNext) else ((((v_dtFinishScoped (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (s).f_DtIncrSetup_dsNext))) (fun (r : (t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = warns; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf r); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf r) }))))))))))

# 1022 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalChecked = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((((v_dtIncrementalCheckedCore ctx) resolved) depIfaces) cleanIfaces) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing)) (fun (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3) -> (match (v_checkedOfCore r) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__288) -> (Base_dDiag.C_Check_OkC (dtb__288))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "incremental check produced no package")
  | _ -> failwith "DT: impossible branch"
))))

# 1317 "Vuna/Compiler/Driver/Dt.vuna"
let v_findModuleNameField = (fun (i : Frontend_dAst.t_Import) -> (i).Frontend_dAst.f_Import_importName)

# 1322 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findModuleIface = (fun (mc0 : string) (mc1 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__289, dtb__290) -> (if ((Driver_dIface.v_msNameOf dtb__289) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__289)) else ((v_findModuleIface mc0) dtb__290))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1327 "Vuna/Compiler/Driver/Dt.vuna"
let v_ownersOfModule = (fun (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (m : Loader_dModules.t_Module) -> (match ((v_findModuleIface (Loader_dModules.v_moduleNameOf m)) ifaces) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__291) -> ((Driver_dOwner.v_unitOwnersOfCached (Loader_dModules.v_moduleNameOf m)) (Driver_dIface.v_msCachedOf dtb__291))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Driver_dOwner.v_unitOwnersOfDecls (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleDeclsOf m))
  | _ -> failwith "DT: impossible branch"
))

# 1333 "Vuna/Compiler/Driver/Dt.vuna"
let v_unitOwnersOfModules = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> ((B_dData_dList.v_map (v_ownersOfModule ifaces)) modules))

# 1338 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) -> (let roots = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) in (let cdir = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in (((((((((Driver_dSplitGen.v_generateDtSplitProgram nFs) moduleParts) entryDecls) prog) printResult) roots) cdir) extraDefLocs) reuse)))))

# 1338 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u841 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) in (let dtb_u_u842 = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let dtb_u_u843 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in ((Obj.magic (((((((((Driver_dSplitGen.v_generateDtSplitProgram nFs) moduleParts) entryDecls) prog) printResult) dtb_u_u841) dtb_u_u842) extraDefLocs) reuse)) _u_ueffTok)))))

# 1346 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental = (fun (dtb_u_u844 : string) (dtb_u_u845 : string) (dtb_u_u846 : string) (dtb_u_u847 : string) (dtb_u_u853 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u854 : string) (dtb_u_u855 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (dtb_u_u856 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u857 : t_CheckedPackage) (dtb_u_u858 : bool) (dtb_u_u859 : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (dtb_u_u860 : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) -> (let dtb_u_u861 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u855)) in (let dtb_u_u862 = ((v_unitOwnersOfModules dtb_u_u861) dtb_u_u856) in (Obj.repr ((fun (dtb_u_u867 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u870 = ((((((((((((v_splitGenerate_u_udirect dtb_u_u844) dtb_u_u845) dtb_u_u846) dtb_u_u847) dtb_u_u853) dtb_u_u862) (B_dData_dTuple_dOps.v_firstOf dtb_u_u855)) (dtb_u_u857).f_CheckedPackage_checkedProgram) dtb_u_u858) dtb_u_u859) dtb_u_u860) dtb_u_u867) in (let dtb_u_u872 = (match dtb_u_u870 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u874) -> (Base_dDiag.C_Check_ErrC (dtb_u_u874))
  | Base_dDiag.C_Check_OkC (dtb_u_u875) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u875; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u857 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u872))))))))

# 1346 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (_uentry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (checked : t_CheckedPackage) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u861 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let dtb_u_u862 = ((v_unitOwnersOfModules dtb_u_u861) ifaces) in (let dtb_u_u870 = ((((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u862) (B_dData_dTuple_dOps.v_firstOf parts)) (checked).f_CheckedPackage_checkedProgram) printResult) extraDefLocs) reuse) _u_ueffTok) in (let dtb_u_u872 = (match dtb_u_u870 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u874) -> (Base_dDiag.C_Check_ErrC (dtb_u_u874))
  | Base_dDiag.C_Check_OkC (dtb_u_u875) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u875; B_dData_dTuple.f_Tuple2_t2_u1 = checked }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u872)))))

# 1369 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPrepared = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (pte : t_PreparedTestEntry) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) -> ((((((((((((v_dtGenerateIncremental nFs) nConsole) nEnv) nProcess) ctx) entry) (pte).f_PreparedTestEntry_pteParts) (pte).f_PreparedTestEntry_pteIfaces) (pte).f_PreparedTestEntry_pteChecked) false) B_dData_dList.C_List_Nil) reuse))

# 1369 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPrepared_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (pte : t_PreparedTestEntry) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic ((((((((((((v_dtGenerateIncremental nFs) nConsole) nEnv) nProcess) ctx) entry) (pte).f_PreparedTestEntry_pteParts) (pte).f_PreparedTestEntry_pteIfaces) (pte).f_PreparedTestEntry_pteChecked) false) B_dData_dList.C_List_Nil) reuse)) _u_ueffTok))

# 1396 "Vuna/Compiler/Driver/Dt.vuna"
let v_importsOfModuleNames = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append (m).Loader_dModules.f_Module_moduleImportsOf) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 1405 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_importsEdgeCount = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__296, dtb__297) -> ((B_dData_dList.v_length (v_importsOfModuleNames dtb__296)) + (v_importsEdgeCount dtb__297))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1402 "Vuna/Compiler/Driver/Dt.vuna"
let v_closureFuel = (fun (mods : Loader_dModules.t_Module B_dData_dList.t_List) (starts : string B_dData_dList.t_List) -> ((((B_dData_dList.v_length starts) + (B_dData_dList.v_length mods)) + (v_importsEdgeCount mods)) + 1))

# 1409 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_closureGo = (fun (mc0 : int) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__298, dtb__299) -> (if (mc0 <= 0) then mc2 else (if ((B_dData_dList.v_memName dtb__298) mc2) then ((((v_closureGo mc0) mc1) mc2) dtb__299) else (match ((Loader_dModules.v_findModule mc1) dtb__298) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__298, mc2))) dtb__299)
  | B_dData_dMaybe.C_Maybe_Just (dtb__300) -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__298, mc2))) ((B_dData_dList.v_append dtb__299) (v_importsOfModuleNames dtb__300)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1421 "Vuna/Compiler/Driver/Dt.vuna"
let v_filterProjectToImports = (fun (mc0 : string) (mc1 : Loader_dModules.t_Project) -> (match mc1 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__301; Loader_dModules.f_Project_projectEntryImports = dtb__302; Loader_dModules.f_Project_projectImplicitImports = dtb__303; Loader_dModules.f_Project_projectModules = dtb__304; Loader_dModules.f_Project_projectEntryPkg = dtb__305; Loader_dModules.f_Project_projectEntryFixities = dtb__306; Loader_dModules.f_Project_projectEntryName = dtb__307; Loader_dModules.f_Project_projectEntryModule = dtb__308; Loader_dModules.f_Project_projectEntryFacts = dtb__309 } -> (let entryStarts = ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append dtb__302) dtb__303)) in (let ownNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = mc0))) dtb__304)) in (let starts = ((B_dData_dList.v_append entryStarts) ownNames) in (let closed = ((((v_closureGo ((v_closureFuel dtb__304) starts)) dtb__304) B_dData_dList.C_List_Nil) starts) in (let kept = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) closed))) dtb__304) in { B_dData_dTuple.f_Tuple2_t2_u0 = { Loader_dModules.f_Project_projectEntryDecls = dtb__301; Loader_dModules.f_Project_projectEntryImports = dtb__302; Loader_dModules.f_Project_projectImplicitImports = dtb__303; Loader_dModules.f_Project_projectModules = kept; Loader_dModules.f_Project_projectEntryPkg = dtb__305; Loader_dModules.f_Project_projectEntryFixities = dtb__306; Loader_dModules.f_Project_projectEntryName = dtb__307; Loader_dModules.f_Project_projectEntryModule = dtb__308; Loader_dModules.f_Project_projectEntryFacts = dtb__309 }; B_dData_dTuple.f_Tuple2_t2_u1 = kept })))))
  | _ -> failwith "DT: impossible branch"
))

# 1431 "Vuna/Compiler/Driver/Dt.vuna"
let v_preloadKeepOf = (fun (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (mods : Loader_dModules.t_Module B_dData_dList.t_List) -> ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) mods)))) ifaces)))

# 960 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsIncremental = (fun (dtb_u_u923 : string) (dtb_u_u924 : string) (dtb_u_u925 : string) (dtb_u_u930 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u931 : t_CheckTarget) (dtb_u_u932 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u933 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u934 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u932)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u933))) in (let dtb_u_u935 = ((B_dData_dList.v_append dtb_u_u932) dtb_u_u933) in (Obj.repr ((fun (dtb_u_u940 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u943 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u940) in (let dtb_u_u949 = Obj.obj ((match dtb_u_u931 with
  | C_CheckTarget_TargetEntry (dtb_u_u951) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded dtb_u_u923) dtb_u_u930) dtb_u_u951) dtb_u_u934)
  | C_CheckTarget_TargetEntryNoExports (dtb_u_u952) -> ((((Loader_dFlatten.v_loadProjectWithPreloadedNoExports dtb_u_u923) dtb_u_u930) dtb_u_u952) dtb_u_u934)
  | C_CheckTarget_TargetModules (dtb_u_u953) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded dtb_u_u923) dtb_u_u930) dtb_u_u953) dtb_u_u934)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u954 = (dtb_u_u949 dtb_u_u940) in (match dtb_u_u954 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u955) -> (let dtb_u_u957 = (Base_dDiag.C_Check_ErrC (dtb_u_u955)) in dtb_u_u957)
  | Base_dDiag.C_Check_OkC (dtb_u_u959) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u930)) dtb_u_u959) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u960; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u961 } -> (let dtb_u_u969 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u940) in (let dtb_u_u971 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u930)) ((v_preloadKeepOf dtb_u_u935) dtb_u_u961)) dtb_u_u960) in dtb_u_u971))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 960 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u934 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u935 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u943 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u949 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u951) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded nFs) ctx) dtb_u_u951) dtb_u_u934)
  | C_CheckTarget_TargetEntryNoExports (dtb_u_u952) -> ((((Loader_dFlatten.v_loadProjectWithPreloadedNoExports nFs) ctx) dtb_u_u952) dtb_u_u934)
  | C_CheckTarget_TargetModules (dtb_u_u953) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded nFs) ctx) dtb_u_u953) dtb_u_u934)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u954 = (dtb_u_u949 _u_ueffTok) in (match dtb_u_u954 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u955) -> (let dtb_u_u957 = (Base_dDiag.C_Check_ErrC (dtb_u_u955)) in dtb_u_u957)
  | Base_dDiag.C_Check_OkC (dtb_u_u959) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u959) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u960; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u961 } -> (let dtb_u_u969 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u971 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u935) dtb_u_u961)) dtb_u_u960) in dtb_u_u971))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1435 "Vuna/Compiler/Driver/Dt.vuna"
let v_materializedDeps = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let depNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) <> pkg))) (B_dData_dTuple_dOps.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) depNames))) ifaces)))

# 484 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux = (fun (dtb_u_u979 : string) (dtb_u_u980 : string) (dtb_u_u981 : string) (dtb_u_u982 : string) (dtb_u_u983 : string) (dtb_u_u990 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u991 : string) (dtb_u_u992 : string) (dtb_u_u993 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u994 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u995 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u993)))) else 0) in (let dtb_u_u996 = (String.concat "" [dtb_u_u991; "\n"; v_replExprName; " = "; dtb_u_u992; "\n"]) in (Obj.repr ((fun (dtb_u_u1001 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1004 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect dtb_u_u979) dtb_u_u990) "<repl>") dtb_u_u996) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u993)) dtb_u_u1001) in (match dtb_u_u1004 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1005) -> (let dtb_u_u1007 = (Base_dDiag.C_Check_ErrC (dtb_u_u1005)) in dtb_u_u1007)
  | Base_dDiag.C_Check_OkC (dtb_u_u1009) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u990)) dtb_u_u1009) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1010; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1011 } -> (let dtb_u_u1012 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u990)) dtb_u_u1011) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u993)) in (let dtb_u_u1013 = (if ((B_dData_dList.v_length dtb_u_u1012) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1012))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1012) = 0) then (let dtb_u_u1015 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u990)) ((v_preloadKeepOf dtb_u_u993) dtb_u_u1011)) dtb_u_u1010) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1017) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1017))
  | Base_dDiag.C_Check_OkC (dtb_u_u1018) -> (let dtb_u_u1019 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u990)) (v_resolvedParts dtb_u_u1018)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u993))) in ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u1019)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u990)) dtb_u_u1019) (v_resolvedParts dtb_u_u1018)) dtb_u_u993) dtb_u_u994))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1015) else (let dtb_u_u1027 = (((((((v_replProgramFull_u_udirect dtb_u_u979) dtb_u_u980) dtb_u_u981) dtb_u_u990) dtb_u_u991) dtb_u_u992) dtb_u_u1001) in (let dtb_u_u1029 = (match dtb_u_u1027 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1031) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1031))
  | Base_dDiag.C_Check_OkC (dtb_u_u1032) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1032; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u994 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1029)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))

# 484 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u995 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u996 = (String.concat "" [program; "\n"; v_replExprName; " = "; exprSource; "\n"]) in (let dtb_u_u1004 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) "<repl>") dtb_u_u996) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u1004 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1005) -> (let dtb_u_u1007 = (Base_dDiag.C_Check_ErrC (dtb_u_u1005)) in dtb_u_u1007)
  | Base_dDiag.C_Check_OkC (dtb_u_u1009) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1009) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1010; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1011 } -> (let dtb_u_u1012 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1011) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ifaces)) in (let dtb_u_u1013 = (if ((B_dData_dList.v_length dtb_u_u1012) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1012))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1012) = 0) then (let dtb_u_u1015 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1011)) dtb_u_u1010) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1017) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1017))
  | Base_dDiag.C_Check_OkC (dtb_u_u1018) -> (let dtb_u_u1019 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1018)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u1019)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1019) (v_resolvedParts dtb_u_u1018)) ifaces) cache))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1015) else (let dtb_u_u1027 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u1029 = (match dtb_u_u1027 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1031) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1031))
  | Base_dDiag.C_Check_OkC (dtb_u_u1032) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1032; B_dData_dTuple.f_Tuple2_t2_u1 = cache }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1029)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 473 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces = (fun (dtb_u_u1033 : string) (dtb_u_u1034 : string) (dtb_u_u1035 : string) (dtb_u_u1036 : string) (dtb_u_u1037 : string) (dtb_u_u1044 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1045 : string) (dtb_u_u1046 : string) (dtb_u_u1047 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1052 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1055 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1033) dtb_u_u1034) dtb_u_u1035) dtb_u_u1036) dtb_u_u1037) dtb_u_u1044) dtb_u_u1045) dtb_u_u1046) dtb_u_u1047) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u1052) in (let dtb_u_u1057 = (match dtb_u_u1055 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1059) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1059))
  | Base_dDiag.C_Check_OkC (dtb_u_u1060) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1060)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1057))))))

# 473 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1055 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok) in (let dtb_u_u1057 = (match dtb_u_u1055 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1059) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1059))
  | Base_dDiag.C_Check_OkC (dtb_u_u1060) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1060)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1057)))

# 518 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache = (fun (dtb_u_u1061 : string) (dtb_u_u1062 : string) (dtb_u_u1063 : string) (dtb_u_u1064 : string) (dtb_u_u1065 : string) (dtb_u_u1072 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1073 : string) (dtb_u_u1074 : string) (dtb_u_u1075 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1076 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1081 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1084 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1061) dtb_u_u1062) dtb_u_u1063) dtb_u_u1064) dtb_u_u1065) dtb_u_u1072) dtb_u_u1073) dtb_u_u1074) dtb_u_u1075) dtb_u_u1076) dtb_u_u1081) in (let dtb_u_u1086 = (match dtb_u_u1084 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1088) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1088))
  | Base_dDiag.C_Check_OkC (dtb_u_u1089) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1089))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1089))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1090) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1090))
  | Base_dDiag.C_Check_OkC (dtb_u_u1091) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1091; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1089) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1086))))))

# 518 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1084 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u1086 = (match dtb_u_u1084 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1088) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1088))
  | Base_dDiag.C_Check_OkC (dtb_u_u1089) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1089))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1089))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1090) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1090))
  | Base_dDiag.C_Check_OkC (dtb_u_u1091) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1091; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1089) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1086)))

# 531 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache = (fun (dtb_u_u1092 : string) (dtb_u_u1093 : string) (dtb_u_u1094 : string) (dtb_u_u1095 : string) (dtb_u_u1096 : string) (dtb_u_u1103 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1104 : string) (dtb_u_u1105 : string) (dtb_u_u1106 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1107 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1112 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1115 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1092) dtb_u_u1093) dtb_u_u1094) dtb_u_u1095) dtb_u_u1096) dtb_u_u1103) dtb_u_u1104) dtb_u_u1105) dtb_u_u1106) dtb_u_u1107) dtb_u_u1112) in (let dtb_u_u1117 = (match dtb_u_u1115 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1119) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1119))
  | Base_dDiag.C_Check_OkC (dtb_u_u1120) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1120))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1120))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1121) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1121))
  | Base_dDiag.C_Check_OkC (dtb_u_u1122) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1122; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1120) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1117))))))

# 531 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1115 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u1117 = (match dtb_u_u1115 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1119) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1119))
  | Base_dDiag.C_Check_OkC (dtb_u_u1120) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1120))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u1120))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1121) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1121))
  | Base_dDiag.C_Check_OkC (dtb_u_u1122) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1122; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1120) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1117)))

# 544 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces = (fun (dtb_u_u1123 : string) (dtb_u_u1124 : string) (dtb_u_u1125 : string) (dtb_u_u1126 : string) (dtb_u_u1127 : string) (dtb_u_u1134 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1135 : string) (dtb_u_u1136 : string) (dtb_u_u1137 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1142 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1145 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u1123) dtb_u_u1124) dtb_u_u1125) dtb_u_u1126) dtb_u_u1127) dtb_u_u1134) dtb_u_u1135) dtb_u_u1136) dtb_u_u1137) dtb_u_u1142) in (let dtb_u_u1147 = (match dtb_u_u1145 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1149) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1149))
  | Base_dDiag.C_Check_OkC (dtb_u_u1150) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u1150)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1150))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1147))))))

# 544 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1145 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u1147 = (match dtb_u_u1145 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1149) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1149))
  | Base_dDiag.C_Check_OkC (dtb_u_u1150) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u1150)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1150))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1147)))

# 554 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces = (fun (dtb_u_u1151 : string) (dtb_u_u1152 : string) (dtb_u_u1153 : string) (dtb_u_u1154 : string) (dtb_u_u1155 : string) (dtb_u_u1162 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1163 : string) (dtb_u_u1164 : string) (dtb_u_u1165 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1170 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1173 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u1151) dtb_u_u1152) dtb_u_u1153) dtb_u_u1154) dtb_u_u1155) dtb_u_u1162) dtb_u_u1163) dtb_u_u1164) dtb_u_u1165) dtb_u_u1170) in (let dtb_u_u1175 = (match dtb_u_u1173 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1177) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1177))
  | Base_dDiag.C_Check_OkC (dtb_u_u1178) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u1178)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1178))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1175))))))

# 554 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1173 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u1175 = (match dtb_u_u1173 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1177) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1177))
  | Base_dDiag.C_Check_OkC (dtb_u_u1178) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u1178)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1178))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1175)))

# 1441 "Vuna/Compiler/Driver/Dt.vuna"
let v_materializedOwn = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let ourNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkg))) (B_dData_dTuple_dOps.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) ourNames))) ifaces)))

# 1199 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith = (fun (dtb_u_u1185 : string) (dtb_u_u1186 : string) (dtb_u_u1187 : string) (dtb_u_u1188 : string) (dtb_u_u1189 : string) (dtb_u_u1196 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1197 : string) (dtb_u_u1198 : string) (dtb_u_u1199 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1200 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1201 : t_AuxCache B_dData_dMaybe.t_Maybe) (dtb_u_u1202 : bool) (dtb_u_u1203 : string B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1204 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1196) in (let dtb_u_u1205 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1199)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u1200))) in (let dtb_u_u1206 = ((B_dData_dList.v_append dtb_u_u1199) dtb_u_u1200) in (Obj.repr ((fun (dtb_u_u1211 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1214 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1185) dtb_u_u1196) dtb_u_u1197) dtb_u_u1198) dtb_u_u1205) dtb_u_u1211) in (let dtb_u_u1216 = (match dtb_u_u1214 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1218) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1218))
  | Base_dDiag.C_Check_OkC (dtb_u_u1219) -> (match ((v_filterProjectToImports dtb_u_u1204) dtb_u_u1219) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1220; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1221 } -> (let dtb_u_u1222 = (((v_missingDepModules dtb_u_u1204) dtb_u_u1221) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1206)) in (let dtb_u_u1223 = (if ((B_dData_dList.v_length dtb_u_u1222) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1222))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1222) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = false; B_dData_dTuple.f_Tuple4_t4_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple4_t4_u2 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1201 })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1196)) ((v_preloadKeepOf dtb_u_u1206) dtb_u_u1221)) dtb_u_u1220) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1224) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1224))
  | Base_dDiag.C_Check_OkC (dtb_u_u1225) -> (let dtb_u_u1226 = (((((((v_dtIncrementalCheckedCore dtb_u_u1196) dtb_u_u1225) (((v_materializedDeps dtb_u_u1204) (v_resolvedParts dtb_u_u1225)) dtb_u_u1199)) (((v_materializedOwn dtb_u_u1204) (v_resolvedParts dtb_u_u1225)) dtb_u_u1200)) dtb_u_u1201) dtb_u_u1202) dtb_u_u1203) in (match dtb_u_u1226 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1227) -> (match dtb_u_u1227 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1228; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1229; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1230 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = true; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1228; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1229; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1230 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1231) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1231))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1216)))))))))

# 1199 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1204 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1205 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1206 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1214 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u1205) _u_ueffTok) in (let dtb_u_u1216 = (match dtb_u_u1214 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1218) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1218))
  | Base_dDiag.C_Check_OkC (dtb_u_u1219) -> (match ((v_filterProjectToImports dtb_u_u1204) dtb_u_u1219) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1220; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1221 } -> (let dtb_u_u1222 = (((v_missingDepModules dtb_u_u1204) dtb_u_u1221) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1206)) in (let dtb_u_u1223 = (if ((B_dData_dList.v_length dtb_u_u1222) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1222))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1222) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = false; B_dData_dTuple.f_Tuple4_t4_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple4_t4_u2 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple4_t4_u3 = cache })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1206) dtb_u_u1221)) dtb_u_u1220) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1224) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1224))
  | Base_dDiag.C_Check_OkC (dtb_u_u1225) -> (let dtb_u_u1226 = (((((((v_dtIncrementalCheckedCore ctx) dtb_u_u1225) (((v_materializedDeps dtb_u_u1204) (v_resolvedParts dtb_u_u1225)) depIfaces)) (((v_materializedOwn dtb_u_u1204) (v_resolvedParts dtb_u_u1225)) cleanIfaces)) cache) needPackage) unusedFile) in (match dtb_u_u1226 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1227) -> (match dtb_u_u1227 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1228; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1229; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1230 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = true; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1228; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1229; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1230 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1231) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1231))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1216))))))

# 1188 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing))

# 1188 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok))

# 1195 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label))))

# 1195 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label)))) _u_ueffTok))

# 1231 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabSourceIncremental = (fun (dtb_u_u1267 : string) (dtb_u_u1268 : string) (dtb_u_u1269 : string) (dtb_u_u1274 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1275 : string) (dtb_u_u1276 : string) (dtb_u_u1277 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1278 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1279 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1280 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1274) in (let dtb_u_u1281 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1277)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u1278))) in (let dtb_u_u1282 = ((B_dData_dList.v_append dtb_u_u1277) dtb_u_u1278) in (Obj.repr ((fun (dtb_u_u1287 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1290 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1267) dtb_u_u1274) dtb_u_u1275) dtb_u_u1276) dtb_u_u1281) dtb_u_u1287) in (let dtb_u_u1292 = (match dtb_u_u1290 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1294) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1294))
  | Base_dDiag.C_Check_OkC (dtb_u_u1295) -> (match ((v_filterProjectToImports dtb_u_u1280) dtb_u_u1295) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1296; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1297 } -> (let dtb_u_u1298 = (((v_missingDepModules dtb_u_u1280) dtb_u_u1297) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1282)) in (let dtb_u_u1299 = (if ((B_dData_dList.v_length dtb_u_u1298) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1298) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = false; B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dDriver.v_dtElabInfoEmpty; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1279 })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1274)) ((v_preloadKeepOf dtb_u_u1282) dtb_u_u1297)) dtb_u_u1296) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1300) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1300))
  | Base_dDiag.C_Check_OkC (dtb_u_u1301) -> (match (((((v_dtElabIncrementalCore dtb_u_u1274) dtb_u_u1301) (((v_materializedDeps dtb_u_u1280) (v_resolvedParts dtb_u_u1301)) dtb_u_u1277)) (((v_materializedOwn dtb_u_u1280) (v_resolvedParts dtb_u_u1301)) dtb_u_u1278)) dtb_u_u1279) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1302) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1302))
  | Base_dDiag.C_Check_OkC (dtb_u_u1303) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = true; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1303); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1303) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1292)))))))))

# 1231 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1280 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1281 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1282 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1290 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u1281) _u_ueffTok) in (let dtb_u_u1292 = (match dtb_u_u1290 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1294) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1294))
  | Base_dDiag.C_Check_OkC (dtb_u_u1295) -> (match ((v_filterProjectToImports dtb_u_u1280) dtb_u_u1295) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1296; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1297 } -> (let dtb_u_u1298 = (((v_missingDepModules dtb_u_u1280) dtb_u_u1297) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1282)) in (let dtb_u_u1299 = (if ((B_dData_dList.v_length dtb_u_u1298) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1298) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = false; B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dDriver.v_dtElabInfoEmpty; B_dData_dTuple.f_Tuple3_t3_u2 = cache })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1282) dtb_u_u1297)) dtb_u_u1296) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1300) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1300))
  | Base_dDiag.C_Check_OkC (dtb_u_u1301) -> (match (((((v_dtElabIncrementalCore ctx) dtb_u_u1301) (((v_materializedDeps dtb_u_u1280) (v_resolvedParts dtb_u_u1301)) depIfaces)) (((v_materializedOwn dtb_u_u1280) (v_resolvedParts dtb_u_u1301)) cleanIfaces)) cache) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1302) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1302))
  | Base_dDiag.C_Check_OkC (dtb_u_u1303) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = true; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1303); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1303) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1292))))))

# 1259 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental = (fun (dtb_u_u1304 : string) (dtb_u_u1305 : string) (dtb_u_u1306 : string) (dtb_u_u1311 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1312 : string) (dtb_u_u1313 : string) (dtb_u_u1314 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1315 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1316 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1321 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1324 = ((((((((((v_dtElabSourceIncremental_u_udirect dtb_u_u1304) dtb_u_u1305) dtb_u_u1306) dtb_u_u1311) dtb_u_u1312) dtb_u_u1313) dtb_u_u1314) dtb_u_u1315) dtb_u_u1316) dtb_u_u1321) in (let dtb_u_u1326 = (let dtb_u_u1328 = dtb_u_u1324 in (match dtb_u_u1328 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1329) -> (match dtb_u_u1329 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1330; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1331; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1332 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1330; B_dData_dTuple.f_Tuple3_t3_u1 = (dtb_u_u1331).Elab_dDriver.f_DtElabInfo_dtElabGoals; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1332 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1333) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1333))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u1326))))))

# 1259 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1324 = ((((((((((v_dtElabSourceIncremental_u_udirect nFs) nEnv) nProcess) ctx) label) source) depIfaces) cleanIfaces) cache) _u_ueffTok) in (let dtb_u_u1326 = (let dtb_u_u1328 = dtb_u_u1324 in (match dtb_u_u1328 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1329) -> (match dtb_u_u1329 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1330; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1331; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1332 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1330; B_dData_dTuple.f_Tuple3_t3_u1 = (dtb_u_u1331).Elab_dDriver.f_DtElabInfo_dtElabGoals; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1332 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1333) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1333))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u1326)))

# 1273 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental = (fun (dtb_u_u1334 : string) (dtb_u_u1335 : string) (dtb_u_u1336 : string) (dtb_u_u1337 : string) (dtb_u_u1338 : string) (dtb_u_u1345 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1346 : string) (dtb_u_u1347 : string) (dtb_u_u1348 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1349 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1354 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1357 = (((((((((((((v_dtCheckSourceIncremental_u_udirect dtb_u_u1334) dtb_u_u1335) dtb_u_u1336) dtb_u_u1337) dtb_u_u1338) dtb_u_u1345) dtb_u_u1346) dtb_u_u1347) dtb_u_u1348) B_dData_dList.C_List_Nil) dtb_u_u1349) true) dtb_u_u1354) in (let dtb_u_u1359 = (let dtb_u_u1361 = dtb_u_u1357 in (match dtb_u_u1361 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1362) -> (match dtb_u_u1362 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb_u_u1363; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1364; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1365; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1366 } -> (match dtb_u_u1365 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1367) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u1367).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1368) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1368))
  | Base_dDiag.C_Check_OkC (dtb_u_u1369) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1363; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1369; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1366 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1363; B_dData_dTuple.f_Tuple3_t3_u1 = ""; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1366 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1370) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1370))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u1359))))))

# 1273 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1357 = (((((((((((((v_dtCheckSourceIncremental_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) B_dData_dList.C_List_Nil) cache) true) _u_ueffTok) in (let dtb_u_u1359 = (let dtb_u_u1361 = dtb_u_u1357 in (match dtb_u_u1361 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1362) -> (match dtb_u_u1362 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb_u_u1363; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1364; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1365; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1366 } -> (match dtb_u_u1365 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1367) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u1367).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1368) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1368))
  | Base_dDiag.C_Check_OkC (dtb_u_u1369) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1363; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1369; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1366 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1363; B_dData_dTuple.f_Tuple3_t3_u1 = ""; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1366 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1370) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1370))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u1359)))

# 1373 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental = (fun (dtb_u_u1371 : string) (dtb_u_u1372 : string) (dtb_u_u1373 : string) (dtb_u_u1374 : string) (dtb_u_u1375 : string) (dtb_u_u1376 : string) (dtb_u_u1384 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1385 : string) (dtb_u_u1386 : bool) (dtb_u_u1387 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1388 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1393 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1396 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1371) dtb_u_u1373) dtb_u_u1374) dtb_u_u1384) (C_CheckTarget_TargetEntry (dtb_u_u1385))) dtb_u_u1387) dtb_u_u1388) dtb_u_u1393) in (match dtb_u_u1396 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1397) -> (let dtb_u_u1399 = (Base_dDiag.C_Check_ErrC (dtb_u_u1397)) in dtb_u_u1399)
  | Base_dDiag.C_Check_OkC (dtb_u_u1401) -> (let dtb_u_u1402 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1384) in (let dtb_u_u1403 = (v_resolvedParts dtb_u_u1401) in (let dtb_u_u1404 = (((v_materializedOwn dtb_u_u1402) dtb_u_u1403) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1388)) in (let dtb_u_u1405 = (((v_materializedDeps dtb_u_u1402) dtb_u_u1403) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1387)) in (match ((((v_dtIncrementalChecked dtb_u_u1384) dtb_u_u1401) dtb_u_u1405) dtb_u_u1404) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1406) -> (let dtb_u_u1408 = (Base_dDiag.C_Check_ErrC (dtb_u_u1406)) in dtb_u_u1408)
  | Base_dDiag.C_Check_OkC (dtb_u_u1410) -> ((Obj.magic ((((((((((((v_dtGenerateIncremental dtb_u_u1371) dtb_u_u1372) dtb_u_u1373) dtb_u_u1374) dtb_u_u1384) dtb_u_u1385) dtb_u_u1403) ((B_dData_dList.v_append dtb_u_u1387) dtb_u_u1388)) dtb_u_u1410) dtb_u_u1386) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing)) dtb_u_u1393)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1373 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1396 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) depIfaces) cleanIfaces) _u_ueffTok) in (match dtb_u_u1396 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1397) -> (let dtb_u_u1399 = (Base_dDiag.C_Check_ErrC (dtb_u_u1397)) in dtb_u_u1399)
  | Base_dDiag.C_Check_OkC (dtb_u_u1401) -> (let dtb_u_u1402 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1403 = (v_resolvedParts dtb_u_u1401) in (let dtb_u_u1404 = (((v_materializedOwn dtb_u_u1402) dtb_u_u1403) (Driver_dIface.v_restoreDefLocsSpans cleanIfaces)) in (let dtb_u_u1405 = (((v_materializedDeps dtb_u_u1402) dtb_u_u1403) (Driver_dIface.v_restoreDefLocsSpans depIfaces)) in (match ((((v_dtIncrementalChecked ctx) dtb_u_u1401) dtb_u_u1405) dtb_u_u1404) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1406) -> (let dtb_u_u1408 = (Base_dDiag.C_Check_ErrC (dtb_u_u1406)) in dtb_u_u1408)
  | Base_dDiag.C_Check_OkC (dtb_u_u1410) -> ((Obj.magic ((((((((((((v_dtGenerateIncremental nFs) nConsole) nEnv) nProcess) ctx) entry) dtb_u_u1403) ((B_dData_dList.v_append depIfaces) cleanIfaces)) dtb_u_u1410) printResult) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1448 "Vuna/Compiler/Driver/Dt.vuna"
let v_maybeIfaces = (fun (mm : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe B_dData_dList.C_List_Nil) mm))

# 1452 "Vuna/Compiler/Driver/Dt.vuna"
let v_testEntryOutcome = (fun (entry : string) (prog : Elab_dTypes.t_DtProgram) -> (match ((Driver_dDt_dInterp.v_mainInfoOfDefs entry) (Elab_dTypes.v_dtProgDefs prog)) with
  | Base_dDiag.C_Check_ErrC (dtb__406) -> (Base_dDiag.C_Check_ErrC (dtb__406))
  | Base_dDiag.C_Check_OkC (dtb__407) -> (if (Driver_dDt_dInterp.v_isPureTestKind (dtb__407).Driver_dDt_dInterp.f_MainInfo_miKind) then (match (Driver_dDt_dInterp.v_evalDtMain prog) with
  | Base_dDiag.C_Check_ErrC (dtb__408) -> (Base_dDiag.C_Check_ErrC (dtb__408))
  | Base_dDiag.C_Check_OkC (dtb__409) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__407).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__409 }))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__407).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dTuple.f_Tuple2_t2_u1 = "" })))
  | _ -> failwith "DT: impossible branch"
))

# 1465 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull = (fun (dtb_u_u1418 : string) (dtb_u_u1419 : string) (dtb_u_u1420 : string) (dtb_u_u1425 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1426 : string) -> (Obj.repr ((fun (dtb_u_u1431 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1434 = ((((((v_dtLoadParts_u_udirect dtb_u_u1418) dtb_u_u1419) dtb_u_u1420) dtb_u_u1425) (C_CheckTarget_TargetEntry (dtb_u_u1426))) dtb_u_u1431) in (let dtb_u_u1436 = (match dtb_u_u1434 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1438) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1438))
  | Base_dDiag.C_Check_OkC (dtb_u_u1439) -> (let dtb_u_u1440 = (v_resolvedParts dtb_u_u1439) in (let dtb_u_u1441 = (v_resolvedWarns dtb_u_u1439) in (let dtb_u_u1442 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1440)) in (let dtb_u_u1443 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1442)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1440)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1443)) (fun (dtb_u_u1444 : Elab_dTypes.t_DtProgram) -> (let dtb_u_u1445 = { f_CheckedPackage_checkedProgram = dtb_u_u1444; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1440); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1440); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = ((B_dData_dList.v_append dtb_u_u1441) (Elab_dTypes.v_dtProgWarnings dtb_u_u1444)) } in ((Base_dCommon.v_bind ((v_testEntryOutcome dtb_u_u1426) dtb_u_u1444)) (fun (dtb_u_u1446 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1446); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1446); f_PreparedTestEntry_pteParts = dtb_u_u1440; f_PreparedTestEntry_pteIfaces = B_dData_dList.C_List_Nil; f_PreparedTestEntry_pteChecked = dtb_u_u1445 })))))))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1436))))))

# 1465 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1434 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u1436 = (match dtb_u_u1434 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1438) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1438))
  | Base_dDiag.C_Check_OkC (dtb_u_u1439) -> (let dtb_u_u1440 = (v_resolvedParts dtb_u_u1439) in (let dtb_u_u1441 = (v_resolvedWarns dtb_u_u1439) in (let dtb_u_u1442 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1440)) in (let dtb_u_u1443 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1442)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1440)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1443)) (fun (dtb_u_u1444 : Elab_dTypes.t_DtProgram) -> (let dtb_u_u1445 = { f_CheckedPackage_checkedProgram = dtb_u_u1444; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1440); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1440); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = ((B_dData_dList.v_append dtb_u_u1441) (Elab_dTypes.v_dtProgWarnings dtb_u_u1444)) } in ((Base_dCommon.v_bind ((v_testEntryOutcome entry) dtb_u_u1444)) (fun (dtb_u_u1446 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1446); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1446); f_PreparedTestEntry_pteParts = dtb_u_u1440; f_PreparedTestEntry_pteIfaces = B_dData_dList.C_List_Nil; f_PreparedTestEntry_pteChecked = dtb_u_u1445 })))))))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1436)))

# 1493 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry = (fun (dtb_u_u1447 : string) (dtb_u_u1448 : string) (dtb_u_u1449 : string) (dtb_u_u1454 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1455 : string) (dtb_u_u1456 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1457 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (match dtb_u_u1456 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1458) -> (let dtb_u_u1459 = (v_maybeIfaces dtb_u_u1457) in (Obj.repr ((fun (dtb_u_u1464 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1467 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1447) dtb_u_u1448) dtb_u_u1449) dtb_u_u1454) (C_CheckTarget_TargetEntry (dtb_u_u1455))) dtb_u_u1458) dtb_u_u1459) dtb_u_u1464) in (let dtb_u_u1469 = (match dtb_u_u1467 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1471) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1471))
  | Base_dDiag.C_Check_OkC (dtb_u_u1472) -> (let dtb_u_u1473 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1454) in (let dtb_u_u1474 = (((v_materializedDeps dtb_u_u1473) (v_resolvedParts dtb_u_u1472)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1458)) in (let dtb_u_u1475 = (((v_materializedOwn dtb_u_u1473) (v_resolvedParts dtb_u_u1472)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1459)) in (let dtb_u_u1476 = (((((((v_dtIncrementalCheckedCore dtb_u_u1454) dtb_u_u1472) dtb_u_u1474) dtb_u_u1475) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1476 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1477) -> (match dtb_u_u1477 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1478; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1479; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1480 } -> (match dtb_u_u1479 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1481) -> ((Base_dCommon.v_bind ((v_testEntryOutcome dtb_u_u1455) (dtb_u_u1481).f_CheckedPackage_checkedProgram)) (fun (dtb_u_u1482 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1482); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1482); f_PreparedTestEntry_pteParts = (v_resolvedParts dtb_u_u1472); f_PreparedTestEntry_pteIfaces = ((B_dData_dList.v_append dtb_u_u1458) dtb_u_u1459); f_PreparedTestEntry_pteChecked = dtb_u_u1481 }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1483) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1483))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1469))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_dtEvalTestEntryFull dtb_u_u1447) dtb_u_u1448) dtb_u_u1449) dtb_u_u1454) dtb_u_u1455)
  | _ -> failwith "DT: impossible branch"
))

# 1493 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : string) (mc2 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc3 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1458) -> (let dtb_u_u1459 = (v_maybeIfaces mc3) in (let dtb_u_u1467 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) mc0) (C_CheckTarget_TargetEntry (mc1))) dtb_u_u1458) dtb_u_u1459) _u_ueffTok) in (let dtb_u_u1469 = (match dtb_u_u1467 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1471) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1471))
  | Base_dDiag.C_Check_OkC (dtb_u_u1472) -> (let dtb_u_u1473 = (Frontend_dPackages_dPkg.v_contextPackageName mc0) in (let dtb_u_u1474 = (((v_materializedDeps dtb_u_u1473) (v_resolvedParts dtb_u_u1472)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1458)) in (let dtb_u_u1475 = (((v_materializedOwn dtb_u_u1473) (v_resolvedParts dtb_u_u1472)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1459)) in (let dtb_u_u1476 = (((((((v_dtIncrementalCheckedCore mc0) dtb_u_u1472) dtb_u_u1474) dtb_u_u1475) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1476 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1477) -> (match dtb_u_u1477 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1478; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1479; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1480 } -> (match dtb_u_u1479 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1481) -> ((Base_dCommon.v_bind ((v_testEntryOutcome mc1) (dtb_u_u1481).f_CheckedPackage_checkedProgram)) (fun (dtb_u_u1482 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1482); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1482); f_PreparedTestEntry_pteParts = (v_resolvedParts dtb_u_u1472); f_PreparedTestEntry_pteIfaces = ((B_dData_dList.v_append dtb_u_u1458) dtb_u_u1459); f_PreparedTestEntry_pteChecked = dtb_u_u1481 }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1483) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1483))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1469)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_dtEvalTestEntryFull nFs) nEnv) nProcess) mc0) mc1)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1516 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsWithIfaces = (fun (dtb_u_u1484 : string) (dtb_u_u1485 : string) (dtb_u_u1486 : string) (dtb_u_u1491 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1492 : t_CheckTarget) (dtb_u_u1493 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u1494 = (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1493) in (Obj.repr ((fun (dtb_u_u1499 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1502 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u1499) in (let dtb_u_u1508 = Obj.obj ((match dtb_u_u1492 with
  | C_CheckTarget_TargetEntry (dtb_u_u1510) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded dtb_u_u1484) dtb_u_u1491) dtb_u_u1510) dtb_u_u1494)
  | C_CheckTarget_TargetEntryNoExports (dtb_u_u1511) -> ((((Loader_dFlatten.v_loadProjectWithPreloadedNoExports dtb_u_u1484) dtb_u_u1491) dtb_u_u1511) dtb_u_u1494)
  | C_CheckTarget_TargetModules (dtb_u_u1512) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded dtb_u_u1484) dtb_u_u1491) dtb_u_u1512) dtb_u_u1494)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1513 = (dtb_u_u1508 dtb_u_u1499) in (match dtb_u_u1513 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1514) -> (let dtb_u_u1516 = (Base_dDiag.C_Check_ErrC (dtb_u_u1514)) in dtb_u_u1516)
  | Base_dDiag.C_Check_OkC (dtb_u_u1518) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1491)) dtb_u_u1518) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1519; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1520 } -> (let dtb_u_u1528 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1499) in (let dtb_u_u1530 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1491)) ((v_preloadKeepOf dtb_u_u1493) dtb_u_u1520)) dtb_u_u1519) in dtb_u_u1530))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1516 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1494 = (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces) in (let dtb_u_u1502 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u1508 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u1510) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded nFs) ctx) dtb_u_u1510) dtb_u_u1494)
  | C_CheckTarget_TargetEntryNoExports (dtb_u_u1511) -> ((((Loader_dFlatten.v_loadProjectWithPreloadedNoExports nFs) ctx) dtb_u_u1511) dtb_u_u1494)
  | C_CheckTarget_TargetModules (dtb_u_u1512) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded nFs) ctx) dtb_u_u1512) dtb_u_u1494)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1513 = (dtb_u_u1508 _u_ueffTok) in (match dtb_u_u1513 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1514) -> (let dtb_u_u1516 = (Base_dDiag.C_Check_ErrC (dtb_u_u1514)) in dtb_u_u1516)
  | Base_dDiag.C_Check_OkC (dtb_u_u1518) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1518) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1519; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1520 } -> (let dtb_u_u1528 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u1530 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1520)) dtb_u_u1519) in dtb_u_u1530))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 1569 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith = (fun (dtb_u_u1532 : string) (dtb_u_u1533 : string) (dtb_u_u1534 : string) (dtb_u_u1535 : string) (dtb_u_u1541 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1542 : string) (dtb_u_u1543 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (dtb_u_u1544 : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (dtb_u_u1545 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1546 : bool) (dtb_u_u1547 : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> (let dtb_u_u1548 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1541) in (let dtb_u_u1549 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1543)) in (let dtb_u_u1550 = ((B_dData_dList.v_filter (fun (dtb_u_u1576 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1576) = dtb_u_u1548))) dtb_u_u1549) in (let dtb_u_u1551 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1550)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1543)) in (let dtb_u_u1552 = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) dtb_u_u1545) in (let dtb_u_u1553 = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) dtb_u_u1545) in (let dtb_u_u1554 = (Driver_dDt_dElabStart.v_depStartOf dtb_u_u1544) in (match (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf dtb_u_u1554)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1554)) dtb_u_u1552) dtb_u_u1553) dtb_u_u1551) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1555) -> (let dtb_u_u1557 = (Base_dDiag.C_Check_ErrC (dtb_u_u1555)) in (Obj.repr ((fun (dtb_u_u1558 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1557))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1559) -> (let dtb_u_u1560 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) dtb_u_u1544)) (Elab_dTypes.v_dtProgDatas dtb_u_u1559)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) dtb_u_u1544)) (Elab_dTypes.v_dtProgDefs dtb_u_u1559)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1559); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1559); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1559); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1559); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1559); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1559).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1559).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1559) } in (let dtb_u_u1561 = ((v_unitOwnersOfModules dtb_u_u1549) dtb_u_u1545) in (let dtb_u_u1562 = { f_CheckedPackage_checkedProgram = dtb_u_u1559; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1543); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1543); f_CheckedPackage_checkedInherited = (v_cachedNamesOf dtb_u_u1544); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1559) } in (Obj.repr ((fun (dtb_u_u1567 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1570 = ((((((((((((v_splitGenerate_u_udirect dtb_u_u1532) dtb_u_u1533) dtb_u_u1534) dtb_u_u1535) dtb_u_u1541) dtb_u_u1561) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1543)) dtb_u_u1560) dtb_u_u1546) dtb_u_u1547) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u1567) in (let dtb_u_u1572 = (match dtb_u_u1570 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1574) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1574))
  | Base_dDiag.C_Check_OkC (dtb_u_u1575) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1575; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1562 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1572))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1569 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (_uentry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1548 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1549 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let dtb_u_u1550 = ((B_dData_dList.v_filter (fun (dtb_u_u1576 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1576) = dtb_u_u1548))) dtb_u_u1549) in (let dtb_u_u1551 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1550)) (B_dData_dTuple_dOps.v_firstOf parts)) in (let dtb_u_u1552 = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let dtb_u_u1553 = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces) in (let dtb_u_u1554 = (Driver_dDt_dElabStart.v_depStartOf deps) in (match (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf dtb_u_u1554)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1554)) dtb_u_u1552) dtb_u_u1553) dtb_u_u1551) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1555) -> (let dtb_u_u1557 = (Base_dDiag.C_Check_ErrC (dtb_u_u1555)) in dtb_u_u1557)
  | Base_dDiag.C_Check_OkC (dtb_u_u1559) -> (let dtb_u_u1560 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas dtb_u_u1559)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps)) (Elab_dTypes.v_dtProgDefs dtb_u_u1559)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1559); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1559); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1559); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1559); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1559); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1559).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1559).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1559) } in (let dtb_u_u1561 = ((v_unitOwnersOfModules dtb_u_u1549) ifaces) in (let dtb_u_u1562 = { f_CheckedPackage_checkedProgram = dtb_u_u1559; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1559) } in (let dtb_u_u1570 = ((((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u1561) (B_dData_dTuple_dOps.v_firstOf parts)) dtb_u_u1560) printResult) extraDefLocs) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok) in (let dtb_u_u1572 = (match dtb_u_u1570 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1574) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1574))
  | Base_dDiag.C_Check_OkC (dtb_u_u1575) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1575; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1562 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1572)))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1552 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces = (fun (dtb_u_u1577 : string) (dtb_u_u1578 : string) (dtb_u_u1579 : string) (dtb_u_u1580 : string) (dtb_u_u1586 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1587 : string) (dtb_u_u1588 : bool) (dtb_u_u1589 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1594 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1597 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1594) in (let dtb_u_u1605 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect dtb_u_u1577) dtb_u_u1579) dtb_u_u1580) dtb_u_u1586) (C_CheckTarget_TargetEntry (dtb_u_u1587))) dtb_u_u1589) dtb_u_u1594) in (let dtb_u_u1611 = Obj.obj ((match dtb_u_u1605 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1613) -> (Obj.magic (let dtb_u_u1615 = (Base_dDiag.C_Check_ErrC (dtb_u_u1613)) in (Obj.repr ((fun (dtb_u_u1616 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1615)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1617) -> (let dtb_u_u1618 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1586)) (v_resolvedParts dtb_u_u1617)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1589))) in (((((((((((v_dtSplitPartsOursWith dtb_u_u1577) dtb_u_u1578) dtb_u_u1579) dtb_u_u1580) dtb_u_u1586) dtb_u_u1587) (v_resolvedParts dtb_u_u1617)) dtb_u_u1618) dtb_u_u1589) dtb_u_u1588) B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1619 = (dtb_u_u1611 dtb_u_u1594) in (let dtb_u_u1627 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1594) in (let dtb_u_u1629 = dtb_u_u1619 in dtb_u_u1629))))))))))

# 1552 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1597 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1605 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) ifaces) _u_ueffTok) in (let dtb_u_u1611 = Obj.obj ((match dtb_u_u1605 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1613) -> (Obj.magic (let dtb_u_u1615 = (Base_dDiag.C_Check_ErrC (dtb_u_u1613)) in (Obj.repr ((fun (dtb_u_u1616 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1615)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1617) -> (let dtb_u_u1618 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1617)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in (((((((((((v_dtSplitPartsOursWith nFs) nConsole) nEnv) nProcess) ctx) entry) (v_resolvedParts dtb_u_u1617)) dtb_u_u1618) ifaces) printResult) B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1619 = (dtb_u_u1611 _u_ueffTok) in (let dtb_u_u1627 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1629 = dtb_u_u1619 in dtb_u_u1629)))))))

# 1614 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts = (fun (dtb_u_u1631 : string) (dtb_u_u1632 : string) (dtb_u_u1633 : string) (dtb_u_u1634 : string) (dtb_u_u1640 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1641 : string) (dtb_u_u1642 : bool) -> (Obj.repr ((fun (dtb_u_u1647 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1650 = ((((((v_dtLoadParts_u_udirect dtb_u_u1631) dtb_u_u1633) dtb_u_u1634) dtb_u_u1640) (C_CheckTarget_TargetEntry (dtb_u_u1641))) dtb_u_u1647) in (match dtb_u_u1650 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1651) -> (let dtb_u_u1653 = (Base_dDiag.C_Check_ErrC (dtb_u_u1651)) in dtb_u_u1653)
  | Base_dDiag.C_Check_OkC (dtb_u_u1655) -> (let dtb_u_u1656 = (v_resolvedParts dtb_u_u1655) in (let dtb_u_u1657 = (v_resolvedWarns dtb_u_u1655) in (let dtb_u_u1658 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1656)) in (let dtb_u_u1659 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1658)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1656)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1659) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1660) -> (let dtb_u_u1662 = (Base_dDiag.C_Check_ErrC (dtb_u_u1660)) in dtb_u_u1662)
  | Base_dDiag.C_Check_OkC (dtb_u_u1664) -> (let dtb_u_u1672 = ((((((((((((v_splitGenerate_u_udirect dtb_u_u1631) dtb_u_u1632) dtb_u_u1633) dtb_u_u1634) dtb_u_u1640) ((v_unitOwnersOfModules dtb_u_u1658) B_dData_dList.C_List_Nil)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1656)) dtb_u_u1664) dtb_u_u1642) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u1647) in (let dtb_u_u1674 = (match dtb_u_u1672 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1676) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1676))
  | Base_dDiag.C_Check_OkC (dtb_u_u1677) -> (let dtb_u_u1678 = ((B_dData_dList.v_append dtb_u_u1657) (Elab_dTypes.v_dtProgWarnings dtb_u_u1664)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1677; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1664; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1656); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1656); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1678 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1674))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1614 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) _u_ueffTok -> (let dtb_u_u1650 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (match dtb_u_u1650 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1651) -> (let dtb_u_u1653 = (Base_dDiag.C_Check_ErrC (dtb_u_u1651)) in dtb_u_u1653)
  | Base_dDiag.C_Check_OkC (dtb_u_u1655) -> (let dtb_u_u1656 = (v_resolvedParts dtb_u_u1655) in (let dtb_u_u1657 = (v_resolvedWarns dtb_u_u1655) in (let dtb_u_u1658 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1656)) in (let dtb_u_u1659 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1658)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1656)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1659) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1660) -> (let dtb_u_u1662 = (Base_dDiag.C_Check_ErrC (dtb_u_u1660)) in dtb_u_u1662)
  | Base_dDiag.C_Check_OkC (dtb_u_u1664) -> (let dtb_u_u1672 = ((((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) ((v_unitOwnersOfModules dtb_u_u1658) B_dData_dList.C_List_Nil)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1656)) dtb_u_u1664) printResult) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok) in (let dtb_u_u1674 = (match dtb_u_u1672 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1676) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1676))
  | Base_dDiag.C_Check_OkC (dtb_u_u1677) -> (let dtb_u_u1678 = ((B_dData_dList.v_append dtb_u_u1657) (Elab_dTypes.v_dtProgWarnings dtb_u_u1664)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1677; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1664; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1656); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1656); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1678 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1674))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1644 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarnsPair = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (let checked = (B_dData_dTuple_dOps.v_secondOf p) in (let prog = (checked).f_CheckedPackage_checkedProgram in (let warns = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) (((((Driver_dDt_dWarn.v_unusedWarns ctx) (checked).f_CheckedPackage_checkedModules) (v_instSymsOf prog)) (Elab_dTypes.v_dtProgDatas prog)) (Elab_dTypes.v_dtProgDefs prog))) in { B_dData_dTuple.f_Tuple2_t2_u0 = warns; B_dData_dTuple.f_Tuple2_t2_u1 = { checked with f_CheckedPackage_checkedWarnings = warns } }))))

# 1302 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetIncrementalParts = (fun (dtb_u_u1684 : string) (dtb_u_u1685 : string) (dtb_u_u1686 : string) (dtb_u_u1691 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1692 : t_CheckTarget) (dtb_u_u1693 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1694 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1699 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1702 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1684) dtb_u_u1685) dtb_u_u1686) dtb_u_u1691) dtb_u_u1692) dtb_u_u1693) dtb_u_u1694) dtb_u_u1699) in (let dtb_u_u1704 = (match dtb_u_u1702 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1706) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1706))
  | Base_dDiag.C_Check_OkC (dtb_u_u1707) -> (match ((((v_dtIncrementalChecked dtb_u_u1691) dtb_u_u1707) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1691)) (v_resolvedParts dtb_u_u1707)) dtb_u_u1693)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1691)) (v_resolvedParts dtb_u_u1707)) dtb_u_u1694)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1708) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1708))
  | Base_dDiag.C_Check_OkC (dtb_u_u1709) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair dtb_u_u1691) { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u1709).f_CheckedPackage_checkedWarnings; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1709 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1704))))))

# 1302 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetIncrementalParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1702 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) target) depIfaces) cleanIfaces) _u_ueffTok) in (let dtb_u_u1704 = (match dtb_u_u1702 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1706) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1706))
  | Base_dDiag.C_Check_OkC (dtb_u_u1707) -> (match ((((v_dtIncrementalChecked ctx) dtb_u_u1707) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1707)) depIfaces)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1707)) cleanIfaces)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1708) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1708))
  | Base_dDiag.C_Check_OkC (dtb_u_u1709) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u1709).f_CheckedPackage_checkedWarnings; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1709 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1704)))

# 1655 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarns = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check) -> ((Base_dCommon.v_bind r) (fun (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) p))))))

# 1662 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering = (fun (dtb_u_u1713 : string) (dtb_u_u1714 : string) (dtb_u_u1715 : string) (dtb_u_u1720 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1721 : string) -> (Obj.repr ((fun (dtb_u_u1726 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1729 = ((((((v_dtLoad_u_udirect dtb_u_u1713) dtb_u_u1714) dtb_u_u1715) dtb_u_u1720) dtb_u_u1721) dtb_u_u1726) in (let dtb_u_u1731 = (match dtb_u_u1729 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1733) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1733))
  | Base_dDiag.C_Check_OkC (dtb_u_u1734) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u1734))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1731))))))

# 1662 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1729 = ((((((v_dtLoad_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u1731 = (match dtb_u_u1729 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1733) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1733))
  | Base_dDiag.C_Check_OkC (dtb_u_u1734) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u1734))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1731)))

# 1673 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering = (fun (dtb_u_u1735 : string) (dtb_u_u1736 : string) (dtb_u_u1737 : string) (dtb_u_u1742 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1743 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1748 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1751 = ((((((v_dtLoadParts_u_udirect dtb_u_u1735) dtb_u_u1736) dtb_u_u1737) dtb_u_u1742) (C_CheckTarget_TargetModules (dtb_u_u1743))) dtb_u_u1748) in (let dtb_u_u1753 = (match dtb_u_u1751 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1755) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1755))
  | Base_dDiag.C_Check_OkC (dtb_u_u1756) -> (Elab_dDriver.v_elabProgramErrors (v_dtProjectDecls (v_resolvedParts dtb_u_u1756)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1753))))))

# 1673 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1751 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetModules (names))) _u_ueffTok) in (let dtb_u_u1753 = (match dtb_u_u1751 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1755) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1755))
  | Base_dDiag.C_Check_OkC (dtb_u_u1756) -> (Elab_dDriver.v_elabProgramErrors (v_dtProjectDecls (v_resolvedParts dtb_u_u1756)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1753)))

# 1686 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkDtProgramOf = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((Lowering_dProgram.v_checkProgramCodegenOf datas) defs) globals))

# 161 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkDeclsWithWarns = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "decls-ready") else 0) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (_u : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (_u : int) -> decls))))) with
  | Base_dDiag.C_Check_ErrC (dtb__478) -> (Base_dDiag.C_Check_ErrC (dtb__478))
  | Base_dDiag.C_Check_OkC (dtb__479) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb__479)) (Elab_dTypes.v_dtProgDefs dtb__479)) (Elab_dTypes.v_dtProgGlobals dtb__479)) with
  | Base_dDiag.C_Check_ErrC (dtb__480) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb__480)))
  | Base_dDiag.C_Check_OkC (dtb__481) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append loaderWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings dtb__479)) (((((Driver_dDt_dWarn.v_unusedWarns ctx) modules) (v_instSymsOf dtb__479)) (Elab_dTypes.v_dtProgDatas dtb__479)) (Elab_dTypes.v_dtProgDefs dtb__479)))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 188 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPartsWithProgram = (fun (dtb_u_u1775 : string) (dtb_u_u1776 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u1781 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1782 = Obj.obj (dtb_u_u1776) in (let dtb_u_u1784 = (dtb_u_u1782 dtb_u_u1781) in (let dtb_u_u1786 = (match dtb_u_u1784 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1788) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1788))
  | Base_dDiag.C_Check_OkC (dtb_u_u1789) -> (match dtb_u_u1789 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1790; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1791; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1792 } -> (let dtb_u_u1793 = ((v_sealOpaqueDecls dtb_u_u1792) dtb_u_u1791) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u1794 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u1795 : int) -> dtb_u_u1793))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1796) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1796))
  | Base_dDiag.C_Check_OkC (dtb_u_u1797) -> (let dtb_u_u1798 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u1799 = ((B_dData_dList.v_append dtb_u_u1790) (Elab_dTypes.v_dtProgWarnings dtb_u_u1797)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u1800 : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u1797)) (Elab_dTypes.v_dtProgDefs dtb_u_u1797)) (Elab_dTypes.v_dtProgGlobals dtb_u_u1797)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1801) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u1801)))
  | Base_dDiag.C_Check_OkC (dtb_u_u1802) -> (let dtb_u_u1803 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1799; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1797; f_CheckedPackage_checkedModules = dtb_u_u1792; f_CheckedPackage_checkedEntryDecls = dtb_u_u1791; f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1799 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1786)))))))

# 188 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPartsWithProgram_u_udirect = (fun (_upkg : string) (loaded : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u1782 = Obj.obj (loaded) in (let dtb_u_u1784 = (dtb_u_u1782 _u_ueffTok) in (let dtb_u_u1786 = (match dtb_u_u1784 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1788) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1788))
  | Base_dDiag.C_Check_OkC (dtb_u_u1789) -> (match dtb_u_u1789 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1790; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1791; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1792 } -> (let dtb_u_u1793 = ((v_sealOpaqueDecls dtb_u_u1792) dtb_u_u1791) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u1794 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u1795 : int) -> dtb_u_u1793))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1796) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1796))
  | Base_dDiag.C_Check_OkC (dtb_u_u1797) -> (let dtb_u_u1798 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u1799 = ((B_dData_dList.v_append dtb_u_u1790) (Elab_dTypes.v_dtProgWarnings dtb_u_u1797)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u1800 : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u1797)) (Elab_dTypes.v_dtProgDefs dtb_u_u1797)) (Elab_dTypes.v_dtProgGlobals dtb_u_u1797)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1801) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u1801)))
  | Base_dDiag.C_Check_OkC (dtb_u_u1802) -> (let dtb_u_u1803 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1799; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1797; f_CheckedPackage_checkedModules = dtb_u_u1792; f_CheckedPackage_checkedEntryDecls = dtb_u_u1791; f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1799 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1786))))

# 182 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetParts = (fun (dtb_u_u1804 : string) (dtb_u_u1805 : string) (dtb_u_u1806 : string) (dtb_u_u1811 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1812 : t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u1817 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1820 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1811)) (((((v_dtLoadParts dtb_u_u1804) dtb_u_u1805) dtb_u_u1806) dtb_u_u1811) dtb_u_u1812)) dtb_u_u1817) in (let dtb_u_u1822 = ((v_addUnusedWarns dtb_u_u1811) dtb_u_u1820) in dtb_u_u1822))))))

# 182 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) _u_ueffTok -> (let dtb_u_u1820 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (((((v_dtLoadParts nFs) nEnv) nProcess) ctx) target)) _u_ueffTok) in (let dtb_u_u1822 = ((v_addUnusedWarns ctx) dtb_u_u1820) in dtb_u_u1822)))

# 264 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck = (fun (dtb_u_u1824 : string) (dtb_u_u1825 : string) (dtb_u_u1826 : string) (dtb_u_u1831 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1832 : string) -> (Obj.repr ((fun (dtb_u_u1837 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1840 = ((((((v_dtLoadParts_u_udirect dtb_u_u1824) dtb_u_u1825) dtb_u_u1826) dtb_u_u1831) (C_CheckTarget_TargetEntry (dtb_u_u1832))) dtb_u_u1837) in (let dtb_u_u1842 = (match dtb_u_u1840 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1844) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1844))
  | Base_dDiag.C_Check_OkC (dtb_u_u1845) -> (match dtb_u_u1845 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1846; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1847; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1848 } -> (let dtb_u_u1849 = dtb_u_u1848 in (let dtb_u_u1850 = ((v_sealOpaqueDecls dtb_u_u1848) dtb_u_u1847) in ((((v_checkDeclsWithWarns dtb_u_u1831) dtb_u_u1849) dtb_u_u1846) dtb_u_u1850)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1842))))))

# 264 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1840 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u1842 = (match dtb_u_u1840 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1844) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1844))
  | Base_dDiag.C_Check_OkC (dtb_u_u1845) -> (match dtb_u_u1845 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1846; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1847; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1848 } -> (let dtb_u_u1849 = dtb_u_u1848 in (let dtb_u_u1850 = ((v_sealOpaqueDecls dtb_u_u1848) dtb_u_u1847) in ((((v_checkDeclsWithWarns ctx) dtb_u_u1849) dtb_u_u1846) dtb_u_u1850)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1842)))

# 919 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckOursParts = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (match resolved with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__502; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__503; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__504 } -> (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder dtb__504) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) ours)) dtb__503) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let preparedAux = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces) in (let start = (Driver_dDt_dElabStart.v_depStartOf deps) in ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf start)) (B_dData_dTuple_dOps.v_secondOf start)) termRecords) preparedAux) decls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas prog)) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (((v_checkDtProgramOf allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))))) (fun (_u : int) -> (let warns = ((B_dData_dList.v_append dtb__502) (Elab_dTypes.v_dtProgWarnings prog)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = warns; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = prog; f_CheckedPackage_checkedModules = dtb__504; f_CheckedPackage_checkedEntryDecls = dtb__503; f_CheckedPackage_checkedInherited = (v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = warns } })))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 411 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces = (fun (dtb_u_u1871 : string) (dtb_u_u1872 : string) (dtb_u_u1873 : string) (dtb_u_u1878 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1879 : string) (dtb_u_u1880 : string) (dtb_u_u1881 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u1882 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1881)))) else 0) in (Obj.repr ((fun (dtb_u_u1887 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1890 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1871) dtb_u_u1878) dtb_u_u1879) dtb_u_u1880) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1881)) dtb_u_u1887) in (match dtb_u_u1890 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1891) -> (let dtb_u_u1893 = (Base_dDiag.C_Check_ErrC (dtb_u_u1891)) in dtb_u_u1893)
  | Base_dDiag.C_Check_OkC (dtb_u_u1895) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1878)) dtb_u_u1895) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1896; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1897 } -> (let dtb_u_u1898 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1878)) dtb_u_u1897) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1881)) in (let dtb_u_u1899 = (if ((B_dData_dList.v_length dtb_u_u1898) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1898))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1898) = 0) then (let dtb_u_u1901 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1878)) ((v_preloadKeepOf dtb_u_u1881) dtb_u_u1897)) dtb_u_u1896) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1903) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1903))
  | Base_dDiag.C_Check_OkC (dtb_u_u1904) -> (let dtb_u_u1905 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1878)) (v_resolvedParts dtb_u_u1904)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1881))) in (match ((((v_dtCheckOursParts dtb_u_u1878) dtb_u_u1904) dtb_u_u1905) dtb_u_u1881) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1906) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1906))
  | Base_dDiag.C_Check_OkC (dtb_u_u1907) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1907)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1901) else ((Obj.magic ((((((v_dtCheckSource dtb_u_u1871) dtb_u_u1872) dtb_u_u1873) dtb_u_u1878) dtb_u_u1879) dtb_u_u1880)) dtb_u_u1887))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 411 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1882 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u1890 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u1890 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1891) -> (let dtb_u_u1893 = (Base_dDiag.C_Check_ErrC (dtb_u_u1891)) in dtb_u_u1893)
  | Base_dDiag.C_Check_OkC (dtb_u_u1895) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1895) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1896; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1897 } -> (let dtb_u_u1898 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1897) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ifaces)) in (let dtb_u_u1899 = (if ((B_dData_dList.v_length dtb_u_u1898) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1898))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1898) = 0) then (let dtb_u_u1901 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1897)) dtb_u_u1896) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1903) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1903))
  | Base_dDiag.C_Check_OkC (dtb_u_u1904) -> (let dtb_u_u1905 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1904)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in (match ((((v_dtCheckOursParts ctx) dtb_u_u1904) dtb_u_u1905) ifaces) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1906) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1906))
  | Base_dDiag.C_Check_OkC (dtb_u_u1907) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1907)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1901) else ((Obj.magic ((((((v_dtCheckSource nFs) nEnv) nProcess) ctx) label) source)) _u_ueffTok))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1291 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceChecked = (fun (dtb_u_u1908 : string) (dtb_u_u1909 : string) (dtb_u_u1910 : string) (dtb_u_u1915 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1916 : string) (dtb_u_u1917 : string) -> (Obj.repr ((fun (dtb_u_u1922 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1925 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u1908) dtb_u_u1915) dtb_u_u1916) dtb_u_u1917) dtb_u_u1922) in (match dtb_u_u1925 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1926) -> (let dtb_u_u1928 = (Base_dDiag.C_Check_ErrC (dtb_u_u1926)) in dtb_u_u1928)
  | Base_dDiag.C_Check_OkC (dtb_u_u1930) -> (let dtb_u_u1938 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1922) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1915)) (let dtb_u_u1940 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1915)) dtb_u_u1930) in (Obj.repr ((fun (dtb_u_u1941 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1940)))))) dtb_u_u1922))
  | _ -> failwith "DT: impossible branch"
))))))

# 1291 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceChecked_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1925 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (match dtb_u_u1925 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1926) -> (let dtb_u_u1928 = (Base_dDiag.C_Check_ErrC (dtb_u_u1926)) in dtb_u_u1928)
  | Base_dDiag.C_Check_OkC (dtb_u_u1930) -> (let dtb_u_u1938 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (let dtb_u_u1940 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u1930) in (Obj.repr ((fun (dtb_u_u1941 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1940)))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))

# 302 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckModuleFile = (fun (dtb_u_u1942 : string) (dtb_u_u1943 : string) (dtb_u_u1944 : string) (dtb_u_u1949 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1950 : string) -> (Obj.repr ((fun (dtb_u_u1955 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1958 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1942) dtb_u_u1950) dtb_u_u1955) in (let dtb_u_u1966 = (((((((v_dtCheckSourceChecked_u_udirect dtb_u_u1942) dtb_u_u1943) dtb_u_u1944) dtb_u_u1949) dtb_u_u1950) dtb_u_u1958) dtb_u_u1955) in (let dtb_u_u1968 = (match dtb_u_u1966 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1970) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1970))
  | Base_dDiag.C_Check_OkC (dtb_u_u1971) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1971)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1968)))))))

# 302 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckModuleFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (let dtb_u_u1958 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u1966 = (((((((v_dtCheckSourceChecked_u_udirect nFs) nEnv) nProcess) ctx) path) dtb_u_u1958) _u_ueffTok) in (let dtb_u_u1968 = (match dtb_u_u1966 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1970) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1970))
  | Base_dDiag.C_Check_OkC (dtb_u_u1971) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1971)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1968))))

# 1536 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetWithIfacesParts = (fun (dtb_u_u1972 : string) (dtb_u_u1973 : string) (dtb_u_u1974 : string) (dtb_u_u1979 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1980 : t_CheckTarget) (dtb_u_u1981 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1986 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1989 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect dtb_u_u1972) dtb_u_u1973) dtb_u_u1974) dtb_u_u1979) dtb_u_u1980) dtb_u_u1981) dtb_u_u1986) in (let dtb_u_u1991 = (match dtb_u_u1989 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1993) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1993))
  | Base_dDiag.C_Check_OkC (dtb_u_u1994) -> (let dtb_u_u1995 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1979)) (v_resolvedParts dtb_u_u1994)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1981))) in ((Base_dCommon.v_bind ((((v_dtCheckOursParts dtb_u_u1979) dtb_u_u1994) dtb_u_u1995) dtb_u_u1981)) (fun (dtb_u_u1996 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair dtb_u_u1979) dtb_u_u1996))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1991))))))

# 1536 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetWithIfacesParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1989 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) target) ifaces) _u_ueffTok) in (let dtb_u_u1991 = (match dtb_u_u1989 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1993) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1993))
  | Base_dDiag.C_Check_OkC (dtb_u_u1994) -> (let dtb_u_u1995 = (Driver_dDt_dElabStart.v_depProgramsOf (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (v_resolvedParts dtb_u_u1994)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in ((Base_dCommon.v_bind ((((v_dtCheckOursParts ctx) dtb_u_u1994) dtb_u_u1995) ifaces)) (fun (dtb_u_u1996 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) dtb_u_u1996))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1991)))

# 63 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedProgram = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__531; f_CheckedPackage_checkedModules = dtb__532; f_CheckedPackage_checkedEntryDecls = dtb__533; f_CheckedPackage_checkedInherited = dtb__534; f_CheckedPackage_checkedWarnings = dtb__535 } -> dtb__531
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedModules = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__536; f_CheckedPackage_checkedModules = dtb__537; f_CheckedPackage_checkedEntryDecls = dtb__538; f_CheckedPackage_checkedInherited = dtb__539; f_CheckedPackage_checkedWarnings = dtb__540 } -> dtb__537
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedEntryDecls = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__541; f_CheckedPackage_checkedModules = dtb__542; f_CheckedPackage_checkedEntryDecls = dtb__543; f_CheckedPackage_checkedInherited = dtb__544; f_CheckedPackage_checkedWarnings = dtb__545 } -> dtb__543
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedInherited = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__546; f_CheckedPackage_checkedModules = dtb__547; f_CheckedPackage_checkedEntryDecls = dtb__548; f_CheckedPackage_checkedInherited = dtb__549; f_CheckedPackage_checkedWarnings = dtb__550 } -> dtb__549
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedWarnings = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__551; f_CheckedPackage_checkedModules = dtb__552; f_CheckedPackage_checkedEntryDecls = dtb__553; f_CheckedPackage_checkedInherited = dtb__554; f_CheckedPackage_checkedWarnings = dtb__555 } -> dtb__555
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteKind = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__556; f_PreparedTestEntry_pteOutput = dtb__557; f_PreparedTestEntry_pteParts = dtb__558; f_PreparedTestEntry_pteIfaces = dtb__559; f_PreparedTestEntry_pteChecked = dtb__560 } -> dtb__556
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteOutput = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__561; f_PreparedTestEntry_pteOutput = dtb__562; f_PreparedTestEntry_pteParts = dtb__563; f_PreparedTestEntry_pteIfaces = dtb__564; f_PreparedTestEntry_pteChecked = dtb__565 } -> dtb__562
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteParts = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__566; f_PreparedTestEntry_pteOutput = dtb__567; f_PreparedTestEntry_pteParts = dtb__568; f_PreparedTestEntry_pteIfaces = dtb__569; f_PreparedTestEntry_pteChecked = dtb__570 } -> dtb__568
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteIfaces = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__571; f_PreparedTestEntry_pteOutput = dtb__572; f_PreparedTestEntry_pteParts = dtb__573; f_PreparedTestEntry_pteIfaces = dtb__574; f_PreparedTestEntry_pteChecked = dtb__575 } -> dtb__574
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteChecked = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__576; f_PreparedTestEntry_pteOutput = dtb__577; f_PreparedTestEntry_pteParts = dtb__578; f_PreparedTestEntry_pteIfaces = dtb__579; f_PreparedTestEntry_pteChecked = dtb__580 } -> dtb__580
  | _ -> failwith "DT: impossible branch"
))

# 576 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaId = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__581; f_GenMeta_genMetaName = dtb__582; f_GenMeta_genMetaKind = dtb__583 } -> dtb__581
  | _ -> failwith "DT: impossible branch"
))

# 577 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaName = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__584; f_GenMeta_genMetaName = dtb__585; f_GenMeta_genMetaKind = dtb__586 } -> dtb__585
  | _ -> failwith "DT: impossible branch"
))

# 578 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaKind = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__587; f_GenMeta_genMetaName = dtb__588; f_GenMeta_genMetaKind = dtb__589 } -> dtb__589
  | _ -> failwith "DT: impossible branch"
))

# 999 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheKey = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__590; f_AuxCache_auxCacheDecls = dtb__591; f_AuxCache_auxCacheStart = dtb__592; f_AuxCache_auxCacheDepCps = dtb__593; f_AuxCache_auxCacheCleanCps = dtb__594 } -> dtb__590
  | _ -> failwith "DT: impossible branch"
))

# 1000 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheDecls = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__595; f_AuxCache_auxCacheDecls = dtb__596; f_AuxCache_auxCacheStart = dtb__597; f_AuxCache_auxCacheDepCps = dtb__598; f_AuxCache_auxCacheCleanCps = dtb__599 } -> dtb__596
  | _ -> failwith "DT: impossible branch"
))

# 1001 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheStart = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__600; f_AuxCache_auxCacheDecls = dtb__601; f_AuxCache_auxCacheStart = dtb__602; f_AuxCache_auxCacheDepCps = dtb__603; f_AuxCache_auxCacheCleanCps = dtb__604 } -> dtb__602
  | _ -> failwith "DT: impossible branch"
))

# 1002 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheDepCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__605; f_AuxCache_auxCacheDecls = dtb__606; f_AuxCache_auxCacheStart = dtb__607; f_AuxCache_auxCacheDepCps = dtb__608; f_AuxCache_auxCacheCleanCps = dtb__609 } -> dtb__608
  | _ -> failwith "DT: impossible branch"
))

# 1003 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheCleanCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__610; f_AuxCache_auxCacheDecls = dtb__611; f_AuxCache_auxCacheStart = dtb__612; f_AuxCache_auxCacheDepCps = dtb__613; f_AuxCache_auxCacheCleanCps = dtb__614 } -> dtb__614
  | _ -> failwith "DT: impossible branch"
))

# 1040 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartEc = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__615; f_DtIncrSetup_dsStartGlobals = dtb__616; f_DtIncrSetup_dsTermRecords = dtb__617; f_DtIncrSetup_dsPrepared = dtb__618; f_DtIncrSetup_dsDecls = dtb__619; f_DtIncrSetup_dsWarns = dtb__620; f_DtIncrSetup_dsDepCps = dtb__621; f_DtIncrSetup_dsCleanCps = dtb__622; f_DtIncrSetup_dsNext = dtb__623 } -> dtb__615
  | _ -> failwith "DT: impossible branch"
))

# 1041 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartGlobals = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__624; f_DtIncrSetup_dsStartGlobals = dtb__625; f_DtIncrSetup_dsTermRecords = dtb__626; f_DtIncrSetup_dsPrepared = dtb__627; f_DtIncrSetup_dsDecls = dtb__628; f_DtIncrSetup_dsWarns = dtb__629; f_DtIncrSetup_dsDepCps = dtb__630; f_DtIncrSetup_dsCleanCps = dtb__631; f_DtIncrSetup_dsNext = dtb__632 } -> dtb__625
  | _ -> failwith "DT: impossible branch"
))

# 1042 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsTermRecords = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__633; f_DtIncrSetup_dsStartGlobals = dtb__634; f_DtIncrSetup_dsTermRecords = dtb__635; f_DtIncrSetup_dsPrepared = dtb__636; f_DtIncrSetup_dsDecls = dtb__637; f_DtIncrSetup_dsWarns = dtb__638; f_DtIncrSetup_dsDepCps = dtb__639; f_DtIncrSetup_dsCleanCps = dtb__640; f_DtIncrSetup_dsNext = dtb__641 } -> dtb__635
  | _ -> failwith "DT: impossible branch"
))

# 1043 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsPrepared = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__642; f_DtIncrSetup_dsStartGlobals = dtb__643; f_DtIncrSetup_dsTermRecords = dtb__644; f_DtIncrSetup_dsPrepared = dtb__645; f_DtIncrSetup_dsDecls = dtb__646; f_DtIncrSetup_dsWarns = dtb__647; f_DtIncrSetup_dsDepCps = dtb__648; f_DtIncrSetup_dsCleanCps = dtb__649; f_DtIncrSetup_dsNext = dtb__650 } -> dtb__645
  | _ -> failwith "DT: impossible branch"
))

# 1044 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDecls = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__651; f_DtIncrSetup_dsStartGlobals = dtb__652; f_DtIncrSetup_dsTermRecords = dtb__653; f_DtIncrSetup_dsPrepared = dtb__654; f_DtIncrSetup_dsDecls = dtb__655; f_DtIncrSetup_dsWarns = dtb__656; f_DtIncrSetup_dsDepCps = dtb__657; f_DtIncrSetup_dsCleanCps = dtb__658; f_DtIncrSetup_dsNext = dtb__659 } -> dtb__655
  | _ -> failwith "DT: impossible branch"
))

# 1045 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsWarns = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__660; f_DtIncrSetup_dsStartGlobals = dtb__661; f_DtIncrSetup_dsTermRecords = dtb__662; f_DtIncrSetup_dsPrepared = dtb__663; f_DtIncrSetup_dsDecls = dtb__664; f_DtIncrSetup_dsWarns = dtb__665; f_DtIncrSetup_dsDepCps = dtb__666; f_DtIncrSetup_dsCleanCps = dtb__667; f_DtIncrSetup_dsNext = dtb__668 } -> dtb__665
  | _ -> failwith "DT: impossible branch"
))

# 1046 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDepCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__669; f_DtIncrSetup_dsStartGlobals = dtb__670; f_DtIncrSetup_dsTermRecords = dtb__671; f_DtIncrSetup_dsPrepared = dtb__672; f_DtIncrSetup_dsDecls = dtb__673; f_DtIncrSetup_dsWarns = dtb__674; f_DtIncrSetup_dsDepCps = dtb__675; f_DtIncrSetup_dsCleanCps = dtb__676; f_DtIncrSetup_dsNext = dtb__677 } -> dtb__675
  | _ -> failwith "DT: impossible branch"
))

# 1047 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsCleanCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__678; f_DtIncrSetup_dsStartGlobals = dtb__679; f_DtIncrSetup_dsTermRecords = dtb__680; f_DtIncrSetup_dsPrepared = dtb__681; f_DtIncrSetup_dsDecls = dtb__682; f_DtIncrSetup_dsWarns = dtb__683; f_DtIncrSetup_dsDepCps = dtb__684; f_DtIncrSetup_dsCleanCps = dtb__685; f_DtIncrSetup_dsNext = dtb__686 } -> dtb__685
  | _ -> failwith "DT: impossible branch"
))

# 1048 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsNext = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__687; f_DtIncrSetup_dsStartGlobals = dtb__688; f_DtIncrSetup_dsTermRecords = dtb__689; f_DtIncrSetup_dsPrepared = dtb__690; f_DtIncrSetup_dsDecls = dtb__691; f_DtIncrSetup_dsWarns = dtb__692; f_DtIncrSetup_dsDepCps = dtb__693; f_DtIncrSetup_dsCleanCps = dtb__694; f_DtIncrSetup_dsNext = dtb__695 } -> dtb__695
  | _ -> failwith "DT: impossible branch"
))

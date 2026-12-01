open Vuna_runtime
type t_CheckedPackage = { f_CheckedPackage_checkedProgram : Elab_dTypes.t_DtProgram; f_CheckedPackage_checkedModules : Loader_dModules.t_Module B_dData_dList.t_List; f_CheckedPackage_checkedEntryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_CheckedPackage_checkedInherited : string B_dData_dList.t_List; f_CheckedPackage_checkedWarnings : Base_dDiag.t_Diagnostic B_dData_dList.t_List }
and t_CheckTarget = C_CheckTarget_TargetEntry of (string) | C_CheckTarget_TargetModules of (string B_dData_dList.t_List)
and t_GenMeta = { f_GenMeta_genMetaId : int; f_GenMeta_genMetaName : string; f_GenMeta_genMetaKind : Core_dTerm.t_Term }
and t_AuxCache = { f_AuxCache_auxCacheKey : string; f_AuxCache_auxCacheDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_AuxCache_auxCacheStart : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair; f_AuxCache_auxCacheDepCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_AuxCache_auxCacheCleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List }
and t_DtIncrSetup = { f_DtIncrSetup_dsStartEc : Elab_dTypes.t_Ec; f_DtIncrSetup_dsStartGlobals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List; f_DtIncrSetup_dsTermRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List; f_DtIncrSetup_dsPrepared : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List; f_DtIncrSetup_dsDepCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_DtIncrSetup_dsCleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_DtIncrSetup_dsNext : t_AuxCache B_dData_dMaybe.t_Maybe }

# 87 "Vuna/Compiler/Driver/Dt.vuna"
let v_targetSubject = (fun (mc0 : t_CheckTarget) -> (match mc0 with
  | C_CheckTarget_TargetModules (dtb__0) -> ((B_dData_dString.v_join "\n") dtb__0)
  | C_CheckTarget_TargetEntry (dtb__1) -> dtb__1
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Compiler/Driver/Dt.vuna"
let v_targetSubjectKind = (fun (mc0 : t_CheckTarget) -> (match mc0 with
  | C_CheckTarget_TargetModules (dtb__2) -> "check-lib"
  | C_CheckTarget_TargetEntry (dtb__3) -> "check"
  | _ -> failwith "DT: impossible branch"
))

# 98 "Vuna/Compiler/Driver/Dt.vuna"
let v_unusedWarnsOfTarget = (fun (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : t_CheckTarget) -> (match mc1 with
  | C_CheckTarget_TargetModules (dtb__4) -> (Driver_dDt_dWarn.v_unusedWarnsForLibrary mc0)
  | C_CheckTarget_TargetEntry (dtb__5) -> (Driver_dDt_dWarn.v_unusedWarnsForPackage mc0)
  | _ -> failwith "DT: impossible branch"
))

# 104 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtProjectDecls = (fun (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) -> ((Loader_dModules.v_moduleTopoDecls (B_dData_dPair.v_firstOf parts)) (B_dData_dPair.v_secondOf parts)))

# 108 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoad = (fun (dtb_u_u12 : string) (dtb_u_u13 : string) (dtb_u_u14 : string) (dtb_u_u19 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u20 : string) -> (let dtb_u_u21 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-start") else 0) in (Obj.repr ((fun (dtb_u_u26 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u29 = ((((Loader_dFlatten.v_loadProject_u_udirect dtb_u_u12) dtb_u_u19) dtb_u_u20) dtb_u_u26) in (let dtb_u_u31 = (match dtb_u_u29 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u33) -> (Base_dDiag.C_Check_ErrC (dtb_u_u33))
  | Base_dDiag.C_Check_OkC (dtb_u_u34) -> (let dtb_u_u35 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-modules-done") else 0) in (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u19)) dtb_u_u34) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u36) -> (Base_dDiag.C_Check_ErrC (dtb_u_u36))
  | Base_dDiag.C_Check_OkC (dtb_u_u37) -> (let dtb_u_u38 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "resolve-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u37)); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_firstOf dtb_u_u37) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u31)))))))

# 108 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoad_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u21 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-start") else 0) in (let dtb_u_u29 = ((((Loader_dFlatten.v_loadProject_u_udirect nFs) ctx) entry) _u_ueffTok) in (let dtb_u_u31 = (match dtb_u_u29 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u33) -> (Base_dDiag.C_Check_ErrC (dtb_u_u33))
  | Base_dDiag.C_Check_OkC (dtb_u_u34) -> (let dtb_u_u35 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-modules-done") else 0) in (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u34) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u36) -> (Base_dDiag.C_Check_ErrC (dtb_u_u36))
  | Base_dDiag.C_Check_OkC (dtb_u_u37) -> (let dtb_u_u38 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "resolve-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u37)); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_firstOf dtb_u_u37) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u31))))

# 133 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadParts = (fun (dtb_u_u39 : string) (dtb_u_u40 : string) (dtb_u_u41 : string) (dtb_u_u46 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u47 : t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u52 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u55 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u52) in (let dtb_u_u61 = Obj.obj ((match dtb_u_u47 with
  | C_CheckTarget_TargetEntry (dtb_u_u63) -> (((Loader_dFlatten.v_loadProject dtb_u_u39) dtb_u_u46) dtb_u_u63)
  | C_CheckTarget_TargetModules (dtb_u_u64) -> (((Loader_dFlatten.v_loadProjectModules dtb_u_u39) dtb_u_u46) dtb_u_u64)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u65 = (dtb_u_u61 dtb_u_u52) in (match dtb_u_u65 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u66) -> (let dtb_u_u68 = (Base_dDiag.C_Check_ErrC (dtb_u_u66)) in dtb_u_u68)
  | Base_dDiag.C_Check_OkC (dtb_u_u70) -> (let dtb_u_u78 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u52) in (let dtb_u_u80 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u46)) dtb_u_u70) in dtb_u_u80))
  | _ -> failwith "DT: impossible branch"
))))))))

# 133 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) _u_ueffTok -> (let dtb_u_u55 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u61 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u63) -> (((Loader_dFlatten.v_loadProject nFs) ctx) dtb_u_u63)
  | C_CheckTarget_TargetModules (dtb_u_u64) -> (((Loader_dFlatten.v_loadProjectModules nFs) ctx) dtb_u_u64)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u65 = (dtb_u_u61 _u_ueffTok) in (match dtb_u_u65 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u66) -> (let dtb_u_u68 = (Base_dDiag.C_Check_ErrC (dtb_u_u66)) in dtb_u_u68)
  | Base_dDiag.C_Check_OkC (dtb_u_u70) -> (let dtb_u_u78 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u80 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u70) in dtb_u_u80))
  | _ -> failwith "DT: impossible branch"
)))))

# 241 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealSpan = { Base_dSource.f_Span_spanFile = "<seal>"; Base_dSource.f_Span_spanStartLine = 1; Base_dSource.f_Span_spanStartCol = 1; Base_dSource.f_Span_spanEndLine = 1; Base_dSource.f_Span_spanEndCol = 1; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }

# 244 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_opaqueSigType = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__22, dtb__23) -> (match dtb__22 with
  | Frontend_dAst.C_Decl_DSig (dtb__24, dtb__25, dtb__26, dtb__27) -> (if (dtb__24 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__26)) else ((v_opaqueSigType mc0) dtb__23))
  | _ -> ((v_opaqueSigType mc0) dtb__23)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 232 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealDeclOf = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (name : string) -> (let ty = (match ((v_opaqueSigType name) decls) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__28) -> dtb__28
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar ("Type", (Frontend_dAst.v_detachedNodeRef v_sealSpan)))
  | _ -> failwith "DT: impossible branch"
) in (Frontend_dAst.C_Decl_DAxiom (("vuna_seal_" ^ name), ty, (Frontend_dAst.v_detachedNodeRef v_sealSpan)))))

# 221 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_sealAbstractAfter = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__29, dtb__30) -> (match dtb__29 with
  | Frontend_dAst.C_Decl_DFun (dtb__31, dtb__32, dtb__33, dtb__34) -> (if ((B_dData_dList.v_memName dtb__31) mc1) then (B_dData_dList.C_List__x58__x58_ (dtb__29, (B_dData_dList.C_List__x58__x58_ (((v_sealDeclOf (B_dData_dList.C_List__x58__x58_ (dtb__29, dtb__30))) dtb__31), ((v_sealAbstractAfter dtb__30) mc1))))) else (B_dData_dList.C_List__x58__x58_ (dtb__29, ((v_sealAbstractAfter dtb__30) mc1))))
  | _ -> (B_dData_dList.C_List__x58__x58_ (dtb__29, ((v_sealAbstractAfter dtb__30) mc1)))
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 211 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealModule = (fun (m : Loader_dModules.t_Module) -> (let decls = (Loader_dModules.v_moduleDeclsOf m) in (let names = (Loader_dModules.v_moduleOpaqueOf m) in (let abstracts = ((B_dData_dList.v_map Loader_dFlatten.v_opaqueBaseName) ((B_dData_dList.v_filter Loader_dFlatten.v_isAbstractOpaqueName) names)) in (let opaques = ((B_dData_dList.v_map Loader_dFlatten.v_opaqueBaseName) ((B_dData_dList.v_filter (fun (n : string) -> (B_dData_dBool.v_not (Loader_dFlatten.v_isAbstractOpaqueName n)))) names)) in (let body = ((v_sealAbstractAfter decls) abstracts) in ((B_dData_dList.v_append body) ((B_dData_dList.v_map (v_sealDeclOf decls)) opaques))))))))

# 207 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealOpaqueDecls = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) (Loader_dModules.v_moduleTopoOrder modules))) entryDecls))

# 280 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSourceHasModuleHeader = (fun (path : string) (text : string) -> (match ((Frontend_dParser.v_parseSource path) text) with
  | Base_dDiag.C_Check_ErrC (dtb__35) -> false
  | Base_dDiag.C_Check_OkC (dtb__36) -> (let nd_uscrut4 = dtb__36 in (match nd_uscrut4 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb__37; Frontend_dAst.f_SourceFile_sourceFileImports = dtb__38; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb__39; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb__40; Frontend_dAst.f_SourceFile_sourceFileExports = dtb__41; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb__42; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb__43 } -> (match dtb__37 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__44) -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 273 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFileHasModuleHeader = (fun (dtb_u_u124 : string) (dtb_u_u125 : string) (dtb_u_u126 : string) (dtb_u_u131 : string) -> (Obj.repr ((fun (dtb_u_u136 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u139 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u124) dtb_u_u131) dtb_u_u136) in (let dtb_u_u141 = ((v_dtSourceHasModuleHeader dtb_u_u131) dtb_u_u139) in dtb_u_u141))))))

# 273 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFileHasModuleHeader_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (path : string) _u_ueffTok -> (let dtb_u_u139 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u141 = ((v_dtSourceHasModuleHeader path) dtb_u_u139) in dtb_u_u141)))

# 302 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalFile = (fun (dtb_u_u143 : string) (dtb_u_u144 : string) (dtb_u_u145 : string) (dtb_u_u150 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u151 : string) -> (Obj.repr ((fun (dtb_u_u156 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u159 = ((((((v_dtLoadParts_u_udirect dtb_u_u143) dtb_u_u144) dtb_u_u145) dtb_u_u150) (C_CheckTarget_TargetEntry (dtb_u_u151))) dtb_u_u156) in (let dtb_u_u161 = (match dtb_u_u159 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u163) -> (Base_dDiag.C_Check_ErrC (dtb_u_u163))
  | Base_dDiag.C_Check_OkC (dtb_u_u164) -> (let dtb_u_u165 = (B_dData_dPair.v_secondOf dtb_u_u164) in (let dtb_u_u166 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u165)) (B_dData_dPair.v_firstOf dtb_u_u165)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u166)) Driver_dDt_dInterp.v_evalDtMain)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u161))))))

# 302 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u159 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u161 = (match dtb_u_u159 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u163) -> (Base_dDiag.C_Check_ErrC (dtb_u_u163))
  | Base_dDiag.C_Check_OkC (dtb_u_u164) -> (let dtb_u_u165 = (B_dData_dPair.v_secondOf dtb_u_u164) in (let dtb_u_u166 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u165)) (B_dData_dPair.v_firstOf dtb_u_u165)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u166)) Driver_dDt_dInterp.v_evalDtMain)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u161)))

# 370 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSource = (fun (dtb_u_u167 : string) (dtb_u_u168 : string) (dtb_u_u169 : string) (dtb_u_u174 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u175 : string) (dtb_u_u176 : string) -> (Obj.repr ((fun (dtb_u_u181 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u184 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u167) dtb_u_u174) dtb_u_u175) dtb_u_u176) dtb_u_u181) in (let dtb_u_u186 = (match dtb_u_u184 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u188) -> (Base_dDiag.C_Check_ErrC (dtb_u_u188))
  | Base_dDiag.C_Check_OkC (dtb_u_u189) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u174)) dtb_u_u189) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u190) -> (Base_dDiag.C_Check_ErrC (dtb_u_u190))
  | Base_dDiag.C_Check_OkC (dtb_u_u191) -> (match (Elab_dDriver.v_elabProgramFull ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb_u_u191))) (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb_u_u191)))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u192) -> (Base_dDiag.C_Check_ErrC (dtb_u_u192))
  | Base_dDiag.C_Check_OkC (dtb_u_u193) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append (B_dData_dPair.v_firstOf dtb_u_u191)) (Elab_dTypes.v_dtProgWarnings dtb_u_u193))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u186))))))

# 370 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u184 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u186 = (match dtb_u_u184 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u188) -> (Base_dDiag.C_Check_ErrC (dtb_u_u188))
  | Base_dDiag.C_Check_OkC (dtb_u_u189) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u189) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u190) -> (Base_dDiag.C_Check_ErrC (dtb_u_u190))
  | Base_dDiag.C_Check_OkC (dtb_u_u191) -> (match (Elab_dDriver.v_elabProgramFull ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb_u_u191))) (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb_u_u191)))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u192) -> (Base_dDiag.C_Check_ErrC (dtb_u_u192))
  | Base_dDiag.C_Check_OkC (dtb_u_u193) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append (B_dData_dPair.v_firstOf dtb_u_u191)) (Elab_dTypes.v_dtProgWarnings dtb_u_u193))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u186)))

# 391 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_missingDepModules = (fun (mc0 : string) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__59, dtb__60) -> (if (if ((Loader_dModules.v_modulePackageOf dtb__59) <> mc0) then (((B_dTrait_dEq.v__x61__x61_ B_dTrait_dEq.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb__59)) mc2)) false) else false) then (B_dData_dList.C_List__x58__x58_ ((Loader_dModules.v_moduleNameOf dtb__59), (((v_missingDepModules mc0) dtb__60) mc2))) else (((v_missingDepModules mc0) dtb__60) mc2))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 635 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_allocMetas = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Elab_dTypes.t_Ec) (mc2 : int B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__61, dtb__62) -> (match ((Elab_dTypes.v_newMeta mc0) mc1) with
  | { B_dData_dPair.f_Pair_first = dtb__63; B_dData_dPair.f_Pair_second = dtb__64 } -> (match (((v_allocMetas mc0) dtb__64) dtb__62) with
  | { B_dData_dPair.f_Pair_first = dtb__65; B_dData_dPair.f_Pair_second = dtb__66 } -> { B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ (dtb__63, dtb__65)); B_dData_dPair.f_Pair_second = dtb__66 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 643 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_buildPi = (fun (mc0 : Core_dTerm.t_Term B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__67, dtb__68) -> (Core_dTerm.C_Term_TPi ("_", false, Core_dTerm.C_Rig_RigOmega, dtb__67, ((v_buildPi dtb__68) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 622 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_allocTelescopes = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Elab_dTypes.t_Ec) (mc2 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__69, dtb__70) -> (match dtb__69 with
  | { B_dData_dPair.f_Pair_first = dtb__71; B_dData_dPair.f_Pair_second = dtb__72 } -> (match (((v_allocMetas mc0) mc1) ((B_dData_dList.v_range 0) dtb__72)) with
  | { B_dData_dPair.f_Pair_first = dtb__73; B_dData_dPair.f_Pair_second = dtb__74 } -> (match (((v_allocMetas mc0) dtb__74) ((B_dData_dList.v_range 0) 1)) with
  | { B_dData_dPair.f_Pair_first = dtb__75; B_dData_dPair.f_Pair_second = dtb__76 } -> (let nd_uscrut18 = dtb__75 in (match nd_uscrut18 with
  | B_dData_dList.C_List__x58__x58_ (dtb__77, dtb__78) -> (match dtb__78 with
  | B_dData_dList.C_List_Nil -> (match (((v_allocTelescopes mc0) dtb__76) dtb__70) with
  | { B_dData_dPair.f_Pair_first = dtb__79; B_dData_dPair.f_Pair_second = dtb__80 } -> { B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__71; B_dData_dPair.f_Pair_second = ((v_buildPi dtb__73) dtb__77) }, dtb__79)); B_dData_dPair.f_Pair_second = dtb__80 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = dtb__76 }
)
  | _ -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = dtb__76 }
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 657 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findDtDef = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (if ((Elab_dTypes.v_dtDefName dtb__81) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__81)) else ((v_findDtDef mc0) dtb__82))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 662 "Vuna/Compiler/Driver/Dt.vuna"
let v_loadReplDecls = (fun (dtb_u_u232 : string) (dtb_u_u233 : string) (dtb_u_u234 : string) (dtb_u_u239 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u240 : string) -> (Obj.repr ((fun (dtb_u_u245 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u248 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect dtb_u_u232) dtb_u_u239) "<repl>") dtb_u_u240) dtb_u_u245) in (let dtb_u_u250 = (match dtb_u_u248 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u252) -> (Base_dDiag.C_Check_ErrC (dtb_u_u252))
  | Base_dDiag.C_Check_OkC (dtb_u_u253) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u239)) dtb_u_u253) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u254) -> (Base_dDiag.C_Check_ErrC (dtb_u_u254))
  | Base_dDiag.C_Check_OkC (dtb_u_u255) -> (Base_dDiag.C_Check_OkC ((v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u255))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u250))))))

# 662 "Vuna/Compiler/Driver/Dt.vuna"
let v_loadReplDecls_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (source : string) _u_ueffTok -> (let dtb_u_u248 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect nFs) ctx) "<repl>") source) _u_ueffTok) in (let dtb_u_u250 = (match dtb_u_u248 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u252) -> (Base_dDiag.C_Check_ErrC (dtb_u_u252))
  | Base_dDiag.C_Check_OkC (dtb_u_u253) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u253) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u254) -> (Base_dDiag.C_Check_ErrC (dtb_u_u254))
  | Base_dDiag.C_Check_OkC (dtb_u_u255) -> (Base_dDiag.C_Check_OkC ((v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u255))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u250)))

# 676 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtBindingTypes = (fun (dtb_u_u256 : string) (dtb_u_u257 : string) (dtb_u_u258 : string) (dtb_u_u263 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u264 : string) -> (Obj.repr ((fun (dtb_u_u269 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u272 = ((((((v_loadReplDecls_u_udirect dtb_u_u256) dtb_u_u257) dtb_u_u258) dtb_u_u263) dtb_u_u264) dtb_u_u269) in (let dtb_u_u274 = (match dtb_u_u272 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u276) -> (Base_dDiag.C_Check_ErrC (dtb_u_u276))
  | Base_dDiag.C_Check_OkC (dtb_u_u277) -> (match (Elab_dDriver.v_elabProgramFull dtb_u_u277) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u278) -> (Base_dDiag.C_Check_ErrC (dtb_u_u278))
  | Base_dDiag.C_Check_OkC (dtb_u_u279) -> (match (Elab_dDriver.v_ecOfProgram dtb_u_u279) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u280; B_dData_dPair.f_Pair_second = dtb_u_u281 } -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_map (fun (dtb_u_u282 : Elab_dTypes.t_DtDef) -> { B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtDefName dtb_u_u282); B_dData_dPair.f_Pair_second = (Core_dTerm.v_showTypeSig (((Elab_dMeta.v_zonkTerm dtb_u_u280) 0) (Elab_dTypes.v_dtDefType dtb_u_u282))) })) (Elab_dTypes.v_dtProgDefs dtb_u_u279))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u274))))))

# 676 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtBindingTypes_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) _u_ueffTok -> (let dtb_u_u272 = ((((((v_loadReplDecls_u_udirect nFs) nEnv) nProcess) ctx) program) _u_ueffTok) in (let dtb_u_u274 = (match dtb_u_u272 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u276) -> (Base_dDiag.C_Check_ErrC (dtb_u_u276))
  | Base_dDiag.C_Check_OkC (dtb_u_u277) -> (match (Elab_dDriver.v_elabProgramFull dtb_u_u277) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u278) -> (Base_dDiag.C_Check_ErrC (dtb_u_u278))
  | Base_dDiag.C_Check_OkC (dtb_u_u279) -> (match (Elab_dDriver.v_ecOfProgram dtb_u_u279) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u280; B_dData_dPair.f_Pair_second = dtb_u_u281 } -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_map (fun (dtb_u_u282 : Elab_dTypes.t_DtDef) -> { B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtDefName dtb_u_u282); B_dData_dPair.f_Pair_second = (Core_dTerm.v_showTypeSig (((Elab_dMeta.v_zonkTerm dtb_u_u280) 0) (Elab_dTypes.v_dtDefType dtb_u_u282))) })) (Elab_dTypes.v_dtProgDefs dtb_u_u279))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u274)))

# 720 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_pickFreshName = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : int B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__97, dtb__98) -> (let cand = (if (dtb__97 = 0) then mc0 else (String.concat "" [mc0; "_"; (string_of_int dtb__97)])) in (if ((B_dData_dList.v_memName cand) mc1) then (((v_pickFreshName mc0) mc1) dtb__98) else cand))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 717 "Vuna/Compiler/Driver/Dt.vuna"
let v_freshMetaName = (fun (base : string) (taken : string B_dData_dList.t_List) -> (((v_pickFreshName base) taken) (B_dData_dList.C_List__x58__x58_ (0, ((B_dData_dList.v_range 1) 64)))))

# 729 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_substGenMetas = (fun (mc0 : Core_dTerm.t_Term) (mc1 : t_GenMeta B_dData_dList.t_List) (mc2 : int) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__99, dtb__100) -> ((((v_substGenMetas ((((Core_dTerm.v_substMetaVar (dtb__99).f_GenMeta_genMetaId) (dtb__99).f_GenMeta_genMetaName) ((mc2 + 1) - mc3)) mc0)) dtb__100) (mc2 + 1)) mc3)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 734 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_wrapGenMetas = (fun (mc0 : t_GenMeta B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__101, dtb__102) -> (Core_dTerm.C_Term_TPi ((dtb__101).f_GenMeta_genMetaName, true, Core_dTerm.C_Rig_RigOmega, (dtb__101).f_GenMeta_genMetaKind, ((v_wrapGenMetas dtb__102) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 741 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_kindArrows = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__103, dtb__104) -> (Core_dTerm.C_Term_TPi ("_", false, Core_dTerm.C_Rig_RigOmega, (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)), (v_kindArrows dtb__104)))
  | B_dData_dList.C_List_Nil -> (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero))
  | _ -> failwith "DT: impossible branch"
))

# 738 "Vuna/Compiler/Driver/Dt.vuna"
let v_kindOfArity = (fun (k : int) -> (v_kindArrows ((B_dData_dList.v_range 0) k)))

# 746 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_metaIdsOf = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TIf (dtb__105, dtb__106, dtb__107) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__105)) ((B_dData_dList.v_append (v_metaIdsOf dtb__106)) (v_metaIdsOf dtb__107)))
  | Core_dTerm.C_Term_TCase (dtb__108, dtb__109) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__108)) ((B_dData_dList.v_concatMap v_metaIdsOfAlt) dtb__109))
  | Core_dTerm.C_Term_TCon (dtb__110, dtb__111) -> (v_metaIdsOfArgs dtb__111)
  | Core_dTerm.C_Term_TApp (dtb__112, dtb__113, dtb__114) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__112)) (v_metaIdsOf dtb__113))
  | Core_dTerm.C_Term_TLam (dtb__115, dtb__116, dtb__117, dtb__118, dtb__119) -> (let tys = (let nd_uscrut6 = dtb__117 in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__120) -> (match dtb__120 with
  | { B_dData_dPair.f_Pair_first = dtb__121; B_dData_dPair.f_Pair_second = dtb__122 } -> (match dtb__122 with
  | { B_dData_dPair.f_Pair_first = dtb__123; B_dData_dPair.f_Pair_second = dtb__124 } -> ((B_dData_dList.v_append (v_metaIdsOfMaybe dtb__123)) (v_metaIdsOfMaybe dtb__124))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)) in ((B_dData_dList.v_append tys) (v_metaIdsOf dtb__119)))
  | Core_dTerm.C_Term_TPi (dtb__125, dtb__126, dtb__127, dtb__128, dtb__129) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__128)) (v_metaIdsOf dtb__129))
  | Core_dTerm.C_Term_TMeta (dtb__130) -> (B_dData_dList.C_List__x58__x58_ (dtb__130, B_dData_dList.C_List_Nil))
  | _ -> B_dData_dList.C_List_Nil
))
# 762 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfMaybe = (fun (mc0 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__131) -> (v_metaIdsOf dtb__131)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 766 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfArgs = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__132, dtb__133) -> (match dtb__132 with
  | { B_dData_dPair.f_Pair_first = dtb__134; B_dData_dPair.f_Pair_second = dtb__135 } -> ((B_dData_dList.v_append (v_metaIdsOf dtb__134)) (v_metaIdsOfArgs dtb__133))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 770 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfAlt = (fun (mc0 : Core_dTerm.t_CaseAlt) -> (match mc0 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__136; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__137; Core_dTerm.f_CaseAlt_caseAltBody = dtb__138 } -> (v_metaIdsOf dtb__138)
  | _ -> failwith "DT: impossible branch"
))

# 773 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_dedupInts = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__139, dtb__140) -> (if ((Elab_dMeta.v_memMetaId dtb__139) dtb__140) then (v_dedupInts dtb__140) else (B_dData_dList.C_List__x58__x58_ (dtb__139, (v_dedupInts dtb__140))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 810 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_headIsMeta = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TMeta (dtb__141) -> (mc0 = dtb__141)
  | Core_dTerm.C_Term_TApp (dtb__142, dtb__143, dtb__144) -> ((v_headIsMeta mc0) dtb__142)
  | _ -> false
))

# 815 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_spineLen = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__145, dtb__146, dtb__147) -> (1 + (v_spineLen dtb__145))
  | _ -> 0
))

# 807 "Vuna/Compiler/Driver/Dt.vuna"
let v_applyArity = (fun (m : int) (t : Core_dTerm.t_Term) -> (if ((v_headIsMeta m) t) then (v_spineLen t) else 0))

# 819 "Vuna/Compiler/Driver/Dt.vuna"
let v_imax = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 778 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_maxMetaArity = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TIf (dtb__148, dtb__149, dtb__150) -> ((v_imax ((v_maxMetaArity mc0) dtb__148)) ((v_imax ((v_maxMetaArity mc0) dtb__149)) ((v_maxMetaArity mc0) dtb__150)))
  | Core_dTerm.C_Term_TCase (dtb__151, dtb__152) -> ((v_imax ((v_maxMetaArity mc0) dtb__151)) ((v_maxMetaArityAlts mc0) dtb__152))
  | Core_dTerm.C_Term_TCon (dtb__153, dtb__154) -> ((v_maxMetaArityArgs mc0) dtb__154)
  | Core_dTerm.C_Term_TLam (dtb__155, dtb__156, dtb__157, dtb__158, dtb__159) -> (let tys = (let nd_uscrut7 = dtb__157 in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__160) -> (match dtb__160 with
  | { B_dData_dPair.f_Pair_first = dtb__161; B_dData_dPair.f_Pair_second = dtb__162 } -> (match dtb__162 with
  | { B_dData_dPair.f_Pair_first = dtb__163; B_dData_dPair.f_Pair_second = dtb__164 } -> ((v_imax ((v_maxMetaArityMaybe mc0) dtb__163)) ((v_maxMetaArityMaybe mc0) dtb__164))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
)) in ((v_imax tys) ((v_maxMetaArity mc0) dtb__159)))
  | Core_dTerm.C_Term_TPi (dtb__165, dtb__166, dtb__167, dtb__168, dtb__169) -> ((v_imax ((v_maxMetaArity mc0) dtb__168)) ((v_maxMetaArity mc0) dtb__169))
  | Core_dTerm.C_Term_TApp (dtb__170, dtb__171, dtb__172) -> ((v_imax ((v_applyArity mc0) (Core_dTerm.C_Term_TApp (dtb__170, dtb__171, dtb__172)))) ((v_imax ((v_maxMetaArity mc0) dtb__170)) ((v_maxMetaArity mc0) dtb__171)))
  | _ -> 0
))
# 795 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityMaybe = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__173) -> ((v_maxMetaArity mc0) dtb__173)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))
# 799 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityArgs = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__174, dtb__175) -> (match dtb__174 with
  | { B_dData_dPair.f_Pair_first = dtb__176; B_dData_dPair.f_Pair_second = dtb__177 } -> ((v_imax ((v_maxMetaArity mc0) dtb__176)) ((v_maxMetaArityArgs mc0) dtb__175))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 803 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityAlts = (fun (mc0 : int) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__178, dtb__179) -> ((v_imax ((v_maxMetaArity mc0) (Core_dTerm.v_caseAltBody dtb__178))) ((v_maxMetaArityAlts mc0) dtb__179))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 709 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_buildGenMetas = (fun (mc0 : int B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : int) (mc3 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__180, dtb__181) -> (let name = ((v_freshMetaName ("t" ^ (string_of_int mc2))) mc1) in (let kind = (v_kindOfArity ((v_maxMetaArity dtb__180) mc3)) in (B_dData_dList.C_List__x58__x58_ ({ f_GenMeta_genMetaId = dtb__180; f_GenMeta_genMetaName = name; f_GenMeta_genMetaKind = kind }, ((((v_buildGenMetas dtb__181) (B_dData_dList.C_List__x58__x58_ (name, mc1))) (mc2 + 1)) mc3)))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 822 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_listLen = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__182, dtb__183) -> (1 + (v_listLen dtb__183))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 614 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findArity = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__184, dtb__185) -> (match dtb__184 with
  | Frontend_dAst.C_Decl_DFun (dtb__186, dtb__187, dtb__188, dtb__189) -> (if (dtb__186 = mc0) then (B_dData_dMaybe.C_Maybe_Just ((v_listLen dtb__187))) else ((v_findArity mc0) dtb__185))
  | _ -> ((v_findArity mc0) dtb__185)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 606 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_aritiesOf = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__190, dtb__191) -> (match ((v_findArity dtb__190) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err (String.concat "" ["\232\135\170\229\138\168\231\173\190\229\144\141\239\188\154\230\137\190\228\184\141\229\136\176\229\174\154\228\185\137 "; dtb__190; "\239\188\136\233\156\128\232\166\129 DFun\239\188\137"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__192) -> ((Base_dCommon.v_bind ((v_aritiesOf dtb__191) mc1)) (fun (more : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__190; B_dData_dPair.f_Pair_second = dtb__192 }, more))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 693 "Vuna/Compiler/Driver/Dt.vuna"
let v_generalizeSignature = (fun (ty : Core_dTerm.t_Term) (taken : string B_dData_dList.t_List) -> (let metas = (v_dedupInts (v_metaIdsOf ty)) in (if ((B_dData_dList.v_length metas) = 0) then (Base_dDiag.C_Check_OkC ((Core_dTerm.v_showTypeSig ty))) else (if ((B_dData_dList.v_length metas) > 8) then (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\231\154\132\231\177\187\229\158\139\229\143\130\230\149\176\232\182\133\232\191\135 8 \228\184\170\239\188\140\232\175\183\229\133\136\229\134\153\231\177\187\229\158\139\231\173\190\229\144\141") else (let entries = ((((v_buildGenMetas metas) taken) 0) ty) in (let total = (v_listLen entries) in (let body = ((((v_substGenMetas ty) entries) 0) total) in (let sigText = (Core_dTerm.v_showTypeSig ((v_wrapGenMetas entries) body)) in (if ((B_dData_dString.v_contains "?") sigText) then (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\231\154\132\231\187\147\230\158\156\228\187\141\229\144\171\230\156\170\232\167\163\229\133\131\229\143\152\233\135\143\239\188\140\232\175\183\229\133\136\229\134\153\231\177\187\229\158\139\231\173\190\229\144\141") else (Base_dDiag.C_Check_OkC (sigText)))))))))))

# 647 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_inferEachType = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Elab_dTypes.t_DtProgram) (mc2 : Elab_dTypes.t_Ec) (mc3 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__193, dtb__194) -> (match ((v_findDtDef dtb__193) (Elab_dTypes.v_dtProgDefs mc1)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err ("\232\135\170\229\138\168\231\173\190\229\144\141\239\188\154\231\178\190\229\140\150\231\187\147\230\158\156\233\135\140\230\137\190\228\184\141\229\136\176\229\174\154\228\185\137 " ^ dtb__193))
  | B_dData_dMaybe.C_Maybe_Just (dtb__195) -> ((Base_dCommon.v_bind ((v_generalizeSignature (((Elab_dMeta.v_zonkTerm mc2) 0) (Elab_dTypes.v_dtDefType dtb__195))) mc3)) (fun (sigText : string) -> ((Base_dCommon.v_bind ((((v_inferEachType dtb__194) mc1) mc2) mc3)) (fun (more : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__193; B_dData_dPair.f_Pair_second = sigText }, more))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 573 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtInferDefTypes = (fun (dtb_u_u446 : string) (dtb_u_u447 : string) (dtb_u_u448 : string) (dtb_u_u453 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u454 : string) (dtb_u_u455 : string B_dData_dList.t_List) (dtb_u_u456 : string) -> (if ((B_dData_dList.v_length dtb_u_u455) = 0) then (let dtb_u_u458 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u459 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u458)))) else (let dtb_u_u460 = ((Frontend_dParser.v_parseSource "<repl>") dtb_u_u456) in (match dtb_u_u460 with
  | Base_dDiag.C_Check_OkC (dtb_u_u461) -> (match dtb_u_u461 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u462; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u463; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u464; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u465; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u466; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u467; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u468 } -> (match dtb_u_u462 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u469) -> (let dtb_u_u471 = (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\228\184\141\230\148\175\230\140\129\230\168\161\229\157\151\230\150\135\228\187\182") in (Obj.repr ((fun (dtb_u_u472 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u471))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_aritiesOf dtb_u_u455) dtb_u_u465) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u473) -> (let dtb_u_u475 = (Base_dDiag.C_Check_ErrC (dtb_u_u473)) in (Obj.repr ((fun (dtb_u_u476 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u475))))
  | Base_dDiag.C_Check_OkC (dtb_u_u477) -> (match (((v_allocTelescopes Elab_dTypes.v_emptyCtx) Elab_dTypes.v_ecEmpty) dtb_u_u477) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u478; B_dData_dPair.f_Pair_second = dtb_u_u479 } -> (let dtb_u_u480 = ((B_dData_dList.v_append dtb_u_u478) Elab_dPrelude.v_preludeGlobals) in (Obj.repr ((fun (dtb_u_u485 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u488 = ((((((v_loadReplDecls_u_udirect dtb_u_u446) dtb_u_u447) dtb_u_u448) dtb_u_u453) (String.concat "" [dtb_u_u454; "\n"; dtb_u_u456; "\n"])) dtb_u_u485) in (let dtb_u_u490 = (match dtb_u_u488 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u492) -> (Base_dDiag.C_Check_ErrC (dtb_u_u492))
  | Base_dDiag.C_Check_OkC (dtb_u_u493) -> (match (((Elab_dDriver.v_elabProgramFullWith dtb_u_u479) dtb_u_u480) dtb_u_u493) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u494) -> (Base_dDiag.C_Check_ErrC (dtb_u_u494))
  | Base_dDiag.C_Check_OkC (dtb_u_u495) -> (let dtb_u_u496 = (Frontend_dAst.v_topNames dtb_u_u493) in (match (Elab_dDriver.v_ecOfProgram dtb_u_u495) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u497; B_dData_dPair.f_Pair_second = dtb_u_u498 } -> ((((v_inferEachType dtb_u_u455) dtb_u_u495) dtb_u_u497) dtb_u_u496)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u490))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u499) -> (let dtb_u_u501 = (Base_dDiag.C_Check_ErrC (dtb_u_u499)) in (Obj.repr ((fun (dtb_u_u502 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u501))))
  | _ -> failwith "DT: impossible branch"
))))

# 573 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtInferDefTypes_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (targets : string B_dData_dList.t_List) (defSource : string) _u_ueffTok -> (if ((B_dData_dList.v_length targets) = 0) then (let dtb_u_u458 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u458) else (let dtb_u_u460 = ((Frontend_dParser.v_parseSource "<repl>") defSource) in (match dtb_u_u460 with
  | Base_dDiag.C_Check_OkC (dtb_u_u461) -> (match dtb_u_u461 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u462; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u463; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u464; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u465; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u466; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u467; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u468 } -> (match dtb_u_u462 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u469) -> (let dtb_u_u471 = (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\228\184\141\230\148\175\230\140\129\230\168\161\229\157\151\230\150\135\228\187\182") in dtb_u_u471)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_aritiesOf targets) dtb_u_u465) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u473) -> (let dtb_u_u475 = (Base_dDiag.C_Check_ErrC (dtb_u_u473)) in dtb_u_u475)
  | Base_dDiag.C_Check_OkC (dtb_u_u477) -> (match (((v_allocTelescopes Elab_dTypes.v_emptyCtx) Elab_dTypes.v_ecEmpty) dtb_u_u477) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u478; B_dData_dPair.f_Pair_second = dtb_u_u479 } -> (let dtb_u_u480 = ((B_dData_dList.v_append dtb_u_u478) Elab_dPrelude.v_preludeGlobals) in (let dtb_u_u488 = ((((((v_loadReplDecls_u_udirect nFs) nEnv) nProcess) ctx) (String.concat "" [program; "\n"; defSource; "\n"])) _u_ueffTok) in (let dtb_u_u490 = (match dtb_u_u488 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u492) -> (Base_dDiag.C_Check_ErrC (dtb_u_u492))
  | Base_dDiag.C_Check_OkC (dtb_u_u493) -> (match (((Elab_dDriver.v_elabProgramFullWith dtb_u_u479) dtb_u_u480) dtb_u_u493) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u494) -> (Base_dDiag.C_Check_ErrC (dtb_u_u494))
  | Base_dDiag.C_Check_OkC (dtb_u_u495) -> (let dtb_u_u496 = (Frontend_dAst.v_topNames dtb_u_u493) in (match (Elab_dDriver.v_ecOfProgram dtb_u_u495) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u497; B_dData_dPair.f_Pair_second = dtb_u_u498 } -> ((((v_inferEachType targets) dtb_u_u495) dtb_u_u497) dtb_u_u496)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u490)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u499) -> (let dtb_u_u501 = (Base_dDiag.C_Check_ErrC (dtb_u_u499)) in dtb_u_u501)
  | _ -> failwith "DT: impossible branch"
))))

# 827 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSource = (fun (dtb_u_u503 : string) (dtb_u_u504 : string) (dtb_u_u505 : string) (dtb_u_u510 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u511 : string) (dtb_u_u512 : string) -> (Obj.repr ((fun (dtb_u_u517 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u520 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u503) dtb_u_u510) dtb_u_u511) dtb_u_u512) dtb_u_u517) in (let dtb_u_u522 = (match dtb_u_u520 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u524) -> (Base_dDiag.C_Check_ErrC (dtb_u_u524))
  | Base_dDiag.C_Check_OkC (dtb_u_u525) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u510)) dtb_u_u525) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u526) -> (Base_dDiag.C_Check_ErrC (dtb_u_u526))
  | Base_dDiag.C_Check_OkC (dtb_u_u527) -> (Elab_dDriver.v_goalsOfProgram (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u527)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u522))))))

# 827 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u520 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u522 = (match dtb_u_u520 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u524) -> (Base_dDiag.C_Check_ErrC (dtb_u_u524))
  | Base_dDiag.C_Check_OkC (dtb_u_u525) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u525) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u526) -> (Base_dDiag.C_Check_ErrC (dtb_u_u526))
  | Base_dDiag.C_Check_OkC (dtb_u_u527) -> (Elab_dDriver.v_goalsOfProgram (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u527)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u522)))

# 841 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceTolerant = (fun (dtb_u_u528 : string) (dtb_u_u529 : string) (dtb_u_u530 : string) (dtb_u_u535 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u536 : string) (dtb_u_u537 : string) -> (Obj.repr ((fun (dtb_u_u542 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u545 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u528) dtb_u_u535) dtb_u_u536) dtb_u_u537) dtb_u_u542) in (let dtb_u_u547 = (match dtb_u_u545 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u549) -> (Base_dDiag.C_Check_ErrC (dtb_u_u549))
  | Base_dDiag.C_Check_OkC (dtb_u_u550) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u535)) dtb_u_u550) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u551) -> (Base_dDiag.C_Check_ErrC (dtb_u_u551))
  | Base_dDiag.C_Check_OkC (dtb_u_u552) -> (Elab_dDriver.v_goalsOfProgramTolerant (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u552)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u547))))))

# 841 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceTolerant_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u545 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u547 = (match dtb_u_u545 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u549) -> (Base_dDiag.C_Check_ErrC (dtb_u_u549))
  | Base_dDiag.C_Check_OkC (dtb_u_u550) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u550) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u551) -> (Base_dDiag.C_Check_ErrC (dtb_u_u551))
  | Base_dDiag.C_Check_OkC (dtb_u_u552) -> (Elab_dDriver.v_goalsOfProgramTolerant (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u552)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u547)))

# 855 "Vuna/Compiler/Driver/Dt.vuna"
let v_replExprName = "vuna_repl_expr"

# 859 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitReplExpr = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let nd_uscrut1 = (B_dData_dList.v_reverse decls) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__230, dtb__231) -> (match dtb__230 with
  | Frontend_dAst.C_Decl_DFun (dtb__232, dtb__233, dtb__234, dtb__235) -> (if (dtb__232 = v_replExprName) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse dtb__231); B_dData_dPair.f_Pair_second = dtb__234 })) else (Base_dDiag.v_icInternal "REPL expression definition is not last"))
  | _ -> (Base_dDiag.v_icInternal "REPL expression was not parsed as a definition")
)
  | _ -> (Base_dDiag.v_icInternal "REPL expression was not parsed as a definition")
)))

# 326 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramFull = (fun (dtb_u_u561 : string) (dtb_u_u562 : string) (dtb_u_u563 : string) (dtb_u_u568 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u569 : string) (dtb_u_u570 : string) -> (Obj.repr ((fun (dtb_u_u575 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u578 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect dtb_u_u561) dtb_u_u568) "<repl>") (String.concat "" [dtb_u_u569; "\n"; v_replExprName; " = "; dtb_u_u570; "\n"])) dtb_u_u575) in (let dtb_u_u580 = (match dtb_u_u578 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u582) -> (Base_dDiag.C_Check_ErrC (dtb_u_u582))
  | Base_dDiag.C_Check_OkC (dtb_u_u583) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u568)) dtb_u_u583) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u584) -> (Base_dDiag.C_Check_ErrC (dtb_u_u584))
  | Base_dDiag.C_Check_OkC (dtb_u_u585) -> (match (v_splitReplExpr ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb_u_u585))) (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb_u_u585)))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u586) -> (Base_dDiag.C_Check_ErrC (dtb_u_u586))
  | Base_dDiag.C_Check_OkC (dtb_u_u587) -> (match (Elab_dDriver.v_elabProgramFull (B_dData_dPair.v_firstOf dtb_u_u587)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u588) -> (Base_dDiag.C_Check_ErrC (dtb_u_u588))
  | Base_dDiag.C_Check_OkC (dtb_u_u589) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u589; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u587) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u580))))))

# 326 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u578 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect nFs) ctx) "<repl>") (String.concat "" [program; "\n"; v_replExprName; " = "; exprSource; "\n"])) _u_ueffTok) in (let dtb_u_u580 = (match dtb_u_u578 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u582) -> (Base_dDiag.C_Check_ErrC (dtb_u_u582))
  | Base_dDiag.C_Check_OkC (dtb_u_u583) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u583) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u584) -> (Base_dDiag.C_Check_ErrC (dtb_u_u584))
  | Base_dDiag.C_Check_OkC (dtb_u_u585) -> (match (v_splitReplExpr ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb_u_u585))) (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb_u_u585)))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u586) -> (Base_dDiag.C_Check_ErrC (dtb_u_u586))
  | Base_dDiag.C_Check_OkC (dtb_u_u587) -> (match (Elab_dDriver.v_elabProgramFull (B_dData_dPair.v_firstOf dtb_u_u587)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u588) -> (Base_dDiag.C_Check_ErrC (dtb_u_u588))
  | Base_dDiag.C_Check_OkC (dtb_u_u589) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u589; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u587) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u580)))

# 345 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExpr = (fun (dtb_u_u590 : string) (dtb_u_u591 : string) (dtb_u_u592 : string) (dtb_u_u597 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u598 : string) (dtb_u_u599 : string) -> (Obj.repr ((fun (dtb_u_u604 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u607 = (((((((v_replProgramFull_u_udirect dtb_u_u590) dtb_u_u591) dtb_u_u592) dtb_u_u597) dtb_u_u598) dtb_u_u599) dtb_u_u604) in (let dtb_u_u609 = (match dtb_u_u607 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u611) -> (Base_dDiag.C_Check_ErrC (dtb_u_u611))
  | Base_dDiag.C_Check_OkC (dtb_u_u612) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf dtb_u_u612)) (B_dData_dPair.v_secondOf dtb_u_u612))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u609))))))

# 345 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExpr_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u607 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u609 = (match dtb_u_u607 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u611) -> (Base_dDiag.C_Check_ErrC (dtb_u_u611))
  | Base_dDiag.C_Check_OkC (dtb_u_u612) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf dtb_u_u612)) (B_dData_dPair.v_secondOf dtb_u_u612))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u609)))

# 358 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfo = (fun (dtb_u_u613 : string) (dtb_u_u614 : string) (dtb_u_u615 : string) (dtb_u_u620 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u621 : string) (dtb_u_u622 : string) -> (Obj.repr ((fun (dtb_u_u627 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u630 = (((((((v_replProgramFull_u_udirect dtb_u_u613) dtb_u_u614) dtb_u_u615) dtb_u_u620) dtb_u_u621) dtb_u_u622) dtb_u_u627) in (let dtb_u_u632 = (match dtb_u_u630 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u634) -> (Base_dDiag.C_Check_ErrC (dtb_u_u634))
  | Base_dDiag.C_Check_OkC (dtb_u_u635) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf dtb_u_u635)) (B_dData_dPair.v_secondOf dtb_u_u635))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u632))))))

# 358 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfo_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u630 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u632 = (match dtb_u_u630 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u634) -> (Base_dDiag.C_Check_ErrC (dtb_u_u634))
  | Base_dDiag.C_Check_OkC (dtb_u_u635) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf dtb_u_u635)) (B_dData_dPair.v_secondOf dtb_u_u635))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u632)))

# 879 "Vuna/Compiler/Driver/Dt.vuna"
let v_cachedNamesOne = (fun (cp : Driver_dCache.t_CachedProgram) -> ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) (Driver_dCache.v_cachedDatas cp))) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_map Elab_dTypes.v_dtCtorName) (Elab_dTypes.v_dtDataCtors d)))) (Driver_dCache.v_cachedDatas cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Driver_dCache.v_cachedDefs cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dPair.v_firstOf) (Driver_dCache.v_cachedGlobals cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Driver_dCache.v_cachedInsts cp))) ((B_dData_dList.v_map Elab_dTypes.v_dtClassName) (Driver_dCache.v_cachedClasses cp))))))))

# 876 "Vuna/Compiler/Driver/Dt.vuna"
let v_cachedNamesOf = (fun (progs : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap v_cachedNamesOne) progs))

# 950 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabFullWithPrepared = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (termRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Elab_dRecords.v_prepareDeclsWithRecords termRecords) ((Elab_dDriver.v_maybeAddHasFieldInstances startGlobals) decls))) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__254; B_dData_dPair.f_Pair_second = dtb__255 } -> ((Base_dCommon.v_bind (Elab_dDerive.v_expandDerivings dtb__255)) (fun (ds2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((((Elab_dDriver.v_elabProgramGoWithAux startEc) startGlobals) dtb__254) (Driver_dOwner.v_terminationContext preparedAux)) ds2)))
  | _ -> failwith "DT: impossible branch"
))))

# 972 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxKeyOne = (fun (m : Driver_dIface.t_ModuleIface) -> (String.concat "" [(Driver_dIface.v_miNameOf m); ":"; (Driver_dIface.v_miIfaceHashOf m)]))

# 975 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtAuxKey = (fun (pkg : string) (deps : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (string_of_int (Driver_dIface.v_hashTextStrong (String.concat "" ["aux|"; pkg; "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) deps)); "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) clean))]))))

# 980 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtAuxOfCache = (fun (mc0 : string) (mc1 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__256) -> (if ((dtb__256).f_AuxCache_auxCacheKey = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__256)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 429 "Vuna/Compiler/Driver/Dt.vuna"
let v_replCheckPartsAux = (fun (start : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) (pkgName : string) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf parts)) in (let oursOnly = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_miRecordsOf) ifaces) in (let ownDecls = ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) oursOnly) in (let sourceDecls = ((B_dData_dList.v_append ownDecls) (B_dData_dPair.v_firstOf parts)) in (let key = (((v_dtAuxKey pkgName) ifaces) B_dData_dList.C_List_Nil) in (let cacheable = ((B_dData_dList.v_length ifaces) > 0) in (let cachedDecls = (if cacheable then ((v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let prepared = (match cachedDecls with
  | B_dData_dMaybe.C_Maybe_Just (dtb__257) -> (Base_dDiag.C_Check_OkC ((dtb__257).f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_concatMap Driver_dIface.v_miPreparedOf) ifaces)))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (v_splitReplExpr sourceDecls)) (fun (p : (Frontend_dAst.t_Decl B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair) -> ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (B_dData_dPair.v_firstOf start)) (B_dData_dPair.v_secondOf start)) termRecords) preparedAux) (B_dData_dPair.v_firstOf p))) (fun (prog : Elab_dTypes.t_DtProgram) -> (let depDatas = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps) in (let depDefs = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps) in (let depGlobals = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) deps) in (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append depDatas) (Elab_dTypes.v_dtProgDatas prog)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append depDefs) (Elab_dTypes.v_dtProgDefs prog)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append depGlobals) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = { B_dData_dPair.f_Pair_first = assembled; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf p) }; B_dData_dPair.f_Pair_second = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ f_AuxCache_auxCacheKey = key; f_AuxCache_auxCacheDecls = preparedAux; f_AuxCache_auxCacheStart = { B_dData_dPair.f_Pair_first = Elab_dTypes.v_ecEmpty; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }; f_AuxCache_auxCacheDepCps = B_dData_dList.C_List_Nil; f_AuxCache_auxCacheCleanCps = B_dData_dList.C_List_Nil })) else B_dData_dMaybe.C_Maybe_Nothing) }))))))))))))))))))))))

# 1013 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalSetup = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let parts = (B_dData_dPair.v_secondOf resolved) in (let loaderWarns = (B_dData_dPair.v_firstOf resolved) in (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf parts)) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let cleanNames = (Driver_dIface.v_moduleNamesOf cleanIfaces) in (let dirtyOurs = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (((B_dTrait_dEq.v__x61__x61_ B_dTrait_dEq.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) cleanNames)) false))) ours) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) dirtyOurs)) (B_dData_dPair.v_firstOf parts)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.clean") (B_dData_dList.v_length cleanIfaces)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.dirty") (B_dData_dList.v_length dirtyOurs)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.decls") (B_dData_dList.v_length decls)) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_miRecordsOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in (let key = (((v_dtAuxKey pkgName) depIfaces) cleanIfaces) in (let cacheable = ((bi_natAdd (B_dData_dList.v_length depIfaces) (B_dData_dList.v_length cleanIfaces)) > 0) in (let hit = (if cacheable then ((v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let depCpsR = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__261) -> (Base_dDiag.C_Check_OkC ((dtb__261).f_AuxCache_auxCacheDepCps))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Driver_dDt_dElabStart.v_shiftedDepPrograms depIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let ifacePrepared = ((B_dData_dList.v_concatMap Driver_dIface.v_miPreparedOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in ((Base_dCommon.v_bind depCpsR) (fun (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> (let cleanCps = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__260) -> (dtb__260).f_AuxCache_auxCacheCleanCps
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_map Driver_dIface.v_miCachedOf) cleanIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let start = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__259) -> (dtb__259).f_AuxCache_auxCacheStart
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Driver_dDt_dElabStart.v_depStartOfAt (Driver_dDt_dElabStart.v_cleanStartNext cleanCps)) ((B_dData_dList.v_append depCps) cleanCps))
  | _ -> failwith "DT: impossible branch"
) in (let prepared = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__258) -> (Base_dDiag.C_Check_OkC ((dtb__258).f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (ifacePrepared))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let next = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ f_AuxCache_auxCacheKey = key; f_AuxCache_auxCacheDecls = preparedAux; f_AuxCache_auxCacheStart = start; f_AuxCache_auxCacheDepCps = depCps; f_AuxCache_auxCacheCleanCps = cleanCps })) else B_dData_dMaybe.C_Maybe_Nothing) in (Base_dDiag.C_Check_OkC ({ f_DtIncrSetup_dsStartEc = (B_dData_dPair.v_firstOf start); f_DtIncrSetup_dsStartGlobals = (B_dData_dPair.v_secondOf start); f_DtIncrSetup_dsTermRecords = termRecords; f_DtIncrSetup_dsPrepared = preparedAux; f_DtIncrSetup_dsDecls = decls; f_DtIncrSetup_dsWarns = loaderWarns; f_DtIncrSetup_dsDepCps = depCps; f_DtIncrSetup_dsCleanCps = cleanCps; f_DtIncrSetup_dsNext = next }))))))))))))))))))))))))))))

# 1080 "Vuna/Compiler/Driver/Dt.vuna"
let v_incrementalUnusedWarns = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__262) -> ((B_dData_dList.v_filter (fun (d : Base_dDiag.t_Diagnostic) -> ((Base_dDiag.v_diagFileOf d) = dtb__262))) (Driver_dDt_dWarn.v_warnUnusedDefsIn mc1))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1086 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsIncrementalCore = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.setup") (fun (_u : int) -> (((((v_dtIncrementalSetup ctx) resolved) depIfaces) cleanIfaces) cache)))) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.elab") (fun (_u : int) -> ((((Elab_dDriver.v_elabGoalsWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsDecls)))) (fun (gs : Elab_dDriver.t_DtGoalInfo B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = gs; B_dData_dPair.f_Pair_second = (s).f_DtIncrSetup_dsNext })))))))

# 1144 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckScoped = (fun (allDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (unitDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((Lowering_dEnv.v_mkLwEnv allDatas) defs) globals) "")) (fun (env : Lowering_dEnv.t_LwEnv) -> ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.lower") (fun (_u : int) -> (((Lowering_dProgram.v_lowerUnitOf env) ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) defs)) ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) unitDatas))))) (fun (unitIr : Vuna_dIr_dModel.t_IrUnit) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.gen") (fun (_u : int) -> ((Vuna_dTarget_dOcaml_dAssembly.v_checkUnitParts (Lowering_dEnv.v_lwEnvShared env)) unitIr)))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC (0)))))))))))

# 1099 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFinishPackageScoped = (fun (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (next : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) cleanCps)) (Elab_dTypes.v_dtProgDefs prog))); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) cleanCps)) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (let checked = { f_CheckedPackage_checkedProgram = assembled; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf depCps); f_CheckedPackage_checkedWarnings = warns } in (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in ((Base_dCommon.v_bind ((((v_dtCheckScoped allDatas) (Elab_dTypes.v_dtProgDatas prog)) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dMaybe.C_Maybe_Just (checked)); B_dData_dPair.f_Pair_second = next })))))))))

# 1125 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFinishScoped = (fun (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in (let newDatas = (Elab_dTypes.v_dtProgDatas prog) in (let newDefs = (Elab_dTypes.v_dtProgDefs prog) in ((Base_dCommon.v_bind ((((v_dtCheckScoped allDatas) newDatas) newDefs) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dPair.f_Pair_second = cache }))))))))

# 1064 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalCheckedCore = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind (((((v_dtIncrementalSetup ctx) resolved) depIfaces) cleanIfaces) cache)) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsPrepared) (s).f_DtIncrSetup_dsDecls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let warns = ((B_dData_dList.v_append (s).f_DtIncrSetup_dsWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings prog)) ((v_incrementalUnusedWarns unusedFile) (Elab_dTypes.v_dtProgDefs prog)))) in ((Base_dCommon.v_bind (if needPackage then ((((((v_dtFinishPackageScoped (s).f_DtIncrSetup_dsWarns) (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (B_dData_dPair.v_secondOf resolved)) (s).f_DtIncrSetup_dsNext) else ((((v_dtFinishScoped (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (s).f_DtIncrSetup_dsNext))) (fun (r : (t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = warns; B_dData_dPair.f_Pair_second = r }))))))))))

# 984 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalChecked = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((((v_dtIncrementalCheckedCore ctx) resolved) depIfaces) cleanIfaces) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing)) (fun (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (match (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf r)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__263) -> (Base_dDiag.C_Check_OkC (dtb__263))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "incremental check produced no package")
  | _ -> failwith "DT: impossible branch"
))))

# 1277 "Vuna/Compiler/Driver/Dt.vuna"
let v_findModuleNameField = (fun (i : Frontend_dAst.t_Import) -> (i).Frontend_dAst.f_Import_importName)

# 1282 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findModuleIface = (fun (mc0 : string) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__264, dtb__265) -> (if ((Driver_dIface.v_miNameOf dtb__264) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__264)) else ((v_findModuleIface mc0) dtb__265))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1287 "Vuna/Compiler/Driver/Dt.vuna"
let v_ownersOfModule = (fun (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (m : Loader_dModules.t_Module) -> (match ((v_findModuleIface (Loader_dModules.v_moduleNameOf m)) ifaces) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__266) -> ((Driver_dOwner.v_unitOwnersOfCached (Loader_dModules.v_moduleNameOf m)) (Driver_dIface.v_miCachedOf dtb__266))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Driver_dOwner.v_unitOwnersOfDecls (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleDeclsOf m))
  | _ -> failwith "DT: impossible branch"
))

# 1293 "Vuna/Compiler/Driver/Dt.vuna"
let v_unitOwnersOfModules = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> ((B_dData_dList.v_map (v_ownersOfModule ifaces)) modules))

# 1298 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let roots = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextRoots ctx)) in (let cdir = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in (((((((Driver_dSplitGen.v_generateDtSplitProgram moduleParts) entryDecls) prog) printResult) roots) cdir) extraDefLocs)))))

# 1298 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u797 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextRoots ctx)) in (let dtb_u_u798 = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let dtb_u_u799 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in ((Obj.magic (((((((Driver_dSplitGen.v_generateDtSplitProgram moduleParts) entryDecls) prog) printResult) dtb_u_u797) dtb_u_u798) extraDefLocs)) _u_ueffTok)))))

# 1306 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental = (fun (dtb_u_u800 : string) (dtb_u_u801 : string) (dtb_u_u802 : string) (dtb_u_u803 : string) (dtb_u_u809 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u810 : string) (dtb_u_u811 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (dtb_u_u812 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u813 : t_CheckedPackage) (dtb_u_u814 : bool) (dtb_u_u815 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let dtb_u_u816 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf dtb_u_u811)) in (let dtb_u_u817 = ((v_unitOwnersOfModules dtb_u_u816) dtb_u_u812) in (Obj.repr ((fun (dtb_u_u822 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u825 = (((((((((((v_splitGenerate_u_udirect dtb_u_u800) dtb_u_u801) dtb_u_u802) dtb_u_u803) dtb_u_u809) dtb_u_u817) (B_dData_dPair.v_firstOf dtb_u_u811)) (dtb_u_u813).f_CheckedPackage_checkedProgram) dtb_u_u814) dtb_u_u815) dtb_u_u822) in (let dtb_u_u827 = (match dtb_u_u825 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u829) -> (Base_dDiag.C_Check_ErrC (dtb_u_u829))
  | Base_dDiag.C_Check_OkC (dtb_u_u830) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u830; B_dData_dPair.f_Pair_second = dtb_u_u813 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u827))))))))

# 1306 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (checked : t_CheckedPackage) (printResult : bool) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u816 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf parts)) in (let dtb_u_u817 = ((v_unitOwnersOfModules dtb_u_u816) ifaces) in (let dtb_u_u825 = (((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u817) (B_dData_dPair.v_firstOf parts)) (checked).f_CheckedPackage_checkedProgram) printResult) extraDefLocs) _u_ueffTok) in (let dtb_u_u827 = (match dtb_u_u825 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u829) -> (Base_dDiag.C_Check_ErrC (dtb_u_u829))
  | Base_dDiag.C_Check_OkC (dtb_u_u830) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u830; B_dData_dPair.f_Pair_second = checked }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u827)))))

# 1343 "Vuna/Compiler/Driver/Dt.vuna"
let v_importsOfModuleNames = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append (m).Loader_dModules.f_Module_moduleImportsOf) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 1352 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_importsEdgeCount = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__271, dtb__272) -> ((B_dData_dList.v_length (v_importsOfModuleNames dtb__271)) + (v_importsEdgeCount dtb__272))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1349 "Vuna/Compiler/Driver/Dt.vuna"
let v_closureFuel = (fun (mods : Loader_dModules.t_Module B_dData_dList.t_List) (starts : string B_dData_dList.t_List) -> ((((B_dData_dList.v_length starts) + (B_dData_dList.v_length mods)) + (v_importsEdgeCount mods)) + 1))

# 1356 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_closureGo = (fun (mc0 : int) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__273, dtb__274) -> (if (mc0 <= 0) then mc2 else (if ((B_dData_dList.v_memName dtb__273) mc2) then ((((v_closureGo mc0) mc1) mc2) dtb__274) else (match ((Loader_dModules.v_findModule mc1) dtb__273) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__273, mc2))) dtb__274)
  | B_dData_dMaybe.C_Maybe_Just (dtb__275) -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__273, mc2))) ((B_dData_dList.v_append dtb__274) (v_importsOfModuleNames dtb__275)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1368 "Vuna/Compiler/Driver/Dt.vuna"
let v_filterProjectToImports = (fun (mc0 : string) (mc1 : Loader_dModules.t_Project) -> (match mc1 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__276; Loader_dModules.f_Project_projectEntryImports = dtb__277; Loader_dModules.f_Project_projectImplicitImports = dtb__278; Loader_dModules.f_Project_projectModules = dtb__279; Loader_dModules.f_Project_projectEntryPkg = dtb__280; Loader_dModules.f_Project_projectEntryFixities = dtb__281; Loader_dModules.f_Project_projectEntryName = dtb__282; Loader_dModules.f_Project_projectEntryFacts = dtb__283 } -> (let entryStarts = ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append dtb__277) dtb__278)) in (let ownNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = mc0))) dtb__279)) in (let starts = ((B_dData_dList.v_append entryStarts) ownNames) in (let closed = ((((v_closureGo ((v_closureFuel dtb__279) starts)) dtb__279) B_dData_dList.C_List_Nil) starts) in (let kept = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) closed))) dtb__279) in { B_dData_dPair.f_Pair_first = { Loader_dModules.f_Project_projectEntryDecls = dtb__276; Loader_dModules.f_Project_projectEntryImports = dtb__277; Loader_dModules.f_Project_projectImplicitImports = dtb__278; Loader_dModules.f_Project_projectModules = kept; Loader_dModules.f_Project_projectEntryPkg = dtb__280; Loader_dModules.f_Project_projectEntryFixities = dtb__281; Loader_dModules.f_Project_projectEntryName = dtb__282; Loader_dModules.f_Project_projectEntryFacts = dtb__283 }; B_dData_dPair.f_Pair_second = kept })))))
  | _ -> failwith "DT: impossible branch"
))

# 1378 "Vuna/Compiler/Driver/Dt.vuna"
let v_preloadKeepOf = (fun (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mods : Loader_dModules.t_Module B_dData_dList.t_List) -> ((B_dData_dList.v_map Driver_dIface.v_miNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) mods)))) ifaces)))

# 927 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsIncremental = (fun (dtb_u_u864 : string) (dtb_u_u865 : string) (dtb_u_u866 : string) (dtb_u_u871 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u872 : t_CheckTarget) (dtb_u_u873 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u874 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let dtb_u_u875 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u873)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u874))) in (let dtb_u_u876 = ((B_dData_dList.v_append dtb_u_u873) dtb_u_u874) in (Obj.repr ((fun (dtb_u_u881 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u884 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u881) in (let dtb_u_u890 = Obj.obj ((match dtb_u_u872 with
  | C_CheckTarget_TargetEntry (dtb_u_u892) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded dtb_u_u864) dtb_u_u871) dtb_u_u892) dtb_u_u875)
  | C_CheckTarget_TargetModules (dtb_u_u893) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded dtb_u_u864) dtb_u_u871) dtb_u_u893) dtb_u_u875)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u894 = (dtb_u_u890 dtb_u_u881) in (match dtb_u_u894 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u895) -> (let dtb_u_u897 = (Base_dDiag.C_Check_ErrC (dtb_u_u895)) in dtb_u_u897)
  | Base_dDiag.C_Check_OkC (dtb_u_u899) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u871)) dtb_u_u899) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u900; B_dData_dPair.f_Pair_second = dtb_u_u901 } -> (let dtb_u_u909 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u881) in (let dtb_u_u911 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u871)) ((v_preloadKeepOf dtb_u_u876) dtb_u_u901)) dtb_u_u900) in dtb_u_u911))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 927 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u875 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u876 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u884 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u890 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u892) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded nFs) ctx) dtb_u_u892) dtb_u_u875)
  | C_CheckTarget_TargetModules (dtb_u_u893) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded nFs) ctx) dtb_u_u893) dtb_u_u875)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u894 = (dtb_u_u890 _u_ueffTok) in (match dtb_u_u894 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u895) -> (let dtb_u_u897 = (Base_dDiag.C_Check_ErrC (dtb_u_u895)) in dtb_u_u897)
  | Base_dDiag.C_Check_OkC (dtb_u_u899) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u899) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u900; B_dData_dPair.f_Pair_second = dtb_u_u901 } -> (let dtb_u_u909 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u911 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u876) dtb_u_u901)) dtb_u_u900) in dtb_u_u911))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1382 "Vuna/Compiler/Driver/Dt.vuna"
let v_materializedDeps = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let depNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) <> pkg))) (B_dData_dPair.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) depNames))) ifaces)))

# 473 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux = (fun (dtb_u_u919 : string) (dtb_u_u920 : string) (dtb_u_u921 : string) (dtb_u_u922 : string) (dtb_u_u923 : string) (dtb_u_u930 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u931 : string) (dtb_u_u932 : string) (dtb_u_u933 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u934 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u935 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u933)))) else 0) in (let dtb_u_u936 = (String.concat "" [dtb_u_u931; "\n"; v_replExprName; " = "; dtb_u_u932; "\n"]) in (Obj.repr ((fun (dtb_u_u941 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u944 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect dtb_u_u919) dtb_u_u930) "<repl>") dtb_u_u936) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u933)) dtb_u_u941) in (match dtb_u_u944 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u945) -> (let dtb_u_u947 = (Base_dDiag.C_Check_ErrC (dtb_u_u945)) in dtb_u_u947)
  | Base_dDiag.C_Check_OkC (dtb_u_u949) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u930)) dtb_u_u949) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u950; B_dData_dPair.f_Pair_second = dtb_u_u951 } -> (let dtb_u_u952 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u930)) dtb_u_u951) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u933)) in (let dtb_u_u953 = (if ((B_dData_dList.v_length dtb_u_u952) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u952))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u952) = 0) then (let dtb_u_u955 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u930)) ((v_preloadKeepOf dtb_u_u933) dtb_u_u951)) dtb_u_u950) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u957) -> (Base_dDiag.C_Check_ErrC (dtb_u_u957))
  | Base_dDiag.C_Check_OkC (dtb_u_u958) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u930)) (B_dData_dPair.v_secondOf dtb_u_u958)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u933))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u959) -> (Base_dDiag.C_Check_ErrC (dtb_u_u959))
  | Base_dDiag.C_Check_OkC (dtb_u_u960) -> (let dtb_u_u961 = (B_dData_dPair.v_secondOf dtb_u_u958) in ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u960)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u930)) dtb_u_u960) dtb_u_u961) dtb_u_u933) dtb_u_u934))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u955) else (let dtb_u_u969 = (((((((v_replProgramFull_u_udirect dtb_u_u919) dtb_u_u920) dtb_u_u921) dtb_u_u930) dtb_u_u931) dtb_u_u932) dtb_u_u941) in (let dtb_u_u971 = (match dtb_u_u969 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u973) -> (Base_dDiag.C_Check_ErrC (dtb_u_u973))
  | Base_dDiag.C_Check_OkC (dtb_u_u974) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u974; B_dData_dPair.f_Pair_second = dtb_u_u934 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u971)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))

# 473 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u935 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u936 = (String.concat "" [program; "\n"; v_replExprName; " = "; exprSource; "\n"]) in (let dtb_u_u944 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) "<repl>") dtb_u_u936) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u944 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u945) -> (let dtb_u_u947 = (Base_dDiag.C_Check_ErrC (dtb_u_u945)) in dtb_u_u947)
  | Base_dDiag.C_Check_OkC (dtb_u_u949) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u949) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u950; B_dData_dPair.f_Pair_second = dtb_u_u951 } -> (let dtb_u_u952 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u951) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) ifaces)) in (let dtb_u_u953 = (if ((B_dData_dList.v_length dtb_u_u952) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u952))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u952) = 0) then (let dtb_u_u955 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u951)) dtb_u_u950) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u957) -> (Base_dDiag.C_Check_ErrC (dtb_u_u957))
  | Base_dDiag.C_Check_OkC (dtb_u_u958) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u958)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u959) -> (Base_dDiag.C_Check_ErrC (dtb_u_u959))
  | Base_dDiag.C_Check_OkC (dtb_u_u960) -> (let dtb_u_u961 = (B_dData_dPair.v_secondOf dtb_u_u958) in ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u960)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u960) dtb_u_u961) ifaces) cache))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u955) else (let dtb_u_u969 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u971 = (match dtb_u_u969 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u973) -> (Base_dDiag.C_Check_ErrC (dtb_u_u973))
  | Base_dDiag.C_Check_OkC (dtb_u_u974) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u974; B_dData_dPair.f_Pair_second = cache }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u971)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 462 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces = (fun (dtb_u_u975 : string) (dtb_u_u976 : string) (dtb_u_u977 : string) (dtb_u_u978 : string) (dtb_u_u979 : string) (dtb_u_u986 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u987 : string) (dtb_u_u988 : string) (dtb_u_u989 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u994 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u997 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u975) dtb_u_u976) dtb_u_u977) dtb_u_u978) dtb_u_u979) dtb_u_u986) dtb_u_u987) dtb_u_u988) dtb_u_u989) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u994) in (let dtb_u_u999 = (match dtb_u_u997 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1001) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1001))
  | Base_dDiag.C_Check_OkC (dtb_u_u1002) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1002)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u999))))))

# 462 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u997 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok) in (let dtb_u_u999 = (match dtb_u_u997 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1001) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1001))
  | Base_dDiag.C_Check_OkC (dtb_u_u1002) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1002)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u999)))

# 510 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache = (fun (dtb_u_u1003 : string) (dtb_u_u1004 : string) (dtb_u_u1005 : string) (dtb_u_u1006 : string) (dtb_u_u1007 : string) (dtb_u_u1014 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1015 : string) (dtb_u_u1016 : string) (dtb_u_u1017 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1018 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1023 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1026 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1003) dtb_u_u1004) dtb_u_u1005) dtb_u_u1006) dtb_u_u1007) dtb_u_u1014) dtb_u_u1015) dtb_u_u1016) dtb_u_u1017) dtb_u_u1018) dtb_u_u1023) in (let dtb_u_u1028 = (match dtb_u_u1026 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1030) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1030))
  | Base_dDiag.C_Check_OkC (dtb_u_u1031) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb_u_u1031))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_firstOf dtb_u_u1031))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1032) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1032))
  | Base_dDiag.C_Check_OkC (dtb_u_u1033) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1033; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1031) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1028))))))

# 510 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1026 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u1028 = (match dtb_u_u1026 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1030) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1030))
  | Base_dDiag.C_Check_OkC (dtb_u_u1031) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb_u_u1031))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_firstOf dtb_u_u1031))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1032) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1032))
  | Base_dDiag.C_Check_OkC (dtb_u_u1033) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1033; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1031) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1028)))

# 523 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache = (fun (dtb_u_u1034 : string) (dtb_u_u1035 : string) (dtb_u_u1036 : string) (dtb_u_u1037 : string) (dtb_u_u1038 : string) (dtb_u_u1045 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1046 : string) (dtb_u_u1047 : string) (dtb_u_u1048 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1049 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1054 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1057 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1034) dtb_u_u1035) dtb_u_u1036) dtb_u_u1037) dtb_u_u1038) dtb_u_u1045) dtb_u_u1046) dtb_u_u1047) dtb_u_u1048) dtb_u_u1049) dtb_u_u1054) in (let dtb_u_u1059 = (match dtb_u_u1057 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1061) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1061))
  | Base_dDiag.C_Check_OkC (dtb_u_u1062) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb_u_u1062))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_firstOf dtb_u_u1062))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1063) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1063))
  | Base_dDiag.C_Check_OkC (dtb_u_u1064) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1064; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1062) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1059))))))

# 523 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1057 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u1059 = (match dtb_u_u1057 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1061) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1061))
  | Base_dDiag.C_Check_OkC (dtb_u_u1062) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb_u_u1062))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_firstOf dtb_u_u1062))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1063) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1063))
  | Base_dDiag.C_Check_OkC (dtb_u_u1064) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1064; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1062) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1059)))

# 536 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces = (fun (dtb_u_u1065 : string) (dtb_u_u1066 : string) (dtb_u_u1067 : string) (dtb_u_u1068 : string) (dtb_u_u1069 : string) (dtb_u_u1076 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1077 : string) (dtb_u_u1078 : string) (dtb_u_u1079 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1084 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1087 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u1065) dtb_u_u1066) dtb_u_u1067) dtb_u_u1068) dtb_u_u1069) dtb_u_u1076) dtb_u_u1077) dtb_u_u1078) dtb_u_u1079) dtb_u_u1084) in (let dtb_u_u1089 = (match dtb_u_u1087 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1091) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1091))
  | Base_dDiag.C_Check_OkC (dtb_u_u1092) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf dtb_u_u1092)) (B_dData_dPair.v_secondOf dtb_u_u1092))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1089))))))

# 536 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1087 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u1089 = (match dtb_u_u1087 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1091) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1091))
  | Base_dDiag.C_Check_OkC (dtb_u_u1092) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf dtb_u_u1092)) (B_dData_dPair.v_secondOf dtb_u_u1092))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1089)))

# 546 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces = (fun (dtb_u_u1093 : string) (dtb_u_u1094 : string) (dtb_u_u1095 : string) (dtb_u_u1096 : string) (dtb_u_u1097 : string) (dtb_u_u1104 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1105 : string) (dtb_u_u1106 : string) (dtb_u_u1107 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1112 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1115 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u1093) dtb_u_u1094) dtb_u_u1095) dtb_u_u1096) dtb_u_u1097) dtb_u_u1104) dtb_u_u1105) dtb_u_u1106) dtb_u_u1107) dtb_u_u1112) in (let dtb_u_u1117 = (match dtb_u_u1115 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1119) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1119))
  | Base_dDiag.C_Check_OkC (dtb_u_u1120) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf dtb_u_u1120)) (B_dData_dPair.v_secondOf dtb_u_u1120))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1117))))))

# 546 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1115 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u1117 = (match dtb_u_u1115 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1119) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1119))
  | Base_dDiag.C_Check_OkC (dtb_u_u1120) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf dtb_u_u1120)) (B_dData_dPair.v_secondOf dtb_u_u1120))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1117)))

# 1388 "Vuna/Compiler/Driver/Dt.vuna"
let v_materializedOwn = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let ourNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkg))) (B_dData_dPair.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) ourNames))) ifaces)))

# 1168 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith = (fun (dtb_u_u1127 : string) (dtb_u_u1128 : string) (dtb_u_u1129 : string) (dtb_u_u1130 : string) (dtb_u_u1131 : string) (dtb_u_u1138 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1139 : string) (dtb_u_u1140 : string) (dtb_u_u1141 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1142 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1143 : t_AuxCache B_dData_dMaybe.t_Maybe) (dtb_u_u1144 : bool) (dtb_u_u1145 : string B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1146 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1138) in (let dtb_u_u1147 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1141)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u1142))) in (let dtb_u_u1148 = ((B_dData_dList.v_append dtb_u_u1141) dtb_u_u1142) in (Obj.repr ((fun (dtb_u_u1153 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1156 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1127) dtb_u_u1138) dtb_u_u1139) dtb_u_u1140) dtb_u_u1147) dtb_u_u1153) in (let dtb_u_u1158 = (match dtb_u_u1156 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1160) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1160))
  | Base_dDiag.C_Check_OkC (dtb_u_u1161) -> (match ((v_filterProjectToImports dtb_u_u1146) dtb_u_u1161) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1162; B_dData_dPair.f_Pair_second = dtb_u_u1163 } -> (let dtb_u_u1164 = (((v_missingDepModules dtb_u_u1146) dtb_u_u1163) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1148)) in (let dtb_u_u1165 = (if ((B_dData_dList.v_length dtb_u_u1164) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1164))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1164) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dPair.f_Pair_second = dtb_u_u1143 } } })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1138)) ((v_preloadKeepOf dtb_u_u1148) dtb_u_u1163)) dtb_u_u1162) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1166) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1166))
  | Base_dDiag.C_Check_OkC (dtb_u_u1167) -> (match (((((((v_dtIncrementalCheckedCore dtb_u_u1138) dtb_u_u1167) (((v_materializedDeps dtb_u_u1146) (B_dData_dPair.v_secondOf dtb_u_u1167)) dtb_u_u1141)) (((v_materializedOwn dtb_u_u1146) (B_dData_dPair.v_secondOf dtb_u_u1167)) dtb_u_u1142)) dtb_u_u1143) dtb_u_u1144) dtb_u_u1145) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1168) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1168))
  | Base_dDiag.C_Check_OkC (dtb_u_u1169) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb_u_u1169 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1158)))))))))

# 1168 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1146 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1147 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1148 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1156 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u1147) _u_ueffTok) in (let dtb_u_u1158 = (match dtb_u_u1156 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1160) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1160))
  | Base_dDiag.C_Check_OkC (dtb_u_u1161) -> (match ((v_filterProjectToImports dtb_u_u1146) dtb_u_u1161) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1162; B_dData_dPair.f_Pair_second = dtb_u_u1163 } -> (let dtb_u_u1164 = (((v_missingDepModules dtb_u_u1146) dtb_u_u1163) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1148)) in (let dtb_u_u1165 = (if ((B_dData_dList.v_length dtb_u_u1164) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1164))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1164) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dPair.f_Pair_second = cache } } })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1148) dtb_u_u1163)) dtb_u_u1162) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1166) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1166))
  | Base_dDiag.C_Check_OkC (dtb_u_u1167) -> (match (((((((v_dtIncrementalCheckedCore ctx) dtb_u_u1167) (((v_materializedDeps dtb_u_u1146) (B_dData_dPair.v_secondOf dtb_u_u1167)) depIfaces)) (((v_materializedOwn dtb_u_u1146) (B_dData_dPair.v_secondOf dtb_u_u1167)) cleanIfaces)) cache) needPackage) unusedFile) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1168) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1168))
  | Base_dDiag.C_Check_OkC (dtb_u_u1169) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb_u_u1169 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1158))))))

# 1157 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing))

# 1157 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok))

# 1164 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label))))

# 1164 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label)))) _u_ueffTok))

# 1199 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental = (fun (dtb_u_u1205 : string) (dtb_u_u1206 : string) (dtb_u_u1207 : string) (dtb_u_u1212 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1213 : string) (dtb_u_u1214 : string) (dtb_u_u1215 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1216 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1217 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1218 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1212) in (let dtb_u_u1219 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1215)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u1216))) in (let dtb_u_u1220 = ((B_dData_dList.v_append dtb_u_u1215) dtb_u_u1216) in (Obj.repr ((fun (dtb_u_u1225 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1228 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1205) dtb_u_u1212) dtb_u_u1213) dtb_u_u1214) dtb_u_u1219) dtb_u_u1225) in (let dtb_u_u1230 = (match dtb_u_u1228 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1232) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1232))
  | Base_dDiag.C_Check_OkC (dtb_u_u1233) -> (match ((v_filterProjectToImports dtb_u_u1218) dtb_u_u1233) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1234; B_dData_dPair.f_Pair_second = dtb_u_u1235 } -> (let dtb_u_u1236 = (((v_missingDepModules dtb_u_u1218) dtb_u_u1235) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1220)) in (let dtb_u_u1237 = (if ((B_dData_dList.v_length dtb_u_u1236) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1236) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = dtb_u_u1217 } })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1212)) ((v_preloadKeepOf dtb_u_u1220) dtb_u_u1235)) dtb_u_u1234) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1238) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1238))
  | Base_dDiag.C_Check_OkC (dtb_u_u1239) -> (match (((((v_dtGoalsIncrementalCore dtb_u_u1212) dtb_u_u1239) (((v_materializedDeps dtb_u_u1218) (B_dData_dPair.v_secondOf dtb_u_u1239)) dtb_u_u1215)) (((v_materializedOwn dtb_u_u1218) (B_dData_dPair.v_secondOf dtb_u_u1239)) dtb_u_u1216)) dtb_u_u1217) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1240) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1240))
  | Base_dDiag.C_Check_OkC (dtb_u_u1241) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb_u_u1241 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1230)))))))))

# 1199 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1218 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1219 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1220 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1228 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u1219) _u_ueffTok) in (let dtb_u_u1230 = (match dtb_u_u1228 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1232) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1232))
  | Base_dDiag.C_Check_OkC (dtb_u_u1233) -> (match ((v_filterProjectToImports dtb_u_u1218) dtb_u_u1233) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1234; B_dData_dPair.f_Pair_second = dtb_u_u1235 } -> (let dtb_u_u1236 = (((v_missingDepModules dtb_u_u1218) dtb_u_u1235) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1220)) in (let dtb_u_u1237 = (if ((B_dData_dList.v_length dtb_u_u1236) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1236) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = cache } })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1220) dtb_u_u1235)) dtb_u_u1234) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1238) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1238))
  | Base_dDiag.C_Check_OkC (dtb_u_u1239) -> (match (((((v_dtGoalsIncrementalCore ctx) dtb_u_u1239) (((v_materializedDeps dtb_u_u1218) (B_dData_dPair.v_secondOf dtb_u_u1239)) depIfaces)) (((v_materializedOwn dtb_u_u1218) (B_dData_dPair.v_secondOf dtb_u_u1239)) cleanIfaces)) cache) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1240) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1240))
  | Base_dDiag.C_Check_OkC (dtb_u_u1241) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb_u_u1241 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1230))))))

# 1231 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental = (fun (dtb_u_u1242 : string) (dtb_u_u1243 : string) (dtb_u_u1244 : string) (dtb_u_u1245 : string) (dtb_u_u1246 : string) (dtb_u_u1253 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1254 : string) (dtb_u_u1255 : string) (dtb_u_u1256 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1257 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1262 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1265 = (((((((((((((v_dtCheckSourceIncremental_u_udirect dtb_u_u1242) dtb_u_u1243) dtb_u_u1244) dtb_u_u1245) dtb_u_u1246) dtb_u_u1253) dtb_u_u1254) dtb_u_u1255) dtb_u_u1256) B_dData_dList.C_List_Nil) dtb_u_u1257) true) dtb_u_u1262) in (let dtb_u_u1267 = (match dtb_u_u1265 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1269) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1269))
  | Base_dDiag.C_Check_OkC (dtb_u_u1270) -> (match (B_dData_dPair.v_secondOf dtb_u_u1270) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1271; B_dData_dPair.f_Pair_second = dtb_u_u1272 } -> (match (B_dData_dPair.v_firstOf dtb_u_u1272) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1273) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u1273).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1274) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1274))
  | Base_dDiag.C_Check_OkC (dtb_u_u1275) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1270); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb_u_u1275; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1272) } }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1270); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1272) } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1267))))))

# 1231 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1265 = (((((((((((((v_dtCheckSourceIncremental_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) B_dData_dList.C_List_Nil) cache) true) _u_ueffTok) in (let dtb_u_u1267 = (match dtb_u_u1265 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1269) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1269))
  | Base_dDiag.C_Check_OkC (dtb_u_u1270) -> (match (B_dData_dPair.v_secondOf dtb_u_u1270) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1271; B_dData_dPair.f_Pair_second = dtb_u_u1272 } -> (match (B_dData_dPair.v_firstOf dtb_u_u1272) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1273) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u1273).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1274) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1274))
  | Base_dDiag.C_Check_OkC (dtb_u_u1275) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1270); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb_u_u1275; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1272) } }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1270); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1272) } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1267)))

# 1320 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental = (fun (dtb_u_u1276 : string) (dtb_u_u1277 : string) (dtb_u_u1278 : string) (dtb_u_u1279 : string) (dtb_u_u1280 : string) (dtb_u_u1281 : string) (dtb_u_u1289 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1290 : string) (dtb_u_u1291 : bool) (dtb_u_u1292 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1293 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1298 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1301 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1276) dtb_u_u1278) dtb_u_u1279) dtb_u_u1289) (C_CheckTarget_TargetEntry (dtb_u_u1290))) dtb_u_u1292) dtb_u_u1293) dtb_u_u1298) in (match dtb_u_u1301 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1302) -> (let dtb_u_u1304 = (Base_dDiag.C_Check_ErrC (dtb_u_u1302)) in dtb_u_u1304)
  | Base_dDiag.C_Check_OkC (dtb_u_u1306) -> (let dtb_u_u1307 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1289) in (let dtb_u_u1308 = (B_dData_dPair.v_secondOf dtb_u_u1306) in (let dtb_u_u1309 = (((v_materializedOwn dtb_u_u1307) dtb_u_u1308) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1293)) in (let dtb_u_u1310 = (((v_materializedDeps dtb_u_u1307) dtb_u_u1308) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1292)) in (match ((((v_dtIncrementalChecked dtb_u_u1289) dtb_u_u1306) dtb_u_u1310) dtb_u_u1309) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1311) -> (let dtb_u_u1313 = (Base_dDiag.C_Check_ErrC (dtb_u_u1311)) in dtb_u_u1313)
  | Base_dDiag.C_Check_OkC (dtb_u_u1315) -> ((Obj.magic (((((((((((v_dtGenerateIncremental dtb_u_u1276) dtb_u_u1277) dtb_u_u1278) dtb_u_u1279) dtb_u_u1289) dtb_u_u1290) dtb_u_u1308) ((B_dData_dList.v_append dtb_u_u1292) dtb_u_u1293)) dtb_u_u1315) dtb_u_u1291) B_dData_dList.C_List_Nil)) dtb_u_u1298)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1320 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1301 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) depIfaces) cleanIfaces) _u_ueffTok) in (match dtb_u_u1301 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1302) -> (let dtb_u_u1304 = (Base_dDiag.C_Check_ErrC (dtb_u_u1302)) in dtb_u_u1304)
  | Base_dDiag.C_Check_OkC (dtb_u_u1306) -> (let dtb_u_u1307 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1308 = (B_dData_dPair.v_secondOf dtb_u_u1306) in (let dtb_u_u1309 = (((v_materializedOwn dtb_u_u1307) dtb_u_u1308) (Driver_dIface.v_restoreDefLocsSpans cleanIfaces)) in (let dtb_u_u1310 = (((v_materializedDeps dtb_u_u1307) dtb_u_u1308) (Driver_dIface.v_restoreDefLocsSpans depIfaces)) in (match ((((v_dtIncrementalChecked ctx) dtb_u_u1306) dtb_u_u1310) dtb_u_u1309) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1311) -> (let dtb_u_u1313 = (Base_dDiag.C_Check_ErrC (dtb_u_u1311)) in dtb_u_u1313)
  | Base_dDiag.C_Check_OkC (dtb_u_u1315) -> ((Obj.magic (((((((((((v_dtGenerateIncremental nFs) nConsole) nEnv) nProcess) ctx) entry) dtb_u_u1308) ((B_dData_dList.v_append depIfaces) cleanIfaces)) dtb_u_u1315) printResult) B_dData_dList.C_List_Nil)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1395 "Vuna/Compiler/Driver/Dt.vuna"
let v_maybeIfaces = (fun (mm : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe B_dData_dList.C_List_Nil) mm))

# 1399 "Vuna/Compiler/Driver/Dt.vuna"
let v_testEntryOutcome = (fun (entry : string) (prog : Elab_dTypes.t_DtProgram) -> (match ((Driver_dDt_dInterp.v_mainInfoOfDefs entry) (Elab_dTypes.v_dtProgDefs prog)) with
  | Base_dDiag.C_Check_ErrC (dtb__369) -> (Base_dDiag.C_Check_ErrC (dtb__369))
  | Base_dDiag.C_Check_OkC (dtb__370) -> (if (Driver_dDt_dInterp.v_isPureTestKind (dtb__370).Driver_dDt_dInterp.f_MainInfo_miKind) then (match (Driver_dDt_dInterp.v_evalDtMain prog) with
  | Base_dDiag.C_Check_ErrC (dtb__371) -> (Base_dDiag.C_Check_ErrC (dtb__371))
  | Base_dDiag.C_Check_OkC (dtb__372) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (dtb__370).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dPair.f_Pair_second = dtb__372 }))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (dtb__370).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dPair.f_Pair_second = "" })))
  | _ -> failwith "DT: impossible branch"
))

# 1412 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull = (fun (dtb_u_u1323 : string) (dtb_u_u1324 : string) (dtb_u_u1325 : string) (dtb_u_u1330 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1331 : string) -> (Obj.repr ((fun (dtb_u_u1336 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1339 = ((((((v_dtLoadParts_u_udirect dtb_u_u1323) dtb_u_u1324) dtb_u_u1325) dtb_u_u1330) (C_CheckTarget_TargetEntry (dtb_u_u1331))) dtb_u_u1336) in (let dtb_u_u1341 = (match dtb_u_u1339 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1343) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1343))
  | Base_dDiag.C_Check_OkC (dtb_u_u1344) -> (let dtb_u_u1345 = (B_dData_dPair.v_secondOf dtb_u_u1344) in (let dtb_u_u1346 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u1345)) (B_dData_dPair.v_firstOf dtb_u_u1345)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1346)) (fun (dtb_u_u1347 : Elab_dTypes.t_DtProgram) -> ((v_testEntryOutcome dtb_u_u1331) dtb_u_u1347)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1341))))))

# 1412 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1339 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u1341 = (match dtb_u_u1339 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1343) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1343))
  | Base_dDiag.C_Check_OkC (dtb_u_u1344) -> (let dtb_u_u1345 = (B_dData_dPair.v_secondOf dtb_u_u1344) in (let dtb_u_u1346 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u1345)) (B_dData_dPair.v_firstOf dtb_u_u1345)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1346)) (fun (dtb_u_u1347 : Elab_dTypes.t_DtProgram) -> ((v_testEntryOutcome entry) dtb_u_u1347)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1341)))

# 1432 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry = (fun (dtb_u_u1348 : string) (dtb_u_u1349 : string) (dtb_u_u1350 : string) (dtb_u_u1355 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1356 : string) (dtb_u_u1357 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1358 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (match dtb_u_u1357 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1359) -> (let dtb_u_u1360 = (v_maybeIfaces dtb_u_u1358) in (Obj.repr ((fun (dtb_u_u1365 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1368 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1348) dtb_u_u1349) dtb_u_u1350) dtb_u_u1355) (C_CheckTarget_TargetEntry (dtb_u_u1356))) dtb_u_u1359) dtb_u_u1360) dtb_u_u1365) in (let dtb_u_u1370 = (match dtb_u_u1368 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1372) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1372))
  | Base_dDiag.C_Check_OkC (dtb_u_u1373) -> (let dtb_u_u1374 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1355) in (let dtb_u_u1375 = (((v_materializedDeps dtb_u_u1374) (B_dData_dPair.v_secondOf dtb_u_u1373)) dtb_u_u1359) in (let dtb_u_u1376 = (((v_materializedOwn dtb_u_u1374) (B_dData_dPair.v_secondOf dtb_u_u1373)) dtb_u_u1360) in (let dtb_u_u1377 = (((((((v_dtIncrementalCheckedCore dtb_u_u1355) dtb_u_u1373) dtb_u_u1375) dtb_u_u1376) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1377 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1378) -> (match dtb_u_u1378 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1379; B_dData_dPair.f_Pair_second = dtb_u_u1380 } -> (match dtb_u_u1380 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1381; B_dData_dPair.f_Pair_second = dtb_u_u1382 } -> (match dtb_u_u1381 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1383) -> ((v_testEntryOutcome dtb_u_u1356) (dtb_u_u1383).f_CheckedPackage_checkedProgram)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1384) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1384))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1370))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_dtEvalTestEntryFull dtb_u_u1348) dtb_u_u1349) dtb_u_u1350) dtb_u_u1355) dtb_u_u1356)
  | _ -> failwith "DT: impossible branch"
))

# 1432 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : string) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc3 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1359) -> (let dtb_u_u1360 = (v_maybeIfaces mc3) in (let dtb_u_u1368 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) mc0) (C_CheckTarget_TargetEntry (mc1))) dtb_u_u1359) dtb_u_u1360) _u_ueffTok) in (let dtb_u_u1370 = (match dtb_u_u1368 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1372) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1372))
  | Base_dDiag.C_Check_OkC (dtb_u_u1373) -> (let dtb_u_u1374 = (Frontend_dPackages_dPkg.v_contextPackageName mc0) in (let dtb_u_u1375 = (((v_materializedDeps dtb_u_u1374) (B_dData_dPair.v_secondOf dtb_u_u1373)) dtb_u_u1359) in (let dtb_u_u1376 = (((v_materializedOwn dtb_u_u1374) (B_dData_dPair.v_secondOf dtb_u_u1373)) dtb_u_u1360) in (let dtb_u_u1377 = (((((((v_dtIncrementalCheckedCore mc0) dtb_u_u1373) dtb_u_u1375) dtb_u_u1376) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1377 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1378) -> (match dtb_u_u1378 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1379; B_dData_dPair.f_Pair_second = dtb_u_u1380 } -> (match dtb_u_u1380 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1381; B_dData_dPair.f_Pair_second = dtb_u_u1382 } -> (match dtb_u_u1381 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1383) -> ((v_testEntryOutcome mc1) (dtb_u_u1383).f_CheckedPackage_checkedProgram)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1384) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1384))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1370)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_dtEvalTestEntryFull nFs) nEnv) nProcess) mc0) mc1)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1453 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsWithIfaces = (fun (dtb_u_u1385 : string) (dtb_u_u1386 : string) (dtb_u_u1387 : string) (dtb_u_u1392 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1393 : t_CheckTarget) (dtb_u_u1394 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let dtb_u_u1395 = (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1394) in (Obj.repr ((fun (dtb_u_u1400 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1403 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u1400) in (let dtb_u_u1409 = Obj.obj ((match dtb_u_u1393 with
  | C_CheckTarget_TargetEntry (dtb_u_u1411) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded dtb_u_u1385) dtb_u_u1392) dtb_u_u1411) dtb_u_u1395)
  | C_CheckTarget_TargetModules (dtb_u_u1412) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded dtb_u_u1385) dtb_u_u1392) dtb_u_u1412) dtb_u_u1395)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1413 = (dtb_u_u1409 dtb_u_u1400) in (match dtb_u_u1413 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1414) -> (let dtb_u_u1416 = (Base_dDiag.C_Check_ErrC (dtb_u_u1414)) in dtb_u_u1416)
  | Base_dDiag.C_Check_OkC (dtb_u_u1418) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1392)) dtb_u_u1418) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1419; B_dData_dPair.f_Pair_second = dtb_u_u1420 } -> (let dtb_u_u1428 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1400) in (let dtb_u_u1430 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1392)) ((v_preloadKeepOf dtb_u_u1394) dtb_u_u1420)) dtb_u_u1419) in dtb_u_u1430))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1453 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1395 = (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces) in (let dtb_u_u1403 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u1409 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u1411) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded nFs) ctx) dtb_u_u1411) dtb_u_u1395)
  | C_CheckTarget_TargetModules (dtb_u_u1412) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded nFs) ctx) dtb_u_u1412) dtb_u_u1395)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1413 = (dtb_u_u1409 _u_ueffTok) in (match dtb_u_u1413 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1414) -> (let dtb_u_u1416 = (Base_dDiag.C_Check_ErrC (dtb_u_u1414)) in dtb_u_u1416)
  | Base_dDiag.C_Check_OkC (dtb_u_u1418) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1418) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1419; B_dData_dPair.f_Pair_second = dtb_u_u1420 } -> (let dtb_u_u1428 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u1430 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1420)) dtb_u_u1419) in dtb_u_u1430))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 1504 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith = (fun (dtb_u_u1432 : string) (dtb_u_u1433 : string) (dtb_u_u1434 : string) (dtb_u_u1435 : string) (dtb_u_u1441 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1442 : string) (dtb_u_u1443 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (dtb_u_u1444 : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (dtb_u_u1445 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1446 : bool) (dtb_u_u1447 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let dtb_u_u1448 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1441) in (let dtb_u_u1449 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf dtb_u_u1443)) in (let dtb_u_u1450 = ((B_dData_dList.v_filter (fun (dtb_u_u1476 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1476) = dtb_u_u1448))) dtb_u_u1449) in (let dtb_u_u1451 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1450)) (B_dData_dPair.v_firstOf dtb_u_u1443)) in (let dtb_u_u1452 = ((B_dData_dList.v_concatMap Driver_dIface.v_miRecordsOf) dtb_u_u1445) in (let dtb_u_u1453 = ((B_dData_dList.v_concatMap Driver_dIface.v_miPreparedOf) dtb_u_u1445) in (let dtb_u_u1454 = (Driver_dDt_dElabStart.v_depStartOf dtb_u_u1444) in (match (((((v_dtElabFullWithPrepared (B_dData_dPair.v_firstOf dtb_u_u1454)) (B_dData_dPair.v_secondOf dtb_u_u1454)) dtb_u_u1452) dtb_u_u1453) dtb_u_u1451) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1455) -> (let dtb_u_u1457 = (Base_dDiag.C_Check_ErrC (dtb_u_u1455)) in (Obj.repr ((fun (dtb_u_u1458 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1457))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1459) -> (let dtb_u_u1460 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) dtb_u_u1444)) (Elab_dTypes.v_dtProgDatas dtb_u_u1459)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) dtb_u_u1444)) (Elab_dTypes.v_dtProgDefs dtb_u_u1459)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1459); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1459); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1459); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1459); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1459); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1459).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1459).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1459) } in (let dtb_u_u1461 = ((v_unitOwnersOfModules dtb_u_u1449) dtb_u_u1445) in (let dtb_u_u1462 = { f_CheckedPackage_checkedProgram = dtb_u_u1459; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1443); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1443); f_CheckedPackage_checkedInherited = (v_cachedNamesOf dtb_u_u1444); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1459) } in (Obj.repr ((fun (dtb_u_u1467 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1470 = (((((((((((v_splitGenerate_u_udirect dtb_u_u1432) dtb_u_u1433) dtb_u_u1434) dtb_u_u1435) dtb_u_u1441) dtb_u_u1461) (B_dData_dPair.v_firstOf dtb_u_u1443)) dtb_u_u1460) dtb_u_u1446) dtb_u_u1447) dtb_u_u1467) in (let dtb_u_u1472 = (match dtb_u_u1470 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1474) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1474))
  | Base_dDiag.C_Check_OkC (dtb_u_u1475) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1475; B_dData_dPair.f_Pair_second = dtb_u_u1462 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1472))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1504 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (printResult : bool) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1448 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1449 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf parts)) in (let dtb_u_u1450 = ((B_dData_dList.v_filter (fun (dtb_u_u1476 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1476) = dtb_u_u1448))) dtb_u_u1449) in (let dtb_u_u1451 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1450)) (B_dData_dPair.v_firstOf parts)) in (let dtb_u_u1452 = ((B_dData_dList.v_concatMap Driver_dIface.v_miRecordsOf) ifaces) in (let dtb_u_u1453 = ((B_dData_dList.v_concatMap Driver_dIface.v_miPreparedOf) ifaces) in (let dtb_u_u1454 = (Driver_dDt_dElabStart.v_depStartOf deps) in (match (((((v_dtElabFullWithPrepared (B_dData_dPair.v_firstOf dtb_u_u1454)) (B_dData_dPair.v_secondOf dtb_u_u1454)) dtb_u_u1452) dtb_u_u1453) dtb_u_u1451) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1455) -> (let dtb_u_u1457 = (Base_dDiag.C_Check_ErrC (dtb_u_u1455)) in dtb_u_u1457)
  | Base_dDiag.C_Check_OkC (dtb_u_u1459) -> (let dtb_u_u1460 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas dtb_u_u1459)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps)) (Elab_dTypes.v_dtProgDefs dtb_u_u1459)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1459); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1459); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1459); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1459); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1459); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1459).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1459).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1459) } in (let dtb_u_u1461 = ((v_unitOwnersOfModules dtb_u_u1449) ifaces) in (let dtb_u_u1462 = { f_CheckedPackage_checkedProgram = dtb_u_u1459; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1459) } in (let dtb_u_u1470 = (((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u1461) (B_dData_dPair.v_firstOf parts)) dtb_u_u1460) printResult) extraDefLocs) _u_ueffTok) in (let dtb_u_u1472 = (match dtb_u_u1470 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1474) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1474))
  | Base_dDiag.C_Check_OkC (dtb_u_u1475) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1475; B_dData_dPair.f_Pair_second = dtb_u_u1462 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1472)))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1488 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces = (fun (dtb_u_u1477 : string) (dtb_u_u1478 : string) (dtb_u_u1479 : string) (dtb_u_u1480 : string) (dtb_u_u1486 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1487 : string) (dtb_u_u1488 : bool) (dtb_u_u1489 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1494 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1497 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1494) in (let dtb_u_u1505 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect dtb_u_u1477) dtb_u_u1479) dtb_u_u1480) dtb_u_u1486) (C_CheckTarget_TargetEntry (dtb_u_u1487))) dtb_u_u1489) dtb_u_u1494) in (let dtb_u_u1511 = Obj.obj ((match dtb_u_u1505 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1513) -> (Obj.magic (let dtb_u_u1515 = (Base_dDiag.C_Check_ErrC (dtb_u_u1513)) in (Obj.repr ((fun (dtb_u_u1516 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1515)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1517) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1486)) (B_dData_dPair.v_secondOf dtb_u_u1517)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1489))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1518) -> (Obj.magic (let dtb_u_u1520 = (Base_dDiag.C_Check_ErrC (dtb_u_u1518)) in (Obj.repr ((fun (dtb_u_u1521 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1520)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1522) -> (((((((((((v_dtSplitPartsOursWith dtb_u_u1477) dtb_u_u1478) dtb_u_u1479) dtb_u_u1480) dtb_u_u1486) dtb_u_u1487) (B_dData_dPair.v_secondOf dtb_u_u1517)) dtb_u_u1522) dtb_u_u1489) dtb_u_u1488) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1523 = (dtb_u_u1511 dtb_u_u1494) in (let dtb_u_u1531 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1494) in (let dtb_u_u1533 = dtb_u_u1523 in dtb_u_u1533))))))))))

# 1488 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1497 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1505 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) ifaces) _u_ueffTok) in (let dtb_u_u1511 = Obj.obj ((match dtb_u_u1505 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1513) -> (Obj.magic (let dtb_u_u1515 = (Base_dDiag.C_Check_ErrC (dtb_u_u1513)) in (Obj.repr ((fun (dtb_u_u1516 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1515)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1517) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1517)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1518) -> (Obj.magic (let dtb_u_u1520 = (Base_dDiag.C_Check_ErrC (dtb_u_u1518)) in (Obj.repr ((fun (dtb_u_u1521 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1520)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1522) -> (((((((((((v_dtSplitPartsOursWith nFs) nConsole) nEnv) nProcess) ctx) entry) (B_dData_dPair.v_secondOf dtb_u_u1517)) dtb_u_u1522) ifaces) printResult) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1523 = (dtb_u_u1511 _u_ueffTok) in (let dtb_u_u1531 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1533 = dtb_u_u1523 in dtb_u_u1533)))))))

# 1548 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts = (fun (dtb_u_u1535 : string) (dtb_u_u1536 : string) (dtb_u_u1537 : string) (dtb_u_u1538 : string) (dtb_u_u1544 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1545 : string) (dtb_u_u1546 : bool) -> (Obj.repr ((fun (dtb_u_u1551 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1554 = ((((((v_dtLoadParts_u_udirect dtb_u_u1535) dtb_u_u1537) dtb_u_u1538) dtb_u_u1544) (C_CheckTarget_TargetEntry (dtb_u_u1545))) dtb_u_u1551) in (match dtb_u_u1554 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1555) -> (let dtb_u_u1557 = (Base_dDiag.C_Check_ErrC (dtb_u_u1555)) in dtb_u_u1557)
  | Base_dDiag.C_Check_OkC (dtb_u_u1559) -> (let dtb_u_u1560 = (B_dData_dPair.v_secondOf dtb_u_u1559) in (let dtb_u_u1561 = (B_dData_dPair.v_firstOf dtb_u_u1559) in (let dtb_u_u1562 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf dtb_u_u1560)) in (let dtb_u_u1563 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1562)) (B_dData_dPair.v_firstOf dtb_u_u1560)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1563) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1564) -> (let dtb_u_u1566 = (Base_dDiag.C_Check_ErrC (dtb_u_u1564)) in dtb_u_u1566)
  | Base_dDiag.C_Check_OkC (dtb_u_u1568) -> (let dtb_u_u1576 = (((((((((((v_splitGenerate_u_udirect dtb_u_u1535) dtb_u_u1536) dtb_u_u1537) dtb_u_u1538) dtb_u_u1544) ((v_unitOwnersOfModules dtb_u_u1562) B_dData_dList.C_List_Nil)) (B_dData_dPair.v_firstOf dtb_u_u1560)) dtb_u_u1568) dtb_u_u1546) B_dData_dList.C_List_Nil) dtb_u_u1551) in (let dtb_u_u1578 = (match dtb_u_u1576 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1580) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1580))
  | Base_dDiag.C_Check_OkC (dtb_u_u1581) -> (let dtb_u_u1582 = ((B_dData_dList.v_append dtb_u_u1561) (Elab_dTypes.v_dtProgWarnings dtb_u_u1568)) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1581; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = dtb_u_u1568; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1560); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1560); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1582 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1578))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1548 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) _u_ueffTok -> (let dtb_u_u1554 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (match dtb_u_u1554 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1555) -> (let dtb_u_u1557 = (Base_dDiag.C_Check_ErrC (dtb_u_u1555)) in dtb_u_u1557)
  | Base_dDiag.C_Check_OkC (dtb_u_u1559) -> (let dtb_u_u1560 = (B_dData_dPair.v_secondOf dtb_u_u1559) in (let dtb_u_u1561 = (B_dData_dPair.v_firstOf dtb_u_u1559) in (let dtb_u_u1562 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf dtb_u_u1560)) in (let dtb_u_u1563 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1562)) (B_dData_dPair.v_firstOf dtb_u_u1560)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1563) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1564) -> (let dtb_u_u1566 = (Base_dDiag.C_Check_ErrC (dtb_u_u1564)) in dtb_u_u1566)
  | Base_dDiag.C_Check_OkC (dtb_u_u1568) -> (let dtb_u_u1576 = (((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) ((v_unitOwnersOfModules dtb_u_u1562) B_dData_dList.C_List_Nil)) (B_dData_dPair.v_firstOf dtb_u_u1560)) dtb_u_u1568) printResult) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u1578 = (match dtb_u_u1576 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1580) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1580))
  | Base_dDiag.C_Check_OkC (dtb_u_u1581) -> (let dtb_u_u1582 = ((B_dData_dList.v_append dtb_u_u1561) (Elab_dTypes.v_dtProgWarnings dtb_u_u1568)) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1581; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = dtb_u_u1568; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1560); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1560); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1582 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1578))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1578 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarnsPair = (fun (f : (Loader_dModules.t_Module B_dData_dList.t_List) -> (Elab_dTypes.t_DtDef B_dData_dList.t_List) -> Base_dDiag.t_Diagnostic B_dData_dList.t_List) (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (let checked = (B_dData_dPair.v_secondOf p) in (let warns = ((B_dData_dList.v_append (B_dData_dPair.v_firstOf p)) ((f (checked).f_CheckedPackage_checkedModules) (Elab_dTypes.v_dtProgDefs (checked).f_CheckedPackage_checkedProgram))) in { B_dData_dPair.f_Pair_first = warns; B_dData_dPair.f_Pair_second = { checked with f_CheckedPackage_checkedWarnings = warns } })))

# 1262 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetIncrementalParts = (fun (dtb_u_u1587 : string) (dtb_u_u1588 : string) (dtb_u_u1589 : string) (dtb_u_u1594 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1595 : t_CheckTarget) (dtb_u_u1596 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1597 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1602 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1605 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1587) dtb_u_u1588) dtb_u_u1589) dtb_u_u1594) dtb_u_u1595) dtb_u_u1596) dtb_u_u1597) dtb_u_u1602) in (let dtb_u_u1607 = (match dtb_u_u1605 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1609) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1609))
  | Base_dDiag.C_Check_OkC (dtb_u_u1610) -> (match ((((v_dtIncrementalChecked dtb_u_u1594) dtb_u_u1610) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1594)) (B_dData_dPair.v_secondOf dtb_u_u1610)) dtb_u_u1596)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1594)) (B_dData_dPair.v_secondOf dtb_u_u1610)) dtb_u_u1597)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1611) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1611))
  | Base_dDiag.C_Check_OkC (dtb_u_u1612) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ((v_unusedWarnsOfTarget dtb_u_u1594) dtb_u_u1595)) { B_dData_dPair.f_Pair_first = (dtb_u_u1612).f_CheckedPackage_checkedWarnings; B_dData_dPair.f_Pair_second = dtb_u_u1612 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1607))))))

# 1262 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetIncrementalParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1605 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) target) depIfaces) cleanIfaces) _u_ueffTok) in (let dtb_u_u1607 = (match dtb_u_u1605 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1609) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1609))
  | Base_dDiag.C_Check_OkC (dtb_u_u1610) -> (match ((((v_dtIncrementalChecked ctx) dtb_u_u1610) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1610)) depIfaces)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1610)) cleanIfaces)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1611) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1611))
  | Base_dDiag.C_Check_OkC (dtb_u_u1612) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ((v_unusedWarnsOfTarget ctx) target)) { B_dData_dPair.f_Pair_first = (dtb_u_u1612).f_CheckedPackage_checkedWarnings; B_dData_dPair.f_Pair_second = dtb_u_u1612 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1607)))

# 1585 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarns = (fun (f : (Loader_dModules.t_Module B_dData_dList.t_List) -> (Elab_dTypes.t_DtDef B_dData_dList.t_List) -> Base_dDiag.t_Diagnostic B_dData_dList.t_List) (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> ((Base_dCommon.v_bind r) (fun (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair f) p))))))

# 1592 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering = (fun (dtb_u_u1616 : string) (dtb_u_u1617 : string) (dtb_u_u1618 : string) (dtb_u_u1623 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1624 : string) -> (Obj.repr ((fun (dtb_u_u1629 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1632 = ((((((v_dtLoad_u_udirect dtb_u_u1616) dtb_u_u1617) dtb_u_u1618) dtb_u_u1623) dtb_u_u1624) dtb_u_u1629) in (let dtb_u_u1634 = (match dtb_u_u1632 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1636) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1636))
  | Base_dDiag.C_Check_OkC (dtb_u_u1637) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dPair.v_firstOf dtb_u_u1637))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1634))))))

# 1592 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1632 = ((((((v_dtLoad_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u1634 = (match dtb_u_u1632 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1636) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1636))
  | Base_dDiag.C_Check_OkC (dtb_u_u1637) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dPair.v_firstOf dtb_u_u1637))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1634)))

# 1603 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering = (fun (dtb_u_u1638 : string) (dtb_u_u1639 : string) (dtb_u_u1640 : string) (dtb_u_u1645 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1646 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1651 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1654 = ((((((v_dtLoadParts_u_udirect dtb_u_u1638) dtb_u_u1639) dtb_u_u1640) dtb_u_u1645) (C_CheckTarget_TargetModules (dtb_u_u1646))) dtb_u_u1651) in (let dtb_u_u1656 = (match dtb_u_u1654 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1658) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1658))
  | Base_dDiag.C_Check_OkC (dtb_u_u1659) -> (Elab_dDriver.v_elabProgramErrors (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u1659)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1656))))))

# 1603 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1654 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetModules (names))) _u_ueffTok) in (let dtb_u_u1656 = (match dtb_u_u1654 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1658) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1658))
  | Base_dDiag.C_Check_OkC (dtb_u_u1659) -> (Elab_dDriver.v_elabProgramErrors (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u1659)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1656)))

# 1615 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkDtProgramOf = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.lower") (fun (_u : int) -> (((Lowering_dProgram.v_lowerProgramOf datas) defs) globals)))) (fun (programIr : Vuna_dIr_dModel.t_IrProgram) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.gen") (fun (_u : int) -> ((Vuna_dTarget_dOcaml_dAssembly.v_checkUnitParts (Vuna_dIr_dModel.v_irProgSharedOf programIr)) (Vuna_dIr_dModel.v_irProgUnitOf programIr))))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC (0)))))))

# 148 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkDeclsWithWarns = (fun (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "decls-ready") else 0) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (_u : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (_u : int) -> decls))))) with
  | Base_dDiag.C_Check_ErrC (dtb__443) -> (Base_dDiag.C_Check_ErrC (dtb__443))
  | Base_dDiag.C_Check_OkC (dtb__444) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb__444)) (Elab_dTypes.v_dtProgDefs dtb__444)) (Elab_dTypes.v_dtProgGlobals dtb__444)) with
  | Base_dDiag.C_Check_ErrC (dtb__445) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb__445)))
  | Base_dDiag.C_Check_OkC (dtb__446) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append loaderWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings dtb__444)) (Driver_dDt_dWarn.v_warnUnusedDefsIn (Elab_dTypes.v_dtProgDefs dtb__444)))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 175 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPartsWithProgram = (fun (dtb_u_u1680 : string) (dtb_u_u1681 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u1686 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1687 = Obj.obj (dtb_u_u1681) in (let dtb_u_u1689 = (dtb_u_u1687 dtb_u_u1686) in (let dtb_u_u1691 = (match dtb_u_u1689 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1693) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1693))
  | Base_dDiag.C_Check_OkC (dtb_u_u1694) -> (let dtb_u_u1695 = (B_dData_dPair.v_secondOf dtb_u_u1694) in (let dtb_u_u1696 = (B_dData_dPair.v_firstOf dtb_u_u1694) in (let dtb_u_u1697 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u1695)) (B_dData_dPair.v_firstOf dtb_u_u1695)) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u1698 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u1699 : int) -> dtb_u_u1697))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1700) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1700))
  | Base_dDiag.C_Check_OkC (dtb_u_u1701) -> (let dtb_u_u1702 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u1703 = ((B_dData_dList.v_append dtb_u_u1696) (Elab_dTypes.v_dtProgWarnings dtb_u_u1701)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u1704 : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u1701)) (Elab_dTypes.v_dtProgDefs dtb_u_u1701)) (Elab_dTypes.v_dtProgGlobals dtb_u_u1701)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1705) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u1705)))
  | Base_dDiag.C_Check_OkC (dtb_u_u1706) -> (let dtb_u_u1707 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1703; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = dtb_u_u1701; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1695); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1695); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1703 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1691)))))))

# 175 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPartsWithProgram_u_udirect = (fun (pkg : string) (loaded : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u1687 = Obj.obj (loaded) in (let dtb_u_u1689 = (dtb_u_u1687 _u_ueffTok) in (let dtb_u_u1691 = (match dtb_u_u1689 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1693) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1693))
  | Base_dDiag.C_Check_OkC (dtb_u_u1694) -> (let dtb_u_u1695 = (B_dData_dPair.v_secondOf dtb_u_u1694) in (let dtb_u_u1696 = (B_dData_dPair.v_firstOf dtb_u_u1694) in (let dtb_u_u1697 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u1695)) (B_dData_dPair.v_firstOf dtb_u_u1695)) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u1698 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u1699 : int) -> dtb_u_u1697))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1700) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1700))
  | Base_dDiag.C_Check_OkC (dtb_u_u1701) -> (let dtb_u_u1702 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u1703 = ((B_dData_dList.v_append dtb_u_u1696) (Elab_dTypes.v_dtProgWarnings dtb_u_u1701)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u1704 : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u1701)) (Elab_dTypes.v_dtProgDefs dtb_u_u1701)) (Elab_dTypes.v_dtProgGlobals dtb_u_u1701)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1705) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u1705)))
  | Base_dDiag.C_Check_OkC (dtb_u_u1706) -> (let dtb_u_u1707 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1703; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = dtb_u_u1701; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1695); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1695); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1703 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1691))))

# 169 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetParts = (fun (dtb_u_u1708 : string) (dtb_u_u1709 : string) (dtb_u_u1710 : string) (dtb_u_u1715 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1716 : t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u1721 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1724 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1715)) (((((v_dtLoadParts dtb_u_u1708) dtb_u_u1709) dtb_u_u1710) dtb_u_u1715) dtb_u_u1716)) dtb_u_u1721) in (let dtb_u_u1726 = ((v_addUnusedWarns ((v_unusedWarnsOfTarget dtb_u_u1715) dtb_u_u1716)) dtb_u_u1724) in dtb_u_u1726))))))

# 169 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) _u_ueffTok -> (let dtb_u_u1724 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (((((v_dtLoadParts nFs) nEnv) nProcess) ctx) target)) _u_ueffTok) in (let dtb_u_u1726 = ((v_addUnusedWarns ((v_unusedWarnsOfTarget ctx) target)) dtb_u_u1724) in dtb_u_u1726)))

# 252 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck = (fun (dtb_u_u1728 : string) (dtb_u_u1729 : string) (dtb_u_u1730 : string) (dtb_u_u1735 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1736 : string) -> (Obj.repr ((fun (dtb_u_u1741 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1744 = ((((((v_dtLoadParts_u_udirect dtb_u_u1728) dtb_u_u1729) dtb_u_u1730) dtb_u_u1735) (C_CheckTarget_TargetEntry (dtb_u_u1736))) dtb_u_u1741) in (let dtb_u_u1746 = (match dtb_u_u1744 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1748) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1748))
  | Base_dDiag.C_Check_OkC (dtb_u_u1749) -> (let dtb_u_u1750 = (B_dData_dPair.v_secondOf dtb_u_u1749) in (let dtb_u_u1751 = (B_dData_dPair.v_secondOf dtb_u_u1750) in (let dtb_u_u1752 = ((v_sealOpaqueDecls dtb_u_u1751) (B_dData_dPair.v_firstOf dtb_u_u1750)) in ((v_checkDeclsWithWarns (B_dData_dPair.v_firstOf dtb_u_u1749)) dtb_u_u1752))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1746))))))

# 252 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1744 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u1746 = (match dtb_u_u1744 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1748) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1748))
  | Base_dDiag.C_Check_OkC (dtb_u_u1749) -> (let dtb_u_u1750 = (B_dData_dPair.v_secondOf dtb_u_u1749) in (let dtb_u_u1751 = (B_dData_dPair.v_secondOf dtb_u_u1750) in (let dtb_u_u1752 = ((v_sealOpaqueDecls dtb_u_u1751) (B_dData_dPair.v_firstOf dtb_u_u1750)) in ((v_checkDeclsWithWarns (B_dData_dPair.v_firstOf dtb_u_u1749)) dtb_u_u1752))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1746)))

# 885 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckOursParts = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let parts = (B_dData_dPair.v_secondOf resolved) in (let loaderWarns = (B_dData_dPair.v_firstOf resolved) in (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf parts)) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) ours)) (B_dData_dPair.v_firstOf parts)) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_miRecordsOf) ifaces) in (let preparedAux = ((B_dData_dList.v_concatMap Driver_dIface.v_miPreparedOf) ifaces) in (let start = (Driver_dDt_dElabStart.v_depStartOf deps) in ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (B_dData_dPair.v_firstOf start)) (B_dData_dPair.v_secondOf start)) termRecords) preparedAux) decls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas prog)) in ((Base_dCommon.v_bind (((v_checkDtProgramOf allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = warns; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = prog; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = warns } }))))))))))))))))))

# 399 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces = (fun (dtb_u_u1771 : string) (dtb_u_u1772 : string) (dtb_u_u1773 : string) (dtb_u_u1778 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1779 : string) (dtb_u_u1780 : string) (dtb_u_u1781 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let dtb_u_u1782 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1781)))) else 0) in (Obj.repr ((fun (dtb_u_u1787 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1790 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1771) dtb_u_u1778) dtb_u_u1779) dtb_u_u1780) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1781)) dtb_u_u1787) in (match dtb_u_u1790 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1791) -> (let dtb_u_u1793 = (Base_dDiag.C_Check_ErrC (dtb_u_u1791)) in dtb_u_u1793)
  | Base_dDiag.C_Check_OkC (dtb_u_u1795) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1778)) dtb_u_u1795) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1796; B_dData_dPair.f_Pair_second = dtb_u_u1797 } -> (let dtb_u_u1798 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1778)) dtb_u_u1797) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1781)) in (let dtb_u_u1799 = (if ((B_dData_dList.v_length dtb_u_u1798) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1798))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1798) = 0) then (let dtb_u_u1801 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1778)) ((v_preloadKeepOf dtb_u_u1781) dtb_u_u1797)) dtb_u_u1796) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1803) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1803))
  | Base_dDiag.C_Check_OkC (dtb_u_u1804) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1778)) (B_dData_dPair.v_secondOf dtb_u_u1804)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1781))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1805) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1805))
  | Base_dDiag.C_Check_OkC (dtb_u_u1806) -> (match ((((v_dtCheckOursParts dtb_u_u1778) dtb_u_u1804) dtb_u_u1806) dtb_u_u1781) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1807) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1807))
  | Base_dDiag.C_Check_OkC (dtb_u_u1808) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1808)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1801) else ((Obj.magic ((((((v_dtCheckSource dtb_u_u1771) dtb_u_u1772) dtb_u_u1773) dtb_u_u1778) dtb_u_u1779) dtb_u_u1780)) dtb_u_u1787))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 399 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1782 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u1790 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u1790 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1791) -> (let dtb_u_u1793 = (Base_dDiag.C_Check_ErrC (dtb_u_u1791)) in dtb_u_u1793)
  | Base_dDiag.C_Check_OkC (dtb_u_u1795) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1795) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1796; B_dData_dPair.f_Pair_second = dtb_u_u1797 } -> (let dtb_u_u1798 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1797) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) ifaces)) in (let dtb_u_u1799 = (if ((B_dData_dList.v_length dtb_u_u1798) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1798))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1798) = 0) then (let dtb_u_u1801 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1797)) dtb_u_u1796) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1803) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1803))
  | Base_dDiag.C_Check_OkC (dtb_u_u1804) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1804)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1805) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1805))
  | Base_dDiag.C_Check_OkC (dtb_u_u1806) -> (match ((((v_dtCheckOursParts ctx) dtb_u_u1804) dtb_u_u1806) ifaces) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1807) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1807))
  | Base_dDiag.C_Check_OkC (dtb_u_u1808) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1808)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1801) else ((Obj.magic ((((((v_dtCheckSource nFs) nEnv) nProcess) ctx) label) source)) _u_ueffTok))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1251 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceChecked = (fun (dtb_u_u1809 : string) (dtb_u_u1810 : string) (dtb_u_u1811 : string) (dtb_u_u1816 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1817 : string) (dtb_u_u1818 : string) -> (Obj.repr ((fun (dtb_u_u1823 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1826 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u1809) dtb_u_u1816) dtb_u_u1817) dtb_u_u1818) dtb_u_u1823) in (match dtb_u_u1826 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1827) -> (let dtb_u_u1829 = (Base_dDiag.C_Check_ErrC (dtb_u_u1827)) in dtb_u_u1829)
  | Base_dDiag.C_Check_OkC (dtb_u_u1831) -> (let dtb_u_u1839 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1823) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1816)) (let dtb_u_u1841 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1816)) dtb_u_u1831) in (Obj.repr ((fun (dtb_u_u1842 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1841)))))) dtb_u_u1823))
  | _ -> failwith "DT: impossible branch"
))))))

# 1251 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceChecked_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1826 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (match dtb_u_u1826 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1827) -> (let dtb_u_u1829 = (Base_dDiag.C_Check_ErrC (dtb_u_u1827)) in dtb_u_u1829)
  | Base_dDiag.C_Check_OkC (dtb_u_u1831) -> (let dtb_u_u1839 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (let dtb_u_u1841 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u1831) in (Obj.repr ((fun (dtb_u_u1842 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1841)))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))

# 290 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckModuleFile = (fun (dtb_u_u1843 : string) (dtb_u_u1844 : string) (dtb_u_u1845 : string) (dtb_u_u1850 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1851 : string) -> (Obj.repr ((fun (dtb_u_u1856 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1859 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1843) dtb_u_u1851) dtb_u_u1856) in (let dtb_u_u1867 = (((((((v_dtCheckSourceChecked_u_udirect dtb_u_u1843) dtb_u_u1844) dtb_u_u1845) dtb_u_u1850) dtb_u_u1851) dtb_u_u1859) dtb_u_u1856) in (let dtb_u_u1869 = (match dtb_u_u1867 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1871) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1871))
  | Base_dDiag.C_Check_OkC (dtb_u_u1872) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1872)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1869)))))))

# 290 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckModuleFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (let dtb_u_u1859 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u1867 = (((((((v_dtCheckSourceChecked_u_udirect nFs) nEnv) nProcess) ctx) path) dtb_u_u1859) _u_ueffTok) in (let dtb_u_u1869 = (match dtb_u_u1867 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1871) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1871))
  | Base_dDiag.C_Check_OkC (dtb_u_u1872) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1872)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1869))))

# 1472 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetWithIfacesParts = (fun (dtb_u_u1873 : string) (dtb_u_u1874 : string) (dtb_u_u1875 : string) (dtb_u_u1880 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1881 : t_CheckTarget) (dtb_u_u1882 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1887 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1890 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect dtb_u_u1873) dtb_u_u1874) dtb_u_u1875) dtb_u_u1880) dtb_u_u1881) dtb_u_u1882) dtb_u_u1887) in (let dtb_u_u1892 = (match dtb_u_u1890 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1894) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1894))
  | Base_dDiag.C_Check_OkC (dtb_u_u1895) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1880)) (B_dData_dPair.v_secondOf dtb_u_u1895)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1882))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1896) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1896))
  | Base_dDiag.C_Check_OkC (dtb_u_u1897) -> ((Base_dCommon.v_bind ((((v_dtCheckOursParts dtb_u_u1880) dtb_u_u1895) dtb_u_u1897) dtb_u_u1882)) (fun (dtb_u_u1898 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ((v_unusedWarnsOfTarget dtb_u_u1880) dtb_u_u1881)) dtb_u_u1898)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1892))))))

# 1472 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetWithIfacesParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1890 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) target) ifaces) _u_ueffTok) in (let dtb_u_u1892 = (match dtb_u_u1890 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1894) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1894))
  | Base_dDiag.C_Check_OkC (dtb_u_u1895) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1895)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1896) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1896))
  | Base_dDiag.C_Check_OkC (dtb_u_u1897) -> ((Base_dCommon.v_bind ((((v_dtCheckOursParts ctx) dtb_u_u1895) dtb_u_u1897) ifaces)) (fun (dtb_u_u1898 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ((v_unusedWarnsOfTarget ctx) target)) dtb_u_u1898)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1892)))

# 68 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedProgram = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__491; f_CheckedPackage_checkedModules = dtb__492; f_CheckedPackage_checkedEntryDecls = dtb__493; f_CheckedPackage_checkedInherited = dtb__494; f_CheckedPackage_checkedWarnings = dtb__495 } -> dtb__491
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedModules = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__496; f_CheckedPackage_checkedModules = dtb__497; f_CheckedPackage_checkedEntryDecls = dtb__498; f_CheckedPackage_checkedInherited = dtb__499; f_CheckedPackage_checkedWarnings = dtb__500 } -> dtb__497
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedEntryDecls = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__501; f_CheckedPackage_checkedModules = dtb__502; f_CheckedPackage_checkedEntryDecls = dtb__503; f_CheckedPackage_checkedInherited = dtb__504; f_CheckedPackage_checkedWarnings = dtb__505 } -> dtb__503
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedInherited = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__506; f_CheckedPackage_checkedModules = dtb__507; f_CheckedPackage_checkedEntryDecls = dtb__508; f_CheckedPackage_checkedInherited = dtb__509; f_CheckedPackage_checkedWarnings = dtb__510 } -> dtb__509
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedWarnings = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__511; f_CheckedPackage_checkedModules = dtb__512; f_CheckedPackage_checkedEntryDecls = dtb__513; f_CheckedPackage_checkedInherited = dtb__514; f_CheckedPackage_checkedWarnings = dtb__515 } -> dtb__515
  | _ -> failwith "DT: impossible branch"
))

# 568 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaId = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__516; f_GenMeta_genMetaName = dtb__517; f_GenMeta_genMetaKind = dtb__518 } -> dtb__516
  | _ -> failwith "DT: impossible branch"
))

# 569 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaName = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__519; f_GenMeta_genMetaName = dtb__520; f_GenMeta_genMetaKind = dtb__521 } -> dtb__520
  | _ -> failwith "DT: impossible branch"
))

# 570 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaKind = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__522; f_GenMeta_genMetaName = dtb__523; f_GenMeta_genMetaKind = dtb__524 } -> dtb__524
  | _ -> failwith "DT: impossible branch"
))

# 965 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheKey = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__525; f_AuxCache_auxCacheDecls = dtb__526; f_AuxCache_auxCacheStart = dtb__527; f_AuxCache_auxCacheDepCps = dtb__528; f_AuxCache_auxCacheCleanCps = dtb__529 } -> dtb__525
  | _ -> failwith "DT: impossible branch"
))

# 966 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheDecls = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__530; f_AuxCache_auxCacheDecls = dtb__531; f_AuxCache_auxCacheStart = dtb__532; f_AuxCache_auxCacheDepCps = dtb__533; f_AuxCache_auxCacheCleanCps = dtb__534 } -> dtb__531
  | _ -> failwith "DT: impossible branch"
))

# 967 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheStart = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__535; f_AuxCache_auxCacheDecls = dtb__536; f_AuxCache_auxCacheStart = dtb__537; f_AuxCache_auxCacheDepCps = dtb__538; f_AuxCache_auxCacheCleanCps = dtb__539 } -> dtb__537
  | _ -> failwith "DT: impossible branch"
))

# 968 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheDepCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__540; f_AuxCache_auxCacheDecls = dtb__541; f_AuxCache_auxCacheStart = dtb__542; f_AuxCache_auxCacheDepCps = dtb__543; f_AuxCache_auxCacheCleanCps = dtb__544 } -> dtb__543
  | _ -> failwith "DT: impossible branch"
))

# 969 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheCleanCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__545; f_AuxCache_auxCacheDecls = dtb__546; f_AuxCache_auxCacheStart = dtb__547; f_AuxCache_auxCacheDepCps = dtb__548; f_AuxCache_auxCacheCleanCps = dtb__549 } -> dtb__549
  | _ -> failwith "DT: impossible branch"
))

# 1002 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartEc = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__550; f_DtIncrSetup_dsStartGlobals = dtb__551; f_DtIncrSetup_dsTermRecords = dtb__552; f_DtIncrSetup_dsPrepared = dtb__553; f_DtIncrSetup_dsDecls = dtb__554; f_DtIncrSetup_dsWarns = dtb__555; f_DtIncrSetup_dsDepCps = dtb__556; f_DtIncrSetup_dsCleanCps = dtb__557; f_DtIncrSetup_dsNext = dtb__558 } -> dtb__550
  | _ -> failwith "DT: impossible branch"
))

# 1003 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartGlobals = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__559; f_DtIncrSetup_dsStartGlobals = dtb__560; f_DtIncrSetup_dsTermRecords = dtb__561; f_DtIncrSetup_dsPrepared = dtb__562; f_DtIncrSetup_dsDecls = dtb__563; f_DtIncrSetup_dsWarns = dtb__564; f_DtIncrSetup_dsDepCps = dtb__565; f_DtIncrSetup_dsCleanCps = dtb__566; f_DtIncrSetup_dsNext = dtb__567 } -> dtb__560
  | _ -> failwith "DT: impossible branch"
))

# 1004 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsTermRecords = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__568; f_DtIncrSetup_dsStartGlobals = dtb__569; f_DtIncrSetup_dsTermRecords = dtb__570; f_DtIncrSetup_dsPrepared = dtb__571; f_DtIncrSetup_dsDecls = dtb__572; f_DtIncrSetup_dsWarns = dtb__573; f_DtIncrSetup_dsDepCps = dtb__574; f_DtIncrSetup_dsCleanCps = dtb__575; f_DtIncrSetup_dsNext = dtb__576 } -> dtb__570
  | _ -> failwith "DT: impossible branch"
))

# 1005 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsPrepared = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__577; f_DtIncrSetup_dsStartGlobals = dtb__578; f_DtIncrSetup_dsTermRecords = dtb__579; f_DtIncrSetup_dsPrepared = dtb__580; f_DtIncrSetup_dsDecls = dtb__581; f_DtIncrSetup_dsWarns = dtb__582; f_DtIncrSetup_dsDepCps = dtb__583; f_DtIncrSetup_dsCleanCps = dtb__584; f_DtIncrSetup_dsNext = dtb__585 } -> dtb__580
  | _ -> failwith "DT: impossible branch"
))

# 1006 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDecls = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__586; f_DtIncrSetup_dsStartGlobals = dtb__587; f_DtIncrSetup_dsTermRecords = dtb__588; f_DtIncrSetup_dsPrepared = dtb__589; f_DtIncrSetup_dsDecls = dtb__590; f_DtIncrSetup_dsWarns = dtb__591; f_DtIncrSetup_dsDepCps = dtb__592; f_DtIncrSetup_dsCleanCps = dtb__593; f_DtIncrSetup_dsNext = dtb__594 } -> dtb__590
  | _ -> failwith "DT: impossible branch"
))

# 1007 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsWarns = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__595; f_DtIncrSetup_dsStartGlobals = dtb__596; f_DtIncrSetup_dsTermRecords = dtb__597; f_DtIncrSetup_dsPrepared = dtb__598; f_DtIncrSetup_dsDecls = dtb__599; f_DtIncrSetup_dsWarns = dtb__600; f_DtIncrSetup_dsDepCps = dtb__601; f_DtIncrSetup_dsCleanCps = dtb__602; f_DtIncrSetup_dsNext = dtb__603 } -> dtb__600
  | _ -> failwith "DT: impossible branch"
))

# 1008 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDepCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__604; f_DtIncrSetup_dsStartGlobals = dtb__605; f_DtIncrSetup_dsTermRecords = dtb__606; f_DtIncrSetup_dsPrepared = dtb__607; f_DtIncrSetup_dsDecls = dtb__608; f_DtIncrSetup_dsWarns = dtb__609; f_DtIncrSetup_dsDepCps = dtb__610; f_DtIncrSetup_dsCleanCps = dtb__611; f_DtIncrSetup_dsNext = dtb__612 } -> dtb__610
  | _ -> failwith "DT: impossible branch"
))

# 1009 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsCleanCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__613; f_DtIncrSetup_dsStartGlobals = dtb__614; f_DtIncrSetup_dsTermRecords = dtb__615; f_DtIncrSetup_dsPrepared = dtb__616; f_DtIncrSetup_dsDecls = dtb__617; f_DtIncrSetup_dsWarns = dtb__618; f_DtIncrSetup_dsDepCps = dtb__619; f_DtIncrSetup_dsCleanCps = dtb__620; f_DtIncrSetup_dsNext = dtb__621 } -> dtb__620
  | _ -> failwith "DT: impossible branch"
))

# 1010 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsNext = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__622; f_DtIncrSetup_dsStartGlobals = dtb__623; f_DtIncrSetup_dsTermRecords = dtb__624; f_DtIncrSetup_dsPrepared = dtb__625; f_DtIncrSetup_dsDecls = dtb__626; f_DtIncrSetup_dsWarns = dtb__627; f_DtIncrSetup_dsDepCps = dtb__628; f_DtIncrSetup_dsCleanCps = dtb__629; f_DtIncrSetup_dsNext = dtb__630 } -> dtb__630
  | _ -> failwith "DT: impossible branch"
))

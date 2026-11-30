open Vuna_runtime
type t_CheckedPackage = { f_CheckedPackage_checkedProgram : Elab_dTypes.t_DtProgram; f_CheckedPackage_checkedModules : Loader_dModules.t_Module B_dData_dList.t_List; f_CheckedPackage_checkedEntryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_CheckedPackage_checkedInherited : string B_dData_dList.t_List; f_CheckedPackage_checkedWarnings : Base_dDiag.t_Diagnostic B_dData_dList.t_List }
and t_GenMeta = { f_GenMeta_genMetaId : int; f_GenMeta_genMetaName : string; f_GenMeta_genMetaKind : Core_dTerm.t_Term }
and t_AuxCache = { f_AuxCache_auxCacheKey : string; f_AuxCache_auxCacheDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_AuxCache_auxCacheStart : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair; f_AuxCache_auxCacheDepCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_AuxCache_auxCacheCleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List }
and t_DtIncrSetup = { f_DtIncrSetup_dsStartEc : Elab_dTypes.t_Ec; f_DtIncrSetup_dsStartGlobals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List; f_DtIncrSetup_dsTermAux : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsTermRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List; f_DtIncrSetup_dsPrepared : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List; f_DtIncrSetup_dsDepCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_DtIncrSetup_dsCleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_DtIncrSetup_dsNext : t_AuxCache B_dData_dMaybe.t_Maybe }

# 79 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtProjectDecls = (fun (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) -> ((Loader_dModules.v_moduleTopoDecls (B_dData_dPair.v_firstOf parts)) (B_dData_dPair.v_secondOf parts)))

# 83 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoad = (fun (dtb_u_u2 : string) (dtb_u_u3 : string) (dtb_u_u4 : string) (dtb_u_u9 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u10 : string) -> (let dtb_u_u11 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-start") else 0) in (Obj.repr ((fun (dtb_u_u16 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u19 = ((((Loader_dFlatten.v_loadProject_u_udirect dtb_u_u2) dtb_u_u9) dtb_u_u10) dtb_u_u16) in (let dtb_u_u21 = (match dtb_u_u19 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u23) -> (Base_dDiag.C_Check_ErrC (dtb_u_u23))
  | Base_dDiag.C_Check_OkC (dtb_u_u24) -> (let dtb_u_u25 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-modules-done") else 0) in (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u9)) dtb_u_u24) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u26) -> (Base_dDiag.C_Check_ErrC (dtb_u_u26))
  | Base_dDiag.C_Check_OkC (dtb_u_u27) -> (let dtb_u_u28 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "resolve-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u27)); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_firstOf dtb_u_u27) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u21)))))))

# 83 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoad_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u11 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-start") else 0) in (let dtb_u_u19 = ((((Loader_dFlatten.v_loadProject_u_udirect nFs) ctx) entry) _u_ueffTok) in (let dtb_u_u21 = (match dtb_u_u19 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u23) -> (Base_dDiag.C_Check_ErrC (dtb_u_u23))
  | Base_dDiag.C_Check_OkC (dtb_u_u24) -> (let dtb_u_u25 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-modules-done") else 0) in (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u24) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u26) -> (Base_dDiag.C_Check_ErrC (dtb_u_u26))
  | Base_dDiag.C_Check_OkC (dtb_u_u27) -> (let dtb_u_u28 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "resolve-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u27)); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_firstOf dtb_u_u27) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u21))))

# 108 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadPartsForCheck = (fun (dtb_u_u29 : string) (dtb_u_u30 : string) (dtb_u_u31 : string) (dtb_u_u36 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u37 : string) -> (Obj.repr ((fun (dtb_u_u42 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u45 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u42) in (let dtb_u_u53 = ((((Loader_dFlatten.v_loadProject_u_udirect dtb_u_u29) dtb_u_u36) dtb_u_u37) dtb_u_u42) in (match dtb_u_u53 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u54) -> (let dtb_u_u56 = (Base_dDiag.C_Check_ErrC (dtb_u_u54)) in dtb_u_u56)
  | Base_dDiag.C_Check_OkC (dtb_u_u58) -> (let dtb_u_u66 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u42) in (let dtb_u_u68 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u36)) dtb_u_u58) in dtb_u_u68))
  | _ -> failwith "DT: impossible branch"
)))))))

# 108 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadPartsForCheck_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u45 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u53 = ((((Loader_dFlatten.v_loadProject_u_udirect nFs) ctx) entry) _u_ueffTok) in (match dtb_u_u53 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u54) -> (let dtb_u_u56 = (Base_dDiag.C_Check_ErrC (dtb_u_u54)) in dtb_u_u56)
  | Base_dDiag.C_Check_OkC (dtb_u_u58) -> (let dtb_u_u66 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u68 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u58) in dtb_u_u68))
  | _ -> failwith "DT: impossible branch"
))))

# 120 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadModulesParts = (fun (dtb_u_u70 : string) (dtb_u_u71 : string) (dtb_u_u72 : string) (dtb_u_u77 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u78 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u83 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u86 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u83) in (let dtb_u_u94 = ((((Loader_dFlatten.v_loadProjectModules_u_udirect dtb_u_u70) dtb_u_u77) dtb_u_u78) dtb_u_u83) in (match dtb_u_u94 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u95) -> (let dtb_u_u97 = (Base_dDiag.C_Check_ErrC (dtb_u_u95)) in dtb_u_u97)
  | Base_dDiag.C_Check_OkC (dtb_u_u99) -> (let dtb_u_u107 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u83) in (let dtb_u_u109 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u77)) dtb_u_u99) in dtb_u_u109))
  | _ -> failwith "DT: impossible branch"
)))))))

# 120 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadModulesParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u86 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u94 = ((((Loader_dFlatten.v_loadProjectModules_u_udirect nFs) ctx) names) _u_ueffTok) in (match dtb_u_u94 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u95) -> (let dtb_u_u97 = (Base_dDiag.C_Check_ErrC (dtb_u_u95)) in dtb_u_u97)
  | Base_dDiag.C_Check_OkC (dtb_u_u99) -> (let dtb_u_u107 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u109 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u99) in dtb_u_u109))
  | _ -> failwith "DT: impossible branch"
))))

# 230 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealSpan = { Base_dSource.f_Span_spanFile = "<seal>"; Base_dSource.f_Span_spanStartLine = 1; Base_dSource.f_Span_spanStartCol = 1; Base_dSource.f_Span_spanEndLine = 1; Base_dSource.f_Span_spanEndCol = 1; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }

# 233 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_opaqueSigType = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__22, dtb__23) -> (match dtb__22 with
  | Frontend_dAst.C_Decl_DSig (dtb__24, dtb__25, dtb__26, dtb__27) -> (if (dtb__24 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__26)) else ((v_opaqueSigType mc0) dtb__23))
  | _ -> ((v_opaqueSigType mc0) dtb__23)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 221 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealDeclOf = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (name : string) -> (let ty = (match ((v_opaqueSigType name) decls) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__28) -> dtb__28
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar ("Type", (Frontend_dAst.v_detachedNodeRef v_sealSpan)))
  | _ -> failwith "DT: impossible branch"
) in (Frontend_dAst.C_Decl_DAxiom (("vuna_seal_" ^ name), ty, (Frontend_dAst.v_detachedNodeRef v_sealSpan)))))

# 210 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_sealAbstractAfter = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__29, dtb__30) -> (match dtb__29 with
  | Frontend_dAst.C_Decl_DFun (dtb__31, dtb__32, dtb__33, dtb__34) -> (if ((B_dData_dList.v_memName dtb__31) mc1) then (B_dData_dList.C_List__x58__x58_ (dtb__29, (B_dData_dList.C_List__x58__x58_ (((v_sealDeclOf (B_dData_dList.C_List__x58__x58_ (dtb__29, dtb__30))) dtb__31), ((v_sealAbstractAfter dtb__30) mc1))))) else (B_dData_dList.C_List__x58__x58_ (dtb__29, ((v_sealAbstractAfter dtb__30) mc1))))
  | _ -> (B_dData_dList.C_List__x58__x58_ (dtb__29, ((v_sealAbstractAfter dtb__30) mc1)))
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 200 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealModule = (fun (m : Loader_dModules.t_Module) -> (let decls = (Loader_dModules.v_moduleDeclsOf m) in (let names = (Loader_dModules.v_moduleOpaqueOf m) in (let abstracts = ((B_dData_dList.v_map Loader_dFlatten.v_opaqueBaseName) ((B_dData_dList.v_filter Loader_dFlatten.v_isAbstractOpaqueName) names)) in (let opaques = ((B_dData_dList.v_map Loader_dFlatten.v_opaqueBaseName) ((B_dData_dList.v_filter (fun (n : string) -> (B_dData_dBool.v_not (Loader_dFlatten.v_isAbstractOpaqueName n)))) names)) in (let body = ((v_sealAbstractAfter decls) abstracts) in ((B_dData_dList.v_append body) ((B_dData_dList.v_map (v_sealDeclOf decls)) opaques))))))))

# 196 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealOpaqueDecls = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) (Loader_dModules.v_moduleTopoOrder modules))) entryDecls))

# 269 "Vuna/Compiler/Driver/Dt.vuna"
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

# 262 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFileHasModuleHeader = (fun (dtb_u_u153 : string) (dtb_u_u154 : string) (dtb_u_u155 : string) (dtb_u_u160 : string) -> (Obj.repr ((fun (dtb_u_u165 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u168 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u153) dtb_u_u160) dtb_u_u165) in (let dtb_u_u170 = ((v_dtSourceHasModuleHeader dtb_u_u160) dtb_u_u168) in dtb_u_u170))))))

# 262 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFileHasModuleHeader_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (path : string) _u_ueffTok -> (let dtb_u_u168 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u170 = ((v_dtSourceHasModuleHeader path) dtb_u_u168) in dtb_u_u170)))

# 291 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalFile = (fun (dtb_u_u172 : string) (dtb_u_u173 : string) (dtb_u_u174 : string) (dtb_u_u179 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u180 : string) -> (Obj.repr ((fun (dtb_u_u185 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u188 = ((((((v_dtLoadPartsForCheck_u_udirect dtb_u_u172) dtb_u_u173) dtb_u_u174) dtb_u_u179) dtb_u_u180) dtb_u_u185) in (let dtb_u_u190 = (match dtb_u_u188 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u192) -> (Base_dDiag.C_Check_ErrC (dtb_u_u192))
  | Base_dDiag.C_Check_OkC (dtb_u_u193) -> (let dtb_u_u194 = (B_dData_dPair.v_secondOf dtb_u_u193) in (let dtb_u_u195 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u194)) (B_dData_dPair.v_firstOf dtb_u_u194)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u195)) Driver_dDt_dInterp.v_evalDtMain)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u190))))))

# 291 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u188 = ((((((v_dtLoadPartsForCheck_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u190 = (match dtb_u_u188 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u192) -> (Base_dDiag.C_Check_ErrC (dtb_u_u192))
  | Base_dDiag.C_Check_OkC (dtb_u_u193) -> (let dtb_u_u194 = (B_dData_dPair.v_secondOf dtb_u_u193) in (let dtb_u_u195 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u194)) (B_dData_dPair.v_firstOf dtb_u_u194)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u195)) Driver_dDt_dInterp.v_evalDtMain)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u190)))

# 359 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSource = (fun (dtb_u_u196 : string) (dtb_u_u197 : string) (dtb_u_u198 : string) (dtb_u_u203 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u204 : string) (dtb_u_u205 : string) -> (Obj.repr ((fun (dtb_u_u210 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u213 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u196) dtb_u_u203) dtb_u_u204) dtb_u_u205) dtb_u_u210) in (let dtb_u_u215 = (match dtb_u_u213 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u217) -> (Base_dDiag.C_Check_ErrC (dtb_u_u217))
  | Base_dDiag.C_Check_OkC (dtb_u_u218) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u203)) dtb_u_u218) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u219) -> (Base_dDiag.C_Check_ErrC (dtb_u_u219))
  | Base_dDiag.C_Check_OkC (dtb_u_u220) -> (match (Elab_dDriver.v_elabProgramFull ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb_u_u220))) (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb_u_u220)))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u221) -> (Base_dDiag.C_Check_ErrC (dtb_u_u221))
  | Base_dDiag.C_Check_OkC (dtb_u_u222) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append (B_dData_dPair.v_firstOf dtb_u_u220)) (Elab_dTypes.v_dtProgWarnings dtb_u_u222))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u215))))))

# 359 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u213 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u215 = (match dtb_u_u213 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u217) -> (Base_dDiag.C_Check_ErrC (dtb_u_u217))
  | Base_dDiag.C_Check_OkC (dtb_u_u218) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u218) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u219) -> (Base_dDiag.C_Check_ErrC (dtb_u_u219))
  | Base_dDiag.C_Check_OkC (dtb_u_u220) -> (match (Elab_dDriver.v_elabProgramFull ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb_u_u220))) (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb_u_u220)))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u221) -> (Base_dDiag.C_Check_ErrC (dtb_u_u221))
  | Base_dDiag.C_Check_OkC (dtb_u_u222) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append (B_dData_dPair.v_firstOf dtb_u_u220)) (Elab_dTypes.v_dtProgWarnings dtb_u_u222))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u215)))

# 380 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_missingDepModules = (fun (mc0 : string) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__59, dtb__60) -> (if (if ((Loader_dModules.v_modulePackageOf dtb__59) <> mc0) then (((B_dTrait_dEq.v__x61__x61_ B_dTrait_dEq.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb__59)) mc2)) false) else false) then (B_dData_dList.C_List__x58__x58_ ((Loader_dModules.v_moduleNameOf dtb__59), (((v_missingDepModules mc0) dtb__60) mc2))) else (((v_missingDepModules mc0) dtb__60) mc2))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 625 "Vuna/Compiler/Driver/Dt.vuna"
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

# 633 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_buildPi = (fun (mc0 : Core_dTerm.t_Term B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__67, dtb__68) -> (Core_dTerm.C_Term_TPi ("_", false, Core_dTerm.C_Rig_RigOmega, dtb__67, ((v_buildPi dtb__68) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 612 "Vuna/Compiler/Driver/Dt.vuna"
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

# 647 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findDtDef = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (if ((Elab_dTypes.v_dtDefName dtb__81) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__81)) else ((v_findDtDef mc0) dtb__82))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 652 "Vuna/Compiler/Driver/Dt.vuna"
let v_loadReplDecls = (fun (dtb_u_u261 : string) (dtb_u_u262 : string) (dtb_u_u263 : string) (dtb_u_u268 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u269 : string) -> (Obj.repr ((fun (dtb_u_u274 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u277 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect dtb_u_u261) dtb_u_u268) "<repl>") dtb_u_u269) dtb_u_u274) in (let dtb_u_u279 = (match dtb_u_u277 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u281) -> (Base_dDiag.C_Check_ErrC (dtb_u_u281))
  | Base_dDiag.C_Check_OkC (dtb_u_u282) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u268)) dtb_u_u282) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u283) -> (Base_dDiag.C_Check_ErrC (dtb_u_u283))
  | Base_dDiag.C_Check_OkC (dtb_u_u284) -> (Base_dDiag.C_Check_OkC ((v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u284))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u279))))))

# 652 "Vuna/Compiler/Driver/Dt.vuna"
let v_loadReplDecls_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (source : string) _u_ueffTok -> (let dtb_u_u277 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect nFs) ctx) "<repl>") source) _u_ueffTok) in (let dtb_u_u279 = (match dtb_u_u277 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u281) -> (Base_dDiag.C_Check_ErrC (dtb_u_u281))
  | Base_dDiag.C_Check_OkC (dtb_u_u282) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u282) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u283) -> (Base_dDiag.C_Check_ErrC (dtb_u_u283))
  | Base_dDiag.C_Check_OkC (dtb_u_u284) -> (Base_dDiag.C_Check_OkC ((v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u284))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u279)))

# 666 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtBindingTypes = (fun (dtb_u_u285 : string) (dtb_u_u286 : string) (dtb_u_u287 : string) (dtb_u_u292 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u293 : string) -> (Obj.repr ((fun (dtb_u_u298 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u301 = ((((((v_loadReplDecls_u_udirect dtb_u_u285) dtb_u_u286) dtb_u_u287) dtb_u_u292) dtb_u_u293) dtb_u_u298) in (let dtb_u_u303 = (match dtb_u_u301 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u305) -> (Base_dDiag.C_Check_ErrC (dtb_u_u305))
  | Base_dDiag.C_Check_OkC (dtb_u_u306) -> (match (Elab_dDriver.v_elabProgramFull dtb_u_u306) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u307) -> (Base_dDiag.C_Check_ErrC (dtb_u_u307))
  | Base_dDiag.C_Check_OkC (dtb_u_u308) -> (match (Elab_dDriver.v_ecOfProgram dtb_u_u308) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u309; B_dData_dPair.f_Pair_second = dtb_u_u310 } -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_map (fun (dtb_u_u311 : Elab_dTypes.t_DtDef) -> { B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtDefName dtb_u_u311); B_dData_dPair.f_Pair_second = (Core_dTerm.v_showTypeSig (((Elab_dMeta.v_zonkTerm dtb_u_u309) 0) (Elab_dTypes.v_dtDefType dtb_u_u311))) })) (Elab_dTypes.v_dtProgDefs dtb_u_u308))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u303))))))

# 666 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtBindingTypes_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) _u_ueffTok -> (let dtb_u_u301 = ((((((v_loadReplDecls_u_udirect nFs) nEnv) nProcess) ctx) program) _u_ueffTok) in (let dtb_u_u303 = (match dtb_u_u301 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u305) -> (Base_dDiag.C_Check_ErrC (dtb_u_u305))
  | Base_dDiag.C_Check_OkC (dtb_u_u306) -> (match (Elab_dDriver.v_elabProgramFull dtb_u_u306) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u307) -> (Base_dDiag.C_Check_ErrC (dtb_u_u307))
  | Base_dDiag.C_Check_OkC (dtb_u_u308) -> (match (Elab_dDriver.v_ecOfProgram dtb_u_u308) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u309; B_dData_dPair.f_Pair_second = dtb_u_u310 } -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_map (fun (dtb_u_u311 : Elab_dTypes.t_DtDef) -> { B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtDefName dtb_u_u311); B_dData_dPair.f_Pair_second = (Core_dTerm.v_showTypeSig (((Elab_dMeta.v_zonkTerm dtb_u_u309) 0) (Elab_dTypes.v_dtDefType dtb_u_u311))) })) (Elab_dTypes.v_dtProgDefs dtb_u_u308))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u303)))

# 710 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_pickFreshName = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : int B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__97, dtb__98) -> (let cand = (if (dtb__97 = 0) then mc0 else (String.concat "" [mc0; "_"; (string_of_int dtb__97)])) in (if ((B_dData_dList.v_memName cand) mc1) then (((v_pickFreshName mc0) mc1) dtb__98) else cand))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 707 "Vuna/Compiler/Driver/Dt.vuna"
let v_freshMetaName = (fun (base : string) (taken : string B_dData_dList.t_List) -> (((v_pickFreshName base) taken) (B_dData_dList.C_List__x58__x58_ (0, ((B_dData_dList.v_range 1) 64)))))

# 719 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_substGenMetas = (fun (mc0 : Core_dTerm.t_Term) (mc1 : t_GenMeta B_dData_dList.t_List) (mc2 : int) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__99, dtb__100) -> ((((v_substGenMetas ((((Core_dTerm.v_substMetaVar (dtb__99).f_GenMeta_genMetaId) (dtb__99).f_GenMeta_genMetaName) ((mc2 + 1) - mc3)) mc0)) dtb__100) (mc2 + 1)) mc3)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 724 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_wrapGenMetas = (fun (mc0 : t_GenMeta B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__101, dtb__102) -> (Core_dTerm.C_Term_TPi ((dtb__101).f_GenMeta_genMetaName, true, Core_dTerm.C_Rig_RigOmega, (dtb__101).f_GenMeta_genMetaKind, ((v_wrapGenMetas dtb__102) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 731 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_kindArrows = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__103, dtb__104) -> (Core_dTerm.C_Term_TPi ("_", false, Core_dTerm.C_Rig_RigOmega, (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)), (v_kindArrows dtb__104)))
  | B_dData_dList.C_List_Nil -> (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero))
  | _ -> failwith "DT: impossible branch"
))

# 728 "Vuna/Compiler/Driver/Dt.vuna"
let v_kindOfArity = (fun (k : int) -> (v_kindArrows ((B_dData_dList.v_range 0) k)))

# 736 "Vuna/Compiler/Driver/Dt.vuna"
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
# 752 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfMaybe = (fun (mc0 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__131) -> (v_metaIdsOf dtb__131)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 756 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfArgs = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__132, dtb__133) -> (match dtb__132 with
  | { B_dData_dPair.f_Pair_first = dtb__134; B_dData_dPair.f_Pair_second = dtb__135 } -> ((B_dData_dList.v_append (v_metaIdsOf dtb__134)) (v_metaIdsOfArgs dtb__133))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 760 "Vuna/Compiler/Driver/Dt.vuna"
and v_metaIdsOfAlt = (fun (mc0 : Core_dTerm.t_CaseAlt) -> (match mc0 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__136; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__137; Core_dTerm.f_CaseAlt_caseAltBody = dtb__138 } -> (v_metaIdsOf dtb__138)
  | _ -> failwith "DT: impossible branch"
))

# 763 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_dedupInts = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__139, dtb__140) -> (if ((Elab_dMeta.v_memMetaId dtb__139) dtb__140) then (v_dedupInts dtb__140) else (B_dData_dList.C_List__x58__x58_ (dtb__139, (v_dedupInts dtb__140))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 800 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_headIsMeta = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TMeta (dtb__141) -> (mc0 = dtb__141)
  | Core_dTerm.C_Term_TApp (dtb__142, dtb__143, dtb__144) -> ((v_headIsMeta mc0) dtb__142)
  | _ -> false
))

# 805 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_spineLen = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__145, dtb__146, dtb__147) -> (1 + (v_spineLen dtb__145))
  | _ -> 0
))

# 797 "Vuna/Compiler/Driver/Dt.vuna"
let v_applyArity = (fun (m : int) (t : Core_dTerm.t_Term) -> (if ((v_headIsMeta m) t) then (v_spineLen t) else 0))

# 809 "Vuna/Compiler/Driver/Dt.vuna"
let v_imax = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 768 "Vuna/Compiler/Driver/Dt.vuna"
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
# 785 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityMaybe = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__173) -> ((v_maxMetaArity mc0) dtb__173)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))
# 789 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityArgs = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__174, dtb__175) -> (match dtb__174 with
  | { B_dData_dPair.f_Pair_first = dtb__176; B_dData_dPair.f_Pair_second = dtb__177 } -> ((v_imax ((v_maxMetaArity mc0) dtb__176)) ((v_maxMetaArityArgs mc0) dtb__175))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 793 "Vuna/Compiler/Driver/Dt.vuna"
and v_maxMetaArityAlts = (fun (mc0 : int) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__178, dtb__179) -> ((v_imax ((v_maxMetaArity mc0) (Core_dTerm.v_caseAltBody dtb__178))) ((v_maxMetaArityAlts mc0) dtb__179))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 699 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_buildGenMetas = (fun (mc0 : int B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : int) (mc3 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__180, dtb__181) -> (let name = ((v_freshMetaName ("t" ^ (string_of_int mc2))) mc1) in (let kind = (v_kindOfArity ((v_maxMetaArity dtb__180) mc3)) in (B_dData_dList.C_List__x58__x58_ ({ f_GenMeta_genMetaId = dtb__180; f_GenMeta_genMetaName = name; f_GenMeta_genMetaKind = kind }, ((((v_buildGenMetas dtb__181) (B_dData_dList.C_List__x58__x58_ (name, mc1))) (mc2 + 1)) mc3)))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 812 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_listLen = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__182, dtb__183) -> (1 + (v_listLen dtb__183))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 604 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findArity = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__184, dtb__185) -> (match dtb__184 with
  | Frontend_dAst.C_Decl_DFun (dtb__186, dtb__187, dtb__188, dtb__189) -> (if (dtb__186 = mc0) then (B_dData_dMaybe.C_Maybe_Just ((v_listLen dtb__187))) else ((v_findArity mc0) dtb__185))
  | _ -> ((v_findArity mc0) dtb__185)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 596 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_aritiesOf = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__190, dtb__191) -> (match ((v_findArity dtb__190) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err (String.concat "" ["\232\135\170\229\138\168\231\173\190\229\144\141\239\188\154\230\137\190\228\184\141\229\136\176\229\174\154\228\185\137 "; dtb__190; "\239\188\136\233\156\128\232\166\129 DFun\239\188\137"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__192) -> ((Base_dCommon.v_bind ((v_aritiesOf dtb__191) mc1)) (fun (more : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__190; B_dData_dPair.f_Pair_second = dtb__192 }, more))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 683 "Vuna/Compiler/Driver/Dt.vuna"
let v_generalizeSignature = (fun (ty : Core_dTerm.t_Term) (taken : string B_dData_dList.t_List) -> (let metas = (v_dedupInts (v_metaIdsOf ty)) in (if ((B_dData_dList.v_length metas) = 0) then (Base_dDiag.C_Check_OkC ((Core_dTerm.v_showTypeSig ty))) else (if ((B_dData_dList.v_length metas) > 8) then (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\231\154\132\231\177\187\229\158\139\229\143\130\230\149\176\232\182\133\232\191\135 8 \228\184\170\239\188\140\232\175\183\229\133\136\229\134\153\231\177\187\229\158\139\231\173\190\229\144\141") else (let entries = ((((v_buildGenMetas metas) taken) 0) ty) in (let total = (v_listLen entries) in (let body = ((((v_substGenMetas ty) entries) 0) total) in (let sigText = (Core_dTerm.v_showTypeSig ((v_wrapGenMetas entries) body)) in (if ((B_dData_dString.v_contains "?") sigText) then (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\231\154\132\231\187\147\230\158\156\228\187\141\229\144\171\230\156\170\232\167\163\229\133\131\229\143\152\233\135\143\239\188\140\232\175\183\229\133\136\229\134\153\231\177\187\229\158\139\231\173\190\229\144\141") else (Base_dDiag.C_Check_OkC (sigText)))))))))))

# 637 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_inferEachType = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Elab_dTypes.t_DtProgram) (mc2 : Elab_dTypes.t_Ec) (mc3 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__193, dtb__194) -> (match ((v_findDtDef dtb__193) (Elab_dTypes.v_dtProgDefs mc1)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err ("\232\135\170\229\138\168\231\173\190\229\144\141\239\188\154\231\178\190\229\140\150\231\187\147\230\158\156\233\135\140\230\137\190\228\184\141\229\136\176\229\174\154\228\185\137 " ^ dtb__193))
  | B_dData_dMaybe.C_Maybe_Just (dtb__195) -> ((Base_dCommon.v_bind ((v_generalizeSignature (((Elab_dMeta.v_zonkTerm mc2) 0) (Elab_dTypes.v_dtDefType dtb__195))) mc3)) (fun (sigText : string) -> ((Base_dCommon.v_bind ((((v_inferEachType dtb__194) mc1) mc2) mc3)) (fun (more : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__193; B_dData_dPair.f_Pair_second = sigText }, more))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 563 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtInferDefTypes = (fun (dtb_u_u475 : string) (dtb_u_u476 : string) (dtb_u_u477 : string) (dtb_u_u482 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u483 : string) (dtb_u_u484 : string B_dData_dList.t_List) (dtb_u_u485 : string) -> (if ((B_dData_dList.v_length dtb_u_u484) = 0) then (let dtb_u_u487 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u488 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u487)))) else (let dtb_u_u489 = ((Frontend_dParser.v_parseSource "<repl>") dtb_u_u485) in (match dtb_u_u489 with
  | Base_dDiag.C_Check_OkC (dtb_u_u490) -> (match dtb_u_u490 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u491; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u492; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u493; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u494; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u495; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u496; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u497 } -> (match dtb_u_u491 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u498) -> (let dtb_u_u500 = (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\228\184\141\230\148\175\230\140\129\230\168\161\229\157\151\230\150\135\228\187\182") in (Obj.repr ((fun (dtb_u_u501 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u500))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_aritiesOf dtb_u_u484) dtb_u_u494) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u502) -> (let dtb_u_u504 = (Base_dDiag.C_Check_ErrC (dtb_u_u502)) in (Obj.repr ((fun (dtb_u_u505 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u504))))
  | Base_dDiag.C_Check_OkC (dtb_u_u506) -> (match (((v_allocTelescopes Elab_dTypes.v_emptyCtx) Elab_dTypes.v_ecEmpty) dtb_u_u506) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u507; B_dData_dPair.f_Pair_second = dtb_u_u508 } -> (let dtb_u_u509 = ((B_dData_dList.v_append dtb_u_u507) Elab_dPrelude.v_preludeGlobals) in (Obj.repr ((fun (dtb_u_u514 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u517 = ((((((v_loadReplDecls_u_udirect dtb_u_u475) dtb_u_u476) dtb_u_u477) dtb_u_u482) (String.concat "" [dtb_u_u483; "\n"; dtb_u_u485; "\n"])) dtb_u_u514) in (let dtb_u_u519 = (match dtb_u_u517 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u521) -> (Base_dDiag.C_Check_ErrC (dtb_u_u521))
  | Base_dDiag.C_Check_OkC (dtb_u_u522) -> (match (((Elab_dDriver.v_elabProgramFullWith dtb_u_u508) dtb_u_u509) dtb_u_u522) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u523) -> (Base_dDiag.C_Check_ErrC (dtb_u_u523))
  | Base_dDiag.C_Check_OkC (dtb_u_u524) -> (let dtb_u_u525 = (Frontend_dAst.v_topNames dtb_u_u522) in (match (Elab_dDriver.v_ecOfProgram dtb_u_u524) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u526; B_dData_dPair.f_Pair_second = dtb_u_u527 } -> ((((v_inferEachType dtb_u_u484) dtb_u_u524) dtb_u_u526) dtb_u_u525)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u519))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u528) -> (let dtb_u_u530 = (Base_dDiag.C_Check_ErrC (dtb_u_u528)) in (Obj.repr ((fun (dtb_u_u531 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u530))))
  | _ -> failwith "DT: impossible branch"
))))

# 563 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtInferDefTypes_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (targets : string B_dData_dList.t_List) (defSource : string) _u_ueffTok -> (if ((B_dData_dList.v_length targets) = 0) then (let dtb_u_u487 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u487) else (let dtb_u_u489 = ((Frontend_dParser.v_parseSource "<repl>") defSource) in (match dtb_u_u489 with
  | Base_dDiag.C_Check_OkC (dtb_u_u490) -> (match dtb_u_u490 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u491; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u492; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u493; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u494; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u495; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u496; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u497 } -> (match dtb_u_u491 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u498) -> (let dtb_u_u500 = (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\228\184\141\230\148\175\230\140\129\230\168\161\229\157\151\230\150\135\228\187\182") in dtb_u_u500)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_aritiesOf targets) dtb_u_u494) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u502) -> (let dtb_u_u504 = (Base_dDiag.C_Check_ErrC (dtb_u_u502)) in dtb_u_u504)
  | Base_dDiag.C_Check_OkC (dtb_u_u506) -> (match (((v_allocTelescopes Elab_dTypes.v_emptyCtx) Elab_dTypes.v_ecEmpty) dtb_u_u506) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u507; B_dData_dPair.f_Pair_second = dtb_u_u508 } -> (let dtb_u_u509 = ((B_dData_dList.v_append dtb_u_u507) Elab_dPrelude.v_preludeGlobals) in (let dtb_u_u517 = ((((((v_loadReplDecls_u_udirect nFs) nEnv) nProcess) ctx) (String.concat "" [program; "\n"; defSource; "\n"])) _u_ueffTok) in (let dtb_u_u519 = (match dtb_u_u517 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u521) -> (Base_dDiag.C_Check_ErrC (dtb_u_u521))
  | Base_dDiag.C_Check_OkC (dtb_u_u522) -> (match (((Elab_dDriver.v_elabProgramFullWith dtb_u_u508) dtb_u_u509) dtb_u_u522) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u523) -> (Base_dDiag.C_Check_ErrC (dtb_u_u523))
  | Base_dDiag.C_Check_OkC (dtb_u_u524) -> (let dtb_u_u525 = (Frontend_dAst.v_topNames dtb_u_u522) in (match (Elab_dDriver.v_ecOfProgram dtb_u_u524) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u526; B_dData_dPair.f_Pair_second = dtb_u_u527 } -> ((((v_inferEachType targets) dtb_u_u524) dtb_u_u526) dtb_u_u525)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u519)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u528) -> (let dtb_u_u530 = (Base_dDiag.C_Check_ErrC (dtb_u_u528)) in dtb_u_u530)
  | _ -> failwith "DT: impossible branch"
))))

# 817 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSource = (fun (dtb_u_u532 : string) (dtb_u_u533 : string) (dtb_u_u534 : string) (dtb_u_u539 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u540 : string) (dtb_u_u541 : string) -> (Obj.repr ((fun (dtb_u_u546 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u549 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u532) dtb_u_u539) dtb_u_u540) dtb_u_u541) dtb_u_u546) in (let dtb_u_u551 = (match dtb_u_u549 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u553) -> (Base_dDiag.C_Check_ErrC (dtb_u_u553))
  | Base_dDiag.C_Check_OkC (dtb_u_u554) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u539)) dtb_u_u554) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u555) -> (Base_dDiag.C_Check_ErrC (dtb_u_u555))
  | Base_dDiag.C_Check_OkC (dtb_u_u556) -> (Elab_dDriver.v_goalsOfProgram (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u556)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u551))))))

# 817 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u549 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u551 = (match dtb_u_u549 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u553) -> (Base_dDiag.C_Check_ErrC (dtb_u_u553))
  | Base_dDiag.C_Check_OkC (dtb_u_u554) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u554) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u555) -> (Base_dDiag.C_Check_ErrC (dtb_u_u555))
  | Base_dDiag.C_Check_OkC (dtb_u_u556) -> (Elab_dDriver.v_goalsOfProgram (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u556)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u551)))

# 831 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceTolerant = (fun (dtb_u_u557 : string) (dtb_u_u558 : string) (dtb_u_u559 : string) (dtb_u_u564 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u565 : string) (dtb_u_u566 : string) -> (Obj.repr ((fun (dtb_u_u571 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u574 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u557) dtb_u_u564) dtb_u_u565) dtb_u_u566) dtb_u_u571) in (let dtb_u_u576 = (match dtb_u_u574 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u578) -> (Base_dDiag.C_Check_ErrC (dtb_u_u578))
  | Base_dDiag.C_Check_OkC (dtb_u_u579) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u564)) dtb_u_u579) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u580) -> (Base_dDiag.C_Check_ErrC (dtb_u_u580))
  | Base_dDiag.C_Check_OkC (dtb_u_u581) -> (Elab_dDriver.v_goalsOfProgramTolerant (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u581)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u576))))))

# 831 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceTolerant_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u574 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u576 = (match dtb_u_u574 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u578) -> (Base_dDiag.C_Check_ErrC (dtb_u_u578))
  | Base_dDiag.C_Check_OkC (dtb_u_u579) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u579) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u580) -> (Base_dDiag.C_Check_ErrC (dtb_u_u580))
  | Base_dDiag.C_Check_OkC (dtb_u_u581) -> (Elab_dDriver.v_goalsOfProgramTolerant (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u581)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u576)))

# 845 "Vuna/Compiler/Driver/Dt.vuna"
let v_replExprName = "vuna_repl_expr"

# 849 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitReplExpr = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let nd_uscrut1 = (B_dData_dList.v_reverse decls) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__230, dtb__231) -> (match dtb__230 with
  | Frontend_dAst.C_Decl_DFun (dtb__232, dtb__233, dtb__234, dtb__235) -> (if (dtb__232 = v_replExprName) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse dtb__231); B_dData_dPair.f_Pair_second = dtb__234 })) else (Base_dDiag.v_icInternal "REPL expression definition is not last"))
  | _ -> (Base_dDiag.v_icInternal "REPL expression was not parsed as a definition")
)
  | _ -> (Base_dDiag.v_icInternal "REPL expression was not parsed as a definition")
)))

# 315 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramFull = (fun (dtb_u_u590 : string) (dtb_u_u591 : string) (dtb_u_u592 : string) (dtb_u_u597 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u598 : string) (dtb_u_u599 : string) -> (Obj.repr ((fun (dtb_u_u604 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u607 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect dtb_u_u590) dtb_u_u597) "<repl>") (String.concat "" [dtb_u_u598; "\n"; v_replExprName; " = "; dtb_u_u599; "\n"])) dtb_u_u604) in (let dtb_u_u609 = (match dtb_u_u607 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u611) -> (Base_dDiag.C_Check_ErrC (dtb_u_u611))
  | Base_dDiag.C_Check_OkC (dtb_u_u612) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u597)) dtb_u_u612) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u613) -> (Base_dDiag.C_Check_ErrC (dtb_u_u613))
  | Base_dDiag.C_Check_OkC (dtb_u_u614) -> (match (v_splitReplExpr ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb_u_u614))) (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb_u_u614)))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u615) -> (Base_dDiag.C_Check_ErrC (dtb_u_u615))
  | Base_dDiag.C_Check_OkC (dtb_u_u616) -> (match (Elab_dDriver.v_elabProgramFull (B_dData_dPair.v_firstOf dtb_u_u616)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u617) -> (Base_dDiag.C_Check_ErrC (dtb_u_u617))
  | Base_dDiag.C_Check_OkC (dtb_u_u618) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u618; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u616) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u609))))))

# 315 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u607 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect nFs) ctx) "<repl>") (String.concat "" [program; "\n"; v_replExprName; " = "; exprSource; "\n"])) _u_ueffTok) in (let dtb_u_u609 = (match dtb_u_u607 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u611) -> (Base_dDiag.C_Check_ErrC (dtb_u_u611))
  | Base_dDiag.C_Check_OkC (dtb_u_u612) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u612) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u613) -> (Base_dDiag.C_Check_ErrC (dtb_u_u613))
  | Base_dDiag.C_Check_OkC (dtb_u_u614) -> (match (v_splitReplExpr ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb_u_u614))) (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb_u_u614)))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u615) -> (Base_dDiag.C_Check_ErrC (dtb_u_u615))
  | Base_dDiag.C_Check_OkC (dtb_u_u616) -> (match (Elab_dDriver.v_elabProgramFull (B_dData_dPair.v_firstOf dtb_u_u616)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u617) -> (Base_dDiag.C_Check_ErrC (dtb_u_u617))
  | Base_dDiag.C_Check_OkC (dtb_u_u618) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u618; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u616) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u609)))

# 334 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExpr = (fun (dtb_u_u619 : string) (dtb_u_u620 : string) (dtb_u_u621 : string) (dtb_u_u626 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u627 : string) (dtb_u_u628 : string) -> (Obj.repr ((fun (dtb_u_u633 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u636 = (((((((v_replProgramFull_u_udirect dtb_u_u619) dtb_u_u620) dtb_u_u621) dtb_u_u626) dtb_u_u627) dtb_u_u628) dtb_u_u633) in (let dtb_u_u638 = (match dtb_u_u636 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u640) -> (Base_dDiag.C_Check_ErrC (dtb_u_u640))
  | Base_dDiag.C_Check_OkC (dtb_u_u641) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf dtb_u_u641)) (B_dData_dPair.v_secondOf dtb_u_u641))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u638))))))

# 334 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExpr_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u636 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u638 = (match dtb_u_u636 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u640) -> (Base_dDiag.C_Check_ErrC (dtb_u_u640))
  | Base_dDiag.C_Check_OkC (dtb_u_u641) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf dtb_u_u641)) (B_dData_dPair.v_secondOf dtb_u_u641))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u638)))

# 347 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfo = (fun (dtb_u_u642 : string) (dtb_u_u643 : string) (dtb_u_u644 : string) (dtb_u_u649 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u650 : string) (dtb_u_u651 : string) -> (Obj.repr ((fun (dtb_u_u656 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u659 = (((((((v_replProgramFull_u_udirect dtb_u_u642) dtb_u_u643) dtb_u_u644) dtb_u_u649) dtb_u_u650) dtb_u_u651) dtb_u_u656) in (let dtb_u_u661 = (match dtb_u_u659 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u663) -> (Base_dDiag.C_Check_ErrC (dtb_u_u663))
  | Base_dDiag.C_Check_OkC (dtb_u_u664) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf dtb_u_u664)) (B_dData_dPair.v_secondOf dtb_u_u664))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u661))))))

# 347 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfo_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u659 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u661 = (match dtb_u_u659 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u663) -> (Base_dDiag.C_Check_ErrC (dtb_u_u663))
  | Base_dDiag.C_Check_OkC (dtb_u_u664) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf dtb_u_u664)) (B_dData_dPair.v_secondOf dtb_u_u664))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u661)))

# 863 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadParts = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> (((((v_dtLoadPartsForCheck nFs) nEnv) nProcess) ctx) entry))

# 863 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> ((Obj.magic (((((v_dtLoadPartsForCheck nFs) nEnv) nProcess) ctx) entry)) _u_ueffTok))

# 872 "Vuna/Compiler/Driver/Dt.vuna"
let v_cachedNamesOne = (fun (cp : Driver_dCache.t_CachedProgram) -> ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) (Driver_dCache.v_cachedDatas cp))) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_map Elab_dTypes.v_dtCtorName) (Elab_dTypes.v_dtDataCtors d)))) (Driver_dCache.v_cachedDatas cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Driver_dCache.v_cachedDefs cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dPair.v_firstOf) (Driver_dCache.v_cachedGlobals cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Driver_dCache.v_cachedInsts cp))) ((B_dData_dList.v_map Elab_dTypes.v_dtClassName) (Driver_dCache.v_cachedClasses cp))))))))

# 869 "Vuna/Compiler/Driver/Dt.vuna"
let v_cachedNamesOf = (fun (progs : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap v_cachedNamesOne) progs))

# 945 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtPrepareTermAux = (fun (aux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (Elab_dRecords.v_prepareDecls aux)) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dPair.t_Pair) -> ((Base_dCommon.v_bind (Elab_dDerive.v_expandDerivings (B_dData_dPair.v_secondOf p))) (fun (ds : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (ds)))))))

# 956 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_dtAuxForTermination = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__254, dtb__255) -> (match dtb__254 with
  | Frontend_dAst.C_Decl_DFun (dtb__256, dtb__257, dtb__258, dtb__259) -> (match (Elab_dTermination_dMeasure.v_projectionOfDef { B_dData_dPair.f_Pair_first = dtb__256; B_dData_dPair.f_Pair_second = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = ((B_dData_dList.v_map (fun (x : Frontend_dAst.t_Pat) -> (Obj.magic x))) dtb__257); B_dData_dPair.f_Pair_second = dtb__258 }, B_dData_dList.C_List_Nil)) }) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__260) -> (B_dData_dList.C_List__x58__x58_ (dtb__254, (v_dtAuxForTermination dtb__255)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_dtAuxForTermination dtb__255)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (B_dData_dList.C_List__x58__x58_ (dtb__254, (v_dtAuxForTermination dtb__255)))
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 969 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabFullWithPrepared = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (termRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Elab_dRecords.v_prepareDeclsWithRecords termRecords) ((Elab_dDriver.v_maybeAddHasFieldInstances startGlobals) decls))) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__261; B_dData_dPair.f_Pair_second = dtb__262 } -> ((Base_dCommon.v_bind (Elab_dDerive.v_expandDerivings dtb__262)) (fun (ds2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((((Elab_dDriver.v_elabProgramGoWithAux startEc) startGlobals) dtb__261) (v_dtAuxForTermination preparedAux)) ds2)))
  | _ -> failwith "DT: impossible branch"
))))

# 991 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxKeyOne = (fun (m : Driver_dIface.t_ModuleIface) -> (String.concat "" [(Driver_dIface.v_miNameOf m); ":"; (Driver_dIface.v_miIfaceHashOf m)]))

# 994 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtAuxKey = (fun (pkg : string) (deps : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (string_of_int (Driver_dIface.v_hashTextStrong (String.concat "" ["aux|"; pkg; "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) deps)); "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) clean))]))))

# 999 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtAuxOfCache = (fun (mc0 : string) (mc1 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__263) -> (if ((dtb__263).f_AuxCache_auxCacheKey = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__263)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 418 "Vuna/Compiler/Driver/Dt.vuna"
let v_replCheckPartsAux = (fun (start : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) (pkgName : string) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf parts)) in (let depsOnly = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) <> pkgName))) modules) in (let oursOnly = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let termAux = ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) depsOnly) in (let ownDecls = ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) oursOnly) in (let sourceDecls = ((B_dData_dList.v_append ownDecls) (B_dData_dPair.v_firstOf parts)) in (let key = (((v_dtAuxKey pkgName) ifaces) B_dData_dList.C_List_Nil) in (let cacheable = ((B_dData_dList.v_length ifaces) > 0) in (let cachedDecls = (if cacheable then ((v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let prepared = (match cachedDecls with
  | B_dData_dMaybe.C_Maybe_Just (dtb__264) -> (Base_dDiag.C_Check_OkC ((dtb__264).f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_dtPrepareTermAux termAux)
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (v_splitReplExpr sourceDecls)) (fun (p : (Frontend_dAst.t_Decl B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair) -> ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (B_dData_dPair.v_firstOf start)) (B_dData_dPair.v_secondOf start)) (Elab_dRecords.v_recordsOfDecls termAux)) preparedAux) (B_dData_dPair.v_firstOf p))) (fun (prog : Elab_dTypes.t_DtProgram) -> (let depDatas = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps) in (let depDefs = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps) in (let depGlobals = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) deps) in (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append depDatas) (Elab_dTypes.v_dtProgDatas prog)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append depDefs) (Elab_dTypes.v_dtProgDefs prog)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append depGlobals) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = { B_dData_dPair.f_Pair_first = assembled; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf p) }; B_dData_dPair.f_Pair_second = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ f_AuxCache_auxCacheKey = key; f_AuxCache_auxCacheDecls = preparedAux; f_AuxCache_auxCacheStart = { B_dData_dPair.f_Pair_first = Elab_dTypes.v_ecEmpty; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }; f_AuxCache_auxCacheDepCps = B_dData_dList.C_List_Nil; f_AuxCache_auxCacheCleanCps = B_dData_dList.C_List_Nil })) else B_dData_dMaybe.C_Maybe_Nothing) })))))))))))))))))))))))

# 1033 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalSetup = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let parts = (B_dData_dPair.v_secondOf resolved) in (let loaderWarns = (B_dData_dPair.v_firstOf resolved) in (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf parts)) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let depsOnly = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) <> pkgName))) modules) in (let cleanNames = (Driver_dIface.v_moduleNamesOf cleanIfaces) in (let dirtyOurs = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (((B_dTrait_dEq.v__x61__x61_ B_dTrait_dEq.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) cleanNames)) false))) ours) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) dirtyOurs)) (B_dData_dPair.v_firstOf parts)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.clean") (B_dData_dList.v_length cleanIfaces)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.dirty") (B_dData_dList.v_length dirtyOurs)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.decls") (B_dData_dList.v_length decls)) in (let termAux = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) depsOnly)) ((B_dData_dList.v_concatMap Driver_dIface.v_miDeclsOf) cleanIfaces)) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_miRecordsOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in (let key = (((v_dtAuxKey pkgName) depIfaces) cleanIfaces) in (let cacheable = ((bi_natAdd (B_dData_dList.v_length depIfaces) (B_dData_dList.v_length cleanIfaces)) > 0) in (let hit = (if cacheable then ((v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let depCpsR = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__268) -> (Base_dDiag.C_Check_OkC ((dtb__268).f_AuxCache_auxCacheDepCps))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Driver_dDt_dElabStart.v_shiftedDepPrograms depIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let ifacePrepared = ((B_dData_dList.v_concatMap Driver_dIface.v_miPreparedOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in (let missingPrepared = ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> ((B_dData_dList.v_length (Driver_dIface.v_miPreparedOf mi)) = 0))) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in ((Base_dCommon.v_bind depCpsR) (fun (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> (let cleanCps = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__267) -> (dtb__267).f_AuxCache_auxCacheCleanCps
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_map Driver_dIface.v_miCachedOf) cleanIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let start = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__266) -> (dtb__266).f_AuxCache_auxCacheStart
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Driver_dDt_dElabStart.v_depStartOfAt (Driver_dDt_dElabStart.v_cleanStartNext cleanCps)) ((B_dData_dList.v_append depCps) cleanCps))
  | _ -> failwith "DT: impossible branch"
) in (let prepared = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__265) -> (Base_dDiag.C_Check_OkC ((dtb__265).f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (if ((B_dData_dList.v_length ifacePrepared) > 0) then ((B_dData_dList.v_length missingPrepared) = 0) else false) then (Base_dDiag.C_Check_OkC (ifacePrepared)) else (v_dtPrepareTermAux termAux))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let next = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ f_AuxCache_auxCacheKey = key; f_AuxCache_auxCacheDecls = preparedAux; f_AuxCache_auxCacheStart = start; f_AuxCache_auxCacheDepCps = depCps; f_AuxCache_auxCacheCleanCps = cleanCps })) else B_dData_dMaybe.C_Maybe_Nothing) in (Base_dDiag.C_Check_OkC ({ f_DtIncrSetup_dsStartEc = (B_dData_dPair.v_firstOf start); f_DtIncrSetup_dsStartGlobals = (B_dData_dPair.v_secondOf start); f_DtIncrSetup_dsTermAux = termAux; f_DtIncrSetup_dsTermRecords = termRecords; f_DtIncrSetup_dsPrepared = preparedAux; f_DtIncrSetup_dsDecls = decls; f_DtIncrSetup_dsWarns = loaderWarns; f_DtIncrSetup_dsDepCps = depCps; f_DtIncrSetup_dsCleanCps = cleanCps; f_DtIncrSetup_dsNext = next })))))))))))))))))))))))))))))))

# 1105 "Vuna/Compiler/Driver/Dt.vuna"
let v_incrementalUnusedWarns = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__269) -> ((B_dData_dList.v_filter (fun (d : Base_dDiag.t_Diagnostic) -> ((Base_dDiag.v_diagFileOf d) = dtb__269))) (Driver_dDt_dWarn.v_warnUnusedDefsIn mc1))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1111 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsIncrementalCore = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.setup") (fun (_u : int) -> (((((v_dtIncrementalSetup ctx) resolved) depIfaces) cleanIfaces) cache)))) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.elab") (fun (_u : int) -> ((((Elab_dDriver.v_elabGoalsWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsDecls)))) (fun (gs : Elab_dDriver.t_DtGoalInfo B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = gs; B_dData_dPair.f_Pair_second = (s).f_DtIncrSetup_dsNext })))))))

# 1169 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckScoped = (fun (allDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (unitDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((Lowering_dEnv.v_mkLwEnv allDatas) defs) globals) "")) (fun (env : Lowering_dEnv.t_LwEnv) -> ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.lower") (fun (_u : int) -> (((Lowering_dProgram.v_lowerUnitOf env) ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) defs)) ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) unitDatas))))) (fun (unitIr : Vuna_dIr_dModel.t_IrUnit) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.gen") (fun (_u : int) -> ((Vuna_dTarget_dOcaml_dAssembly.v_checkUnitParts (Lowering_dEnv.v_lwEnvShared env)) unitIr)))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC (0)))))))))))

# 1124 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFinishPackageScoped = (fun (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (next : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) cleanCps)) (Elab_dTypes.v_dtProgDefs prog))); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) cleanCps)) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (let checked = { f_CheckedPackage_checkedProgram = assembled; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf depCps); f_CheckedPackage_checkedWarnings = warns } in (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in ((Base_dCommon.v_bind ((((v_dtCheckScoped allDatas) (Elab_dTypes.v_dtProgDatas prog)) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dMaybe.C_Maybe_Just (checked)); B_dData_dPair.f_Pair_second = next })))))))))

# 1150 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFinishScoped = (fun (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in (let newDatas = (Elab_dTypes.v_dtProgDatas prog) in (let newDefs = (Elab_dTypes.v_dtProgDefs prog) in ((Base_dCommon.v_bind ((((v_dtCheckScoped allDatas) newDatas) newDefs) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dPair.f_Pair_second = cache }))))))))

# 1089 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalCheckedCore = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind (((((v_dtIncrementalSetup ctx) resolved) depIfaces) cleanIfaces) cache)) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsPrepared) (s).f_DtIncrSetup_dsDecls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let warns = ((B_dData_dList.v_append (s).f_DtIncrSetup_dsWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings prog)) ((v_incrementalUnusedWarns unusedFile) (Elab_dTypes.v_dtProgDefs prog)))) in ((Base_dCommon.v_bind (if needPackage then ((((((v_dtFinishPackageScoped (s).f_DtIncrSetup_dsWarns) (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (B_dData_dPair.v_secondOf resolved)) (s).f_DtIncrSetup_dsNext) else ((((v_dtFinishScoped (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (s).f_DtIncrSetup_dsNext))) (fun (r : (t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = warns; B_dData_dPair.f_Pair_second = r }))))))))))

# 1003 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalChecked = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((((v_dtIncrementalCheckedCore ctx) resolved) depIfaces) cleanIfaces) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing)) (fun (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (match (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf r)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__270) -> (Base_dDiag.C_Check_OkC (dtb__270))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "incremental check produced no package")
  | _ -> failwith "DT: impossible branch"
))))

# 1302 "Vuna/Compiler/Driver/Dt.vuna"
let v_findModuleNameField = (fun (i : Frontend_dAst.t_Import) -> (i).Frontend_dAst.f_Import_importName)

# 1307 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : (string, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let roots = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextRoots ctx)) in (let cdir = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in (((((((Driver_dSplitGen.v_generateDtSplitProgram moduleParts) entryDecls) prog) printResult) roots) cdir) extraDefLocs)))))

# 1307 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : (string, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u845 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextRoots ctx)) in (let dtb_u_u846 = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let dtb_u_u847 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in ((Obj.magic (((((((Driver_dSplitGen.v_generateDtSplitProgram moduleParts) entryDecls) prog) printResult) dtb_u_u845) dtb_u_u846) extraDefLocs)) _u_ueffTok)))))

# 1315 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental = (fun (dtb_u_u848 : string) (dtb_u_u849 : string) (dtb_u_u850 : string) (dtb_u_u851 : string) (dtb_u_u857 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u858 : string) (dtb_u_u859 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (dtb_u_u860 : t_CheckedPackage) (dtb_u_u861 : bool) (dtb_u_u862 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let dtb_u_u863 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf dtb_u_u859)) in (let dtb_u_u864 = ((B_dData_dList.v_map (fun (dtb_u_u878 : Loader_dModules.t_Module) -> { B_dData_dPair.f_Pair_first = (Loader_dModules.v_moduleNameOf dtb_u_u878); B_dData_dPair.f_Pair_second = (Loader_dModules.v_moduleDeclsOf dtb_u_u878) })) dtb_u_u863) in (Obj.repr ((fun (dtb_u_u869 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u872 = (((((((((((v_splitGenerate_u_udirect dtb_u_u848) dtb_u_u849) dtb_u_u850) dtb_u_u851) dtb_u_u857) dtb_u_u864) (B_dData_dPair.v_firstOf dtb_u_u859)) (dtb_u_u860).f_CheckedPackage_checkedProgram) dtb_u_u861) dtb_u_u862) dtb_u_u869) in (let dtb_u_u874 = (match dtb_u_u872 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u876) -> (Base_dDiag.C_Check_ErrC (dtb_u_u876))
  | Base_dDiag.C_Check_OkC (dtb_u_u877) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u877; B_dData_dPair.f_Pair_second = dtb_u_u860 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u874))))))))

# 1315 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (checked : t_CheckedPackage) (printResult : bool) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u863 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf parts)) in (let dtb_u_u864 = ((B_dData_dList.v_map (fun (dtb_u_u878 : Loader_dModules.t_Module) -> { B_dData_dPair.f_Pair_first = (Loader_dModules.v_moduleNameOf dtb_u_u878); B_dData_dPair.f_Pair_second = (Loader_dModules.v_moduleDeclsOf dtb_u_u878) })) dtb_u_u863) in (let dtb_u_u872 = (((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u864) (B_dData_dPair.v_firstOf parts)) (checked).f_CheckedPackage_checkedProgram) printResult) extraDefLocs) _u_ueffTok) in (let dtb_u_u874 = (match dtb_u_u872 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u876) -> (Base_dDiag.C_Check_ErrC (dtb_u_u876))
  | Base_dDiag.C_Check_OkC (dtb_u_u877) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u877; B_dData_dPair.f_Pair_second = checked }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u874)))))

# 1352 "Vuna/Compiler/Driver/Dt.vuna"
let v_importsOfModuleNames = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append (m).Loader_dModules.f_Module_moduleImportsOf) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 1361 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_importsEdgeCount = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__275, dtb__276) -> ((B_dData_dList.v_length (v_importsOfModuleNames dtb__275)) + (v_importsEdgeCount dtb__276))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1358 "Vuna/Compiler/Driver/Dt.vuna"
let v_closureFuel = (fun (mods : Loader_dModules.t_Module B_dData_dList.t_List) (starts : string B_dData_dList.t_List) -> ((((B_dData_dList.v_length starts) + (B_dData_dList.v_length mods)) + (v_importsEdgeCount mods)) + 1))

# 1365 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_closureGo = (fun (mc0 : int) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__277, dtb__278) -> (if (mc0 <= 0) then mc2 else (if ((B_dData_dList.v_memName dtb__277) mc2) then ((((v_closureGo mc0) mc1) mc2) dtb__278) else (match ((Loader_dModules.v_findModule mc1) dtb__277) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__277, mc2))) dtb__278)
  | B_dData_dMaybe.C_Maybe_Just (dtb__279) -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__277, mc2))) ((B_dData_dList.v_append dtb__278) (v_importsOfModuleNames dtb__279)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1377 "Vuna/Compiler/Driver/Dt.vuna"
let v_filterProjectToImports = (fun (mc0 : string) (mc1 : Loader_dModules.t_Project) -> (match mc1 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__280; Loader_dModules.f_Project_projectEntryImports = dtb__281; Loader_dModules.f_Project_projectImplicitImports = dtb__282; Loader_dModules.f_Project_projectModules = dtb__283; Loader_dModules.f_Project_projectEntryPkg = dtb__284; Loader_dModules.f_Project_projectEntryFixities = dtb__285; Loader_dModules.f_Project_projectEntryName = dtb__286; Loader_dModules.f_Project_projectEntryFacts = dtb__287 } -> (let entryStarts = ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append dtb__281) dtb__282)) in (let ownNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = mc0))) dtb__283)) in (let starts = ((B_dData_dList.v_append entryStarts) ownNames) in (let closed = ((((v_closureGo ((v_closureFuel dtb__283) starts)) dtb__283) B_dData_dList.C_List_Nil) starts) in (let kept = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) closed))) dtb__283) in { B_dData_dPair.f_Pair_first = { Loader_dModules.f_Project_projectEntryDecls = dtb__280; Loader_dModules.f_Project_projectEntryImports = dtb__281; Loader_dModules.f_Project_projectImplicitImports = dtb__282; Loader_dModules.f_Project_projectModules = kept; Loader_dModules.f_Project_projectEntryPkg = dtb__284; Loader_dModules.f_Project_projectEntryFixities = dtb__285; Loader_dModules.f_Project_projectEntryName = dtb__286; Loader_dModules.f_Project_projectEntryFacts = dtb__287 }; B_dData_dPair.f_Pair_second = kept })))))
  | _ -> failwith "DT: impossible branch"
))

# 1387 "Vuna/Compiler/Driver/Dt.vuna"
let v_preloadKeepOf = (fun (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mods : Loader_dModules.t_Module B_dData_dList.t_List) -> ((B_dData_dList.v_map Driver_dIface.v_miNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) mods)))) ifaces)))

# 920 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadPartsIncremental = (fun (dtb_u_u912 : string) (dtb_u_u913 : string) (dtb_u_u914 : string) (dtb_u_u919 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u920 : string) (dtb_u_u921 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u922 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let dtb_u_u923 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u921)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u922))) in (let dtb_u_u924 = ((B_dData_dList.v_append dtb_u_u921) dtb_u_u922) in (Obj.repr ((fun (dtb_u_u929 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u932 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u929) in (let dtb_u_u940 = (((((Loader_dFlatten.v_loadProjectWithPreloaded_u_udirect dtb_u_u912) dtb_u_u919) dtb_u_u920) dtb_u_u923) dtb_u_u929) in (match dtb_u_u940 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u941) -> (let dtb_u_u943 = (Base_dDiag.C_Check_ErrC (dtb_u_u941)) in dtb_u_u943)
  | Base_dDiag.C_Check_OkC (dtb_u_u945) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u919)) dtb_u_u945) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u946; B_dData_dPair.f_Pair_second = dtb_u_u947 } -> (let dtb_u_u955 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u929) in (let dtb_u_u957 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u919)) ((v_preloadKeepOf dtb_u_u924) dtb_u_u947)) dtb_u_u946) in dtb_u_u957))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))

# 920 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadPartsIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u923 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u924 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u932 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u940 = (((((Loader_dFlatten.v_loadProjectWithPreloaded_u_udirect nFs) ctx) entry) dtb_u_u923) _u_ueffTok) in (match dtb_u_u940 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u941) -> (let dtb_u_u943 = (Base_dDiag.C_Check_ErrC (dtb_u_u941)) in dtb_u_u943)
  | Base_dDiag.C_Check_OkC (dtb_u_u945) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u945) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u946; B_dData_dPair.f_Pair_second = dtb_u_u947 } -> (let dtb_u_u955 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u957 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u924) dtb_u_u947)) dtb_u_u946) in dtb_u_u957))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 1391 "Vuna/Compiler/Driver/Dt.vuna"
let v_materializedDeps = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let depNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) <> pkg))) (B_dData_dPair.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) depNames))) ifaces)))

# 463 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux = (fun (dtb_u_u965 : string) (dtb_u_u966 : string) (dtb_u_u967 : string) (dtb_u_u968 : string) (dtb_u_u969 : string) (dtb_u_u976 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u977 : string) (dtb_u_u978 : string) (dtb_u_u979 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u980 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u981 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u979)))) else 0) in (let dtb_u_u982 = (String.concat "" [dtb_u_u977; "\n"; v_replExprName; " = "; dtb_u_u978; "\n"]) in (Obj.repr ((fun (dtb_u_u987 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u990 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect dtb_u_u965) dtb_u_u976) "<repl>") dtb_u_u982) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u979)) dtb_u_u987) in (match dtb_u_u990 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u991) -> (let dtb_u_u993 = (Base_dDiag.C_Check_ErrC (dtb_u_u991)) in dtb_u_u993)
  | Base_dDiag.C_Check_OkC (dtb_u_u995) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u976)) dtb_u_u995) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u996; B_dData_dPair.f_Pair_second = dtb_u_u997 } -> (let dtb_u_u998 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u976)) dtb_u_u997) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u979)) in (let dtb_u_u999 = (if ((B_dData_dList.v_length dtb_u_u998) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u998))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u998) = 0) then (let dtb_u_u1001 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u976)) ((v_preloadKeepOf dtb_u_u979) dtb_u_u997)) dtb_u_u996) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1003) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1003))
  | Base_dDiag.C_Check_OkC (dtb_u_u1004) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u976)) (B_dData_dPair.v_secondOf dtb_u_u1004)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u979))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1005) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1005))
  | Base_dDiag.C_Check_OkC (dtb_u_u1006) -> (let dtb_u_u1007 = (B_dData_dPair.v_secondOf dtb_u_u1004) in ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u1006)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u976)) dtb_u_u1006) dtb_u_u1007) dtb_u_u979) dtb_u_u980))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1001) else (let dtb_u_u1015 = (((((((v_replProgramFull_u_udirect dtb_u_u965) dtb_u_u966) dtb_u_u967) dtb_u_u976) dtb_u_u977) dtb_u_u978) dtb_u_u987) in (let dtb_u_u1017 = (match dtb_u_u1015 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1019) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1019))
  | Base_dDiag.C_Check_OkC (dtb_u_u1020) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1020; B_dData_dPair.f_Pair_second = dtb_u_u980 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1017)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))

# 463 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u981 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u982 = (String.concat "" [program; "\n"; v_replExprName; " = "; exprSource; "\n"]) in (let dtb_u_u990 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) "<repl>") dtb_u_u982) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u990 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u991) -> (let dtb_u_u993 = (Base_dDiag.C_Check_ErrC (dtb_u_u991)) in dtb_u_u993)
  | Base_dDiag.C_Check_OkC (dtb_u_u995) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u995) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u996; B_dData_dPair.f_Pair_second = dtb_u_u997 } -> (let dtb_u_u998 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u997) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) ifaces)) in (let dtb_u_u999 = (if ((B_dData_dList.v_length dtb_u_u998) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u998))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u998) = 0) then (let dtb_u_u1001 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u997)) dtb_u_u996) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1003) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1003))
  | Base_dDiag.C_Check_OkC (dtb_u_u1004) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1004)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1005) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1005))
  | Base_dDiag.C_Check_OkC (dtb_u_u1006) -> (let dtb_u_u1007 = (B_dData_dPair.v_secondOf dtb_u_u1004) in ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u1006)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1006) dtb_u_u1007) ifaces) cache))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1001) else (let dtb_u_u1015 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u1017 = (match dtb_u_u1015 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1019) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1019))
  | Base_dDiag.C_Check_OkC (dtb_u_u1020) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1020; B_dData_dPair.f_Pair_second = cache }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1017)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 452 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces = (fun (dtb_u_u1021 : string) (dtb_u_u1022 : string) (dtb_u_u1023 : string) (dtb_u_u1024 : string) (dtb_u_u1025 : string) (dtb_u_u1032 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1033 : string) (dtb_u_u1034 : string) (dtb_u_u1035 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1040 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1043 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1021) dtb_u_u1022) dtb_u_u1023) dtb_u_u1024) dtb_u_u1025) dtb_u_u1032) dtb_u_u1033) dtb_u_u1034) dtb_u_u1035) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u1040) in (let dtb_u_u1045 = (match dtb_u_u1043 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1047) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1047))
  | Base_dDiag.C_Check_OkC (dtb_u_u1048) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1048)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1045))))))

# 452 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1043 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok) in (let dtb_u_u1045 = (match dtb_u_u1043 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1047) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1047))
  | Base_dDiag.C_Check_OkC (dtb_u_u1048) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1048)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1045)))

# 500 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache = (fun (dtb_u_u1049 : string) (dtb_u_u1050 : string) (dtb_u_u1051 : string) (dtb_u_u1052 : string) (dtb_u_u1053 : string) (dtb_u_u1060 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1061 : string) (dtb_u_u1062 : string) (dtb_u_u1063 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1064 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1069 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1072 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1049) dtb_u_u1050) dtb_u_u1051) dtb_u_u1052) dtb_u_u1053) dtb_u_u1060) dtb_u_u1061) dtb_u_u1062) dtb_u_u1063) dtb_u_u1064) dtb_u_u1069) in (let dtb_u_u1074 = (match dtb_u_u1072 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1076) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1076))
  | Base_dDiag.C_Check_OkC (dtb_u_u1077) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb_u_u1077))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_firstOf dtb_u_u1077))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1078) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1078))
  | Base_dDiag.C_Check_OkC (dtb_u_u1079) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1079; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1077) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1074))))))

# 500 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1072 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u1074 = (match dtb_u_u1072 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1076) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1076))
  | Base_dDiag.C_Check_OkC (dtb_u_u1077) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb_u_u1077))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_firstOf dtb_u_u1077))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1078) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1078))
  | Base_dDiag.C_Check_OkC (dtb_u_u1079) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1079; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1077) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1074)))

# 513 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache = (fun (dtb_u_u1080 : string) (dtb_u_u1081 : string) (dtb_u_u1082 : string) (dtb_u_u1083 : string) (dtb_u_u1084 : string) (dtb_u_u1091 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1092 : string) (dtb_u_u1093 : string) (dtb_u_u1094 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1095 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1100 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1103 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1080) dtb_u_u1081) dtb_u_u1082) dtb_u_u1083) dtb_u_u1084) dtb_u_u1091) dtb_u_u1092) dtb_u_u1093) dtb_u_u1094) dtb_u_u1095) dtb_u_u1100) in (let dtb_u_u1105 = (match dtb_u_u1103 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1107) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1107))
  | Base_dDiag.C_Check_OkC (dtb_u_u1108) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb_u_u1108))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_firstOf dtb_u_u1108))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1109) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1109))
  | Base_dDiag.C_Check_OkC (dtb_u_u1110) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1110; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1108) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1105))))))

# 513 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1103 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u1105 = (match dtb_u_u1103 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1107) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1107))
  | Base_dDiag.C_Check_OkC (dtb_u_u1108) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb_u_u1108))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_firstOf dtb_u_u1108))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1109) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1109))
  | Base_dDiag.C_Check_OkC (dtb_u_u1110) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1110; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1108) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1105)))

# 526 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces = (fun (dtb_u_u1111 : string) (dtb_u_u1112 : string) (dtb_u_u1113 : string) (dtb_u_u1114 : string) (dtb_u_u1115 : string) (dtb_u_u1122 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1123 : string) (dtb_u_u1124 : string) (dtb_u_u1125 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1130 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1133 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u1111) dtb_u_u1112) dtb_u_u1113) dtb_u_u1114) dtb_u_u1115) dtb_u_u1122) dtb_u_u1123) dtb_u_u1124) dtb_u_u1125) dtb_u_u1130) in (let dtb_u_u1135 = (match dtb_u_u1133 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1137) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1137))
  | Base_dDiag.C_Check_OkC (dtb_u_u1138) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf dtb_u_u1138)) (B_dData_dPair.v_secondOf dtb_u_u1138))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1135))))))

# 526 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1133 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u1135 = (match dtb_u_u1133 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1137) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1137))
  | Base_dDiag.C_Check_OkC (dtb_u_u1138) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf dtb_u_u1138)) (B_dData_dPair.v_secondOf dtb_u_u1138))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1135)))

# 536 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces = (fun (dtb_u_u1139 : string) (dtb_u_u1140 : string) (dtb_u_u1141 : string) (dtb_u_u1142 : string) (dtb_u_u1143 : string) (dtb_u_u1150 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1151 : string) (dtb_u_u1152 : string) (dtb_u_u1153 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1158 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1161 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u1139) dtb_u_u1140) dtb_u_u1141) dtb_u_u1142) dtb_u_u1143) dtb_u_u1150) dtb_u_u1151) dtb_u_u1152) dtb_u_u1153) dtb_u_u1158) in (let dtb_u_u1163 = (match dtb_u_u1161 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1165) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1165))
  | Base_dDiag.C_Check_OkC (dtb_u_u1166) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf dtb_u_u1166)) (B_dData_dPair.v_secondOf dtb_u_u1166))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1163))))))

# 536 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1161 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u1163 = (match dtb_u_u1161 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1165) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1165))
  | Base_dDiag.C_Check_OkC (dtb_u_u1166) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf dtb_u_u1166)) (B_dData_dPair.v_secondOf dtb_u_u1166))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1163)))

# 1397 "Vuna/Compiler/Driver/Dt.vuna"
let v_materializedOwn = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let ourNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkg))) (B_dData_dPair.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) ourNames))) ifaces)))

# 1193 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith = (fun (dtb_u_u1173 : string) (dtb_u_u1174 : string) (dtb_u_u1175 : string) (dtb_u_u1176 : string) (dtb_u_u1177 : string) (dtb_u_u1184 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1185 : string) (dtb_u_u1186 : string) (dtb_u_u1187 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1188 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1189 : t_AuxCache B_dData_dMaybe.t_Maybe) (dtb_u_u1190 : bool) (dtb_u_u1191 : string B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1192 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1184) in (let dtb_u_u1193 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1187)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u1188))) in (let dtb_u_u1194 = ((B_dData_dList.v_append dtb_u_u1187) dtb_u_u1188) in (Obj.repr ((fun (dtb_u_u1199 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1202 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1173) dtb_u_u1184) dtb_u_u1185) dtb_u_u1186) dtb_u_u1193) dtb_u_u1199) in (let dtb_u_u1204 = (match dtb_u_u1202 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1206) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1206))
  | Base_dDiag.C_Check_OkC (dtb_u_u1207) -> (match ((v_filterProjectToImports dtb_u_u1192) dtb_u_u1207) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1208; B_dData_dPair.f_Pair_second = dtb_u_u1209 } -> (let dtb_u_u1210 = (((v_missingDepModules dtb_u_u1192) dtb_u_u1209) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1194)) in (let dtb_u_u1211 = (if ((B_dData_dList.v_length dtb_u_u1210) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1210))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1210) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dPair.f_Pair_second = dtb_u_u1189 } } })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1184)) ((v_preloadKeepOf dtb_u_u1194) dtb_u_u1209)) dtb_u_u1208) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1212) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1212))
  | Base_dDiag.C_Check_OkC (dtb_u_u1213) -> (match (((((((v_dtIncrementalCheckedCore dtb_u_u1184) dtb_u_u1213) (((v_materializedDeps dtb_u_u1192) (B_dData_dPair.v_secondOf dtb_u_u1213)) dtb_u_u1187)) (((v_materializedOwn dtb_u_u1192) (B_dData_dPair.v_secondOf dtb_u_u1213)) dtb_u_u1188)) dtb_u_u1189) dtb_u_u1190) dtb_u_u1191) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1214) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1214))
  | Base_dDiag.C_Check_OkC (dtb_u_u1215) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb_u_u1215 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1204)))))))))

# 1193 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1192 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1193 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1194 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1202 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u1193) _u_ueffTok) in (let dtb_u_u1204 = (match dtb_u_u1202 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1206) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1206))
  | Base_dDiag.C_Check_OkC (dtb_u_u1207) -> (match ((v_filterProjectToImports dtb_u_u1192) dtb_u_u1207) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1208; B_dData_dPair.f_Pair_second = dtb_u_u1209 } -> (let dtb_u_u1210 = (((v_missingDepModules dtb_u_u1192) dtb_u_u1209) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1194)) in (let dtb_u_u1211 = (if ((B_dData_dList.v_length dtb_u_u1210) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1210))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1210) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dPair.f_Pair_second = cache } } })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1194) dtb_u_u1209)) dtb_u_u1208) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1212) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1212))
  | Base_dDiag.C_Check_OkC (dtb_u_u1213) -> (match (((((((v_dtIncrementalCheckedCore ctx) dtb_u_u1213) (((v_materializedDeps dtb_u_u1192) (B_dData_dPair.v_secondOf dtb_u_u1213)) depIfaces)) (((v_materializedOwn dtb_u_u1192) (B_dData_dPair.v_secondOf dtb_u_u1213)) cleanIfaces)) cache) needPackage) unusedFile) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1214) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1214))
  | Base_dDiag.C_Check_OkC (dtb_u_u1215) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb_u_u1215 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1204))))))

# 1182 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing))

# 1182 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok))

# 1189 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label))))

# 1189 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label)))) _u_ueffTok))

# 1224 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental = (fun (dtb_u_u1251 : string) (dtb_u_u1252 : string) (dtb_u_u1253 : string) (dtb_u_u1258 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1259 : string) (dtb_u_u1260 : string) (dtb_u_u1261 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1262 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1263 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1264 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1258) in (let dtb_u_u1265 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1261)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u1262))) in (let dtb_u_u1266 = ((B_dData_dList.v_append dtb_u_u1261) dtb_u_u1262) in (Obj.repr ((fun (dtb_u_u1271 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1274 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1251) dtb_u_u1258) dtb_u_u1259) dtb_u_u1260) dtb_u_u1265) dtb_u_u1271) in (let dtb_u_u1276 = (match dtb_u_u1274 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1278) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1278))
  | Base_dDiag.C_Check_OkC (dtb_u_u1279) -> (match ((v_filterProjectToImports dtb_u_u1264) dtb_u_u1279) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1280; B_dData_dPair.f_Pair_second = dtb_u_u1281 } -> (let dtb_u_u1282 = (((v_missingDepModules dtb_u_u1264) dtb_u_u1281) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1266)) in (let dtb_u_u1283 = (if ((B_dData_dList.v_length dtb_u_u1282) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1282) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = dtb_u_u1263 } })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1258)) ((v_preloadKeepOf dtb_u_u1266) dtb_u_u1281)) dtb_u_u1280) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1284) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1284))
  | Base_dDiag.C_Check_OkC (dtb_u_u1285) -> (match (((((v_dtGoalsIncrementalCore dtb_u_u1258) dtb_u_u1285) (((v_materializedDeps dtb_u_u1264) (B_dData_dPair.v_secondOf dtb_u_u1285)) dtb_u_u1261)) (((v_materializedOwn dtb_u_u1264) (B_dData_dPair.v_secondOf dtb_u_u1285)) dtb_u_u1262)) dtb_u_u1263) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1286) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1286))
  | Base_dDiag.C_Check_OkC (dtb_u_u1287) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb_u_u1287 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1276)))))))))

# 1224 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1264 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1265 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1266 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1274 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u1265) _u_ueffTok) in (let dtb_u_u1276 = (match dtb_u_u1274 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1278) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1278))
  | Base_dDiag.C_Check_OkC (dtb_u_u1279) -> (match ((v_filterProjectToImports dtb_u_u1264) dtb_u_u1279) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1280; B_dData_dPair.f_Pair_second = dtb_u_u1281 } -> (let dtb_u_u1282 = (((v_missingDepModules dtb_u_u1264) dtb_u_u1281) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1266)) in (let dtb_u_u1283 = (if ((B_dData_dList.v_length dtb_u_u1282) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1282) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = cache } })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1266) dtb_u_u1281)) dtb_u_u1280) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1284) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1284))
  | Base_dDiag.C_Check_OkC (dtb_u_u1285) -> (match (((((v_dtGoalsIncrementalCore ctx) dtb_u_u1285) (((v_materializedDeps dtb_u_u1264) (B_dData_dPair.v_secondOf dtb_u_u1285)) depIfaces)) (((v_materializedOwn dtb_u_u1264) (B_dData_dPair.v_secondOf dtb_u_u1285)) cleanIfaces)) cache) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1286) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1286))
  | Base_dDiag.C_Check_OkC (dtb_u_u1287) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb_u_u1287 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1276))))))

# 1256 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental = (fun (dtb_u_u1288 : string) (dtb_u_u1289 : string) (dtb_u_u1290 : string) (dtb_u_u1291 : string) (dtb_u_u1292 : string) (dtb_u_u1299 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1300 : string) (dtb_u_u1301 : string) (dtb_u_u1302 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1303 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1308 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1311 = (((((((((((((v_dtCheckSourceIncremental_u_udirect dtb_u_u1288) dtb_u_u1289) dtb_u_u1290) dtb_u_u1291) dtb_u_u1292) dtb_u_u1299) dtb_u_u1300) dtb_u_u1301) dtb_u_u1302) B_dData_dList.C_List_Nil) dtb_u_u1303) true) dtb_u_u1308) in (let dtb_u_u1313 = (match dtb_u_u1311 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1315) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1315))
  | Base_dDiag.C_Check_OkC (dtb_u_u1316) -> (match (B_dData_dPair.v_secondOf dtb_u_u1316) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1317; B_dData_dPair.f_Pair_second = dtb_u_u1318 } -> (match (B_dData_dPair.v_firstOf dtb_u_u1318) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1319) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u1319).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1320) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1320))
  | Base_dDiag.C_Check_OkC (dtb_u_u1321) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1316); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb_u_u1321; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1318) } }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1316); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1318) } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1313))))))

# 1256 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1311 = (((((((((((((v_dtCheckSourceIncremental_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) B_dData_dList.C_List_Nil) cache) true) _u_ueffTok) in (let dtb_u_u1313 = (match dtb_u_u1311 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1315) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1315))
  | Base_dDiag.C_Check_OkC (dtb_u_u1316) -> (match (B_dData_dPair.v_secondOf dtb_u_u1316) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1317; B_dData_dPair.f_Pair_second = dtb_u_u1318 } -> (match (B_dData_dPair.v_firstOf dtb_u_u1318) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1319) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u1319).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1320) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1320))
  | Base_dDiag.C_Check_OkC (dtb_u_u1321) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1316); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb_u_u1321; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1318) } }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1316); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1318) } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1313)))

# 1329 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental = (fun (dtb_u_u1322 : string) (dtb_u_u1323 : string) (dtb_u_u1324 : string) (dtb_u_u1325 : string) (dtb_u_u1326 : string) (dtb_u_u1327 : string) (dtb_u_u1335 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1336 : string) (dtb_u_u1337 : bool) (dtb_u_u1338 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1339 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1344 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1347 = ((((((((v_dtLoadPartsIncremental_u_udirect dtb_u_u1322) dtb_u_u1324) dtb_u_u1325) dtb_u_u1335) dtb_u_u1336) dtb_u_u1338) dtb_u_u1339) dtb_u_u1344) in (match dtb_u_u1347 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1348) -> (let dtb_u_u1350 = (Base_dDiag.C_Check_ErrC (dtb_u_u1348)) in dtb_u_u1350)
  | Base_dDiag.C_Check_OkC (dtb_u_u1352) -> (let dtb_u_u1353 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1335) in (let dtb_u_u1354 = (B_dData_dPair.v_secondOf dtb_u_u1352) in (let dtb_u_u1355 = (((v_materializedOwn dtb_u_u1353) dtb_u_u1354) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1339)) in (let dtb_u_u1356 = (((v_materializedDeps dtb_u_u1353) dtb_u_u1354) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1338)) in (match ((((v_dtIncrementalChecked dtb_u_u1335) dtb_u_u1352) dtb_u_u1356) dtb_u_u1355) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1357) -> (let dtb_u_u1359 = (Base_dDiag.C_Check_ErrC (dtb_u_u1357)) in dtb_u_u1359)
  | Base_dDiag.C_Check_OkC (dtb_u_u1361) -> ((Obj.magic ((((((((((v_dtGenerateIncremental dtb_u_u1322) dtb_u_u1323) dtb_u_u1324) dtb_u_u1325) dtb_u_u1335) dtb_u_u1336) dtb_u_u1354) dtb_u_u1361) dtb_u_u1337) B_dData_dList.C_List_Nil)) dtb_u_u1344)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1329 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1347 = ((((((((v_dtLoadPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) entry) depIfaces) cleanIfaces) _u_ueffTok) in (match dtb_u_u1347 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1348) -> (let dtb_u_u1350 = (Base_dDiag.C_Check_ErrC (dtb_u_u1348)) in dtb_u_u1350)
  | Base_dDiag.C_Check_OkC (dtb_u_u1352) -> (let dtb_u_u1353 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1354 = (B_dData_dPair.v_secondOf dtb_u_u1352) in (let dtb_u_u1355 = (((v_materializedOwn dtb_u_u1353) dtb_u_u1354) (Driver_dIface.v_restoreDefLocsSpans cleanIfaces)) in (let dtb_u_u1356 = (((v_materializedDeps dtb_u_u1353) dtb_u_u1354) (Driver_dIface.v_restoreDefLocsSpans depIfaces)) in (match ((((v_dtIncrementalChecked ctx) dtb_u_u1352) dtb_u_u1356) dtb_u_u1355) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1357) -> (let dtb_u_u1359 = (Base_dDiag.C_Check_ErrC (dtb_u_u1357)) in dtb_u_u1359)
  | Base_dDiag.C_Check_OkC (dtb_u_u1361) -> ((Obj.magic ((((((((((v_dtGenerateIncremental nFs) nConsole) nEnv) nProcess) ctx) entry) dtb_u_u1354) dtb_u_u1361) printResult) B_dData_dList.C_List_Nil)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1404 "Vuna/Compiler/Driver/Dt.vuna"
let v_maybeIfaces = (fun (mm : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe B_dData_dList.C_List_Nil) mm))

# 1408 "Vuna/Compiler/Driver/Dt.vuna"
let v_testEntryOutcome = (fun (entry : string) (prog : Elab_dTypes.t_DtProgram) -> (match ((Driver_dDt_dInterp.v_mainInfoOfDefs entry) (Elab_dTypes.v_dtProgDefs prog)) with
  | Base_dDiag.C_Check_ErrC (dtb__371) -> (Base_dDiag.C_Check_ErrC (dtb__371))
  | Base_dDiag.C_Check_OkC (dtb__372) -> (if (Driver_dDt_dInterp.v_isPureTestKind (dtb__372).Driver_dDt_dInterp.f_MainInfo_miKind) then (match (Driver_dDt_dInterp.v_evalDtMain prog) with
  | Base_dDiag.C_Check_ErrC (dtb__373) -> (Base_dDiag.C_Check_ErrC (dtb__373))
  | Base_dDiag.C_Check_OkC (dtb__374) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (dtb__372).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dPair.f_Pair_second = dtb__374 }))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (dtb__372).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dPair.f_Pair_second = "" })))
  | _ -> failwith "DT: impossible branch"
))

# 1421 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull = (fun (dtb_u_u1369 : string) (dtb_u_u1370 : string) (dtb_u_u1371 : string) (dtb_u_u1376 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1377 : string) -> (Obj.repr ((fun (dtb_u_u1382 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1385 = ((((((v_dtLoadPartsForCheck_u_udirect dtb_u_u1369) dtb_u_u1370) dtb_u_u1371) dtb_u_u1376) dtb_u_u1377) dtb_u_u1382) in (let dtb_u_u1387 = (match dtb_u_u1385 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1389) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1389))
  | Base_dDiag.C_Check_OkC (dtb_u_u1390) -> (let dtb_u_u1391 = (B_dData_dPair.v_secondOf dtb_u_u1390) in (let dtb_u_u1392 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u1391)) (B_dData_dPair.v_firstOf dtb_u_u1391)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1392)) (fun (dtb_u_u1393 : Elab_dTypes.t_DtProgram) -> ((v_testEntryOutcome dtb_u_u1377) dtb_u_u1393)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1387))))))

# 1421 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1385 = ((((((v_dtLoadPartsForCheck_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u1387 = (match dtb_u_u1385 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1389) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1389))
  | Base_dDiag.C_Check_OkC (dtb_u_u1390) -> (let dtb_u_u1391 = (B_dData_dPair.v_secondOf dtb_u_u1390) in (let dtb_u_u1392 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u1391)) (B_dData_dPair.v_firstOf dtb_u_u1391)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1392)) (fun (dtb_u_u1393 : Elab_dTypes.t_DtProgram) -> ((v_testEntryOutcome entry) dtb_u_u1393)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1387)))

# 1441 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry = (fun (dtb_u_u1394 : string) (dtb_u_u1395 : string) (dtb_u_u1396 : string) (dtb_u_u1401 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1402 : string) (dtb_u_u1403 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1404 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (match dtb_u_u1403 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1405) -> (let dtb_u_u1406 = (v_maybeIfaces dtb_u_u1404) in (Obj.repr ((fun (dtb_u_u1411 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1414 = ((((((((v_dtLoadPartsIncremental_u_udirect dtb_u_u1394) dtb_u_u1395) dtb_u_u1396) dtb_u_u1401) dtb_u_u1402) dtb_u_u1405) dtb_u_u1406) dtb_u_u1411) in (let dtb_u_u1416 = (match dtb_u_u1414 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1418) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1418))
  | Base_dDiag.C_Check_OkC (dtb_u_u1419) -> (let dtb_u_u1420 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1401) in (let dtb_u_u1421 = (((v_materializedDeps dtb_u_u1420) (B_dData_dPair.v_secondOf dtb_u_u1419)) dtb_u_u1405) in (let dtb_u_u1422 = (((v_materializedOwn dtb_u_u1420) (B_dData_dPair.v_secondOf dtb_u_u1419)) dtb_u_u1406) in (let dtb_u_u1423 = (((((((v_dtIncrementalCheckedCore dtb_u_u1401) dtb_u_u1419) dtb_u_u1421) dtb_u_u1422) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1423 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1424) -> (match dtb_u_u1424 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1425; B_dData_dPair.f_Pair_second = dtb_u_u1426 } -> (match dtb_u_u1426 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1427; B_dData_dPair.f_Pair_second = dtb_u_u1428 } -> (match dtb_u_u1427 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1429) -> ((v_testEntryOutcome dtb_u_u1402) (dtb_u_u1429).f_CheckedPackage_checkedProgram)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1430) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1430))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1416))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_dtEvalTestEntryFull dtb_u_u1394) dtb_u_u1395) dtb_u_u1396) dtb_u_u1401) dtb_u_u1402)
  | _ -> failwith "DT: impossible branch"
))

# 1441 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : string) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc3 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1405) -> (let dtb_u_u1406 = (v_maybeIfaces mc3) in (let dtb_u_u1414 = ((((((((v_dtLoadPartsIncremental_u_udirect nFs) nEnv) nProcess) mc0) mc1) dtb_u_u1405) dtb_u_u1406) _u_ueffTok) in (let dtb_u_u1416 = (match dtb_u_u1414 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1418) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1418))
  | Base_dDiag.C_Check_OkC (dtb_u_u1419) -> (let dtb_u_u1420 = (Frontend_dPackages_dPkg.v_contextPackageName mc0) in (let dtb_u_u1421 = (((v_materializedDeps dtb_u_u1420) (B_dData_dPair.v_secondOf dtb_u_u1419)) dtb_u_u1405) in (let dtb_u_u1422 = (((v_materializedOwn dtb_u_u1420) (B_dData_dPair.v_secondOf dtb_u_u1419)) dtb_u_u1406) in (let dtb_u_u1423 = (((((((v_dtIncrementalCheckedCore mc0) dtb_u_u1419) dtb_u_u1421) dtb_u_u1422) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1423 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1424) -> (match dtb_u_u1424 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1425; B_dData_dPair.f_Pair_second = dtb_u_u1426 } -> (match dtb_u_u1426 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1427; B_dData_dPair.f_Pair_second = dtb_u_u1428 } -> (match dtb_u_u1427 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1429) -> ((v_testEntryOutcome mc1) (dtb_u_u1429).f_CheckedPackage_checkedProgram)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1430) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1430))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1416)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_dtEvalTestEntryFull nFs) nEnv) nProcess) mc0) mc1)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1462 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadPartsWithIfaces = (fun (dtb_u_u1431 : string) (dtb_u_u1432 : string) (dtb_u_u1433 : string) (dtb_u_u1438 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1439 : string) (dtb_u_u1440 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1445 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1448 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u1445) in (let dtb_u_u1456 = (((((Loader_dFlatten.v_loadProjectWithPreloaded_u_udirect dtb_u_u1431) dtb_u_u1438) dtb_u_u1439) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1440)) dtb_u_u1445) in (match dtb_u_u1456 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1457) -> (let dtb_u_u1459 = (Base_dDiag.C_Check_ErrC (dtb_u_u1457)) in dtb_u_u1459)
  | Base_dDiag.C_Check_OkC (dtb_u_u1461) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1438)) dtb_u_u1461) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1462; B_dData_dPair.f_Pair_second = dtb_u_u1463 } -> (let dtb_u_u1471 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1445) in (let dtb_u_u1473 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1438)) ((v_preloadKeepOf dtb_u_u1440) dtb_u_u1463)) dtb_u_u1462) in dtb_u_u1473))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1462 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadPartsWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1448 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u1456 = (((((Loader_dFlatten.v_loadProjectWithPreloaded_u_udirect nFs) ctx) entry) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u1456 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1457) -> (let dtb_u_u1459 = (Base_dDiag.C_Check_ErrC (dtb_u_u1457)) in dtb_u_u1459)
  | Base_dDiag.C_Check_OkC (dtb_u_u1461) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1461) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1462; B_dData_dPair.f_Pair_second = dtb_u_u1463 } -> (let dtb_u_u1471 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u1473 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1463)) dtb_u_u1462) in dtb_u_u1473))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1476 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadModulesPartsWithIfaces = (fun (dtb_u_u1475 : string) (dtb_u_u1476 : string) (dtb_u_u1477 : string) (dtb_u_u1482 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1483 : string B_dData_dList.t_List) (dtb_u_u1484 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1489 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1492 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u1489) in (let dtb_u_u1500 = (((((Loader_dFlatten.v_loadProjectModulesWithPreloaded_u_udirect dtb_u_u1475) dtb_u_u1482) dtb_u_u1483) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1484)) dtb_u_u1489) in (match dtb_u_u1500 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1501) -> (let dtb_u_u1503 = (Base_dDiag.C_Check_ErrC (dtb_u_u1501)) in dtb_u_u1503)
  | Base_dDiag.C_Check_OkC (dtb_u_u1505) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1482)) dtb_u_u1505) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1506; B_dData_dPair.f_Pair_second = dtb_u_u1507 } -> (let dtb_u_u1515 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1489) in (let dtb_u_u1517 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1482)) ((v_preloadKeepOf dtb_u_u1484) dtb_u_u1507)) dtb_u_u1506) in dtb_u_u1517))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1476 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadModulesPartsWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1492 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u1500 = (((((Loader_dFlatten.v_loadProjectModulesWithPreloaded_u_udirect nFs) ctx) names) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u1500 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1501) -> (let dtb_u_u1503 = (Base_dDiag.C_Check_ErrC (dtb_u_u1501)) in dtb_u_u1503)
  | Base_dDiag.C_Check_OkC (dtb_u_u1505) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1505) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1506; B_dData_dPair.f_Pair_second = dtb_u_u1507 } -> (let dtb_u_u1515 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u1517 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1507)) dtb_u_u1506) in dtb_u_u1517))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1503 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadModulesPartsIncremental = (fun (dtb_u_u1519 : string) (dtb_u_u1520 : string) (dtb_u_u1521 : string) (dtb_u_u1526 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1527 : string B_dData_dList.t_List) (dtb_u_u1528 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1529 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let dtb_u_u1530 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1528)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u1529))) in (let dtb_u_u1531 = ((B_dData_dList.v_append dtb_u_u1528) dtb_u_u1529) in (Obj.repr ((fun (dtb_u_u1536 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1539 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u1536) in (let dtb_u_u1547 = (((((Loader_dFlatten.v_loadProjectModulesWithPreloaded_u_udirect dtb_u_u1519) dtb_u_u1526) dtb_u_u1527) dtb_u_u1530) dtb_u_u1536) in (match dtb_u_u1547 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1548) -> (let dtb_u_u1550 = (Base_dDiag.C_Check_ErrC (dtb_u_u1548)) in dtb_u_u1550)
  | Base_dDiag.C_Check_OkC (dtb_u_u1552) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1526)) dtb_u_u1552) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1553; B_dData_dPair.f_Pair_second = dtb_u_u1554 } -> (let dtb_u_u1562 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1536) in (let dtb_u_u1564 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1526)) ((v_preloadKeepOf dtb_u_u1531) dtb_u_u1554)) dtb_u_u1553) in dtb_u_u1564))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1503 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadModulesPartsIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1530 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1531 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1539 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u1547 = (((((Loader_dFlatten.v_loadProjectModulesWithPreloaded_u_udirect nFs) ctx) names) dtb_u_u1530) _u_ueffTok) in (match dtb_u_u1547 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1548) -> (let dtb_u_u1550 = (Base_dDiag.C_Check_ErrC (dtb_u_u1548)) in dtb_u_u1550)
  | Base_dDiag.C_Check_OkC (dtb_u_u1552) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1552) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1553; B_dData_dPair.f_Pair_second = dtb_u_u1554 } -> (let dtb_u_u1562 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u1564 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1531) dtb_u_u1554)) dtb_u_u1553) in dtb_u_u1564))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 1564 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith = (fun (dtb_u_u1566 : string) (dtb_u_u1567 : string) (dtb_u_u1568 : string) (dtb_u_u1569 : string) (dtb_u_u1575 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1576 : string) (dtb_u_u1577 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (dtb_u_u1578 : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (dtb_u_u1579 : bool) (dtb_u_u1580 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let dtb_u_u1581 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1575) in (let dtb_u_u1582 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf dtb_u_u1577)) in (let dtb_u_u1583 = ((B_dData_dList.v_filter (fun (dtb_u_u1611 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1611) = dtb_u_u1581))) dtb_u_u1582) in (let dtb_u_u1584 = ((B_dData_dList.v_filter (fun (dtb_u_u1610 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1610) <> dtb_u_u1581))) dtb_u_u1582) in (let dtb_u_u1585 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1583)) (B_dData_dPair.v_firstOf dtb_u_u1577)) in (let dtb_u_u1586 = ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1584) in (let dtb_u_u1587 = (Driver_dDt_dElabStart.v_depStartOf dtb_u_u1578) in (match ((((Elab_dDriver.v_elabProgramFullWithAux (B_dData_dPair.v_firstOf dtb_u_u1587)) (B_dData_dPair.v_secondOf dtb_u_u1587)) dtb_u_u1586) dtb_u_u1585) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1588) -> (let dtb_u_u1590 = (Base_dDiag.C_Check_ErrC (dtb_u_u1588)) in (Obj.repr ((fun (dtb_u_u1591 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1590))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1592) -> (let dtb_u_u1593 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) dtb_u_u1578)) (Elab_dTypes.v_dtProgDatas dtb_u_u1592)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) dtb_u_u1578)) (Elab_dTypes.v_dtProgDefs dtb_u_u1592)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1592); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1592); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1592); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1592); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1592); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1592).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1592).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1592) } in (let dtb_u_u1594 = ((B_dData_dList.v_map (fun (dtb_u_u1609 : Loader_dModules.t_Module) -> { B_dData_dPair.f_Pair_first = (Loader_dModules.v_moduleNameOf dtb_u_u1609); B_dData_dPair.f_Pair_second = (Loader_dModules.v_moduleDeclsOf dtb_u_u1609) })) dtb_u_u1582) in (let dtb_u_u1595 = { f_CheckedPackage_checkedProgram = dtb_u_u1592; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1577); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1577); f_CheckedPackage_checkedInherited = (v_cachedNamesOf dtb_u_u1578); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1592) } in (Obj.repr ((fun (dtb_u_u1600 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1603 = (((((((((((v_splitGenerate_u_udirect dtb_u_u1566) dtb_u_u1567) dtb_u_u1568) dtb_u_u1569) dtb_u_u1575) dtb_u_u1594) (B_dData_dPair.v_firstOf dtb_u_u1577)) dtb_u_u1593) dtb_u_u1579) dtb_u_u1580) dtb_u_u1600) in (let dtb_u_u1605 = (match dtb_u_u1603 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1607) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1607))
  | Base_dDiag.C_Check_OkC (dtb_u_u1608) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1608; B_dData_dPair.f_Pair_second = dtb_u_u1595 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1605))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1564 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (printResult : bool) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1581 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1582 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf parts)) in (let dtb_u_u1583 = ((B_dData_dList.v_filter (fun (dtb_u_u1611 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1611) = dtb_u_u1581))) dtb_u_u1582) in (let dtb_u_u1584 = ((B_dData_dList.v_filter (fun (dtb_u_u1610 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1610) <> dtb_u_u1581))) dtb_u_u1582) in (let dtb_u_u1585 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1583)) (B_dData_dPair.v_firstOf parts)) in (let dtb_u_u1586 = ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1584) in (let dtb_u_u1587 = (Driver_dDt_dElabStart.v_depStartOf deps) in (match ((((Elab_dDriver.v_elabProgramFullWithAux (B_dData_dPair.v_firstOf dtb_u_u1587)) (B_dData_dPair.v_secondOf dtb_u_u1587)) dtb_u_u1586) dtb_u_u1585) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1588) -> (let dtb_u_u1590 = (Base_dDiag.C_Check_ErrC (dtb_u_u1588)) in dtb_u_u1590)
  | Base_dDiag.C_Check_OkC (dtb_u_u1592) -> (let dtb_u_u1593 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas dtb_u_u1592)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps)) (Elab_dTypes.v_dtProgDefs dtb_u_u1592)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1592); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1592); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1592); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1592); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1592); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1592).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1592).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1592) } in (let dtb_u_u1594 = ((B_dData_dList.v_map (fun (dtb_u_u1609 : Loader_dModules.t_Module) -> { B_dData_dPair.f_Pair_first = (Loader_dModules.v_moduleNameOf dtb_u_u1609); B_dData_dPair.f_Pair_second = (Loader_dModules.v_moduleDeclsOf dtb_u_u1609) })) dtb_u_u1582) in (let dtb_u_u1595 = { f_CheckedPackage_checkedProgram = dtb_u_u1592; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1592) } in (let dtb_u_u1603 = (((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u1594) (B_dData_dPair.v_firstOf parts)) dtb_u_u1593) printResult) extraDefLocs) _u_ueffTok) in (let dtb_u_u1605 = (match dtb_u_u1603 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1607) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1607))
  | Base_dDiag.C_Check_OkC (dtb_u_u1608) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1608; B_dData_dPair.f_Pair_second = dtb_u_u1595 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1605)))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1549 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces = (fun (dtb_u_u1612 : string) (dtb_u_u1613 : string) (dtb_u_u1614 : string) (dtb_u_u1615 : string) (dtb_u_u1621 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1622 : string) (dtb_u_u1623 : bool) (dtb_u_u1624 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1629 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1632 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1629) in (let dtb_u_u1640 = (((((((v_dtLoadPartsWithIfaces_u_udirect dtb_u_u1612) dtb_u_u1614) dtb_u_u1615) dtb_u_u1621) dtb_u_u1622) dtb_u_u1624) dtb_u_u1629) in (let dtb_u_u1646 = Obj.obj ((match dtb_u_u1640 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1648) -> (Obj.magic (let dtb_u_u1650 = (Base_dDiag.C_Check_ErrC (dtb_u_u1648)) in (Obj.repr ((fun (dtb_u_u1651 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1650)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1652) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1621)) (B_dData_dPair.v_secondOf dtb_u_u1652)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1624))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1653) -> (Obj.magic (let dtb_u_u1655 = (Base_dDiag.C_Check_ErrC (dtb_u_u1653)) in (Obj.repr ((fun (dtb_u_u1656 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1655)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1657) -> ((((((((((v_dtSplitPartsOursWith dtb_u_u1612) dtb_u_u1613) dtb_u_u1614) dtb_u_u1615) dtb_u_u1621) dtb_u_u1622) (B_dData_dPair.v_secondOf dtb_u_u1652)) dtb_u_u1657) dtb_u_u1623) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1658 = (dtb_u_u1646 dtb_u_u1629) in (let dtb_u_u1666 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1629) in (let dtb_u_u1668 = dtb_u_u1658 in dtb_u_u1668))))))))))

# 1549 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1632 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1640 = (((((((v_dtLoadPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) entry) ifaces) _u_ueffTok) in (let dtb_u_u1646 = Obj.obj ((match dtb_u_u1640 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1648) -> (Obj.magic (let dtb_u_u1650 = (Base_dDiag.C_Check_ErrC (dtb_u_u1648)) in (Obj.repr ((fun (dtb_u_u1651 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1650)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1652) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1652)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1653) -> (Obj.magic (let dtb_u_u1655 = (Base_dDiag.C_Check_ErrC (dtb_u_u1653)) in (Obj.repr ((fun (dtb_u_u1656 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1655)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1657) -> ((((((((((v_dtSplitPartsOursWith nFs) nConsole) nEnv) nProcess) ctx) entry) (B_dData_dPair.v_secondOf dtb_u_u1652)) dtb_u_u1657) printResult) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1658 = (dtb_u_u1646 _u_ueffTok) in (let dtb_u_u1666 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1668 = dtb_u_u1658 in dtb_u_u1668)))))))

# 1608 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts = (fun (dtb_u_u1670 : string) (dtb_u_u1671 : string) (dtb_u_u1672 : string) (dtb_u_u1673 : string) (dtb_u_u1679 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1680 : string) (dtb_u_u1681 : bool) -> (Obj.repr ((fun (dtb_u_u1686 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1689 = ((((((v_dtLoadParts_u_udirect dtb_u_u1670) dtb_u_u1672) dtb_u_u1673) dtb_u_u1679) dtb_u_u1680) dtb_u_u1686) in (match dtb_u_u1689 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1690) -> (let dtb_u_u1692 = (Base_dDiag.C_Check_ErrC (dtb_u_u1690)) in dtb_u_u1692)
  | Base_dDiag.C_Check_OkC (dtb_u_u1694) -> (let dtb_u_u1695 = (B_dData_dPair.v_secondOf dtb_u_u1694) in (let dtb_u_u1696 = (B_dData_dPair.v_firstOf dtb_u_u1694) in (let dtb_u_u1697 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf dtb_u_u1695)) in (let dtb_u_u1698 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1697)) (B_dData_dPair.v_firstOf dtb_u_u1695)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1698) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1699) -> (let dtb_u_u1701 = (Base_dDiag.C_Check_ErrC (dtb_u_u1699)) in dtb_u_u1701)
  | Base_dDiag.C_Check_OkC (dtb_u_u1703) -> (let dtb_u_u1712 = (((((((((((v_splitGenerate_u_udirect dtb_u_u1670) dtb_u_u1671) dtb_u_u1672) dtb_u_u1673) dtb_u_u1679) ((B_dData_dList.v_map (fun (dtb_u_u1711 : Loader_dModules.t_Module) -> { B_dData_dPair.f_Pair_first = (Loader_dModules.v_moduleNameOf dtb_u_u1711); B_dData_dPair.f_Pair_second = (Loader_dModules.v_moduleDeclsOf dtb_u_u1711) })) dtb_u_u1697)) (B_dData_dPair.v_firstOf dtb_u_u1695)) dtb_u_u1703) dtb_u_u1681) B_dData_dList.C_List_Nil) dtb_u_u1686) in (let dtb_u_u1714 = (match dtb_u_u1712 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1716) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1716))
  | Base_dDiag.C_Check_OkC (dtb_u_u1717) -> (let dtb_u_u1718 = ((B_dData_dList.v_append dtb_u_u1696) (Elab_dTypes.v_dtProgWarnings dtb_u_u1703)) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1717; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = dtb_u_u1703; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1695); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1695); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1718 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1714))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1608 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) _u_ueffTok -> (let dtb_u_u1689 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (match dtb_u_u1689 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1690) -> (let dtb_u_u1692 = (Base_dDiag.C_Check_ErrC (dtb_u_u1690)) in dtb_u_u1692)
  | Base_dDiag.C_Check_OkC (dtb_u_u1694) -> (let dtb_u_u1695 = (B_dData_dPair.v_secondOf dtb_u_u1694) in (let dtb_u_u1696 = (B_dData_dPair.v_firstOf dtb_u_u1694) in (let dtb_u_u1697 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf dtb_u_u1695)) in (let dtb_u_u1698 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1697)) (B_dData_dPair.v_firstOf dtb_u_u1695)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1698) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1699) -> (let dtb_u_u1701 = (Base_dDiag.C_Check_ErrC (dtb_u_u1699)) in dtb_u_u1701)
  | Base_dDiag.C_Check_OkC (dtb_u_u1703) -> (let dtb_u_u1712 = (((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) ((B_dData_dList.v_map (fun (dtb_u_u1711 : Loader_dModules.t_Module) -> { B_dData_dPair.f_Pair_first = (Loader_dModules.v_moduleNameOf dtb_u_u1711); B_dData_dPair.f_Pair_second = (Loader_dModules.v_moduleDeclsOf dtb_u_u1711) })) dtb_u_u1697)) (B_dData_dPair.v_firstOf dtb_u_u1695)) dtb_u_u1703) printResult) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u1714 = (match dtb_u_u1712 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1716) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1716))
  | Base_dDiag.C_Check_OkC (dtb_u_u1717) -> (let dtb_u_u1718 = ((B_dData_dList.v_append dtb_u_u1696) (Elab_dTypes.v_dtProgWarnings dtb_u_u1703)) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1717; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = dtb_u_u1703; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1695); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1695); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1718 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1714))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1638 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarnsPair = (fun (f : (Loader_dModules.t_Module B_dData_dList.t_List) -> (Elab_dTypes.t_DtDef B_dData_dList.t_List) -> Base_dDiag.t_Diagnostic B_dData_dList.t_List) (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (let checked = (B_dData_dPair.v_secondOf p) in (let warns = ((B_dData_dList.v_append (B_dData_dPair.v_firstOf p)) ((f (checked).f_CheckedPackage_checkedModules) (Elab_dTypes.v_dtProgDefs (checked).f_CheckedPackage_checkedProgram))) in { B_dData_dPair.f_Pair_first = warns; B_dData_dPair.f_Pair_second = { checked with f_CheckedPackage_checkedWarnings = warns } })))

# 1287 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPackageIncrementalParts = (fun (dtb_u_u1723 : string) (dtb_u_u1724 : string) (dtb_u_u1725 : string) (dtb_u_u1730 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1731 : string) (dtb_u_u1732 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1733 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1738 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1741 = ((((((((v_dtLoadPartsIncremental_u_udirect dtb_u_u1723) dtb_u_u1724) dtb_u_u1725) dtb_u_u1730) dtb_u_u1731) dtb_u_u1732) dtb_u_u1733) dtb_u_u1738) in (let dtb_u_u1743 = (match dtb_u_u1741 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1745) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1745))
  | Base_dDiag.C_Check_OkC (dtb_u_u1746) -> (match ((((v_dtIncrementalChecked dtb_u_u1730) dtb_u_u1746) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1730)) (B_dData_dPair.v_secondOf dtb_u_u1746)) dtb_u_u1732)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1730)) (B_dData_dPair.v_secondOf dtb_u_u1746)) dtb_u_u1733)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1747) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1747))
  | Base_dDiag.C_Check_OkC (dtb_u_u1748) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair (Driver_dDt_dWarn.v_unusedWarnsForPackage dtb_u_u1730)) { B_dData_dPair.f_Pair_first = (dtb_u_u1748).f_CheckedPackage_checkedWarnings; B_dData_dPair.f_Pair_second = dtb_u_u1748 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1743))))))

# 1287 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPackageIncrementalParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1741 = ((((((((v_dtLoadPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) entry) depIfaces) cleanIfaces) _u_ueffTok) in (let dtb_u_u1743 = (match dtb_u_u1741 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1745) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1745))
  | Base_dDiag.C_Check_OkC (dtb_u_u1746) -> (match ((((v_dtIncrementalChecked ctx) dtb_u_u1746) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1746)) depIfaces)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1746)) cleanIfaces)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1747) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1747))
  | Base_dDiag.C_Check_OkC (dtb_u_u1748) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair (Driver_dDt_dWarn.v_unusedWarnsForPackage ctx)) { B_dData_dPair.f_Pair_first = (dtb_u_u1748).f_CheckedPackage_checkedWarnings; B_dData_dPair.f_Pair_second = dtb_u_u1748 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1743)))

# 1520 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryPackageIncrementalParts = (fun (dtb_u_u1749 : string) (dtb_u_u1750 : string) (dtb_u_u1751 : string) (dtb_u_u1756 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1757 : string B_dData_dList.t_List) (dtb_u_u1758 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1759 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1764 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1767 = ((((((((v_dtLoadModulesPartsIncremental_u_udirect dtb_u_u1749) dtb_u_u1750) dtb_u_u1751) dtb_u_u1756) dtb_u_u1757) dtb_u_u1758) dtb_u_u1759) dtb_u_u1764) in (let dtb_u_u1769 = (match dtb_u_u1767 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1771) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1771))
  | Base_dDiag.C_Check_OkC (dtb_u_u1772) -> (match ((((v_dtIncrementalChecked dtb_u_u1756) dtb_u_u1772) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1756)) (B_dData_dPair.v_secondOf dtb_u_u1772)) dtb_u_u1758)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1756)) (B_dData_dPair.v_secondOf dtb_u_u1772)) dtb_u_u1759)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1773) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1773))
  | Base_dDiag.C_Check_OkC (dtb_u_u1774) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair (Driver_dDt_dWarn.v_unusedWarnsForLibrary dtb_u_u1756)) { B_dData_dPair.f_Pair_first = (dtb_u_u1774).f_CheckedPackage_checkedWarnings; B_dData_dPair.f_Pair_second = dtb_u_u1774 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1769))))))

# 1520 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryPackageIncrementalParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1767 = ((((((((v_dtLoadModulesPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) names) depIfaces) cleanIfaces) _u_ueffTok) in (let dtb_u_u1769 = (match dtb_u_u1767 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1771) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1771))
  | Base_dDiag.C_Check_OkC (dtb_u_u1772) -> (match ((((v_dtIncrementalChecked ctx) dtb_u_u1772) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1772)) depIfaces)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1772)) cleanIfaces)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1773) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1773))
  | Base_dDiag.C_Check_OkC (dtb_u_u1774) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair (Driver_dDt_dWarn.v_unusedWarnsForLibrary ctx)) { B_dData_dPair.f_Pair_first = (dtb_u_u1774).f_CheckedPackage_checkedWarnings; B_dData_dPair.f_Pair_second = dtb_u_u1774 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1769)))

# 1645 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarns = (fun (f : (Loader_dModules.t_Module B_dData_dList.t_List) -> (Elab_dTypes.t_DtDef B_dData_dList.t_List) -> Base_dDiag.t_Diagnostic B_dData_dList.t_List) (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> ((Base_dCommon.v_bind r) (fun (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair f) p))))))

# 1652 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering = (fun (dtb_u_u1778 : string) (dtb_u_u1779 : string) (dtb_u_u1780 : string) (dtb_u_u1785 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1786 : string) -> (Obj.repr ((fun (dtb_u_u1791 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1794 = ((((((v_dtLoad_u_udirect dtb_u_u1778) dtb_u_u1779) dtb_u_u1780) dtb_u_u1785) dtb_u_u1786) dtb_u_u1791) in (let dtb_u_u1796 = (match dtb_u_u1794 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1798) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1798))
  | Base_dDiag.C_Check_OkC (dtb_u_u1799) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dPair.v_firstOf dtb_u_u1799))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1796))))))

# 1652 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1794 = ((((((v_dtLoad_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u1796 = (match dtb_u_u1794 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1798) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1798))
  | Base_dDiag.C_Check_OkC (dtb_u_u1799) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dPair.v_firstOf dtb_u_u1799))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1796)))

# 1663 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering = (fun (dtb_u_u1800 : string) (dtb_u_u1801 : string) (dtb_u_u1802 : string) (dtb_u_u1807 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1808 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1813 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1816 = ((((((v_dtLoadModulesParts_u_udirect dtb_u_u1800) dtb_u_u1801) dtb_u_u1802) dtb_u_u1807) dtb_u_u1808) dtb_u_u1813) in (let dtb_u_u1818 = (match dtb_u_u1816 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1820) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1820))
  | Base_dDiag.C_Check_OkC (dtb_u_u1821) -> (Elab_dDriver.v_elabProgramErrors (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u1821)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1818))))))

# 1663 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1816 = ((((((v_dtLoadModulesParts_u_udirect nFs) nEnv) nProcess) ctx) names) _u_ueffTok) in (let dtb_u_u1818 = (match dtb_u_u1816 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1820) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1820))
  | Base_dDiag.C_Check_OkC (dtb_u_u1821) -> (Elab_dDriver.v_elabProgramErrors (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u1821)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1818)))

# 1675 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkDtProgramOf = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.lower") (fun (_u : int) -> (((Lowering_dProgram.v_lowerProgramOf datas) defs) globals)))) (fun (programIr : Vuna_dIr_dModel.t_IrProgram) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.gen") (fun (_u : int) -> ((Vuna_dTarget_dOcaml_dAssembly.v_checkUnitParts (Vuna_dIr_dModel.v_irProgSharedOf programIr)) (Vuna_dIr_dModel.v_irProgUnitOf programIr))))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC (0)))))))

# 132 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkDeclsWithWarns = (fun (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "decls-ready") else 0) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (_u : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (_u : int) -> decls))))) with
  | Base_dDiag.C_Check_ErrC (dtb__469) -> (Base_dDiag.C_Check_ErrC (dtb__469))
  | Base_dDiag.C_Check_OkC (dtb__470) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb__470)) (Elab_dTypes.v_dtProgDefs dtb__470)) (Elab_dTypes.v_dtProgGlobals dtb__470)) with
  | Base_dDiag.C_Check_ErrC (dtb__471) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb__471)))
  | Base_dDiag.C_Check_OkC (dtb__472) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append loaderWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings dtb__470)) (Driver_dDt_dWarn.v_warnUnusedDefsIn (Elab_dTypes.v_dtProgDefs dtb__470)))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 164 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPartsWithProgram = (fun (dtb_u_u1842 : string) (dtb_u_u1843 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u1848 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1849 = Obj.obj (dtb_u_u1843) in (let dtb_u_u1851 = (dtb_u_u1849 dtb_u_u1848) in (let dtb_u_u1853 = (match dtb_u_u1851 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1855) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1855))
  | Base_dDiag.C_Check_OkC (dtb_u_u1856) -> (let dtb_u_u1857 = (B_dData_dPair.v_secondOf dtb_u_u1856) in (let dtb_u_u1858 = (B_dData_dPair.v_firstOf dtb_u_u1856) in (let dtb_u_u1859 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u1857)) (B_dData_dPair.v_firstOf dtb_u_u1857)) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u1860 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u1861 : int) -> dtb_u_u1859))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1862) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1862))
  | Base_dDiag.C_Check_OkC (dtb_u_u1863) -> (let dtb_u_u1864 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u1865 = ((B_dData_dList.v_append dtb_u_u1858) (Elab_dTypes.v_dtProgWarnings dtb_u_u1863)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u1866 : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u1863)) (Elab_dTypes.v_dtProgDefs dtb_u_u1863)) (Elab_dTypes.v_dtProgGlobals dtb_u_u1863)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1867) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u1867)))
  | Base_dDiag.C_Check_OkC (dtb_u_u1868) -> (let dtb_u_u1869 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1865; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = dtb_u_u1863; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1857); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1857); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1865 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1853)))))))

# 164 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPartsWithProgram_u_udirect = (fun (pkg : string) (loaded : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u1849 = Obj.obj (loaded) in (let dtb_u_u1851 = (dtb_u_u1849 _u_ueffTok) in (let dtb_u_u1853 = (match dtb_u_u1851 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1855) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1855))
  | Base_dDiag.C_Check_OkC (dtb_u_u1856) -> (let dtb_u_u1857 = (B_dData_dPair.v_secondOf dtb_u_u1856) in (let dtb_u_u1858 = (B_dData_dPair.v_firstOf dtb_u_u1856) in (let dtb_u_u1859 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u1857)) (B_dData_dPair.v_firstOf dtb_u_u1857)) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u1860 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u1861 : int) -> dtb_u_u1859))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1862) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1862))
  | Base_dDiag.C_Check_OkC (dtb_u_u1863) -> (let dtb_u_u1864 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u1865 = ((B_dData_dList.v_append dtb_u_u1858) (Elab_dTypes.v_dtProgWarnings dtb_u_u1863)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u1866 : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u1863)) (Elab_dTypes.v_dtProgDefs dtb_u_u1863)) (Elab_dTypes.v_dtProgGlobals dtb_u_u1863)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1867) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u1867)))
  | Base_dDiag.C_Check_OkC (dtb_u_u1868) -> (let dtb_u_u1869 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1865; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = dtb_u_u1863; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1857); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1857); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1865 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1853))))

# 154 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckWithProgramParts = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (((((v_dtLoadPartsForCheck nFs) nEnv) nProcess) ctx) entry)))

# 154 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckWithProgramParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (((((v_dtLoadPartsForCheck nFs) nEnv) nProcess) ctx) entry))) _u_ueffTok))

# 158 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryWithProgramParts = (fun (dtb_u_u1879 : string) (dtb_u_u1880 : string) (dtb_u_u1881 : string) (dtb_u_u1886 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1887 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1892 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1895 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1886)) (((((v_dtLoadModulesParts dtb_u_u1879) dtb_u_u1880) dtb_u_u1881) dtb_u_u1886) dtb_u_u1887)) dtb_u_u1892) in (let dtb_u_u1897 = ((v_addUnusedWarns (Driver_dDt_dWarn.v_unusedWarnsForLibrary dtb_u_u1886)) dtb_u_u1895) in dtb_u_u1897))))))

# 158 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryWithProgramParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1895 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (((((v_dtLoadModulesParts nFs) nEnv) nProcess) ctx) names)) _u_ueffTok) in (let dtb_u_u1897 = ((v_addUnusedWarns (Driver_dDt_dWarn.v_unusedWarnsForLibrary ctx)) dtb_u_u1895) in dtb_u_u1897)))

# 241 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck = (fun (dtb_u_u1899 : string) (dtb_u_u1900 : string) (dtb_u_u1901 : string) (dtb_u_u1906 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1907 : string) -> (Obj.repr ((fun (dtb_u_u1912 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1915 = ((((((v_dtLoadPartsForCheck_u_udirect dtb_u_u1899) dtb_u_u1900) dtb_u_u1901) dtb_u_u1906) dtb_u_u1907) dtb_u_u1912) in (let dtb_u_u1917 = (match dtb_u_u1915 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1919) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1919))
  | Base_dDiag.C_Check_OkC (dtb_u_u1920) -> (let dtb_u_u1921 = (B_dData_dPair.v_secondOf dtb_u_u1920) in (let dtb_u_u1922 = (B_dData_dPair.v_secondOf dtb_u_u1921) in (let dtb_u_u1923 = ((v_sealOpaqueDecls dtb_u_u1922) (B_dData_dPair.v_firstOf dtb_u_u1921)) in ((v_checkDeclsWithWarns (B_dData_dPair.v_firstOf dtb_u_u1920)) dtb_u_u1923))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1917))))))

# 241 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1915 = ((((((v_dtLoadPartsForCheck_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u1917 = (match dtb_u_u1915 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1919) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1919))
  | Base_dDiag.C_Check_OkC (dtb_u_u1920) -> (let dtb_u_u1921 = (B_dData_dPair.v_secondOf dtb_u_u1920) in (let dtb_u_u1922 = (B_dData_dPair.v_secondOf dtb_u_u1921) in (let dtb_u_u1923 = ((v_sealOpaqueDecls dtb_u_u1922) (B_dData_dPair.v_firstOf dtb_u_u1921)) in ((v_checkDeclsWithWarns (B_dData_dPair.v_firstOf dtb_u_u1920)) dtb_u_u1923))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1917)))

# 878 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckOursParts = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> (let parts = (B_dData_dPair.v_secondOf resolved) in (let loaderWarns = (B_dData_dPair.v_firstOf resolved) in (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf parts)) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let depsOnly = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) <> pkgName))) modules) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) ours)) (B_dData_dPair.v_firstOf parts)) in (let termAux = ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) depsOnly) in (let start = (Driver_dDt_dElabStart.v_depStartOf deps) in ((Base_dCommon.v_bind ((((Elab_dDriver.v_elabProgramFullWithAux (B_dData_dPair.v_firstOf start)) (B_dData_dPair.v_secondOf start)) termAux) decls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas prog)) in ((Base_dCommon.v_bind (((v_checkDtProgramOf allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = warns; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = prog; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = warns } }))))))))))))))))))

# 388 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces = (fun (dtb_u_u1942 : string) (dtb_u_u1943 : string) (dtb_u_u1944 : string) (dtb_u_u1949 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1950 : string) (dtb_u_u1951 : string) (dtb_u_u1952 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let dtb_u_u1953 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1952)))) else 0) in (Obj.repr ((fun (dtb_u_u1958 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1961 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1942) dtb_u_u1949) dtb_u_u1950) dtb_u_u1951) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1952)) dtb_u_u1958) in (match dtb_u_u1961 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1962) -> (let dtb_u_u1964 = (Base_dDiag.C_Check_ErrC (dtb_u_u1962)) in dtb_u_u1964)
  | Base_dDiag.C_Check_OkC (dtb_u_u1966) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1949)) dtb_u_u1966) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1967; B_dData_dPair.f_Pair_second = dtb_u_u1968 } -> (let dtb_u_u1969 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1949)) dtb_u_u1968) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1952)) in (let dtb_u_u1970 = (if ((B_dData_dList.v_length dtb_u_u1969) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1969))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1969) = 0) then (let dtb_u_u1972 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1949)) ((v_preloadKeepOf dtb_u_u1952) dtb_u_u1968)) dtb_u_u1967) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1974) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1974))
  | Base_dDiag.C_Check_OkC (dtb_u_u1975) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1949)) (B_dData_dPair.v_secondOf dtb_u_u1975)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1952))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1976) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1976))
  | Base_dDiag.C_Check_OkC (dtb_u_u1977) -> (match (((v_dtCheckOursParts dtb_u_u1949) dtb_u_u1975) dtb_u_u1977) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1978) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1978))
  | Base_dDiag.C_Check_OkC (dtb_u_u1979) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1979)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1972) else ((Obj.magic ((((((v_dtCheckSource dtb_u_u1942) dtb_u_u1943) dtb_u_u1944) dtb_u_u1949) dtb_u_u1950) dtb_u_u1951)) dtb_u_u1958))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 388 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1953 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u1961 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u1961 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1962) -> (let dtb_u_u1964 = (Base_dDiag.C_Check_ErrC (dtb_u_u1962)) in dtb_u_u1964)
  | Base_dDiag.C_Check_OkC (dtb_u_u1966) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1966) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1967; B_dData_dPair.f_Pair_second = dtb_u_u1968 } -> (let dtb_u_u1969 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1968) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) ifaces)) in (let dtb_u_u1970 = (if ((B_dData_dList.v_length dtb_u_u1969) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1969))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1969) = 0) then (let dtb_u_u1972 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1968)) dtb_u_u1967) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1974) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1974))
  | Base_dDiag.C_Check_OkC (dtb_u_u1975) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1975)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1976) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1976))
  | Base_dDiag.C_Check_OkC (dtb_u_u1977) -> (match (((v_dtCheckOursParts ctx) dtb_u_u1975) dtb_u_u1977) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1978) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1978))
  | Base_dDiag.C_Check_OkC (dtb_u_u1979) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1979)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1972) else ((Obj.magic ((((((v_dtCheckSource nFs) nEnv) nProcess) ctx) label) source)) _u_ueffTok))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1276 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceChecked = (fun (dtb_u_u1980 : string) (dtb_u_u1981 : string) (dtb_u_u1982 : string) (dtb_u_u1987 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1988 : string) (dtb_u_u1989 : string) -> (Obj.repr ((fun (dtb_u_u1994 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1997 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u1980) dtb_u_u1987) dtb_u_u1988) dtb_u_u1989) dtb_u_u1994) in (match dtb_u_u1997 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1998) -> (let dtb_u_u2000 = (Base_dDiag.C_Check_ErrC (dtb_u_u1998)) in dtb_u_u2000)
  | Base_dDiag.C_Check_OkC (dtb_u_u2002) -> (let dtb_u_u2010 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1994) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1987)) (let dtb_u_u2012 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1987)) dtb_u_u2002) in (Obj.repr ((fun (dtb_u_u2013 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2012)))))) dtb_u_u1994))
  | _ -> failwith "DT: impossible branch"
))))))

# 1276 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceChecked_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1997 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (match dtb_u_u1997 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1998) -> (let dtb_u_u2000 = (Base_dDiag.C_Check_ErrC (dtb_u_u1998)) in dtb_u_u2000)
  | Base_dDiag.C_Check_OkC (dtb_u_u2002) -> (let dtb_u_u2010 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (let dtb_u_u2012 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u2002) in (Obj.repr ((fun (dtb_u_u2013 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2012)))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))

# 279 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckModuleFile = (fun (dtb_u_u2014 : string) (dtb_u_u2015 : string) (dtb_u_u2016 : string) (dtb_u_u2021 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2022 : string) -> (Obj.repr ((fun (dtb_u_u2027 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2030 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u2014) dtb_u_u2022) dtb_u_u2027) in (let dtb_u_u2038 = (((((((v_dtCheckSourceChecked_u_udirect dtb_u_u2014) dtb_u_u2015) dtb_u_u2016) dtb_u_u2021) dtb_u_u2022) dtb_u_u2030) dtb_u_u2027) in (let dtb_u_u2040 = (match dtb_u_u2038 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2042) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2042))
  | Base_dDiag.C_Check_OkC (dtb_u_u2043) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u2043)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2040)))))))

# 279 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckModuleFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (let dtb_u_u2030 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u2038 = (((((((v_dtCheckSourceChecked_u_udirect nFs) nEnv) nProcess) ctx) path) dtb_u_u2030) _u_ueffTok) in (let dtb_u_u2040 = (match dtb_u_u2038 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2042) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2042))
  | Base_dDiag.C_Check_OkC (dtb_u_u2043) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u2043)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2040))))

# 1490 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPackageWithIfacesParts = (fun (dtb_u_u2044 : string) (dtb_u_u2045 : string) (dtb_u_u2046 : string) (dtb_u_u2051 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2052 : string) (dtb_u_u2053 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2058 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2061 = (((((((v_dtLoadPartsWithIfaces_u_udirect dtb_u_u2044) dtb_u_u2045) dtb_u_u2046) dtb_u_u2051) dtb_u_u2052) dtb_u_u2053) dtb_u_u2058) in (let dtb_u_u2063 = (match dtb_u_u2061 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2065) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2065))
  | Base_dDiag.C_Check_OkC (dtb_u_u2066) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2051)) (B_dData_dPair.v_secondOf dtb_u_u2066)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u2053))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2067) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2067))
  | Base_dDiag.C_Check_OkC (dtb_u_u2068) -> ((Base_dCommon.v_bind (((v_dtCheckOursParts dtb_u_u2051) dtb_u_u2066) dtb_u_u2068)) (fun (dtb_u_u2069 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair (Driver_dDt_dWarn.v_unusedWarnsForPackage dtb_u_u2051)) dtb_u_u2069)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2063))))))

# 1490 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPackageWithIfacesParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2061 = (((((((v_dtLoadPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) entry) ifaces) _u_ueffTok) in (let dtb_u_u2063 = (match dtb_u_u2061 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2065) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2065))
  | Base_dDiag.C_Check_OkC (dtb_u_u2066) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u2066)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2067) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2067))
  | Base_dDiag.C_Check_OkC (dtb_u_u2068) -> ((Base_dCommon.v_bind (((v_dtCheckOursParts ctx) dtb_u_u2066) dtb_u_u2068)) (fun (dtb_u_u2069 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair (Driver_dDt_dWarn.v_unusedWarnsForPackage ctx)) dtb_u_u2069)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2063)))

# 1533 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryPackageWithIfacesParts = (fun (dtb_u_u2070 : string) (dtb_u_u2071 : string) (dtb_u_u2072 : string) (dtb_u_u2077 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2078 : string B_dData_dList.t_List) (dtb_u_u2079 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2084 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2087 = (((((((v_dtLoadModulesPartsWithIfaces_u_udirect dtb_u_u2070) dtb_u_u2071) dtb_u_u2072) dtb_u_u2077) dtb_u_u2078) dtb_u_u2079) dtb_u_u2084) in (let dtb_u_u2089 = (match dtb_u_u2087 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2091) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2091))
  | Base_dDiag.C_Check_OkC (dtb_u_u2092) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2077)) (B_dData_dPair.v_secondOf dtb_u_u2092)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u2079))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2093) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2093))
  | Base_dDiag.C_Check_OkC (dtb_u_u2094) -> ((Base_dCommon.v_bind (((v_dtCheckOursParts dtb_u_u2077) dtb_u_u2092) dtb_u_u2094)) (fun (dtb_u_u2095 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair (Driver_dDt_dWarn.v_unusedWarnsForLibrary dtb_u_u2077)) dtb_u_u2095)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2089))))))

# 1533 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryPackageWithIfacesParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2087 = (((((((v_dtLoadModulesPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) names) ifaces) _u_ueffTok) in (let dtb_u_u2089 = (match dtb_u_u2087 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2091) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2091))
  | Base_dDiag.C_Check_OkC (dtb_u_u2092) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u2092)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2093) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2093))
  | Base_dDiag.C_Check_OkC (dtb_u_u2094) -> ((Base_dCommon.v_bind (((v_dtCheckOursParts ctx) dtb_u_u2092) dtb_u_u2094)) (fun (dtb_u_u2095 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair (Driver_dDt_dWarn.v_unusedWarnsForLibrary ctx)) dtb_u_u2095)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2089)))

# 67 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedProgram = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__523; f_CheckedPackage_checkedModules = dtb__524; f_CheckedPackage_checkedEntryDecls = dtb__525; f_CheckedPackage_checkedInherited = dtb__526; f_CheckedPackage_checkedWarnings = dtb__527 } -> dtb__523
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedModules = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__528; f_CheckedPackage_checkedModules = dtb__529; f_CheckedPackage_checkedEntryDecls = dtb__530; f_CheckedPackage_checkedInherited = dtb__531; f_CheckedPackage_checkedWarnings = dtb__532 } -> dtb__529
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedEntryDecls = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__533; f_CheckedPackage_checkedModules = dtb__534; f_CheckedPackage_checkedEntryDecls = dtb__535; f_CheckedPackage_checkedInherited = dtb__536; f_CheckedPackage_checkedWarnings = dtb__537 } -> dtb__535
  | _ -> failwith "DT: impossible branch"
))

# 72 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedInherited = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__538; f_CheckedPackage_checkedModules = dtb__539; f_CheckedPackage_checkedEntryDecls = dtb__540; f_CheckedPackage_checkedInherited = dtb__541; f_CheckedPackage_checkedWarnings = dtb__542 } -> dtb__541
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedWarnings = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__543; f_CheckedPackage_checkedModules = dtb__544; f_CheckedPackage_checkedEntryDecls = dtb__545; f_CheckedPackage_checkedInherited = dtb__546; f_CheckedPackage_checkedWarnings = dtb__547 } -> dtb__547
  | _ -> failwith "DT: impossible branch"
))

# 558 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaId = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__548; f_GenMeta_genMetaName = dtb__549; f_GenMeta_genMetaKind = dtb__550 } -> dtb__548
  | _ -> failwith "DT: impossible branch"
))

# 559 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaName = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__551; f_GenMeta_genMetaName = dtb__552; f_GenMeta_genMetaKind = dtb__553 } -> dtb__552
  | _ -> failwith "DT: impossible branch"
))

# 560 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaKind = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__554; f_GenMeta_genMetaName = dtb__555; f_GenMeta_genMetaKind = dtb__556 } -> dtb__556
  | _ -> failwith "DT: impossible branch"
))

# 984 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheKey = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__557; f_AuxCache_auxCacheDecls = dtb__558; f_AuxCache_auxCacheStart = dtb__559; f_AuxCache_auxCacheDepCps = dtb__560; f_AuxCache_auxCacheCleanCps = dtb__561 } -> dtb__557
  | _ -> failwith "DT: impossible branch"
))

# 985 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheDecls = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__562; f_AuxCache_auxCacheDecls = dtb__563; f_AuxCache_auxCacheStart = dtb__564; f_AuxCache_auxCacheDepCps = dtb__565; f_AuxCache_auxCacheCleanCps = dtb__566 } -> dtb__563
  | _ -> failwith "DT: impossible branch"
))

# 986 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheStart = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__567; f_AuxCache_auxCacheDecls = dtb__568; f_AuxCache_auxCacheStart = dtb__569; f_AuxCache_auxCacheDepCps = dtb__570; f_AuxCache_auxCacheCleanCps = dtb__571 } -> dtb__569
  | _ -> failwith "DT: impossible branch"
))

# 987 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheDepCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__572; f_AuxCache_auxCacheDecls = dtb__573; f_AuxCache_auxCacheStart = dtb__574; f_AuxCache_auxCacheDepCps = dtb__575; f_AuxCache_auxCacheCleanCps = dtb__576 } -> dtb__575
  | _ -> failwith "DT: impossible branch"
))

# 988 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheCleanCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__577; f_AuxCache_auxCacheDecls = dtb__578; f_AuxCache_auxCacheStart = dtb__579; f_AuxCache_auxCacheDepCps = dtb__580; f_AuxCache_auxCacheCleanCps = dtb__581 } -> dtb__581
  | _ -> failwith "DT: impossible branch"
))

# 1021 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartEc = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__582; f_DtIncrSetup_dsStartGlobals = dtb__583; f_DtIncrSetup_dsTermAux = dtb__584; f_DtIncrSetup_dsTermRecords = dtb__585; f_DtIncrSetup_dsPrepared = dtb__586; f_DtIncrSetup_dsDecls = dtb__587; f_DtIncrSetup_dsWarns = dtb__588; f_DtIncrSetup_dsDepCps = dtb__589; f_DtIncrSetup_dsCleanCps = dtb__590; f_DtIncrSetup_dsNext = dtb__591 } -> dtb__582
  | _ -> failwith "DT: impossible branch"
))

# 1022 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartGlobals = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__592; f_DtIncrSetup_dsStartGlobals = dtb__593; f_DtIncrSetup_dsTermAux = dtb__594; f_DtIncrSetup_dsTermRecords = dtb__595; f_DtIncrSetup_dsPrepared = dtb__596; f_DtIncrSetup_dsDecls = dtb__597; f_DtIncrSetup_dsWarns = dtb__598; f_DtIncrSetup_dsDepCps = dtb__599; f_DtIncrSetup_dsCleanCps = dtb__600; f_DtIncrSetup_dsNext = dtb__601 } -> dtb__593
  | _ -> failwith "DT: impossible branch"
))

# 1023 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsTermAux = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__602; f_DtIncrSetup_dsStartGlobals = dtb__603; f_DtIncrSetup_dsTermAux = dtb__604; f_DtIncrSetup_dsTermRecords = dtb__605; f_DtIncrSetup_dsPrepared = dtb__606; f_DtIncrSetup_dsDecls = dtb__607; f_DtIncrSetup_dsWarns = dtb__608; f_DtIncrSetup_dsDepCps = dtb__609; f_DtIncrSetup_dsCleanCps = dtb__610; f_DtIncrSetup_dsNext = dtb__611 } -> dtb__604
  | _ -> failwith "DT: impossible branch"
))

# 1024 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsTermRecords = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__612; f_DtIncrSetup_dsStartGlobals = dtb__613; f_DtIncrSetup_dsTermAux = dtb__614; f_DtIncrSetup_dsTermRecords = dtb__615; f_DtIncrSetup_dsPrepared = dtb__616; f_DtIncrSetup_dsDecls = dtb__617; f_DtIncrSetup_dsWarns = dtb__618; f_DtIncrSetup_dsDepCps = dtb__619; f_DtIncrSetup_dsCleanCps = dtb__620; f_DtIncrSetup_dsNext = dtb__621 } -> dtb__615
  | _ -> failwith "DT: impossible branch"
))

# 1025 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsPrepared = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__622; f_DtIncrSetup_dsStartGlobals = dtb__623; f_DtIncrSetup_dsTermAux = dtb__624; f_DtIncrSetup_dsTermRecords = dtb__625; f_DtIncrSetup_dsPrepared = dtb__626; f_DtIncrSetup_dsDecls = dtb__627; f_DtIncrSetup_dsWarns = dtb__628; f_DtIncrSetup_dsDepCps = dtb__629; f_DtIncrSetup_dsCleanCps = dtb__630; f_DtIncrSetup_dsNext = dtb__631 } -> dtb__626
  | _ -> failwith "DT: impossible branch"
))

# 1026 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDecls = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__632; f_DtIncrSetup_dsStartGlobals = dtb__633; f_DtIncrSetup_dsTermAux = dtb__634; f_DtIncrSetup_dsTermRecords = dtb__635; f_DtIncrSetup_dsPrepared = dtb__636; f_DtIncrSetup_dsDecls = dtb__637; f_DtIncrSetup_dsWarns = dtb__638; f_DtIncrSetup_dsDepCps = dtb__639; f_DtIncrSetup_dsCleanCps = dtb__640; f_DtIncrSetup_dsNext = dtb__641 } -> dtb__637
  | _ -> failwith "DT: impossible branch"
))

# 1027 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsWarns = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__642; f_DtIncrSetup_dsStartGlobals = dtb__643; f_DtIncrSetup_dsTermAux = dtb__644; f_DtIncrSetup_dsTermRecords = dtb__645; f_DtIncrSetup_dsPrepared = dtb__646; f_DtIncrSetup_dsDecls = dtb__647; f_DtIncrSetup_dsWarns = dtb__648; f_DtIncrSetup_dsDepCps = dtb__649; f_DtIncrSetup_dsCleanCps = dtb__650; f_DtIncrSetup_dsNext = dtb__651 } -> dtb__648
  | _ -> failwith "DT: impossible branch"
))

# 1028 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDepCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__652; f_DtIncrSetup_dsStartGlobals = dtb__653; f_DtIncrSetup_dsTermAux = dtb__654; f_DtIncrSetup_dsTermRecords = dtb__655; f_DtIncrSetup_dsPrepared = dtb__656; f_DtIncrSetup_dsDecls = dtb__657; f_DtIncrSetup_dsWarns = dtb__658; f_DtIncrSetup_dsDepCps = dtb__659; f_DtIncrSetup_dsCleanCps = dtb__660; f_DtIncrSetup_dsNext = dtb__661 } -> dtb__659
  | _ -> failwith "DT: impossible branch"
))

# 1029 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsCleanCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__662; f_DtIncrSetup_dsStartGlobals = dtb__663; f_DtIncrSetup_dsTermAux = dtb__664; f_DtIncrSetup_dsTermRecords = dtb__665; f_DtIncrSetup_dsPrepared = dtb__666; f_DtIncrSetup_dsDecls = dtb__667; f_DtIncrSetup_dsWarns = dtb__668; f_DtIncrSetup_dsDepCps = dtb__669; f_DtIncrSetup_dsCleanCps = dtb__670; f_DtIncrSetup_dsNext = dtb__671 } -> dtb__670
  | _ -> failwith "DT: impossible branch"
))

# 1030 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsNext = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__672; f_DtIncrSetup_dsStartGlobals = dtb__673; f_DtIncrSetup_dsTermAux = dtb__674; f_DtIncrSetup_dsTermRecords = dtb__675; f_DtIncrSetup_dsPrepared = dtb__676; f_DtIncrSetup_dsDecls = dtb__677; f_DtIncrSetup_dsWarns = dtb__678; f_DtIncrSetup_dsDepCps = dtb__679; f_DtIncrSetup_dsCleanCps = dtb__680; f_DtIncrSetup_dsNext = dtb__681 } -> dtb__681
  | _ -> failwith "DT: impossible branch"
))

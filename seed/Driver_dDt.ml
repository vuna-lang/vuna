open Vuna_runtime
type t_CheckedPackage = { f_CheckedPackage_checkedProgram : Elab_dTypes.t_DtProgram; f_CheckedPackage_checkedModules : Loader_dModules.t_Module B_dData_dList.t_List; f_CheckedPackage_checkedEntryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_CheckedPackage_checkedInherited : string B_dData_dList.t_List; f_CheckedPackage_checkedWarnings : Base_dDiag.t_Diagnostic B_dData_dList.t_List }
and t_GenMeta = { f_GenMeta_genMetaId : int; f_GenMeta_genMetaName : string; f_GenMeta_genMetaKind : Core_dTerm.t_Term }
and t_AuxCache = { f_AuxCache_auxCacheKey : string; f_AuxCache_auxCacheDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_AuxCache_auxCacheStart : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair; f_AuxCache_auxCacheDepCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_AuxCache_auxCacheCleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List }
and t_DtIncrSetup = { f_DtIncrSetup_dsStartEc : Elab_dTypes.t_Ec; f_DtIncrSetup_dsStartGlobals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List; f_DtIncrSetup_dsTermRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List; f_DtIncrSetup_dsPrepared : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List; f_DtIncrSetup_dsDepCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_DtIncrSetup_dsCleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_DtIncrSetup_dsNext : t_AuxCache B_dData_dMaybe.t_Maybe }

# 80 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtProjectDecls = (fun (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) -> ((Loader_dModules.v_moduleTopoDecls (B_dData_dPair.v_firstOf parts)) (B_dData_dPair.v_secondOf parts)))

# 84 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoad = (fun (dtb_u_u2 : string) (dtb_u_u3 : string) (dtb_u_u4 : string) (dtb_u_u9 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u10 : string) -> (let dtb_u_u11 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-start") else 0) in (Obj.repr ((fun (dtb_u_u16 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u19 = ((((Loader_dFlatten.v_loadProject_u_udirect dtb_u_u2) dtb_u_u9) dtb_u_u10) dtb_u_u16) in (let dtb_u_u21 = (match dtb_u_u19 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u23) -> (Base_dDiag.C_Check_ErrC (dtb_u_u23))
  | Base_dDiag.C_Check_OkC (dtb_u_u24) -> (let dtb_u_u25 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-modules-done") else 0) in (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u9)) dtb_u_u24) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u26) -> (Base_dDiag.C_Check_ErrC (dtb_u_u26))
  | Base_dDiag.C_Check_OkC (dtb_u_u27) -> (let dtb_u_u28 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "resolve-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u27)); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_firstOf dtb_u_u27) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u21)))))))

# 84 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoad_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u11 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-start") else 0) in (let dtb_u_u19 = ((((Loader_dFlatten.v_loadProject_u_udirect nFs) ctx) entry) _u_ueffTok) in (let dtb_u_u21 = (match dtb_u_u19 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u23) -> (Base_dDiag.C_Check_ErrC (dtb_u_u23))
  | Base_dDiag.C_Check_OkC (dtb_u_u24) -> (let dtb_u_u25 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-modules-done") else 0) in (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u24) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u26) -> (Base_dDiag.C_Check_ErrC (dtb_u_u26))
  | Base_dDiag.C_Check_OkC (dtb_u_u27) -> (let dtb_u_u28 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "resolve-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u27)); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_firstOf dtb_u_u27) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u21))))

# 109 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadPartsForCheck = (fun (dtb_u_u29 : string) (dtb_u_u30 : string) (dtb_u_u31 : string) (dtb_u_u36 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u37 : string) -> (Obj.repr ((fun (dtb_u_u42 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u45 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u42) in (let dtb_u_u53 = ((((Loader_dFlatten.v_loadProject_u_udirect dtb_u_u29) dtb_u_u36) dtb_u_u37) dtb_u_u42) in (match dtb_u_u53 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u54) -> (let dtb_u_u56 = (Base_dDiag.C_Check_ErrC (dtb_u_u54)) in dtb_u_u56)
  | Base_dDiag.C_Check_OkC (dtb_u_u58) -> (let dtb_u_u66 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u42) in (let dtb_u_u68 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u36)) dtb_u_u58) in dtb_u_u68))
  | _ -> failwith "DT: impossible branch"
)))))))

# 109 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadPartsForCheck_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u45 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u53 = ((((Loader_dFlatten.v_loadProject_u_udirect nFs) ctx) entry) _u_ueffTok) in (match dtb_u_u53 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u54) -> (let dtb_u_u56 = (Base_dDiag.C_Check_ErrC (dtb_u_u54)) in dtb_u_u56)
  | Base_dDiag.C_Check_OkC (dtb_u_u58) -> (let dtb_u_u66 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u68 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u58) in dtb_u_u68))
  | _ -> failwith "DT: impossible branch"
))))

# 121 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadModulesParts = (fun (dtb_u_u70 : string) (dtb_u_u71 : string) (dtb_u_u72 : string) (dtb_u_u77 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u78 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u83 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u86 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u83) in (let dtb_u_u94 = ((((Loader_dFlatten.v_loadProjectModules_u_udirect dtb_u_u70) dtb_u_u77) dtb_u_u78) dtb_u_u83) in (match dtb_u_u94 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u95) -> (let dtb_u_u97 = (Base_dDiag.C_Check_ErrC (dtb_u_u95)) in dtb_u_u97)
  | Base_dDiag.C_Check_OkC (dtb_u_u99) -> (let dtb_u_u107 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u83) in (let dtb_u_u109 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u77)) dtb_u_u99) in dtb_u_u109))
  | _ -> failwith "DT: impossible branch"
)))))))

# 121 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadModulesParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u86 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u94 = ((((Loader_dFlatten.v_loadProjectModules_u_udirect nFs) ctx) names) _u_ueffTok) in (match dtb_u_u94 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u95) -> (let dtb_u_u97 = (Base_dDiag.C_Check_ErrC (dtb_u_u95)) in dtb_u_u97)
  | Base_dDiag.C_Check_OkC (dtb_u_u99) -> (let dtb_u_u107 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u109 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u99) in dtb_u_u109))
  | _ -> failwith "DT: impossible branch"
))))

# 231 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealSpan = { Base_dSource.f_Span_spanFile = "<seal>"; Base_dSource.f_Span_spanStartLine = 1; Base_dSource.f_Span_spanStartCol = 1; Base_dSource.f_Span_spanEndLine = 1; Base_dSource.f_Span_spanEndCol = 1; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }

# 234 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_opaqueSigType = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__22, dtb__23) -> (match dtb__22 with
  | Frontend_dAst.C_Decl_DSig (dtb__24, dtb__25, dtb__26, dtb__27) -> (if (dtb__24 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__26)) else ((v_opaqueSigType mc0) dtb__23))
  | _ -> ((v_opaqueSigType mc0) dtb__23)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 222 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealDeclOf = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (name : string) -> (let ty = (match ((v_opaqueSigType name) decls) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__28) -> dtb__28
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar ("Type", (Frontend_dAst.v_detachedNodeRef v_sealSpan)))
  | _ -> failwith "DT: impossible branch"
) in (Frontend_dAst.C_Decl_DAxiom (("vuna_seal_" ^ name), ty, (Frontend_dAst.v_detachedNodeRef v_sealSpan)))))

# 211 "Vuna/Compiler/Driver/Dt.vuna"
let[@tail_mod_cons] rec v_sealAbstractAfter = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__29, dtb__30) -> (match dtb__29 with
  | Frontend_dAst.C_Decl_DFun (dtb__31, dtb__32, dtb__33, dtb__34) -> (if ((B_dData_dList.v_memName dtb__31) mc1) then (B_dData_dList.C_List__x58__x58_ (dtb__29, (B_dData_dList.C_List__x58__x58_ (((v_sealDeclOf (B_dData_dList.C_List__x58__x58_ (dtb__29, dtb__30))) dtb__31), ((v_sealAbstractAfter dtb__30) mc1))))) else (B_dData_dList.C_List__x58__x58_ (dtb__29, ((v_sealAbstractAfter dtb__30) mc1))))
  | _ -> (B_dData_dList.C_List__x58__x58_ (dtb__29, ((v_sealAbstractAfter dtb__30) mc1)))
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 201 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealModule = (fun (m : Loader_dModules.t_Module) -> (let decls = (Loader_dModules.v_moduleDeclsOf m) in (let names = (Loader_dModules.v_moduleOpaqueOf m) in (let abstracts = ((B_dData_dList.v_map Loader_dFlatten.v_opaqueBaseName) ((B_dData_dList.v_filter Loader_dFlatten.v_isAbstractOpaqueName) names)) in (let opaques = ((B_dData_dList.v_map Loader_dFlatten.v_opaqueBaseName) ((B_dData_dList.v_filter (fun (n : string) -> (B_dData_dBool.v_not (Loader_dFlatten.v_isAbstractOpaqueName n)))) names)) in (let body = ((v_sealAbstractAfter decls) abstracts) in ((B_dData_dList.v_append body) ((B_dData_dList.v_map (v_sealDeclOf decls)) opaques))))))))

# 197 "Vuna/Compiler/Driver/Dt.vuna"
let v_sealOpaqueDecls = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) (Loader_dModules.v_moduleTopoOrder modules))) entryDecls))

# 270 "Vuna/Compiler/Driver/Dt.vuna"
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

# 263 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFileHasModuleHeader = (fun (dtb_u_u153 : string) (dtb_u_u154 : string) (dtb_u_u155 : string) (dtb_u_u160 : string) -> (Obj.repr ((fun (dtb_u_u165 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u168 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u153) dtb_u_u160) dtb_u_u165) in (let dtb_u_u170 = ((v_dtSourceHasModuleHeader dtb_u_u160) dtb_u_u168) in dtb_u_u170))))))

# 263 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFileHasModuleHeader_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (path : string) _u_ueffTok -> (let dtb_u_u168 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u170 = ((v_dtSourceHasModuleHeader path) dtb_u_u168) in dtb_u_u170)))

# 292 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalFile = (fun (dtb_u_u172 : string) (dtb_u_u173 : string) (dtb_u_u174 : string) (dtb_u_u179 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u180 : string) -> (Obj.repr ((fun (dtb_u_u185 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u188 = ((((((v_dtLoadPartsForCheck_u_udirect dtb_u_u172) dtb_u_u173) dtb_u_u174) dtb_u_u179) dtb_u_u180) dtb_u_u185) in (let dtb_u_u190 = (match dtb_u_u188 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u192) -> (Base_dDiag.C_Check_ErrC (dtb_u_u192))
  | Base_dDiag.C_Check_OkC (dtb_u_u193) -> (let dtb_u_u194 = (B_dData_dPair.v_secondOf dtb_u_u193) in (let dtb_u_u195 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u194)) (B_dData_dPair.v_firstOf dtb_u_u194)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u195)) Driver_dDt_dInterp.v_evalDtMain)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u190))))))

# 292 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u188 = ((((((v_dtLoadPartsForCheck_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u190 = (match dtb_u_u188 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u192) -> (Base_dDiag.C_Check_ErrC (dtb_u_u192))
  | Base_dDiag.C_Check_OkC (dtb_u_u193) -> (let dtb_u_u194 = (B_dData_dPair.v_secondOf dtb_u_u193) in (let dtb_u_u195 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u194)) (B_dData_dPair.v_firstOf dtb_u_u194)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u195)) Driver_dDt_dInterp.v_evalDtMain)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u190)))

# 360 "Vuna/Compiler/Driver/Dt.vuna"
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

# 360 "Vuna/Compiler/Driver/Dt.vuna"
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

# 381 "Vuna/Compiler/Driver/Dt.vuna"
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

# 316 "Vuna/Compiler/Driver/Dt.vuna"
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

# 316 "Vuna/Compiler/Driver/Dt.vuna"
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

# 335 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExpr = (fun (dtb_u_u619 : string) (dtb_u_u620 : string) (dtb_u_u621 : string) (dtb_u_u626 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u627 : string) (dtb_u_u628 : string) -> (Obj.repr ((fun (dtb_u_u633 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u636 = (((((((v_replProgramFull_u_udirect dtb_u_u619) dtb_u_u620) dtb_u_u621) dtb_u_u626) dtb_u_u627) dtb_u_u628) dtb_u_u633) in (let dtb_u_u638 = (match dtb_u_u636 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u640) -> (Base_dDiag.C_Check_ErrC (dtb_u_u640))
  | Base_dDiag.C_Check_OkC (dtb_u_u641) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf dtb_u_u641)) (B_dData_dPair.v_secondOf dtb_u_u641))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u638))))))

# 335 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExpr_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u636 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u638 = (match dtb_u_u636 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u640) -> (Base_dDiag.C_Check_ErrC (dtb_u_u640))
  | Base_dDiag.C_Check_OkC (dtb_u_u641) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf dtb_u_u641)) (B_dData_dPair.v_secondOf dtb_u_u641))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u638)))

# 348 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfo = (fun (dtb_u_u642 : string) (dtb_u_u643 : string) (dtb_u_u644 : string) (dtb_u_u649 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u650 : string) (dtb_u_u651 : string) -> (Obj.repr ((fun (dtb_u_u656 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u659 = (((((((v_replProgramFull_u_udirect dtb_u_u642) dtb_u_u643) dtb_u_u644) dtb_u_u649) dtb_u_u650) dtb_u_u651) dtb_u_u656) in (let dtb_u_u661 = (match dtb_u_u659 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u663) -> (Base_dDiag.C_Check_ErrC (dtb_u_u663))
  | Base_dDiag.C_Check_OkC (dtb_u_u664) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf dtb_u_u664)) (B_dData_dPair.v_secondOf dtb_u_u664))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u661))))))

# 348 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfo_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u659 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u661 = (match dtb_u_u659 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u663) -> (Base_dDiag.C_Check_ErrC (dtb_u_u663))
  | Base_dDiag.C_Check_OkC (dtb_u_u664) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf dtb_u_u664)) (B_dData_dPair.v_secondOf dtb_u_u664))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u661)))

# 869 "Vuna/Compiler/Driver/Dt.vuna"
let v_cachedNamesOne = (fun (cp : Driver_dCache.t_CachedProgram) -> ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) (Driver_dCache.v_cachedDatas cp))) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_map Elab_dTypes.v_dtCtorName) (Elab_dTypes.v_dtDataCtors d)))) (Driver_dCache.v_cachedDatas cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Driver_dCache.v_cachedDefs cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dPair.v_firstOf) (Driver_dCache.v_cachedGlobals cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Driver_dCache.v_cachedInsts cp))) ((B_dData_dList.v_map Elab_dTypes.v_dtClassName) (Driver_dCache.v_cachedClasses cp))))))))

# 866 "Vuna/Compiler/Driver/Dt.vuna"
let v_cachedNamesOf = (fun (progs : Driver_dCache.t_CachedProgram B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap v_cachedNamesOne) progs))

# 937 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabFullWithPrepared = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (termRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Elab_dRecords.v_prepareDeclsWithRecords termRecords) ((Elab_dDriver.v_maybeAddHasFieldInstances startGlobals) decls))) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__254; B_dData_dPair.f_Pair_second = dtb__255 } -> ((Base_dCommon.v_bind (Elab_dDerive.v_expandDerivings dtb__255)) (fun (ds2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((((Elab_dDriver.v_elabProgramGoWithAux startEc) startGlobals) dtb__254) (Driver_dOwner.v_terminationContext preparedAux)) ds2)))
  | _ -> failwith "DT: impossible branch"
))))

# 959 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxKeyOne = (fun (m : Driver_dIface.t_ModuleIface) -> (String.concat "" [(Driver_dIface.v_miNameOf m); ":"; (Driver_dIface.v_miIfaceHashOf m)]))

# 962 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtAuxKey = (fun (pkg : string) (deps : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (string_of_int (Driver_dIface.v_hashTextStrong (String.concat "" ["aux|"; pkg; "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) deps)); "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) clean))]))))

# 967 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtAuxOfCache = (fun (mc0 : string) (mc1 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__256) -> (if ((dtb__256).f_AuxCache_auxCacheKey = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__256)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 419 "Vuna/Compiler/Driver/Dt.vuna"
let v_replCheckPartsAux = (fun (start : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) (pkgName : string) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf parts)) in (let oursOnly = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_miRecordsOf) ifaces) in (let ownDecls = ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) oursOnly) in (let sourceDecls = ((B_dData_dList.v_append ownDecls) (B_dData_dPair.v_firstOf parts)) in (let key = (((v_dtAuxKey pkgName) ifaces) B_dData_dList.C_List_Nil) in (let cacheable = ((B_dData_dList.v_length ifaces) > 0) in (let cachedDecls = (if cacheable then ((v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let prepared = (match cachedDecls with
  | B_dData_dMaybe.C_Maybe_Just (dtb__257) -> (Base_dDiag.C_Check_OkC ((dtb__257).f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_concatMap Driver_dIface.v_miPreparedOf) ifaces)))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (v_splitReplExpr sourceDecls)) (fun (p : (Frontend_dAst.t_Decl B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair) -> ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (B_dData_dPair.v_firstOf start)) (B_dData_dPair.v_secondOf start)) termRecords) preparedAux) (B_dData_dPair.v_firstOf p))) (fun (prog : Elab_dTypes.t_DtProgram) -> (let depDatas = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps) in (let depDefs = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps) in (let depGlobals = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) deps) in (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append depDatas) (Elab_dTypes.v_dtProgDatas prog)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append depDefs) (Elab_dTypes.v_dtProgDefs prog)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append depGlobals) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = { B_dData_dPair.f_Pair_first = assembled; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf p) }; B_dData_dPair.f_Pair_second = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ f_AuxCache_auxCacheKey = key; f_AuxCache_auxCacheDecls = preparedAux; f_AuxCache_auxCacheStart = { B_dData_dPair.f_Pair_first = Elab_dTypes.v_ecEmpty; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }; f_AuxCache_auxCacheDepCps = B_dData_dList.C_List_Nil; f_AuxCache_auxCacheCleanCps = B_dData_dList.C_List_Nil })) else B_dData_dMaybe.C_Maybe_Nothing) }))))))))))))))))))))))

# 1000 "Vuna/Compiler/Driver/Dt.vuna"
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

# 1067 "Vuna/Compiler/Driver/Dt.vuna"
let v_incrementalUnusedWarns = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__262) -> ((B_dData_dList.v_filter (fun (d : Base_dDiag.t_Diagnostic) -> ((Base_dDiag.v_diagFileOf d) = dtb__262))) (Driver_dDt_dWarn.v_warnUnusedDefsIn mc1))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1073 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsIncrementalCore = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.setup") (fun (_u : int) -> (((((v_dtIncrementalSetup ctx) resolved) depIfaces) cleanIfaces) cache)))) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.elab") (fun (_u : int) -> ((((Elab_dDriver.v_elabGoalsWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsDecls)))) (fun (gs : Elab_dDriver.t_DtGoalInfo B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = gs; B_dData_dPair.f_Pair_second = (s).f_DtIncrSetup_dsNext })))))))

# 1131 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckScoped = (fun (allDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (unitDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((Lowering_dEnv.v_mkLwEnv allDatas) defs) globals) "")) (fun (env : Lowering_dEnv.t_LwEnv) -> ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.lower") (fun (_u : int) -> (((Lowering_dProgram.v_lowerUnitOf env) ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) defs)) ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) unitDatas))))) (fun (unitIr : Vuna_dIr_dModel.t_IrUnit) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.gen") (fun (_u : int) -> ((Vuna_dTarget_dOcaml_dAssembly.v_checkUnitParts (Lowering_dEnv.v_lwEnvShared env)) unitIr)))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC (0)))))))))))

# 1086 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFinishPackageScoped = (fun (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (next : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) cleanCps)) (Elab_dTypes.v_dtProgDefs prog))); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) cleanCps)) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (let checked = { f_CheckedPackage_checkedProgram = assembled; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf depCps); f_CheckedPackage_checkedWarnings = warns } in (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in ((Base_dCommon.v_bind ((((v_dtCheckScoped allDatas) (Elab_dTypes.v_dtProgDatas prog)) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dMaybe.C_Maybe_Just (checked)); B_dData_dPair.f_Pair_second = next })))))))))

# 1112 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFinishScoped = (fun (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in (let newDatas = (Elab_dTypes.v_dtProgDatas prog) in (let newDefs = (Elab_dTypes.v_dtProgDefs prog) in ((Base_dCommon.v_bind ((((v_dtCheckScoped allDatas) newDatas) newDefs) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dPair.f_Pair_second = cache }))))))))

# 1051 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalCheckedCore = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind (((((v_dtIncrementalSetup ctx) resolved) depIfaces) cleanIfaces) cache)) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsPrepared) (s).f_DtIncrSetup_dsDecls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let warns = ((B_dData_dList.v_append (s).f_DtIncrSetup_dsWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings prog)) ((v_incrementalUnusedWarns unusedFile) (Elab_dTypes.v_dtProgDefs prog)))) in ((Base_dCommon.v_bind (if needPackage then ((((((v_dtFinishPackageScoped (s).f_DtIncrSetup_dsWarns) (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (B_dData_dPair.v_secondOf resolved)) (s).f_DtIncrSetup_dsNext) else ((((v_dtFinishScoped (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (s).f_DtIncrSetup_dsNext))) (fun (r : (t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = warns; B_dData_dPair.f_Pair_second = r }))))))))))

# 971 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalChecked = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((((v_dtIncrementalCheckedCore ctx) resolved) depIfaces) cleanIfaces) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing)) (fun (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (t_CheckedPackage B_dData_dMaybe.t_Maybe, t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (match (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf r)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__263) -> (Base_dDiag.C_Check_OkC (dtb__263))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "incremental check produced no package")
  | _ -> failwith "DT: impossible branch"
))))

# 1264 "Vuna/Compiler/Driver/Dt.vuna"
let v_findModuleNameField = (fun (i : Frontend_dAst.t_Import) -> (i).Frontend_dAst.f_Import_importName)

# 1269 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findModuleIface = (fun (mc0 : string) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__264, dtb__265) -> (if ((Driver_dIface.v_miNameOf dtb__264) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__264)) else ((v_findModuleIface mc0) dtb__265))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1274 "Vuna/Compiler/Driver/Dt.vuna"
let v_ownersOfModule = (fun (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (m : Loader_dModules.t_Module) -> (match ((v_findModuleIface (Loader_dModules.v_moduleNameOf m)) ifaces) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__266) -> ((Driver_dOwner.v_unitOwnersOfCached (Loader_dModules.v_moduleNameOf m)) (Driver_dIface.v_miCachedOf dtb__266))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Driver_dOwner.v_unitOwnersOfDecls (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleDeclsOf m))
  | _ -> failwith "DT: impossible branch"
))

# 1280 "Vuna/Compiler/Driver/Dt.vuna"
let v_unitOwnersOfModules = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> ((B_dData_dList.v_map (v_ownersOfModule ifaces)) modules))

# 1285 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let roots = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextRoots ctx)) in (let cdir = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in (((((((Driver_dSplitGen.v_generateDtSplitProgram moduleParts) entryDecls) prog) printResult) roots) cdir) extraDefLocs)))))

# 1285 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u826 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextRoots ctx)) in (let dtb_u_u827 = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let dtb_u_u828 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in ((Obj.magic (((((((Driver_dSplitGen.v_generateDtSplitProgram moduleParts) entryDecls) prog) printResult) dtb_u_u826) dtb_u_u827) extraDefLocs)) _u_ueffTok)))))

# 1293 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental = (fun (dtb_u_u829 : string) (dtb_u_u830 : string) (dtb_u_u831 : string) (dtb_u_u832 : string) (dtb_u_u838 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u839 : string) (dtb_u_u840 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (dtb_u_u841 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u842 : t_CheckedPackage) (dtb_u_u843 : bool) (dtb_u_u844 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let dtb_u_u845 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf dtb_u_u840)) in (let dtb_u_u846 = ((v_unitOwnersOfModules dtb_u_u845) dtb_u_u841) in (Obj.repr ((fun (dtb_u_u851 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u854 = (((((((((((v_splitGenerate_u_udirect dtb_u_u829) dtb_u_u830) dtb_u_u831) dtb_u_u832) dtb_u_u838) dtb_u_u846) (B_dData_dPair.v_firstOf dtb_u_u840)) (dtb_u_u842).f_CheckedPackage_checkedProgram) dtb_u_u843) dtb_u_u844) dtb_u_u851) in (let dtb_u_u856 = (match dtb_u_u854 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u858) -> (Base_dDiag.C_Check_ErrC (dtb_u_u858))
  | Base_dDiag.C_Check_OkC (dtb_u_u859) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u859; B_dData_dPair.f_Pair_second = dtb_u_u842 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u856))))))))

# 1293 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (checked : t_CheckedPackage) (printResult : bool) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u845 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf parts)) in (let dtb_u_u846 = ((v_unitOwnersOfModules dtb_u_u845) ifaces) in (let dtb_u_u854 = (((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u846) (B_dData_dPair.v_firstOf parts)) (checked).f_CheckedPackage_checkedProgram) printResult) extraDefLocs) _u_ueffTok) in (let dtb_u_u856 = (match dtb_u_u854 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u858) -> (Base_dDiag.C_Check_ErrC (dtb_u_u858))
  | Base_dDiag.C_Check_OkC (dtb_u_u859) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u859; B_dData_dPair.f_Pair_second = checked }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u856)))))

# 1330 "Vuna/Compiler/Driver/Dt.vuna"
let v_importsOfModuleNames = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append (m).Loader_dModules.f_Module_moduleImportsOf) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 1339 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_importsEdgeCount = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__271, dtb__272) -> ((B_dData_dList.v_length (v_importsOfModuleNames dtb__271)) + (v_importsEdgeCount dtb__272))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1336 "Vuna/Compiler/Driver/Dt.vuna"
let v_closureFuel = (fun (mods : Loader_dModules.t_Module B_dData_dList.t_List) (starts : string B_dData_dList.t_List) -> ((((B_dData_dList.v_length starts) + (B_dData_dList.v_length mods)) + (v_importsEdgeCount mods)) + 1))

# 1343 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_closureGo = (fun (mc0 : int) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__273, dtb__274) -> (if (mc0 <= 0) then mc2 else (if ((B_dData_dList.v_memName dtb__273) mc2) then ((((v_closureGo mc0) mc1) mc2) dtb__274) else (match ((Loader_dModules.v_findModule mc1) dtb__273) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__273, mc2))) dtb__274)
  | B_dData_dMaybe.C_Maybe_Just (dtb__275) -> ((((v_closureGo (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__273, mc2))) ((B_dData_dList.v_append dtb__274) (v_importsOfModuleNames dtb__275)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1355 "Vuna/Compiler/Driver/Dt.vuna"
let v_filterProjectToImports = (fun (mc0 : string) (mc1 : Loader_dModules.t_Project) -> (match mc1 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__276; Loader_dModules.f_Project_projectEntryImports = dtb__277; Loader_dModules.f_Project_projectImplicitImports = dtb__278; Loader_dModules.f_Project_projectModules = dtb__279; Loader_dModules.f_Project_projectEntryPkg = dtb__280; Loader_dModules.f_Project_projectEntryFixities = dtb__281; Loader_dModules.f_Project_projectEntryName = dtb__282; Loader_dModules.f_Project_projectEntryFacts = dtb__283 } -> (let entryStarts = ((B_dData_dList.v_map v_findModuleNameField) ((B_dData_dList.v_append dtb__277) dtb__278)) in (let ownNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = mc0))) dtb__279)) in (let starts = ((B_dData_dList.v_append entryStarts) ownNames) in (let closed = ((((v_closureGo ((v_closureFuel dtb__279) starts)) dtb__279) B_dData_dList.C_List_Nil) starts) in (let kept = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) closed))) dtb__279) in { B_dData_dPair.f_Pair_first = { Loader_dModules.f_Project_projectEntryDecls = dtb__276; Loader_dModules.f_Project_projectEntryImports = dtb__277; Loader_dModules.f_Project_projectImplicitImports = dtb__278; Loader_dModules.f_Project_projectModules = kept; Loader_dModules.f_Project_projectEntryPkg = dtb__280; Loader_dModules.f_Project_projectEntryFixities = dtb__281; Loader_dModules.f_Project_projectEntryName = dtb__282; Loader_dModules.f_Project_projectEntryFacts = dtb__283 }; B_dData_dPair.f_Pair_second = kept })))))
  | _ -> failwith "DT: impossible branch"
))

# 1365 "Vuna/Compiler/Driver/Dt.vuna"
let v_preloadKeepOf = (fun (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mods : Loader_dModules.t_Module B_dData_dList.t_List) -> ((B_dData_dList.v_map Driver_dIface.v_miNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) mods)))) ifaces)))

# 917 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadPartsIncremental = (fun (dtb_u_u893 : string) (dtb_u_u894 : string) (dtb_u_u895 : string) (dtb_u_u900 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u901 : string) (dtb_u_u902 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u903 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let dtb_u_u904 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u902)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u903))) in (let dtb_u_u905 = ((B_dData_dList.v_append dtb_u_u902) dtb_u_u903) in (Obj.repr ((fun (dtb_u_u910 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u913 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u910) in (let dtb_u_u921 = (((((Loader_dFlatten.v_loadProjectWithPreloaded_u_udirect dtb_u_u893) dtb_u_u900) dtb_u_u901) dtb_u_u904) dtb_u_u910) in (match dtb_u_u921 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u922) -> (let dtb_u_u924 = (Base_dDiag.C_Check_ErrC (dtb_u_u922)) in dtb_u_u924)
  | Base_dDiag.C_Check_OkC (dtb_u_u926) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u900)) dtb_u_u926) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u927; B_dData_dPair.f_Pair_second = dtb_u_u928 } -> (let dtb_u_u936 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u910) in (let dtb_u_u938 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u900)) ((v_preloadKeepOf dtb_u_u905) dtb_u_u928)) dtb_u_u927) in dtb_u_u938))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))

# 917 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadPartsIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u904 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u905 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u913 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u921 = (((((Loader_dFlatten.v_loadProjectWithPreloaded_u_udirect nFs) ctx) entry) dtb_u_u904) _u_ueffTok) in (match dtb_u_u921 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u922) -> (let dtb_u_u924 = (Base_dDiag.C_Check_ErrC (dtb_u_u922)) in dtb_u_u924)
  | Base_dDiag.C_Check_OkC (dtb_u_u926) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u926) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u927; B_dData_dPair.f_Pair_second = dtb_u_u928 } -> (let dtb_u_u936 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u938 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u905) dtb_u_u928)) dtb_u_u927) in dtb_u_u938))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 1369 "Vuna/Compiler/Driver/Dt.vuna"
let v_materializedDeps = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let depNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) <> pkg))) (B_dData_dPair.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) depNames))) ifaces)))

# 463 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux = (fun (dtb_u_u946 : string) (dtb_u_u947 : string) (dtb_u_u948 : string) (dtb_u_u949 : string) (dtb_u_u950 : string) (dtb_u_u957 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u958 : string) (dtb_u_u959 : string) (dtb_u_u960 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u961 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u962 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u960)))) else 0) in (let dtb_u_u963 = (String.concat "" [dtb_u_u958; "\n"; v_replExprName; " = "; dtb_u_u959; "\n"]) in (Obj.repr ((fun (dtb_u_u968 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u971 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect dtb_u_u946) dtb_u_u957) "<repl>") dtb_u_u963) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u960)) dtb_u_u968) in (match dtb_u_u971 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u972) -> (let dtb_u_u974 = (Base_dDiag.C_Check_ErrC (dtb_u_u972)) in dtb_u_u974)
  | Base_dDiag.C_Check_OkC (dtb_u_u976) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u957)) dtb_u_u976) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u977; B_dData_dPair.f_Pair_second = dtb_u_u978 } -> (let dtb_u_u979 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u957)) dtb_u_u978) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u960)) in (let dtb_u_u980 = (if ((B_dData_dList.v_length dtb_u_u979) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u979))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u979) = 0) then (let dtb_u_u982 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u957)) ((v_preloadKeepOf dtb_u_u960) dtb_u_u978)) dtb_u_u977) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u984) -> (Base_dDiag.C_Check_ErrC (dtb_u_u984))
  | Base_dDiag.C_Check_OkC (dtb_u_u985) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u957)) (B_dData_dPair.v_secondOf dtb_u_u985)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u960))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u986) -> (Base_dDiag.C_Check_ErrC (dtb_u_u986))
  | Base_dDiag.C_Check_OkC (dtb_u_u987) -> (let dtb_u_u988 = (B_dData_dPair.v_secondOf dtb_u_u985) in ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u987)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u957)) dtb_u_u987) dtb_u_u988) dtb_u_u960) dtb_u_u961))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u982) else (let dtb_u_u996 = (((((((v_replProgramFull_u_udirect dtb_u_u946) dtb_u_u947) dtb_u_u948) dtb_u_u957) dtb_u_u958) dtb_u_u959) dtb_u_u968) in (let dtb_u_u998 = (match dtb_u_u996 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1000) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1000))
  | Base_dDiag.C_Check_OkC (dtb_u_u1001) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1001; B_dData_dPair.f_Pair_second = dtb_u_u961 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u998)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))

# 463 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u962 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u963 = (String.concat "" [program; "\n"; v_replExprName; " = "; exprSource; "\n"]) in (let dtb_u_u971 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) "<repl>") dtb_u_u963) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u971 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u972) -> (let dtb_u_u974 = (Base_dDiag.C_Check_ErrC (dtb_u_u972)) in dtb_u_u974)
  | Base_dDiag.C_Check_OkC (dtb_u_u976) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u976) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u977; B_dData_dPair.f_Pair_second = dtb_u_u978 } -> (let dtb_u_u979 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u978) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) ifaces)) in (let dtb_u_u980 = (if ((B_dData_dList.v_length dtb_u_u979) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u979))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u979) = 0) then (let dtb_u_u982 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u978)) dtb_u_u977) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u984) -> (Base_dDiag.C_Check_ErrC (dtb_u_u984))
  | Base_dDiag.C_Check_OkC (dtb_u_u985) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u985)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u986) -> (Base_dDiag.C_Check_ErrC (dtb_u_u986))
  | Base_dDiag.C_Check_OkC (dtb_u_u987) -> (let dtb_u_u988 = (B_dData_dPair.v_secondOf dtb_u_u985) in ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u987)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u987) dtb_u_u988) ifaces) cache))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u982) else (let dtb_u_u996 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u998 = (match dtb_u_u996 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1000) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1000))
  | Base_dDiag.C_Check_OkC (dtb_u_u1001) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1001; B_dData_dPair.f_Pair_second = cache }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u998)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 452 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces = (fun (dtb_u_u1002 : string) (dtb_u_u1003 : string) (dtb_u_u1004 : string) (dtb_u_u1005 : string) (dtb_u_u1006 : string) (dtb_u_u1013 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1014 : string) (dtb_u_u1015 : string) (dtb_u_u1016 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1021 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1024 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1002) dtb_u_u1003) dtb_u_u1004) dtb_u_u1005) dtb_u_u1006) dtb_u_u1013) dtb_u_u1014) dtb_u_u1015) dtb_u_u1016) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u1021) in (let dtb_u_u1026 = (match dtb_u_u1024 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1028) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1028))
  | Base_dDiag.C_Check_OkC (dtb_u_u1029) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1029)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1026))))))

# 452 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1024 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok) in (let dtb_u_u1026 = (match dtb_u_u1024 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1028) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1028))
  | Base_dDiag.C_Check_OkC (dtb_u_u1029) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1029)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1026)))

# 500 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache = (fun (dtb_u_u1030 : string) (dtb_u_u1031 : string) (dtb_u_u1032 : string) (dtb_u_u1033 : string) (dtb_u_u1034 : string) (dtb_u_u1041 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1042 : string) (dtb_u_u1043 : string) (dtb_u_u1044 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1045 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1050 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1053 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1030) dtb_u_u1031) dtb_u_u1032) dtb_u_u1033) dtb_u_u1034) dtb_u_u1041) dtb_u_u1042) dtb_u_u1043) dtb_u_u1044) dtb_u_u1045) dtb_u_u1050) in (let dtb_u_u1055 = (match dtb_u_u1053 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1057) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1057))
  | Base_dDiag.C_Check_OkC (dtb_u_u1058) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb_u_u1058))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_firstOf dtb_u_u1058))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1059) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1059))
  | Base_dDiag.C_Check_OkC (dtb_u_u1060) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1060; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1058) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1055))))))

# 500 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1053 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u1055 = (match dtb_u_u1053 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1057) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1057))
  | Base_dDiag.C_Check_OkC (dtb_u_u1058) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb_u_u1058))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_firstOf dtb_u_u1058))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1059) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1059))
  | Base_dDiag.C_Check_OkC (dtb_u_u1060) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1060; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1058) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1055)))

# 513 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache = (fun (dtb_u_u1061 : string) (dtb_u_u1062 : string) (dtb_u_u1063 : string) (dtb_u_u1064 : string) (dtb_u_u1065 : string) (dtb_u_u1072 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1073 : string) (dtb_u_u1074 : string) (dtb_u_u1075 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1076 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1081 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1084 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u1061) dtb_u_u1062) dtb_u_u1063) dtb_u_u1064) dtb_u_u1065) dtb_u_u1072) dtb_u_u1073) dtb_u_u1074) dtb_u_u1075) dtb_u_u1076) dtb_u_u1081) in (let dtb_u_u1086 = (match dtb_u_u1084 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1088) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1088))
  | Base_dDiag.C_Check_OkC (dtb_u_u1089) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb_u_u1089))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_firstOf dtb_u_u1089))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1090) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1090))
  | Base_dDiag.C_Check_OkC (dtb_u_u1091) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1091; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1089) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1086))))))

# 513 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1084 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u1086 = (match dtb_u_u1084 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1088) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1088))
  | Base_dDiag.C_Check_OkC (dtb_u_u1089) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb_u_u1089))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_firstOf dtb_u_u1089))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1090) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1090))
  | Base_dDiag.C_Check_OkC (dtb_u_u1091) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1091; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1089) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1086)))

# 526 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces = (fun (dtb_u_u1092 : string) (dtb_u_u1093 : string) (dtb_u_u1094 : string) (dtb_u_u1095 : string) (dtb_u_u1096 : string) (dtb_u_u1103 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1104 : string) (dtb_u_u1105 : string) (dtb_u_u1106 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1111 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1114 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u1092) dtb_u_u1093) dtb_u_u1094) dtb_u_u1095) dtb_u_u1096) dtb_u_u1103) dtb_u_u1104) dtb_u_u1105) dtb_u_u1106) dtb_u_u1111) in (let dtb_u_u1116 = (match dtb_u_u1114 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1118) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1118))
  | Base_dDiag.C_Check_OkC (dtb_u_u1119) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf dtb_u_u1119)) (B_dData_dPair.v_secondOf dtb_u_u1119))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1116))))))

# 526 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1114 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u1116 = (match dtb_u_u1114 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1118) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1118))
  | Base_dDiag.C_Check_OkC (dtb_u_u1119) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dPair.v_firstOf dtb_u_u1119)) (B_dData_dPair.v_secondOf dtb_u_u1119))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1116)))

# 536 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces = (fun (dtb_u_u1120 : string) (dtb_u_u1121 : string) (dtb_u_u1122 : string) (dtb_u_u1123 : string) (dtb_u_u1124 : string) (dtb_u_u1131 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1132 : string) (dtb_u_u1133 : string) (dtb_u_u1134 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1139 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1142 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u1120) dtb_u_u1121) dtb_u_u1122) dtb_u_u1123) dtb_u_u1124) dtb_u_u1131) dtb_u_u1132) dtb_u_u1133) dtb_u_u1134) dtb_u_u1139) in (let dtb_u_u1144 = (match dtb_u_u1142 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1146) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1146))
  | Base_dDiag.C_Check_OkC (dtb_u_u1147) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf dtb_u_u1147)) (B_dData_dPair.v_secondOf dtb_u_u1147))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1144))))))

# 536 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1142 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u1144 = (match dtb_u_u1142 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1146) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1146))
  | Base_dDiag.C_Check_OkC (dtb_u_u1147) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dPair.v_firstOf dtb_u_u1147)) (B_dData_dPair.v_secondOf dtb_u_u1147))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1144)))

# 1375 "Vuna/Compiler/Driver/Dt.vuna"
let v_materializedOwn = (fun (pkg : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let ourNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkg))) (B_dData_dPair.v_secondOf parts))) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) ourNames))) ifaces)))

# 1155 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith = (fun (dtb_u_u1154 : string) (dtb_u_u1155 : string) (dtb_u_u1156 : string) (dtb_u_u1157 : string) (dtb_u_u1158 : string) (dtb_u_u1165 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1166 : string) (dtb_u_u1167 : string) (dtb_u_u1168 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1169 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1170 : t_AuxCache B_dData_dMaybe.t_Maybe) (dtb_u_u1171 : bool) (dtb_u_u1172 : string B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1173 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1165) in (let dtb_u_u1174 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1168)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u1169))) in (let dtb_u_u1175 = ((B_dData_dList.v_append dtb_u_u1168) dtb_u_u1169) in (Obj.repr ((fun (dtb_u_u1180 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1183 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1154) dtb_u_u1165) dtb_u_u1166) dtb_u_u1167) dtb_u_u1174) dtb_u_u1180) in (let dtb_u_u1185 = (match dtb_u_u1183 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1187) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1187))
  | Base_dDiag.C_Check_OkC (dtb_u_u1188) -> (match ((v_filterProjectToImports dtb_u_u1173) dtb_u_u1188) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1189; B_dData_dPair.f_Pair_second = dtb_u_u1190 } -> (let dtb_u_u1191 = (((v_missingDepModules dtb_u_u1173) dtb_u_u1190) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1175)) in (let dtb_u_u1192 = (if ((B_dData_dList.v_length dtb_u_u1191) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1191))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1191) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dPair.f_Pair_second = dtb_u_u1170 } } })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1165)) ((v_preloadKeepOf dtb_u_u1175) dtb_u_u1190)) dtb_u_u1189) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1193) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1193))
  | Base_dDiag.C_Check_OkC (dtb_u_u1194) -> (match (((((((v_dtIncrementalCheckedCore dtb_u_u1165) dtb_u_u1194) (((v_materializedDeps dtb_u_u1173) (B_dData_dPair.v_secondOf dtb_u_u1194)) dtb_u_u1168)) (((v_materializedOwn dtb_u_u1173) (B_dData_dPair.v_secondOf dtb_u_u1194)) dtb_u_u1169)) dtb_u_u1170) dtb_u_u1171) dtb_u_u1172) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1195) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1195))
  | Base_dDiag.C_Check_OkC (dtb_u_u1196) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb_u_u1196 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1185)))))))))

# 1155 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1173 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1174 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1175 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1183 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u1174) _u_ueffTok) in (let dtb_u_u1185 = (match dtb_u_u1183 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1187) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1187))
  | Base_dDiag.C_Check_OkC (dtb_u_u1188) -> (match ((v_filterProjectToImports dtb_u_u1173) dtb_u_u1188) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1189; B_dData_dPair.f_Pair_second = dtb_u_u1190 } -> (let dtb_u_u1191 = (((v_missingDepModules dtb_u_u1173) dtb_u_u1190) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1175)) in (let dtb_u_u1192 = (if ((B_dData_dList.v_length dtb_u_u1191) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1191))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1191) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dPair.f_Pair_second = cache } } })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1175) dtb_u_u1190)) dtb_u_u1189) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1193) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1193))
  | Base_dDiag.C_Check_OkC (dtb_u_u1194) -> (match (((((((v_dtIncrementalCheckedCore ctx) dtb_u_u1194) (((v_materializedDeps dtb_u_u1173) (B_dData_dPair.v_secondOf dtb_u_u1194)) depIfaces)) (((v_materializedOwn dtb_u_u1173) (B_dData_dPair.v_secondOf dtb_u_u1194)) cleanIfaces)) cache) needPackage) unusedFile) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1195) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1195))
  | Base_dDiag.C_Check_OkC (dtb_u_u1196) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb_u_u1196 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1185))))))

# 1144 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing))

# 1144 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok))

# 1151 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label))))

# 1151 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label)))) _u_ueffTok))

# 1186 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental = (fun (dtb_u_u1232 : string) (dtb_u_u1233 : string) (dtb_u_u1234 : string) (dtb_u_u1239 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1240 : string) (dtb_u_u1241 : string) (dtb_u_u1242 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1243 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1244 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1245 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1239) in (let dtb_u_u1246 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1242)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u1243))) in (let dtb_u_u1247 = ((B_dData_dList.v_append dtb_u_u1242) dtb_u_u1243) in (Obj.repr ((fun (dtb_u_u1252 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1255 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1232) dtb_u_u1239) dtb_u_u1240) dtb_u_u1241) dtb_u_u1246) dtb_u_u1252) in (let dtb_u_u1257 = (match dtb_u_u1255 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1259) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1259))
  | Base_dDiag.C_Check_OkC (dtb_u_u1260) -> (match ((v_filterProjectToImports dtb_u_u1245) dtb_u_u1260) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1261; B_dData_dPair.f_Pair_second = dtb_u_u1262 } -> (let dtb_u_u1263 = (((v_missingDepModules dtb_u_u1245) dtb_u_u1262) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1247)) in (let dtb_u_u1264 = (if ((B_dData_dList.v_length dtb_u_u1263) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1263) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = dtb_u_u1244 } })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1239)) ((v_preloadKeepOf dtb_u_u1247) dtb_u_u1262)) dtb_u_u1261) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1265) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1265))
  | Base_dDiag.C_Check_OkC (dtb_u_u1266) -> (match (((((v_dtGoalsIncrementalCore dtb_u_u1239) dtb_u_u1266) (((v_materializedDeps dtb_u_u1245) (B_dData_dPair.v_secondOf dtb_u_u1266)) dtb_u_u1242)) (((v_materializedOwn dtb_u_u1245) (B_dData_dPair.v_secondOf dtb_u_u1266)) dtb_u_u1243)) dtb_u_u1244) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1267) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1267))
  | Base_dDiag.C_Check_OkC (dtb_u_u1268) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb_u_u1268 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1257)))))))))

# 1186 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1245 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1246 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1247 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1255 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u1246) _u_ueffTok) in (let dtb_u_u1257 = (match dtb_u_u1255 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1259) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1259))
  | Base_dDiag.C_Check_OkC (dtb_u_u1260) -> (match ((v_filterProjectToImports dtb_u_u1245) dtb_u_u1260) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1261; B_dData_dPair.f_Pair_second = dtb_u_u1262 } -> (let dtb_u_u1263 = (((v_missingDepModules dtb_u_u1245) dtb_u_u1262) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1247)) in (let dtb_u_u1264 = (if ((B_dData_dList.v_length dtb_u_u1263) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1263) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = cache } })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1247) dtb_u_u1262)) dtb_u_u1261) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1265) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1265))
  | Base_dDiag.C_Check_OkC (dtb_u_u1266) -> (match (((((v_dtGoalsIncrementalCore ctx) dtb_u_u1266) (((v_materializedDeps dtb_u_u1245) (B_dData_dPair.v_secondOf dtb_u_u1266)) depIfaces)) (((v_materializedOwn dtb_u_u1245) (B_dData_dPair.v_secondOf dtb_u_u1266)) cleanIfaces)) cache) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1267) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1267))
  | Base_dDiag.C_Check_OkC (dtb_u_u1268) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb_u_u1268 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1257))))))

# 1218 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental = (fun (dtb_u_u1269 : string) (dtb_u_u1270 : string) (dtb_u_u1271 : string) (dtb_u_u1272 : string) (dtb_u_u1273 : string) (dtb_u_u1280 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1281 : string) (dtb_u_u1282 : string) (dtb_u_u1283 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1284 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1289 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1292 = (((((((((((((v_dtCheckSourceIncremental_u_udirect dtb_u_u1269) dtb_u_u1270) dtb_u_u1271) dtb_u_u1272) dtb_u_u1273) dtb_u_u1280) dtb_u_u1281) dtb_u_u1282) dtb_u_u1283) B_dData_dList.C_List_Nil) dtb_u_u1284) true) dtb_u_u1289) in (let dtb_u_u1294 = (match dtb_u_u1292 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1296) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1296))
  | Base_dDiag.C_Check_OkC (dtb_u_u1297) -> (match (B_dData_dPair.v_secondOf dtb_u_u1297) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1298; B_dData_dPair.f_Pair_second = dtb_u_u1299 } -> (match (B_dData_dPair.v_firstOf dtb_u_u1299) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1300) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u1300).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1301) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1301))
  | Base_dDiag.C_Check_OkC (dtb_u_u1302) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1297); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb_u_u1302; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1299) } }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1297); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1299) } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1294))))))

# 1218 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cache : t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1292 = (((((((((((((v_dtCheckSourceIncremental_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) B_dData_dList.C_List_Nil) cache) true) _u_ueffTok) in (let dtb_u_u1294 = (match dtb_u_u1292 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1296) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1296))
  | Base_dDiag.C_Check_OkC (dtb_u_u1297) -> (match (B_dData_dPair.v_secondOf dtb_u_u1297) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1298; B_dData_dPair.f_Pair_second = dtb_u_u1299 } -> (match (B_dData_dPair.v_firstOf dtb_u_u1299) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1300) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u1300).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1301) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1301))
  | Base_dDiag.C_Check_OkC (dtb_u_u1302) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1297); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb_u_u1302; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1299) } }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u1297); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1299) } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1294)))

# 1307 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental = (fun (dtb_u_u1303 : string) (dtb_u_u1304 : string) (dtb_u_u1305 : string) (dtb_u_u1306 : string) (dtb_u_u1307 : string) (dtb_u_u1308 : string) (dtb_u_u1316 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1317 : string) (dtb_u_u1318 : bool) (dtb_u_u1319 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1320 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1325 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1328 = ((((((((v_dtLoadPartsIncremental_u_udirect dtb_u_u1303) dtb_u_u1305) dtb_u_u1306) dtb_u_u1316) dtb_u_u1317) dtb_u_u1319) dtb_u_u1320) dtb_u_u1325) in (match dtb_u_u1328 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1329) -> (let dtb_u_u1331 = (Base_dDiag.C_Check_ErrC (dtb_u_u1329)) in dtb_u_u1331)
  | Base_dDiag.C_Check_OkC (dtb_u_u1333) -> (let dtb_u_u1334 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1316) in (let dtb_u_u1335 = (B_dData_dPair.v_secondOf dtb_u_u1333) in (let dtb_u_u1336 = (((v_materializedOwn dtb_u_u1334) dtb_u_u1335) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1320)) in (let dtb_u_u1337 = (((v_materializedDeps dtb_u_u1334) dtb_u_u1335) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1319)) in (match ((((v_dtIncrementalChecked dtb_u_u1316) dtb_u_u1333) dtb_u_u1337) dtb_u_u1336) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1338) -> (let dtb_u_u1340 = (Base_dDiag.C_Check_ErrC (dtb_u_u1338)) in dtb_u_u1340)
  | Base_dDiag.C_Check_OkC (dtb_u_u1342) -> ((Obj.magic (((((((((((v_dtGenerateIncremental dtb_u_u1303) dtb_u_u1304) dtb_u_u1305) dtb_u_u1306) dtb_u_u1316) dtb_u_u1317) dtb_u_u1335) ((B_dData_dList.v_append dtb_u_u1319) dtb_u_u1320)) dtb_u_u1342) dtb_u_u1318) B_dData_dList.C_List_Nil)) dtb_u_u1325)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1307 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1328 = ((((((((v_dtLoadPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) entry) depIfaces) cleanIfaces) _u_ueffTok) in (match dtb_u_u1328 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1329) -> (let dtb_u_u1331 = (Base_dDiag.C_Check_ErrC (dtb_u_u1329)) in dtb_u_u1331)
  | Base_dDiag.C_Check_OkC (dtb_u_u1333) -> (let dtb_u_u1334 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1335 = (B_dData_dPair.v_secondOf dtb_u_u1333) in (let dtb_u_u1336 = (((v_materializedOwn dtb_u_u1334) dtb_u_u1335) (Driver_dIface.v_restoreDefLocsSpans cleanIfaces)) in (let dtb_u_u1337 = (((v_materializedDeps dtb_u_u1334) dtb_u_u1335) (Driver_dIface.v_restoreDefLocsSpans depIfaces)) in (match ((((v_dtIncrementalChecked ctx) dtb_u_u1333) dtb_u_u1337) dtb_u_u1336) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1338) -> (let dtb_u_u1340 = (Base_dDiag.C_Check_ErrC (dtb_u_u1338)) in dtb_u_u1340)
  | Base_dDiag.C_Check_OkC (dtb_u_u1342) -> ((Obj.magic (((((((((((v_dtGenerateIncremental nFs) nConsole) nEnv) nProcess) ctx) entry) dtb_u_u1335) ((B_dData_dList.v_append depIfaces) cleanIfaces)) dtb_u_u1342) printResult) B_dData_dList.C_List_Nil)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1382 "Vuna/Compiler/Driver/Dt.vuna"
let v_maybeIfaces = (fun (mm : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe B_dData_dList.C_List_Nil) mm))

# 1386 "Vuna/Compiler/Driver/Dt.vuna"
let v_testEntryOutcome = (fun (entry : string) (prog : Elab_dTypes.t_DtProgram) -> (match ((Driver_dDt_dInterp.v_mainInfoOfDefs entry) (Elab_dTypes.v_dtProgDefs prog)) with
  | Base_dDiag.C_Check_ErrC (dtb__367) -> (Base_dDiag.C_Check_ErrC (dtb__367))
  | Base_dDiag.C_Check_OkC (dtb__368) -> (if (Driver_dDt_dInterp.v_isPureTestKind (dtb__368).Driver_dDt_dInterp.f_MainInfo_miKind) then (match (Driver_dDt_dInterp.v_evalDtMain prog) with
  | Base_dDiag.C_Check_ErrC (dtb__369) -> (Base_dDiag.C_Check_ErrC (dtb__369))
  | Base_dDiag.C_Check_OkC (dtb__370) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (dtb__368).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dPair.f_Pair_second = dtb__370 }))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (dtb__368).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dPair.f_Pair_second = "" })))
  | _ -> failwith "DT: impossible branch"
))

# 1399 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull = (fun (dtb_u_u1350 : string) (dtb_u_u1351 : string) (dtb_u_u1352 : string) (dtb_u_u1357 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1358 : string) -> (Obj.repr ((fun (dtb_u_u1363 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1366 = ((((((v_dtLoadPartsForCheck_u_udirect dtb_u_u1350) dtb_u_u1351) dtb_u_u1352) dtb_u_u1357) dtb_u_u1358) dtb_u_u1363) in (let dtb_u_u1368 = (match dtb_u_u1366 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1370) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1370))
  | Base_dDiag.C_Check_OkC (dtb_u_u1371) -> (let dtb_u_u1372 = (B_dData_dPair.v_secondOf dtb_u_u1371) in (let dtb_u_u1373 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u1372)) (B_dData_dPair.v_firstOf dtb_u_u1372)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1373)) (fun (dtb_u_u1374 : Elab_dTypes.t_DtProgram) -> ((v_testEntryOutcome dtb_u_u1358) dtb_u_u1374)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1368))))))

# 1399 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1366 = ((((((v_dtLoadPartsForCheck_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u1368 = (match dtb_u_u1366 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1370) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1370))
  | Base_dDiag.C_Check_OkC (dtb_u_u1371) -> (let dtb_u_u1372 = (B_dData_dPair.v_secondOf dtb_u_u1371) in (let dtb_u_u1373 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u1372)) (B_dData_dPair.v_firstOf dtb_u_u1372)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1373)) (fun (dtb_u_u1374 : Elab_dTypes.t_DtProgram) -> ((v_testEntryOutcome entry) dtb_u_u1374)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1368)))

# 1419 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry = (fun (dtb_u_u1375 : string) (dtb_u_u1376 : string) (dtb_u_u1377 : string) (dtb_u_u1382 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1383 : string) (dtb_u_u1384 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1385 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (match dtb_u_u1384 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1386) -> (let dtb_u_u1387 = (v_maybeIfaces dtb_u_u1385) in (Obj.repr ((fun (dtb_u_u1392 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1395 = ((((((((v_dtLoadPartsIncremental_u_udirect dtb_u_u1375) dtb_u_u1376) dtb_u_u1377) dtb_u_u1382) dtb_u_u1383) dtb_u_u1386) dtb_u_u1387) dtb_u_u1392) in (let dtb_u_u1397 = (match dtb_u_u1395 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1399) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1399))
  | Base_dDiag.C_Check_OkC (dtb_u_u1400) -> (let dtb_u_u1401 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1382) in (let dtb_u_u1402 = (((v_materializedDeps dtb_u_u1401) (B_dData_dPair.v_secondOf dtb_u_u1400)) dtb_u_u1386) in (let dtb_u_u1403 = (((v_materializedOwn dtb_u_u1401) (B_dData_dPair.v_secondOf dtb_u_u1400)) dtb_u_u1387) in (let dtb_u_u1404 = (((((((v_dtIncrementalCheckedCore dtb_u_u1382) dtb_u_u1400) dtb_u_u1402) dtb_u_u1403) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1404 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1405) -> (match dtb_u_u1405 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1406; B_dData_dPair.f_Pair_second = dtb_u_u1407 } -> (match dtb_u_u1407 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1408; B_dData_dPair.f_Pair_second = dtb_u_u1409 } -> (match dtb_u_u1408 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1410) -> ((v_testEntryOutcome dtb_u_u1383) (dtb_u_u1410).f_CheckedPackage_checkedProgram)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1411) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1411))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1397))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_dtEvalTestEntryFull dtb_u_u1375) dtb_u_u1376) dtb_u_u1377) dtb_u_u1382) dtb_u_u1383)
  | _ -> failwith "DT: impossible branch"
))

# 1419 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : string) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc3 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1386) -> (let dtb_u_u1387 = (v_maybeIfaces mc3) in (let dtb_u_u1395 = ((((((((v_dtLoadPartsIncremental_u_udirect nFs) nEnv) nProcess) mc0) mc1) dtb_u_u1386) dtb_u_u1387) _u_ueffTok) in (let dtb_u_u1397 = (match dtb_u_u1395 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1399) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1399))
  | Base_dDiag.C_Check_OkC (dtb_u_u1400) -> (let dtb_u_u1401 = (Frontend_dPackages_dPkg.v_contextPackageName mc0) in (let dtb_u_u1402 = (((v_materializedDeps dtb_u_u1401) (B_dData_dPair.v_secondOf dtb_u_u1400)) dtb_u_u1386) in (let dtb_u_u1403 = (((v_materializedOwn dtb_u_u1401) (B_dData_dPair.v_secondOf dtb_u_u1400)) dtb_u_u1387) in (let dtb_u_u1404 = (((((((v_dtIncrementalCheckedCore mc0) dtb_u_u1400) dtb_u_u1402) dtb_u_u1403) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1404 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1405) -> (match dtb_u_u1405 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1406; B_dData_dPair.f_Pair_second = dtb_u_u1407 } -> (match dtb_u_u1407 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1408; B_dData_dPair.f_Pair_second = dtb_u_u1409 } -> (match dtb_u_u1408 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1410) -> ((v_testEntryOutcome mc1) (dtb_u_u1410).f_CheckedPackage_checkedProgram)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1411) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1411))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1397)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_dtEvalTestEntryFull nFs) nEnv) nProcess) mc0) mc1)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1440 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadPartsWithIfaces = (fun (dtb_u_u1412 : string) (dtb_u_u1413 : string) (dtb_u_u1414 : string) (dtb_u_u1419 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1420 : string) (dtb_u_u1421 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1426 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1429 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u1426) in (let dtb_u_u1437 = (((((Loader_dFlatten.v_loadProjectWithPreloaded_u_udirect dtb_u_u1412) dtb_u_u1419) dtb_u_u1420) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1421)) dtb_u_u1426) in (match dtb_u_u1437 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1438) -> (let dtb_u_u1440 = (Base_dDiag.C_Check_ErrC (dtb_u_u1438)) in dtb_u_u1440)
  | Base_dDiag.C_Check_OkC (dtb_u_u1442) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1419)) dtb_u_u1442) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1443; B_dData_dPair.f_Pair_second = dtb_u_u1444 } -> (let dtb_u_u1452 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1426) in (let dtb_u_u1454 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1419)) ((v_preloadKeepOf dtb_u_u1421) dtb_u_u1444)) dtb_u_u1443) in dtb_u_u1454))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1440 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadPartsWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1429 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u1437 = (((((Loader_dFlatten.v_loadProjectWithPreloaded_u_udirect nFs) ctx) entry) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u1437 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1438) -> (let dtb_u_u1440 = (Base_dDiag.C_Check_ErrC (dtb_u_u1438)) in dtb_u_u1440)
  | Base_dDiag.C_Check_OkC (dtb_u_u1442) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1442) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1443; B_dData_dPair.f_Pair_second = dtb_u_u1444 } -> (let dtb_u_u1452 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u1454 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1444)) dtb_u_u1443) in dtb_u_u1454))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1454 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadModulesPartsWithIfaces = (fun (dtb_u_u1456 : string) (dtb_u_u1457 : string) (dtb_u_u1458 : string) (dtb_u_u1463 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1464 : string B_dData_dList.t_List) (dtb_u_u1465 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1470 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1473 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u1470) in (let dtb_u_u1481 = (((((Loader_dFlatten.v_loadProjectModulesWithPreloaded_u_udirect dtb_u_u1456) dtb_u_u1463) dtb_u_u1464) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1465)) dtb_u_u1470) in (match dtb_u_u1481 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1482) -> (let dtb_u_u1484 = (Base_dDiag.C_Check_ErrC (dtb_u_u1482)) in dtb_u_u1484)
  | Base_dDiag.C_Check_OkC (dtb_u_u1486) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1463)) dtb_u_u1486) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1487; B_dData_dPair.f_Pair_second = dtb_u_u1488 } -> (let dtb_u_u1496 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1470) in (let dtb_u_u1498 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1463)) ((v_preloadKeepOf dtb_u_u1465) dtb_u_u1488)) dtb_u_u1487) in dtb_u_u1498))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1454 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadModulesPartsWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1473 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u1481 = (((((Loader_dFlatten.v_loadProjectModulesWithPreloaded_u_udirect nFs) ctx) names) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u1481 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1482) -> (let dtb_u_u1484 = (Base_dDiag.C_Check_ErrC (dtb_u_u1482)) in dtb_u_u1484)
  | Base_dDiag.C_Check_OkC (dtb_u_u1486) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1486) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1487; B_dData_dPair.f_Pair_second = dtb_u_u1488 } -> (let dtb_u_u1496 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u1498 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1488)) dtb_u_u1487) in dtb_u_u1498))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1481 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadModulesPartsIncremental = (fun (dtb_u_u1500 : string) (dtb_u_u1501 : string) (dtb_u_u1502 : string) (dtb_u_u1507 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1508 : string B_dData_dList.t_List) (dtb_u_u1509 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1510 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let dtb_u_u1511 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1509)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u1510))) in (let dtb_u_u1512 = ((B_dData_dList.v_append dtb_u_u1509) dtb_u_u1510) in (Obj.repr ((fun (dtb_u_u1517 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1520 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u1517) in (let dtb_u_u1528 = (((((Loader_dFlatten.v_loadProjectModulesWithPreloaded_u_udirect dtb_u_u1500) dtb_u_u1507) dtb_u_u1508) dtb_u_u1511) dtb_u_u1517) in (match dtb_u_u1528 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1529) -> (let dtb_u_u1531 = (Base_dDiag.C_Check_ErrC (dtb_u_u1529)) in dtb_u_u1531)
  | Base_dDiag.C_Check_OkC (dtb_u_u1533) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1507)) dtb_u_u1533) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1534; B_dData_dPair.f_Pair_second = dtb_u_u1535 } -> (let dtb_u_u1543 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1517) in (let dtb_u_u1545 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1507)) ((v_preloadKeepOf dtb_u_u1512) dtb_u_u1535)) dtb_u_u1534) in dtb_u_u1545))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1481 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadModulesPartsIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1511 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1512 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1520 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u1528 = (((((Loader_dFlatten.v_loadProjectModulesWithPreloaded_u_udirect nFs) ctx) names) dtb_u_u1511) _u_ueffTok) in (match dtb_u_u1528 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1529) -> (let dtb_u_u1531 = (Base_dDiag.C_Check_ErrC (dtb_u_u1529)) in dtb_u_u1531)
  | Base_dDiag.C_Check_OkC (dtb_u_u1533) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1533) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1534; B_dData_dPair.f_Pair_second = dtb_u_u1535 } -> (let dtb_u_u1543 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u1545 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf dtb_u_u1512) dtb_u_u1535)) dtb_u_u1534) in dtb_u_u1545))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 1543 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith = (fun (dtb_u_u1547 : string) (dtb_u_u1548 : string) (dtb_u_u1549 : string) (dtb_u_u1550 : string) (dtb_u_u1556 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1557 : string) (dtb_u_u1558 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (dtb_u_u1559 : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (dtb_u_u1560 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1561 : bool) (dtb_u_u1562 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let dtb_u_u1563 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1556) in (let dtb_u_u1564 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf dtb_u_u1558)) in (let dtb_u_u1565 = ((B_dData_dList.v_filter (fun (dtb_u_u1591 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1591) = dtb_u_u1563))) dtb_u_u1564) in (let dtb_u_u1566 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1565)) (B_dData_dPair.v_firstOf dtb_u_u1558)) in (let dtb_u_u1567 = ((B_dData_dList.v_concatMap Driver_dIface.v_miRecordsOf) dtb_u_u1560) in (let dtb_u_u1568 = ((B_dData_dList.v_concatMap Driver_dIface.v_miPreparedOf) dtb_u_u1560) in (let dtb_u_u1569 = (Driver_dDt_dElabStart.v_depStartOf dtb_u_u1559) in (match (((((v_dtElabFullWithPrepared (B_dData_dPair.v_firstOf dtb_u_u1569)) (B_dData_dPair.v_secondOf dtb_u_u1569)) dtb_u_u1567) dtb_u_u1568) dtb_u_u1566) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1570) -> (let dtb_u_u1572 = (Base_dDiag.C_Check_ErrC (dtb_u_u1570)) in (Obj.repr ((fun (dtb_u_u1573 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1572))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1574) -> (let dtb_u_u1575 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) dtb_u_u1559)) (Elab_dTypes.v_dtProgDatas dtb_u_u1574)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) dtb_u_u1559)) (Elab_dTypes.v_dtProgDefs dtb_u_u1574)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1574); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1574); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1574); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1574); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1574); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1574).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1574).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1574) } in (let dtb_u_u1576 = ((v_unitOwnersOfModules dtb_u_u1564) dtb_u_u1560) in (let dtb_u_u1577 = { f_CheckedPackage_checkedProgram = dtb_u_u1574; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1558); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1558); f_CheckedPackage_checkedInherited = (v_cachedNamesOf dtb_u_u1559); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1574) } in (Obj.repr ((fun (dtb_u_u1582 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1585 = (((((((((((v_splitGenerate_u_udirect dtb_u_u1547) dtb_u_u1548) dtb_u_u1549) dtb_u_u1550) dtb_u_u1556) dtb_u_u1576) (B_dData_dPair.v_firstOf dtb_u_u1558)) dtb_u_u1575) dtb_u_u1561) dtb_u_u1562) dtb_u_u1582) in (let dtb_u_u1587 = (match dtb_u_u1585 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1589) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1589))
  | Base_dDiag.C_Check_OkC (dtb_u_u1590) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1590; B_dData_dPair.f_Pair_second = dtb_u_u1577 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1587))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1543 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (printResult : bool) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1563 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1564 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf parts)) in (let dtb_u_u1565 = ((B_dData_dList.v_filter (fun (dtb_u_u1591 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1591) = dtb_u_u1563))) dtb_u_u1564) in (let dtb_u_u1566 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1565)) (B_dData_dPair.v_firstOf parts)) in (let dtb_u_u1567 = ((B_dData_dList.v_concatMap Driver_dIface.v_miRecordsOf) ifaces) in (let dtb_u_u1568 = ((B_dData_dList.v_concatMap Driver_dIface.v_miPreparedOf) ifaces) in (let dtb_u_u1569 = (Driver_dDt_dElabStart.v_depStartOf deps) in (match (((((v_dtElabFullWithPrepared (B_dData_dPair.v_firstOf dtb_u_u1569)) (B_dData_dPair.v_secondOf dtb_u_u1569)) dtb_u_u1567) dtb_u_u1568) dtb_u_u1566) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1570) -> (let dtb_u_u1572 = (Base_dDiag.C_Check_ErrC (dtb_u_u1570)) in dtb_u_u1572)
  | Base_dDiag.C_Check_OkC (dtb_u_u1574) -> (let dtb_u_u1575 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas dtb_u_u1574)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps)) (Elab_dTypes.v_dtProgDefs dtb_u_u1574)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1574); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1574); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1574); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1574); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1574); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1574).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1574).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1574) } in (let dtb_u_u1576 = ((v_unitOwnersOfModules dtb_u_u1564) ifaces) in (let dtb_u_u1577 = { f_CheckedPackage_checkedProgram = dtb_u_u1574; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1574) } in (let dtb_u_u1585 = (((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u1576) (B_dData_dPair.v_firstOf parts)) dtb_u_u1575) printResult) extraDefLocs) _u_ueffTok) in (let dtb_u_u1587 = (match dtb_u_u1585 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1589) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1589))
  | Base_dDiag.C_Check_OkC (dtb_u_u1590) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1590; B_dData_dPair.f_Pair_second = dtb_u_u1577 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1587)))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1527 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces = (fun (dtb_u_u1592 : string) (dtb_u_u1593 : string) (dtb_u_u1594 : string) (dtb_u_u1595 : string) (dtb_u_u1601 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1602 : string) (dtb_u_u1603 : bool) (dtb_u_u1604 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1609 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1612 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1609) in (let dtb_u_u1620 = (((((((v_dtLoadPartsWithIfaces_u_udirect dtb_u_u1592) dtb_u_u1594) dtb_u_u1595) dtb_u_u1601) dtb_u_u1602) dtb_u_u1604) dtb_u_u1609) in (let dtb_u_u1626 = Obj.obj ((match dtb_u_u1620 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1628) -> (Obj.magic (let dtb_u_u1630 = (Base_dDiag.C_Check_ErrC (dtb_u_u1628)) in (Obj.repr ((fun (dtb_u_u1631 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1630)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1632) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1601)) (B_dData_dPair.v_secondOf dtb_u_u1632)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1604))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1633) -> (Obj.magic (let dtb_u_u1635 = (Base_dDiag.C_Check_ErrC (dtb_u_u1633)) in (Obj.repr ((fun (dtb_u_u1636 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1635)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1637) -> (((((((((((v_dtSplitPartsOursWith dtb_u_u1592) dtb_u_u1593) dtb_u_u1594) dtb_u_u1595) dtb_u_u1601) dtb_u_u1602) (B_dData_dPair.v_secondOf dtb_u_u1632)) dtb_u_u1637) dtb_u_u1604) dtb_u_u1603) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1638 = (dtb_u_u1626 dtb_u_u1609) in (let dtb_u_u1646 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1609) in (let dtb_u_u1648 = dtb_u_u1638 in dtb_u_u1648))))))))))

# 1527 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1612 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1620 = (((((((v_dtLoadPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) entry) ifaces) _u_ueffTok) in (let dtb_u_u1626 = Obj.obj ((match dtb_u_u1620 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1628) -> (Obj.magic (let dtb_u_u1630 = (Base_dDiag.C_Check_ErrC (dtb_u_u1628)) in (Obj.repr ((fun (dtb_u_u1631 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1630)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1632) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1632)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1633) -> (Obj.magic (let dtb_u_u1635 = (Base_dDiag.C_Check_ErrC (dtb_u_u1633)) in (Obj.repr ((fun (dtb_u_u1636 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1635)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1637) -> (((((((((((v_dtSplitPartsOursWith nFs) nConsole) nEnv) nProcess) ctx) entry) (B_dData_dPair.v_secondOf dtb_u_u1632)) dtb_u_u1637) ifaces) printResult) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1638 = (dtb_u_u1626 _u_ueffTok) in (let dtb_u_u1646 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1648 = dtb_u_u1638 in dtb_u_u1648)))))))

# 1587 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts = (fun (dtb_u_u1650 : string) (dtb_u_u1651 : string) (dtb_u_u1652 : string) (dtb_u_u1653 : string) (dtb_u_u1659 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1660 : string) (dtb_u_u1661 : bool) -> (Obj.repr ((fun (dtb_u_u1666 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1669 = ((((((v_dtLoadPartsForCheck_u_udirect dtb_u_u1650) dtb_u_u1652) dtb_u_u1653) dtb_u_u1659) dtb_u_u1660) dtb_u_u1666) in (match dtb_u_u1669 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1670) -> (let dtb_u_u1672 = (Base_dDiag.C_Check_ErrC (dtb_u_u1670)) in dtb_u_u1672)
  | Base_dDiag.C_Check_OkC (dtb_u_u1674) -> (let dtb_u_u1675 = (B_dData_dPair.v_secondOf dtb_u_u1674) in (let dtb_u_u1676 = (B_dData_dPair.v_firstOf dtb_u_u1674) in (let dtb_u_u1677 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf dtb_u_u1675)) in (let dtb_u_u1678 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1677)) (B_dData_dPair.v_firstOf dtb_u_u1675)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1678) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1679) -> (let dtb_u_u1681 = (Base_dDiag.C_Check_ErrC (dtb_u_u1679)) in dtb_u_u1681)
  | Base_dDiag.C_Check_OkC (dtb_u_u1683) -> (let dtb_u_u1691 = (((((((((((v_splitGenerate_u_udirect dtb_u_u1650) dtb_u_u1651) dtb_u_u1652) dtb_u_u1653) dtb_u_u1659) ((v_unitOwnersOfModules dtb_u_u1677) B_dData_dList.C_List_Nil)) (B_dData_dPair.v_firstOf dtb_u_u1675)) dtb_u_u1683) dtb_u_u1661) B_dData_dList.C_List_Nil) dtb_u_u1666) in (let dtb_u_u1693 = (match dtb_u_u1691 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1695) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1695))
  | Base_dDiag.C_Check_OkC (dtb_u_u1696) -> (let dtb_u_u1697 = ((B_dData_dList.v_append dtb_u_u1676) (Elab_dTypes.v_dtProgWarnings dtb_u_u1683)) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1696; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = dtb_u_u1683; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1675); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1675); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1697 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1693))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1587 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) _u_ueffTok -> (let dtb_u_u1669 = ((((((v_dtLoadPartsForCheck_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (match dtb_u_u1669 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1670) -> (let dtb_u_u1672 = (Base_dDiag.C_Check_ErrC (dtb_u_u1670)) in dtb_u_u1672)
  | Base_dDiag.C_Check_OkC (dtb_u_u1674) -> (let dtb_u_u1675 = (B_dData_dPair.v_secondOf dtb_u_u1674) in (let dtb_u_u1676 = (B_dData_dPair.v_firstOf dtb_u_u1674) in (let dtb_u_u1677 = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf dtb_u_u1675)) in (let dtb_u_u1678 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1677)) (B_dData_dPair.v_firstOf dtb_u_u1675)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1678) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1679) -> (let dtb_u_u1681 = (Base_dDiag.C_Check_ErrC (dtb_u_u1679)) in dtb_u_u1681)
  | Base_dDiag.C_Check_OkC (dtb_u_u1683) -> (let dtb_u_u1691 = (((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) ((v_unitOwnersOfModules dtb_u_u1677) B_dData_dList.C_List_Nil)) (B_dData_dPair.v_firstOf dtb_u_u1675)) dtb_u_u1683) printResult) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u1693 = (match dtb_u_u1691 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1695) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1695))
  | Base_dDiag.C_Check_OkC (dtb_u_u1696) -> (let dtb_u_u1697 = ((B_dData_dList.v_append dtb_u_u1676) (Elab_dTypes.v_dtProgWarnings dtb_u_u1683)) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1696; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = dtb_u_u1683; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1675); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1675); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1697 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1693))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1617 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarnsPair = (fun (f : (Loader_dModules.t_Module B_dData_dList.t_List) -> (Elab_dTypes.t_DtDef B_dData_dList.t_List) -> Base_dDiag.t_Diagnostic B_dData_dList.t_List) (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (let checked = (B_dData_dPair.v_secondOf p) in (let warns = ((B_dData_dList.v_append (B_dData_dPair.v_firstOf p)) ((f (checked).f_CheckedPackage_checkedModules) (Elab_dTypes.v_dtProgDefs (checked).f_CheckedPackage_checkedProgram))) in { B_dData_dPair.f_Pair_first = warns; B_dData_dPair.f_Pair_second = { checked with f_CheckedPackage_checkedWarnings = warns } })))

# 1249 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPackageIncrementalParts = (fun (dtb_u_u1702 : string) (dtb_u_u1703 : string) (dtb_u_u1704 : string) (dtb_u_u1709 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1710 : string) (dtb_u_u1711 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1712 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1717 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1720 = ((((((((v_dtLoadPartsIncremental_u_udirect dtb_u_u1702) dtb_u_u1703) dtb_u_u1704) dtb_u_u1709) dtb_u_u1710) dtb_u_u1711) dtb_u_u1712) dtb_u_u1717) in (let dtb_u_u1722 = (match dtb_u_u1720 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1724) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1724))
  | Base_dDiag.C_Check_OkC (dtb_u_u1725) -> (match ((((v_dtIncrementalChecked dtb_u_u1709) dtb_u_u1725) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1709)) (B_dData_dPair.v_secondOf dtb_u_u1725)) dtb_u_u1711)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1709)) (B_dData_dPair.v_secondOf dtb_u_u1725)) dtb_u_u1712)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1726) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1726))
  | Base_dDiag.C_Check_OkC (dtb_u_u1727) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair (Driver_dDt_dWarn.v_unusedWarnsForPackage dtb_u_u1709)) { B_dData_dPair.f_Pair_first = (dtb_u_u1727).f_CheckedPackage_checkedWarnings; B_dData_dPair.f_Pair_second = dtb_u_u1727 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1722))))))

# 1249 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPackageIncrementalParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1720 = ((((((((v_dtLoadPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) entry) depIfaces) cleanIfaces) _u_ueffTok) in (let dtb_u_u1722 = (match dtb_u_u1720 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1724) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1724))
  | Base_dDiag.C_Check_OkC (dtb_u_u1725) -> (match ((((v_dtIncrementalChecked ctx) dtb_u_u1725) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1725)) depIfaces)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1725)) cleanIfaces)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1726) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1726))
  | Base_dDiag.C_Check_OkC (dtb_u_u1727) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair (Driver_dDt_dWarn.v_unusedWarnsForPackage ctx)) { B_dData_dPair.f_Pair_first = (dtb_u_u1727).f_CheckedPackage_checkedWarnings; B_dData_dPair.f_Pair_second = dtb_u_u1727 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1722)))

# 1498 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryPackageIncrementalParts = (fun (dtb_u_u1728 : string) (dtb_u_u1729 : string) (dtb_u_u1730 : string) (dtb_u_u1735 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1736 : string B_dData_dList.t_List) (dtb_u_u1737 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1738 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1743 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1746 = ((((((((v_dtLoadModulesPartsIncremental_u_udirect dtb_u_u1728) dtb_u_u1729) dtb_u_u1730) dtb_u_u1735) dtb_u_u1736) dtb_u_u1737) dtb_u_u1738) dtb_u_u1743) in (let dtb_u_u1748 = (match dtb_u_u1746 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1750) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1750))
  | Base_dDiag.C_Check_OkC (dtb_u_u1751) -> (match ((((v_dtIncrementalChecked dtb_u_u1735) dtb_u_u1751) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1735)) (B_dData_dPair.v_secondOf dtb_u_u1751)) dtb_u_u1737)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1735)) (B_dData_dPair.v_secondOf dtb_u_u1751)) dtb_u_u1738)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1752) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1752))
  | Base_dDiag.C_Check_OkC (dtb_u_u1753) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair (Driver_dDt_dWarn.v_unusedWarnsForLibrary dtb_u_u1735)) { B_dData_dPair.f_Pair_first = (dtb_u_u1753).f_CheckedPackage_checkedWarnings; B_dData_dPair.f_Pair_second = dtb_u_u1753 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1748))))))

# 1498 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryPackageIncrementalParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) (depIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1746 = ((((((((v_dtLoadModulesPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) names) depIfaces) cleanIfaces) _u_ueffTok) in (let dtb_u_u1748 = (match dtb_u_u1746 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1750) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1750))
  | Base_dDiag.C_Check_OkC (dtb_u_u1751) -> (match ((((v_dtIncrementalChecked ctx) dtb_u_u1751) (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1751)) depIfaces)) (((v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1751)) cleanIfaces)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1752) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1752))
  | Base_dDiag.C_Check_OkC (dtb_u_u1753) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair (Driver_dDt_dWarn.v_unusedWarnsForLibrary ctx)) { B_dData_dPair.f_Pair_first = (dtb_u_u1753).f_CheckedPackage_checkedWarnings; B_dData_dPair.f_Pair_second = dtb_u_u1753 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1748)))

# 1624 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarns = (fun (f : (Loader_dModules.t_Module B_dData_dList.t_List) -> (Elab_dTypes.t_DtDef B_dData_dList.t_List) -> Base_dDiag.t_Diagnostic B_dData_dList.t_List) (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> ((Base_dCommon.v_bind r) (fun (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair f) p))))))

# 1631 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering = (fun (dtb_u_u1757 : string) (dtb_u_u1758 : string) (dtb_u_u1759 : string) (dtb_u_u1764 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1765 : string) -> (Obj.repr ((fun (dtb_u_u1770 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1773 = ((((((v_dtLoad_u_udirect dtb_u_u1757) dtb_u_u1758) dtb_u_u1759) dtb_u_u1764) dtb_u_u1765) dtb_u_u1770) in (let dtb_u_u1775 = (match dtb_u_u1773 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1777) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1777))
  | Base_dDiag.C_Check_OkC (dtb_u_u1778) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dPair.v_firstOf dtb_u_u1778))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1775))))))

# 1631 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1773 = ((((((v_dtLoad_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u1775 = (match dtb_u_u1773 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1777) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1777))
  | Base_dDiag.C_Check_OkC (dtb_u_u1778) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dPair.v_firstOf dtb_u_u1778))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1775)))

# 1642 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering = (fun (dtb_u_u1779 : string) (dtb_u_u1780 : string) (dtb_u_u1781 : string) (dtb_u_u1786 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1787 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1792 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1795 = ((((((v_dtLoadModulesParts_u_udirect dtb_u_u1779) dtb_u_u1780) dtb_u_u1781) dtb_u_u1786) dtb_u_u1787) dtb_u_u1792) in (let dtb_u_u1797 = (match dtb_u_u1795 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1799) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1799))
  | Base_dDiag.C_Check_OkC (dtb_u_u1800) -> (Elab_dDriver.v_elabProgramErrors (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u1800)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1797))))))

# 1642 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1795 = ((((((v_dtLoadModulesParts_u_udirect nFs) nEnv) nProcess) ctx) names) _u_ueffTok) in (let dtb_u_u1797 = (match dtb_u_u1795 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1799) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1799))
  | Base_dDiag.C_Check_OkC (dtb_u_u1800) -> (Elab_dDriver.v_elabProgramErrors (v_dtProjectDecls (B_dData_dPair.v_secondOf dtb_u_u1800)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1797)))

# 1654 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkDtProgramOf = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.lower") (fun (_u : int) -> (((Lowering_dProgram.v_lowerProgramOf datas) defs) globals)))) (fun (programIr : Vuna_dIr_dModel.t_IrProgram) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.gen") (fun (_u : int) -> ((Vuna_dTarget_dOcaml_dAssembly.v_checkUnitParts (Vuna_dIr_dModel.v_irProgSharedOf programIr)) (Vuna_dIr_dModel.v_irProgUnitOf programIr))))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC (0)))))))

# 133 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkDeclsWithWarns = (fun (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "decls-ready") else 0) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (_u : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (_u : int) -> decls))))) with
  | Base_dDiag.C_Check_ErrC (dtb__465) -> (Base_dDiag.C_Check_ErrC (dtb__465))
  | Base_dDiag.C_Check_OkC (dtb__466) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb__466)) (Elab_dTypes.v_dtProgDefs dtb__466)) (Elab_dTypes.v_dtProgGlobals dtb__466)) with
  | Base_dDiag.C_Check_ErrC (dtb__467) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb__467)))
  | Base_dDiag.C_Check_OkC (dtb__468) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append loaderWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings dtb__466)) (Driver_dDt_dWarn.v_warnUnusedDefsIn (Elab_dTypes.v_dtProgDefs dtb__466)))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 165 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPartsWithProgram = (fun (dtb_u_u1821 : string) (dtb_u_u1822 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u1827 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1828 = Obj.obj (dtb_u_u1822) in (let dtb_u_u1830 = (dtb_u_u1828 dtb_u_u1827) in (let dtb_u_u1832 = (match dtb_u_u1830 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1834) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1834))
  | Base_dDiag.C_Check_OkC (dtb_u_u1835) -> (let dtb_u_u1836 = (B_dData_dPair.v_secondOf dtb_u_u1835) in (let dtb_u_u1837 = (B_dData_dPair.v_firstOf dtb_u_u1835) in (let dtb_u_u1838 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u1836)) (B_dData_dPair.v_firstOf dtb_u_u1836)) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u1839 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u1840 : int) -> dtb_u_u1838))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1841) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1841))
  | Base_dDiag.C_Check_OkC (dtb_u_u1842) -> (let dtb_u_u1843 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u1844 = ((B_dData_dList.v_append dtb_u_u1837) (Elab_dTypes.v_dtProgWarnings dtb_u_u1842)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u1845 : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u1842)) (Elab_dTypes.v_dtProgDefs dtb_u_u1842)) (Elab_dTypes.v_dtProgGlobals dtb_u_u1842)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1846) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u1846)))
  | Base_dDiag.C_Check_OkC (dtb_u_u1847) -> (let dtb_u_u1848 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1844; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = dtb_u_u1842; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1836); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1836); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1844 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1832)))))))

# 165 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPartsWithProgram_u_udirect = (fun (pkg : string) (loaded : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u1828 = Obj.obj (loaded) in (let dtb_u_u1830 = (dtb_u_u1828 _u_ueffTok) in (let dtb_u_u1832 = (match dtb_u_u1830 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1834) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1834))
  | Base_dDiag.C_Check_OkC (dtb_u_u1835) -> (let dtb_u_u1836 = (B_dData_dPair.v_secondOf dtb_u_u1835) in (let dtb_u_u1837 = (B_dData_dPair.v_firstOf dtb_u_u1835) in (let dtb_u_u1838 = ((v_sealOpaqueDecls (B_dData_dPair.v_secondOf dtb_u_u1836)) (B_dData_dPair.v_firstOf dtb_u_u1836)) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u1839 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u1840 : int) -> dtb_u_u1838))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1841) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1841))
  | Base_dDiag.C_Check_OkC (dtb_u_u1842) -> (let dtb_u_u1843 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u1844 = ((B_dData_dList.v_append dtb_u_u1837) (Elab_dTypes.v_dtProgWarnings dtb_u_u1842)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u1845 : int) -> (match (((v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u1842)) (Elab_dTypes.v_dtProgDefs dtb_u_u1842)) (Elab_dTypes.v_dtProgGlobals dtb_u_u1842)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1846) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u1846)))
  | Base_dDiag.C_Check_OkC (dtb_u_u1847) -> (let dtb_u_u1848 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1844; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = dtb_u_u1842; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf dtb_u_u1836); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf dtb_u_u1836); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1844 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1832))))

# 155 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckWithProgramParts = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (((((v_dtLoadPartsForCheck nFs) nEnv) nProcess) ctx) entry)))

# 155 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckWithProgramParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (((((v_dtLoadPartsForCheck nFs) nEnv) nProcess) ctx) entry))) _u_ueffTok))

# 159 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryWithProgramParts = (fun (dtb_u_u1858 : string) (dtb_u_u1859 : string) (dtb_u_u1860 : string) (dtb_u_u1865 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1866 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1871 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1874 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1865)) (((((v_dtLoadModulesParts dtb_u_u1858) dtb_u_u1859) dtb_u_u1860) dtb_u_u1865) dtb_u_u1866)) dtb_u_u1871) in (let dtb_u_u1876 = ((v_addUnusedWarns (Driver_dDt_dWarn.v_unusedWarnsForLibrary dtb_u_u1865)) dtb_u_u1874) in dtb_u_u1876))))))

# 159 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryWithProgramParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1874 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (((((v_dtLoadModulesParts nFs) nEnv) nProcess) ctx) names)) _u_ueffTok) in (let dtb_u_u1876 = ((v_addUnusedWarns (Driver_dDt_dWarn.v_unusedWarnsForLibrary ctx)) dtb_u_u1874) in dtb_u_u1876)))

# 242 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck = (fun (dtb_u_u1878 : string) (dtb_u_u1879 : string) (dtb_u_u1880 : string) (dtb_u_u1885 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1886 : string) -> (Obj.repr ((fun (dtb_u_u1891 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1894 = ((((((v_dtLoadPartsForCheck_u_udirect dtb_u_u1878) dtb_u_u1879) dtb_u_u1880) dtb_u_u1885) dtb_u_u1886) dtb_u_u1891) in (let dtb_u_u1896 = (match dtb_u_u1894 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1898) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1898))
  | Base_dDiag.C_Check_OkC (dtb_u_u1899) -> (let dtb_u_u1900 = (B_dData_dPair.v_secondOf dtb_u_u1899) in (let dtb_u_u1901 = (B_dData_dPair.v_secondOf dtb_u_u1900) in (let dtb_u_u1902 = ((v_sealOpaqueDecls dtb_u_u1901) (B_dData_dPair.v_firstOf dtb_u_u1900)) in ((v_checkDeclsWithWarns (B_dData_dPair.v_firstOf dtb_u_u1899)) dtb_u_u1902))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1896))))))

# 242 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1894 = ((((((v_dtLoadPartsForCheck_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u1896 = (match dtb_u_u1894 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1898) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1898))
  | Base_dDiag.C_Check_OkC (dtb_u_u1899) -> (let dtb_u_u1900 = (B_dData_dPair.v_secondOf dtb_u_u1899) in (let dtb_u_u1901 = (B_dData_dPair.v_secondOf dtb_u_u1900) in (let dtb_u_u1902 = ((v_sealOpaqueDecls dtb_u_u1901) (B_dData_dPair.v_firstOf dtb_u_u1900)) in ((v_checkDeclsWithWarns (B_dData_dPair.v_firstOf dtb_u_u1899)) dtb_u_u1902))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1896)))

# 875 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckOursParts = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let parts = (B_dData_dPair.v_secondOf resolved) in (let loaderWarns = (B_dData_dPair.v_firstOf resolved) in (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dPair.v_secondOf parts)) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_sealModule) ours)) (B_dData_dPair.v_firstOf parts)) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_miRecordsOf) ifaces) in (let preparedAux = ((B_dData_dList.v_concatMap Driver_dIface.v_miPreparedOf) ifaces) in (let start = (Driver_dDt_dElabStart.v_depStartOf deps) in ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (B_dData_dPair.v_firstOf start)) (B_dData_dPair.v_secondOf start)) termRecords) preparedAux) decls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas prog)) in ((Base_dCommon.v_bind (((v_checkDtProgramOf allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = warns; B_dData_dPair.f_Pair_second = { f_CheckedPackage_checkedProgram = prog; f_CheckedPackage_checkedModules = (B_dData_dPair.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dPair.v_firstOf parts); f_CheckedPackage_checkedInherited = (v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = warns } }))))))))))))))))))

# 389 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces = (fun (dtb_u_u1921 : string) (dtb_u_u1922 : string) (dtb_u_u1923 : string) (dtb_u_u1928 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1929 : string) (dtb_u_u1930 : string) (dtb_u_u1931 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let dtb_u_u1932 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1931)))) else 0) in (Obj.repr ((fun (dtb_u_u1937 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1940 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1921) dtb_u_u1928) dtb_u_u1929) dtb_u_u1930) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1931)) dtb_u_u1937) in (match dtb_u_u1940 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1941) -> (let dtb_u_u1943 = (Base_dDiag.C_Check_ErrC (dtb_u_u1941)) in dtb_u_u1943)
  | Base_dDiag.C_Check_OkC (dtb_u_u1945) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1928)) dtb_u_u1945) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1946; B_dData_dPair.f_Pair_second = dtb_u_u1947 } -> (let dtb_u_u1948 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1928)) dtb_u_u1947) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1931)) in (let dtb_u_u1949 = (if ((B_dData_dList.v_length dtb_u_u1948) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1948))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1948) = 0) then (let dtb_u_u1951 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1928)) ((v_preloadKeepOf dtb_u_u1931) dtb_u_u1947)) dtb_u_u1946) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1953) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1953))
  | Base_dDiag.C_Check_OkC (dtb_u_u1954) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1928)) (B_dData_dPair.v_secondOf dtb_u_u1954)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1931))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1955) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1955))
  | Base_dDiag.C_Check_OkC (dtb_u_u1956) -> (match ((((v_dtCheckOursParts dtb_u_u1928) dtb_u_u1954) dtb_u_u1956) dtb_u_u1931) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1957) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1957))
  | Base_dDiag.C_Check_OkC (dtb_u_u1958) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1958)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1951) else ((Obj.magic ((((((v_dtCheckSource dtb_u_u1921) dtb_u_u1922) dtb_u_u1923) dtb_u_u1928) dtb_u_u1929) dtb_u_u1930)) dtb_u_u1937))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 389 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1932 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u1940 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u1940 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1941) -> (let dtb_u_u1943 = (Base_dDiag.C_Check_ErrC (dtb_u_u1941)) in dtb_u_u1943)
  | Base_dDiag.C_Check_OkC (dtb_u_u1945) -> (match ((v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1945) with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1946; B_dData_dPair.f_Pair_second = dtb_u_u1947 } -> (let dtb_u_u1948 = (((v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1947) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) ifaces)) in (let dtb_u_u1949 = (if ((B_dData_dList.v_length dtb_u_u1948) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u1948))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u1948) = 0) then (let dtb_u_u1951 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((v_preloadKeepOf ifaces) dtb_u_u1947)) dtb_u_u1946) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1953) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1953))
  | Base_dDiag.C_Check_OkC (dtb_u_u1954) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u1954)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1955) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1955))
  | Base_dDiag.C_Check_OkC (dtb_u_u1956) -> (match ((((v_dtCheckOursParts ctx) dtb_u_u1954) dtb_u_u1956) ifaces) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1957) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1957))
  | Base_dDiag.C_Check_OkC (dtb_u_u1958) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u1958)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1951) else ((Obj.magic ((((((v_dtCheckSource nFs) nEnv) nProcess) ctx) label) source)) _u_ueffTok))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1238 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceChecked = (fun (dtb_u_u1959 : string) (dtb_u_u1960 : string) (dtb_u_u1961 : string) (dtb_u_u1966 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1967 : string) (dtb_u_u1968 : string) -> (Obj.repr ((fun (dtb_u_u1973 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1976 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u1959) dtb_u_u1966) dtb_u_u1967) dtb_u_u1968) dtb_u_u1973) in (match dtb_u_u1976 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1977) -> (let dtb_u_u1979 = (Base_dDiag.C_Check_ErrC (dtb_u_u1977)) in dtb_u_u1979)
  | Base_dDiag.C_Check_OkC (dtb_u_u1981) -> (let dtb_u_u1989 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1973) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1966)) (let dtb_u_u1991 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1966)) dtb_u_u1981) in (Obj.repr ((fun (dtb_u_u1992 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1991)))))) dtb_u_u1973))
  | _ -> failwith "DT: impossible branch"
))))))

# 1238 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceChecked_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1976 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (match dtb_u_u1976 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1977) -> (let dtb_u_u1979 = (Base_dDiag.C_Check_ErrC (dtb_u_u1977)) in dtb_u_u1979)
  | Base_dDiag.C_Check_OkC (dtb_u_u1981) -> (let dtb_u_u1989 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (let dtb_u_u1991 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u1981) in (Obj.repr ((fun (dtb_u_u1992 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1991)))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))

# 280 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckModuleFile = (fun (dtb_u_u1993 : string) (dtb_u_u1994 : string) (dtb_u_u1995 : string) (dtb_u_u2000 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2001 : string) -> (Obj.repr ((fun (dtb_u_u2006 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2009 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1993) dtb_u_u2001) dtb_u_u2006) in (let dtb_u_u2017 = (((((((v_dtCheckSourceChecked_u_udirect dtb_u_u1993) dtb_u_u1994) dtb_u_u1995) dtb_u_u2000) dtb_u_u2001) dtb_u_u2009) dtb_u_u2006) in (let dtb_u_u2019 = (match dtb_u_u2017 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2021) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2021))
  | Base_dDiag.C_Check_OkC (dtb_u_u2022) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u2022)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2019)))))))

# 280 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckModuleFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (let dtb_u_u2009 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u2017 = (((((((v_dtCheckSourceChecked_u_udirect nFs) nEnv) nProcess) ctx) path) dtb_u_u2009) _u_ueffTok) in (let dtb_u_u2019 = (match dtb_u_u2017 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2021) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2021))
  | Base_dDiag.C_Check_OkC (dtb_u_u2022) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf dtb_u_u2022)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2019))))

# 1468 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPackageWithIfacesParts = (fun (dtb_u_u2023 : string) (dtb_u_u2024 : string) (dtb_u_u2025 : string) (dtb_u_u2030 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2031 : string) (dtb_u_u2032 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2037 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2040 = (((((((v_dtLoadPartsWithIfaces_u_udirect dtb_u_u2023) dtb_u_u2024) dtb_u_u2025) dtb_u_u2030) dtb_u_u2031) dtb_u_u2032) dtb_u_u2037) in (let dtb_u_u2042 = (match dtb_u_u2040 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2044) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2044))
  | Base_dDiag.C_Check_OkC (dtb_u_u2045) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2030)) (B_dData_dPair.v_secondOf dtb_u_u2045)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u2032))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2046) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2046))
  | Base_dDiag.C_Check_OkC (dtb_u_u2047) -> ((Base_dCommon.v_bind ((((v_dtCheckOursParts dtb_u_u2030) dtb_u_u2045) dtb_u_u2047) dtb_u_u2032)) (fun (dtb_u_u2048 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair (Driver_dDt_dWarn.v_unusedWarnsForPackage dtb_u_u2030)) dtb_u_u2048)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2042))))))

# 1468 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPackageWithIfacesParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2040 = (((((((v_dtLoadPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) entry) ifaces) _u_ueffTok) in (let dtb_u_u2042 = (match dtb_u_u2040 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2044) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2044))
  | Base_dDiag.C_Check_OkC (dtb_u_u2045) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u2045)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2046) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2046))
  | Base_dDiag.C_Check_OkC (dtb_u_u2047) -> ((Base_dCommon.v_bind ((((v_dtCheckOursParts ctx) dtb_u_u2045) dtb_u_u2047) ifaces)) (fun (dtb_u_u2048 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair (Driver_dDt_dWarn.v_unusedWarnsForPackage ctx)) dtb_u_u2048)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2042)))

# 1511 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryPackageWithIfacesParts = (fun (dtb_u_u2049 : string) (dtb_u_u2050 : string) (dtb_u_u2051 : string) (dtb_u_u2056 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2057 : string B_dData_dList.t_List) (dtb_u_u2058 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2063 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2066 = (((((((v_dtLoadModulesPartsWithIfaces_u_udirect dtb_u_u2049) dtb_u_u2050) dtb_u_u2051) dtb_u_u2056) dtb_u_u2057) dtb_u_u2058) dtb_u_u2063) in (let dtb_u_u2068 = (match dtb_u_u2066 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2070) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2070))
  | Base_dDiag.C_Check_OkC (dtb_u_u2071) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2056)) (B_dData_dPair.v_secondOf dtb_u_u2071)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u2058))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2072) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2072))
  | Base_dDiag.C_Check_OkC (dtb_u_u2073) -> ((Base_dCommon.v_bind ((((v_dtCheckOursParts dtb_u_u2056) dtb_u_u2071) dtb_u_u2073) dtb_u_u2058)) (fun (dtb_u_u2074 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair (Driver_dDt_dWarn.v_unusedWarnsForLibrary dtb_u_u2056)) dtb_u_u2074)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2068))))))

# 1511 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryPackageWithIfacesParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2066 = (((((((v_dtLoadModulesPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) names) ifaces) _u_ueffTok) in (let dtb_u_u2068 = (match dtb_u_u2066 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2070) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2070))
  | Base_dDiag.C_Check_OkC (dtb_u_u2071) -> (match (Driver_dDt_dElabStart.v_shiftedDepPrograms (((v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (B_dData_dPair.v_secondOf dtb_u_u2071)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2072) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2072))
  | Base_dDiag.C_Check_OkC (dtb_u_u2073) -> ((Base_dCommon.v_bind ((((v_dtCheckOursParts ctx) dtb_u_u2071) dtb_u_u2073) ifaces)) (fun (dtb_u_u2074 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair (Driver_dDt_dWarn.v_unusedWarnsForLibrary ctx)) dtb_u_u2074)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2068)))

# 68 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedProgram = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__519; f_CheckedPackage_checkedModules = dtb__520; f_CheckedPackage_checkedEntryDecls = dtb__521; f_CheckedPackage_checkedInherited = dtb__522; f_CheckedPackage_checkedWarnings = dtb__523 } -> dtb__519
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedModules = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__524; f_CheckedPackage_checkedModules = dtb__525; f_CheckedPackage_checkedEntryDecls = dtb__526; f_CheckedPackage_checkedInherited = dtb__527; f_CheckedPackage_checkedWarnings = dtb__528 } -> dtb__525
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedEntryDecls = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__529; f_CheckedPackage_checkedModules = dtb__530; f_CheckedPackage_checkedEntryDecls = dtb__531; f_CheckedPackage_checkedInherited = dtb__532; f_CheckedPackage_checkedWarnings = dtb__533 } -> dtb__531
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedInherited = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__534; f_CheckedPackage_checkedModules = dtb__535; f_CheckedPackage_checkedEntryDecls = dtb__536; f_CheckedPackage_checkedInherited = dtb__537; f_CheckedPackage_checkedWarnings = dtb__538 } -> dtb__537
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedWarnings = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__539; f_CheckedPackage_checkedModules = dtb__540; f_CheckedPackage_checkedEntryDecls = dtb__541; f_CheckedPackage_checkedInherited = dtb__542; f_CheckedPackage_checkedWarnings = dtb__543 } -> dtb__543
  | _ -> failwith "DT: impossible branch"
))

# 558 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaId = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__544; f_GenMeta_genMetaName = dtb__545; f_GenMeta_genMetaKind = dtb__546 } -> dtb__544
  | _ -> failwith "DT: impossible branch"
))

# 559 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaName = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__547; f_GenMeta_genMetaName = dtb__548; f_GenMeta_genMetaKind = dtb__549 } -> dtb__548
  | _ -> failwith "DT: impossible branch"
))

# 560 "Vuna/Compiler/Driver/Dt.vuna"
let v_genMetaKind = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__550; f_GenMeta_genMetaName = dtb__551; f_GenMeta_genMetaKind = dtb__552 } -> dtb__552
  | _ -> failwith "DT: impossible branch"
))

# 952 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheKey = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__553; f_AuxCache_auxCacheDecls = dtb__554; f_AuxCache_auxCacheStart = dtb__555; f_AuxCache_auxCacheDepCps = dtb__556; f_AuxCache_auxCacheCleanCps = dtb__557 } -> dtb__553
  | _ -> failwith "DT: impossible branch"
))

# 953 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheDecls = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__558; f_AuxCache_auxCacheDecls = dtb__559; f_AuxCache_auxCacheStart = dtb__560; f_AuxCache_auxCacheDepCps = dtb__561; f_AuxCache_auxCacheCleanCps = dtb__562 } -> dtb__559
  | _ -> failwith "DT: impossible branch"
))

# 954 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheStart = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__563; f_AuxCache_auxCacheDecls = dtb__564; f_AuxCache_auxCacheStart = dtb__565; f_AuxCache_auxCacheDepCps = dtb__566; f_AuxCache_auxCacheCleanCps = dtb__567 } -> dtb__565
  | _ -> failwith "DT: impossible branch"
))

# 955 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheDepCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__568; f_AuxCache_auxCacheDecls = dtb__569; f_AuxCache_auxCacheStart = dtb__570; f_AuxCache_auxCacheDepCps = dtb__571; f_AuxCache_auxCacheCleanCps = dtb__572 } -> dtb__571
  | _ -> failwith "DT: impossible branch"
))

# 956 "Vuna/Compiler/Driver/Dt.vuna"
let v_auxCacheCleanCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__573; f_AuxCache_auxCacheDecls = dtb__574; f_AuxCache_auxCacheStart = dtb__575; f_AuxCache_auxCacheDepCps = dtb__576; f_AuxCache_auxCacheCleanCps = dtb__577 } -> dtb__577
  | _ -> failwith "DT: impossible branch"
))

# 989 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartEc = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__578; f_DtIncrSetup_dsStartGlobals = dtb__579; f_DtIncrSetup_dsTermRecords = dtb__580; f_DtIncrSetup_dsPrepared = dtb__581; f_DtIncrSetup_dsDecls = dtb__582; f_DtIncrSetup_dsWarns = dtb__583; f_DtIncrSetup_dsDepCps = dtb__584; f_DtIncrSetup_dsCleanCps = dtb__585; f_DtIncrSetup_dsNext = dtb__586 } -> dtb__578
  | _ -> failwith "DT: impossible branch"
))

# 990 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartGlobals = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__587; f_DtIncrSetup_dsStartGlobals = dtb__588; f_DtIncrSetup_dsTermRecords = dtb__589; f_DtIncrSetup_dsPrepared = dtb__590; f_DtIncrSetup_dsDecls = dtb__591; f_DtIncrSetup_dsWarns = dtb__592; f_DtIncrSetup_dsDepCps = dtb__593; f_DtIncrSetup_dsCleanCps = dtb__594; f_DtIncrSetup_dsNext = dtb__595 } -> dtb__588
  | _ -> failwith "DT: impossible branch"
))

# 991 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsTermRecords = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__596; f_DtIncrSetup_dsStartGlobals = dtb__597; f_DtIncrSetup_dsTermRecords = dtb__598; f_DtIncrSetup_dsPrepared = dtb__599; f_DtIncrSetup_dsDecls = dtb__600; f_DtIncrSetup_dsWarns = dtb__601; f_DtIncrSetup_dsDepCps = dtb__602; f_DtIncrSetup_dsCleanCps = dtb__603; f_DtIncrSetup_dsNext = dtb__604 } -> dtb__598
  | _ -> failwith "DT: impossible branch"
))

# 992 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsPrepared = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__605; f_DtIncrSetup_dsStartGlobals = dtb__606; f_DtIncrSetup_dsTermRecords = dtb__607; f_DtIncrSetup_dsPrepared = dtb__608; f_DtIncrSetup_dsDecls = dtb__609; f_DtIncrSetup_dsWarns = dtb__610; f_DtIncrSetup_dsDepCps = dtb__611; f_DtIncrSetup_dsCleanCps = dtb__612; f_DtIncrSetup_dsNext = dtb__613 } -> dtb__608
  | _ -> failwith "DT: impossible branch"
))

# 993 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDecls = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__614; f_DtIncrSetup_dsStartGlobals = dtb__615; f_DtIncrSetup_dsTermRecords = dtb__616; f_DtIncrSetup_dsPrepared = dtb__617; f_DtIncrSetup_dsDecls = dtb__618; f_DtIncrSetup_dsWarns = dtb__619; f_DtIncrSetup_dsDepCps = dtb__620; f_DtIncrSetup_dsCleanCps = dtb__621; f_DtIncrSetup_dsNext = dtb__622 } -> dtb__618
  | _ -> failwith "DT: impossible branch"
))

# 994 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsWarns = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__623; f_DtIncrSetup_dsStartGlobals = dtb__624; f_DtIncrSetup_dsTermRecords = dtb__625; f_DtIncrSetup_dsPrepared = dtb__626; f_DtIncrSetup_dsDecls = dtb__627; f_DtIncrSetup_dsWarns = dtb__628; f_DtIncrSetup_dsDepCps = dtb__629; f_DtIncrSetup_dsCleanCps = dtb__630; f_DtIncrSetup_dsNext = dtb__631 } -> dtb__628
  | _ -> failwith "DT: impossible branch"
))

# 995 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDepCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__632; f_DtIncrSetup_dsStartGlobals = dtb__633; f_DtIncrSetup_dsTermRecords = dtb__634; f_DtIncrSetup_dsPrepared = dtb__635; f_DtIncrSetup_dsDecls = dtb__636; f_DtIncrSetup_dsWarns = dtb__637; f_DtIncrSetup_dsDepCps = dtb__638; f_DtIncrSetup_dsCleanCps = dtb__639; f_DtIncrSetup_dsNext = dtb__640 } -> dtb__638
  | _ -> failwith "DT: impossible branch"
))

# 996 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsCleanCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__641; f_DtIncrSetup_dsStartGlobals = dtb__642; f_DtIncrSetup_dsTermRecords = dtb__643; f_DtIncrSetup_dsPrepared = dtb__644; f_DtIncrSetup_dsDecls = dtb__645; f_DtIncrSetup_dsWarns = dtb__646; f_DtIncrSetup_dsDepCps = dtb__647; f_DtIncrSetup_dsCleanCps = dtb__648; f_DtIncrSetup_dsNext = dtb__649 } -> dtb__648
  | _ -> failwith "DT: impossible branch"
))

# 997 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsNext = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__650; f_DtIncrSetup_dsStartGlobals = dtb__651; f_DtIncrSetup_dsTermRecords = dtb__652; f_DtIncrSetup_dsPrepared = dtb__653; f_DtIncrSetup_dsDecls = dtb__654; f_DtIncrSetup_dsWarns = dtb__655; f_DtIncrSetup_dsDepCps = dtb__656; f_DtIncrSetup_dsCleanCps = dtb__657; f_DtIncrSetup_dsNext = dtb__658 } -> dtb__658
  | _ -> failwith "DT: impossible branch"
))

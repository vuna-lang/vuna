open Vuna_runtime
type t_CheckedPackage = { f_CheckedPackage_checkedProgram : Elab_dTypes.t_DtProgram; f_CheckedPackage_checkedModules : Loader_dModules.t_Module Core.t_List; f_CheckedPackage_checkedEntryDecls : Frontend_dAst.t_Decl Core.t_List; f_CheckedPackage_checkedInherited : string Core.t_List; f_CheckedPackage_checkedWarnings : Base_dDiagnostic.t_Diagnostic Core.t_List }
and t_DtIncrInput = { f_DtIncrInput_diCtx : Frontend_dPackages_dPkg.t_PackageContext; f_DtIncrInput_diResolved : Loader_dLoad.t_ResolvedProject; f_DtIncrInput_diDepIfaces : Driver_dIface.t_ModuleState Core.t_List; f_DtIncrInput_diCleanIfaces : Driver_dIface.t_ModuleState Core.t_List; f_DtIncrInput_diCache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe }
and t_DtIncrSetup = { f_DtIncrSetup_dsStartEc : Elab_dTypes.t_Ec; f_DtIncrSetup_dsStartGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List; f_DtIncrSetup_dsTermRecords : Elab_dRecords.t_RecordMeta Core.t_List; f_DtIncrSetup_dsPrepared : Frontend_dAst.t_Decl Core.t_List; f_DtIncrSetup_dsDecls : Frontend_dAst.t_Decl Core.t_List; f_DtIncrSetup_dsWarns : Base_dDiagnostic.t_Diagnostic Core.t_List; f_DtIncrSetup_dsDepCps : Driver_dCache.t_CachedProgram Core.t_List; f_DtIncrSetup_dsCleanCps : Driver_dCache.t_CachedProgram Core.t_List; f_DtIncrSetup_dsNext : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe }

# 52 "Vunac/Driver/Dt/Check.vuna"
let v_checkDeclsWithWarns = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (modules : Loader_dModules.t_Module Core.t_List) (loaderWarns : Base_dDiagnostic.t_Diagnostic Core.t_List) (decls : Frontend_dAst.t_Decl Core.t_List) -> (let _u = (if ((dtp_log_on 2) "Vunac.Driver.Dt.Check") then (((dtp_log_emit 2) "Vunac.Driver.Dt.Check") "decls-ready") else 0) in (match ((Base_dCompilerObs.v_obsCheck "vuna.elab") (fun (_u : int) -> ((Driver_dDt_dBuiltinElab.v_elabProgramWithBuiltin ctx) ((Base_dCompilerObs.v_obsPure "vuna.elab.rast") (fun (_u : int) -> decls))))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__0) -> (Base_dDiagnostic.C_Check_ErrC (dtb__0))
  | Base_dDiagnostic.C_Check_OkC (dtb__1) -> (let _u = (if ((dtp_log_on 2) "Vunac.Driver.Dt.Check") then (((dtp_log_emit 2) "Vunac.Driver.Dt.Check") "elab-done") else 0) in ((Base_dCompilerObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (match (((Driver_dDt_dUtil.v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb__1)) (Elab_dTypes.v_dtProgDefs dtb__1)) (Elab_dTypes.v_dtProgGlobals dtb__1)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__2) -> (Obj.magic (Base_dDiagnostic.C_Check_ErrC (dtb__2)))
  | Base_dDiagnostic.C_Check_OkC (dtb__3) -> (let _u = (if ((dtp_log_on 2) "Vunac.Driver.Dt.Check") then (((dtp_log_emit 2) "Vunac.Driver.Dt.Check") "codegen-check-done") else 0) in (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append loaderWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings dtb__1)) (((((Driver_dDt_dWarn.v_unusedWarns ctx) modules) (Driver_dDt_dUtil.v_instSymsOf dtb__1)) (Elab_dTypes.v_dtProgDatas dtb__1)) (Elab_dTypes.v_dtProgDefs dtb__1)))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 84 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckPartsWithProgram = (fun (dtb_u_u16 : string) (dtb_u_u17 : Driver_dIface.t_ModuleState Core.t_List) (dtb_u_u18 : Loader_dLoad.t_ResolvedProject Base_dDiagnostic.t_Check Core.t_Eff) -> (Obj.repr ((fun dtb_u_u23 -> (let dtb_u_u24 = Obj.obj (dtb_u_u18) in (let dtb_u_u26 = (dtb_u_u24 dtb_u_u23) in (let dtb_u_u28 = (match dtb_u_u26 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u30) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u30))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u31) -> (let dtb_u_u32 = (dtb_u_u31).Loader_dLoad.f_ResolvedProject_rpWarnings in (let dtb_u_u33 = (dtb_u_u31).Loader_dLoad.f_ResolvedProject_rpDecls in (let dtb_u_u34 = (dtb_u_u31).Loader_dLoad.f_ResolvedProject_rpModules in (let dtb_u_u35 = ((Driver_dDt_dSeal.v_sealOpaqueDecls dtb_u_u34) dtb_u_u33) in (match ((Base_dCompilerObs.v_obsCheck "vuna.elab") (fun (dtb_u_u36 : int) -> ((Driver_dDt_dBuiltinElab.v_elabProgramWithIfaces dtb_u_u17) ((Base_dCompilerObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u37 : int) -> dtb_u_u35))))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u38) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u38))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u39) -> (let dtb_u_u40 = (if ((dtp_log_on 2) "Vunac.Driver.Dt.Check") then (((dtp_log_emit 2) "Vunac.Driver.Dt.Check") "elab-done") else 0) in (let dtb_u_u41 = ((B_dData_dList.v_append dtb_u_u32) (Elab_dTypes.v_dtProgWarnings dtb_u_u39)) in ((Base_dCompilerObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u42 : int) -> (match (((Driver_dDt_dUtil.v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u39)) (Elab_dTypes.v_dtProgDefs dtb_u_u39)) (Elab_dTypes.v_dtProgGlobals dtb_u_u39)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u43) -> (Obj.magic (Base_dDiagnostic.C_Check_ErrC (dtb_u_u43)))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u44) -> (let dtb_u_u45 = (if ((dtp_log_on 2) "Vunac.Driver.Dt.Check") then (((dtp_log_emit 2) "Vunac.Driver.Dt.Check") "codegen-check-done") else 0) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u41; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u39; f_CheckedPackage_checkedModules = dtb_u_u34; f_CheckedPackage_checkedEntryDecls = dtb_u_u33; f_CheckedPackage_checkedInherited = Core.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u41 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u28)))))))

# 84 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckPartsWithProgram_u_udirect = (fun (_upkg : string) (builtin : Driver_dIface.t_ModuleState Core.t_List) (loaded : Loader_dLoad.t_ResolvedProject Base_dDiagnostic.t_Check Core.t_Eff) _u_ueffTok -> (let dtb_u_u24 = Obj.obj (loaded) in (let dtb_u_u26 = (dtb_u_u24 _u_ueffTok) in (let dtb_u_u28 = (match dtb_u_u26 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u30) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u30))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u31) -> (let dtb_u_u32 = (dtb_u_u31).Loader_dLoad.f_ResolvedProject_rpWarnings in (let dtb_u_u33 = (dtb_u_u31).Loader_dLoad.f_ResolvedProject_rpDecls in (let dtb_u_u34 = (dtb_u_u31).Loader_dLoad.f_ResolvedProject_rpModules in (let dtb_u_u35 = ((Driver_dDt_dSeal.v_sealOpaqueDecls dtb_u_u34) dtb_u_u33) in (match ((Base_dCompilerObs.v_obsCheck "vuna.elab") (fun (dtb_u_u36 : int) -> ((Driver_dDt_dBuiltinElab.v_elabProgramWithIfaces builtin) ((Base_dCompilerObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u37 : int) -> dtb_u_u35))))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u38) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u38))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u39) -> (let dtb_u_u40 = (if ((dtp_log_on 2) "Vunac.Driver.Dt.Check") then (((dtp_log_emit 2) "Vunac.Driver.Dt.Check") "elab-done") else 0) in (let dtb_u_u41 = ((B_dData_dList.v_append dtb_u_u32) (Elab_dTypes.v_dtProgWarnings dtb_u_u39)) in ((Base_dCompilerObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u42 : int) -> (match (((Driver_dDt_dUtil.v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u39)) (Elab_dTypes.v_dtProgDefs dtb_u_u39)) (Elab_dTypes.v_dtProgGlobals dtb_u_u39)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u43) -> (Obj.magic (Base_dDiagnostic.C_Check_ErrC (dtb_u_u43)))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u44) -> (let dtb_u_u45 = (if ((dtp_log_on 2) "Vunac.Driver.Dt.Check") then (((dtp_log_emit 2) "Vunac.Driver.Dt.Check") "codegen-check-done") else 0) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u41; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u39; f_CheckedPackage_checkedModules = dtb_u_u34; f_CheckedPackage_checkedEntryDecls = dtb_u_u33; f_CheckedPackage_checkedInherited = Core.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u41 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u28))))

# 115 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheck = (fun (dtb_u_u46 : string) (dtb_u_u47 : string) (dtb_u_u48 : string) (dtb_u_u53 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u54 : string) -> (Obj.repr ((fun dtb_u_u59 -> (let dtb_u_u62 = ((((((Driver_dDt_dLoad.v_dtLoadParts_u_udirect dtb_u_u46) dtb_u_u47) dtb_u_u48) dtb_u_u53) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (dtb_u_u54))) dtb_u_u59) in (let dtb_u_u64 = (match dtb_u_u62 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u66) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u66))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u67) -> (let dtb_u_u68 = (dtb_u_u67).Loader_dLoad.f_ResolvedProject_rpWarnings in (let dtb_u_u69 = (dtb_u_u67).Loader_dLoad.f_ResolvedProject_rpDecls in (let dtb_u_u70 = (dtb_u_u67).Loader_dLoad.f_ResolvedProject_rpModules in (let dtb_u_u71 = dtb_u_u70 in (let dtb_u_u72 = ((Driver_dDt_dSeal.v_sealOpaqueDecls dtb_u_u70) dtb_u_u69) in ((((v_checkDeclsWithWarns dtb_u_u53) dtb_u_u71) dtb_u_u68) dtb_u_u72))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u64))))))

# 115 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheck_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u62 = ((((((Driver_dDt_dLoad.v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u64 = (match dtb_u_u62 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u66) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u66))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u67) -> (let dtb_u_u68 = (dtb_u_u67).Loader_dLoad.f_ResolvedProject_rpWarnings in (let dtb_u_u69 = (dtb_u_u67).Loader_dLoad.f_ResolvedProject_rpDecls in (let dtb_u_u70 = (dtb_u_u67).Loader_dLoad.f_ResolvedProject_rpModules in (let dtb_u_u71 = dtb_u_u70 in (let dtb_u_u72 = ((Driver_dDt_dSeal.v_sealOpaqueDecls dtb_u_u70) dtb_u_u69) in ((((v_checkDeclsWithWarns ctx) dtb_u_u71) dtb_u_u68) dtb_u_u72))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u64)))

# 145 "Vunac/Driver/Dt/Check.vuna"
let v_dtSourceHasModuleHeader = (fun (path : string) (text : string) -> (match ((Frontend_dParser.v_parseSource path) text) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__16) -> false
  | Base_dDiagnostic.C_Check_OkC (dtb__17) -> (let nd_uscrut4 = dtb__17 in (match nd_uscrut4 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb__18; Frontend_dAst.f_SourceFile_sourceFileImports = dtb__19; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb__20; Frontend_dAst.f_SourceFile_sourceFileMacros = dtb__21; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb__22; Frontend_dAst.f_SourceFile_sourceFileExports = dtb__23; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb__24; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb__25 } -> (match dtb__18 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__26) -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 138 "Vunac/Driver/Dt/Check.vuna"
let v_dtFileHasModuleHeader = (fun (dtb_u_u87 : string) (dtb_u_u88 : string) (dtb_u_u89 : string) (dtb_u_u94 : string) -> (Obj.repr ((fun dtb_u_u99 -> (let dtb_u_u102 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u87) dtb_u_u94) dtb_u_u99) in (let dtb_u_u104 = ((v_dtSourceHasModuleHeader dtb_u_u94) dtb_u_u102) in dtb_u_u104))))))

# 138 "Vunac/Driver/Dt/Check.vuna"
let v_dtFileHasModuleHeader_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (path : string) _u_ueffTok -> (let dtb_u_u102 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u104 = ((v_dtSourceHasModuleHeader path) dtb_u_u102) in dtb_u_u104)))

# 216 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckOursParts = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : Loader_dLoad.t_ResolvedProject) (deps : Driver_dCache.t_CachedProgram Core.t_List) (ifaces : Driver_dIface.t_ModuleState Core.t_List) -> (let loaderWarns = (resolved).Loader_dLoad.f_ResolvedProject_rpWarnings in (let ownDecls = (resolved).Loader_dLoad.f_ResolvedProject_rpDecls in (let ownModules = (resolved).Loader_dLoad.f_ResolvedProject_rpModules in (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder ownModules) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dDt_dSeal.v_sealModule) ours)) ownDecls) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let preparedAux = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces) in (let start = (Driver_dDt_dElabStart.v_depStartOf deps) in ((Base_dCheck.v_bind (((((Driver_dDt_dUtil.v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf start)) (B_dData_dTuple_dOps.v_secondOf start)) termRecords) preparedAux) decls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas prog)) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (((Driver_dDt_dUtil.v_checkDtProgramOf allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))))) (fun (_u : int) -> (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = warns; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = prog; f_CheckedPackage_checkedModules = ownModules; f_CheckedPackage_checkedEntryDecls = ownDecls; f_CheckedPackage_checkedInherited = (Driver_dDt_dUtil.v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = warns } })))))))))))))))))))

# 254 "Vunac/Driver/Dt/Check.vuna"
let v_checkedOfCore = (fun (mc0 : (Base_dDiagnostic.t_Diagnostic Core.t_List, t_CheckedPackage B_dData_dMaybe.t_Maybe, Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__29; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__30; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__31 } -> dtb__30
  | _ -> failwith "DT: impossible branch"
))

# 293 "Vunac/Driver/Dt/Check.vuna"
let v_dtIncrementalSetup = (fun (inp : t_DtIncrInput) -> (let ctx = (inp).f_DtIncrInput_diCtx in (let resolved = (inp).f_DtIncrInput_diResolved in (let depIfaces = (inp).f_DtIncrInput_diDepIfaces in (let cleanIfaces = (inp).f_DtIncrInput_diCleanIfaces in (let cache = (inp).f_DtIncrInput_diCache in (let parts = (Driver_dDt_dUtil.v_resolvedParts resolved) in (let loaderWarns = (Driver_dDt_dUtil.v_resolvedWarns resolved) in (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let cleanNames = (Driver_dIface.v_moduleNamesOf cleanIfaces) in (let dirtyOurs = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (((Core.v__x61__x61_ B_dClass_dEq.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Bool) ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) cleanNames)) false))) ours) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dDt_dSeal.v_sealModule) dirtyOurs)) (B_dData_dTuple_dOps.v_firstOf parts)) in (let _u = ((Base_dCompilerObs.v_obsCounter "vuna.elab.incr.clean") (B_dData_dList.v_length cleanIfaces)) in (let _u = ((Base_dCompilerObs.v_obsCounter "vuna.elab.incr.dirty") (B_dData_dList.v_length dirtyOurs)) in (let _u = ((Base_dCompilerObs.v_obsCounter "vuna.elab.incr.decls") (B_dData_dList.v_length decls)) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in (let key = (((Driver_dDt_dSessionCache.v_dtAuxKey pkgName) depIfaces) cleanIfaces) in (let cacheable = ((bi_natAdd (B_dData_dList.v_length depIfaces) (B_dData_dList.v_length cleanIfaces)) > 0) in (let hit = (if cacheable then ((Driver_dDt_dSessionCache.v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let depCps = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__35) -> (dtb__35).Driver_dDt_dSessionCache.f_AuxCache_auxCacheDepCps
  | B_dData_dMaybe.C_Maybe_Nothing -> (Driver_dDt_dElabStart.v_depProgramsOf depIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let cleanCps = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__34) -> (dtb__34).Driver_dDt_dSessionCache.f_AuxCache_auxCacheCleanCps
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_map Driver_dIface.v_msCachedOf) cleanIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let ifacePrepared = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in (let start = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__33) -> (dtb__33).Driver_dDt_dSessionCache.f_AuxCache_auxCacheStart
  | B_dData_dMaybe.C_Maybe_Nothing -> (Driver_dDt_dElabStart.v_depStartOf ((B_dData_dList.v_append depCps) cleanCps))
  | _ -> failwith "DT: impossible branch"
) in (let prepared = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__32) -> (Base_dDiagnostic.C_Check_OkC ((dtb__32).Driver_dDt_dSessionCache.f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (ifacePrepared))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCheck.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl Core.t_List) -> (let next = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ Driver_dDt_dSessionCache.f_AuxCache_auxCacheKey = key; Driver_dDt_dSessionCache.f_AuxCache_auxCacheDecls = preparedAux; Driver_dDt_dSessionCache.f_AuxCache_auxCacheStart = start; Driver_dDt_dSessionCache.f_AuxCache_auxCacheDepCps = depCps; Driver_dDt_dSessionCache.f_AuxCache_auxCacheCleanCps = cleanCps })) else B_dData_dMaybe.C_Maybe_Nothing) in (Base_dDiagnostic.C_Check_OkC ({ f_DtIncrSetup_dsStartEc = (B_dData_dTuple_dOps.v_firstOf start); f_DtIncrSetup_dsStartGlobals = (B_dData_dTuple_dOps.v_secondOf start); f_DtIncrSetup_dsTermRecords = termRecords; f_DtIncrSetup_dsPrepared = preparedAux; f_DtIncrSetup_dsDecls = decls; f_DtIncrSetup_dsWarns = loaderWarns; f_DtIncrSetup_dsDepCps = depCps; f_DtIncrSetup_dsCleanCps = cleanCps; f_DtIncrSetup_dsNext = next })))))))))))))))))))))))))))))))

# 364 "Vunac/Driver/Dt/Check.vuna"
let v_incrementalUnusedWarns = (fun (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module Core.t_List) (mc2 : string Core.t_List) (mc3 : Elab_dTypes.t_DtData Core.t_List) (mc4 : string B_dData_dMaybe.t_Maybe) (mc5 : Elab_dTypes.t_DtDef Core.t_List) -> (match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__36) -> ((B_dData_dList.v_filter (fun (d : Base_dDiagnostic.t_Diagnostic) -> ((Base_dDiagnostic.v_diagFileOf d) = dtb__36))) (((((Driver_dDt_dWarn.v_unusedWarns mc0) mc1) mc2) mc3) mc5))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 370 "Vunac/Driver/Dt/Check.vuna"
let v_dtElabIncrementalCore = (fun (inp : t_DtIncrInput) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.lsp.goals.setup") (fun (_u : int) -> (v_dtIncrementalSetup inp)))) (fun (s : t_DtIncrSetup) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.lsp.goals.elab") (fun (_u : int) -> ((((Elab_dDriver.v_elabInfoWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsDecls)))) (fun (info : Elab_dDriver.t_DtElabInfo) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = info; B_dData_dTuple.f_Tuple2_t2_u1 = (s).f_DtIncrSetup_dsNext })))))))

# 383 "Vunac/Driver/Dt/Check.vuna"
let v_dtFinishPackageScoped = (fun (loaderWarns : Base_dDiagnostic.t_Diagnostic Core.t_List) (depCps : Driver_dCache.t_CachedProgram Core.t_List) (cleanCps : Driver_dCache.t_CachedProgram Core.t_List) (prog : Elab_dTypes.t_DtProgram) (parts : (Frontend_dAst.t_Decl Core.t_List, Loader_dModules.t_Module Core.t_List) B_dData_dTuple.t_Tuple2) (next : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) -> (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) cleanCps)) (Elab_dTypes.v_dtProgDefs prog))); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) cleanCps)) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (let checked = { f_CheckedPackage_checkedProgram = assembled; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf parts); f_CheckedPackage_checkedInherited = (Driver_dDt_dUtil.v_cachedNamesOf depCps); f_CheckedPackage_checkedWarnings = warns } in (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in ((Base_dCheck.v_bind (((Driver_dDt_dUtil.v_dtCheckScoped allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just (checked)); B_dData_dTuple.f_Tuple2_t2_u1 = next })))))))))

# 409 "Vunac/Driver/Dt/Check.vuna"
let v_dtFinishScoped = (fun (depCps : Driver_dCache.t_CachedProgram Core.t_List) (cleanCps : Driver_dCache.t_CachedProgram Core.t_List) (prog : Elab_dTypes.t_DtProgram) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in (let newDefs = (Elab_dTypes.v_dtProgDefs prog) in ((Base_dCheck.v_bind (((Driver_dDt_dUtil.v_dtCheckScoped allDatas) newDefs) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = cache })))))))

# 345 "Vunac/Driver/Dt/Check.vuna"
let v_dtIncrementalCheckedCore = (fun (inp : t_DtIncrInput) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) -> (let ctx = (inp).f_DtIncrInput_diCtx in (let resolved = (inp).f_DtIncrInput_diResolved in ((Base_dCheck.v_bind (v_dtIncrementalSetup inp)) (fun (s : t_DtIncrSetup) -> ((Base_dCheck.v_bind (((((Driver_dDt_dUtil.v_dtElabFullWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsPrepared) (s).f_DtIncrSetup_dsDecls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let warns = ((B_dData_dList.v_append (s).f_DtIncrSetup_dsWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings prog)) ((((((v_incrementalUnusedWarns ctx) (Driver_dDt_dUtil.v_resolvedModules resolved)) (Driver_dDt_dUtil.v_instSymsOf prog)) (Elab_dTypes.v_dtProgDatas prog)) unusedFile) (Elab_dTypes.v_dtProgDefs prog)))) in ((Base_dCheck.v_bind (if needPackage then ((((((v_dtFinishPackageScoped (s).f_DtIncrSetup_dsWarns) (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (Driver_dDt_dUtil.v_resolvedParts resolved)) (s).f_DtIncrSetup_dsNext) else ((((v_dtFinishScoped (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (s).f_DtIncrSetup_dsNext))) (fun (r : (t_CheckedPackage B_dData_dMaybe.t_Maybe, Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = warns; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf r); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf r) }))))))))))))

# 266 "Vunac/Driver/Dt/Check.vuna"
let v_dtIncrementalChecked = (fun (inp : t_DtIncrInput) -> ((Base_dCheck.v_bind (((v_dtIncrementalCheckedCore inp) true) B_dData_dMaybe.C_Maybe_Nothing)) (fun (r : (Base_dDiagnostic.t_Diagnostic Core.t_List, t_CheckedPackage B_dData_dMaybe.t_Maybe, Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3) -> (match (v_checkedOfCore r) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__37) -> (Base_dDiagnostic.C_Check_OkC (dtb__37))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal "incremental check produced no package")
  | _ -> failwith "DT: impossible branch"
))))

# 439 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckSourceIncrementalWith = (fun (dtb_u_u207 : string) (dtb_u_u208 : string) (dtb_u_u209 : string) (dtb_u_u214 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u215 : string) (dtb_u_u216 : string) (dtb_u_u217 : Driver_dIface.t_ModuleState Core.t_List) (dtb_u_u218 : Driver_dIface.t_ModuleState Core.t_List) (dtb_u_u219 : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) (dtb_u_u220 : bool) (dtb_u_u221 : string B_dData_dMaybe.t_Maybe) -> (let dtb_u_u222 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u214) in (let dtb_u_u223 = ((Driver_dBuiltinState.v_withBuiltinModules dtb_u_u214) ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u217)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u218)))) in (let dtb_u_u224 = ((B_dData_dList.v_append (Driver_dBuiltinState.v_builtinIfacesFor dtb_u_u214)) ((B_dData_dList.v_append dtb_u_u217) dtb_u_u218)) in (Obj.repr ((fun dtb_u_u229 -> (let dtb_u_u232 = ((((((Loader_dLoad.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u207) dtb_u_u214) dtb_u_u215) dtb_u_u216) dtb_u_u223) dtb_u_u229) in (let dtb_u_u234 = (match dtb_u_u232 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u236) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u236))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u237) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports dtb_u_u222) dtb_u_u237) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u238; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u239 } -> (let dtb_u_u240 = (((Driver_dDt_dMaterialize.v_missingDepModules dtb_u_u222) dtb_u_u239) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u224)) in (let dtb_u_u241 = (if ((B_dData_dList.v_length dtb_u_u240) > 0) then (if ((dtp_log_on 3) "Vunac.Driver.Dt.Check") then (((dtp_log_emit 3) "Vunac.Driver.Dt.Check") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u240))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u240) > 0) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = false; B_dData_dTuple.f_Tuple4_t4_u1 = Core.C_List_Nil; B_dData_dTuple.f_Tuple4_t4_u2 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u219 })) else (match (((Loader_dLoad.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u214)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u224) dtb_u_u239)) dtb_u_u238) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u242) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u242))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u243) -> (let dtb_u_u244 = (((v_dtIncrementalCheckedCore { f_DtIncrInput_diCtx = dtb_u_u214; f_DtIncrInput_diResolved = dtb_u_u243; f_DtIncrInput_diDepIfaces = (((Driver_dDt_dMaterialize.v_materializedDeps dtb_u_u222) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u243)) dtb_u_u217); f_DtIncrInput_diCleanIfaces = (((Driver_dDt_dMaterialize.v_materializedOwn dtb_u_u222) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u243)) dtb_u_u218); f_DtIncrInput_diCache = dtb_u_u219 }) dtb_u_u220) dtb_u_u221) in (match dtb_u_u244 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u245) -> (match dtb_u_u245 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u246; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u247; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u248 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = true; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u246; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u247; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u248 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u249) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u249))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u234)))))))))

# 439 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckSourceIncrementalWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState Core.t_List) (cleanIfaces : Driver_dIface.t_ModuleState Core.t_List) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u222 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u223 = ((Driver_dBuiltinState.v_withBuiltinModules ctx) ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces)))) in (let dtb_u_u224 = ((B_dData_dList.v_append (Driver_dBuiltinState.v_builtinIfacesFor ctx)) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in (let dtb_u_u232 = ((((((Loader_dLoad.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u223) _u_ueffTok) in (let dtb_u_u234 = (match dtb_u_u232 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u236) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u236))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u237) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports dtb_u_u222) dtb_u_u237) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u238; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u239 } -> (let dtb_u_u240 = (((Driver_dDt_dMaterialize.v_missingDepModules dtb_u_u222) dtb_u_u239) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u224)) in (let dtb_u_u241 = (if ((B_dData_dList.v_length dtb_u_u240) > 0) then (if ((dtp_log_on 3) "Vunac.Driver.Dt.Check") then (((dtp_log_emit 3) "Vunac.Driver.Dt.Check") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u240))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u240) > 0) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = false; B_dData_dTuple.f_Tuple4_t4_u1 = Core.C_List_Nil; B_dData_dTuple.f_Tuple4_t4_u2 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple4_t4_u3 = cache })) else (match (((Loader_dLoad.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u224) dtb_u_u239)) dtb_u_u238) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u242) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u242))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u243) -> (let dtb_u_u244 = (((v_dtIncrementalCheckedCore { f_DtIncrInput_diCtx = ctx; f_DtIncrInput_diResolved = dtb_u_u243; f_DtIncrInput_diDepIfaces = (((Driver_dDt_dMaterialize.v_materializedDeps dtb_u_u222) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u243)) depIfaces); f_DtIncrInput_diCleanIfaces = (((Driver_dDt_dMaterialize.v_materializedOwn dtb_u_u222) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u243)) cleanIfaces); f_DtIncrInput_diCache = cache }) needPackage) unusedFile) in (match dtb_u_u244 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u245) -> (match dtb_u_u245 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u246; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u247; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u248 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = true; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u246; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u247; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u248 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u249) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u249))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u234))))))

# 428 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckSourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState Core.t_List) (cleanIfaces : Driver_dIface.t_ModuleState Core.t_List) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) -> (((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing))

# 428 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState Core.t_List) (cleanIfaces : Driver_dIface.t_ModuleState Core.t_List) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) _u_ueffTok -> ((((((((((((v_dtCheckSourceIncrementalWith_u_udirect nFs) nEnv) nProcess) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok))

# 435 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckEntrySourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState Core.t_List) (cleanIfaces : Driver_dIface.t_ModuleState Core.t_List) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) -> (((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label))))

# 435 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckEntrySourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState Core.t_List) (cleanIfaces : Driver_dIface.t_ModuleState Core.t_List) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((((((((((((v_dtCheckSourceIncrementalWith_u_udirect nFs) nEnv) nProcess) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label))) _u_ueffTok))

# 474 "Vunac/Driver/Dt/Check.vuna"
let v_dtElabSourceIncremental = (fun (dtb_u_u277 : string) (dtb_u_u278 : string) (dtb_u_u279 : string) (dtb_u_u284 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u285 : string) (dtb_u_u286 : string) (dtb_u_u287 : Driver_dIface.t_ModuleState Core.t_List) (dtb_u_u288 : Driver_dIface.t_ModuleState Core.t_List) (dtb_u_u289 : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u290 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u284) in (let dtb_u_u291 = ((Driver_dBuiltinState.v_withBuiltinModules dtb_u_u284) ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u287)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u288)))) in (let dtb_u_u292 = ((B_dData_dList.v_append (Driver_dBuiltinState.v_builtinIfacesFor dtb_u_u284)) ((B_dData_dList.v_append dtb_u_u287) dtb_u_u288)) in (Obj.repr ((fun dtb_u_u297 -> (let dtb_u_u300 = ((((((Loader_dLoad.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u277) dtb_u_u284) dtb_u_u285) dtb_u_u286) dtb_u_u291) dtb_u_u297) in (let dtb_u_u302 = (match dtb_u_u300 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u304) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u304))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u305) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports dtb_u_u290) dtb_u_u305) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u306; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u307 } -> (let dtb_u_u308 = (((Driver_dDt_dMaterialize.v_missingDepModules dtb_u_u290) dtb_u_u307) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u292)) in (let dtb_u_u309 = (if ((B_dData_dList.v_length dtb_u_u308) > 0) then (Base_dCompilerObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u308) > 0) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = false; B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dDriver.v_dtElabInfoEmpty; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u289 })) else (match (((Loader_dLoad.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u284)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u292) dtb_u_u307)) dtb_u_u306) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u310) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u310))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u311) -> (match (v_dtElabIncrementalCore { f_DtIncrInput_diCtx = dtb_u_u284; f_DtIncrInput_diResolved = dtb_u_u311; f_DtIncrInput_diDepIfaces = (((Driver_dDt_dMaterialize.v_materializedDeps dtb_u_u290) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u311)) dtb_u_u287); f_DtIncrInput_diCleanIfaces = (((Driver_dDt_dMaterialize.v_materializedOwn dtb_u_u290) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u311)) dtb_u_u288); f_DtIncrInput_diCache = dtb_u_u289 }) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u312) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u312))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u313) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = true; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u313); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u313) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u302)))))))))

# 474 "Vunac/Driver/Dt/Check.vuna"
let v_dtElabSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState Core.t_List) (cleanIfaces : Driver_dIface.t_ModuleState Core.t_List) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u290 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u291 = ((Driver_dBuiltinState.v_withBuiltinModules ctx) ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces)))) in (let dtb_u_u292 = ((B_dData_dList.v_append (Driver_dBuiltinState.v_builtinIfacesFor ctx)) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in (let dtb_u_u300 = ((((((Loader_dLoad.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u291) _u_ueffTok) in (let dtb_u_u302 = (match dtb_u_u300 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u304) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u304))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u305) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports dtb_u_u290) dtb_u_u305) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u306; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u307 } -> (let dtb_u_u308 = (((Driver_dDt_dMaterialize.v_missingDepModules dtb_u_u290) dtb_u_u307) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u292)) in (let dtb_u_u309 = (if ((B_dData_dList.v_length dtb_u_u308) > 0) then (Base_dCompilerObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u308) > 0) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = false; B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dDriver.v_dtElabInfoEmpty; B_dData_dTuple.f_Tuple3_t3_u2 = cache })) else (match (((Loader_dLoad.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u292) dtb_u_u307)) dtb_u_u306) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u310) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u310))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u311) -> (match (v_dtElabIncrementalCore { f_DtIncrInput_diCtx = ctx; f_DtIncrInput_diResolved = dtb_u_u311; f_DtIncrInput_diDepIfaces = (((Driver_dDt_dMaterialize.v_materializedDeps dtb_u_u290) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u311)) depIfaces); f_DtIncrInput_diCleanIfaces = (((Driver_dDt_dMaterialize.v_materializedOwn dtb_u_u290) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u311)) cleanIfaces); f_DtIncrInput_diCache = cache }) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u312) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u312))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u313) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = true; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u313); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u313) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u302))))))

# 505 "Vunac/Driver/Dt/Check.vuna"
let v_dtGoalsSourceIncremental = (fun (dtb_u_u314 : string) (dtb_u_u315 : string) (dtb_u_u316 : string) (dtb_u_u321 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u322 : string) (dtb_u_u323 : string) (dtb_u_u324 : Driver_dIface.t_ModuleState Core.t_List) (dtb_u_u325 : Driver_dIface.t_ModuleState Core.t_List) (dtb_u_u326 : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun dtb_u_u331 -> (let dtb_u_u334 = ((((((((((v_dtElabSourceIncremental_u_udirect dtb_u_u314) dtb_u_u315) dtb_u_u316) dtb_u_u321) dtb_u_u322) dtb_u_u323) dtb_u_u324) dtb_u_u325) dtb_u_u326) dtb_u_u331) in (let dtb_u_u336 = (let dtb_u_u338 = dtb_u_u334 in (match dtb_u_u338 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u339) -> (match dtb_u_u339 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u340; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u341; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u342 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u340; B_dData_dTuple.f_Tuple3_t3_u1 = (dtb_u_u341).Elab_dDriver.f_DtElabInfo_dtElabGoals; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u342 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u343) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u343))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u336))))))

# 505 "Vunac/Driver/Dt/Check.vuna"
let v_dtGoalsSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState Core.t_List) (cleanIfaces : Driver_dIface.t_ModuleState Core.t_List) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u334 = ((((((((((v_dtElabSourceIncremental_u_udirect nFs) nEnv) nProcess) ctx) label) source) depIfaces) cleanIfaces) cache) _u_ueffTok) in (let dtb_u_u336 = (let dtb_u_u338 = dtb_u_u334 in (match dtb_u_u338 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u339) -> (match dtb_u_u339 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u340; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u341; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u342 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u340; B_dData_dTuple.f_Tuple3_t3_u1 = (dtb_u_u341).Elab_dDriver.f_DtElabInfo_dtElabGoals; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u342 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u343) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u343))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u336)))

# 517 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckSourceChecked = (fun (dtb_u_u344 : string) (dtb_u_u345 : string) (dtb_u_u346 : string) (dtb_u_u351 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u352 : string) (dtb_u_u353 : string) -> (Obj.repr ((fun dtb_u_u358 -> (let dtb_u_u361 = ((((((Loader_dLoad.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u344) dtb_u_u351) dtb_u_u352) dtb_u_u353) (Driver_dBuiltinState.v_builtinModulesFor dtb_u_u351)) dtb_u_u358) in (match dtb_u_u361 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u362) -> (let dtb_u_u364 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u362)) in dtb_u_u364)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u366) -> (let dtb_u_u374 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u358) in ((((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u351)) (Driver_dBuiltinState.v_builtinIfacesFor dtb_u_u351)) (let dtb_u_u376 = ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u351)) dtb_u_u366) in (Obj.repr ((fun dtb_u_u377 -> dtb_u_u376))))) dtb_u_u358))
  | _ -> failwith "DT: impossible branch"
))))))

# 517 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckSourceChecked_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u361 = ((((((Loader_dLoad.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) (Driver_dBuiltinState.v_builtinModulesFor ctx)) _u_ueffTok) in (match dtb_u_u361 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u362) -> (let dtb_u_u364 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u362)) in dtb_u_u364)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u366) -> (let dtb_u_u374 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in ((((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Driver_dBuiltinState.v_builtinIfacesFor ctx)) (let dtb_u_u376 = ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u366) in (Obj.repr ((fun dtb_u_u377 -> dtb_u_u376))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))

# 155 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckModuleFile = (fun (dtb_u_u378 : string) (dtb_u_u379 : string) (dtb_u_u380 : string) (dtb_u_u385 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u386 : string) -> (Obj.repr ((fun dtb_u_u391 -> (let dtb_u_u394 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u378) dtb_u_u386) dtb_u_u391) in (let dtb_u_u402 = (((((((v_dtCheckSourceChecked_u_udirect dtb_u_u378) dtb_u_u379) dtb_u_u380) dtb_u_u385) dtb_u_u386) dtb_u_u394) dtb_u_u391) in (let dtb_u_u404 = (match dtb_u_u402 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u406) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u406))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u407) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u407)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u404)))))))

# 155 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckModuleFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (let dtb_u_u394 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u402 = (((((((v_dtCheckSourceChecked_u_udirect nFs) nEnv) nProcess) ctx) path) dtb_u_u394) _u_ueffTok) in (let dtb_u_u404 = (match dtb_u_u402 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u406) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u406))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u407) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u407)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u404))))

# 168 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckSource = (fun (dtb_u_u408 : string) (dtb_u_u409 : string) (dtb_u_u410 : string) (dtb_u_u415 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u416 : string) (dtb_u_u417 : string) -> (Obj.repr ((fun dtb_u_u422 -> (let dtb_u_u425 = (((((((v_dtCheckSourceChecked_u_udirect dtb_u_u408) dtb_u_u409) dtb_u_u410) dtb_u_u415) dtb_u_u416) dtb_u_u417) dtb_u_u422) in (let dtb_u_u427 = (match dtb_u_u425 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u429) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u429))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u430) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u430)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u427))))))

# 168 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u425 = (((((((v_dtCheckSourceChecked_u_udirect nFs) nEnv) nProcess) ctx) label) source) _u_ueffTok) in (let dtb_u_u427 = (match dtb_u_u425 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u429) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u429))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u430) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u430)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u427)))

# 183 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckSourceWithIfaces = (fun (dtb_u_u431 : string) (dtb_u_u432 : string) (dtb_u_u433 : string) (dtb_u_u438 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u439 : string) (dtb_u_u440 : string) (dtb_u_u441 : Driver_dIface.t_ModuleState Core.t_List) -> (let dtb_u_u442 = (if ((dtp_log_on 3) "Vunac.Driver.Dt.Check") then (((dtp_log_emit 3) "Vunac.Driver.Dt.Check") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u441)))) else 0) in (Obj.repr ((fun dtb_u_u447 -> (let dtb_u_u450 = ((((((Loader_dLoad.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u431) dtb_u_u438) dtb_u_u439) dtb_u_u440) ((Driver_dBuiltinState.v_withBuiltinModules dtb_u_u438) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u441))) dtb_u_u447) in (match dtb_u_u450 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u451) -> (let dtb_u_u453 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u451)) in dtb_u_u453)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u455) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u438)) dtb_u_u455) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u456; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u457 } -> (let dtb_u_u458 = (((Driver_dDt_dMaterialize.v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u438)) dtb_u_u457) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u441)) in (let dtb_u_u459 = (if ((B_dData_dList.v_length dtb_u_u458) > 0) then (if ((dtp_log_on 3) "Vunac.Driver.Dt.Check") then (((dtp_log_emit 3) "Vunac.Driver.Dt.Check") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u458))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u458) = 0) then (let dtb_u_u461 = (match (((Loader_dLoad.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u438)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u441) dtb_u_u457)) dtb_u_u456) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u463) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u463))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u464) -> (let dtb_u_u465 = (Driver_dDt_dElabStart.v_depProgramsOf (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u438)) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u464)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u441))) in (match ((((v_dtCheckOursParts dtb_u_u438) dtb_u_u464) dtb_u_u465) dtb_u_u441) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u466) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u466))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u467) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u467)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u461) else (((((((v_dtCheckSource_u_udirect dtb_u_u431) dtb_u_u432) dtb_u_u433) dtb_u_u438) dtb_u_u439) dtb_u_u440) dtb_u_u447))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 183 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckSourceWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (ifaces : Driver_dIface.t_ModuleState Core.t_List) _u_ueffTok -> (let dtb_u_u442 = (if ((dtp_log_on 3) "Vunac.Driver.Dt.Check") then (((dtp_log_emit 3) "Vunac.Driver.Dt.Check") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u450 = ((((((Loader_dLoad.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) ((Driver_dBuiltinState.v_withBuiltinModules ctx) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces))) _u_ueffTok) in (match dtb_u_u450 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u451) -> (let dtb_u_u453 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u451)) in dtb_u_u453)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u455) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u455) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u456; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u457 } -> (let dtb_u_u458 = (((Driver_dDt_dMaterialize.v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u457) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ifaces)) in (let dtb_u_u459 = (if ((B_dData_dList.v_length dtb_u_u458) > 0) then (if ((dtp_log_on 3) "Vunac.Driver.Dt.Check") then (((dtp_log_emit 3) "Vunac.Driver.Dt.Check") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u458))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u458) = 0) then (let dtb_u_u461 = (match (((Loader_dLoad.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((Driver_dDt_dMaterialize.v_preloadKeepOf ifaces) dtb_u_u457)) dtb_u_u456) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u463) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u463))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u464) -> (let dtb_u_u465 = (Driver_dDt_dElabStart.v_depProgramsOf (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u464)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in (match ((((v_dtCheckOursParts ctx) dtb_u_u464) dtb_u_u465) ifaces) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u466) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u466))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u467) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u467)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u461) else (((((((v_dtCheckSource_u_udirect nFs) nEnv) nProcess) ctx) label) source) _u_ueffTok))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 555 "Vunac/Driver/Dt/Check.vuna"
let v_addUnusedWarnsPair = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : (Base_dDiagnostic.t_Diagnostic Core.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (let checked = (B_dData_dTuple_dOps.v_secondOf p) in (let prog = (checked).f_CheckedPackage_checkedProgram in (let warns = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) (((((Driver_dDt_dWarn.v_unusedWarns ctx) (checked).f_CheckedPackage_checkedModules) (Driver_dDt_dUtil.v_instSymsOf prog)) (Elab_dTypes.v_dtProgDatas prog)) (Elab_dTypes.v_dtProgDefs prog))) in { B_dData_dTuple.f_Tuple2_t2_u0 = warns; B_dData_dTuple.f_Tuple2_t2_u1 = { checked with f_CheckedPackage_checkedWarnings = warns } }))))

# 528 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckTargetIncrementalParts = (fun (dtb_u_u473 : string) (dtb_u_u474 : string) (dtb_u_u475 : string) (dtb_u_u480 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u481 : Driver_dDt_dLoad.t_CheckTarget) (dtb_u_u482 : Driver_dIface.t_ModuleState Core.t_List) (dtb_u_u483 : Driver_dIface.t_ModuleState Core.t_List) -> (Obj.repr ((fun dtb_u_u488 -> (let dtb_u_u491 = ((((((((Driver_dDt_dLoad.v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u473) dtb_u_u474) dtb_u_u475) dtb_u_u480) dtb_u_u481) dtb_u_u482) dtb_u_u483) dtb_u_u488) in (let dtb_u_u493 = (match dtb_u_u491 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u495) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u495))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u496) -> (match (v_dtIncrementalChecked { f_DtIncrInput_diCtx = dtb_u_u480; f_DtIncrInput_diResolved = dtb_u_u496; f_DtIncrInput_diDepIfaces = (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u480)) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u496)) dtb_u_u482); f_DtIncrInput_diCleanIfaces = (((Driver_dDt_dMaterialize.v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u480)) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u496)) dtb_u_u483); f_DtIncrInput_diCache = B_dData_dMaybe.C_Maybe_Nothing }) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u497) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u497))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u498) -> (Base_dDiagnostic.C_Check_OkC (((v_addUnusedWarnsPair dtb_u_u480) { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u498).f_CheckedPackage_checkedWarnings; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u498 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u493))))))

# 528 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckTargetIncrementalParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt_dLoad.t_CheckTarget) (depIfaces : Driver_dIface.t_ModuleState Core.t_List) (cleanIfaces : Driver_dIface.t_ModuleState Core.t_List) _u_ueffTok -> (let dtb_u_u491 = ((((((((Driver_dDt_dLoad.v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) target) depIfaces) cleanIfaces) _u_ueffTok) in (let dtb_u_u493 = (match dtb_u_u491 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u495) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u495))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u496) -> (match (v_dtIncrementalChecked { f_DtIncrInput_diCtx = ctx; f_DtIncrInput_diResolved = dtb_u_u496; f_DtIncrInput_diDepIfaces = (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u496)) depIfaces); f_DtIncrInput_diCleanIfaces = (((Driver_dDt_dMaterialize.v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u496)) cleanIfaces); f_DtIncrInput_diCache = B_dData_dMaybe.C_Maybe_Nothing }) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u497) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u497))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u498) -> (Base_dDiagnostic.C_Check_OkC (((v_addUnusedWarnsPair ctx) { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u498).f_CheckedPackage_checkedWarnings; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u498 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u493)))

# 541 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckTargetWithIfacesParts = (fun (dtb_u_u499 : string) (dtb_u_u500 : string) (dtb_u_u501 : string) (dtb_u_u506 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u507 : Driver_dDt_dLoad.t_CheckTarget) (dtb_u_u508 : Driver_dIface.t_ModuleState Core.t_List) -> (Obj.repr ((fun dtb_u_u513 -> (let dtb_u_u516 = (((((((Driver_dDt_dLoad.v_dtLoadTargetPartsWithIfaces_u_udirect dtb_u_u499) dtb_u_u500) dtb_u_u501) dtb_u_u506) dtb_u_u507) dtb_u_u508) dtb_u_u513) in (let dtb_u_u518 = (match dtb_u_u516 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u520) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u520))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u521) -> (let dtb_u_u522 = (Driver_dDt_dElabStart.v_depProgramsOf (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u506)) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u521)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u508))) in ((Base_dCheck.v_bind ((((v_dtCheckOursParts dtb_u_u506) dtb_u_u521) dtb_u_u522) dtb_u_u508)) (fun (dtb_u_u523 : (Base_dDiagnostic.t_Diagnostic Core.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((v_addUnusedWarnsPair dtb_u_u506) dtb_u_u523))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u518))))))

# 541 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckTargetWithIfacesParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt_dLoad.t_CheckTarget) (ifaces : Driver_dIface.t_ModuleState Core.t_List) _u_ueffTok -> (let dtb_u_u516 = (((((((Driver_dDt_dLoad.v_dtLoadTargetPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) target) ifaces) _u_ueffTok) in (let dtb_u_u518 = (match dtb_u_u516 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u520) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u520))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u521) -> (let dtb_u_u522 = (Driver_dDt_dElabStart.v_depProgramsOf (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u521)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in ((Base_dCheck.v_bind ((((v_dtCheckOursParts ctx) dtb_u_u521) dtb_u_u522) ifaces)) (fun (dtb_u_u523 : (Base_dDiagnostic.t_Diagnostic Core.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((v_addUnusedWarnsPair ctx) dtb_u_u523))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u518)))

# 566 "Vunac/Driver/Dt/Check.vuna"
let v_addUnusedWarns = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (r : (Base_dDiagnostic.t_Diagnostic Core.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) -> ((Base_dCheck.v_bind r) (fun (p : (Base_dDiagnostic.t_Diagnostic Core.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((v_addUnusedWarnsPair ctx) p))))))

# 73 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckTargetParts = (fun (dtb_u_u527 : string) (dtb_u_u528 : string) (dtb_u_u529 : string) (dtb_u_u534 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u535 : Driver_dDt_dLoad.t_CheckTarget) -> (Obj.repr ((fun dtb_u_u540 -> (let dtb_u_u543 = ((((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u534)) (Driver_dBuiltinState.v_builtinIfacesFor dtb_u_u534)) (((((Driver_dDt_dLoad.v_dtLoadParts dtb_u_u527) dtb_u_u528) dtb_u_u529) dtb_u_u534) dtb_u_u535)) dtb_u_u540) in (let dtb_u_u545 = ((v_addUnusedWarns dtb_u_u534) dtb_u_u543) in dtb_u_u545))))))

# 73 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckTargetParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt_dLoad.t_CheckTarget) _u_ueffTok -> (let dtb_u_u543 = ((((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Driver_dBuiltinState.v_builtinIfacesFor ctx)) (((((Driver_dDt_dLoad.v_dtLoadParts nFs) nEnv) nProcess) ctx) target)) _u_ueffTok) in (let dtb_u_u545 = ((v_addUnusedWarns ctx) dtb_u_u543) in dtb_u_u545)))

# 573 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckRecovering = (fun (dtb_u_u547 : string) (dtb_u_u548 : string) (dtb_u_u549 : string) (dtb_u_u554 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u555 : string) -> (Obj.repr ((fun dtb_u_u560 -> (let dtb_u_u563 = ((((((Driver_dDt_dLoad.v_dtLoad_u_udirect dtb_u_u547) dtb_u_u548) dtb_u_u549) dtb_u_u554) dtb_u_u555) dtb_u_u560) in (let dtb_u_u565 = (match dtb_u_u563 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u567) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u567))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u568) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u568))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u565))))))

# 573 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u563 = ((((((Driver_dDt_dLoad.v_dtLoad_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u565 = (match dtb_u_u563 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u567) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u567))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u568) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u568))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u565)))

# 584 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckLibraryRecovering = (fun (dtb_u_u569 : string) (dtb_u_u570 : string) (dtb_u_u571 : string) (dtb_u_u576 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u577 : string Core.t_List) -> (Obj.repr ((fun dtb_u_u582 -> (let dtb_u_u585 = ((((((Driver_dDt_dLoad.v_dtLoadParts_u_udirect dtb_u_u569) dtb_u_u570) dtb_u_u571) dtb_u_u576) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (dtb_u_u577))) dtb_u_u582) in (let dtb_u_u587 = (match dtb_u_u585 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u589) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u589))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u590) -> (Elab_dDriver.v_elabProgramErrors (Driver_dDt_dUtil.v_dtProjectDecls (Driver_dDt_dUtil.v_resolvedParts dtb_u_u590)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u587))))))

# 584 "Vunac/Driver/Dt/Check.vuna"
let v_dtCheckLibraryRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string Core.t_List) _u_ueffTok -> (let dtb_u_u585 = ((((((Driver_dDt_dLoad.v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (names))) _u_ueffTok) in (let dtb_u_u587 = (match dtb_u_u585 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u589) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u589))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u590) -> (Elab_dDriver.v_elabProgramErrors (Driver_dDt_dUtil.v_dtProjectDecls (Driver_dDt_dUtil.v_resolvedParts dtb_u_u590)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u587)))

# 40 "Vunac/Driver/Dt/Check.vuna"
let v_checkedProgram = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__114; f_CheckedPackage_checkedModules = dtb__115; f_CheckedPackage_checkedEntryDecls = dtb__116; f_CheckedPackage_checkedInherited = dtb__117; f_CheckedPackage_checkedWarnings = dtb__118 } -> dtb__114
  | _ -> failwith "DT: impossible branch"
))

# 41 "Vunac/Driver/Dt/Check.vuna"
let v_checkedModules = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__119; f_CheckedPackage_checkedModules = dtb__120; f_CheckedPackage_checkedEntryDecls = dtb__121; f_CheckedPackage_checkedInherited = dtb__122; f_CheckedPackage_checkedWarnings = dtb__123 } -> dtb__120
  | _ -> failwith "DT: impossible branch"
))

# 42 "Vunac/Driver/Dt/Check.vuna"
let v_checkedEntryDecls = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__124; f_CheckedPackage_checkedModules = dtb__125; f_CheckedPackage_checkedEntryDecls = dtb__126; f_CheckedPackage_checkedInherited = dtb__127; f_CheckedPackage_checkedWarnings = dtb__128 } -> dtb__126
  | _ -> failwith "DT: impossible branch"
))

# 45 "Vunac/Driver/Dt/Check.vuna"
let v_checkedInherited = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__129; f_CheckedPackage_checkedModules = dtb__130; f_CheckedPackage_checkedEntryDecls = dtb__131; f_CheckedPackage_checkedInherited = dtb__132; f_CheckedPackage_checkedWarnings = dtb__133 } -> dtb__132
  | _ -> failwith "DT: impossible branch"
))

# 47 "Vunac/Driver/Dt/Check.vuna"
let v_checkedWarnings = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__134; f_CheckedPackage_checkedModules = dtb__135; f_CheckedPackage_checkedEntryDecls = dtb__136; f_CheckedPackage_checkedInherited = dtb__137; f_CheckedPackage_checkedWarnings = dtb__138 } -> dtb__138
  | _ -> failwith "DT: impossible branch"
))

# 259 "Vunac/Driver/Dt/Check.vuna"
let v_diCtx = (fun (p : t_DtIncrInput) -> (match p with
  | { f_DtIncrInput_diCtx = dtb__139; f_DtIncrInput_diResolved = dtb__140; f_DtIncrInput_diDepIfaces = dtb__141; f_DtIncrInput_diCleanIfaces = dtb__142; f_DtIncrInput_diCache = dtb__143 } -> dtb__139
  | _ -> failwith "DT: impossible branch"
))

# 260 "Vunac/Driver/Dt/Check.vuna"
let v_diResolved = (fun (p : t_DtIncrInput) -> (match p with
  | { f_DtIncrInput_diCtx = dtb__144; f_DtIncrInput_diResolved = dtb__145; f_DtIncrInput_diDepIfaces = dtb__146; f_DtIncrInput_diCleanIfaces = dtb__147; f_DtIncrInput_diCache = dtb__148 } -> dtb__145
  | _ -> failwith "DT: impossible branch"
))

# 261 "Vunac/Driver/Dt/Check.vuna"
let v_diDepIfaces = (fun (p : t_DtIncrInput) -> (match p with
  | { f_DtIncrInput_diCtx = dtb__149; f_DtIncrInput_diResolved = dtb__150; f_DtIncrInput_diDepIfaces = dtb__151; f_DtIncrInput_diCleanIfaces = dtb__152; f_DtIncrInput_diCache = dtb__153 } -> dtb__151
  | _ -> failwith "DT: impossible branch"
))

# 262 "Vunac/Driver/Dt/Check.vuna"
let v_diCleanIfaces = (fun (p : t_DtIncrInput) -> (match p with
  | { f_DtIncrInput_diCtx = dtb__154; f_DtIncrInput_diResolved = dtb__155; f_DtIncrInput_diDepIfaces = dtb__156; f_DtIncrInput_diCleanIfaces = dtb__157; f_DtIncrInput_diCache = dtb__158 } -> dtb__157
  | _ -> failwith "DT: impossible branch"
))

# 263 "Vunac/Driver/Dt/Check.vuna"
let v_diCache = (fun (p : t_DtIncrInput) -> (match p with
  | { f_DtIncrInput_diCtx = dtb__159; f_DtIncrInput_diResolved = dtb__160; f_DtIncrInput_diDepIfaces = dtb__161; f_DtIncrInput_diCleanIfaces = dtb__162; f_DtIncrInput_diCache = dtb__163 } -> dtb__163
  | _ -> failwith "DT: impossible branch"
))

# 282 "Vunac/Driver/Dt/Check.vuna"
let v_dsStartEc = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__164; f_DtIncrSetup_dsStartGlobals = dtb__165; f_DtIncrSetup_dsTermRecords = dtb__166; f_DtIncrSetup_dsPrepared = dtb__167; f_DtIncrSetup_dsDecls = dtb__168; f_DtIncrSetup_dsWarns = dtb__169; f_DtIncrSetup_dsDepCps = dtb__170; f_DtIncrSetup_dsCleanCps = dtb__171; f_DtIncrSetup_dsNext = dtb__172 } -> dtb__164
  | _ -> failwith "DT: impossible branch"
))

# 283 "Vunac/Driver/Dt/Check.vuna"
let v_dsStartGlobals = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__173; f_DtIncrSetup_dsStartGlobals = dtb__174; f_DtIncrSetup_dsTermRecords = dtb__175; f_DtIncrSetup_dsPrepared = dtb__176; f_DtIncrSetup_dsDecls = dtb__177; f_DtIncrSetup_dsWarns = dtb__178; f_DtIncrSetup_dsDepCps = dtb__179; f_DtIncrSetup_dsCleanCps = dtb__180; f_DtIncrSetup_dsNext = dtb__181 } -> dtb__174
  | _ -> failwith "DT: impossible branch"
))

# 284 "Vunac/Driver/Dt/Check.vuna"
let v_dsTermRecords = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__182; f_DtIncrSetup_dsStartGlobals = dtb__183; f_DtIncrSetup_dsTermRecords = dtb__184; f_DtIncrSetup_dsPrepared = dtb__185; f_DtIncrSetup_dsDecls = dtb__186; f_DtIncrSetup_dsWarns = dtb__187; f_DtIncrSetup_dsDepCps = dtb__188; f_DtIncrSetup_dsCleanCps = dtb__189; f_DtIncrSetup_dsNext = dtb__190 } -> dtb__184
  | _ -> failwith "DT: impossible branch"
))

# 285 "Vunac/Driver/Dt/Check.vuna"
let v_dsPrepared = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__191; f_DtIncrSetup_dsStartGlobals = dtb__192; f_DtIncrSetup_dsTermRecords = dtb__193; f_DtIncrSetup_dsPrepared = dtb__194; f_DtIncrSetup_dsDecls = dtb__195; f_DtIncrSetup_dsWarns = dtb__196; f_DtIncrSetup_dsDepCps = dtb__197; f_DtIncrSetup_dsCleanCps = dtb__198; f_DtIncrSetup_dsNext = dtb__199 } -> dtb__194
  | _ -> failwith "DT: impossible branch"
))

# 286 "Vunac/Driver/Dt/Check.vuna"
let v_dsDecls = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__200; f_DtIncrSetup_dsStartGlobals = dtb__201; f_DtIncrSetup_dsTermRecords = dtb__202; f_DtIncrSetup_dsPrepared = dtb__203; f_DtIncrSetup_dsDecls = dtb__204; f_DtIncrSetup_dsWarns = dtb__205; f_DtIncrSetup_dsDepCps = dtb__206; f_DtIncrSetup_dsCleanCps = dtb__207; f_DtIncrSetup_dsNext = dtb__208 } -> dtb__204
  | _ -> failwith "DT: impossible branch"
))

# 287 "Vunac/Driver/Dt/Check.vuna"
let v_dsWarns = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__209; f_DtIncrSetup_dsStartGlobals = dtb__210; f_DtIncrSetup_dsTermRecords = dtb__211; f_DtIncrSetup_dsPrepared = dtb__212; f_DtIncrSetup_dsDecls = dtb__213; f_DtIncrSetup_dsWarns = dtb__214; f_DtIncrSetup_dsDepCps = dtb__215; f_DtIncrSetup_dsCleanCps = dtb__216; f_DtIncrSetup_dsNext = dtb__217 } -> dtb__214
  | _ -> failwith "DT: impossible branch"
))

# 288 "Vunac/Driver/Dt/Check.vuna"
let v_dsDepCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__218; f_DtIncrSetup_dsStartGlobals = dtb__219; f_DtIncrSetup_dsTermRecords = dtb__220; f_DtIncrSetup_dsPrepared = dtb__221; f_DtIncrSetup_dsDecls = dtb__222; f_DtIncrSetup_dsWarns = dtb__223; f_DtIncrSetup_dsDepCps = dtb__224; f_DtIncrSetup_dsCleanCps = dtb__225; f_DtIncrSetup_dsNext = dtb__226 } -> dtb__224
  | _ -> failwith "DT: impossible branch"
))

# 289 "Vunac/Driver/Dt/Check.vuna"
let v_dsCleanCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__227; f_DtIncrSetup_dsStartGlobals = dtb__228; f_DtIncrSetup_dsTermRecords = dtb__229; f_DtIncrSetup_dsPrepared = dtb__230; f_DtIncrSetup_dsDecls = dtb__231; f_DtIncrSetup_dsWarns = dtb__232; f_DtIncrSetup_dsDepCps = dtb__233; f_DtIncrSetup_dsCleanCps = dtb__234; f_DtIncrSetup_dsNext = dtb__235 } -> dtb__234
  | _ -> failwith "DT: impossible branch"
))

# 290 "Vunac/Driver/Dt/Check.vuna"
let v_dsNext = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__236; f_DtIncrSetup_dsStartGlobals = dtb__237; f_DtIncrSetup_dsTermRecords = dtb__238; f_DtIncrSetup_dsPrepared = dtb__239; f_DtIncrSetup_dsDecls = dtb__240; f_DtIncrSetup_dsWarns = dtb__241; f_DtIncrSetup_dsDepCps = dtb__242; f_DtIncrSetup_dsCleanCps = dtb__243; f_DtIncrSetup_dsNext = dtb__244 } -> dtb__244
  | _ -> failwith "DT: impossible branch"
))

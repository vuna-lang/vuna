open Vuna_runtime
type t_CheckedPackage = { f_CheckedPackage_checkedProgram : Elab_dTypes.t_DtProgram; f_CheckedPackage_checkedModules : Loader_dModules.t_Module B_dData_dList.t_List; f_CheckedPackage_checkedEntryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_CheckedPackage_checkedInherited : string B_dData_dList.t_List; f_CheckedPackage_checkedWarnings : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List }
and t_DtIncrInput = { f_DtIncrInput_diCtx : Frontend_dPackages_dPkg.t_PackageContext; f_DtIncrInput_diResolved : Loader_dLoad.t_ResolvedProject; f_DtIncrInput_diDepIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List; f_DtIncrInput_diCleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List; f_DtIncrInput_diCache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe }
and t_DtIncrSetup = { f_DtIncrSetup_dsStartEc : Elab_dTypes.t_Ec; f_DtIncrSetup_dsStartGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_DtIncrSetup_dsTermRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List; f_DtIncrSetup_dsPrepared : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsWarns : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List; f_DtIncrSetup_dsDepCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_DtIncrSetup_dsCleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_DtIncrSetup_dsNext : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe }

# 49 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_checkDeclsWithWarns = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (loaderWarns : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt.Check") "decls-ready") else 0) in (match ((Base_dCompilerObs.v_obsCheck "vuna.elab") (fun (_u : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dCompilerObs.v_obsPure "vuna.elab.rast") (fun (_u : int) -> decls))))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__0) -> (Base_dDiagnostic.C_Check_ErrC (dtb__0))
  | Base_dDiagnostic.C_Check_OkC (dtb__1) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt.Check") "elab-done") else 0) in ((Base_dCompilerObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (match (((Driver_dDt_dUtil.v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb__1)) (Elab_dTypes.v_dtProgDefs dtb__1)) (Elab_dTypes.v_dtProgGlobals dtb__1)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__2) -> (Obj.magic (Base_dDiagnostic.C_Check_ErrC (dtb__2)))
  | Base_dDiagnostic.C_Check_OkC (dtb__3) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt.Check") "codegen-check-done") else 0) in (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append loaderWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings dtb__1)) (((((Driver_dDt_dWarn.v_unusedWarns ctx) modules) (Driver_dDt_dUtil.v_instSymsOf dtb__1)) (Elab_dTypes.v_dtProgDatas dtb__1)) (Elab_dTypes.v_dtProgDefs dtb__1)))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 76 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckPartsWithProgram = (fun (dtb_u_u16 : string) (dtb_u_u17 : Loader_dLoad.t_ResolvedProject Base_dDiagnostic.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u22 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u23 = Obj.obj (dtb_u_u17) in (let dtb_u_u25 = (dtb_u_u23 dtb_u_u22) in (let dtb_u_u27 = (match dtb_u_u25 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u29) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u29))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u30) -> (let dtb_u_u31 = (dtb_u_u30).Loader_dLoad.f_ResolvedProject_rpWarnings in (let dtb_u_u32 = (dtb_u_u30).Loader_dLoad.f_ResolvedProject_rpDecls in (let dtb_u_u33 = (dtb_u_u30).Loader_dLoad.f_ResolvedProject_rpModules in (let dtb_u_u34 = ((Driver_dDt_dSeal.v_sealOpaqueDecls dtb_u_u33) dtb_u_u32) in (match ((Base_dCompilerObs.v_obsCheck "vuna.elab") (fun (dtb_u_u35 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dCompilerObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u36 : int) -> dtb_u_u34))))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u37) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u37))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u38) -> (let dtb_u_u39 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt.Check") "elab-done") else 0) in (let dtb_u_u40 = ((B_dData_dList.v_append dtb_u_u31) (Elab_dTypes.v_dtProgWarnings dtb_u_u38)) in ((Base_dCompilerObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u41 : int) -> (match (((Driver_dDt_dUtil.v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u38)) (Elab_dTypes.v_dtProgDefs dtb_u_u38)) (Elab_dTypes.v_dtProgGlobals dtb_u_u38)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u42) -> (Obj.magic (Base_dDiagnostic.C_Check_ErrC (dtb_u_u42)))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u43) -> (let dtb_u_u44 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt.Check") "codegen-check-done") else 0) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u40; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u38; f_CheckedPackage_checkedModules = dtb_u_u33; f_CheckedPackage_checkedEntryDecls = dtb_u_u32; f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u40 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u27)))))))

# 76 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckPartsWithProgram_u_udirect = (fun (_upkg : string) (loaded : Loader_dLoad.t_ResolvedProject Base_dDiagnostic.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u23 = Obj.obj (loaded) in (let dtb_u_u25 = (dtb_u_u23 _u_ueffTok) in (let dtb_u_u27 = (match dtb_u_u25 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u29) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u29))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u30) -> (let dtb_u_u31 = (dtb_u_u30).Loader_dLoad.f_ResolvedProject_rpWarnings in (let dtb_u_u32 = (dtb_u_u30).Loader_dLoad.f_ResolvedProject_rpDecls in (let dtb_u_u33 = (dtb_u_u30).Loader_dLoad.f_ResolvedProject_rpModules in (let dtb_u_u34 = ((Driver_dDt_dSeal.v_sealOpaqueDecls dtb_u_u33) dtb_u_u32) in (match ((Base_dCompilerObs.v_obsCheck "vuna.elab") (fun (dtb_u_u35 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dCompilerObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u36 : int) -> dtb_u_u34))))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u37) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u37))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u38) -> (let dtb_u_u39 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt.Check") "elab-done") else 0) in (let dtb_u_u40 = ((B_dData_dList.v_append dtb_u_u31) (Elab_dTypes.v_dtProgWarnings dtb_u_u38)) in ((Base_dCompilerObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u41 : int) -> (match (((Driver_dDt_dUtil.v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u38)) (Elab_dTypes.v_dtProgDefs dtb_u_u38)) (Elab_dTypes.v_dtProgGlobals dtb_u_u38)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u42) -> (Obj.magic (Base_dDiagnostic.C_Check_ErrC (dtb_u_u42)))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u43) -> (let dtb_u_u44 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt.Check") "codegen-check-done") else 0) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u40; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u38; f_CheckedPackage_checkedModules = dtb_u_u33; f_CheckedPackage_checkedEntryDecls = dtb_u_u32; f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u40 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u27))))

# 107 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheck = (fun (dtb_u_u45 : string) (dtb_u_u46 : string) (dtb_u_u47 : string) (dtb_u_u52 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u53 : string) -> (Obj.repr ((fun (dtb_u_u58 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u61 = ((((((Driver_dDt_dLoad.v_dtLoadParts_u_udirect dtb_u_u45) dtb_u_u46) dtb_u_u47) dtb_u_u52) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (dtb_u_u53))) dtb_u_u58) in (let dtb_u_u63 = (match dtb_u_u61 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u65) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u65))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u66) -> (let dtb_u_u67 = (dtb_u_u66).Loader_dLoad.f_ResolvedProject_rpWarnings in (let dtb_u_u68 = (dtb_u_u66).Loader_dLoad.f_ResolvedProject_rpDecls in (let dtb_u_u69 = (dtb_u_u66).Loader_dLoad.f_ResolvedProject_rpModules in (let dtb_u_u70 = dtb_u_u69 in (let dtb_u_u71 = ((Driver_dDt_dSeal.v_sealOpaqueDecls dtb_u_u69) dtb_u_u68) in ((((v_checkDeclsWithWarns dtb_u_u52) dtb_u_u70) dtb_u_u67) dtb_u_u71))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u63))))))

# 107 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheck_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u61 = ((((((Driver_dDt_dLoad.v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u63 = (match dtb_u_u61 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u65) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u65))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u66) -> (let dtb_u_u67 = (dtb_u_u66).Loader_dLoad.f_ResolvedProject_rpWarnings in (let dtb_u_u68 = (dtb_u_u66).Loader_dLoad.f_ResolvedProject_rpDecls in (let dtb_u_u69 = (dtb_u_u66).Loader_dLoad.f_ResolvedProject_rpModules in (let dtb_u_u70 = dtb_u_u69 in (let dtb_u_u71 = ((Driver_dDt_dSeal.v_sealOpaqueDecls dtb_u_u69) dtb_u_u68) in ((((v_checkDeclsWithWarns ctx) dtb_u_u70) dtb_u_u67) dtb_u_u71))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u63)))

# 137 "Vuna/Compiler/Driver/Dt/Check.vuna"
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

# 130 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtFileHasModuleHeader = (fun (dtb_u_u86 : string) (dtb_u_u87 : string) (dtb_u_u88 : string) (dtb_u_u93 : string) -> (Obj.repr ((fun (dtb_u_u98 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u101 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u86) dtb_u_u93) dtb_u_u98) in (let dtb_u_u103 = ((v_dtSourceHasModuleHeader dtb_u_u93) dtb_u_u101) in dtb_u_u103))))))

# 130 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtFileHasModuleHeader_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (path : string) _u_ueffTok -> (let dtb_u_u101 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u103 = ((v_dtSourceHasModuleHeader path) dtb_u_u101) in dtb_u_u103)))

# 160 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckSource = (fun (dtb_u_u105 : string) (dtb_u_u106 : string) (dtb_u_u107 : string) (dtb_u_u112 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u113 : string) (dtb_u_u114 : string) -> (Obj.repr ((fun (dtb_u_u119 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u122 = (((((Loader_dLoad.v_loadModuleSource_u_udirect dtb_u_u105) dtb_u_u112) dtb_u_u113) dtb_u_u114) dtb_u_u119) in (let dtb_u_u124 = (match dtb_u_u122 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u126) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u126))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u127) -> (match ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u112)) dtb_u_u127) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u128) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u128))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u129) -> (match (Elab_dDriver.v_elabProgramFull ((Driver_dDt_dSeal.v_sealOpaqueDecls (Driver_dDt_dUtil.v_resolvedModules dtb_u_u129)) (Driver_dDt_dUtil.v_resolvedDecls dtb_u_u129))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u130) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u130))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u131) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append (Driver_dDt_dUtil.v_resolvedWarns dtb_u_u129)) (Elab_dTypes.v_dtProgWarnings dtb_u_u131))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u124))))))

# 160 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u122 = (((((Loader_dLoad.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u124 = (match dtb_u_u122 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u126) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u126))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u127) -> (match ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u127) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u128) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u128))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u129) -> (match (Elab_dDriver.v_elabProgramFull ((Driver_dDt_dSeal.v_sealOpaqueDecls (Driver_dDt_dUtil.v_resolvedModules dtb_u_u129)) (Driver_dDt_dUtil.v_resolvedDecls dtb_u_u129))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u130) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u130))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u131) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append (Driver_dDt_dUtil.v_resolvedWarns dtb_u_u129)) (Elab_dTypes.v_dtProgWarnings dtb_u_u131))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u124)))

# 209 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckOursParts = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : Loader_dLoad.t_ResolvedProject) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let loaderWarns = (resolved).Loader_dLoad.f_ResolvedProject_rpWarnings in (let ownDecls = (resolved).Loader_dLoad.f_ResolvedProject_rpDecls in (let ownModules = (resolved).Loader_dLoad.f_ResolvedProject_rpModules in (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder ownModules) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dDt_dSeal.v_sealModule) ours)) ownDecls) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let preparedAux = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces) in (let start = (Driver_dDt_dElabStart.v_depStartOf deps) in ((Base_dCheck.v_bind (((((Driver_dDt_dUtil.v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf start)) (B_dData_dTuple_dOps.v_secondOf start)) termRecords) preparedAux) decls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas prog)) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (((Driver_dDt_dUtil.v_checkDtProgramOf allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))))) (fun (_u : int) -> (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = warns; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = prog; f_CheckedPackage_checkedModules = ownModules; f_CheckedPackage_checkedEntryDecls = ownDecls; f_CheckedPackage_checkedInherited = (Driver_dDt_dUtil.v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = warns } })))))))))))))))))))

# 181 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckSourceWithIfaces = (fun (dtb_u_u152 : string) (dtb_u_u153 : string) (dtb_u_u154 : string) (dtb_u_u159 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u160 : string) (dtb_u_u161 : string) (dtb_u_u162 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u163 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt.Check") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u162)))) else 0) in (Obj.repr ((fun (dtb_u_u168 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u171 = ((((((Loader_dLoad.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u152) dtb_u_u159) dtb_u_u160) dtb_u_u161) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u162)) dtb_u_u168) in (match dtb_u_u171 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u172) -> (let dtb_u_u174 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u172)) in dtb_u_u174)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u176) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u159)) dtb_u_u176) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u177; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u178 } -> (let dtb_u_u179 = (((Driver_dDt_dMaterialize.v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u159)) dtb_u_u178) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u162)) in (let dtb_u_u180 = (if ((B_dData_dList.v_length dtb_u_u179) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt.Check") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u179))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u179) = 0) then (let dtb_u_u182 = (match (((Loader_dLoad.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u159)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u162) dtb_u_u178)) dtb_u_u177) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u184) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u184))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u185) -> (let dtb_u_u186 = (Driver_dDt_dElabStart.v_depProgramsOf (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u159)) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u185)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u162))) in (match ((((v_dtCheckOursParts dtb_u_u159) dtb_u_u185) dtb_u_u186) dtb_u_u162) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u187) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u187))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u188) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u188)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u182) else (((((((v_dtCheckSource_u_udirect dtb_u_u152) dtb_u_u153) dtb_u_u154) dtb_u_u159) dtb_u_u160) dtb_u_u161) dtb_u_u168))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 181 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckSourceWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u163 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt.Check") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u171 = ((((((Loader_dLoad.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u171 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u172) -> (let dtb_u_u174 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u172)) in dtb_u_u174)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u176) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u176) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u177; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u178 } -> (let dtb_u_u179 = (((Driver_dDt_dMaterialize.v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u178) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ifaces)) in (let dtb_u_u180 = (if ((B_dData_dList.v_length dtb_u_u179) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt.Check") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u179))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u179) = 0) then (let dtb_u_u182 = (match (((Loader_dLoad.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((Driver_dDt_dMaterialize.v_preloadKeepOf ifaces) dtb_u_u178)) dtb_u_u177) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u184) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u184))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u185) -> (let dtb_u_u186 = (Driver_dDt_dElabStart.v_depProgramsOf (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u185)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in (match ((((v_dtCheckOursParts ctx) dtb_u_u185) dtb_u_u186) ifaces) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u187) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u187))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u188) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u188)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u182) else (((((((v_dtCheckSource_u_udirect nFs) nEnv) nProcess) ctx) label) source) _u_ueffTok))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 247 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_checkedOfCore = (fun (mc0 : (Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage B_dData_dMaybe.t_Maybe, Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__47; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__48; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__49 } -> dtb__48
  | _ -> failwith "DT: impossible branch"
))

# 286 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtIncrementalSetup = (fun (inp : t_DtIncrInput) -> (let ctx = (inp).f_DtIncrInput_diCtx in (let resolved = (inp).f_DtIncrInput_diResolved in (let depIfaces = (inp).f_DtIncrInput_diDepIfaces in (let cleanIfaces = (inp).f_DtIncrInput_diCleanIfaces in (let cache = (inp).f_DtIncrInput_diCache in (let parts = (Driver_dDt_dUtil.v_resolvedParts resolved) in (let loaderWarns = (Driver_dDt_dUtil.v_resolvedWarns resolved) in (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let cleanNames = (Driver_dIface.v_moduleNamesOf cleanIfaces) in (let dirtyOurs = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) cleanNames)) false))) ours) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dDt_dSeal.v_sealModule) dirtyOurs)) (B_dData_dTuple_dOps.v_firstOf parts)) in (let _u = ((Base_dCompilerObs.v_obsCounter "vuna.elab.incr.clean") (B_dData_dList.v_length cleanIfaces)) in (let _u = ((Base_dCompilerObs.v_obsCounter "vuna.elab.incr.dirty") (B_dData_dList.v_length dirtyOurs)) in (let _u = ((Base_dCompilerObs.v_obsCounter "vuna.elab.incr.decls") (B_dData_dList.v_length decls)) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in (let key = (((Driver_dDt_dSessionCache.v_dtAuxKey pkgName) depIfaces) cleanIfaces) in (let cacheable = ((bi_natAdd (B_dData_dList.v_length depIfaces) (B_dData_dList.v_length cleanIfaces)) > 0) in (let hit = (if cacheable then ((Driver_dDt_dSessionCache.v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let depCps = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__53) -> (dtb__53).Driver_dDt_dSessionCache.f_AuxCache_auxCacheDepCps
  | B_dData_dMaybe.C_Maybe_Nothing -> (Driver_dDt_dElabStart.v_depProgramsOf depIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let cleanCps = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__52) -> (dtb__52).Driver_dDt_dSessionCache.f_AuxCache_auxCacheCleanCps
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_map Driver_dIface.v_msCachedOf) cleanIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let ifacePrepared = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in (let start = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__51) -> (dtb__51).Driver_dDt_dSessionCache.f_AuxCache_auxCacheStart
  | B_dData_dMaybe.C_Maybe_Nothing -> (Driver_dDt_dElabStart.v_depStartOf ((B_dData_dList.v_append depCps) cleanCps))
  | _ -> failwith "DT: impossible branch"
) in (let prepared = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__50) -> (Base_dDiagnostic.C_Check_OkC ((dtb__50).Driver_dDt_dSessionCache.f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (ifacePrepared))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCheck.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let next = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ Driver_dDt_dSessionCache.f_AuxCache_auxCacheKey = key; Driver_dDt_dSessionCache.f_AuxCache_auxCacheDecls = preparedAux; Driver_dDt_dSessionCache.f_AuxCache_auxCacheStart = start; Driver_dDt_dSessionCache.f_AuxCache_auxCacheDepCps = depCps; Driver_dDt_dSessionCache.f_AuxCache_auxCacheCleanCps = cleanCps })) else B_dData_dMaybe.C_Maybe_Nothing) in (Base_dDiagnostic.C_Check_OkC ({ f_DtIncrSetup_dsStartEc = (B_dData_dTuple_dOps.v_firstOf start); f_DtIncrSetup_dsStartGlobals = (B_dData_dTuple_dOps.v_secondOf start); f_DtIncrSetup_dsTermRecords = termRecords; f_DtIncrSetup_dsPrepared = preparedAux; f_DtIncrSetup_dsDecls = decls; f_DtIncrSetup_dsWarns = loaderWarns; f_DtIncrSetup_dsDepCps = depCps; f_DtIncrSetup_dsCleanCps = cleanCps; f_DtIncrSetup_dsNext = next })))))))))))))))))))))))))))))))

# 357 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_incrementalUnusedWarns = (fun (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc4 : string B_dData_dMaybe.t_Maybe) (mc5 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__54) -> ((B_dData_dList.v_filter (fun (d : Base_dDiagnostic.t_Diagnostic) -> ((Base_dDiagnostic.v_diagFileOf d) = dtb__54))) (((((Driver_dDt_dWarn.v_unusedWarns mc0) mc1) mc2) mc3) mc5))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 363 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtElabIncrementalCore = (fun (inp : t_DtIncrInput) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.lsp.goals.setup") (fun (_u : int) -> (v_dtIncrementalSetup inp)))) (fun (s : t_DtIncrSetup) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.lsp.goals.elab") (fun (_u : int) -> ((((Elab_dDriver.v_elabInfoWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsDecls)))) (fun (info : Elab_dDriver.t_DtElabInfo) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = info; B_dData_dTuple.f_Tuple2_t2_u1 = (s).f_DtIncrSetup_dsNext })))))))

# 376 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtFinishPackageScoped = (fun (loaderWarns : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (next : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) -> (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) cleanCps)) (Elab_dTypes.v_dtProgDefs prog))); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) cleanCps)) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (let checked = { f_CheckedPackage_checkedProgram = assembled; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf parts); f_CheckedPackage_checkedInherited = (Driver_dDt_dUtil.v_cachedNamesOf depCps); f_CheckedPackage_checkedWarnings = warns } in (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in ((Base_dCheck.v_bind (((Driver_dDt_dUtil.v_dtCheckScoped allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just (checked)); B_dData_dTuple.f_Tuple2_t2_u1 = next })))))))))

# 402 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtFinishScoped = (fun (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in (let newDefs = (Elab_dTypes.v_dtProgDefs prog) in ((Base_dCheck.v_bind (((Driver_dDt_dUtil.v_dtCheckScoped allDatas) newDefs) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = cache })))))))

# 338 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtIncrementalCheckedCore = (fun (inp : t_DtIncrInput) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) -> (let ctx = (inp).f_DtIncrInput_diCtx in (let resolved = (inp).f_DtIncrInput_diResolved in ((Base_dCheck.v_bind (v_dtIncrementalSetup inp)) (fun (s : t_DtIncrSetup) -> ((Base_dCheck.v_bind (((((Driver_dDt_dUtil.v_dtElabFullWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsPrepared) (s).f_DtIncrSetup_dsDecls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let warns = ((B_dData_dList.v_append (s).f_DtIncrSetup_dsWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings prog)) ((((((v_incrementalUnusedWarns ctx) (Driver_dDt_dUtil.v_resolvedModules resolved)) (Driver_dDt_dUtil.v_instSymsOf prog)) (Elab_dTypes.v_dtProgDatas prog)) unusedFile) (Elab_dTypes.v_dtProgDefs prog)))) in ((Base_dCheck.v_bind (if needPackage then ((((((v_dtFinishPackageScoped (s).f_DtIncrSetup_dsWarns) (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (Driver_dDt_dUtil.v_resolvedParts resolved)) (s).f_DtIncrSetup_dsNext) else ((((v_dtFinishScoped (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (s).f_DtIncrSetup_dsNext))) (fun (r : (t_CheckedPackage B_dData_dMaybe.t_Maybe, Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = warns; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf r); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf r) }))))))))))))

# 259 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtIncrementalChecked = (fun (inp : t_DtIncrInput) -> ((Base_dCheck.v_bind (((v_dtIncrementalCheckedCore inp) true) B_dData_dMaybe.C_Maybe_Nothing)) (fun (r : (Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage B_dData_dMaybe.t_Maybe, Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3) -> (match (v_checkedOfCore r) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__55) -> (Base_dDiagnostic.C_Check_OkC (dtb__55))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal "incremental check produced no package")
  | _ -> failwith "DT: impossible branch"
))))

# 432 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckSourceIncrementalWith = (fun (dtb_u_u270 : string) (dtb_u_u271 : string) (dtb_u_u272 : string) (dtb_u_u277 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u278 : string) (dtb_u_u279 : string) (dtb_u_u280 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u281 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u282 : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) (dtb_u_u283 : bool) (dtb_u_u284 : string B_dData_dMaybe.t_Maybe) -> (let dtb_u_u285 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u277) in (let dtb_u_u286 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u280)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u281))) in (let dtb_u_u287 = ((B_dData_dList.v_append dtb_u_u280) dtb_u_u281) in (Obj.repr ((fun (dtb_u_u292 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u295 = ((((((Loader_dLoad.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u270) dtb_u_u277) dtb_u_u278) dtb_u_u279) dtb_u_u286) dtb_u_u292) in (let dtb_u_u297 = (match dtb_u_u295 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u299) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u299))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u300) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports dtb_u_u285) dtb_u_u300) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u301; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u302 } -> (let dtb_u_u303 = (((Driver_dDt_dMaterialize.v_missingDepModules dtb_u_u285) dtb_u_u302) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u287)) in (let dtb_u_u304 = (if ((B_dData_dList.v_length dtb_u_u303) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt.Check") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u303))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u303) > 0) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = false; B_dData_dTuple.f_Tuple4_t4_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple4_t4_u2 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u282 })) else (match (((Loader_dLoad.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u277)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u287) dtb_u_u302)) dtb_u_u301) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u305) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u305))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u306) -> (let dtb_u_u307 = (((v_dtIncrementalCheckedCore { f_DtIncrInput_diCtx = dtb_u_u277; f_DtIncrInput_diResolved = dtb_u_u306; f_DtIncrInput_diDepIfaces = (((Driver_dDt_dMaterialize.v_materializedDeps dtb_u_u285) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u306)) dtb_u_u280); f_DtIncrInput_diCleanIfaces = (((Driver_dDt_dMaterialize.v_materializedOwn dtb_u_u285) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u306)) dtb_u_u281); f_DtIncrInput_diCache = dtb_u_u282 }) dtb_u_u283) dtb_u_u284) in (match dtb_u_u307 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u308) -> (match dtb_u_u308 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u309; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u310; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u311 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = true; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u309; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u310; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u311 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u312) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u312))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u297)))))))))

# 432 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckSourceIncrementalWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u285 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u286 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u287 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u295 = ((((((Loader_dLoad.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u286) _u_ueffTok) in (let dtb_u_u297 = (match dtb_u_u295 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u299) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u299))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u300) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports dtb_u_u285) dtb_u_u300) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u301; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u302 } -> (let dtb_u_u303 = (((Driver_dDt_dMaterialize.v_missingDepModules dtb_u_u285) dtb_u_u302) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u287)) in (let dtb_u_u304 = (if ((B_dData_dList.v_length dtb_u_u303) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt.Check") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u303))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u303) > 0) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = false; B_dData_dTuple.f_Tuple4_t4_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple4_t4_u2 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple4_t4_u3 = cache })) else (match (((Loader_dLoad.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u287) dtb_u_u302)) dtb_u_u301) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u305) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u305))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u306) -> (let dtb_u_u307 = (((v_dtIncrementalCheckedCore { f_DtIncrInput_diCtx = ctx; f_DtIncrInput_diResolved = dtb_u_u306; f_DtIncrInput_diDepIfaces = (((Driver_dDt_dMaterialize.v_materializedDeps dtb_u_u285) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u306)) depIfaces); f_DtIncrInput_diCleanIfaces = (((Driver_dDt_dMaterialize.v_materializedOwn dtb_u_u285) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u306)) cleanIfaces); f_DtIncrInput_diCache = cache }) needPackage) unusedFile) in (match dtb_u_u307 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u308) -> (match dtb_u_u308 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u309; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u310; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u311 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = true; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u309; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u310; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u311 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u312) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u312))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u297))))))

# 421 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckSourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) -> (((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing))

# 421 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) _u_ueffTok -> ((((((((((((v_dtCheckSourceIncrementalWith_u_udirect nFs) nEnv) nProcess) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok))

# 428 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckEntrySourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) -> (((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label))))

# 428 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckEntrySourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((((((((((((v_dtCheckSourceIncrementalWith_u_udirect nFs) nEnv) nProcess) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label))) _u_ueffTok))

# 464 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtElabSourceIncremental = (fun (dtb_u_u340 : string) (dtb_u_u341 : string) (dtb_u_u342 : string) (dtb_u_u347 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u348 : string) (dtb_u_u349 : string) (dtb_u_u350 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u351 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u352 : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u353 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u347) in (let dtb_u_u354 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u350)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u351))) in (let dtb_u_u355 = ((B_dData_dList.v_append dtb_u_u350) dtb_u_u351) in (Obj.repr ((fun (dtb_u_u360 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u363 = ((((((Loader_dLoad.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u340) dtb_u_u347) dtb_u_u348) dtb_u_u349) dtb_u_u354) dtb_u_u360) in (let dtb_u_u365 = (match dtb_u_u363 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u367) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u367))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u368) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports dtb_u_u353) dtb_u_u368) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u369; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u370 } -> (let dtb_u_u371 = (((Driver_dDt_dMaterialize.v_missingDepModules dtb_u_u353) dtb_u_u370) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u355)) in (let dtb_u_u372 = (if ((B_dData_dList.v_length dtb_u_u371) > 0) then (Base_dCompilerObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u371) > 0) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = false; B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dDriver.v_dtElabInfoEmpty; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u352 })) else (match (((Loader_dLoad.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u347)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u355) dtb_u_u370)) dtb_u_u369) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u373) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u373))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u374) -> (match (v_dtElabIncrementalCore { f_DtIncrInput_diCtx = dtb_u_u347; f_DtIncrInput_diResolved = dtb_u_u374; f_DtIncrInput_diDepIfaces = (((Driver_dDt_dMaterialize.v_materializedDeps dtb_u_u353) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u374)) dtb_u_u350); f_DtIncrInput_diCleanIfaces = (((Driver_dDt_dMaterialize.v_materializedOwn dtb_u_u353) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u374)) dtb_u_u351); f_DtIncrInput_diCache = dtb_u_u352 }) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u375) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u375))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u376) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = true; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u376); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u376) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u365)))))))))

# 464 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtElabSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u353 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u354 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u355 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u363 = ((((((Loader_dLoad.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u354) _u_ueffTok) in (let dtb_u_u365 = (match dtb_u_u363 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u367) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u367))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u368) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports dtb_u_u353) dtb_u_u368) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u369; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u370 } -> (let dtb_u_u371 = (((Driver_dDt_dMaterialize.v_missingDepModules dtb_u_u353) dtb_u_u370) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u355)) in (let dtb_u_u372 = (if ((B_dData_dList.v_length dtb_u_u371) > 0) then (Base_dCompilerObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u371) > 0) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = false; B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dDriver.v_dtElabInfoEmpty; B_dData_dTuple.f_Tuple3_t3_u2 = cache })) else (match (((Loader_dLoad.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u355) dtb_u_u370)) dtb_u_u369) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u373) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u373))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u374) -> (match (v_dtElabIncrementalCore { f_DtIncrInput_diCtx = ctx; f_DtIncrInput_diResolved = dtb_u_u374; f_DtIncrInput_diDepIfaces = (((Driver_dDt_dMaterialize.v_materializedDeps dtb_u_u353) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u374)) depIfaces); f_DtIncrInput_diCleanIfaces = (((Driver_dDt_dMaterialize.v_materializedOwn dtb_u_u353) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u374)) cleanIfaces); f_DtIncrInput_diCache = cache }) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u375) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u375))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u376) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = true; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u376); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u376) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u365))))))

# 492 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtGoalsSourceIncremental = (fun (dtb_u_u377 : string) (dtb_u_u378 : string) (dtb_u_u379 : string) (dtb_u_u384 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u385 : string) (dtb_u_u386 : string) (dtb_u_u387 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u388 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u389 : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u394 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u397 = ((((((((((v_dtElabSourceIncremental_u_udirect dtb_u_u377) dtb_u_u378) dtb_u_u379) dtb_u_u384) dtb_u_u385) dtb_u_u386) dtb_u_u387) dtb_u_u388) dtb_u_u389) dtb_u_u394) in (let dtb_u_u399 = (let dtb_u_u401 = dtb_u_u397 in (match dtb_u_u401 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u402) -> (match dtb_u_u402 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u403; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u404; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u405 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u403; B_dData_dTuple.f_Tuple3_t3_u1 = (dtb_u_u404).Elab_dDriver.f_DtElabInfo_dtElabGoals; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u405 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u406) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u406))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u399))))))

# 492 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtGoalsSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u397 = ((((((((((v_dtElabSourceIncremental_u_udirect nFs) nEnv) nProcess) ctx) label) source) depIfaces) cleanIfaces) cache) _u_ueffTok) in (let dtb_u_u399 = (let dtb_u_u401 = dtb_u_u397 in (match dtb_u_u401 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u402) -> (match dtb_u_u402 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u403; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u404; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u405 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u403; B_dData_dTuple.f_Tuple3_t3_u1 = (dtb_u_u404).Elab_dDriver.f_DtElabInfo_dtElabGoals; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u405 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u406) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u406))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u399)))

# 504 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckSourceChecked = (fun (dtb_u_u407 : string) (dtb_u_u408 : string) (dtb_u_u409 : string) (dtb_u_u414 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u415 : string) (dtb_u_u416 : string) -> (Obj.repr ((fun (dtb_u_u421 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u424 = (((((Loader_dLoad.v_loadModuleSource_u_udirect dtb_u_u407) dtb_u_u414) dtb_u_u415) dtb_u_u416) dtb_u_u421) in (match dtb_u_u424 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u425) -> (let dtb_u_u427 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u425)) in dtb_u_u427)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u429) -> (let dtb_u_u437 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u421) in (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u414)) (let dtb_u_u439 = ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u414)) dtb_u_u429) in (Obj.repr ((fun (dtb_u_u440 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u439))))) dtb_u_u421))
  | _ -> failwith "DT: impossible branch"
))))))

# 504 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckSourceChecked_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u424 = (((((Loader_dLoad.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (match dtb_u_u424 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u425) -> (let dtb_u_u427 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u425)) in dtb_u_u427)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u429) -> (let dtb_u_u437 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (let dtb_u_u439 = ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u429) in (Obj.repr ((fun (dtb_u_u440 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u439))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))

# 147 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckModuleFile = (fun (dtb_u_u441 : string) (dtb_u_u442 : string) (dtb_u_u443 : string) (dtb_u_u448 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u449 : string) -> (Obj.repr ((fun (dtb_u_u454 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u457 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u441) dtb_u_u449) dtb_u_u454) in (let dtb_u_u465 = (((((((v_dtCheckSourceChecked_u_udirect dtb_u_u441) dtb_u_u442) dtb_u_u443) dtb_u_u448) dtb_u_u449) dtb_u_u457) dtb_u_u454) in (let dtb_u_u467 = (match dtb_u_u465 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u469) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u469))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u470) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u470)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u467)))))))

# 147 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckModuleFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (let dtb_u_u457 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u465 = (((((((v_dtCheckSourceChecked_u_udirect nFs) nEnv) nProcess) ctx) path) dtb_u_u457) _u_ueffTok) in (let dtb_u_u467 = (match dtb_u_u465 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u469) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u469))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u470) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u470)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u467))))

# 542 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_addUnusedWarnsPair = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : (Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (let checked = (B_dData_dTuple_dOps.v_secondOf p) in (let prog = (checked).f_CheckedPackage_checkedProgram in (let warns = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) (((((Driver_dDt_dWarn.v_unusedWarns ctx) (checked).f_CheckedPackage_checkedModules) (Driver_dDt_dUtil.v_instSymsOf prog)) (Elab_dTypes.v_dtProgDatas prog)) (Elab_dTypes.v_dtProgDefs prog))) in { B_dData_dTuple.f_Tuple2_t2_u0 = warns; B_dData_dTuple.f_Tuple2_t2_u1 = { checked with f_CheckedPackage_checkedWarnings = warns } }))))

# 515 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckTargetIncrementalParts = (fun (dtb_u_u476 : string) (dtb_u_u477 : string) (dtb_u_u478 : string) (dtb_u_u483 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u484 : Driver_dDt_dLoad.t_CheckTarget) (dtb_u_u485 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u486 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u491 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u494 = ((((((((Driver_dDt_dLoad.v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u476) dtb_u_u477) dtb_u_u478) dtb_u_u483) dtb_u_u484) dtb_u_u485) dtb_u_u486) dtb_u_u491) in (let dtb_u_u496 = (match dtb_u_u494 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u498) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u498))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u499) -> (match (v_dtIncrementalChecked { f_DtIncrInput_diCtx = dtb_u_u483; f_DtIncrInput_diResolved = dtb_u_u499; f_DtIncrInput_diDepIfaces = (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u483)) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u499)) dtb_u_u485); f_DtIncrInput_diCleanIfaces = (((Driver_dDt_dMaterialize.v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u483)) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u499)) dtb_u_u486); f_DtIncrInput_diCache = B_dData_dMaybe.C_Maybe_Nothing }) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u500) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u500))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u501) -> (Base_dDiagnostic.C_Check_OkC (((v_addUnusedWarnsPair dtb_u_u483) { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u501).f_CheckedPackage_checkedWarnings; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u501 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u496))))))

# 515 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckTargetIncrementalParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt_dLoad.t_CheckTarget) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u494 = ((((((((Driver_dDt_dLoad.v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) target) depIfaces) cleanIfaces) _u_ueffTok) in (let dtb_u_u496 = (match dtb_u_u494 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u498) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u498))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u499) -> (match (v_dtIncrementalChecked { f_DtIncrInput_diCtx = ctx; f_DtIncrInput_diResolved = dtb_u_u499; f_DtIncrInput_diDepIfaces = (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u499)) depIfaces); f_DtIncrInput_diCleanIfaces = (((Driver_dDt_dMaterialize.v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u499)) cleanIfaces); f_DtIncrInput_diCache = B_dData_dMaybe.C_Maybe_Nothing }) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u500) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u500))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u501) -> (Base_dDiagnostic.C_Check_OkC (((v_addUnusedWarnsPair ctx) { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u501).f_CheckedPackage_checkedWarnings; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u501 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u496)))

# 528 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckTargetWithIfacesParts = (fun (dtb_u_u502 : string) (dtb_u_u503 : string) (dtb_u_u504 : string) (dtb_u_u509 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u510 : Driver_dDt_dLoad.t_CheckTarget) (dtb_u_u511 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u516 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u519 = (((((((Driver_dDt_dLoad.v_dtLoadTargetPartsWithIfaces_u_udirect dtb_u_u502) dtb_u_u503) dtb_u_u504) dtb_u_u509) dtb_u_u510) dtb_u_u511) dtb_u_u516) in (let dtb_u_u521 = (match dtb_u_u519 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u523) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u523))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u524) -> (let dtb_u_u525 = (Driver_dDt_dElabStart.v_depProgramsOf (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u509)) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u524)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u511))) in ((Base_dCheck.v_bind ((((v_dtCheckOursParts dtb_u_u509) dtb_u_u524) dtb_u_u525) dtb_u_u511)) (fun (dtb_u_u526 : (Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((v_addUnusedWarnsPair dtb_u_u509) dtb_u_u526))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u521))))))

# 528 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckTargetWithIfacesParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt_dLoad.t_CheckTarget) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u519 = (((((((Driver_dDt_dLoad.v_dtLoadTargetPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) target) ifaces) _u_ueffTok) in (let dtb_u_u521 = (match dtb_u_u519 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u523) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u523))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u524) -> (let dtb_u_u525 = (Driver_dDt_dElabStart.v_depProgramsOf (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u524)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in ((Base_dCheck.v_bind ((((v_dtCheckOursParts ctx) dtb_u_u524) dtb_u_u525) ifaces)) (fun (dtb_u_u526 : (Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((v_addUnusedWarnsPair ctx) dtb_u_u526))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u521)))

# 553 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_addUnusedWarns = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (r : (Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) -> ((Base_dCheck.v_bind r) (fun (p : (Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((v_addUnusedWarnsPair ctx) p))))))

# 70 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckTargetParts = (fun (dtb_u_u530 : string) (dtb_u_u531 : string) (dtb_u_u532 : string) (dtb_u_u537 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u538 : Driver_dDt_dLoad.t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u543 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u546 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u537)) (((((Driver_dDt_dLoad.v_dtLoadParts dtb_u_u530) dtb_u_u531) dtb_u_u532) dtb_u_u537) dtb_u_u538)) dtb_u_u543) in (let dtb_u_u548 = ((v_addUnusedWarns dtb_u_u537) dtb_u_u546) in dtb_u_u548))))))

# 70 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckTargetParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt_dLoad.t_CheckTarget) _u_ueffTok -> (let dtb_u_u546 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (((((Driver_dDt_dLoad.v_dtLoadParts nFs) nEnv) nProcess) ctx) target)) _u_ueffTok) in (let dtb_u_u548 = ((v_addUnusedWarns ctx) dtb_u_u546) in dtb_u_u548)))

# 560 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckRecovering = (fun (dtb_u_u550 : string) (dtb_u_u551 : string) (dtb_u_u552 : string) (dtb_u_u557 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u558 : string) -> (Obj.repr ((fun (dtb_u_u563 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u566 = ((((((Driver_dDt_dLoad.v_dtLoad_u_udirect dtb_u_u550) dtb_u_u551) dtb_u_u552) dtb_u_u557) dtb_u_u558) dtb_u_u563) in (let dtb_u_u568 = (match dtb_u_u566 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u570) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u570))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u571) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u571))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u568))))))

# 560 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u566 = ((((((Driver_dDt_dLoad.v_dtLoad_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u568 = (match dtb_u_u566 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u570) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u570))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u571) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u571))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u568)))

# 571 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckLibraryRecovering = (fun (dtb_u_u572 : string) (dtb_u_u573 : string) (dtb_u_u574 : string) (dtb_u_u579 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u580 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u585 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u588 = ((((((Driver_dDt_dLoad.v_dtLoadParts_u_udirect dtb_u_u572) dtb_u_u573) dtb_u_u574) dtb_u_u579) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (dtb_u_u580))) dtb_u_u585) in (let dtb_u_u590 = (match dtb_u_u588 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u592) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u592))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u593) -> (Elab_dDriver.v_elabProgramErrors (Driver_dDt_dUtil.v_dtProjectDecls (Driver_dDt_dUtil.v_resolvedParts dtb_u_u593)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u590))))))

# 571 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckLibraryRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u588 = ((((((Driver_dDt_dLoad.v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (names))) _u_ueffTok) in (let dtb_u_u590 = (match dtb_u_u588 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u592) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u592))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u593) -> (Elab_dDriver.v_elabProgramErrors (Driver_dDt_dUtil.v_dtProjectDecls (Driver_dDt_dUtil.v_resolvedParts dtb_u_u593)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u590)))

# 37 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_checkedProgram = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__118; f_CheckedPackage_checkedModules = dtb__119; f_CheckedPackage_checkedEntryDecls = dtb__120; f_CheckedPackage_checkedInherited = dtb__121; f_CheckedPackage_checkedWarnings = dtb__122 } -> dtb__118
  | _ -> failwith "DT: impossible branch"
))

# 38 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_checkedModules = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__123; f_CheckedPackage_checkedModules = dtb__124; f_CheckedPackage_checkedEntryDecls = dtb__125; f_CheckedPackage_checkedInherited = dtb__126; f_CheckedPackage_checkedWarnings = dtb__127 } -> dtb__124
  | _ -> failwith "DT: impossible branch"
))

# 39 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_checkedEntryDecls = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__128; f_CheckedPackage_checkedModules = dtb__129; f_CheckedPackage_checkedEntryDecls = dtb__130; f_CheckedPackage_checkedInherited = dtb__131; f_CheckedPackage_checkedWarnings = dtb__132 } -> dtb__130
  | _ -> failwith "DT: impossible branch"
))

# 42 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_checkedInherited = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__133; f_CheckedPackage_checkedModules = dtb__134; f_CheckedPackage_checkedEntryDecls = dtb__135; f_CheckedPackage_checkedInherited = dtb__136; f_CheckedPackage_checkedWarnings = dtb__137 } -> dtb__136
  | _ -> failwith "DT: impossible branch"
))

# 44 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_checkedWarnings = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__138; f_CheckedPackage_checkedModules = dtb__139; f_CheckedPackage_checkedEntryDecls = dtb__140; f_CheckedPackage_checkedInherited = dtb__141; f_CheckedPackage_checkedWarnings = dtb__142 } -> dtb__142
  | _ -> failwith "DT: impossible branch"
))

# 252 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_diCtx = (fun (p : t_DtIncrInput) -> (match p with
  | { f_DtIncrInput_diCtx = dtb__143; f_DtIncrInput_diResolved = dtb__144; f_DtIncrInput_diDepIfaces = dtb__145; f_DtIncrInput_diCleanIfaces = dtb__146; f_DtIncrInput_diCache = dtb__147 } -> dtb__143
  | _ -> failwith "DT: impossible branch"
))

# 253 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_diResolved = (fun (p : t_DtIncrInput) -> (match p with
  | { f_DtIncrInput_diCtx = dtb__148; f_DtIncrInput_diResolved = dtb__149; f_DtIncrInput_diDepIfaces = dtb__150; f_DtIncrInput_diCleanIfaces = dtb__151; f_DtIncrInput_diCache = dtb__152 } -> dtb__149
  | _ -> failwith "DT: impossible branch"
))

# 254 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_diDepIfaces = (fun (p : t_DtIncrInput) -> (match p with
  | { f_DtIncrInput_diCtx = dtb__153; f_DtIncrInput_diResolved = dtb__154; f_DtIncrInput_diDepIfaces = dtb__155; f_DtIncrInput_diCleanIfaces = dtb__156; f_DtIncrInput_diCache = dtb__157 } -> dtb__155
  | _ -> failwith "DT: impossible branch"
))

# 255 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_diCleanIfaces = (fun (p : t_DtIncrInput) -> (match p with
  | { f_DtIncrInput_diCtx = dtb__158; f_DtIncrInput_diResolved = dtb__159; f_DtIncrInput_diDepIfaces = dtb__160; f_DtIncrInput_diCleanIfaces = dtb__161; f_DtIncrInput_diCache = dtb__162 } -> dtb__161
  | _ -> failwith "DT: impossible branch"
))

# 256 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_diCache = (fun (p : t_DtIncrInput) -> (match p with
  | { f_DtIncrInput_diCtx = dtb__163; f_DtIncrInput_diResolved = dtb__164; f_DtIncrInput_diDepIfaces = dtb__165; f_DtIncrInput_diCleanIfaces = dtb__166; f_DtIncrInput_diCache = dtb__167 } -> dtb__167
  | _ -> failwith "DT: impossible branch"
))

# 275 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dsStartEc = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__168; f_DtIncrSetup_dsStartGlobals = dtb__169; f_DtIncrSetup_dsTermRecords = dtb__170; f_DtIncrSetup_dsPrepared = dtb__171; f_DtIncrSetup_dsDecls = dtb__172; f_DtIncrSetup_dsWarns = dtb__173; f_DtIncrSetup_dsDepCps = dtb__174; f_DtIncrSetup_dsCleanCps = dtb__175; f_DtIncrSetup_dsNext = dtb__176 } -> dtb__168
  | _ -> failwith "DT: impossible branch"
))

# 276 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dsStartGlobals = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__177; f_DtIncrSetup_dsStartGlobals = dtb__178; f_DtIncrSetup_dsTermRecords = dtb__179; f_DtIncrSetup_dsPrepared = dtb__180; f_DtIncrSetup_dsDecls = dtb__181; f_DtIncrSetup_dsWarns = dtb__182; f_DtIncrSetup_dsDepCps = dtb__183; f_DtIncrSetup_dsCleanCps = dtb__184; f_DtIncrSetup_dsNext = dtb__185 } -> dtb__178
  | _ -> failwith "DT: impossible branch"
))

# 277 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dsTermRecords = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__186; f_DtIncrSetup_dsStartGlobals = dtb__187; f_DtIncrSetup_dsTermRecords = dtb__188; f_DtIncrSetup_dsPrepared = dtb__189; f_DtIncrSetup_dsDecls = dtb__190; f_DtIncrSetup_dsWarns = dtb__191; f_DtIncrSetup_dsDepCps = dtb__192; f_DtIncrSetup_dsCleanCps = dtb__193; f_DtIncrSetup_dsNext = dtb__194 } -> dtb__188
  | _ -> failwith "DT: impossible branch"
))

# 278 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dsPrepared = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__195; f_DtIncrSetup_dsStartGlobals = dtb__196; f_DtIncrSetup_dsTermRecords = dtb__197; f_DtIncrSetup_dsPrepared = dtb__198; f_DtIncrSetup_dsDecls = dtb__199; f_DtIncrSetup_dsWarns = dtb__200; f_DtIncrSetup_dsDepCps = dtb__201; f_DtIncrSetup_dsCleanCps = dtb__202; f_DtIncrSetup_dsNext = dtb__203 } -> dtb__198
  | _ -> failwith "DT: impossible branch"
))

# 279 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dsDecls = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__204; f_DtIncrSetup_dsStartGlobals = dtb__205; f_DtIncrSetup_dsTermRecords = dtb__206; f_DtIncrSetup_dsPrepared = dtb__207; f_DtIncrSetup_dsDecls = dtb__208; f_DtIncrSetup_dsWarns = dtb__209; f_DtIncrSetup_dsDepCps = dtb__210; f_DtIncrSetup_dsCleanCps = dtb__211; f_DtIncrSetup_dsNext = dtb__212 } -> dtb__208
  | _ -> failwith "DT: impossible branch"
))

# 280 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dsWarns = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__213; f_DtIncrSetup_dsStartGlobals = dtb__214; f_DtIncrSetup_dsTermRecords = dtb__215; f_DtIncrSetup_dsPrepared = dtb__216; f_DtIncrSetup_dsDecls = dtb__217; f_DtIncrSetup_dsWarns = dtb__218; f_DtIncrSetup_dsDepCps = dtb__219; f_DtIncrSetup_dsCleanCps = dtb__220; f_DtIncrSetup_dsNext = dtb__221 } -> dtb__218
  | _ -> failwith "DT: impossible branch"
))

# 281 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dsDepCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__222; f_DtIncrSetup_dsStartGlobals = dtb__223; f_DtIncrSetup_dsTermRecords = dtb__224; f_DtIncrSetup_dsPrepared = dtb__225; f_DtIncrSetup_dsDecls = dtb__226; f_DtIncrSetup_dsWarns = dtb__227; f_DtIncrSetup_dsDepCps = dtb__228; f_DtIncrSetup_dsCleanCps = dtb__229; f_DtIncrSetup_dsNext = dtb__230 } -> dtb__228
  | _ -> failwith "DT: impossible branch"
))

# 282 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dsCleanCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__231; f_DtIncrSetup_dsStartGlobals = dtb__232; f_DtIncrSetup_dsTermRecords = dtb__233; f_DtIncrSetup_dsPrepared = dtb__234; f_DtIncrSetup_dsDecls = dtb__235; f_DtIncrSetup_dsWarns = dtb__236; f_DtIncrSetup_dsDepCps = dtb__237; f_DtIncrSetup_dsCleanCps = dtb__238; f_DtIncrSetup_dsNext = dtb__239 } -> dtb__238
  | _ -> failwith "DT: impossible branch"
))

# 283 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dsNext = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__240; f_DtIncrSetup_dsStartGlobals = dtb__241; f_DtIncrSetup_dsTermRecords = dtb__242; f_DtIncrSetup_dsPrepared = dtb__243; f_DtIncrSetup_dsDecls = dtb__244; f_DtIncrSetup_dsWarns = dtb__245; f_DtIncrSetup_dsDepCps = dtb__246; f_DtIncrSetup_dsCleanCps = dtb__247; f_DtIncrSetup_dsNext = dtb__248 } -> dtb__248
  | _ -> failwith "DT: impossible branch"
))

open Vuna_runtime
type t_CheckedPackage = { f_CheckedPackage_checkedProgram : Elab_dTypes.t_DtProgram; f_CheckedPackage_checkedModules : Loader_dModules.t_Module B_dData_dList.t_List; f_CheckedPackage_checkedEntryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_CheckedPackage_checkedInherited : string B_dData_dList.t_List; f_CheckedPackage_checkedWarnings : Base_dDiag.t_Diagnostic B_dData_dList.t_List }
and t_DtIncrInput = { f_DtIncrInput_diCtx : Frontend_dPackages_dPkg.t_PackageContext; f_DtIncrInput_diResolved : Loader_dFlatten.t_ResolvedProject; f_DtIncrInput_diDepIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List; f_DtIncrInput_diCleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List; f_DtIncrInput_diCache : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe }
and t_DtIncrSetup = { f_DtIncrSetup_dsStartEc : Elab_dTypes.t_Ec; f_DtIncrSetup_dsStartGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_DtIncrSetup_dsTermRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List; f_DtIncrSetup_dsPrepared : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List; f_DtIncrSetup_dsDepCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_DtIncrSetup_dsCleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_DtIncrSetup_dsNext : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe }

# 51 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_checkDeclsWithWarns = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt.Check") "decls-ready") else 0) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (_u : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (_u : int) -> decls))))) with
  | Base_dDiag.C_Check_ErrC (dtb__0) -> (Base_dDiag.C_Check_ErrC (dtb__0))
  | Base_dDiag.C_Check_OkC (dtb__1) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt.Check") "elab-done") else 0) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (match (((Driver_dDt_dCore.v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb__1)) (Elab_dTypes.v_dtProgDefs dtb__1)) (Elab_dTypes.v_dtProgGlobals dtb__1)) with
  | Base_dDiag.C_Check_ErrC (dtb__2) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb__2)))
  | Base_dDiag.C_Check_OkC (dtb__3) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt.Check") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append loaderWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings dtb__1)) (((((Driver_dDt_dWarn.v_unusedWarns ctx) modules) (Driver_dDt_dCore.v_instSymsOf dtb__1)) (Elab_dTypes.v_dtProgDatas dtb__1)) (Elab_dTypes.v_dtProgDefs dtb__1)))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 78 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckPartsWithProgram = (fun (dtb_u_u16 : string) (dtb_u_u17 : Loader_dFlatten.t_ResolvedProject Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u22 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u23 = Obj.obj (dtb_u_u17) in (let dtb_u_u25 = (dtb_u_u23 dtb_u_u22) in (let dtb_u_u27 = (match dtb_u_u25 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u29) -> (Base_dDiag.C_Check_ErrC (dtb_u_u29))
  | Base_dDiag.C_Check_OkC (dtb_u_u30) -> (let dtb_u_u31 = (dtb_u_u30).Loader_dFlatten.f_ResolvedProject_rpWarnings in (let dtb_u_u32 = (dtb_u_u30).Loader_dFlatten.f_ResolvedProject_rpDecls in (let dtb_u_u33 = (dtb_u_u30).Loader_dFlatten.f_ResolvedProject_rpModules in (let dtb_u_u34 = ((Driver_dDt_dSeal.v_sealOpaqueDecls dtb_u_u33) dtb_u_u32) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u35 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u36 : int) -> dtb_u_u34))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u37) -> (Base_dDiag.C_Check_ErrC (dtb_u_u37))
  | Base_dDiag.C_Check_OkC (dtb_u_u38) -> (let dtb_u_u39 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt.Check") "elab-done") else 0) in (let dtb_u_u40 = ((B_dData_dList.v_append dtb_u_u31) (Elab_dTypes.v_dtProgWarnings dtb_u_u38)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u41 : int) -> (match (((Driver_dDt_dCore.v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u38)) (Elab_dTypes.v_dtProgDefs dtb_u_u38)) (Elab_dTypes.v_dtProgGlobals dtb_u_u38)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u42) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u42)))
  | Base_dDiag.C_Check_OkC (dtb_u_u43) -> (let dtb_u_u44 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt.Check") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u40; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u38; f_CheckedPackage_checkedModules = dtb_u_u33; f_CheckedPackage_checkedEntryDecls = dtb_u_u32; f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u40 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u27)))))))

# 78 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckPartsWithProgram_u_udirect = (fun (_upkg : string) (loaded : Loader_dFlatten.t_ResolvedProject Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u23 = Obj.obj (loaded) in (let dtb_u_u25 = (dtb_u_u23 _u_ueffTok) in (let dtb_u_u27 = (match dtb_u_u25 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u29) -> (Base_dDiag.C_Check_ErrC (dtb_u_u29))
  | Base_dDiag.C_Check_OkC (dtb_u_u30) -> (let dtb_u_u31 = (dtb_u_u30).Loader_dFlatten.f_ResolvedProject_rpWarnings in (let dtb_u_u32 = (dtb_u_u30).Loader_dFlatten.f_ResolvedProject_rpDecls in (let dtb_u_u33 = (dtb_u_u30).Loader_dFlatten.f_ResolvedProject_rpModules in (let dtb_u_u34 = ((Driver_dDt_dSeal.v_sealOpaqueDecls dtb_u_u33) dtb_u_u32) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u35 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u36 : int) -> dtb_u_u34))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u37) -> (Base_dDiag.C_Check_ErrC (dtb_u_u37))
  | Base_dDiag.C_Check_OkC (dtb_u_u38) -> (let dtb_u_u39 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt.Check") "elab-done") else 0) in (let dtb_u_u40 = ((B_dData_dList.v_append dtb_u_u31) (Elab_dTypes.v_dtProgWarnings dtb_u_u38)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u41 : int) -> (match (((Driver_dDt_dCore.v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u38)) (Elab_dTypes.v_dtProgDefs dtb_u_u38)) (Elab_dTypes.v_dtProgGlobals dtb_u_u38)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u42) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u42)))
  | Base_dDiag.C_Check_OkC (dtb_u_u43) -> (let dtb_u_u44 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt.Check") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u40; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u38; f_CheckedPackage_checkedModules = dtb_u_u33; f_CheckedPackage_checkedEntryDecls = dtb_u_u32; f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u40 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u27))))

# 109 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheck = (fun (dtb_u_u45 : string) (dtb_u_u46 : string) (dtb_u_u47 : string) (dtb_u_u52 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u53 : string) -> (Obj.repr ((fun (dtb_u_u58 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u61 = ((((((Driver_dDt_dLoad.v_dtLoadParts_u_udirect dtb_u_u45) dtb_u_u46) dtb_u_u47) dtb_u_u52) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (dtb_u_u53))) dtb_u_u58) in (let dtb_u_u63 = (match dtb_u_u61 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u65) -> (Base_dDiag.C_Check_ErrC (dtb_u_u65))
  | Base_dDiag.C_Check_OkC (dtb_u_u66) -> (let dtb_u_u67 = (dtb_u_u66).Loader_dFlatten.f_ResolvedProject_rpWarnings in (let dtb_u_u68 = (dtb_u_u66).Loader_dFlatten.f_ResolvedProject_rpDecls in (let dtb_u_u69 = (dtb_u_u66).Loader_dFlatten.f_ResolvedProject_rpModules in (let dtb_u_u70 = dtb_u_u69 in (let dtb_u_u71 = ((Driver_dDt_dSeal.v_sealOpaqueDecls dtb_u_u69) dtb_u_u68) in ((((v_checkDeclsWithWarns dtb_u_u52) dtb_u_u70) dtb_u_u67) dtb_u_u71))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u63))))))

# 109 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheck_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u61 = ((((((Driver_dDt_dLoad.v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u63 = (match dtb_u_u61 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u65) -> (Base_dDiag.C_Check_ErrC (dtb_u_u65))
  | Base_dDiag.C_Check_OkC (dtb_u_u66) -> (let dtb_u_u67 = (dtb_u_u66).Loader_dFlatten.f_ResolvedProject_rpWarnings in (let dtb_u_u68 = (dtb_u_u66).Loader_dFlatten.f_ResolvedProject_rpDecls in (let dtb_u_u69 = (dtb_u_u66).Loader_dFlatten.f_ResolvedProject_rpModules in (let dtb_u_u70 = dtb_u_u69 in (let dtb_u_u71 = ((Driver_dDt_dSeal.v_sealOpaqueDecls dtb_u_u69) dtb_u_u68) in ((((v_checkDeclsWithWarns ctx) dtb_u_u70) dtb_u_u67) dtb_u_u71))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u63)))

# 139 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtSourceHasModuleHeader = (fun (path : string) (text : string) -> (match ((Frontend_dParser.v_parseSource path) text) with
  | Base_dDiag.C_Check_ErrC (dtb__16) -> false
  | Base_dDiag.C_Check_OkC (dtb__17) -> (let nd_uscrut4 = dtb__17 in (match nd_uscrut4 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb__18; Frontend_dAst.f_SourceFile_sourceFileImports = dtb__19; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb__20; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb__21; Frontend_dAst.f_SourceFile_sourceFileExports = dtb__22; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb__23; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb__24 } -> (match dtb__18 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__25) -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 132 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtFileHasModuleHeader = (fun (dtb_u_u85 : string) (dtb_u_u86 : string) (dtb_u_u87 : string) (dtb_u_u92 : string) -> (Obj.repr ((fun (dtb_u_u97 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u100 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u85) dtb_u_u92) dtb_u_u97) in (let dtb_u_u102 = ((v_dtSourceHasModuleHeader dtb_u_u92) dtb_u_u100) in dtb_u_u102))))))

# 132 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtFileHasModuleHeader_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (path : string) _u_ueffTok -> (let dtb_u_u100 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u102 = ((v_dtSourceHasModuleHeader path) dtb_u_u100) in dtb_u_u102)))

# 162 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckSource = (fun (dtb_u_u104 : string) (dtb_u_u105 : string) (dtb_u_u106 : string) (dtb_u_u111 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u112 : string) (dtb_u_u113 : string) -> (Obj.repr ((fun (dtb_u_u118 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u121 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u104) dtb_u_u111) dtb_u_u112) dtb_u_u113) dtb_u_u118) in (let dtb_u_u123 = (match dtb_u_u121 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u125) -> (Base_dDiag.C_Check_ErrC (dtb_u_u125))
  | Base_dDiag.C_Check_OkC (dtb_u_u126) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u111)) dtb_u_u126) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u127) -> (Base_dDiag.C_Check_ErrC (dtb_u_u127))
  | Base_dDiag.C_Check_OkC (dtb_u_u128) -> (match (Elab_dDriver.v_elabProgramFull ((Driver_dDt_dSeal.v_sealOpaqueDecls (Driver_dDt_dCore.v_resolvedModules dtb_u_u128)) (Driver_dDt_dCore.v_resolvedDecls dtb_u_u128))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u129) -> (Base_dDiag.C_Check_ErrC (dtb_u_u129))
  | Base_dDiag.C_Check_OkC (dtb_u_u130) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append (Driver_dDt_dCore.v_resolvedWarns dtb_u_u128)) (Elab_dTypes.v_dtProgWarnings dtb_u_u130))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u123))))))

# 162 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u121 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u123 = (match dtb_u_u121 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u125) -> (Base_dDiag.C_Check_ErrC (dtb_u_u125))
  | Base_dDiag.C_Check_OkC (dtb_u_u126) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u126) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u127) -> (Base_dDiag.C_Check_ErrC (dtb_u_u127))
  | Base_dDiag.C_Check_OkC (dtb_u_u128) -> (match (Elab_dDriver.v_elabProgramFull ((Driver_dDt_dSeal.v_sealOpaqueDecls (Driver_dDt_dCore.v_resolvedModules dtb_u_u128)) (Driver_dDt_dCore.v_resolvedDecls dtb_u_u128))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u129) -> (Base_dDiag.C_Check_ErrC (dtb_u_u129))
  | Base_dDiag.C_Check_OkC (dtb_u_u130) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append (Driver_dDt_dCore.v_resolvedWarns dtb_u_u128)) (Elab_dTypes.v_dtProgWarnings dtb_u_u130))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u123)))

# 211 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckOursParts = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : Loader_dFlatten.t_ResolvedProject) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let loaderWarns = (resolved).Loader_dFlatten.f_ResolvedProject_rpWarnings in (let ownDecls = (resolved).Loader_dFlatten.f_ResolvedProject_rpDecls in (let ownModules = (resolved).Loader_dFlatten.f_ResolvedProject_rpModules in (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder ownModules) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dDt_dSeal.v_sealModule) ours)) ownDecls) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let preparedAux = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces) in (let start = (Driver_dDt_dElabStart.v_depStartOf deps) in ((Base_dCommon.v_bind (((((Driver_dDt_dCore.v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf start)) (B_dData_dTuple_dOps.v_secondOf start)) termRecords) preparedAux) decls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas prog)) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (((Driver_dDt_dCore.v_checkDtProgramOf allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))))) (fun (_u : int) -> (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = warns; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = prog; f_CheckedPackage_checkedModules = ownModules; f_CheckedPackage_checkedEntryDecls = ownDecls; f_CheckedPackage_checkedInherited = (Driver_dDt_dCore.v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = warns } })))))))))))))))))))

# 183 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckSourceWithIfaces = (fun (dtb_u_u151 : string) (dtb_u_u152 : string) (dtb_u_u153 : string) (dtb_u_u158 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u159 : string) (dtb_u_u160 : string) (dtb_u_u161 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u162 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt.Check") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u161)))) else 0) in (Obj.repr ((fun (dtb_u_u167 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u170 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u151) dtb_u_u158) dtb_u_u159) dtb_u_u160) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u161)) dtb_u_u167) in (match dtb_u_u170 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u171) -> (let dtb_u_u173 = (Base_dDiag.C_Check_ErrC (dtb_u_u171)) in dtb_u_u173)
  | Base_dDiag.C_Check_OkC (dtb_u_u175) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u158)) dtb_u_u175) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u176; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u177 } -> (let dtb_u_u178 = (((Driver_dDt_dMaterialize.v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u158)) dtb_u_u177) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u161)) in (let dtb_u_u179 = (if ((B_dData_dList.v_length dtb_u_u178) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt.Check") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u178))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u178) = 0) then (let dtb_u_u181 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u158)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u161) dtb_u_u177)) dtb_u_u176) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u183) -> (Base_dDiag.C_Check_ErrC (dtb_u_u183))
  | Base_dDiag.C_Check_OkC (dtb_u_u184) -> (let dtb_u_u185 = (Driver_dDt_dElabStart.v_depProgramsOf (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u158)) (Driver_dDt_dCore.v_resolvedParts dtb_u_u184)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u161))) in (match ((((v_dtCheckOursParts dtb_u_u158) dtb_u_u184) dtb_u_u185) dtb_u_u161) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u186) -> (Base_dDiag.C_Check_ErrC (dtb_u_u186))
  | Base_dDiag.C_Check_OkC (dtb_u_u187) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u187)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u181) else ((Obj.magic ((((((v_dtCheckSource dtb_u_u151) dtb_u_u152) dtb_u_u153) dtb_u_u158) dtb_u_u159) dtb_u_u160)) dtb_u_u167))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 183 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckSourceWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u162 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt.Check") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u170 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u170 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u171) -> (let dtb_u_u173 = (Base_dDiag.C_Check_ErrC (dtb_u_u171)) in dtb_u_u173)
  | Base_dDiag.C_Check_OkC (dtb_u_u175) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u175) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u176; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u177 } -> (let dtb_u_u178 = (((Driver_dDt_dMaterialize.v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u177) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ifaces)) in (let dtb_u_u179 = (if ((B_dData_dList.v_length dtb_u_u178) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt.Check") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u178))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u178) = 0) then (let dtb_u_u181 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((Driver_dDt_dMaterialize.v_preloadKeepOf ifaces) dtb_u_u177)) dtb_u_u176) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u183) -> (Base_dDiag.C_Check_ErrC (dtb_u_u183))
  | Base_dDiag.C_Check_OkC (dtb_u_u184) -> (let dtb_u_u185 = (Driver_dDt_dElabStart.v_depProgramsOf (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Driver_dDt_dCore.v_resolvedParts dtb_u_u184)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in (match ((((v_dtCheckOursParts ctx) dtb_u_u184) dtb_u_u185) ifaces) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u186) -> (Base_dDiag.C_Check_ErrC (dtb_u_u186))
  | Base_dDiag.C_Check_OkC (dtb_u_u187) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u187)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u181) else ((Obj.magic ((((((v_dtCheckSource nFs) nEnv) nProcess) ctx) label) source)) _u_ueffTok))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 249 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_checkedOfCore = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage B_dData_dMaybe.t_Maybe, Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__46; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__47; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__48 } -> dtb__47
  | _ -> failwith "DT: impossible branch"
))

# 288 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtIncrementalSetup = (fun (inp : t_DtIncrInput) -> (let ctx = (inp).f_DtIncrInput_diCtx in (let resolved = (inp).f_DtIncrInput_diResolved in (let depIfaces = (inp).f_DtIncrInput_diDepIfaces in (let cleanIfaces = (inp).f_DtIncrInput_diCleanIfaces in (let cache = (inp).f_DtIncrInput_diCache in (let parts = (Driver_dDt_dCore.v_resolvedParts resolved) in (let loaderWarns = (Driver_dDt_dCore.v_resolvedWarns resolved) in (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let cleanNames = (Driver_dIface.v_moduleNamesOf cleanIfaces) in (let dirtyOurs = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) cleanNames)) false))) ours) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dDt_dSeal.v_sealModule) dirtyOurs)) (B_dData_dTuple_dOps.v_firstOf parts)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.clean") (B_dData_dList.v_length cleanIfaces)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.dirty") (B_dData_dList.v_length dirtyOurs)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.decls") (B_dData_dList.v_length decls)) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in (let key = (((Driver_dDt_dAux.v_dtAuxKey pkgName) depIfaces) cleanIfaces) in (let cacheable = ((bi_natAdd (B_dData_dList.v_length depIfaces) (B_dData_dList.v_length cleanIfaces)) > 0) in (let hit = (if cacheable then ((Driver_dDt_dAux.v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let depCps = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__52) -> (dtb__52).Driver_dDt_dAux.f_AuxCache_auxCacheDepCps
  | B_dData_dMaybe.C_Maybe_Nothing -> (Driver_dDt_dElabStart.v_depProgramsOf depIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let cleanCps = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__51) -> (dtb__51).Driver_dDt_dAux.f_AuxCache_auxCacheCleanCps
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_map Driver_dIface.v_msCachedOf) cleanIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let ifacePrepared = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in (let start = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__50) -> (dtb__50).Driver_dDt_dAux.f_AuxCache_auxCacheStart
  | B_dData_dMaybe.C_Maybe_Nothing -> (Driver_dDt_dElabStart.v_depStartOf ((B_dData_dList.v_append depCps) cleanCps))
  | _ -> failwith "DT: impossible branch"
) in (let prepared = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__49) -> (Base_dDiag.C_Check_OkC ((dtb__49).Driver_dDt_dAux.f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (ifacePrepared))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let next = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ Driver_dDt_dAux.f_AuxCache_auxCacheKey = key; Driver_dDt_dAux.f_AuxCache_auxCacheDecls = preparedAux; Driver_dDt_dAux.f_AuxCache_auxCacheStart = start; Driver_dDt_dAux.f_AuxCache_auxCacheDepCps = depCps; Driver_dDt_dAux.f_AuxCache_auxCacheCleanCps = cleanCps })) else B_dData_dMaybe.C_Maybe_Nothing) in (Base_dDiag.C_Check_OkC ({ f_DtIncrSetup_dsStartEc = (B_dData_dTuple_dOps.v_firstOf start); f_DtIncrSetup_dsStartGlobals = (B_dData_dTuple_dOps.v_secondOf start); f_DtIncrSetup_dsTermRecords = termRecords; f_DtIncrSetup_dsPrepared = preparedAux; f_DtIncrSetup_dsDecls = decls; f_DtIncrSetup_dsWarns = loaderWarns; f_DtIncrSetup_dsDepCps = depCps; f_DtIncrSetup_dsCleanCps = cleanCps; f_DtIncrSetup_dsNext = next })))))))))))))))))))))))))))))))

# 359 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_incrementalUnusedWarns = (fun (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc4 : string B_dData_dMaybe.t_Maybe) (mc5 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__53) -> ((B_dData_dList.v_filter (fun (d : Base_dDiag.t_Diagnostic) -> ((Base_dDiag.v_diagFileOf d) = dtb__53))) (((((Driver_dDt_dWarn.v_unusedWarns mc0) mc1) mc2) mc3) mc5))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 365 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtElabIncrementalCore = (fun (inp : t_DtIncrInput) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.setup") (fun (_u : int) -> (v_dtIncrementalSetup inp)))) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.elab") (fun (_u : int) -> ((((Elab_dDriver.v_elabInfoWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsDecls)))) (fun (info : Elab_dDriver.t_DtElabInfo) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = info; B_dData_dTuple.f_Tuple2_t2_u1 = (s).f_DtIncrSetup_dsNext })))))))

# 378 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtFinishPackageScoped = (fun (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (next : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) -> (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) cleanCps)) (Elab_dTypes.v_dtProgDefs prog))); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) cleanCps)) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (let checked = { f_CheckedPackage_checkedProgram = assembled; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf parts); f_CheckedPackage_checkedInherited = (Driver_dDt_dCore.v_cachedNamesOf depCps); f_CheckedPackage_checkedWarnings = warns } in (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in ((Base_dCommon.v_bind (((Driver_dDt_dCore.v_dtCheckScoped allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just (checked)); B_dData_dTuple.f_Tuple2_t2_u1 = next })))))))))

# 404 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtFinishScoped = (fun (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (cache : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in (let newDefs = (Elab_dTypes.v_dtProgDefs prog) in ((Base_dCommon.v_bind (((Driver_dDt_dCore.v_dtCheckScoped allDatas) newDefs) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = cache })))))))

# 340 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtIncrementalCheckedCore = (fun (inp : t_DtIncrInput) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) -> (let ctx = (inp).f_DtIncrInput_diCtx in (let resolved = (inp).f_DtIncrInput_diResolved in ((Base_dCommon.v_bind (v_dtIncrementalSetup inp)) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind (((((Driver_dDt_dCore.v_dtElabFullWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsPrepared) (s).f_DtIncrSetup_dsDecls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let warns = ((B_dData_dList.v_append (s).f_DtIncrSetup_dsWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings prog)) ((((((v_incrementalUnusedWarns ctx) (Driver_dDt_dCore.v_resolvedModules resolved)) (Driver_dDt_dCore.v_instSymsOf prog)) (Elab_dTypes.v_dtProgDatas prog)) unusedFile) (Elab_dTypes.v_dtProgDefs prog)))) in ((Base_dCommon.v_bind (if needPackage then ((((((v_dtFinishPackageScoped (s).f_DtIncrSetup_dsWarns) (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (Driver_dDt_dCore.v_resolvedParts resolved)) (s).f_DtIncrSetup_dsNext) else ((((v_dtFinishScoped (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (s).f_DtIncrSetup_dsNext))) (fun (r : (t_CheckedPackage B_dData_dMaybe.t_Maybe, Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = warns; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf r); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf r) }))))))))))))

# 261 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtIncrementalChecked = (fun (inp : t_DtIncrInput) -> ((Base_dCommon.v_bind (((v_dtIncrementalCheckedCore inp) true) B_dData_dMaybe.C_Maybe_Nothing)) (fun (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage B_dData_dMaybe.t_Maybe, Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3) -> (match (v_checkedOfCore r) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__54) -> (Base_dDiag.C_Check_OkC (dtb__54))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "incremental check produced no package")
  | _ -> failwith "DT: impossible branch"
))))

# 434 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckSourceIncrementalWith = (fun (dtb_u_u269 : string) (dtb_u_u270 : string) (dtb_u_u271 : string) (dtb_u_u272 : string) (dtb_u_u273 : string) (dtb_u_u280 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u281 : string) (dtb_u_u282 : string) (dtb_u_u283 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u284 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u285 : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) (dtb_u_u286 : bool) (dtb_u_u287 : string B_dData_dMaybe.t_Maybe) -> (let dtb_u_u288 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u280) in (let dtb_u_u289 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u283)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u284))) in (let dtb_u_u290 = ((B_dData_dList.v_append dtb_u_u283) dtb_u_u284) in (Obj.repr ((fun (dtb_u_u295 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u298 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u269) dtb_u_u280) dtb_u_u281) dtb_u_u282) dtb_u_u289) dtb_u_u295) in (let dtb_u_u300 = (match dtb_u_u298 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u302) -> (Base_dDiag.C_Check_ErrC (dtb_u_u302))
  | Base_dDiag.C_Check_OkC (dtb_u_u303) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports dtb_u_u288) dtb_u_u303) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u304; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u305 } -> (let dtb_u_u306 = (((Driver_dDt_dMaterialize.v_missingDepModules dtb_u_u288) dtb_u_u305) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u290)) in (let dtb_u_u307 = (if ((B_dData_dList.v_length dtb_u_u306) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt.Check") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u306))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u306) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = false; B_dData_dTuple.f_Tuple4_t4_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple4_t4_u2 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u285 })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u280)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u290) dtb_u_u305)) dtb_u_u304) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u308) -> (Base_dDiag.C_Check_ErrC (dtb_u_u308))
  | Base_dDiag.C_Check_OkC (dtb_u_u309) -> (let dtb_u_u310 = (((v_dtIncrementalCheckedCore { f_DtIncrInput_diCtx = dtb_u_u280; f_DtIncrInput_diResolved = dtb_u_u309; f_DtIncrInput_diDepIfaces = (((Driver_dDt_dMaterialize.v_materializedDeps dtb_u_u288) (Driver_dDt_dCore.v_resolvedParts dtb_u_u309)) dtb_u_u283); f_DtIncrInput_diCleanIfaces = (((Driver_dDt_dMaterialize.v_materializedOwn dtb_u_u288) (Driver_dDt_dCore.v_resolvedParts dtb_u_u309)) dtb_u_u284); f_DtIncrInput_diCache = dtb_u_u285 }) dtb_u_u286) dtb_u_u287) in (match dtb_u_u310 with
  | Base_dDiag.C_Check_OkC (dtb_u_u311) -> (match dtb_u_u311 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u312; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u313; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u314 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = true; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u312; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u313; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u314 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u315) -> (Base_dDiag.C_Check_ErrC (dtb_u_u315))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u300)))))))))

# 434 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckSourceIncrementalWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u288 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u289 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u290 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u298 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u289) _u_ueffTok) in (let dtb_u_u300 = (match dtb_u_u298 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u302) -> (Base_dDiag.C_Check_ErrC (dtb_u_u302))
  | Base_dDiag.C_Check_OkC (dtb_u_u303) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports dtb_u_u288) dtb_u_u303) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u304; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u305 } -> (let dtb_u_u306 = (((Driver_dDt_dMaterialize.v_missingDepModules dtb_u_u288) dtb_u_u305) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u290)) in (let dtb_u_u307 = (if ((B_dData_dList.v_length dtb_u_u306) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt.Check") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt.Check") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u306))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u306) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = false; B_dData_dTuple.f_Tuple4_t4_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple4_t4_u2 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple4_t4_u3 = cache })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u290) dtb_u_u305)) dtb_u_u304) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u308) -> (Base_dDiag.C_Check_ErrC (dtb_u_u308))
  | Base_dDiag.C_Check_OkC (dtb_u_u309) -> (let dtb_u_u310 = (((v_dtIncrementalCheckedCore { f_DtIncrInput_diCtx = ctx; f_DtIncrInput_diResolved = dtb_u_u309; f_DtIncrInput_diDepIfaces = (((Driver_dDt_dMaterialize.v_materializedDeps dtb_u_u288) (Driver_dDt_dCore.v_resolvedParts dtb_u_u309)) depIfaces); f_DtIncrInput_diCleanIfaces = (((Driver_dDt_dMaterialize.v_materializedOwn dtb_u_u288) (Driver_dDt_dCore.v_resolvedParts dtb_u_u309)) cleanIfaces); f_DtIncrInput_diCache = cache }) needPackage) unusedFile) in (match dtb_u_u310 with
  | Base_dDiag.C_Check_OkC (dtb_u_u311) -> (match dtb_u_u311 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u312; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u313; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u314 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = true; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u312; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u313; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u314 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u315) -> (Base_dDiag.C_Check_ErrC (dtb_u_u315))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u300))))))

# 423 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckSourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing))

# 423 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok))

# 430 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckEntrySourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label))))

# 430 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckEntrySourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label)))) _u_ueffTok))

# 466 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtElabSourceIncremental = (fun (dtb_u_u351 : string) (dtb_u_u352 : string) (dtb_u_u353 : string) (dtb_u_u358 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u359 : string) (dtb_u_u360 : string) (dtb_u_u361 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u362 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u363 : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u364 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u358) in (let dtb_u_u365 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u361)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u362))) in (let dtb_u_u366 = ((B_dData_dList.v_append dtb_u_u361) dtb_u_u362) in (Obj.repr ((fun (dtb_u_u371 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u374 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u351) dtb_u_u358) dtb_u_u359) dtb_u_u360) dtb_u_u365) dtb_u_u371) in (let dtb_u_u376 = (match dtb_u_u374 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u378) -> (Base_dDiag.C_Check_ErrC (dtb_u_u378))
  | Base_dDiag.C_Check_OkC (dtb_u_u379) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports dtb_u_u364) dtb_u_u379) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u380; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u381 } -> (let dtb_u_u382 = (((Driver_dDt_dMaterialize.v_missingDepModules dtb_u_u364) dtb_u_u381) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u366)) in (let dtb_u_u383 = (if ((B_dData_dList.v_length dtb_u_u382) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u382) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = false; B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dDriver.v_dtElabInfoEmpty; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u363 })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u358)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u366) dtb_u_u381)) dtb_u_u380) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u384) -> (Base_dDiag.C_Check_ErrC (dtb_u_u384))
  | Base_dDiag.C_Check_OkC (dtb_u_u385) -> (match (v_dtElabIncrementalCore { f_DtIncrInput_diCtx = dtb_u_u358; f_DtIncrInput_diResolved = dtb_u_u385; f_DtIncrInput_diDepIfaces = (((Driver_dDt_dMaterialize.v_materializedDeps dtb_u_u364) (Driver_dDt_dCore.v_resolvedParts dtb_u_u385)) dtb_u_u361); f_DtIncrInput_diCleanIfaces = (((Driver_dDt_dMaterialize.v_materializedOwn dtb_u_u364) (Driver_dDt_dCore.v_resolvedParts dtb_u_u385)) dtb_u_u362); f_DtIncrInput_diCache = dtb_u_u363 }) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u386) -> (Base_dDiag.C_Check_ErrC (dtb_u_u386))
  | Base_dDiag.C_Check_OkC (dtb_u_u387) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = true; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u387); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u387) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u376)))))))))

# 466 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtElabSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u364 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u365 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u366 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u374 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u365) _u_ueffTok) in (let dtb_u_u376 = (match dtb_u_u374 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u378) -> (Base_dDiag.C_Check_ErrC (dtb_u_u378))
  | Base_dDiag.C_Check_OkC (dtb_u_u379) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports dtb_u_u364) dtb_u_u379) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u380; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u381 } -> (let dtb_u_u382 = (((Driver_dDt_dMaterialize.v_missingDepModules dtb_u_u364) dtb_u_u381) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u366)) in (let dtb_u_u383 = (if ((B_dData_dList.v_length dtb_u_u382) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u382) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = false; B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dDriver.v_dtElabInfoEmpty; B_dData_dTuple.f_Tuple3_t3_u2 = cache })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u366) dtb_u_u381)) dtb_u_u380) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u384) -> (Base_dDiag.C_Check_ErrC (dtb_u_u384))
  | Base_dDiag.C_Check_OkC (dtb_u_u385) -> (match (v_dtElabIncrementalCore { f_DtIncrInput_diCtx = ctx; f_DtIncrInput_diResolved = dtb_u_u385; f_DtIncrInput_diDepIfaces = (((Driver_dDt_dMaterialize.v_materializedDeps dtb_u_u364) (Driver_dDt_dCore.v_resolvedParts dtb_u_u385)) depIfaces); f_DtIncrInput_diCleanIfaces = (((Driver_dDt_dMaterialize.v_materializedOwn dtb_u_u364) (Driver_dDt_dCore.v_resolvedParts dtb_u_u385)) cleanIfaces); f_DtIncrInput_diCache = cache }) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u386) -> (Base_dDiag.C_Check_ErrC (dtb_u_u386))
  | Base_dDiag.C_Check_OkC (dtb_u_u387) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = true; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u387); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u387) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u376))))))

# 494 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtGoalsSourceIncremental = (fun (dtb_u_u388 : string) (dtb_u_u389 : string) (dtb_u_u390 : string) (dtb_u_u395 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u396 : string) (dtb_u_u397 : string) (dtb_u_u398 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u399 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u400 : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u405 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u408 = ((((((((((v_dtElabSourceIncremental_u_udirect dtb_u_u388) dtb_u_u389) dtb_u_u390) dtb_u_u395) dtb_u_u396) dtb_u_u397) dtb_u_u398) dtb_u_u399) dtb_u_u400) dtb_u_u405) in (let dtb_u_u410 = (let dtb_u_u412 = dtb_u_u408 in (match dtb_u_u412 with
  | Base_dDiag.C_Check_OkC (dtb_u_u413) -> (match dtb_u_u413 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u414; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u415; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u416 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u414; B_dData_dTuple.f_Tuple3_t3_u1 = (dtb_u_u415).Elab_dDriver.f_DtElabInfo_dtElabGoals; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u416 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u417) -> (Base_dDiag.C_Check_ErrC (dtb_u_u417))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u410))))))

# 494 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtGoalsSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u408 = ((((((((((v_dtElabSourceIncremental_u_udirect nFs) nEnv) nProcess) ctx) label) source) depIfaces) cleanIfaces) cache) _u_ueffTok) in (let dtb_u_u410 = (let dtb_u_u412 = dtb_u_u408 in (match dtb_u_u412 with
  | Base_dDiag.C_Check_OkC (dtb_u_u413) -> (match dtb_u_u413 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u414; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u415; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u416 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u414; B_dData_dTuple.f_Tuple3_t3_u1 = (dtb_u_u415).Elab_dDriver.f_DtElabInfo_dtElabGoals; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u416 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u417) -> (Base_dDiag.C_Check_ErrC (dtb_u_u417))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u410)))

# 506 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckSourceChecked = (fun (dtb_u_u418 : string) (dtb_u_u419 : string) (dtb_u_u420 : string) (dtb_u_u425 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u426 : string) (dtb_u_u427 : string) -> (Obj.repr ((fun (dtb_u_u432 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u435 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u418) dtb_u_u425) dtb_u_u426) dtb_u_u427) dtb_u_u432) in (match dtb_u_u435 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u436) -> (let dtb_u_u438 = (Base_dDiag.C_Check_ErrC (dtb_u_u436)) in dtb_u_u438)
  | Base_dDiag.C_Check_OkC (dtb_u_u440) -> (let dtb_u_u448 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u432) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u425)) (let dtb_u_u450 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u425)) dtb_u_u440) in (Obj.repr ((fun (dtb_u_u451 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u450)))))) dtb_u_u432))
  | _ -> failwith "DT: impossible branch"
))))))

# 506 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckSourceChecked_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u435 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (match dtb_u_u435 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u436) -> (let dtb_u_u438 = (Base_dDiag.C_Check_ErrC (dtb_u_u436)) in dtb_u_u438)
  | Base_dDiag.C_Check_OkC (dtb_u_u440) -> (let dtb_u_u448 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (let dtb_u_u450 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u440) in (Obj.repr ((fun (dtb_u_u451 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u450)))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))

# 149 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckModuleFile = (fun (dtb_u_u452 : string) (dtb_u_u453 : string) (dtb_u_u454 : string) (dtb_u_u459 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u460 : string) -> (Obj.repr ((fun (dtb_u_u465 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u468 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u452) dtb_u_u460) dtb_u_u465) in (let dtb_u_u476 = (((((((v_dtCheckSourceChecked_u_udirect dtb_u_u452) dtb_u_u453) dtb_u_u454) dtb_u_u459) dtb_u_u460) dtb_u_u468) dtb_u_u465) in (let dtb_u_u478 = (match dtb_u_u476 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u480) -> (Base_dDiag.C_Check_ErrC (dtb_u_u480))
  | Base_dDiag.C_Check_OkC (dtb_u_u481) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u481)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u478)))))))

# 149 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckModuleFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (let dtb_u_u468 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u476 = (((((((v_dtCheckSourceChecked_u_udirect nFs) nEnv) nProcess) ctx) path) dtb_u_u468) _u_ueffTok) in (let dtb_u_u478 = (match dtb_u_u476 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u480) -> (Base_dDiag.C_Check_ErrC (dtb_u_u480))
  | Base_dDiag.C_Check_OkC (dtb_u_u481) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u481)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u478))))

# 544 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_addUnusedWarnsPair = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (let checked = (B_dData_dTuple_dOps.v_secondOf p) in (let prog = (checked).f_CheckedPackage_checkedProgram in (let warns = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) (((((Driver_dDt_dWarn.v_unusedWarns ctx) (checked).f_CheckedPackage_checkedModules) (Driver_dDt_dCore.v_instSymsOf prog)) (Elab_dTypes.v_dtProgDatas prog)) (Elab_dTypes.v_dtProgDefs prog))) in { B_dData_dTuple.f_Tuple2_t2_u0 = warns; B_dData_dTuple.f_Tuple2_t2_u1 = { checked with f_CheckedPackage_checkedWarnings = warns } }))))

# 517 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckTargetIncrementalParts = (fun (dtb_u_u487 : string) (dtb_u_u488 : string) (dtb_u_u489 : string) (dtb_u_u494 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u495 : Driver_dDt_dLoad.t_CheckTarget) (dtb_u_u496 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u497 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u502 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u505 = ((((((((Driver_dDt_dLoad.v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u487) dtb_u_u488) dtb_u_u489) dtb_u_u494) dtb_u_u495) dtb_u_u496) dtb_u_u497) dtb_u_u502) in (let dtb_u_u507 = (match dtb_u_u505 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u509) -> (Base_dDiag.C_Check_ErrC (dtb_u_u509))
  | Base_dDiag.C_Check_OkC (dtb_u_u510) -> (match (v_dtIncrementalChecked { f_DtIncrInput_diCtx = dtb_u_u494; f_DtIncrInput_diResolved = dtb_u_u510; f_DtIncrInput_diDepIfaces = (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u494)) (Driver_dDt_dCore.v_resolvedParts dtb_u_u510)) dtb_u_u496); f_DtIncrInput_diCleanIfaces = (((Driver_dDt_dMaterialize.v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u494)) (Driver_dDt_dCore.v_resolvedParts dtb_u_u510)) dtb_u_u497); f_DtIncrInput_diCache = B_dData_dMaybe.C_Maybe_Nothing }) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u511) -> (Base_dDiag.C_Check_ErrC (dtb_u_u511))
  | Base_dDiag.C_Check_OkC (dtb_u_u512) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair dtb_u_u494) { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u512).f_CheckedPackage_checkedWarnings; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u512 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u507))))))

# 517 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckTargetIncrementalParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt_dLoad.t_CheckTarget) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u505 = ((((((((Driver_dDt_dLoad.v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) target) depIfaces) cleanIfaces) _u_ueffTok) in (let dtb_u_u507 = (match dtb_u_u505 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u509) -> (Base_dDiag.C_Check_ErrC (dtb_u_u509))
  | Base_dDiag.C_Check_OkC (dtb_u_u510) -> (match (v_dtIncrementalChecked { f_DtIncrInput_diCtx = ctx; f_DtIncrInput_diResolved = dtb_u_u510; f_DtIncrInput_diDepIfaces = (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Driver_dDt_dCore.v_resolvedParts dtb_u_u510)) depIfaces); f_DtIncrInput_diCleanIfaces = (((Driver_dDt_dMaterialize.v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Driver_dDt_dCore.v_resolvedParts dtb_u_u510)) cleanIfaces); f_DtIncrInput_diCache = B_dData_dMaybe.C_Maybe_Nothing }) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u511) -> (Base_dDiag.C_Check_ErrC (dtb_u_u511))
  | Base_dDiag.C_Check_OkC (dtb_u_u512) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u512).f_CheckedPackage_checkedWarnings; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u512 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u507)))

# 530 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckTargetWithIfacesParts = (fun (dtb_u_u513 : string) (dtb_u_u514 : string) (dtb_u_u515 : string) (dtb_u_u520 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u521 : Driver_dDt_dLoad.t_CheckTarget) (dtb_u_u522 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u527 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u530 = (((((((Driver_dDt_dLoad.v_dtLoadTargetPartsWithIfaces_u_udirect dtb_u_u513) dtb_u_u514) dtb_u_u515) dtb_u_u520) dtb_u_u521) dtb_u_u522) dtb_u_u527) in (let dtb_u_u532 = (match dtb_u_u530 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u534) -> (Base_dDiag.C_Check_ErrC (dtb_u_u534))
  | Base_dDiag.C_Check_OkC (dtb_u_u535) -> (let dtb_u_u536 = (Driver_dDt_dElabStart.v_depProgramsOf (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u520)) (Driver_dDt_dCore.v_resolvedParts dtb_u_u535)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u522))) in ((Base_dCommon.v_bind ((((v_dtCheckOursParts dtb_u_u520) dtb_u_u535) dtb_u_u536) dtb_u_u522)) (fun (dtb_u_u537 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair dtb_u_u520) dtb_u_u537))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u532))))))

# 530 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckTargetWithIfacesParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt_dLoad.t_CheckTarget) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u530 = (((((((Driver_dDt_dLoad.v_dtLoadTargetPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) target) ifaces) _u_ueffTok) in (let dtb_u_u532 = (match dtb_u_u530 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u534) -> (Base_dDiag.C_Check_ErrC (dtb_u_u534))
  | Base_dDiag.C_Check_OkC (dtb_u_u535) -> (let dtb_u_u536 = (Driver_dDt_dElabStart.v_depProgramsOf (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Driver_dDt_dCore.v_resolvedParts dtb_u_u535)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in ((Base_dCommon.v_bind ((((v_dtCheckOursParts ctx) dtb_u_u535) dtb_u_u536) ifaces)) (fun (dtb_u_u537 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) dtb_u_u537))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u532)))

# 555 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_addUnusedWarns = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check) -> ((Base_dCommon.v_bind r) (fun (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) p))))))

# 72 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckTargetParts = (fun (dtb_u_u541 : string) (dtb_u_u542 : string) (dtb_u_u543 : string) (dtb_u_u548 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u549 : Driver_dDt_dLoad.t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u554 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u557 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u548)) (((((Driver_dDt_dLoad.v_dtLoadParts dtb_u_u541) dtb_u_u542) dtb_u_u543) dtb_u_u548) dtb_u_u549)) dtb_u_u554) in (let dtb_u_u559 = ((v_addUnusedWarns dtb_u_u548) dtb_u_u557) in dtb_u_u559))))))

# 72 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckTargetParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt_dLoad.t_CheckTarget) _u_ueffTok -> (let dtb_u_u557 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (((((Driver_dDt_dLoad.v_dtLoadParts nFs) nEnv) nProcess) ctx) target)) _u_ueffTok) in (let dtb_u_u559 = ((v_addUnusedWarns ctx) dtb_u_u557) in dtb_u_u559)))

# 562 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckRecovering = (fun (dtb_u_u561 : string) (dtb_u_u562 : string) (dtb_u_u563 : string) (dtb_u_u568 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u569 : string) -> (Obj.repr ((fun (dtb_u_u574 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u577 = ((((((Driver_dDt_dLoad.v_dtLoad_u_udirect dtb_u_u561) dtb_u_u562) dtb_u_u563) dtb_u_u568) dtb_u_u569) dtb_u_u574) in (let dtb_u_u579 = (match dtb_u_u577 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u581) -> (Base_dDiag.C_Check_ErrC (dtb_u_u581))
  | Base_dDiag.C_Check_OkC (dtb_u_u582) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u582))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u579))))))

# 562 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u577 = ((((((Driver_dDt_dLoad.v_dtLoad_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u579 = (match dtb_u_u577 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u581) -> (Base_dDiag.C_Check_ErrC (dtb_u_u581))
  | Base_dDiag.C_Check_OkC (dtb_u_u582) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u582))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u579)))

# 573 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckLibraryRecovering = (fun (dtb_u_u583 : string) (dtb_u_u584 : string) (dtb_u_u585 : string) (dtb_u_u590 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u591 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u596 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u599 = ((((((Driver_dDt_dLoad.v_dtLoadParts_u_udirect dtb_u_u583) dtb_u_u584) dtb_u_u585) dtb_u_u590) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (dtb_u_u591))) dtb_u_u596) in (let dtb_u_u601 = (match dtb_u_u599 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u603) -> (Base_dDiag.C_Check_ErrC (dtb_u_u603))
  | Base_dDiag.C_Check_OkC (dtb_u_u604) -> (Elab_dDriver.v_elabProgramErrors (Driver_dDt_dCore.v_dtProjectDecls (Driver_dDt_dCore.v_resolvedParts dtb_u_u604)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u601))))))

# 573 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dtCheckLibraryRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u599 = ((((((Driver_dDt_dLoad.v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (names))) _u_ueffTok) in (let dtb_u_u601 = (match dtb_u_u599 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u603) -> (Base_dDiag.C_Check_ErrC (dtb_u_u603))
  | Base_dDiag.C_Check_OkC (dtb_u_u604) -> (Elab_dDriver.v_elabProgramErrors (Driver_dDt_dCore.v_dtProjectDecls (Driver_dDt_dCore.v_resolvedParts dtb_u_u604)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u601)))

# 39 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_checkedProgram = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__117; f_CheckedPackage_checkedModules = dtb__118; f_CheckedPackage_checkedEntryDecls = dtb__119; f_CheckedPackage_checkedInherited = dtb__120; f_CheckedPackage_checkedWarnings = dtb__121 } -> dtb__117
  | _ -> failwith "DT: impossible branch"
))

# 40 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_checkedModules = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__122; f_CheckedPackage_checkedModules = dtb__123; f_CheckedPackage_checkedEntryDecls = dtb__124; f_CheckedPackage_checkedInherited = dtb__125; f_CheckedPackage_checkedWarnings = dtb__126 } -> dtb__123
  | _ -> failwith "DT: impossible branch"
))

# 41 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_checkedEntryDecls = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__127; f_CheckedPackage_checkedModules = dtb__128; f_CheckedPackage_checkedEntryDecls = dtb__129; f_CheckedPackage_checkedInherited = dtb__130; f_CheckedPackage_checkedWarnings = dtb__131 } -> dtb__129
  | _ -> failwith "DT: impossible branch"
))

# 44 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_checkedInherited = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__132; f_CheckedPackage_checkedModules = dtb__133; f_CheckedPackage_checkedEntryDecls = dtb__134; f_CheckedPackage_checkedInherited = dtb__135; f_CheckedPackage_checkedWarnings = dtb__136 } -> dtb__135
  | _ -> failwith "DT: impossible branch"
))

# 46 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_checkedWarnings = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__137; f_CheckedPackage_checkedModules = dtb__138; f_CheckedPackage_checkedEntryDecls = dtb__139; f_CheckedPackage_checkedInherited = dtb__140; f_CheckedPackage_checkedWarnings = dtb__141 } -> dtb__141
  | _ -> failwith "DT: impossible branch"
))

# 254 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_diCtx = (fun (p : t_DtIncrInput) -> (match p with
  | { f_DtIncrInput_diCtx = dtb__142; f_DtIncrInput_diResolved = dtb__143; f_DtIncrInput_diDepIfaces = dtb__144; f_DtIncrInput_diCleanIfaces = dtb__145; f_DtIncrInput_diCache = dtb__146 } -> dtb__142
  | _ -> failwith "DT: impossible branch"
))

# 255 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_diResolved = (fun (p : t_DtIncrInput) -> (match p with
  | { f_DtIncrInput_diCtx = dtb__147; f_DtIncrInput_diResolved = dtb__148; f_DtIncrInput_diDepIfaces = dtb__149; f_DtIncrInput_diCleanIfaces = dtb__150; f_DtIncrInput_diCache = dtb__151 } -> dtb__148
  | _ -> failwith "DT: impossible branch"
))

# 256 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_diDepIfaces = (fun (p : t_DtIncrInput) -> (match p with
  | { f_DtIncrInput_diCtx = dtb__152; f_DtIncrInput_diResolved = dtb__153; f_DtIncrInput_diDepIfaces = dtb__154; f_DtIncrInput_diCleanIfaces = dtb__155; f_DtIncrInput_diCache = dtb__156 } -> dtb__154
  | _ -> failwith "DT: impossible branch"
))

# 257 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_diCleanIfaces = (fun (p : t_DtIncrInput) -> (match p with
  | { f_DtIncrInput_diCtx = dtb__157; f_DtIncrInput_diResolved = dtb__158; f_DtIncrInput_diDepIfaces = dtb__159; f_DtIncrInput_diCleanIfaces = dtb__160; f_DtIncrInput_diCache = dtb__161 } -> dtb__160
  | _ -> failwith "DT: impossible branch"
))

# 258 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_diCache = (fun (p : t_DtIncrInput) -> (match p with
  | { f_DtIncrInput_diCtx = dtb__162; f_DtIncrInput_diResolved = dtb__163; f_DtIncrInput_diDepIfaces = dtb__164; f_DtIncrInput_diCleanIfaces = dtb__165; f_DtIncrInput_diCache = dtb__166 } -> dtb__166
  | _ -> failwith "DT: impossible branch"
))

# 277 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dsStartEc = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__167; f_DtIncrSetup_dsStartGlobals = dtb__168; f_DtIncrSetup_dsTermRecords = dtb__169; f_DtIncrSetup_dsPrepared = dtb__170; f_DtIncrSetup_dsDecls = dtb__171; f_DtIncrSetup_dsWarns = dtb__172; f_DtIncrSetup_dsDepCps = dtb__173; f_DtIncrSetup_dsCleanCps = dtb__174; f_DtIncrSetup_dsNext = dtb__175 } -> dtb__167
  | _ -> failwith "DT: impossible branch"
))

# 278 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dsStartGlobals = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__176; f_DtIncrSetup_dsStartGlobals = dtb__177; f_DtIncrSetup_dsTermRecords = dtb__178; f_DtIncrSetup_dsPrepared = dtb__179; f_DtIncrSetup_dsDecls = dtb__180; f_DtIncrSetup_dsWarns = dtb__181; f_DtIncrSetup_dsDepCps = dtb__182; f_DtIncrSetup_dsCleanCps = dtb__183; f_DtIncrSetup_dsNext = dtb__184 } -> dtb__177
  | _ -> failwith "DT: impossible branch"
))

# 279 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dsTermRecords = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__185; f_DtIncrSetup_dsStartGlobals = dtb__186; f_DtIncrSetup_dsTermRecords = dtb__187; f_DtIncrSetup_dsPrepared = dtb__188; f_DtIncrSetup_dsDecls = dtb__189; f_DtIncrSetup_dsWarns = dtb__190; f_DtIncrSetup_dsDepCps = dtb__191; f_DtIncrSetup_dsCleanCps = dtb__192; f_DtIncrSetup_dsNext = dtb__193 } -> dtb__187
  | _ -> failwith "DT: impossible branch"
))

# 280 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dsPrepared = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__194; f_DtIncrSetup_dsStartGlobals = dtb__195; f_DtIncrSetup_dsTermRecords = dtb__196; f_DtIncrSetup_dsPrepared = dtb__197; f_DtIncrSetup_dsDecls = dtb__198; f_DtIncrSetup_dsWarns = dtb__199; f_DtIncrSetup_dsDepCps = dtb__200; f_DtIncrSetup_dsCleanCps = dtb__201; f_DtIncrSetup_dsNext = dtb__202 } -> dtb__197
  | _ -> failwith "DT: impossible branch"
))

# 281 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dsDecls = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__203; f_DtIncrSetup_dsStartGlobals = dtb__204; f_DtIncrSetup_dsTermRecords = dtb__205; f_DtIncrSetup_dsPrepared = dtb__206; f_DtIncrSetup_dsDecls = dtb__207; f_DtIncrSetup_dsWarns = dtb__208; f_DtIncrSetup_dsDepCps = dtb__209; f_DtIncrSetup_dsCleanCps = dtb__210; f_DtIncrSetup_dsNext = dtb__211 } -> dtb__207
  | _ -> failwith "DT: impossible branch"
))

# 282 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dsWarns = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__212; f_DtIncrSetup_dsStartGlobals = dtb__213; f_DtIncrSetup_dsTermRecords = dtb__214; f_DtIncrSetup_dsPrepared = dtb__215; f_DtIncrSetup_dsDecls = dtb__216; f_DtIncrSetup_dsWarns = dtb__217; f_DtIncrSetup_dsDepCps = dtb__218; f_DtIncrSetup_dsCleanCps = dtb__219; f_DtIncrSetup_dsNext = dtb__220 } -> dtb__217
  | _ -> failwith "DT: impossible branch"
))

# 283 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dsDepCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__221; f_DtIncrSetup_dsStartGlobals = dtb__222; f_DtIncrSetup_dsTermRecords = dtb__223; f_DtIncrSetup_dsPrepared = dtb__224; f_DtIncrSetup_dsDecls = dtb__225; f_DtIncrSetup_dsWarns = dtb__226; f_DtIncrSetup_dsDepCps = dtb__227; f_DtIncrSetup_dsCleanCps = dtb__228; f_DtIncrSetup_dsNext = dtb__229 } -> dtb__227
  | _ -> failwith "DT: impossible branch"
))

# 284 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dsCleanCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__230; f_DtIncrSetup_dsStartGlobals = dtb__231; f_DtIncrSetup_dsTermRecords = dtb__232; f_DtIncrSetup_dsPrepared = dtb__233; f_DtIncrSetup_dsDecls = dtb__234; f_DtIncrSetup_dsWarns = dtb__235; f_DtIncrSetup_dsDepCps = dtb__236; f_DtIncrSetup_dsCleanCps = dtb__237; f_DtIncrSetup_dsNext = dtb__238 } -> dtb__237
  | _ -> failwith "DT: impossible branch"
))

# 285 "Vuna/Compiler/Driver/Dt/Check.vuna"
let v_dsNext = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__239; f_DtIncrSetup_dsStartGlobals = dtb__240; f_DtIncrSetup_dsTermRecords = dtb__241; f_DtIncrSetup_dsPrepared = dtb__242; f_DtIncrSetup_dsDecls = dtb__243; f_DtIncrSetup_dsWarns = dtb__244; f_DtIncrSetup_dsDepCps = dtb__245; f_DtIncrSetup_dsCleanCps = dtb__246; f_DtIncrSetup_dsNext = dtb__247 } -> dtb__247
  | _ -> failwith "DT: impossible branch"
))

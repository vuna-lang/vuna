open Vuna_runtime
# 48 "Vuna/Compiler/Driver/Dt/Repl.vuna"
let v_replProgramFull = (fun (dtb_u_u1 : string) (dtb_u_u2 : string) (dtb_u_u3 : string) (dtb_u_u8 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u9 : string) (dtb_u_u10 : string) -> (Obj.repr ((fun (dtb_u_u15 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u18 = (((((Loader_dLoad.v_loadProjectSource_u_udirect dtb_u_u1) dtb_u_u8) "<repl>") (String.concat "" [dtb_u_u9; "\n"; Driver_dDt_dUtil.v_replExprName; " = "; dtb_u_u10; "\n"])) dtb_u_u15) in (let dtb_u_u20 = (match dtb_u_u18 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u22) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u22))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u23) -> (match ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u8)) dtb_u_u23) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u24) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u24))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u25) -> (match (Driver_dDt_dUtil.v_splitReplExpr ((Driver_dDt_dSeal.v_sealOpaqueDecls (Driver_dDt_dUtil.v_resolvedModules dtb_u_u25)) (Driver_dDt_dUtil.v_resolvedDecls dtb_u_u25))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u26) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u26))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u27) -> (match (Elab_dDriver.v_elabProgramFull (B_dData_dTuple_dOps.v_firstOf dtb_u_u27)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u28) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u28))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u29) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u29; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u27) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u20))))))

# 48 "Vuna/Compiler/Driver/Dt/Repl.vuna"
let v_replProgramFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u18 = (((((Loader_dLoad.v_loadProjectSource_u_udirect nFs) ctx) "<repl>") (String.concat "" [program; "\n"; Driver_dDt_dUtil.v_replExprName; " = "; exprSource; "\n"])) _u_ueffTok) in (let dtb_u_u20 = (match dtb_u_u18 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u22) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u22))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u23) -> (match ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u23) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u24) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u24))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u25) -> (match (Driver_dDt_dUtil.v_splitReplExpr ((Driver_dDt_dSeal.v_sealOpaqueDecls (Driver_dDt_dUtil.v_resolvedModules dtb_u_u25)) (Driver_dDt_dUtil.v_resolvedDecls dtb_u_u25))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u26) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u26))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u27) -> (match (Elab_dDriver.v_elabProgramFull (B_dData_dTuple_dOps.v_firstOf dtb_u_u27)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u28) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u28))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u29) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u29; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u27) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u20)))

# 68 "Vuna/Compiler/Driver/Dt/Repl.vuna"
let v_replCheckPartsAux = (fun (start : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (pkgName : string) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) -> (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let oursOnly = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let ownDecls = ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) oursOnly) in (let sourceDecls = ((B_dData_dList.v_append ownDecls) (B_dData_dTuple_dOps.v_firstOf parts)) in (let key = (((Driver_dDt_dSessionCache.v_dtAuxKey pkgName) ifaces) B_dData_dList.C_List_Nil) in (let cacheable = ((B_dData_dList.v_length ifaces) > 0) in (let cachedDecls = (if cacheable then ((Driver_dDt_dSessionCache.v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let prepared = (match cachedDecls with
  | B_dData_dMaybe.C_Maybe_Just (dtb__10) -> (Base_dDiagnostic.C_Check_OkC ((dtb__10).Driver_dDt_dSessionCache.f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces)))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (Driver_dDt_dUtil.v_splitReplExpr sourceDecls)) (fun (p : (Frontend_dAst.t_Decl B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind (((((Driver_dDt_dUtil.v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf start)) (B_dData_dTuple_dOps.v_secondOf start)) termRecords) preparedAux) (B_dData_dTuple_dOps.v_firstOf p))) (fun (prog : Elab_dTypes.t_DtProgram) -> (let depDatas = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps) in (let depDefs = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps) in (let depGlobals = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) deps) in (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append depDatas) (Elab_dTypes.v_dtProgDatas prog)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append depDefs) (Elab_dTypes.v_dtProgDefs prog)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append depGlobals) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = assembled; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) }; B_dData_dTuple.f_Tuple2_t2_u1 = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ Driver_dDt_dSessionCache.f_AuxCache_auxCacheKey = key; Driver_dDt_dSessionCache.f_AuxCache_auxCacheDecls = preparedAux; Driver_dDt_dSessionCache.f_AuxCache_auxCacheStart = { B_dData_dTuple.f_Tuple2_t2_u0 = Elab_dTypes.v_ecEmpty; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }; Driver_dDt_dSessionCache.f_AuxCache_auxCacheDepCps = B_dData_dList.C_List_Nil; Driver_dDt_dSessionCache.f_AuxCache_auxCacheCleanCps = B_dData_dList.C_List_Nil })) else B_dData_dMaybe.C_Maybe_Nothing) }))))))))))))))))))))))

# 112 "Vuna/Compiler/Driver/Dt/Repl.vuna"
let v_replProgramWithIfacesAux = (fun (dtb_u_u54 : string) (dtb_u_u55 : string) (dtb_u_u56 : string) (dtb_u_u57 : string) (dtb_u_u58 : string) (dtb_u_u65 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u66 : string) (dtb_u_u67 : string) (dtb_u_u68 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u69 : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u70 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt.Repl") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt.Repl") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u68)))) else 0) in (let dtb_u_u71 = (String.concat "" [dtb_u_u66; "\n"; Driver_dDt_dUtil.v_replExprName; " = "; dtb_u_u67; "\n"]) in (Obj.repr ((fun (dtb_u_u76 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u79 = ((((((Loader_dLoad.v_loadProjectSourceWithPreloaded_u_udirect dtb_u_u54) dtb_u_u65) "<repl>") dtb_u_u71) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u68)) dtb_u_u76) in (match dtb_u_u79 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u80) -> (let dtb_u_u82 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u80)) in dtb_u_u82)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u84) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u65)) dtb_u_u84) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u85; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u86 } -> (let dtb_u_u87 = (((Driver_dDt_dMaterialize.v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u65)) dtb_u_u86) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u68)) in (let dtb_u_u88 = (if ((B_dData_dList.v_length dtb_u_u87) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt.Repl") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt.Repl") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u87))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u87) = 0) then (let dtb_u_u90 = (match (((Loader_dLoad.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u65)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u68) dtb_u_u86)) dtb_u_u85) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u92) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u92))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u93) -> (let dtb_u_u94 = (Driver_dDt_dElabStart.v_depProgramsOf (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u65)) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u93)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u68))) in ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u94)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u65)) dtb_u_u94) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u93)) dtb_u_u68) dtb_u_u69))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u90) else (let dtb_u_u102 = (((((((v_replProgramFull_u_udirect dtb_u_u54) dtb_u_u55) dtb_u_u56) dtb_u_u65) dtb_u_u66) dtb_u_u67) dtb_u_u76) in (let dtb_u_u104 = (match dtb_u_u102 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u106) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u106))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u107) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u107; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u69 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u104)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))

# 112 "Vuna/Compiler/Driver/Dt/Repl.vuna"
let v_replProgramWithIfacesAux_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u70 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt.Repl") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt.Repl") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u71 = (String.concat "" [program; "\n"; Driver_dDt_dUtil.v_replExprName; " = "; exprSource; "\n"]) in (let dtb_u_u79 = ((((((Loader_dLoad.v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) "<repl>") dtb_u_u71) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u79 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u80) -> (let dtb_u_u82 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u80)) in dtb_u_u82)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u84) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u84) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u85; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u86 } -> (let dtb_u_u87 = (((Driver_dDt_dMaterialize.v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u86) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ifaces)) in (let dtb_u_u88 = (if ((B_dData_dList.v_length dtb_u_u87) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt.Repl") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt.Repl") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u87))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u87) = 0) then (let dtb_u_u90 = (match (((Loader_dLoad.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((Driver_dDt_dMaterialize.v_preloadKeepOf ifaces) dtb_u_u86)) dtb_u_u85) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u92) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u92))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u93) -> (let dtb_u_u94 = (Driver_dDt_dElabStart.v_depProgramsOf (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u93)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u94)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u94) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u93)) ifaces) cache))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u90) else (let dtb_u_u102 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u104 = (match dtb_u_u102 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u106) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u106))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u107) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u107; B_dData_dTuple.f_Tuple2_t2_u1 = cache }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u104)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 101 "Vuna/Compiler/Driver/Dt/Repl.vuna"
let v_replProgramWithIfaces = (fun (dtb_u_u108 : string) (dtb_u_u109 : string) (dtb_u_u110 : string) (dtb_u_u111 : string) (dtb_u_u112 : string) (dtb_u_u119 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u120 : string) (dtb_u_u121 : string) (dtb_u_u122 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u127 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u130 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u108) dtb_u_u109) dtb_u_u110) dtb_u_u111) dtb_u_u112) dtb_u_u119) dtb_u_u120) dtb_u_u121) dtb_u_u122) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u127) in (let dtb_u_u132 = (match dtb_u_u130 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u134) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u134))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u135) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u135)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u132))))))

# 101 "Vuna/Compiler/Driver/Dt/Repl.vuna"
let v_replProgramWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u130 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok) in (let dtb_u_u132 = (match dtb_u_u130 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u134) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u134))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u135) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u135)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u132)))

# 203 "Vuna/Compiler/Driver/Dt/Repl.vuna"
let rec v_allocMetas = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Elab_dTypes.t_Ec) (mc2 : int B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__27, dtb__28) -> (match ((Elab_dTypes.v_newMeta mc0) mc1) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__29; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__30 } -> (match (((v_allocMetas mc0) dtb__30) dtb__28) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__31; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__32 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__29, dtb__31)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__32 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 190 "Vuna/Compiler/Driver/Dt/Repl.vuna"
let rec v_allocTelescopes = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Elab_dTypes.t_Ec) (mc2 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__33, dtb__34) -> (match dtb__33 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__35; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__36 } -> (match (((v_allocMetas mc0) mc1) ((B_dData_dList.v_range 0) dtb__36)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__37; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__38 } -> (match (((v_allocMetas mc0) dtb__38) ((B_dData_dList.v_range 0) 1)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__39; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__40 } -> (let nd_uscrut18 = dtb__39 in (match nd_uscrut18 with
  | B_dData_dList.C_List__x58__x58_ (dtb__41, dtb__42) -> (match dtb__42 with
  | B_dData_dList.C_List_Nil -> (match (((v_allocTelescopes mc0) dtb__40) dtb__34) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__43; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__44 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__35; B_dData_dTuple.f_Tuple2_t2_u1 = ((Driver_dDt_dAutoSig.v_buildPi dtb__37) dtb__41) }, dtb__43)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__44 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__40 }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__40 }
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

# 221 "Vuna/Compiler/Driver/Dt/Repl.vuna"
let rec v_findDtDef = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__45, dtb__46) -> (if ((Elab_dTypes.v_dtDefName dtb__45) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__45)) else ((v_findDtDef mc0) dtb__46))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 211 "Vuna/Compiler/Driver/Dt/Repl.vuna"
let rec v_inferEachType = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Elab_dTypes.t_DtProgram) (mc2 : Elab_dTypes.t_Ec) (mc3 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__47, dtb__48) -> (match ((v_findDtDef dtb__47) (Elab_dTypes.v_dtProgDefs mc1)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_err ("\232\135\170\229\138\168\231\173\190\229\144\141\239\188\154\231\178\190\229\140\150\231\187\147\230\158\156\233\135\140\230\137\190\228\184\141\229\136\176\229\174\154\228\185\137 " ^ dtb__47))
  | B_dData_dMaybe.C_Maybe_Just (dtb__49) -> ((Base_dCommon.v_bind ((Driver_dDt_dAutoSig.v_generalizeSignature (((Elab_dMeta.v_zonkTerm mc2) 0) (Elab_dTypes.v_dtDefType dtb__49))) mc3)) (fun (sigText : string) -> ((Base_dCommon.v_bind ((((v_inferEachType dtb__48) mc1) mc2) mc3)) (fun (more : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__47; B_dData_dTuple.f_Tuple2_t2_u1 = sigText }, more))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 226 "Vuna/Compiler/Driver/Dt/Repl.vuna"
let v_loadReplDecls = (fun (dtb_u_u174 : string) (dtb_u_u175 : string) (dtb_u_u176 : string) (dtb_u_u181 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u182 : string) -> (Obj.repr ((fun (dtb_u_u187 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u190 = (((((Loader_dLoad.v_loadProjectSource_u_udirect dtb_u_u174) dtb_u_u181) "<repl>") dtb_u_u182) dtb_u_u187) in (let dtb_u_u192 = (match dtb_u_u190 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u194) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u194))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u195) -> (match ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u181)) dtb_u_u195) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u196) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u196))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u197) -> (Base_dDiagnostic.C_Check_OkC ((Driver_dDt_dUtil.v_dtProjectDecls (Driver_dDt_dUtil.v_resolvedParts dtb_u_u197))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u192))))))

# 226 "Vuna/Compiler/Driver/Dt/Repl.vuna"
let v_loadReplDecls_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (source : string) _u_ueffTok -> (let dtb_u_u190 = (((((Loader_dLoad.v_loadProjectSource_u_udirect nFs) ctx) "<repl>") source) _u_ueffTok) in (let dtb_u_u192 = (match dtb_u_u190 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u194) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u194))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u195) -> (match ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u195) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u196) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u196))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u197) -> (Base_dDiagnostic.C_Check_OkC ((Driver_dDt_dUtil.v_dtProjectDecls (Driver_dDt_dUtil.v_resolvedParts dtb_u_u197))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u192)))

# 157 "Vuna/Compiler/Driver/Dt/Repl.vuna"
let v_dtInferDefTypes = (fun (dtb_u_u198 : string) (dtb_u_u199 : string) (dtb_u_u200 : string) (dtb_u_u205 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u206 : string) (dtb_u_u207 : string B_dData_dList.t_List) (dtb_u_u208 : string) -> (if ((B_dData_dList.v_length dtb_u_u207) = 0) then (let dtb_u_u210 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u211 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u210)))) else (let dtb_u_u212 = ((Frontend_dParser.v_parseSource "<repl>") dtb_u_u208) in (match dtb_u_u212 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u213) -> (match dtb_u_u213 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u214; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u215; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u216; Frontend_dAst.f_SourceFile_sourceFileMacros = dtb_u_u217; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u218; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u219; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u220; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u221 } -> (match dtb_u_u214 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u222) -> (let dtb_u_u224 = (Base_dDiagnostic.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\228\184\141\230\148\175\230\140\129\230\168\161\229\157\151\230\150\135\228\187\182") in (Obj.repr ((fun (dtb_u_u225 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u224))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Driver_dDt_dAutoSig.v_aritiesOf dtb_u_u207) dtb_u_u218) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u226) -> (let dtb_u_u228 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u226)) in (Obj.repr ((fun (dtb_u_u229 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u228))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u230) -> (match (((v_allocTelescopes Elab_dTypes.v_emptyCtx) Elab_dTypes.v_ecEmpty) dtb_u_u230) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u231; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u232 } -> (let dtb_u_u233 = ((B_dData_dList.v_append dtb_u_u231) Elab_dPrelude.v_preludeGlobals) in (Obj.repr ((fun (dtb_u_u238 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u241 = ((((((v_loadReplDecls_u_udirect dtb_u_u198) dtb_u_u199) dtb_u_u200) dtb_u_u205) (String.concat "" [dtb_u_u206; "\n"; dtb_u_u208; "\n"])) dtb_u_u238) in (let dtb_u_u243 = (match dtb_u_u241 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u245) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u245))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u246) -> (match (((Elab_dDriver.v_elabProgramFullWith dtb_u_u232) dtb_u_u233) dtb_u_u246) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u247) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u247))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u248) -> (let dtb_u_u249 = (Frontend_dAst.v_topNames dtb_u_u246) in (match (Elab_dDriver.v_ecOfProgram dtb_u_u248) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u250; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u251 } -> ((((v_inferEachType dtb_u_u207) dtb_u_u248) dtb_u_u250) dtb_u_u249)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u243))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u252) -> (let dtb_u_u254 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u252)) in (Obj.repr ((fun (dtb_u_u255 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u254))))
  | _ -> failwith "DT: impossible branch"
))))

# 157 "Vuna/Compiler/Driver/Dt/Repl.vuna"
let v_dtInferDefTypes_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (targets : string B_dData_dList.t_List) (defSource : string) _u_ueffTok -> (if ((B_dData_dList.v_length targets) = 0) then (let dtb_u_u210 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u210) else (let dtb_u_u212 = ((Frontend_dParser.v_parseSource "<repl>") defSource) in (match dtb_u_u212 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u213) -> (match dtb_u_u213 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u214; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u215; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u216; Frontend_dAst.f_SourceFile_sourceFileMacros = dtb_u_u217; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u218; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u219; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u220; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u221 } -> (match dtb_u_u214 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u222) -> (let dtb_u_u224 = (Base_dDiagnostic.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\228\184\141\230\148\175\230\140\129\230\168\161\229\157\151\230\150\135\228\187\182") in dtb_u_u224)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Driver_dDt_dAutoSig.v_aritiesOf targets) dtb_u_u218) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u226) -> (let dtb_u_u228 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u226)) in dtb_u_u228)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u230) -> (match (((v_allocTelescopes Elab_dTypes.v_emptyCtx) Elab_dTypes.v_ecEmpty) dtb_u_u230) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u231; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u232 } -> (let dtb_u_u233 = ((B_dData_dList.v_append dtb_u_u231) Elab_dPrelude.v_preludeGlobals) in (let dtb_u_u241 = ((((((v_loadReplDecls_u_udirect nFs) nEnv) nProcess) ctx) (String.concat "" [program; "\n"; defSource; "\n"])) _u_ueffTok) in (let dtb_u_u243 = (match dtb_u_u241 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u245) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u245))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u246) -> (match (((Elab_dDriver.v_elabProgramFullWith dtb_u_u232) dtb_u_u233) dtb_u_u246) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u247) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u247))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u248) -> (let dtb_u_u249 = (Frontend_dAst.v_topNames dtb_u_u246) in (match (Elab_dDriver.v_ecOfProgram dtb_u_u248) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u250; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u251 } -> ((((v_inferEachType targets) dtb_u_u248) dtb_u_u250) dtb_u_u249)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u243)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u252) -> (let dtb_u_u254 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u252)) in dtb_u_u254)
  | _ -> failwith "DT: impossible branch"
))))

# 240 "Vuna/Compiler/Driver/Dt/Repl.vuna"
let v_dtBindingTypes = (fun (dtb_u_u256 : string) (dtb_u_u257 : string) (dtb_u_u258 : string) (dtb_u_u263 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u264 : string) -> (Obj.repr ((fun (dtb_u_u269 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u272 = ((((((v_loadReplDecls_u_udirect dtb_u_u256) dtb_u_u257) dtb_u_u258) dtb_u_u263) dtb_u_u264) dtb_u_u269) in (let dtb_u_u274 = (match dtb_u_u272 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u276) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u276))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u277) -> (match (Elab_dDriver.v_elabProgramFull dtb_u_u277) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u278) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u278))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u279) -> (match (Elab_dDriver.v_ecOfProgram dtb_u_u279) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u280; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u281 } -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_map (fun (dtb_u_u282 : Elab_dTypes.t_DtDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName dtb_u_u282); B_dData_dTuple.f_Tuple2_t2_u1 = (Core_dTerm.v_showTypeSig (((Elab_dMeta.v_zonkTerm dtb_u_u280) 0) (Elab_dTypes.v_dtDefType dtb_u_u282))) })) (Elab_dTypes.v_dtProgDefs dtb_u_u279))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u274))))))

# 240 "Vuna/Compiler/Driver/Dt/Repl.vuna"
let v_dtBindingTypes_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) _u_ueffTok -> (let dtb_u_u272 = ((((((v_loadReplDecls_u_udirect nFs) nEnv) nProcess) ctx) program) _u_ueffTok) in (let dtb_u_u274 = (match dtb_u_u272 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u276) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u276))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u277) -> (match (Elab_dDriver.v_elabProgramFull dtb_u_u277) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u278) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u278))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u279) -> (match (Elab_dDriver.v_ecOfProgram dtb_u_u279) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u280; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u281 } -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_map (fun (dtb_u_u282 : Elab_dTypes.t_DtDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName dtb_u_u282); B_dData_dTuple.f_Tuple2_t2_u1 = (Core_dTerm.v_showTypeSig (((Elab_dMeta.v_zonkTerm dtb_u_u280) 0) (Elab_dTypes.v_dtDefType dtb_u_u282))) })) (Elab_dTypes.v_dtProgDefs dtb_u_u279))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u274)))

# 257 "Vuna/Compiler/Driver/Dt/Repl.vuna"
let v_dtGoalsSource = (fun (dtb_u_u283 : string) (dtb_u_u284 : string) (dtb_u_u285 : string) (dtb_u_u290 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u291 : string) (dtb_u_u292 : string) -> (Obj.repr ((fun (dtb_u_u297 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u300 = (((((Loader_dLoad.v_loadModuleSource_u_udirect dtb_u_u283) dtb_u_u290) dtb_u_u291) dtb_u_u292) dtb_u_u297) in (let dtb_u_u302 = (match dtb_u_u300 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u304) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u304))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u305) -> (match ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u290)) dtb_u_u305) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u306) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u306))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u307) -> (Elab_dDriver.v_goalsOfProgram (Driver_dDt_dUtil.v_dtProjectDecls (Driver_dDt_dUtil.v_resolvedParts dtb_u_u307)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u302))))))

# 257 "Vuna/Compiler/Driver/Dt/Repl.vuna"
let v_dtGoalsSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u300 = (((((Loader_dLoad.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u302 = (match dtb_u_u300 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u304) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u304))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u305) -> (match ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u305) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u306) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u306))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u307) -> (Elab_dDriver.v_goalsOfProgram (Driver_dDt_dUtil.v_dtProjectDecls (Driver_dDt_dUtil.v_resolvedParts dtb_u_u307)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u302)))

# 271 "Vuna/Compiler/Driver/Dt/Repl.vuna"
let v_dtElabSourceTolerant = (fun (dtb_u_u308 : string) (dtb_u_u309 : string) (dtb_u_u310 : string) (dtb_u_u315 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u316 : string) (dtb_u_u317 : string) -> (Obj.repr ((fun (dtb_u_u322 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u325 = (((((Loader_dLoad.v_loadModuleSource_u_udirect dtb_u_u308) dtb_u_u315) dtb_u_u316) dtb_u_u317) dtb_u_u322) in (let dtb_u_u327 = (match dtb_u_u325 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u329) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u329))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u330) -> (match ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u315)) dtb_u_u330) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u331) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u331))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u332) -> (Elab_dDriver.v_elabOfProgramTolerant (Driver_dDt_dUtil.v_dtProjectDecls (Driver_dDt_dUtil.v_resolvedParts dtb_u_u332)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u327))))))

# 271 "Vuna/Compiler/Driver/Dt/Repl.vuna"
let v_dtElabSourceTolerant_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u325 = (((((Loader_dLoad.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u327 = (match dtb_u_u325 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u329) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u329))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u330) -> (match ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u330) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u331) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u331))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u332) -> (Elab_dDriver.v_elabOfProgramTolerant (Driver_dDt_dUtil.v_dtProjectDecls (Driver_dDt_dUtil.v_resolvedParts dtb_u_u332)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u327)))

# 284 "Vuna/Compiler/Driver/Dt/Repl.vuna"
let v_dtGoalsSourceTolerant = (fun (dtb_u_u333 : string) (dtb_u_u334 : string) (dtb_u_u335 : string) (dtb_u_u340 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u341 : string) (dtb_u_u342 : string) -> (Obj.repr ((fun (dtb_u_u347 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u350 = (((((((v_dtElabSourceTolerant_u_udirect dtb_u_u333) dtb_u_u334) dtb_u_u335) dtb_u_u340) dtb_u_u341) dtb_u_u342) dtb_u_u347) in (let dtb_u_u352 = (match dtb_u_u350 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u354) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u354))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u355) -> (Base_dDiagnostic.C_Check_OkC ((dtb_u_u355).Elab_dDriver.f_DtElabInfo_dtElabGoals))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u352))))))

# 284 "Vuna/Compiler/Driver/Dt/Repl.vuna"
let v_dtGoalsSourceTolerant_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u350 = (((((((v_dtElabSourceTolerant_u_udirect nFs) nEnv) nProcess) ctx) label) source) _u_ueffTok) in (let dtb_u_u352 = (match dtb_u_u350 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u354) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u354))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u355) -> (Base_dDiagnostic.C_Check_OkC ((dtb_u_u355).Elab_dDriver.f_DtElabInfo_dtElabGoals))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u352)))

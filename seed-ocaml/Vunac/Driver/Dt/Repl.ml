open Vuna_runtime
# 49 "Vunac/Driver/Dt/Repl.vuna"
let v_replProgramFull = (fun (dtb_u_u1 : string) (dtb_u_u2 : string) (dtb_u_u3 : string) (dtb_u_u8 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u9 : string) (dtb_u_u10 : string) -> (Obj.repr ((fun dtb_u_u15 -> (let dtb_u_u18 = ((((((Loader_dLoad.v_loadProjectSourceWithPreloaded_u_udirect dtb_u_u1) dtb_u_u8) "<repl>") (String.concat "" [dtb_u_u9; "\n"; Driver_dDt_dUtil.v_replExprName; " = "; dtb_u_u10; "\n"])) (Driver_dBuiltinState.v_builtinModulesFor dtb_u_u8)) dtb_u_u15) in (let dtb_u_u20 = (match dtb_u_u18 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u22) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u22))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u23) -> (match ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u8)) dtb_u_u23) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u24) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u24))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u25) -> (match (Driver_dDt_dUtil.v_splitReplExpr ((Driver_dDt_dSeal.v_sealOpaqueDecls (Driver_dDt_dUtil.v_resolvedModules dtb_u_u25)) (Driver_dDt_dUtil.v_resolvedDecls dtb_u_u25))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u26) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u26))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u27) -> (match ((Driver_dDt_dBuiltinElab.v_elabProgramWithBuiltin dtb_u_u8) (B_dData_dTuple_dOps.v_firstOf dtb_u_u27)) with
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

# 49 "Vunac/Driver/Dt/Repl.vuna"
let v_replProgramFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u18 = ((((((Loader_dLoad.v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) "<repl>") (String.concat "" [program; "\n"; Driver_dDt_dUtil.v_replExprName; " = "; exprSource; "\n"])) (Driver_dBuiltinState.v_builtinModulesFor ctx)) _u_ueffTok) in (let dtb_u_u20 = (match dtb_u_u18 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u22) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u22))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u23) -> (match ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u23) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u24) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u24))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u25) -> (match (Driver_dDt_dUtil.v_splitReplExpr ((Driver_dDt_dSeal.v_sealOpaqueDecls (Driver_dDt_dUtil.v_resolvedModules dtb_u_u25)) (Driver_dDt_dUtil.v_resolvedDecls dtb_u_u25))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u26) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u26))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u27) -> (match ((Driver_dDt_dBuiltinElab.v_elabProgramWithBuiltin ctx) (B_dData_dTuple_dOps.v_firstOf dtb_u_u27)) with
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

# 74 "Vunac/Driver/Dt/Repl.vuna"
let v_replCheckPartsAux = (fun (start : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2) (pkgName : string) (deps : Driver_dCache.t_CachedProgram Core.t_List) (parts : (Frontend_dAst.t_Decl Core.t_List, Loader_dModules.t_Module Core.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState Core.t_List) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) -> (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let oursOnly = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let ownDecls = ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) oursOnly) in (let sourceDecls = ((B_dData_dList.v_append ownDecls) (B_dData_dTuple_dOps.v_firstOf parts)) in (let key = (((Driver_dDt_dSessionCache.v_dtAuxKey pkgName) ifaces) Core.C_List_Nil) in (let cacheable = ((B_dData_dList.v_length ifaces) > 0) in (let cachedDecls = (if cacheable then ((Driver_dDt_dSessionCache.v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let prepared = (match cachedDecls with
  | B_dData_dMaybe.C_Maybe_Just (dtb__10) -> (Base_dDiagnostic.C_Check_OkC ((dtb__10).Driver_dDt_dSessionCache.f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces)))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCheck.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind (Driver_dDt_dUtil.v_splitReplExpr sourceDecls)) (fun (p : (Frontend_dAst.t_Decl Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> ((Base_dCheck.v_bind (((((Driver_dDt_dUtil.v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf start)) (B_dData_dTuple_dOps.v_secondOf start)) termRecords) preparedAux) (B_dData_dTuple_dOps.v_firstOf p))) (fun (prog : Elab_dTypes.t_DtProgram) -> (let depDatas = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps) in (let depDefs = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps) in (let depGlobals = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) deps) in (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append depDatas) (Elab_dTypes.v_dtProgDatas prog)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append depDefs) (Elab_dTypes.v_dtProgDefs prog)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append depGlobals) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = assembled; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) }; B_dData_dTuple.f_Tuple2_t2_u1 = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ Driver_dDt_dSessionCache.f_AuxCache_auxCacheKey = key; Driver_dDt_dSessionCache.f_AuxCache_auxCacheDecls = preparedAux; Driver_dDt_dSessionCache.f_AuxCache_auxCacheStart = { B_dData_dTuple.f_Tuple2_t2_u0 = Elab_dTypes.v_ecEmpty; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }; Driver_dDt_dSessionCache.f_AuxCache_auxCacheDepCps = Core.C_List_Nil; Driver_dDt_dSessionCache.f_AuxCache_auxCacheCleanCps = Core.C_List_Nil })) else B_dData_dMaybe.C_Maybe_Nothing) }))))))))))))))))))))))

# 118 "Vunac/Driver/Dt/Repl.vuna"
let v_replProgramWithIfacesAux = (fun (dtb_u_u54 : string) (dtb_u_u55 : string) (dtb_u_u56 : string) (dtb_u_u61 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u62 : string) (dtb_u_u63 : string) (dtb_u_u64 : Driver_dIface.t_ModuleState Core.t_List) (dtb_u_u65 : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u66 = (if ((dtp_log_on 3) "Vunac.Driver.Dt.Repl") then (((dtp_log_emit 3) "Vunac.Driver.Dt.Repl") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u64)))) else 0) in (let dtb_u_u67 = (String.concat "" [dtb_u_u62; "\n"; Driver_dDt_dUtil.v_replExprName; " = "; dtb_u_u63; "\n"]) in (Obj.repr ((fun dtb_u_u72 -> (let dtb_u_u75 = ((((((Loader_dLoad.v_loadProjectSourceWithPreloaded_u_udirect dtb_u_u54) dtb_u_u61) "<repl>") dtb_u_u67) ((Driver_dBuiltinState.v_withBuiltinModules dtb_u_u61) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u64))) dtb_u_u72) in (match dtb_u_u75 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u76) -> (let dtb_u_u78 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u76)) in dtb_u_u78)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u80) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u61)) dtb_u_u80) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u81; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u82 } -> (let dtb_u_u83 = (((Driver_dDt_dMaterialize.v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u61)) dtb_u_u82) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u64)) in (let dtb_u_u84 = (if ((B_dData_dList.v_length dtb_u_u83) > 0) then (if ((dtp_log_on 3) "Vunac.Driver.Dt.Repl") then (((dtp_log_emit 3) "Vunac.Driver.Dt.Repl") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u83))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u83) = 0) then (let dtb_u_u86 = (match (((Loader_dLoad.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u61)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u64) dtb_u_u82)) dtb_u_u81) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u88) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u88))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u89) -> (let dtb_u_u90 = (Driver_dDt_dElabStart.v_depProgramsOf (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u61)) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u89)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u64))) in ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u90)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u61)) dtb_u_u90) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u89)) dtb_u_u64) dtb_u_u65))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u86) else (let dtb_u_u98 = (((((((v_replProgramFull_u_udirect dtb_u_u54) dtb_u_u55) dtb_u_u56) dtb_u_u61) dtb_u_u62) dtb_u_u63) dtb_u_u72) in (let dtb_u_u100 = (match dtb_u_u98 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u102) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u102))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u103) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u103; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u65 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u100)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))

# 118 "Vunac/Driver/Dt/Repl.vuna"
let v_replProgramWithIfacesAux_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState Core.t_List) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u66 = (if ((dtp_log_on 3) "Vunac.Driver.Dt.Repl") then (((dtp_log_emit 3) "Vunac.Driver.Dt.Repl") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u67 = (String.concat "" [program; "\n"; Driver_dDt_dUtil.v_replExprName; " = "; exprSource; "\n"]) in (let dtb_u_u75 = ((((((Loader_dLoad.v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) "<repl>") dtb_u_u67) ((Driver_dBuiltinState.v_withBuiltinModules ctx) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces))) _u_ueffTok) in (match dtb_u_u75 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u76) -> (let dtb_u_u78 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u76)) in dtb_u_u78)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u80) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u80) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u81; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u82 } -> (let dtb_u_u83 = (((Driver_dDt_dMaterialize.v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u82) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ifaces)) in (let dtb_u_u84 = (if ((B_dData_dList.v_length dtb_u_u83) > 0) then (if ((dtp_log_on 3) "Vunac.Driver.Dt.Repl") then (((dtp_log_emit 3) "Vunac.Driver.Dt.Repl") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u83))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u83) = 0) then (let dtb_u_u86 = (match (((Loader_dLoad.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((Driver_dDt_dMaterialize.v_preloadKeepOf ifaces) dtb_u_u82)) dtb_u_u81) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u88) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u88))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u89) -> (let dtb_u_u90 = (Driver_dDt_dElabStart.v_depProgramsOf (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u89)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u90)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u90) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u89)) ifaces) cache))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u86) else (let dtb_u_u98 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u100 = (match dtb_u_u98 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u102) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u102))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u103) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u103; B_dData_dTuple.f_Tuple2_t2_u1 = cache }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u100)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 107 "Vunac/Driver/Dt/Repl.vuna"
let v_replProgramWithIfaces = (fun (dtb_u_u104 : string) (dtb_u_u105 : string) (dtb_u_u106 : string) (dtb_u_u111 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u112 : string) (dtb_u_u113 : string) (dtb_u_u114 : Driver_dIface.t_ModuleState Core.t_List) -> (Obj.repr ((fun dtb_u_u119 -> (let dtb_u_u122 = (((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u104) dtb_u_u105) dtb_u_u106) dtb_u_u111) dtb_u_u112) dtb_u_u113) dtb_u_u114) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u119) in (let dtb_u_u124 = (match dtb_u_u122 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u126) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u126))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u127) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u127)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u124))))))

# 107 "Vunac/Driver/Dt/Repl.vuna"
let v_replProgramWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState Core.t_List) _u_ueffTok -> (let dtb_u_u122 = (((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) ifaces) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok) in (let dtb_u_u124 = (match dtb_u_u122 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u126) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u126))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u127) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u127)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u124)))

# 215 "Vunac/Driver/Dt/Repl.vuna"
let rec v_allocMetas = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Elab_dTypes.t_Ec) (mc2 : int Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__27, dtb__28) -> (match ((Elab_dTypes.v_newMeta mc0) mc1) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__29; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__30 } -> (match (((v_allocMetas mc0) dtb__30) dtb__28) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__31; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__32 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ (dtb__29, dtb__31)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__32 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 202 "Vunac/Driver/Dt/Repl.vuna"
let rec v_allocTelescopes = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Elab_dTypes.t_Ec) (mc2 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__33, dtb__34) -> (match dtb__33 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__35; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__36 } -> (match (((v_allocMetas mc0) mc1) ((B_dData_dList.v_range 0) dtb__36)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__37; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__38 } -> (match (((v_allocMetas mc0) dtb__38) ((B_dData_dList.v_range 0) 1)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__39; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__40 } -> (let nd_uscrut18 = dtb__39 in (match nd_uscrut18 with
  | Core.C_List__x58__x58_ (dtb__41, dtb__42) -> (match dtb__42 with
  | Core.C_List_Nil -> (match (((v_allocTelescopes mc0) dtb__40) dtb__34) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__43; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__44 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__35; B_dData_dTuple.f_Tuple2_t2_u1 = ((Driver_dDt_dAutoSig.v_buildPi dtb__37) dtb__41) }, dtb__43)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__44 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__40 }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__40 }
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 233 "Vunac/Driver/Dt/Repl.vuna"
let rec v_findDtDef = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtDef Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__45, dtb__46) -> (if ((Elab_dTypes.v_dtDefName dtb__45) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__45)) else ((v_findDtDef mc0) dtb__46))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 223 "Vunac/Driver/Dt/Repl.vuna"
let rec v_inferEachType = (fun (mc0 : string Core.t_List) (mc1 : Elab_dTypes.t_DtProgram) (mc2 : Elab_dTypes.t_Ec) (mc3 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__47, dtb__48) -> (match ((v_findDtDef dtb__47) (Elab_dTypes.v_dtProgDefs mc1)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_err ("\232\135\170\229\138\168\231\173\190\229\144\141\239\188\154\231\178\190\229\140\150\231\187\147\230\158\156\233\135\140\230\137\190\228\184\141\229\136\176\229\174\154\228\185\137 " ^ dtb__47))
  | B_dData_dMaybe.C_Maybe_Just (dtb__49) -> ((Base_dCheck.v_bind ((Driver_dDt_dAutoSig.v_generalizeSignature (((Elab_dMeta.v_zonkTerm mc2) 0) (Elab_dTypes.v_dtDefType dtb__49))) mc3)) (fun (sigText : string) -> ((Base_dCheck.v_bind ((((v_inferEachType dtb__48) mc1) mc2) mc3)) (fun (more : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__47; B_dData_dTuple.f_Tuple2_t2_u1 = sigText }, more))))))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 238 "Vunac/Driver/Dt/Repl.vuna"
let v_loadReplDecls = (fun (dtb_u_u166 : string) (dtb_u_u167 : string) (dtb_u_u168 : string) (dtb_u_u173 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u174 : string) -> (Obj.repr ((fun dtb_u_u179 -> (let dtb_u_u182 = ((((((Loader_dLoad.v_loadProjectSourceWithPreloaded_u_udirect dtb_u_u166) dtb_u_u173) "<repl>") dtb_u_u174) (Driver_dBuiltinState.v_builtinModulesFor dtb_u_u173)) dtb_u_u179) in (let dtb_u_u184 = (match dtb_u_u182 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u186) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u186))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u187) -> (match ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u173)) dtb_u_u187) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u188) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u188))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u189) -> (Base_dDiagnostic.C_Check_OkC ((Driver_dDt_dUtil.v_dtProjectDecls (Driver_dDt_dUtil.v_resolvedParts dtb_u_u189))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u184))))))

# 238 "Vunac/Driver/Dt/Repl.vuna"
let v_loadReplDecls_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (source : string) _u_ueffTok -> (let dtb_u_u182 = ((((((Loader_dLoad.v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) "<repl>") source) (Driver_dBuiltinState.v_builtinModulesFor ctx)) _u_ueffTok) in (let dtb_u_u184 = (match dtb_u_u182 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u186) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u186))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u187) -> (match ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u187) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u188) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u188))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u189) -> (Base_dDiagnostic.C_Check_OkC ((Driver_dDt_dUtil.v_dtProjectDecls (Driver_dDt_dUtil.v_resolvedParts dtb_u_u189))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u184)))

# 168 "Vunac/Driver/Dt/Repl.vuna"
let v_dtInferDefTypes = (fun (dtb_u_u190 : string) (dtb_u_u191 : string) (dtb_u_u192 : string) (dtb_u_u197 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u198 : string) (dtb_u_u199 : string Core.t_List) (dtb_u_u200 : string) -> (if ((B_dData_dList.v_length dtb_u_u199) = 0) then (let dtb_u_u202 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in (Obj.repr ((fun dtb_u_u203 -> dtb_u_u202)))) else (let dtb_u_u204 = ((Frontend_dParser.v_parseSource "<repl>") dtb_u_u200) in (match dtb_u_u204 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u205) -> (match dtb_u_u205 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u206; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u207; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u208; Frontend_dAst.f_SourceFile_sourceFileMacros = dtb_u_u209; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u210; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u211; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u212; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u213 } -> (match dtb_u_u206 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u214) -> (let dtb_u_u216 = (Base_dDiagnostic.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\228\184\141\230\148\175\230\140\129\230\168\161\229\157\151\230\150\135\228\187\182") in (Obj.repr ((fun dtb_u_u217 -> dtb_u_u216))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Driver_dDt_dAutoSig.v_aritiesOf dtb_u_u199) dtb_u_u210) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u218) -> (let dtb_u_u220 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u218)) in (Obj.repr ((fun dtb_u_u221 -> dtb_u_u220))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u222) -> (match (Driver_dDt_dBuiltinElab.v_builtinStart dtb_u_u197) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u223; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u224 } -> (match (((v_allocTelescopes Elab_dTypes.v_emptyCtx) dtb_u_u223) dtb_u_u222) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u225; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u226 } -> (let dtb_u_u227 = ((B_dData_dList.v_append ((B_dData_dList.v_append dtb_u_u225) Elab_dBuiltinEnv.v_builtinGlobals)) dtb_u_u224) in (Obj.repr ((fun dtb_u_u232 -> (let dtb_u_u235 = ((((((v_loadReplDecls_u_udirect dtb_u_u190) dtb_u_u191) dtb_u_u192) dtb_u_u197) (String.concat "" [dtb_u_u198; "\n"; dtb_u_u200; "\n"])) dtb_u_u232) in (let dtb_u_u237 = (match dtb_u_u235 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u239) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u239))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u240) -> (match ((((Driver_dDt_dBuiltinElab.v_elabProgramWithBuiltinFrom dtb_u_u197) dtb_u_u226) dtb_u_u227) dtb_u_u240) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u241) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u241))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u242) -> (let dtb_u_u243 = (Frontend_dAst.v_topNames dtb_u_u240) in (match (Elab_dDriver.v_ecOfProgram dtb_u_u242) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u244; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u245 } -> ((((v_inferEachType dtb_u_u199) dtb_u_u242) dtb_u_u244) dtb_u_u243)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u237))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u246) -> (let dtb_u_u248 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u246)) in (Obj.repr ((fun dtb_u_u249 -> dtb_u_u248))))
  | _ -> failwith "DT: impossible branch"
))))

# 168 "Vunac/Driver/Dt/Repl.vuna"
let v_dtInferDefTypes_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (targets : string Core.t_List) (defSource : string) _u_ueffTok -> (if ((B_dData_dList.v_length targets) = 0) then (let dtb_u_u202 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u202) else (let dtb_u_u204 = ((Frontend_dParser.v_parseSource "<repl>") defSource) in (match dtb_u_u204 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u205) -> (match dtb_u_u205 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u206; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u207; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u208; Frontend_dAst.f_SourceFile_sourceFileMacros = dtb_u_u209; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u210; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u211; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u212; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u213 } -> (match dtb_u_u206 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u214) -> (let dtb_u_u216 = (Base_dDiagnostic.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\228\184\141\230\148\175\230\140\129\230\168\161\229\157\151\230\150\135\228\187\182") in dtb_u_u216)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Driver_dDt_dAutoSig.v_aritiesOf targets) dtb_u_u210) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u218) -> (let dtb_u_u220 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u218)) in dtb_u_u220)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u222) -> (match (Driver_dDt_dBuiltinElab.v_builtinStart ctx) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u223; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u224 } -> (match (((v_allocTelescopes Elab_dTypes.v_emptyCtx) dtb_u_u223) dtb_u_u222) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u225; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u226 } -> (let dtb_u_u227 = ((B_dData_dList.v_append ((B_dData_dList.v_append dtb_u_u225) Elab_dBuiltinEnv.v_builtinGlobals)) dtb_u_u224) in (let dtb_u_u235 = ((((((v_loadReplDecls_u_udirect nFs) nEnv) nProcess) ctx) (String.concat "" [program; "\n"; defSource; "\n"])) _u_ueffTok) in (let dtb_u_u237 = (match dtb_u_u235 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u239) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u239))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u240) -> (match ((((Driver_dDt_dBuiltinElab.v_elabProgramWithBuiltinFrom ctx) dtb_u_u226) dtb_u_u227) dtb_u_u240) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u241) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u241))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u242) -> (let dtb_u_u243 = (Frontend_dAst.v_topNames dtb_u_u240) in (match (Elab_dDriver.v_ecOfProgram dtb_u_u242) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u244; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u245 } -> ((((v_inferEachType targets) dtb_u_u242) dtb_u_u244) dtb_u_u243)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u237)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u246) -> (let dtb_u_u248 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u246)) in dtb_u_u248)
  | _ -> failwith "DT: impossible branch"
))))

# 252 "Vunac/Driver/Dt/Repl.vuna"
let v_dtBindingTypes = (fun (dtb_u_u250 : string) (dtb_u_u251 : string) (dtb_u_u252 : string) (dtb_u_u257 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u258 : string) -> (Obj.repr ((fun dtb_u_u263 -> (let dtb_u_u266 = ((((((v_loadReplDecls_u_udirect dtb_u_u250) dtb_u_u251) dtb_u_u252) dtb_u_u257) dtb_u_u258) dtb_u_u263) in (let dtb_u_u268 = (match dtb_u_u266 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u270) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u270))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u271) -> (match ((Driver_dDt_dBuiltinElab.v_elabProgramWithBuiltin dtb_u_u257) dtb_u_u271) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u272) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u272))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u273) -> (match (Elab_dDriver.v_ecOfProgram dtb_u_u273) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u274; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u275 } -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_map (fun (dtb_u_u276 : Elab_dTypes.t_DtDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName dtb_u_u276); B_dData_dTuple.f_Tuple2_t2_u1 = (Core_dTerm.v_showTypeSig (((Elab_dMeta.v_zonkTerm dtb_u_u274) 0) (Elab_dTypes.v_dtDefType dtb_u_u276))) })) (Elab_dTypes.v_dtProgDefs dtb_u_u273))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u268))))))

# 252 "Vunac/Driver/Dt/Repl.vuna"
let v_dtBindingTypes_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) _u_ueffTok -> (let dtb_u_u266 = ((((((v_loadReplDecls_u_udirect nFs) nEnv) nProcess) ctx) program) _u_ueffTok) in (let dtb_u_u268 = (match dtb_u_u266 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u270) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u270))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u271) -> (match ((Driver_dDt_dBuiltinElab.v_elabProgramWithBuiltin ctx) dtb_u_u271) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u272) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u272))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u273) -> (match (Elab_dDriver.v_ecOfProgram dtb_u_u273) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u274; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u275 } -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_map (fun (dtb_u_u276 : Elab_dTypes.t_DtDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName dtb_u_u276); B_dData_dTuple.f_Tuple2_t2_u1 = (Core_dTerm.v_showTypeSig (((Elab_dMeta.v_zonkTerm dtb_u_u274) 0) (Elab_dTypes.v_dtDefType dtb_u_u276))) })) (Elab_dTypes.v_dtProgDefs dtb_u_u273))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u268)))

# 269 "Vunac/Driver/Dt/Repl.vuna"
let v_dtGoalsSource = (fun (dtb_u_u277 : string) (dtb_u_u278 : string) (dtb_u_u279 : string) (dtb_u_u284 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u285 : string) (dtb_u_u286 : string) -> (Obj.repr ((fun dtb_u_u291 -> (let dtb_u_u294 = ((((((Loader_dLoad.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u277) dtb_u_u284) dtb_u_u285) dtb_u_u286) (Driver_dBuiltinState.v_builtinModulesFor dtb_u_u284)) dtb_u_u291) in (let dtb_u_u296 = (match dtb_u_u294 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u298) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u298))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u299) -> (match ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u284)) dtb_u_u299) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u300) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u300))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u301) -> (Elab_dDriver.v_goalsOfProgram (Driver_dDt_dUtil.v_dtProjectDecls (Driver_dDt_dUtil.v_resolvedParts dtb_u_u301)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u296))))))

# 269 "Vunac/Driver/Dt/Repl.vuna"
let v_dtGoalsSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u294 = ((((((Loader_dLoad.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) (Driver_dBuiltinState.v_builtinModulesFor ctx)) _u_ueffTok) in (let dtb_u_u296 = (match dtb_u_u294 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u298) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u298))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u299) -> (match ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u299) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u300) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u300))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u301) -> (Elab_dDriver.v_goalsOfProgram (Driver_dDt_dUtil.v_dtProjectDecls (Driver_dDt_dUtil.v_resolvedParts dtb_u_u301)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u296)))

# 283 "Vunac/Driver/Dt/Repl.vuna"
let v_dtElabSourceTolerant = (fun (dtb_u_u302 : string) (dtb_u_u303 : string) (dtb_u_u304 : string) (dtb_u_u309 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u310 : string) (dtb_u_u311 : string) -> (Obj.repr ((fun dtb_u_u316 -> (let dtb_u_u319 = ((((((Loader_dLoad.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u302) dtb_u_u309) dtb_u_u310) dtb_u_u311) (Driver_dBuiltinState.v_builtinModulesFor dtb_u_u309)) dtb_u_u316) in (let dtb_u_u321 = (match dtb_u_u319 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u323) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u323))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u324) -> (match ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u309)) dtb_u_u324) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u325) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u325))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u326) -> (Elab_dDriver.v_elabOfProgramTolerant (Driver_dDt_dUtil.v_dtProjectDecls (Driver_dDt_dUtil.v_resolvedParts dtb_u_u326)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u321))))))

# 283 "Vunac/Driver/Dt/Repl.vuna"
let v_dtElabSourceTolerant_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u319 = ((((((Loader_dLoad.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) (Driver_dBuiltinState.v_builtinModulesFor ctx)) _u_ueffTok) in (let dtb_u_u321 = (match dtb_u_u319 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u323) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u323))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u324) -> (match ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u324) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u325) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u325))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u326) -> (Elab_dDriver.v_elabOfProgramTolerant (Driver_dDt_dUtil.v_dtProjectDecls (Driver_dDt_dUtil.v_resolvedParts dtb_u_u326)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u321)))

# 296 "Vunac/Driver/Dt/Repl.vuna"
let v_dtGoalsSourceTolerant = (fun (dtb_u_u327 : string) (dtb_u_u328 : string) (dtb_u_u329 : string) (dtb_u_u334 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u335 : string) (dtb_u_u336 : string) -> (Obj.repr ((fun dtb_u_u341 -> (let dtb_u_u344 = (((((((v_dtElabSourceTolerant_u_udirect dtb_u_u327) dtb_u_u328) dtb_u_u329) dtb_u_u334) dtb_u_u335) dtb_u_u336) dtb_u_u341) in (let dtb_u_u346 = (match dtb_u_u344 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u348) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u348))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u349) -> (Base_dDiagnostic.C_Check_OkC ((dtb_u_u349).Elab_dDriver.f_DtElabInfo_dtElabGoals))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u346))))))

# 296 "Vunac/Driver/Dt/Repl.vuna"
let v_dtGoalsSourceTolerant_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u344 = (((((((v_dtElabSourceTolerant_u_udirect nFs) nEnv) nProcess) ctx) label) source) _u_ueffTok) in (let dtb_u_u346 = (match dtb_u_u344 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u348) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u348))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u349) -> (Base_dDiagnostic.C_Check_OkC ((dtb_u_u349).Elab_dDriver.f_DtElabInfo_dtElabGoals))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u346)))

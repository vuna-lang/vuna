open Vuna_runtime
type t_CheckTarget = C_CheckTarget_TargetEntry of (string) | C_CheckTarget_TargetEntryNoExports of (string) | C_CheckTarget_TargetModules of (string B_dData_dList.t_List)

# 37 "Vuna/Compiler/Driver/Dt/Load.vuna"
let v_targetSubject = (fun (mc0 : t_CheckTarget) -> (match mc0 with
  | C_CheckTarget_TargetModules (dtb__0) -> ((B_dData_dString.v_join "\n") dtb__0)
  | C_CheckTarget_TargetEntryNoExports (dtb__1) -> dtb__1
  | C_CheckTarget_TargetEntry (dtb__2) -> dtb__2
  | _ -> failwith "DT: impossible branch"
))

# 43 "Vuna/Compiler/Driver/Dt/Load.vuna"
let v_targetSubjectKind = (fun (mc0 : t_CheckTarget) -> (match mc0 with
  | C_CheckTarget_TargetModules (dtb__3) -> "check-lib"
  | C_CheckTarget_TargetEntryNoExports (dtb__4) -> "check"
  | C_CheckTarget_TargetEntry (dtb__5) -> "check"
  | _ -> failwith "DT: impossible branch"
))

# 49 "Vuna/Compiler/Driver/Dt/Load.vuna"
let v_dtLoad = (fun (dtb_u_u9 : string) (dtb_u_u10 : string) (dtb_u_u11 : string) (dtb_u_u16 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u17 : string) -> (let dtb_u_u18 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt.Load") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt.Load") "load-start") else 0) in (Obj.repr ((fun (dtb_u_u23 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u26 = ((((Loader_dLoad.v_loadProject_u_udirect dtb_u_u9) dtb_u_u16) dtb_u_u17) dtb_u_u23) in (let dtb_u_u28 = (match dtb_u_u26 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u30) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u30))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u31) -> (let dtb_u_u32 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt.Load") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt.Load") "load-modules-done") else 0) in (match ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u16)) dtb_u_u31) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u33) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u33))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u34) -> (let dtb_u_u35 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt.Load") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt.Load") "resolve-done") else 0) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Driver_dDt_dUtil.v_dtProjectDecls (Driver_dDt_dUtil.v_resolvedParts dtb_u_u34)); B_dData_dTuple.f_Tuple2_t2_u1 = (Driver_dDt_dUtil.v_resolvedWarns dtb_u_u34) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u28)))))))

# 49 "Vuna/Compiler/Driver/Dt/Load.vuna"
let v_dtLoad_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u18 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt.Load") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt.Load") "load-start") else 0) in (let dtb_u_u26 = ((((Loader_dLoad.v_loadProject_u_udirect nFs) ctx) entry) _u_ueffTok) in (let dtb_u_u28 = (match dtb_u_u26 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u30) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u30))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u31) -> (let dtb_u_u32 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt.Load") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt.Load") "load-modules-done") else 0) in (match ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u31) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u33) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u33))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u34) -> (let dtb_u_u35 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt.Load") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt.Load") "resolve-done") else 0) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Driver_dDt_dUtil.v_dtProjectDecls (Driver_dDt_dUtil.v_resolvedParts dtb_u_u34)); B_dData_dTuple.f_Tuple2_t2_u1 = (Driver_dDt_dUtil.v_resolvedWarns dtb_u_u34) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u28))))

# 74 "Vuna/Compiler/Driver/Dt/Load.vuna"
let v_dtLoadParts = (fun (dtb_u_u36 : string) (dtb_u_u37 : string) (dtb_u_u38 : string) (dtb_u_u43 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u44 : t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u49 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u52 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u49) in (let dtb_u_u58 = Obj.obj ((match dtb_u_u44 with
  | C_CheckTarget_TargetEntry (dtb_u_u60) -> (((Loader_dLoad.v_loadProject dtb_u_u36) dtb_u_u43) dtb_u_u60)
  | C_CheckTarget_TargetEntryNoExports (dtb_u_u61) -> ((((Loader_dLoad.v_loadProjectWithPreloadedNoExports dtb_u_u36) dtb_u_u43) dtb_u_u61) B_dData_dList.C_List_Nil)
  | C_CheckTarget_TargetModules (dtb_u_u62) -> (((Loader_dLoad.v_loadProjectModules dtb_u_u36) dtb_u_u43) dtb_u_u62)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u63 = (dtb_u_u58 dtb_u_u49) in (match dtb_u_u63 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u64) -> (let dtb_u_u66 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u64)) in dtb_u_u66)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u68) -> (let dtb_u_u76 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u49) in (let dtb_u_u78 = ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u43)) dtb_u_u68) in dtb_u_u78))
  | _ -> failwith "DT: impossible branch"
))))))))

# 74 "Vuna/Compiler/Driver/Dt/Load.vuna"
let v_dtLoadParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) _u_ueffTok -> (let dtb_u_u52 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u58 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u60) -> (((Loader_dLoad.v_loadProject nFs) ctx) dtb_u_u60)
  | C_CheckTarget_TargetEntryNoExports (dtb_u_u61) -> ((((Loader_dLoad.v_loadProjectWithPreloadedNoExports nFs) ctx) dtb_u_u61) B_dData_dList.C_List_Nil)
  | C_CheckTarget_TargetModules (dtb_u_u62) -> (((Loader_dLoad.v_loadProjectModules nFs) ctx) dtb_u_u62)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u63 = (dtb_u_u58 _u_ueffTok) in (match dtb_u_u63 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u64) -> (let dtb_u_u66 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u64)) in dtb_u_u66)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u68) -> (let dtb_u_u76 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u78 = ((Loader_dLoad.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u68) in dtb_u_u78))
  | _ -> failwith "DT: impossible branch"
)))))

# 96 "Vuna/Compiler/Driver/Dt/Load.vuna"
let v_dtLoadTargetPartsIncremental = (fun (dtb_u_u80 : string) (dtb_u_u81 : string) (dtb_u_u82 : string) (dtb_u_u87 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u88 : t_CheckTarget) (dtb_u_u89 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u90 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u91 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u89)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u90))) in (let dtb_u_u92 = ((B_dData_dList.v_append dtb_u_u89) dtb_u_u90) in (Obj.repr ((fun (dtb_u_u97 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u100 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u97) in (let dtb_u_u106 = Obj.obj ((match dtb_u_u88 with
  | C_CheckTarget_TargetEntry (dtb_u_u108) -> ((((Loader_dLoad.v_loadProjectWithPreloaded dtb_u_u80) dtb_u_u87) dtb_u_u108) dtb_u_u91)
  | C_CheckTarget_TargetEntryNoExports (dtb_u_u109) -> ((((Loader_dLoad.v_loadProjectWithPreloadedNoExports dtb_u_u80) dtb_u_u87) dtb_u_u109) dtb_u_u91)
  | C_CheckTarget_TargetModules (dtb_u_u110) -> ((((Loader_dLoad.v_loadProjectModulesWithPreloaded dtb_u_u80) dtb_u_u87) dtb_u_u110) dtb_u_u91)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u111 = (dtb_u_u106 dtb_u_u97) in (match dtb_u_u111 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u112) -> (let dtb_u_u114 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u112)) in dtb_u_u114)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u116) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u87)) dtb_u_u116) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u117; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u118 } -> (let dtb_u_u126 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u97) in (let dtb_u_u128 = (((Loader_dLoad.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u87)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u92) dtb_u_u118)) dtb_u_u117) in dtb_u_u128))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 96 "Vuna/Compiler/Driver/Dt/Load.vuna"
let v_dtLoadTargetPartsIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u91 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u92 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u100 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u106 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u108) -> ((((Loader_dLoad.v_loadProjectWithPreloaded nFs) ctx) dtb_u_u108) dtb_u_u91)
  | C_CheckTarget_TargetEntryNoExports (dtb_u_u109) -> ((((Loader_dLoad.v_loadProjectWithPreloadedNoExports nFs) ctx) dtb_u_u109) dtb_u_u91)
  | C_CheckTarget_TargetModules (dtb_u_u110) -> ((((Loader_dLoad.v_loadProjectModulesWithPreloaded nFs) ctx) dtb_u_u110) dtb_u_u91)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u111 = (dtb_u_u106 _u_ueffTok) in (match dtb_u_u111 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u112) -> (let dtb_u_u114 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u112)) in dtb_u_u114)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u116) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u116) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u117; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u118 } -> (let dtb_u_u126 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u128 = (((Loader_dLoad.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u92) dtb_u_u118)) dtb_u_u117) in dtb_u_u128))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 118 "Vuna/Compiler/Driver/Dt/Load.vuna"
let v_dtLoadTargetPartsWithIfaces = (fun (dtb_u_u130 : string) (dtb_u_u131 : string) (dtb_u_u132 : string) (dtb_u_u137 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u138 : t_CheckTarget) (dtb_u_u139 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u140 = (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u139) in (Obj.repr ((fun (dtb_u_u145 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u148 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u145) in (let dtb_u_u154 = Obj.obj ((match dtb_u_u138 with
  | C_CheckTarget_TargetEntry (dtb_u_u156) -> ((((Loader_dLoad.v_loadProjectWithPreloaded dtb_u_u130) dtb_u_u137) dtb_u_u156) dtb_u_u140)
  | C_CheckTarget_TargetEntryNoExports (dtb_u_u157) -> ((((Loader_dLoad.v_loadProjectWithPreloadedNoExports dtb_u_u130) dtb_u_u137) dtb_u_u157) dtb_u_u140)
  | C_CheckTarget_TargetModules (dtb_u_u158) -> ((((Loader_dLoad.v_loadProjectModulesWithPreloaded dtb_u_u130) dtb_u_u137) dtb_u_u158) dtb_u_u140)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u159 = (dtb_u_u154 dtb_u_u145) in (match dtb_u_u159 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u160) -> (let dtb_u_u162 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u160)) in dtb_u_u162)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u164) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u137)) dtb_u_u164) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u165; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u166 } -> (let dtb_u_u174 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u145) in (let dtb_u_u176 = (((Loader_dLoad.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u137)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u139) dtb_u_u166)) dtb_u_u165) in dtb_u_u176))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))

# 118 "Vuna/Compiler/Driver/Dt/Load.vuna"
let v_dtLoadTargetPartsWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u140 = (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces) in (let dtb_u_u148 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u154 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u156) -> ((((Loader_dLoad.v_loadProjectWithPreloaded nFs) ctx) dtb_u_u156) dtb_u_u140)
  | C_CheckTarget_TargetEntryNoExports (dtb_u_u157) -> ((((Loader_dLoad.v_loadProjectWithPreloadedNoExports nFs) ctx) dtb_u_u157) dtb_u_u140)
  | C_CheckTarget_TargetModules (dtb_u_u158) -> ((((Loader_dLoad.v_loadProjectModulesWithPreloaded nFs) ctx) dtb_u_u158) dtb_u_u140)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u159 = (dtb_u_u154 _u_ueffTok) in (match dtb_u_u159 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u160) -> (let dtb_u_u162 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u160)) in dtb_u_u162)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u164) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u164) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u165; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u166 } -> (let dtb_u_u174 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u176 = (((Loader_dLoad.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((Driver_dDt_dMaterialize.v_preloadKeepOf ifaces) dtb_u_u166)) dtb_u_u165) in dtb_u_u176))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

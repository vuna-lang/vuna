open Vuna_runtime
type t_CheckedPackage = { f_CheckedPackage_checkedProgram : Elab_dTypes.t_DtProgram; f_CheckedPackage_checkedModules : Loader_dModules.t_Module B_dData_dList.t_List; f_CheckedPackage_checkedEntryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_CheckedPackage_checkedInherited : string B_dData_dList.t_List; f_CheckedPackage_checkedWarnings : Base_dDiag.t_Diagnostic B_dData_dList.t_List }
and t_PreparedTestEntry = { f_PreparedTestEntry_pteKind : string; f_PreparedTestEntry_pteOutput : string; f_PreparedTestEntry_pteParts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2; f_PreparedTestEntry_pteIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List; f_PreparedTestEntry_pteChecked : t_CheckedPackage }
and t_CheckTarget = C_CheckTarget_TargetEntry of (string) | C_CheckTarget_TargetEntryNoExports of (string) | C_CheckTarget_TargetModules of (string B_dData_dList.t_List)
and t_DtIncrSetup = { f_DtIncrSetup_dsStartEc : Elab_dTypes.t_Ec; f_DtIncrSetup_dsStartGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_DtIncrSetup_dsTermRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List; f_DtIncrSetup_dsPrepared : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_DtIncrSetup_dsWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List; f_DtIncrSetup_dsDepCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_DtIncrSetup_dsCleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_DtIncrSetup_dsNext : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe }

# 102 "Vuna/Compiler/Driver/Dt.vuna"
let v_targetSubject = (fun (mc0 : t_CheckTarget) -> (match mc0 with
  | C_CheckTarget_TargetModules (dtb__0) -> ((B_dData_dString.v_join "\n") dtb__0)
  | C_CheckTarget_TargetEntryNoExports (dtb__1) -> dtb__1
  | C_CheckTarget_TargetEntry (dtb__2) -> dtb__2
  | _ -> failwith "DT: impossible branch"
))

# 108 "Vuna/Compiler/Driver/Dt.vuna"
let v_targetSubjectKind = (fun (mc0 : t_CheckTarget) -> (match mc0 with
  | C_CheckTarget_TargetModules (dtb__3) -> "check-lib"
  | C_CheckTarget_TargetEntryNoExports (dtb__4) -> "check"
  | C_CheckTarget_TargetEntry (dtb__5) -> "check"
  | _ -> failwith "DT: impossible branch"
))

# 117 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoad = (fun (dtb_u_u9 : string) (dtb_u_u10 : string) (dtb_u_u11 : string) (dtb_u_u16 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u17 : string) -> (let dtb_u_u18 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-start") else 0) in (Obj.repr ((fun (dtb_u_u23 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u26 = ((((Loader_dFlatten.v_loadProject_u_udirect dtb_u_u9) dtb_u_u16) dtb_u_u17) dtb_u_u23) in (let dtb_u_u28 = (match dtb_u_u26 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u30) -> (Base_dDiag.C_Check_ErrC (dtb_u_u30))
  | Base_dDiag.C_Check_OkC (dtb_u_u31) -> (let dtb_u_u32 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-modules-done") else 0) in (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u16)) dtb_u_u31) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u33) -> (Base_dDiag.C_Check_ErrC (dtb_u_u33))
  | Base_dDiag.C_Check_OkC (dtb_u_u34) -> (let dtb_u_u35 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "resolve-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Driver_dDt_dCore.v_dtProjectDecls (Driver_dDt_dCore.v_resolvedParts dtb_u_u34)); B_dData_dTuple.f_Tuple2_t2_u1 = (Driver_dDt_dCore.v_resolvedWarns dtb_u_u34) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u28)))))))

# 117 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoad_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u18 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-start") else 0) in (let dtb_u_u26 = ((((Loader_dFlatten.v_loadProject_u_udirect nFs) ctx) entry) _u_ueffTok) in (let dtb_u_u28 = (match dtb_u_u26 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u30) -> (Base_dDiag.C_Check_ErrC (dtb_u_u30))
  | Base_dDiag.C_Check_OkC (dtb_u_u31) -> (let dtb_u_u32 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "load-modules-done") else 0) in (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u31) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u33) -> (Base_dDiag.C_Check_ErrC (dtb_u_u33))
  | Base_dDiag.C_Check_OkC (dtb_u_u34) -> (let dtb_u_u35 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "resolve-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Driver_dDt_dCore.v_dtProjectDecls (Driver_dDt_dCore.v_resolvedParts dtb_u_u34)); B_dData_dTuple.f_Tuple2_t2_u1 = (Driver_dDt_dCore.v_resolvedWarns dtb_u_u34) })))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u28))))

# 142 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadParts = (fun (dtb_u_u36 : string) (dtb_u_u37 : string) (dtb_u_u38 : string) (dtb_u_u43 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u44 : t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u49 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u52 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u49) in (let dtb_u_u58 = Obj.obj ((match dtb_u_u44 with
  | C_CheckTarget_TargetEntry (dtb_u_u60) -> (((Loader_dFlatten.v_loadProject dtb_u_u36) dtb_u_u43) dtb_u_u60)
  | C_CheckTarget_TargetEntryNoExports (dtb_u_u61) -> ((((Loader_dFlatten.v_loadProjectWithPreloadedNoExports dtb_u_u36) dtb_u_u43) dtb_u_u61) B_dData_dList.C_List_Nil)
  | C_CheckTarget_TargetModules (dtb_u_u62) -> (((Loader_dFlatten.v_loadProjectModules dtb_u_u36) dtb_u_u43) dtb_u_u62)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u63 = (dtb_u_u58 dtb_u_u49) in (match dtb_u_u63 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u64) -> (let dtb_u_u66 = (Base_dDiag.C_Check_ErrC (dtb_u_u64)) in dtb_u_u66)
  | Base_dDiag.C_Check_OkC (dtb_u_u68) -> (let dtb_u_u76 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u49) in (let dtb_u_u78 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u43)) dtb_u_u68) in dtb_u_u78))
  | _ -> failwith "DT: impossible branch"
))))))))

# 142 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) _u_ueffTok -> (let dtb_u_u52 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u58 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u60) -> (((Loader_dFlatten.v_loadProject nFs) ctx) dtb_u_u60)
  | C_CheckTarget_TargetEntryNoExports (dtb_u_u61) -> ((((Loader_dFlatten.v_loadProjectWithPreloadedNoExports nFs) ctx) dtb_u_u61) B_dData_dList.C_List_Nil)
  | C_CheckTarget_TargetModules (dtb_u_u62) -> (((Loader_dFlatten.v_loadProjectModules nFs) ctx) dtb_u_u62)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u63 = (dtb_u_u58 _u_ueffTok) in (match dtb_u_u63 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u64) -> (let dtb_u_u66 = (Base_dDiag.C_Check_ErrC (dtb_u_u64)) in dtb_u_u66)
  | Base_dDiag.C_Check_OkC (dtb_u_u68) -> (let dtb_u_u76 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u78 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u68) in dtb_u_u78))
  | _ -> failwith "DT: impossible branch"
)))))

# 158 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkDeclsWithWarns = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "decls-ready") else 0) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (_u : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (_u : int) -> decls))))) with
  | Base_dDiag.C_Check_ErrC (dtb__23) -> (Base_dDiag.C_Check_ErrC (dtb__23))
  | Base_dDiag.C_Check_OkC (dtb__24) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (match (((Driver_dDt_dCore.v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb__24)) (Elab_dTypes.v_dtProgDefs dtb__24)) (Elab_dTypes.v_dtProgGlobals dtb__24)) with
  | Base_dDiag.C_Check_ErrC (dtb__25) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb__25)))
  | Base_dDiag.C_Check_OkC (dtb__26) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append loaderWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings dtb__24)) (((((Driver_dDt_dWarn.v_unusedWarns ctx) modules) (Driver_dDt_dCore.v_instSymsOf dtb__24)) (Elab_dTypes.v_dtProgDatas dtb__24)) (Elab_dTypes.v_dtProgDefs dtb__24)))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 185 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPartsWithProgram = (fun (dtb_u_u95 : string) (dtb_u_u96 : Loader_dFlatten.t_ResolvedProject Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u101 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u102 = Obj.obj (dtb_u_u96) in (let dtb_u_u104 = (dtb_u_u102 dtb_u_u101) in (let dtb_u_u106 = (match dtb_u_u104 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u108) -> (Base_dDiag.C_Check_ErrC (dtb_u_u108))
  | Base_dDiag.C_Check_OkC (dtb_u_u109) -> (let dtb_u_u110 = (dtb_u_u109).Loader_dFlatten.f_ResolvedProject_rpWarnings in (let dtb_u_u111 = (dtb_u_u109).Loader_dFlatten.f_ResolvedProject_rpDecls in (let dtb_u_u112 = (dtb_u_u109).Loader_dFlatten.f_ResolvedProject_rpModules in (let dtb_u_u113 = ((Driver_dDt_dSeal.v_sealOpaqueDecls dtb_u_u112) dtb_u_u111) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u114 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u115 : int) -> dtb_u_u113))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u116) -> (Base_dDiag.C_Check_ErrC (dtb_u_u116))
  | Base_dDiag.C_Check_OkC (dtb_u_u117) -> (let dtb_u_u118 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u119 = ((B_dData_dList.v_append dtb_u_u110) (Elab_dTypes.v_dtProgWarnings dtb_u_u117)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u120 : int) -> (match (((Driver_dDt_dCore.v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u117)) (Elab_dTypes.v_dtProgDefs dtb_u_u117)) (Elab_dTypes.v_dtProgGlobals dtb_u_u117)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u121) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u121)))
  | Base_dDiag.C_Check_OkC (dtb_u_u122) -> (let dtb_u_u123 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u119; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u117; f_CheckedPackage_checkedModules = dtb_u_u112; f_CheckedPackage_checkedEntryDecls = dtb_u_u111; f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u119 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u106)))))))

# 185 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckPartsWithProgram_u_udirect = (fun (_upkg : string) (loaded : Loader_dFlatten.t_ResolvedProject Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u102 = Obj.obj (loaded) in (let dtb_u_u104 = (dtb_u_u102 _u_ueffTok) in (let dtb_u_u106 = (match dtb_u_u104 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u108) -> (Base_dDiag.C_Check_ErrC (dtb_u_u108))
  | Base_dDiag.C_Check_OkC (dtb_u_u109) -> (let dtb_u_u110 = (dtb_u_u109).Loader_dFlatten.f_ResolvedProject_rpWarnings in (let dtb_u_u111 = (dtb_u_u109).Loader_dFlatten.f_ResolvedProject_rpDecls in (let dtb_u_u112 = (dtb_u_u109).Loader_dFlatten.f_ResolvedProject_rpModules in (let dtb_u_u113 = ((Driver_dDt_dSeal.v_sealOpaqueDecls dtb_u_u112) dtb_u_u111) in (match ((Base_dObs.v_obsCheck "vuna.elab") (fun (dtb_u_u114 : int) -> (Elab_dDriver.v_elabProgramFull ((Base_dObs.v_obsPure "vuna.elab.rast") (fun (dtb_u_u115 : int) -> dtb_u_u113))))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u116) -> (Base_dDiag.C_Check_ErrC (dtb_u_u116))
  | Base_dDiag.C_Check_OkC (dtb_u_u117) -> (let dtb_u_u118 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "elab-done") else 0) in (let dtb_u_u119 = ((B_dData_dList.v_append dtb_u_u110) (Elab_dTypes.v_dtProgWarnings dtb_u_u117)) in ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (dtb_u_u120 : int) -> (match (((Driver_dDt_dCore.v_checkDtProgramOf (Elab_dTypes.v_dtProgDatas dtb_u_u117)) (Elab_dTypes.v_dtProgDefs dtb_u_u117)) (Elab_dTypes.v_dtProgGlobals dtb_u_u117)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u121) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u121)))
  | Base_dDiag.C_Check_OkC (dtb_u_u122) -> (let dtb_u_u123 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "codegen-check-done") else 0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u119; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u117; f_CheckedPackage_checkedModules = dtb_u_u112; f_CheckedPackage_checkedEntryDecls = dtb_u_u111; f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u119 } })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u106))))

# 216 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck = (fun (dtb_u_u124 : string) (dtb_u_u125 : string) (dtb_u_u126 : string) (dtb_u_u131 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u132 : string) -> (Obj.repr ((fun (dtb_u_u137 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u140 = ((((((v_dtLoadParts_u_udirect dtb_u_u124) dtb_u_u125) dtb_u_u126) dtb_u_u131) (C_CheckTarget_TargetEntry (dtb_u_u132))) dtb_u_u137) in (let dtb_u_u142 = (match dtb_u_u140 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u144) -> (Base_dDiag.C_Check_ErrC (dtb_u_u144))
  | Base_dDiag.C_Check_OkC (dtb_u_u145) -> (let dtb_u_u146 = (dtb_u_u145).Loader_dFlatten.f_ResolvedProject_rpWarnings in (let dtb_u_u147 = (dtb_u_u145).Loader_dFlatten.f_ResolvedProject_rpDecls in (let dtb_u_u148 = (dtb_u_u145).Loader_dFlatten.f_ResolvedProject_rpModules in (let dtb_u_u149 = dtb_u_u148 in (let dtb_u_u150 = ((Driver_dDt_dSeal.v_sealOpaqueDecls dtb_u_u148) dtb_u_u147) in ((((v_checkDeclsWithWarns dtb_u_u131) dtb_u_u149) dtb_u_u146) dtb_u_u150))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u142))))))

# 216 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheck_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u140 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u142 = (match dtb_u_u140 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u144) -> (Base_dDiag.C_Check_ErrC (dtb_u_u144))
  | Base_dDiag.C_Check_OkC (dtb_u_u145) -> (let dtb_u_u146 = (dtb_u_u145).Loader_dFlatten.f_ResolvedProject_rpWarnings in (let dtb_u_u147 = (dtb_u_u145).Loader_dFlatten.f_ResolvedProject_rpDecls in (let dtb_u_u148 = (dtb_u_u145).Loader_dFlatten.f_ResolvedProject_rpModules in (let dtb_u_u149 = dtb_u_u148 in (let dtb_u_u150 = ((Driver_dDt_dSeal.v_sealOpaqueDecls dtb_u_u148) dtb_u_u147) in ((((v_checkDeclsWithWarns ctx) dtb_u_u149) dtb_u_u146) dtb_u_u150))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u142)))

# 246 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSourceHasModuleHeader = (fun (path : string) (text : string) -> (match ((Frontend_dParser.v_parseSource path) text) with
  | Base_dDiag.C_Check_ErrC (dtb__39) -> false
  | Base_dDiag.C_Check_OkC (dtb__40) -> (let nd_uscrut4 = dtb__40 in (match nd_uscrut4 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb__41; Frontend_dAst.f_SourceFile_sourceFileImports = dtb__42; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb__43; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb__44; Frontend_dAst.f_SourceFile_sourceFileExports = dtb__45; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb__46; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb__47 } -> (match dtb__41 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__48) -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 239 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFileHasModuleHeader = (fun (dtb_u_u164 : string) (dtb_u_u165 : string) (dtb_u_u166 : string) (dtb_u_u171 : string) -> (Obj.repr ((fun (dtb_u_u176 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u179 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u164) dtb_u_u171) dtb_u_u176) in (let dtb_u_u181 = ((v_dtSourceHasModuleHeader dtb_u_u171) dtb_u_u179) in dtb_u_u181))))))

# 239 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFileHasModuleHeader_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (path : string) _u_ueffTok -> (let dtb_u_u179 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u181 = ((v_dtSourceHasModuleHeader path) dtb_u_u179) in dtb_u_u181)))

# 268 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalFile = (fun (dtb_u_u183 : string) (dtb_u_u184 : string) (dtb_u_u185 : string) (dtb_u_u190 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u191 : string) -> (Obj.repr ((fun (dtb_u_u196 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u199 = ((((((v_dtLoadParts_u_udirect dtb_u_u183) dtb_u_u184) dtb_u_u185) dtb_u_u190) (C_CheckTarget_TargetEntry (dtb_u_u191))) dtb_u_u196) in (let dtb_u_u201 = (match dtb_u_u199 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u203) -> (Base_dDiag.C_Check_ErrC (dtb_u_u203))
  | Base_dDiag.C_Check_OkC (dtb_u_u204) -> (let dtb_u_u205 = (dtb_u_u204).Loader_dFlatten.f_ResolvedProject_rpDecls in (let dtb_u_u206 = (dtb_u_u204).Loader_dFlatten.f_ResolvedProject_rpModules in (let dtb_u_u207 = ((Driver_dDt_dSeal.v_sealOpaqueDecls dtb_u_u206) dtb_u_u205) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u207)) Driver_dDt_dInterp.v_evalDtMain))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u201))))))

# 268 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u199 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u201 = (match dtb_u_u199 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u203) -> (Base_dDiag.C_Check_ErrC (dtb_u_u203))
  | Base_dDiag.C_Check_OkC (dtb_u_u204) -> (let dtb_u_u205 = (dtb_u_u204).Loader_dFlatten.f_ResolvedProject_rpDecls in (let dtb_u_u206 = (dtb_u_u204).Loader_dFlatten.f_ResolvedProject_rpModules in (let dtb_u_u207 = ((Driver_dDt_dSeal.v_sealOpaqueDecls dtb_u_u206) dtb_u_u205) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u207)) Driver_dDt_dInterp.v_evalDtMain))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u201)))

# 293 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramFull = (fun (dtb_u_u208 : string) (dtb_u_u209 : string) (dtb_u_u210 : string) (dtb_u_u215 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u216 : string) (dtb_u_u217 : string) -> (Obj.repr ((fun (dtb_u_u222 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u225 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect dtb_u_u208) dtb_u_u215) "<repl>") (String.concat "" [dtb_u_u216; "\n"; Driver_dDt_dCore.v_replExprName; " = "; dtb_u_u217; "\n"])) dtb_u_u222) in (let dtb_u_u227 = (match dtb_u_u225 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u229) -> (Base_dDiag.C_Check_ErrC (dtb_u_u229))
  | Base_dDiag.C_Check_OkC (dtb_u_u230) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u215)) dtb_u_u230) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u231) -> (Base_dDiag.C_Check_ErrC (dtb_u_u231))
  | Base_dDiag.C_Check_OkC (dtb_u_u232) -> (match (Driver_dDt_dCore.v_splitReplExpr ((Driver_dDt_dSeal.v_sealOpaqueDecls (Driver_dDt_dCore.v_resolvedModules dtb_u_u232)) (Driver_dDt_dCore.v_resolvedDecls dtb_u_u232))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u233) -> (Base_dDiag.C_Check_ErrC (dtb_u_u233))
  | Base_dDiag.C_Check_OkC (dtb_u_u234) -> (match (Elab_dDriver.v_elabProgramFull (B_dData_dTuple_dOps.v_firstOf dtb_u_u234)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u235) -> (Base_dDiag.C_Check_ErrC (dtb_u_u235))
  | Base_dDiag.C_Check_OkC (dtb_u_u236) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u236; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u234) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u227))))))

# 293 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u225 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect nFs) ctx) "<repl>") (String.concat "" [program; "\n"; Driver_dDt_dCore.v_replExprName; " = "; exprSource; "\n"])) _u_ueffTok) in (let dtb_u_u227 = (match dtb_u_u225 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u229) -> (Base_dDiag.C_Check_ErrC (dtb_u_u229))
  | Base_dDiag.C_Check_OkC (dtb_u_u230) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u230) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u231) -> (Base_dDiag.C_Check_ErrC (dtb_u_u231))
  | Base_dDiag.C_Check_OkC (dtb_u_u232) -> (match (Driver_dDt_dCore.v_splitReplExpr ((Driver_dDt_dSeal.v_sealOpaqueDecls (Driver_dDt_dCore.v_resolvedModules dtb_u_u232)) (Driver_dDt_dCore.v_resolvedDecls dtb_u_u232))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u233) -> (Base_dDiag.C_Check_ErrC (dtb_u_u233))
  | Base_dDiag.C_Check_OkC (dtb_u_u234) -> (match (Elab_dDriver.v_elabProgramFull (B_dData_dTuple_dOps.v_firstOf dtb_u_u234)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u235) -> (Base_dDiag.C_Check_ErrC (dtb_u_u235))
  | Base_dDiag.C_Check_OkC (dtb_u_u236) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u236; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u234) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u227)))

# 312 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExpr = (fun (dtb_u_u237 : string) (dtb_u_u238 : string) (dtb_u_u239 : string) (dtb_u_u244 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u245 : string) (dtb_u_u246 : string) -> (Obj.repr ((fun (dtb_u_u251 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u254 = (((((((v_replProgramFull_u_udirect dtb_u_u237) dtb_u_u238) dtb_u_u239) dtb_u_u244) dtb_u_u245) dtb_u_u246) dtb_u_u251) in (let dtb_u_u256 = (match dtb_u_u254 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u258) -> (Base_dDiag.C_Check_ErrC (dtb_u_u258))
  | Base_dDiag.C_Check_OkC (dtb_u_u259) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u259)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u259))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u256))))))

# 312 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExpr_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u254 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u256 = (match dtb_u_u254 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u258) -> (Base_dDiag.C_Check_ErrC (dtb_u_u258))
  | Base_dDiag.C_Check_OkC (dtb_u_u259) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u259)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u259))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u256)))

# 325 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfo = (fun (dtb_u_u260 : string) (dtb_u_u261 : string) (dtb_u_u262 : string) (dtb_u_u267 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u268 : string) (dtb_u_u269 : string) -> (Obj.repr ((fun (dtb_u_u274 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u277 = (((((((v_replProgramFull_u_udirect dtb_u_u260) dtb_u_u261) dtb_u_u262) dtb_u_u267) dtb_u_u268) dtb_u_u269) dtb_u_u274) in (let dtb_u_u279 = (match dtb_u_u277 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u281) -> (Base_dDiag.C_Check_ErrC (dtb_u_u281))
  | Base_dDiag.C_Check_OkC (dtb_u_u282) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u282)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u282))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u279))))))

# 325 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfo_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u277 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u279 = (match dtb_u_u277 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u281) -> (Base_dDiag.C_Check_ErrC (dtb_u_u281))
  | Base_dDiag.C_Check_OkC (dtb_u_u282) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u282)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u282))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u279)))

# 337 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSource = (fun (dtb_u_u283 : string) (dtb_u_u284 : string) (dtb_u_u285 : string) (dtb_u_u290 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u291 : string) (dtb_u_u292 : string) -> (Obj.repr ((fun (dtb_u_u297 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u300 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u283) dtb_u_u290) dtb_u_u291) dtb_u_u292) dtb_u_u297) in (let dtb_u_u302 = (match dtb_u_u300 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u304) -> (Base_dDiag.C_Check_ErrC (dtb_u_u304))
  | Base_dDiag.C_Check_OkC (dtb_u_u305) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u290)) dtb_u_u305) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u306) -> (Base_dDiag.C_Check_ErrC (dtb_u_u306))
  | Base_dDiag.C_Check_OkC (dtb_u_u307) -> (match (Elab_dDriver.v_elabProgramFull ((Driver_dDt_dSeal.v_sealOpaqueDecls (Driver_dDt_dCore.v_resolvedModules dtb_u_u307)) (Driver_dDt_dCore.v_resolvedDecls dtb_u_u307))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u308) -> (Base_dDiag.C_Check_ErrC (dtb_u_u308))
  | Base_dDiag.C_Check_OkC (dtb_u_u309) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append (Driver_dDt_dCore.v_resolvedWarns dtb_u_u307)) (Elab_dTypes.v_dtProgWarnings dtb_u_u309))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u302))))))

# 337 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u300 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u302 = (match dtb_u_u300 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u304) -> (Base_dDiag.C_Check_ErrC (dtb_u_u304))
  | Base_dDiag.C_Check_OkC (dtb_u_u305) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u305) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u306) -> (Base_dDiag.C_Check_ErrC (dtb_u_u306))
  | Base_dDiag.C_Check_OkC (dtb_u_u307) -> (match (Elab_dDriver.v_elabProgramFull ((Driver_dDt_dSeal.v_sealOpaqueDecls (Driver_dDt_dCore.v_resolvedModules dtb_u_u307)) (Driver_dDt_dCore.v_resolvedDecls dtb_u_u307))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u308) -> (Base_dDiag.C_Check_ErrC (dtb_u_u308))
  | Base_dDiag.C_Check_OkC (dtb_u_u309) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append (Driver_dDt_dCore.v_resolvedWarns dtb_u_u307)) (Elab_dTypes.v_dtProgWarnings dtb_u_u309))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u302)))

# 569 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_allocMetas = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Elab_dTypes.t_Ec) (mc2 : int B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (match ((Elab_dTypes.v_newMeta mc0) mc1) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__83; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__84 } -> (match (((v_allocMetas mc0) dtb__84) dtb__82) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__85; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__86 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__83, dtb__85)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__86 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 556 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_allocTelescopes = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Elab_dTypes.t_Ec) (mc2 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__87, dtb__88) -> (match dtb__87 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__89; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__90 } -> (match (((v_allocMetas mc0) mc1) ((B_dData_dList.v_range 0) dtb__90)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__91; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__92 } -> (match (((v_allocMetas mc0) dtb__92) ((B_dData_dList.v_range 0) 1)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__93; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__94 } -> (let nd_uscrut18 = dtb__93 in (match nd_uscrut18 with
  | B_dData_dList.C_List__x58__x58_ (dtb__95, dtb__96) -> (match dtb__96 with
  | B_dData_dList.C_List_Nil -> (match (((v_allocTelescopes mc0) dtb__94) dtb__88) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__97; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__98 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__89; B_dData_dTuple.f_Tuple2_t2_u1 = ((Driver_dDt_dAutoSig.v_buildPi dtb__91) dtb__95) }, dtb__97)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__98 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__94 }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__94 }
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

# 587 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findDtDef = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__99, dtb__100) -> (if ((Elab_dTypes.v_dtDefName dtb__99) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__99)) else ((v_findDtDef mc0) dtb__100))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 577 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_inferEachType = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Elab_dTypes.t_DtProgram) (mc2 : Elab_dTypes.t_Ec) (mc3 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__101, dtb__102) -> (match ((v_findDtDef dtb__101) (Elab_dTypes.v_dtProgDefs mc1)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err ("\232\135\170\229\138\168\231\173\190\229\144\141\239\188\154\231\178\190\229\140\150\231\187\147\230\158\156\233\135\140\230\137\190\228\184\141\229\136\176\229\174\154\228\185\137 " ^ dtb__101))
  | B_dData_dMaybe.C_Maybe_Just (dtb__103) -> ((Base_dCommon.v_bind ((Driver_dDt_dAutoSig.v_generalizeSignature (((Elab_dMeta.v_zonkTerm mc2) 0) (Elab_dTypes.v_dtDefType dtb__103))) mc3)) (fun (sigText : string) -> ((Base_dCommon.v_bind ((((v_inferEachType dtb__102) mc1) mc2) mc3)) (fun (more : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__101; B_dData_dTuple.f_Tuple2_t2_u1 = sigText }, more))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 592 "Vuna/Compiler/Driver/Dt.vuna"
let v_loadReplDecls = (fun (dtb_u_u348 : string) (dtb_u_u349 : string) (dtb_u_u350 : string) (dtb_u_u355 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u356 : string) -> (Obj.repr ((fun (dtb_u_u361 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u364 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect dtb_u_u348) dtb_u_u355) "<repl>") dtb_u_u356) dtb_u_u361) in (let dtb_u_u366 = (match dtb_u_u364 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u368) -> (Base_dDiag.C_Check_ErrC (dtb_u_u368))
  | Base_dDiag.C_Check_OkC (dtb_u_u369) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u355)) dtb_u_u369) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u370) -> (Base_dDiag.C_Check_ErrC (dtb_u_u370))
  | Base_dDiag.C_Check_OkC (dtb_u_u371) -> (Base_dDiag.C_Check_OkC ((Driver_dDt_dCore.v_dtProjectDecls (Driver_dDt_dCore.v_resolvedParts dtb_u_u371))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u366))))))

# 592 "Vuna/Compiler/Driver/Dt.vuna"
let v_loadReplDecls_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (source : string) _u_ueffTok -> (let dtb_u_u364 = (((((Loader_dFlatten.v_loadProjectSource_u_udirect nFs) ctx) "<repl>") source) _u_ueffTok) in (let dtb_u_u366 = (match dtb_u_u364 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u368) -> (Base_dDiag.C_Check_ErrC (dtb_u_u368))
  | Base_dDiag.C_Check_OkC (dtb_u_u369) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u369) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u370) -> (Base_dDiag.C_Check_ErrC (dtb_u_u370))
  | Base_dDiag.C_Check_OkC (dtb_u_u371) -> (Base_dDiag.C_Check_OkC ((Driver_dDt_dCore.v_dtProjectDecls (Driver_dDt_dCore.v_resolvedParts dtb_u_u371))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u366)))

# 523 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtInferDefTypes = (fun (dtb_u_u372 : string) (dtb_u_u373 : string) (dtb_u_u374 : string) (dtb_u_u379 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u380 : string) (dtb_u_u381 : string B_dData_dList.t_List) (dtb_u_u382 : string) -> (if ((B_dData_dList.v_length dtb_u_u381) = 0) then (let dtb_u_u384 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u385 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u384)))) else (let dtb_u_u386 = ((Frontend_dParser.v_parseSource "<repl>") dtb_u_u382) in (match dtb_u_u386 with
  | Base_dDiag.C_Check_OkC (dtb_u_u387) -> (match dtb_u_u387 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u388; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u389; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u390; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u391; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u392; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u393; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u394 } -> (match dtb_u_u388 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u395) -> (let dtb_u_u397 = (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\228\184\141\230\148\175\230\140\129\230\168\161\229\157\151\230\150\135\228\187\182") in (Obj.repr ((fun (dtb_u_u398 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u397))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Driver_dDt_dAutoSig.v_aritiesOf dtb_u_u381) dtb_u_u391) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u399) -> (let dtb_u_u401 = (Base_dDiag.C_Check_ErrC (dtb_u_u399)) in (Obj.repr ((fun (dtb_u_u402 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u401))))
  | Base_dDiag.C_Check_OkC (dtb_u_u403) -> (match (((v_allocTelescopes Elab_dTypes.v_emptyCtx) Elab_dTypes.v_ecEmpty) dtb_u_u403) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u404; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u405 } -> (let dtb_u_u406 = ((B_dData_dList.v_append dtb_u_u404) Elab_dPrelude.v_preludeGlobals) in (Obj.repr ((fun (dtb_u_u411 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u414 = ((((((v_loadReplDecls_u_udirect dtb_u_u372) dtb_u_u373) dtb_u_u374) dtb_u_u379) (String.concat "" [dtb_u_u380; "\n"; dtb_u_u382; "\n"])) dtb_u_u411) in (let dtb_u_u416 = (match dtb_u_u414 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u418) -> (Base_dDiag.C_Check_ErrC (dtb_u_u418))
  | Base_dDiag.C_Check_OkC (dtb_u_u419) -> (match (((Elab_dDriver.v_elabProgramFullWith dtb_u_u405) dtb_u_u406) dtb_u_u419) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u420) -> (Base_dDiag.C_Check_ErrC (dtb_u_u420))
  | Base_dDiag.C_Check_OkC (dtb_u_u421) -> (let dtb_u_u422 = (Frontend_dAst.v_topNames dtb_u_u419) in (match (Elab_dDriver.v_ecOfProgram dtb_u_u421) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u423; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u424 } -> ((((v_inferEachType dtb_u_u381) dtb_u_u421) dtb_u_u423) dtb_u_u422)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u416))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u425) -> (let dtb_u_u427 = (Base_dDiag.C_Check_ErrC (dtb_u_u425)) in (Obj.repr ((fun (dtb_u_u428 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u427))))
  | _ -> failwith "DT: impossible branch"
))))

# 523 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtInferDefTypes_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (targets : string B_dData_dList.t_List) (defSource : string) _u_ueffTok -> (if ((B_dData_dList.v_length targets) = 0) then (let dtb_u_u384 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u384) else (let dtb_u_u386 = ((Frontend_dParser.v_parseSource "<repl>") defSource) in (match dtb_u_u386 with
  | Base_dDiag.C_Check_OkC (dtb_u_u387) -> (match dtb_u_u387 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u388; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u389; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u390; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u391; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u392; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u393; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u394 } -> (match dtb_u_u388 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u395) -> (let dtb_u_u397 = (Base_dDiag.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\228\184\141\230\148\175\230\140\129\230\168\161\229\157\151\230\150\135\228\187\182") in dtb_u_u397)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Driver_dDt_dAutoSig.v_aritiesOf targets) dtb_u_u391) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u399) -> (let dtb_u_u401 = (Base_dDiag.C_Check_ErrC (dtb_u_u399)) in dtb_u_u401)
  | Base_dDiag.C_Check_OkC (dtb_u_u403) -> (match (((v_allocTelescopes Elab_dTypes.v_emptyCtx) Elab_dTypes.v_ecEmpty) dtb_u_u403) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u404; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u405 } -> (let dtb_u_u406 = ((B_dData_dList.v_append dtb_u_u404) Elab_dPrelude.v_preludeGlobals) in (let dtb_u_u414 = ((((((v_loadReplDecls_u_udirect nFs) nEnv) nProcess) ctx) (String.concat "" [program; "\n"; defSource; "\n"])) _u_ueffTok) in (let dtb_u_u416 = (match dtb_u_u414 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u418) -> (Base_dDiag.C_Check_ErrC (dtb_u_u418))
  | Base_dDiag.C_Check_OkC (dtb_u_u419) -> (match (((Elab_dDriver.v_elabProgramFullWith dtb_u_u405) dtb_u_u406) dtb_u_u419) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u420) -> (Base_dDiag.C_Check_ErrC (dtb_u_u420))
  | Base_dDiag.C_Check_OkC (dtb_u_u421) -> (let dtb_u_u422 = (Frontend_dAst.v_topNames dtb_u_u419) in (match (Elab_dDriver.v_ecOfProgram dtb_u_u421) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u423; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u424 } -> ((((v_inferEachType targets) dtb_u_u421) dtb_u_u423) dtb_u_u422)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u416)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u425) -> (let dtb_u_u427 = (Base_dDiag.C_Check_ErrC (dtb_u_u425)) in dtb_u_u427)
  | _ -> failwith "DT: impossible branch"
))))

# 606 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtBindingTypes = (fun (dtb_u_u429 : string) (dtb_u_u430 : string) (dtb_u_u431 : string) (dtb_u_u436 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u437 : string) -> (Obj.repr ((fun (dtb_u_u442 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u445 = ((((((v_loadReplDecls_u_udirect dtb_u_u429) dtb_u_u430) dtb_u_u431) dtb_u_u436) dtb_u_u437) dtb_u_u442) in (let dtb_u_u447 = (match dtb_u_u445 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u449) -> (Base_dDiag.C_Check_ErrC (dtb_u_u449))
  | Base_dDiag.C_Check_OkC (dtb_u_u450) -> (match (Elab_dDriver.v_elabProgramFull dtb_u_u450) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u451) -> (Base_dDiag.C_Check_ErrC (dtb_u_u451))
  | Base_dDiag.C_Check_OkC (dtb_u_u452) -> (match (Elab_dDriver.v_ecOfProgram dtb_u_u452) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u453; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u454 } -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_map (fun (dtb_u_u455 : Elab_dTypes.t_DtDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName dtb_u_u455); B_dData_dTuple.f_Tuple2_t2_u1 = (Core_dTerm.v_showTypeSig (((Elab_dMeta.v_zonkTerm dtb_u_u453) 0) (Elab_dTypes.v_dtDefType dtb_u_u455))) })) (Elab_dTypes.v_dtProgDefs dtb_u_u452))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u447))))))

# 606 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtBindingTypes_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) _u_ueffTok -> (let dtb_u_u445 = ((((((v_loadReplDecls_u_udirect nFs) nEnv) nProcess) ctx) program) _u_ueffTok) in (let dtb_u_u447 = (match dtb_u_u445 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u449) -> (Base_dDiag.C_Check_ErrC (dtb_u_u449))
  | Base_dDiag.C_Check_OkC (dtb_u_u450) -> (match (Elab_dDriver.v_elabProgramFull dtb_u_u450) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u451) -> (Base_dDiag.C_Check_ErrC (dtb_u_u451))
  | Base_dDiag.C_Check_OkC (dtb_u_u452) -> (match (Elab_dDriver.v_ecOfProgram dtb_u_u452) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u453; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u454 } -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_map (fun (dtb_u_u455 : Elab_dTypes.t_DtDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName dtb_u_u455); B_dData_dTuple.f_Tuple2_t2_u1 = (Core_dTerm.v_showTypeSig (((Elab_dMeta.v_zonkTerm dtb_u_u453) 0) (Elab_dTypes.v_dtDefType dtb_u_u455))) })) (Elab_dTypes.v_dtProgDefs dtb_u_u452))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u447)))

# 623 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSource = (fun (dtb_u_u456 : string) (dtb_u_u457 : string) (dtb_u_u458 : string) (dtb_u_u463 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u464 : string) (dtb_u_u465 : string) -> (Obj.repr ((fun (dtb_u_u470 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u473 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u456) dtb_u_u463) dtb_u_u464) dtb_u_u465) dtb_u_u470) in (let dtb_u_u475 = (match dtb_u_u473 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u477) -> (Base_dDiag.C_Check_ErrC (dtb_u_u477))
  | Base_dDiag.C_Check_OkC (dtb_u_u478) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u463)) dtb_u_u478) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u479) -> (Base_dDiag.C_Check_ErrC (dtb_u_u479))
  | Base_dDiag.C_Check_OkC (dtb_u_u480) -> (Elab_dDriver.v_goalsOfProgram (Driver_dDt_dCore.v_dtProjectDecls (Driver_dDt_dCore.v_resolvedParts dtb_u_u480)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u475))))))

# 623 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u473 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u475 = (match dtb_u_u473 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u477) -> (Base_dDiag.C_Check_ErrC (dtb_u_u477))
  | Base_dDiag.C_Check_OkC (dtb_u_u478) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u478) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u479) -> (Base_dDiag.C_Check_ErrC (dtb_u_u479))
  | Base_dDiag.C_Check_OkC (dtb_u_u480) -> (Elab_dDriver.v_goalsOfProgram (Driver_dDt_dCore.v_dtProjectDecls (Driver_dDt_dCore.v_resolvedParts dtb_u_u480)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u475)))

# 637 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabSourceTolerant = (fun (dtb_u_u481 : string) (dtb_u_u482 : string) (dtb_u_u483 : string) (dtb_u_u488 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u489 : string) (dtb_u_u490 : string) -> (Obj.repr ((fun (dtb_u_u495 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u498 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u481) dtb_u_u488) dtb_u_u489) dtb_u_u490) dtb_u_u495) in (let dtb_u_u500 = (match dtb_u_u498 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u502) -> (Base_dDiag.C_Check_ErrC (dtb_u_u502))
  | Base_dDiag.C_Check_OkC (dtb_u_u503) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u488)) dtb_u_u503) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u504) -> (Base_dDiag.C_Check_ErrC (dtb_u_u504))
  | Base_dDiag.C_Check_OkC (dtb_u_u505) -> (Elab_dDriver.v_elabOfProgramTolerant (Driver_dDt_dCore.v_dtProjectDecls (Driver_dDt_dCore.v_resolvedParts dtb_u_u505)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u500))))))

# 637 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabSourceTolerant_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u498 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (let dtb_u_u500 = (match dtb_u_u498 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u502) -> (Base_dDiag.C_Check_ErrC (dtb_u_u502))
  | Base_dDiag.C_Check_OkC (dtb_u_u503) -> (match ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u503) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u504) -> (Base_dDiag.C_Check_ErrC (dtb_u_u504))
  | Base_dDiag.C_Check_OkC (dtb_u_u505) -> (Elab_dDriver.v_elabOfProgramTolerant (Driver_dDt_dCore.v_dtProjectDecls (Driver_dDt_dCore.v_resolvedParts dtb_u_u505)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u500)))

# 650 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceTolerant = (fun (dtb_u_u506 : string) (dtb_u_u507 : string) (dtb_u_u508 : string) (dtb_u_u513 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u514 : string) (dtb_u_u515 : string) -> (Obj.repr ((fun (dtb_u_u520 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u523 = (((((((v_dtElabSourceTolerant_u_udirect dtb_u_u506) dtb_u_u507) dtb_u_u508) dtb_u_u513) dtb_u_u514) dtb_u_u515) dtb_u_u520) in (let dtb_u_u525 = (match dtb_u_u523 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u527) -> (Base_dDiag.C_Check_ErrC (dtb_u_u527))
  | Base_dDiag.C_Check_OkC (dtb_u_u528) -> (Base_dDiag.C_Check_OkC ((dtb_u_u528).Elab_dDriver.f_DtElabInfo_dtElabGoals))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u525))))))

# 650 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceTolerant_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u523 = (((((((v_dtElabSourceTolerant_u_udirect nFs) nEnv) nProcess) ctx) label) source) _u_ueffTok) in (let dtb_u_u525 = (match dtb_u_u523 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u527) -> (Base_dDiag.C_Check_ErrC (dtb_u_u527))
  | Base_dDiag.C_Check_OkC (dtb_u_u528) -> (Base_dDiag.C_Check_OkC ((dtb_u_u528).Elab_dDriver.f_DtElabInfo_dtElabGoals))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u525)))

# 703 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsIncremental = (fun (dtb_u_u529 : string) (dtb_u_u530 : string) (dtb_u_u531 : string) (dtb_u_u536 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u537 : t_CheckTarget) (dtb_u_u538 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u539 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u540 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u538)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u539))) in (let dtb_u_u541 = ((B_dData_dList.v_append dtb_u_u538) dtb_u_u539) in (Obj.repr ((fun (dtb_u_u546 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u549 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u546) in (let dtb_u_u555 = Obj.obj ((match dtb_u_u537 with
  | C_CheckTarget_TargetEntry (dtb_u_u557) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded dtb_u_u529) dtb_u_u536) dtb_u_u557) dtb_u_u540)
  | C_CheckTarget_TargetEntryNoExports (dtb_u_u558) -> ((((Loader_dFlatten.v_loadProjectWithPreloadedNoExports dtb_u_u529) dtb_u_u536) dtb_u_u558) dtb_u_u540)
  | C_CheckTarget_TargetModules (dtb_u_u559) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded dtb_u_u529) dtb_u_u536) dtb_u_u559) dtb_u_u540)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u560 = (dtb_u_u555 dtb_u_u546) in (match dtb_u_u560 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u561) -> (let dtb_u_u563 = (Base_dDiag.C_Check_ErrC (dtb_u_u561)) in dtb_u_u563)
  | Base_dDiag.C_Check_OkC (dtb_u_u565) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u536)) dtb_u_u565) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u566; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u567 } -> (let dtb_u_u575 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u546) in (let dtb_u_u577 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u536)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u541) dtb_u_u567)) dtb_u_u566) in dtb_u_u577))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 703 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u540 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u541 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u549 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u555 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u557) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded nFs) ctx) dtb_u_u557) dtb_u_u540)
  | C_CheckTarget_TargetEntryNoExports (dtb_u_u558) -> ((((Loader_dFlatten.v_loadProjectWithPreloadedNoExports nFs) ctx) dtb_u_u558) dtb_u_u540)
  | C_CheckTarget_TargetModules (dtb_u_u559) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded nFs) ctx) dtb_u_u559) dtb_u_u540)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u560 = (dtb_u_u555 _u_ueffTok) in (match dtb_u_u560 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u561) -> (let dtb_u_u563 = (Base_dDiag.C_Check_ErrC (dtb_u_u561)) in dtb_u_u563)
  | Base_dDiag.C_Check_OkC (dtb_u_u565) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u565) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u566; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u567 } -> (let dtb_u_u575 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u577 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u541) dtb_u_u567)) dtb_u_u566) in dtb_u_u577))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 727 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabFullWithPrepared = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (termRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Elab_dRecords.v_prepareDeclsWithRecords termRecords) ((Elab_dDriver.v_maybeAddHasFieldInstances startGlobals) decls))) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__169; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__170 } -> ((Base_dCommon.v_bind (Elab_dDerive.v_expandDerivings dtb__170)) (fun (ds2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((((Elab_dDriver.v_elabProgramGoWithAux startEc) startGlobals) dtb__169) (Driver_dOwner.v_terminationContext preparedAux)) ds2)))
  | _ -> failwith "DT: impossible branch"
))))

# 387 "Vuna/Compiler/Driver/Dt.vuna"
let v_replCheckPartsAux = (fun (start : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (pkgName : string) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) -> (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let oursOnly = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let ownDecls = ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) oursOnly) in (let sourceDecls = ((B_dData_dList.v_append ownDecls) (B_dData_dTuple_dOps.v_firstOf parts)) in (let key = (((Driver_dDt_dAux.v_dtAuxKey pkgName) ifaces) B_dData_dList.C_List_Nil) in (let cacheable = ((B_dData_dList.v_length ifaces) > 0) in (let cachedDecls = (if cacheable then ((Driver_dDt_dAux.v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let prepared = (match cachedDecls with
  | B_dData_dMaybe.C_Maybe_Just (dtb__171) -> (Base_dDiag.C_Check_OkC ((dtb__171).Driver_dDt_dAux.f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces)))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (Driver_dDt_dCore.v_splitReplExpr sourceDecls)) (fun (p : (Frontend_dAst.t_Decl B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf start)) (B_dData_dTuple_dOps.v_secondOf start)) termRecords) preparedAux) (B_dData_dTuple_dOps.v_firstOf p))) (fun (prog : Elab_dTypes.t_DtProgram) -> (let depDatas = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps) in (let depDefs = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps) in (let depGlobals = ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) deps) in (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append depDatas) (Elab_dTypes.v_dtProgDatas prog)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append depDefs) (Elab_dTypes.v_dtProgDefs prog)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append depGlobals) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = assembled; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) }; B_dData_dTuple.f_Tuple2_t2_u1 = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ Driver_dDt_dAux.f_AuxCache_auxCacheKey = key; Driver_dDt_dAux.f_AuxCache_auxCacheDecls = preparedAux; Driver_dDt_dAux.f_AuxCache_auxCacheStart = { B_dData_dTuple.f_Tuple2_t2_u0 = Elab_dTypes.v_ecEmpty; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }; Driver_dDt_dAux.f_AuxCache_auxCacheDepCps = B_dData_dList.C_List_Nil; Driver_dDt_dAux.f_AuxCache_auxCacheCleanCps = B_dData_dList.C_List_Nil })) else B_dData_dMaybe.C_Maybe_Nothing) }))))))))))))))))))))))

# 431 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux = (fun (dtb_u_u612 : string) (dtb_u_u613 : string) (dtb_u_u614 : string) (dtb_u_u615 : string) (dtb_u_u616 : string) (dtb_u_u623 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u624 : string) (dtb_u_u625 : string) (dtb_u_u626 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u627 : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u628 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u626)))) else 0) in (let dtb_u_u629 = (String.concat "" [dtb_u_u624; "\n"; Driver_dDt_dCore.v_replExprName; " = "; dtb_u_u625; "\n"]) in (Obj.repr ((fun (dtb_u_u634 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u637 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect dtb_u_u612) dtb_u_u623) "<repl>") dtb_u_u629) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u626)) dtb_u_u634) in (match dtb_u_u637 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u638) -> (let dtb_u_u640 = (Base_dDiag.C_Check_ErrC (dtb_u_u638)) in dtb_u_u640)
  | Base_dDiag.C_Check_OkC (dtb_u_u642) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u623)) dtb_u_u642) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u643; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u644 } -> (let dtb_u_u645 = (((Driver_dDt_dMaterialize.v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u623)) dtb_u_u644) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u626)) in (let dtb_u_u646 = (if ((B_dData_dList.v_length dtb_u_u645) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u645))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u645) = 0) then (let dtb_u_u648 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u623)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u626) dtb_u_u644)) dtb_u_u643) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u650) -> (Base_dDiag.C_Check_ErrC (dtb_u_u650))
  | Base_dDiag.C_Check_OkC (dtb_u_u651) -> (let dtb_u_u652 = (Driver_dDt_dElabStart.v_depProgramsOf (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u623)) (Driver_dDt_dCore.v_resolvedParts dtb_u_u651)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u626))) in ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u652)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u623)) dtb_u_u652) (Driver_dDt_dCore.v_resolvedParts dtb_u_u651)) dtb_u_u626) dtb_u_u627))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u648) else (let dtb_u_u660 = (((((((v_replProgramFull_u_udirect dtb_u_u612) dtb_u_u613) dtb_u_u614) dtb_u_u623) dtb_u_u624) dtb_u_u625) dtb_u_u634) in (let dtb_u_u662 = (match dtb_u_u660 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u664) -> (Base_dDiag.C_Check_ErrC (dtb_u_u664))
  | Base_dDiag.C_Check_OkC (dtb_u_u665) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u665; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u627 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u662)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))

# 431 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfacesAux_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u628 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=repl modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u629 = (String.concat "" [program; "\n"; Driver_dDt_dCore.v_replExprName; " = "; exprSource; "\n"]) in (let dtb_u_u637 = ((((((Loader_dFlatten.v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) "<repl>") dtb_u_u629) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u637 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u638) -> (let dtb_u_u640 = (Base_dDiag.C_Check_ErrC (dtb_u_u638)) in dtb_u_u640)
  | Base_dDiag.C_Check_OkC (dtb_u_u642) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u642) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u643; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u644 } -> (let dtb_u_u645 = (((Driver_dDt_dMaterialize.v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u644) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ifaces)) in (let dtb_u_u646 = (if ((B_dData_dList.v_length dtb_u_u645) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=repl missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u645))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u645) = 0) then (let dtb_u_u648 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((Driver_dDt_dMaterialize.v_preloadKeepOf ifaces) dtb_u_u644)) dtb_u_u643) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u650) -> (Base_dDiag.C_Check_ErrC (dtb_u_u650))
  | Base_dDiag.C_Check_OkC (dtb_u_u651) -> (let dtb_u_u652 = (Driver_dDt_dElabStart.v_depProgramsOf (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Driver_dDt_dCore.v_resolvedParts dtb_u_u651)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in ((((((v_replCheckPartsAux (Driver_dDt_dElabStart.v_depStartOf dtb_u_u652)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u652) (Driver_dDt_dCore.v_resolvedParts dtb_u_u651)) ifaces) cache))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u648) else (let dtb_u_u660 = (((((((v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u662 = (match dtb_u_u660 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u664) -> (Base_dDiag.C_Check_ErrC (dtb_u_u664))
  | Base_dDiag.C_Check_OkC (dtb_u_u665) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u665; B_dData_dTuple.f_Tuple2_t2_u1 = cache }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u662)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 420 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces = (fun (dtb_u_u666 : string) (dtb_u_u667 : string) (dtb_u_u668 : string) (dtb_u_u669 : string) (dtb_u_u670 : string) (dtb_u_u677 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u678 : string) (dtb_u_u679 : string) (dtb_u_u680 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u685 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u688 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u666) dtb_u_u667) dtb_u_u668) dtb_u_u669) dtb_u_u670) dtb_u_u677) dtb_u_u678) dtb_u_u679) dtb_u_u680) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u685) in (let dtb_u_u690 = (match dtb_u_u688 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u692) -> (Base_dDiag.C_Check_ErrC (dtb_u_u692))
  | Base_dDiag.C_Check_OkC (dtb_u_u693) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u693)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u690))))))

# 420 "Vuna/Compiler/Driver/Dt.vuna"
let v_replProgramWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u688 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok) in (let dtb_u_u690 = (match dtb_u_u688 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u692) -> (Base_dDiag.C_Check_ErrC (dtb_u_u692))
  | Base_dDiag.C_Check_OkC (dtb_u_u693) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u693)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u690)))

# 465 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache = (fun (dtb_u_u694 : string) (dtb_u_u695 : string) (dtb_u_u696 : string) (dtb_u_u697 : string) (dtb_u_u698 : string) (dtb_u_u705 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u706 : string) (dtb_u_u707 : string) (dtb_u_u708 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u709 : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u714 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u717 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u694) dtb_u_u695) dtb_u_u696) dtb_u_u697) dtb_u_u698) dtb_u_u705) dtb_u_u706) dtb_u_u707) dtb_u_u708) dtb_u_u709) dtb_u_u714) in (let dtb_u_u719 = (match dtb_u_u717 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u721) -> (Base_dDiag.C_Check_ErrC (dtb_u_u721))
  | Base_dDiag.C_Check_OkC (dtb_u_u722) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u722))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u722))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u723) -> (Base_dDiag.C_Check_ErrC (dtb_u_u723))
  | Base_dDiag.C_Check_OkC (dtb_u_u724) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u724; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u722) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u719))))))

# 465 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u717 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u719 = (match dtb_u_u717 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u721) -> (Base_dDiag.C_Check_ErrC (dtb_u_u721))
  | Base_dDiag.C_Check_OkC (dtb_u_u722) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u722))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u722))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u723) -> (Base_dDiag.C_Check_ErrC (dtb_u_u723))
  | Base_dDiag.C_Check_OkC (dtb_u_u724) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u724; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u722) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u719)))

# 478 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache = (fun (dtb_u_u725 : string) (dtb_u_u726 : string) (dtb_u_u727 : string) (dtb_u_u728 : string) (dtb_u_u729 : string) (dtb_u_u736 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u737 : string) (dtb_u_u738 : string) (dtb_u_u739 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u740 : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u745 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u748 = (((((((((((v_replProgramWithIfacesAux_u_udirect dtb_u_u725) dtb_u_u726) dtb_u_u727) dtb_u_u728) dtb_u_u729) dtb_u_u736) dtb_u_u737) dtb_u_u738) dtb_u_u739) dtb_u_u740) dtb_u_u745) in (let dtb_u_u750 = (match dtb_u_u748 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u752) -> (Base_dDiag.C_Check_ErrC (dtb_u_u752))
  | Base_dDiag.C_Check_OkC (dtb_u_u753) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u753))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u753))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u754) -> (Base_dDiag.C_Check_ErrC (dtb_u_u754))
  | Base_dDiag.C_Check_OkC (dtb_u_u755) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u755; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u753) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u750))))))

# 478 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u748 = (((((((((((v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u750 = (match dtb_u_u748 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u752) -> (Base_dDiag.C_Check_ErrC (dtb_u_u752))
  | Base_dDiag.C_Check_OkC (dtb_u_u753) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u753))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u753))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u754) -> (Base_dDiag.C_Check_ErrC (dtb_u_u754))
  | Base_dDiag.C_Check_OkC (dtb_u_u755) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u755; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u753) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u750)))

# 491 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces = (fun (dtb_u_u756 : string) (dtb_u_u757 : string) (dtb_u_u758 : string) (dtb_u_u759 : string) (dtb_u_u760 : string) (dtb_u_u767 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u768 : string) (dtb_u_u769 : string) (dtb_u_u770 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u775 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u778 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u756) dtb_u_u757) dtb_u_u758) dtb_u_u759) dtb_u_u760) dtb_u_u767) dtb_u_u768) dtb_u_u769) dtb_u_u770) dtb_u_u775) in (let dtb_u_u780 = (match dtb_u_u778 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u782) -> (Base_dDiag.C_Check_ErrC (dtb_u_u782))
  | Base_dDiag.C_Check_OkC (dtb_u_u783) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u783)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u783))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u780))))))

# 491 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprInfoWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u778 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u780 = (match dtb_u_u778 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u782) -> (Base_dDiag.C_Check_ErrC (dtb_u_u782))
  | Base_dDiag.C_Check_OkC (dtb_u_u783) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u783)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u783))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u780)))

# 501 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces = (fun (dtb_u_u784 : string) (dtb_u_u785 : string) (dtb_u_u786 : string) (dtb_u_u787 : string) (dtb_u_u788 : string) (dtb_u_u795 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u796 : string) (dtb_u_u797 : string) (dtb_u_u798 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u803 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u806 = ((((((((((v_replProgramWithIfaces_u_udirect dtb_u_u784) dtb_u_u785) dtb_u_u786) dtb_u_u787) dtb_u_u788) dtb_u_u795) dtb_u_u796) dtb_u_u797) dtb_u_u798) dtb_u_u803) in (let dtb_u_u808 = (match dtb_u_u806 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u810) -> (Base_dDiag.C_Check_ErrC (dtb_u_u810))
  | Base_dDiag.C_Check_OkC (dtb_u_u811) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u811)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u811))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u808))))))

# 501 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalExprWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u806 = ((((((((((v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u808 = (match dtb_u_u806 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u810) -> (Base_dDiag.C_Check_ErrC (dtb_u_u810))
  | Base_dDiag.C_Check_OkC (dtb_u_u811) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u811)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u811))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u808)))

# 660 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckOursParts = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : Loader_dFlatten.t_ResolvedProject) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let loaderWarns = (resolved).Loader_dFlatten.f_ResolvedProject_rpWarnings in (let ownDecls = (resolved).Loader_dFlatten.f_ResolvedProject_rpDecls in (let ownModules = (resolved).Loader_dFlatten.f_ResolvedProject_rpModules in (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder ownModules) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dDt_dSeal.v_sealModule) ours)) ownDecls) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let preparedAux = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces) in (let start = (Driver_dDt_dElabStart.v_depStartOf deps) in ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf start)) (B_dData_dTuple_dOps.v_secondOf start)) termRecords) preparedAux) decls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas prog)) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.check") (fun (_u : int) -> (((Driver_dDt_dCore.v_checkDtProgramOf allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))))) (fun (_u : int) -> (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = warns; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = prog; f_CheckedPackage_checkedModules = ownModules; f_CheckedPackage_checkedEntryDecls = ownDecls; f_CheckedPackage_checkedInherited = (Driver_dDt_dCore.v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = warns } })))))))))))))))))))

# 358 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces = (fun (dtb_u_u832 : string) (dtb_u_u833 : string) (dtb_u_u834 : string) (dtb_u_u839 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u840 : string) (dtb_u_u841 : string) (dtb_u_u842 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u843 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u842)))) else 0) in (Obj.repr ((fun (dtb_u_u848 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u851 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u832) dtb_u_u839) dtb_u_u840) dtb_u_u841) (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u842)) dtb_u_u848) in (match dtb_u_u851 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u852) -> (let dtb_u_u854 = (Base_dDiag.C_Check_ErrC (dtb_u_u852)) in dtb_u_u854)
  | Base_dDiag.C_Check_OkC (dtb_u_u856) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u839)) dtb_u_u856) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u857; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u858 } -> (let dtb_u_u859 = (((Driver_dDt_dMaterialize.v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u839)) dtb_u_u858) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u842)) in (let dtb_u_u860 = (if ((B_dData_dList.v_length dtb_u_u859) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u859))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u859) = 0) then (let dtb_u_u862 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u839)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u842) dtb_u_u858)) dtb_u_u857) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u864) -> (Base_dDiag.C_Check_ErrC (dtb_u_u864))
  | Base_dDiag.C_Check_OkC (dtb_u_u865) -> (let dtb_u_u866 = (Driver_dDt_dElabStart.v_depProgramsOf (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u839)) (Driver_dDt_dCore.v_resolvedParts dtb_u_u865)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u842))) in (match ((((v_dtCheckOursParts dtb_u_u839) dtb_u_u865) dtb_u_u866) dtb_u_u842) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u867) -> (Base_dDiag.C_Check_ErrC (dtb_u_u867))
  | Base_dDiag.C_Check_OkC (dtb_u_u868) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u868)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u862) else ((Obj.magic ((((((v_dtCheckSource dtb_u_u832) dtb_u_u833) dtb_u_u834) dtb_u_u839) dtb_u_u840) dtb_u_u841)) dtb_u_u848))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 358 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u843 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-source=check modules=" ^ (string_of_int (B_dData_dList.v_length ifaces)))) else 0) in (let dtb_u_u851 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces)) _u_ueffTok) in (match dtb_u_u851 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u852) -> (let dtb_u_u854 = (Base_dDiag.C_Check_ErrC (dtb_u_u852)) in dtb_u_u854)
  | Base_dDiag.C_Check_OkC (dtb_u_u856) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u856) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u857; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u858 } -> (let dtb_u_u859 = (((Driver_dDt_dMaterialize.v_missingDepModules (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u858) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ifaces)) in (let dtb_u_u860 = (if ((B_dData_dList.v_length dtb_u_u859) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u859))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u859) = 0) then (let dtb_u_u862 = (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((Driver_dDt_dMaterialize.v_preloadKeepOf ifaces) dtb_u_u858)) dtb_u_u857) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u864) -> (Base_dDiag.C_Check_ErrC (dtb_u_u864))
  | Base_dDiag.C_Check_OkC (dtb_u_u865) -> (let dtb_u_u866 = (Driver_dDt_dElabStart.v_depProgramsOf (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Driver_dDt_dCore.v_resolvedParts dtb_u_u865)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in (match ((((v_dtCheckOursParts ctx) dtb_u_u865) dtb_u_u866) ifaces) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u867) -> (Base_dDiag.C_Check_ErrC (dtb_u_u867))
  | Base_dDiag.C_Check_OkC (dtb_u_u868) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u868)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u862) else ((Obj.magic ((((((v_dtCheckSource nFs) nEnv) nProcess) ctx) label) source)) _u_ueffTok))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 738 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedOfCore = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage B_dData_dMaybe.t_Maybe, Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__218; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__219; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__220 } -> dtb__219
  | _ -> failwith "DT: impossible branch"
))

# 770 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalSetup = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : Loader_dFlatten.t_ResolvedProject) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) -> (let parts = (Driver_dDt_dCore.v_resolvedParts resolved) in (let loaderWarns = (Driver_dDt_dCore.v_resolvedWarns resolved) in (let pkgName = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let modules = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let ours = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkgName))) modules) in (let cleanNames = (Driver_dIface.v_moduleNamesOf cleanIfaces) in (let dirtyOurs = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) cleanNames)) false))) ours) in (let decls = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dDt_dSeal.v_sealModule) dirtyOurs)) (B_dData_dTuple_dOps.v_firstOf parts)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.clean") (B_dData_dList.v_length cleanIfaces)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.dirty") (B_dData_dList.v_length dirtyOurs)) in (let _u = ((Base_dObs.v_obsCounter "vuna.elab.incr.decls") (B_dData_dList.v_length decls)) in (let termRecords = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in (let key = (((Driver_dDt_dAux.v_dtAuxKey pkgName) depIfaces) cleanIfaces) in (let cacheable = ((bi_natAdd (B_dData_dList.v_length depIfaces) (B_dData_dList.v_length cleanIfaces)) > 0) in (let hit = (if cacheable then ((Driver_dDt_dAux.v_dtAuxOfCache key) cache) else B_dData_dMaybe.C_Maybe_Nothing) in (let depCps = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__224) -> (dtb__224).Driver_dDt_dAux.f_AuxCache_auxCacheDepCps
  | B_dData_dMaybe.C_Maybe_Nothing -> (Driver_dDt_dElabStart.v_depProgramsOf depIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let cleanCps = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__223) -> (dtb__223).Driver_dDt_dAux.f_AuxCache_auxCacheCleanCps
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_map Driver_dIface.v_msCachedOf) cleanIfaces)
  | _ -> failwith "DT: impossible branch"
) in (let ifacePrepared = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ((B_dData_dList.v_append depIfaces) cleanIfaces)) in (let start = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__222) -> (dtb__222).Driver_dDt_dAux.f_AuxCache_auxCacheStart
  | B_dData_dMaybe.C_Maybe_Nothing -> (Driver_dDt_dElabStart.v_depStartOf ((B_dData_dList.v_append depCps) cleanCps))
  | _ -> failwith "DT: impossible branch"
) in (let prepared = (match hit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__221) -> (Base_dDiag.C_Check_OkC ((dtb__221).Driver_dDt_dAux.f_AuxCache_auxCacheDecls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (ifacePrepared))
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind prepared) (fun (preparedAux : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let next = (if cacheable then (B_dData_dMaybe.C_Maybe_Just ({ Driver_dDt_dAux.f_AuxCache_auxCacheKey = key; Driver_dDt_dAux.f_AuxCache_auxCacheDecls = preparedAux; Driver_dDt_dAux.f_AuxCache_auxCacheStart = start; Driver_dDt_dAux.f_AuxCache_auxCacheDepCps = depCps; Driver_dDt_dAux.f_AuxCache_auxCacheCleanCps = cleanCps })) else B_dData_dMaybe.C_Maybe_Nothing) in (Base_dDiag.C_Check_OkC ({ f_DtIncrSetup_dsStartEc = (B_dData_dTuple_dOps.v_firstOf start); f_DtIncrSetup_dsStartGlobals = (B_dData_dTuple_dOps.v_secondOf start); f_DtIncrSetup_dsTermRecords = termRecords; f_DtIncrSetup_dsPrepared = preparedAux; f_DtIncrSetup_dsDecls = decls; f_DtIncrSetup_dsWarns = loaderWarns; f_DtIncrSetup_dsDepCps = depCps; f_DtIncrSetup_dsCleanCps = cleanCps; f_DtIncrSetup_dsNext = next }))))))))))))))))))))))))))

# 833 "Vuna/Compiler/Driver/Dt.vuna"
let v_incrementalUnusedWarns = (fun (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc4 : string B_dData_dMaybe.t_Maybe) (mc5 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__225) -> ((B_dData_dList.v_filter (fun (d : Base_dDiag.t_Diagnostic) -> ((Base_dDiag.v_diagFileOf d) = dtb__225))) (((((Driver_dDt_dWarn.v_unusedWarns mc0) mc1) mc2) mc3) mc5))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 839 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabIncrementalCore = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : Loader_dFlatten.t_ResolvedProject) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.setup") (fun (_u : int) -> (((((v_dtIncrementalSetup ctx) resolved) depIfaces) cleanIfaces) cache)))) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.lsp.goals.elab") (fun (_u : int) -> ((((Elab_dDriver.v_elabInfoWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsDecls)))) (fun (info : Elab_dDriver.t_DtElabInfo) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = info; B_dData_dTuple.f_Tuple2_t2_u1 = (s).f_DtIncrSetup_dsNext })))))))

# 852 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFinishPackageScoped = (fun (loaderWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (next : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) -> (let assembled = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) cleanCps)) (Elab_dTypes.v_dtProgDefs prog))); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals prog); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = (Driver_dDt_dElabStart.v_dedupGlobals ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedGlobals) cleanCps)) (Elab_dTypes.v_dtProgGlobals prog))); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts prog); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses prog); Elab_dTypes.f_DtProgram_dtProgNext = (prog).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (prog).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings prog) } in (let warns = ((B_dData_dList.v_append loaderWarns) (Elab_dTypes.v_dtProgWarnings prog)) in (let checked = { f_CheckedPackage_checkedProgram = assembled; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf parts); f_CheckedPackage_checkedInherited = (Driver_dDt_dCore.v_cachedNamesOf depCps); f_CheckedPackage_checkedWarnings = warns } in (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in ((Base_dCommon.v_bind (((Driver_dDt_dCore.v_dtCheckScoped allDatas) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just (checked)); B_dData_dTuple.f_Tuple2_t2_u1 = next })))))))))

# 878 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtFinishScoped = (fun (depCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (cleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (cache : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) -> (let allDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) depCps)) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) cleanCps)) (Elab_dTypes.v_dtProgDatas prog))) in (let newDefs = (Elab_dTypes.v_dtProgDefs prog) in ((Base_dCommon.v_bind (((Driver_dDt_dCore.v_dtCheckScoped allDatas) newDefs) (Elab_dTypes.v_dtProgGlobals prog))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = cache })))))))

# 817 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalCheckedCore = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : Loader_dFlatten.t_ResolvedProject) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind (((((v_dtIncrementalSetup ctx) resolved) depIfaces) cleanIfaces) cache)) (fun (s : t_DtIncrSetup) -> ((Base_dCommon.v_bind (((((v_dtElabFullWithPrepared (s).f_DtIncrSetup_dsStartEc) (s).f_DtIncrSetup_dsStartGlobals) (s).f_DtIncrSetup_dsTermRecords) (s).f_DtIncrSetup_dsPrepared) (s).f_DtIncrSetup_dsDecls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let warns = ((B_dData_dList.v_append (s).f_DtIncrSetup_dsWarns) ((B_dData_dList.v_append (Elab_dTypes.v_dtProgWarnings prog)) ((((((v_incrementalUnusedWarns ctx) (Driver_dDt_dCore.v_resolvedModules resolved)) (Driver_dDt_dCore.v_instSymsOf prog)) (Elab_dTypes.v_dtProgDatas prog)) unusedFile) (Elab_dTypes.v_dtProgDefs prog)))) in ((Base_dCommon.v_bind (if needPackage then ((((((v_dtFinishPackageScoped (s).f_DtIncrSetup_dsWarns) (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (Driver_dDt_dCore.v_resolvedParts resolved)) (s).f_DtIncrSetup_dsNext) else ((((v_dtFinishScoped (s).f_DtIncrSetup_dsDepCps) (s).f_DtIncrSetup_dsCleanCps) prog) (s).f_DtIncrSetup_dsNext))) (fun (r : (t_CheckedPackage B_dData_dMaybe.t_Maybe, Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = warns; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf r); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf r) }))))))))))

# 741 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtIncrementalChecked = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (resolved : Loader_dFlatten.t_ResolvedProject) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((((v_dtIncrementalCheckedCore ctx) resolved) depIfaces) cleanIfaces) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing)) (fun (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage B_dData_dMaybe.t_Maybe, Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3) -> (match (v_checkedOfCore r) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__226) -> (Base_dDiag.C_Check_OkC (dtb__226))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "incremental check produced no package")
  | _ -> failwith "DT: impossible branch"
))))

# 908 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith = (fun (dtb_u_u958 : string) (dtb_u_u959 : string) (dtb_u_u960 : string) (dtb_u_u961 : string) (dtb_u_u962 : string) (dtb_u_u969 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u970 : string) (dtb_u_u971 : string) (dtb_u_u972 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u973 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u974 : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) (dtb_u_u975 : bool) (dtb_u_u976 : string B_dData_dMaybe.t_Maybe) -> (let dtb_u_u977 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u969) in (let dtb_u_u978 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u972)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u973))) in (let dtb_u_u979 = ((B_dData_dList.v_append dtb_u_u972) dtb_u_u973) in (Obj.repr ((fun (dtb_u_u984 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u987 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u958) dtb_u_u969) dtb_u_u970) dtb_u_u971) dtb_u_u978) dtb_u_u984) in (let dtb_u_u989 = (match dtb_u_u987 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u991) -> (Base_dDiag.C_Check_ErrC (dtb_u_u991))
  | Base_dDiag.C_Check_OkC (dtb_u_u992) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports dtb_u_u977) dtb_u_u992) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u993; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u994 } -> (let dtb_u_u995 = (((Driver_dDt_dMaterialize.v_missingDepModules dtb_u_u977) dtb_u_u994) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u979)) in (let dtb_u_u996 = (if ((B_dData_dList.v_length dtb_u_u995) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u995))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u995) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = false; B_dData_dTuple.f_Tuple4_t4_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple4_t4_u2 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u974 })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u969)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u979) dtb_u_u994)) dtb_u_u993) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u997) -> (Base_dDiag.C_Check_ErrC (dtb_u_u997))
  | Base_dDiag.C_Check_OkC (dtb_u_u998) -> (let dtb_u_u999 = (((((((v_dtIncrementalCheckedCore dtb_u_u969) dtb_u_u998) (((Driver_dDt_dMaterialize.v_materializedDeps dtb_u_u977) (Driver_dDt_dCore.v_resolvedParts dtb_u_u998)) dtb_u_u972)) (((Driver_dDt_dMaterialize.v_materializedOwn dtb_u_u977) (Driver_dDt_dCore.v_resolvedParts dtb_u_u998)) dtb_u_u973)) dtb_u_u974) dtb_u_u975) dtb_u_u976) in (match dtb_u_u999 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1000) -> (match dtb_u_u1000 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1001; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1002; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1003 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = true; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1001; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1002; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1003 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1004) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1004))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u989)))))))))

# 908 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncrementalWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) (unusedFile : string B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u977 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u978 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u979 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u987 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u978) _u_ueffTok) in (let dtb_u_u989 = (match dtb_u_u987 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u991) -> (Base_dDiag.C_Check_ErrC (dtb_u_u991))
  | Base_dDiag.C_Check_OkC (dtb_u_u992) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports dtb_u_u977) dtb_u_u992) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u993; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u994 } -> (let dtb_u_u995 = (((Driver_dDt_dMaterialize.v_missingDepModules dtb_u_u977) dtb_u_u994) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u979)) in (let dtb_u_u996 = (if ((B_dData_dList.v_length dtb_u_u995) > 0) then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Dt") ("iface-fallback=check-incremental missing=" ^ ((B_dData_dString.v_join ",") dtb_u_u995))) else 0) else 0) in (if ((B_dData_dList.v_length dtb_u_u995) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = false; B_dData_dTuple.f_Tuple4_t4_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple4_t4_u2 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple4_t4_u3 = cache })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u979) dtb_u_u994)) dtb_u_u993) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u997) -> (Base_dDiag.C_Check_ErrC (dtb_u_u997))
  | Base_dDiag.C_Check_OkC (dtb_u_u998) -> (let dtb_u_u999 = (((((((v_dtIncrementalCheckedCore ctx) dtb_u_u998) (((Driver_dDt_dMaterialize.v_materializedDeps dtb_u_u977) (Driver_dDt_dCore.v_resolvedParts dtb_u_u998)) depIfaces)) (((Driver_dDt_dMaterialize.v_materializedOwn dtb_u_u977) (Driver_dDt_dCore.v_resolvedParts dtb_u_u998)) cleanIfaces)) cache) needPackage) unusedFile) in (match dtb_u_u999 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1000) -> (match dtb_u_u1000 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1001; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1002; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1003 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple4_t4_u0 = true; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1001; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1002; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1003 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1004) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1004))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u989))))))

# 897 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing))

# 897 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) (needPackage : bool) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) needPackage) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok))

# 904 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) -> (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label))))

# 904 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckEntrySourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic (((((((((((((v_dtCheckSourceIncrementalWith nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) cleanIfaces) cache) false) (B_dData_dMaybe.C_Maybe_Just (label)))) _u_ueffTok))

# 940 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabSourceIncremental = (fun (dtb_u_u1040 : string) (dtb_u_u1041 : string) (dtb_u_u1042 : string) (dtb_u_u1047 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1048 : string) (dtb_u_u1049 : string) (dtb_u_u1050 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1051 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1052 : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1053 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1047) in (let dtb_u_u1054 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1050)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) dtb_u_u1051))) in (let dtb_u_u1055 = ((B_dData_dList.v_append dtb_u_u1050) dtb_u_u1051) in (Obj.repr ((fun (dtb_u_u1060 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1063 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect dtb_u_u1040) dtb_u_u1047) dtb_u_u1048) dtb_u_u1049) dtb_u_u1054) dtb_u_u1060) in (let dtb_u_u1065 = (match dtb_u_u1063 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1067) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1067))
  | Base_dDiag.C_Check_OkC (dtb_u_u1068) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports dtb_u_u1053) dtb_u_u1068) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1069; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1070 } -> (let dtb_u_u1071 = (((Driver_dDt_dMaterialize.v_missingDepModules dtb_u_u1053) dtb_u_u1070) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1055)) in (let dtb_u_u1072 = (if ((B_dData_dList.v_length dtb_u_u1071) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1071) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = false; B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dDriver.v_dtElabInfoEmpty; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1052 })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1047)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u1055) dtb_u_u1070)) dtb_u_u1069) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1073) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1073))
  | Base_dDiag.C_Check_OkC (dtb_u_u1074) -> (match (((((v_dtElabIncrementalCore dtb_u_u1047) dtb_u_u1074) (((Driver_dDt_dMaterialize.v_materializedDeps dtb_u_u1053) (Driver_dDt_dCore.v_resolvedParts dtb_u_u1074)) dtb_u_u1050)) (((Driver_dDt_dMaterialize.v_materializedOwn dtb_u_u1053) (Driver_dDt_dCore.v_resolvedParts dtb_u_u1074)) dtb_u_u1051)) dtb_u_u1052) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1075) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1075))
  | Base_dDiag.C_Check_OkC (dtb_u_u1076) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = true; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1076); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1076) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1065)))))))))

# 940 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtElabSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1053 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1054 = ((B_dData_dList.v_append (Driver_dDt_dElabStart.v_modulesOfIfaces depIfaces)) (B_dData_dList.v_reverse ((B_dData_dList.v_map Driver_dDt_dElabStart.v_moduleOfIface) cleanIfaces))) in (let dtb_u_u1055 = ((B_dData_dList.v_append depIfaces) cleanIfaces) in (let dtb_u_u1063 = ((((((Loader_dFlatten.v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) dtb_u_u1054) _u_ueffTok) in (let dtb_u_u1065 = (match dtb_u_u1063 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1067) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1067))
  | Base_dDiag.C_Check_OkC (dtb_u_u1068) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports dtb_u_u1053) dtb_u_u1068) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1069; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1070 } -> (let dtb_u_u1071 = (((Driver_dDt_dMaterialize.v_missingDepModules dtb_u_u1053) dtb_u_u1070) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1055)) in (let dtb_u_u1072 = (if ((B_dData_dList.v_length dtb_u_u1071) > 0) then (Base_dObs.v_obsMark "vuna.lsp.goals.fallback") else 0) in (if ((B_dData_dList.v_length dtb_u_u1071) > 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = false; B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dDriver.v_dtElabInfoEmpty; B_dData_dTuple.f_Tuple3_t3_u2 = cache })) else (match (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u1055) dtb_u_u1070)) dtb_u_u1069) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1073) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1073))
  | Base_dDiag.C_Check_OkC (dtb_u_u1074) -> (match (((((v_dtElabIncrementalCore ctx) dtb_u_u1074) (((Driver_dDt_dMaterialize.v_materializedDeps dtb_u_u1053) (Driver_dDt_dCore.v_resolvedParts dtb_u_u1074)) depIfaces)) (((Driver_dDt_dMaterialize.v_materializedOwn dtb_u_u1053) (Driver_dDt_dCore.v_resolvedParts dtb_u_u1074)) cleanIfaces)) cache) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1075) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1075))
  | Base_dDiag.C_Check_OkC (dtb_u_u1076) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = true; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1076); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1076) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1065))))))

# 968 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental = (fun (dtb_u_u1077 : string) (dtb_u_u1078 : string) (dtb_u_u1079 : string) (dtb_u_u1084 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1085 : string) (dtb_u_u1086 : string) (dtb_u_u1087 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1088 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1089 : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1094 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1097 = ((((((((((v_dtElabSourceIncremental_u_udirect dtb_u_u1077) dtb_u_u1078) dtb_u_u1079) dtb_u_u1084) dtb_u_u1085) dtb_u_u1086) dtb_u_u1087) dtb_u_u1088) dtb_u_u1089) dtb_u_u1094) in (let dtb_u_u1099 = (let dtb_u_u1101 = dtb_u_u1097 in (match dtb_u_u1101 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1102) -> (match dtb_u_u1102 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1103; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1104; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1105 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1103; B_dData_dTuple.f_Tuple3_t3_u1 = (dtb_u_u1104).Elab_dDriver.f_DtElabInfo_dtElabGoals; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1105 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1106) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1106))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u1099))))))

# 968 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGoalsSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1097 = ((((((((((v_dtElabSourceIncremental_u_udirect nFs) nEnv) nProcess) ctx) label) source) depIfaces) cleanIfaces) cache) _u_ueffTok) in (let dtb_u_u1099 = (let dtb_u_u1101 = dtb_u_u1097 in (match dtb_u_u1101 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1102) -> (match dtb_u_u1102 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1103; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1104; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1105 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1103; B_dData_dTuple.f_Tuple3_t3_u1 = (dtb_u_u1104).Elab_dDriver.f_DtElabInfo_dtElabGoals; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1105 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1106) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1106))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u1099)))

# 982 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental = (fun (dtb_u_u1107 : string) (dtb_u_u1108 : string) (dtb_u_u1109 : string) (dtb_u_u1110 : string) (dtb_u_u1111 : string) (dtb_u_u1118 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1119 : string) (dtb_u_u1120 : string) (dtb_u_u1121 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1122 : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u1127 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1130 = (((((((((((((v_dtCheckSourceIncremental_u_udirect dtb_u_u1107) dtb_u_u1108) dtb_u_u1109) dtb_u_u1110) dtb_u_u1111) dtb_u_u1118) dtb_u_u1119) dtb_u_u1120) dtb_u_u1121) B_dData_dList.C_List_Nil) dtb_u_u1122) true) dtb_u_u1127) in (let dtb_u_u1132 = (let dtb_u_u1134 = dtb_u_u1130 in (match dtb_u_u1134 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1135) -> (match dtb_u_u1135 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb_u_u1136; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1137; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1138; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1139 } -> (match dtb_u_u1138 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1140) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u1140).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1141) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1141))
  | Base_dDiag.C_Check_OkC (dtb_u_u1142) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1136; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1142; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1139 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1136; B_dData_dTuple.f_Tuple3_t3_u1 = ""; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1139 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1143) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1143))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u1132))))))

# 982 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dAux.t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1130 = (((((((((((((v_dtCheckSourceIncremental_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) B_dData_dList.C_List_Nil) cache) true) _u_ueffTok) in (let dtb_u_u1132 = (let dtb_u_u1134 = dtb_u_u1130 in (match dtb_u_u1134 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1135) -> (match dtb_u_u1135 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb_u_u1136; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u1137; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u1138; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u1139 } -> (match dtb_u_u1138 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1140) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u1140).f_CheckedPackage_checkedProgram) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1141) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1141))
  | Base_dDiag.C_Check_OkC (dtb_u_u1142) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1136; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1142; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1139 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1136; B_dData_dTuple.f_Tuple3_t3_u1 = ""; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1139 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1143) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1143))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u1132)))

# 1000 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceChecked = (fun (dtb_u_u1144 : string) (dtb_u_u1145 : string) (dtb_u_u1146 : string) (dtb_u_u1151 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1152 : string) (dtb_u_u1153 : string) -> (Obj.repr ((fun (dtb_u_u1158 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1161 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect dtb_u_u1144) dtb_u_u1151) dtb_u_u1152) dtb_u_u1153) dtb_u_u1158) in (match dtb_u_u1161 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1162) -> (let dtb_u_u1164 = (Base_dDiag.C_Check_ErrC (dtb_u_u1162)) in dtb_u_u1164)
  | Base_dDiag.C_Check_OkC (dtb_u_u1166) -> (let dtb_u_u1174 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1158) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1151)) (let dtb_u_u1176 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1151)) dtb_u_u1166) in (Obj.repr ((fun (dtb_u_u1177 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1176)))))) dtb_u_u1158))
  | _ -> failwith "DT: impossible branch"
))))))

# 1000 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckSourceChecked_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1161 = (((((Loader_dFlatten.v_loadModuleSource_u_udirect nFs) ctx) label) source) _u_ueffTok) in (match dtb_u_u1161 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1162) -> (let dtb_u_u1164 = (Base_dDiag.C_Check_ErrC (dtb_u_u1162)) in dtb_u_u1164)
  | Base_dDiag.C_Check_OkC (dtb_u_u1166) -> (let dtb_u_u1174 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in ((Obj.magic ((v_dtCheckPartsWithProgram (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (let dtb_u_u1176 = ((Loader_dFlatten.v_resolveProjectWith (Frontend_dPackages_dPkg.v_contextRelease ctx)) dtb_u_u1166) in (Obj.repr ((fun (dtb_u_u1177 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1176)))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))

# 256 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckModuleFile = (fun (dtb_u_u1178 : string) (dtb_u_u1179 : string) (dtb_u_u1180 : string) (dtb_u_u1185 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1186 : string) -> (Obj.repr ((fun (dtb_u_u1191 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1194 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1178) dtb_u_u1186) dtb_u_u1191) in (let dtb_u_u1202 = (((((((v_dtCheckSourceChecked_u_udirect dtb_u_u1178) dtb_u_u1179) dtb_u_u1180) dtb_u_u1185) dtb_u_u1186) dtb_u_u1194) dtb_u_u1191) in (let dtb_u_u1204 = (match dtb_u_u1202 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1206) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1206))
  | Base_dDiag.C_Check_OkC (dtb_u_u1207) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1207)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1204)))))))

# 256 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckModuleFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (let dtb_u_u1194 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u1202 = (((((((v_dtCheckSourceChecked_u_udirect nFs) nEnv) nProcess) ctx) path) dtb_u_u1194) _u_ueffTok) in (let dtb_u_u1204 = (match dtb_u_u1202 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1206) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1206))
  | Base_dDiag.C_Check_OkC (dtb_u_u1207) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1207)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1204))))

# 1026 "Vuna/Compiler/Driver/Dt.vuna"
let rec v_findModuleIface = (fun (mc0 : string) (mc1 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__280, dtb__281) -> (if ((Driver_dIface.v_msNameOf dtb__280) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__280)) else ((v_findModuleIface mc0) dtb__281))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1031 "Vuna/Compiler/Driver/Dt.vuna"
let v_ownersOfModule = (fun (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (m : Loader_dModules.t_Module) -> (match ((v_findModuleIface (Loader_dModules.v_moduleNameOf m)) ifaces) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__282) -> ((Driver_dOwner.v_unitOwnersOfCached (Loader_dModules.v_moduleNameOf m)) (Driver_dIface.v_msCachedOf dtb__282))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Driver_dOwner.v_unitOwnersOfDecls (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleDeclsOf m))
  | _ -> failwith "DT: impossible branch"
))

# 1037 "Vuna/Compiler/Driver/Dt.vuna"
let v_unitOwnersOfModules = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> ((B_dData_dList.v_map (v_ownersOfModule ifaces)) modules))

# 1042 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) -> (let roots = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) in (let cdir = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in (((((((((Driver_dSplitGen.v_generateDtSplitProgram nFs) moduleParts) entryDecls) prog) printResult) roots) cdir) extraDefLocs) reuse)))))

# 1042 "Vuna/Compiler/Driver/Dt.vuna"
let v_splitGenerate_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (moduleParts : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1233 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) in (let dtb_u_u1234 = (Frontend_dPackages_dPkg.v_contextDir ctx) in (let dtb_u_u1235 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Dt") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Dt") "cg-generate-start") else 0) in ((Obj.magic (((((((((Driver_dSplitGen.v_generateDtSplitProgram nFs) moduleParts) entryDecls) prog) printResult) dtb_u_u1233) dtb_u_u1234) extraDefLocs) reuse)) _u_ueffTok)))))

# 1050 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental = (fun (dtb_u_u1236 : string) (dtb_u_u1237 : string) (dtb_u_u1238 : string) (dtb_u_u1239 : string) (dtb_u_u1245 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1246 : string) (dtb_u_u1247 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (dtb_u_u1248 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1249 : t_CheckedPackage) (dtb_u_u1250 : bool) (dtb_u_u1251 : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (dtb_u_u1252 : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) -> (let dtb_u_u1253 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1247)) in (let dtb_u_u1254 = ((v_unitOwnersOfModules dtb_u_u1253) dtb_u_u1248) in (Obj.repr ((fun (dtb_u_u1259 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1262 = ((((((((((((v_splitGenerate_u_udirect dtb_u_u1236) dtb_u_u1237) dtb_u_u1238) dtb_u_u1239) dtb_u_u1245) dtb_u_u1254) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1247)) (dtb_u_u1249).f_CheckedPackage_checkedProgram) dtb_u_u1250) dtb_u_u1251) dtb_u_u1252) dtb_u_u1259) in (let dtb_u_u1264 = (match dtb_u_u1262 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1266) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1266))
  | Base_dDiag.C_Check_OkC (dtb_u_u1267) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1267; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1249 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1264))))))))

# 1050 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtGenerateIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (_uentry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (checked : t_CheckedPackage) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u1253 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let dtb_u_u1254 = ((v_unitOwnersOfModules dtb_u_u1253) ifaces) in (let dtb_u_u1262 = ((((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u1254) (B_dData_dTuple_dOps.v_firstOf parts)) (checked).f_CheckedPackage_checkedProgram) printResult) extraDefLocs) reuse) _u_ueffTok) in (let dtb_u_u1264 = (match dtb_u_u1262 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1266) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1266))
  | Base_dDiag.C_Check_OkC (dtb_u_u1267) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1267; B_dData_dTuple.f_Tuple2_t2_u1 = checked }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1264)))))

# 1073 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPrepared = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (pte : t_PreparedTestEntry) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) -> ((((((((((((v_dtGenerateIncremental nFs) nConsole) nEnv) nProcess) ctx) entry) (pte).f_PreparedTestEntry_pteParts) (pte).f_PreparedTestEntry_pteIfaces) (pte).f_PreparedTestEntry_pteChecked) false) B_dData_dList.C_List_Nil) reuse))

# 1073 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPrepared_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (pte : t_PreparedTestEntry) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic ((((((((((((v_dtGenerateIncremental nFs) nConsole) nEnv) nProcess) ctx) entry) (pte).f_PreparedTestEntry_pteParts) (pte).f_PreparedTestEntry_pteIfaces) (pte).f_PreparedTestEntry_pteChecked) false) B_dData_dList.C_List_Nil) reuse)) _u_ueffTok))

# 1077 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental = (fun (dtb_u_u1281 : string) (dtb_u_u1282 : string) (dtb_u_u1283 : string) (dtb_u_u1284 : string) (dtb_u_u1285 : string) (dtb_u_u1286 : string) (dtb_u_u1294 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1295 : string) (dtb_u_u1296 : bool) (dtb_u_u1297 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1298 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1303 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1306 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1281) dtb_u_u1283) dtb_u_u1284) dtb_u_u1294) (C_CheckTarget_TargetEntry (dtb_u_u1295))) dtb_u_u1297) dtb_u_u1298) dtb_u_u1303) in (match dtb_u_u1306 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1307) -> (let dtb_u_u1309 = (Base_dDiag.C_Check_ErrC (dtb_u_u1307)) in dtb_u_u1309)
  | Base_dDiag.C_Check_OkC (dtb_u_u1311) -> (let dtb_u_u1312 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1294) in (let dtb_u_u1313 = (Driver_dDt_dCore.v_resolvedParts dtb_u_u1311) in (let dtb_u_u1314 = (((Driver_dDt_dMaterialize.v_materializedOwn dtb_u_u1312) dtb_u_u1313) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1298)) in (let dtb_u_u1315 = (((Driver_dDt_dMaterialize.v_materializedDeps dtb_u_u1312) dtb_u_u1313) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1297)) in (match ((((v_dtIncrementalChecked dtb_u_u1294) dtb_u_u1311) dtb_u_u1315) dtb_u_u1314) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1316) -> (let dtb_u_u1318 = (Base_dDiag.C_Check_ErrC (dtb_u_u1316)) in dtb_u_u1318)
  | Base_dDiag.C_Check_OkC (dtb_u_u1320) -> ((Obj.magic ((((((((((((v_dtGenerateIncremental dtb_u_u1281) dtb_u_u1282) dtb_u_u1283) dtb_u_u1284) dtb_u_u1294) dtb_u_u1295) dtb_u_u1313) ((B_dData_dList.v_append dtb_u_u1297) dtb_u_u1298)) dtb_u_u1320) dtb_u_u1296) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing)) dtb_u_u1303)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1077 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectIncremental_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1306 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) depIfaces) cleanIfaces) _u_ueffTok) in (match dtb_u_u1306 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1307) -> (let dtb_u_u1309 = (Base_dDiag.C_Check_ErrC (dtb_u_u1307)) in dtb_u_u1309)
  | Base_dDiag.C_Check_OkC (dtb_u_u1311) -> (let dtb_u_u1312 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1313 = (Driver_dDt_dCore.v_resolvedParts dtb_u_u1311) in (let dtb_u_u1314 = (((Driver_dDt_dMaterialize.v_materializedOwn dtb_u_u1312) dtb_u_u1313) (Driver_dIface.v_restoreDefLocsSpans cleanIfaces)) in (let dtb_u_u1315 = (((Driver_dDt_dMaterialize.v_materializedDeps dtb_u_u1312) dtb_u_u1313) (Driver_dIface.v_restoreDefLocsSpans depIfaces)) in (match ((((v_dtIncrementalChecked ctx) dtb_u_u1311) dtb_u_u1315) dtb_u_u1314) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1316) -> (let dtb_u_u1318 = (Base_dDiag.C_Check_ErrC (dtb_u_u1316)) in dtb_u_u1318)
  | Base_dDiag.C_Check_OkC (dtb_u_u1320) -> ((Obj.magic ((((((((((((v_dtGenerateIncremental nFs) nConsole) nEnv) nProcess) ctx) entry) dtb_u_u1313) ((B_dData_dList.v_append depIfaces) cleanIfaces)) dtb_u_u1320) printResult) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1096 "Vuna/Compiler/Driver/Dt.vuna"
let v_testEntryOutcome = (fun (entry : string) (prog : Elab_dTypes.t_DtProgram) -> (match ((Driver_dDt_dInterp.v_mainInfoOfDefs entry) (Elab_dTypes.v_dtProgDefs prog)) with
  | Base_dDiag.C_Check_ErrC (dtb__293) -> (Base_dDiag.C_Check_ErrC (dtb__293))
  | Base_dDiag.C_Check_OkC (dtb__294) -> (if (Driver_dDt_dInterp.v_isPureTestKind (dtb__294).Driver_dDt_dInterp.f_MainInfo_miKind) then (match (Driver_dDt_dInterp.v_evalDtMain prog) with
  | Base_dDiag.C_Check_ErrC (dtb__295) -> (Base_dDiag.C_Check_ErrC (dtb__295))
  | Base_dDiag.C_Check_OkC (dtb__296) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__294).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__296 }))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__294).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dTuple.f_Tuple2_t2_u1 = "" })))
  | _ -> failwith "DT: impossible branch"
))

# 1109 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull = (fun (dtb_u_u1327 : string) (dtb_u_u1328 : string) (dtb_u_u1329 : string) (dtb_u_u1334 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1335 : string) -> (Obj.repr ((fun (dtb_u_u1340 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1343 = ((((((v_dtLoadParts_u_udirect dtb_u_u1327) dtb_u_u1328) dtb_u_u1329) dtb_u_u1334) (C_CheckTarget_TargetEntry (dtb_u_u1335))) dtb_u_u1340) in (let dtb_u_u1345 = (match dtb_u_u1343 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1347) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1347))
  | Base_dDiag.C_Check_OkC (dtb_u_u1348) -> (let dtb_u_u1349 = (Driver_dDt_dCore.v_resolvedParts dtb_u_u1348) in (let dtb_u_u1350 = (Driver_dDt_dCore.v_resolvedWarns dtb_u_u1348) in (let dtb_u_u1351 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1349)) in (let dtb_u_u1352 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1351)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1349)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1352)) (fun (dtb_u_u1353 : Elab_dTypes.t_DtProgram) -> (let dtb_u_u1354 = { f_CheckedPackage_checkedProgram = dtb_u_u1353; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1349); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1349); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = ((B_dData_dList.v_append dtb_u_u1350) (Elab_dTypes.v_dtProgWarnings dtb_u_u1353)) } in ((Base_dCommon.v_bind ((v_testEntryOutcome dtb_u_u1335) dtb_u_u1353)) (fun (dtb_u_u1355 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1355); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1355); f_PreparedTestEntry_pteParts = dtb_u_u1349; f_PreparedTestEntry_pteIfaces = B_dData_dList.C_List_Nil; f_PreparedTestEntry_pteChecked = dtb_u_u1354 })))))))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1345))))))

# 1109 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntryFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1343 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u1345 = (match dtb_u_u1343 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1347) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1347))
  | Base_dDiag.C_Check_OkC (dtb_u_u1348) -> (let dtb_u_u1349 = (Driver_dDt_dCore.v_resolvedParts dtb_u_u1348) in (let dtb_u_u1350 = (Driver_dDt_dCore.v_resolvedWarns dtb_u_u1348) in (let dtb_u_u1351 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1349)) in (let dtb_u_u1352 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1351)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1349)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u1352)) (fun (dtb_u_u1353 : Elab_dTypes.t_DtProgram) -> (let dtb_u_u1354 = { f_CheckedPackage_checkedProgram = dtb_u_u1353; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1349); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1349); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = ((B_dData_dList.v_append dtb_u_u1350) (Elab_dTypes.v_dtProgWarnings dtb_u_u1353)) } in ((Base_dCommon.v_bind ((v_testEntryOutcome entry) dtb_u_u1353)) (fun (dtb_u_u1355 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1355); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1355); f_PreparedTestEntry_pteParts = dtb_u_u1349; f_PreparedTestEntry_pteIfaces = B_dData_dList.C_List_Nil; f_PreparedTestEntry_pteChecked = dtb_u_u1354 })))))))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1345)))

# 1137 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry = (fun (dtb_u_u1356 : string) (dtb_u_u1357 : string) (dtb_u_u1358 : string) (dtb_u_u1363 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1364 : string) (dtb_u_u1365 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1366 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (match dtb_u_u1365 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1367) -> (let dtb_u_u1368 = (Driver_dDt_dMaterialize.v_maybeIfaces dtb_u_u1366) in (Obj.repr ((fun (dtb_u_u1373 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1376 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1356) dtb_u_u1357) dtb_u_u1358) dtb_u_u1363) (C_CheckTarget_TargetEntry (dtb_u_u1364))) dtb_u_u1367) dtb_u_u1368) dtb_u_u1373) in (let dtb_u_u1378 = (match dtb_u_u1376 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1380) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1380))
  | Base_dDiag.C_Check_OkC (dtb_u_u1381) -> (let dtb_u_u1382 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1363) in (let dtb_u_u1383 = (((Driver_dDt_dMaterialize.v_materializedDeps dtb_u_u1382) (Driver_dDt_dCore.v_resolvedParts dtb_u_u1381)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1367)) in (let dtb_u_u1384 = (((Driver_dDt_dMaterialize.v_materializedOwn dtb_u_u1382) (Driver_dDt_dCore.v_resolvedParts dtb_u_u1381)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1368)) in (let dtb_u_u1385 = (((((((v_dtIncrementalCheckedCore dtb_u_u1363) dtb_u_u1381) dtb_u_u1383) dtb_u_u1384) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1385 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1386) -> (match dtb_u_u1386 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1387; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1388; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1389 } -> (match dtb_u_u1388 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1390) -> ((Base_dCommon.v_bind ((v_testEntryOutcome dtb_u_u1364) (dtb_u_u1390).f_CheckedPackage_checkedProgram)) (fun (dtb_u_u1391 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1391); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1391); f_PreparedTestEntry_pteParts = (Driver_dDt_dCore.v_resolvedParts dtb_u_u1381); f_PreparedTestEntry_pteIfaces = ((B_dData_dList.v_append dtb_u_u1367) dtb_u_u1368); f_PreparedTestEntry_pteChecked = dtb_u_u1390 }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1392) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1392))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1378))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_dtEvalTestEntryFull dtb_u_u1356) dtb_u_u1357) dtb_u_u1358) dtb_u_u1363) dtb_u_u1364)
  | _ -> failwith "DT: impossible branch"
))

# 1137 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtEvalTestEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : string) (mc2 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc3 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1367) -> (let dtb_u_u1368 = (Driver_dDt_dMaterialize.v_maybeIfaces mc3) in (let dtb_u_u1376 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) mc0) (C_CheckTarget_TargetEntry (mc1))) dtb_u_u1367) dtb_u_u1368) _u_ueffTok) in (let dtb_u_u1378 = (match dtb_u_u1376 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1380) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1380))
  | Base_dDiag.C_Check_OkC (dtb_u_u1381) -> (let dtb_u_u1382 = (Frontend_dPackages_dPkg.v_contextPackageName mc0) in (let dtb_u_u1383 = (((Driver_dDt_dMaterialize.v_materializedDeps dtb_u_u1382) (Driver_dDt_dCore.v_resolvedParts dtb_u_u1381)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1367)) in (let dtb_u_u1384 = (((Driver_dDt_dMaterialize.v_materializedOwn dtb_u_u1382) (Driver_dDt_dCore.v_resolvedParts dtb_u_u1381)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1368)) in (let dtb_u_u1385 = (((((((v_dtIncrementalCheckedCore mc0) dtb_u_u1381) dtb_u_u1383) dtb_u_u1384) B_dData_dMaybe.C_Maybe_Nothing) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u1385 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1386) -> (match dtb_u_u1386 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u1387; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u1388; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u1389 } -> (match dtb_u_u1388 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1390) -> ((Base_dCommon.v_bind ((v_testEntryOutcome mc1) (dtb_u_u1390).f_CheckedPackage_checkedProgram)) (fun (dtb_u_u1391 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1391); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1391); f_PreparedTestEntry_pteParts = (Driver_dDt_dCore.v_resolvedParts dtb_u_u1381); f_PreparedTestEntry_pteIfaces = ((B_dData_dList.v_append dtb_u_u1367) dtb_u_u1368); f_PreparedTestEntry_pteChecked = dtb_u_u1390 }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1392) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1392))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1378)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_dtEvalTestEntryFull nFs) nEnv) nProcess) mc0) mc1)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1160 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsWithIfaces = (fun (dtb_u_u1393 : string) (dtb_u_u1394 : string) (dtb_u_u1395 : string) (dtb_u_u1400 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1401 : t_CheckTarget) (dtb_u_u1402 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dtb_u_u1403 = (Driver_dDt_dElabStart.v_modulesOfIfaces dtb_u_u1402) in (Obj.repr ((fun (dtb_u_u1408 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1411 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") dtb_u_u1408) in (let dtb_u_u1417 = Obj.obj ((match dtb_u_u1401 with
  | C_CheckTarget_TargetEntry (dtb_u_u1419) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded dtb_u_u1393) dtb_u_u1400) dtb_u_u1419) dtb_u_u1403)
  | C_CheckTarget_TargetEntryNoExports (dtb_u_u1420) -> ((((Loader_dFlatten.v_loadProjectWithPreloadedNoExports dtb_u_u1393) dtb_u_u1400) dtb_u_u1420) dtb_u_u1403)
  | C_CheckTarget_TargetModules (dtb_u_u1421) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded dtb_u_u1393) dtb_u_u1400) dtb_u_u1421) dtb_u_u1403)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1422 = (dtb_u_u1417 dtb_u_u1408) in (match dtb_u_u1422 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1423) -> (let dtb_u_u1425 = (Base_dDiag.C_Check_ErrC (dtb_u_u1423)) in dtb_u_u1425)
  | Base_dDiag.C_Check_OkC (dtb_u_u1427) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1400)) dtb_u_u1427) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1428; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1429 } -> (let dtb_u_u1437 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") dtb_u_u1408) in (let dtb_u_u1439 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease dtb_u_u1400)) ((Driver_dDt_dMaterialize.v_preloadKeepOf dtb_u_u1402) dtb_u_u1429)) dtb_u_u1428) in dtb_u_u1439))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1160 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtLoadTargetPartsWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1403 = (Driver_dDt_dElabStart.v_modulesOfIfaces ifaces) in (let dtb_u_u1411 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.load") _u_ueffTok) in (let dtb_u_u1417 = Obj.obj ((match target with
  | C_CheckTarget_TargetEntry (dtb_u_u1419) -> ((((Loader_dFlatten.v_loadProjectWithPreloaded nFs) ctx) dtb_u_u1419) dtb_u_u1403)
  | C_CheckTarget_TargetEntryNoExports (dtb_u_u1420) -> ((((Loader_dFlatten.v_loadProjectWithPreloadedNoExports nFs) ctx) dtb_u_u1420) dtb_u_u1403)
  | C_CheckTarget_TargetModules (dtb_u_u1421) -> ((((Loader_dFlatten.v_loadProjectModulesWithPreloaded nFs) ctx) dtb_u_u1421) dtb_u_u1403)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1422 = (dtb_u_u1417 _u_ueffTok) in (match dtb_u_u1422 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1423) -> (let dtb_u_u1425 = (Base_dDiag.C_Check_ErrC (dtb_u_u1423)) in dtb_u_u1425)
  | Base_dDiag.C_Check_OkC (dtb_u_u1427) -> (match ((Driver_dDt_dVisibility.v_filterProjectToImports (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1427) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1428; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1429 } -> (let dtb_u_u1437 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.resolve") _u_ueffTok) in (let dtb_u_u1439 = (((Loader_dFlatten.v_resolveProjectKeeping (Frontend_dPackages_dPkg.v_contextRelease ctx)) ((Driver_dDt_dMaterialize.v_preloadKeepOf ifaces) dtb_u_u1429)) dtb_u_u1428) in dtb_u_u1439))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 1213 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith = (fun (dtb_u_u1441 : string) (dtb_u_u1442 : string) (dtb_u_u1443 : string) (dtb_u_u1444 : string) (dtb_u_u1450 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1451 : string) (dtb_u_u1452 : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (dtb_u_u1453 : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (dtb_u_u1454 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1455 : bool) (dtb_u_u1456 : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> (let dtb_u_u1457 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1450) in (let dtb_u_u1458 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1452)) in (let dtb_u_u1459 = ((B_dData_dList.v_filter (fun (dtb_u_u1485 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1485) = dtb_u_u1457))) dtb_u_u1458) in (let dtb_u_u1460 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1459)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1452)) in (let dtb_u_u1461 = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) dtb_u_u1454) in (let dtb_u_u1462 = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) dtb_u_u1454) in (let dtb_u_u1463 = (Driver_dDt_dElabStart.v_depStartOf dtb_u_u1453) in (match (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf dtb_u_u1463)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1463)) dtb_u_u1461) dtb_u_u1462) dtb_u_u1460) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1464) -> (let dtb_u_u1466 = (Base_dDiag.C_Check_ErrC (dtb_u_u1464)) in (Obj.repr ((fun (dtb_u_u1467 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1466))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1468) -> (let dtb_u_u1469 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) dtb_u_u1453)) (Elab_dTypes.v_dtProgDatas dtb_u_u1468)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) dtb_u_u1453)) (Elab_dTypes.v_dtProgDefs dtb_u_u1468)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1468); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1468); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1468); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1468); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1468); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1468).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1468).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1468) } in (let dtb_u_u1470 = ((v_unitOwnersOfModules dtb_u_u1458) dtb_u_u1454) in (let dtb_u_u1471 = { f_CheckedPackage_checkedProgram = dtb_u_u1468; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1452); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1452); f_CheckedPackage_checkedInherited = (Driver_dDt_dCore.v_cachedNamesOf dtb_u_u1453); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1468) } in (Obj.repr ((fun (dtb_u_u1476 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1479 = ((((((((((((v_splitGenerate_u_udirect dtb_u_u1441) dtb_u_u1442) dtb_u_u1443) dtb_u_u1444) dtb_u_u1450) dtb_u_u1470) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1452)) dtb_u_u1469) dtb_u_u1455) dtb_u_u1456) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u1476) in (let dtb_u_u1481 = (match dtb_u_u1479 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1483) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1483))
  | Base_dDiag.C_Check_OkC (dtb_u_u1484) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1484; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1471 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1481))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1213 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitPartsOursWith_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (_uentry : string) (parts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (deps : Driver_dCache.t_CachedProgram B_dData_dList.t_List) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (printResult : bool) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1457 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1458 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf parts)) in (let dtb_u_u1459 = ((B_dData_dList.v_filter (fun (dtb_u_u1485 : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf dtb_u_u1485) = dtb_u_u1457))) dtb_u_u1458) in (let dtb_u_u1460 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1459)) (B_dData_dTuple_dOps.v_firstOf parts)) in (let dtb_u_u1461 = ((B_dData_dList.v_concatMap Driver_dIface.v_msRecordsOf) ifaces) in (let dtb_u_u1462 = ((B_dData_dList.v_concatMap Driver_dIface.v_msPreparedOf) ifaces) in (let dtb_u_u1463 = (Driver_dDt_dElabStart.v_depStartOf deps) in (match (((((v_dtElabFullWithPrepared (B_dData_dTuple_dOps.v_firstOf dtb_u_u1463)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1463)) dtb_u_u1461) dtb_u_u1462) dtb_u_u1460) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1464) -> (let dtb_u_u1466 = (Base_dDiag.C_Check_ErrC (dtb_u_u1464)) in dtb_u_u1466)
  | Base_dDiag.C_Check_OkC (dtb_u_u1468) -> (let dtb_u_u1469 = { Elab_dTypes.f_DtProgram_dtProgDatas = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDatas) deps)) (Elab_dTypes.v_dtProgDatas dtb_u_u1468)); Elab_dTypes.f_DtProgram_dtProgDefs = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Driver_dCache.v_cachedDefs) deps)) (Elab_dTypes.v_dtProgDefs dtb_u_u1468)); Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_dtProgGoals dtb_u_u1468); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols dtb_u_u1468); Elab_dTypes.f_DtProgram_dtProgGlobals = (Elab_dTypes.v_dtProgGlobals dtb_u_u1468); Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_dtProgInsts dtb_u_u1468); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_dtProgClasses dtb_u_u1468); Elab_dTypes.f_DtProgram_dtProgNext = (dtb_u_u1468).Elab_dTypes.f_DtProgram_dtProgNext; Elab_dTypes.f_DtProgram_dtProgDepths = (dtb_u_u1468).Elab_dTypes.f_DtProgram_dtProgDepths; Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1468) } in (let dtb_u_u1470 = ((v_unitOwnersOfModules dtb_u_u1458) ifaces) in (let dtb_u_u1471 = { f_CheckedPackage_checkedProgram = dtb_u_u1468; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf parts); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf parts); f_CheckedPackage_checkedInherited = (Driver_dDt_dCore.v_cachedNamesOf deps); f_CheckedPackage_checkedWarnings = (Elab_dTypes.v_dtProgWarnings dtb_u_u1468) } in (let dtb_u_u1479 = ((((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u1470) (B_dData_dTuple_dOps.v_firstOf parts)) dtb_u_u1469) printResult) extraDefLocs) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok) in (let dtb_u_u1481 = (match dtb_u_u1479 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1483) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1483))
  | Base_dDiag.C_Check_OkC (dtb_u_u1484) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1484; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1471 }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1481)))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1196 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces = (fun (dtb_u_u1486 : string) (dtb_u_u1487 : string) (dtb_u_u1488 : string) (dtb_u_u1489 : string) (dtb_u_u1495 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1496 : string) (dtb_u_u1497 : bool) (dtb_u_u1498 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1503 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1506 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1503) in (let dtb_u_u1514 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect dtb_u_u1486) dtb_u_u1488) dtb_u_u1489) dtb_u_u1495) (C_CheckTarget_TargetEntry (dtb_u_u1496))) dtb_u_u1498) dtb_u_u1503) in (let dtb_u_u1520 = Obj.obj ((match dtb_u_u1514 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1522) -> (Obj.magic (let dtb_u_u1524 = (Base_dDiag.C_Check_ErrC (dtb_u_u1522)) in (Obj.repr ((fun (dtb_u_u1525 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1524)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1526) -> (let dtb_u_u1527 = (Driver_dDt_dElabStart.v_depProgramsOf (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1495)) (Driver_dDt_dCore.v_resolvedParts dtb_u_u1526)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1498))) in (((((((((((v_dtSplitPartsOursWith dtb_u_u1486) dtb_u_u1487) dtb_u_u1488) dtb_u_u1489) dtb_u_u1495) dtb_u_u1496) (Driver_dDt_dCore.v_resolvedParts dtb_u_u1526)) dtb_u_u1527) dtb_u_u1498) dtb_u_u1497) B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1528 = (dtb_u_u1520 dtb_u_u1503) in (let dtb_u_u1536 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") dtb_u_u1503) in (let dtb_u_u1538 = dtb_u_u1528 in dtb_u_u1538))))))))))

# 1196 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectWithIfaces_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1506 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1514 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) ifaces) _u_ueffTok) in (let dtb_u_u1520 = Obj.obj ((match dtb_u_u1514 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1522) -> (Obj.magic (let dtb_u_u1524 = (Base_dDiag.C_Check_ErrC (dtb_u_u1522)) in (Obj.repr ((fun (dtb_u_u1525 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1524)))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1526) -> (let dtb_u_u1527 = (Driver_dDt_dElabStart.v_depProgramsOf (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Driver_dDt_dCore.v_resolvedParts dtb_u_u1526)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in (((((((((((v_dtSplitPartsOursWith nFs) nConsole) nEnv) nProcess) ctx) entry) (Driver_dDt_dCore.v_resolvedParts dtb_u_u1526)) dtb_u_u1527) ifaces) printResult) B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1528 = (dtb_u_u1520 _u_ueffTok) in (let dtb_u_u1536 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.codegen.split") _u_ueffTok) in (let dtb_u_u1538 = dtb_u_u1528 in dtb_u_u1538)))))))

# 1258 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts = (fun (dtb_u_u1540 : string) (dtb_u_u1541 : string) (dtb_u_u1542 : string) (dtb_u_u1543 : string) (dtb_u_u1549 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1550 : string) (dtb_u_u1551 : bool) -> (Obj.repr ((fun (dtb_u_u1556 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1559 = ((((((v_dtLoadParts_u_udirect dtb_u_u1540) dtb_u_u1542) dtb_u_u1543) dtb_u_u1549) (C_CheckTarget_TargetEntry (dtb_u_u1550))) dtb_u_u1556) in (match dtb_u_u1559 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1560) -> (let dtb_u_u1562 = (Base_dDiag.C_Check_ErrC (dtb_u_u1560)) in dtb_u_u1562)
  | Base_dDiag.C_Check_OkC (dtb_u_u1564) -> (let dtb_u_u1565 = (Driver_dDt_dCore.v_resolvedParts dtb_u_u1564) in (let dtb_u_u1566 = (Driver_dDt_dCore.v_resolvedWarns dtb_u_u1564) in (let dtb_u_u1567 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1565)) in (let dtb_u_u1568 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1567)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1565)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1568) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1569) -> (let dtb_u_u1571 = (Base_dDiag.C_Check_ErrC (dtb_u_u1569)) in dtb_u_u1571)
  | Base_dDiag.C_Check_OkC (dtb_u_u1573) -> (let dtb_u_u1581 = ((((((((((((v_splitGenerate_u_udirect dtb_u_u1540) dtb_u_u1541) dtb_u_u1542) dtb_u_u1543) dtb_u_u1549) ((v_unitOwnersOfModules dtb_u_u1567) B_dData_dList.C_List_Nil)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1565)) dtb_u_u1573) dtb_u_u1551) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u1556) in (let dtb_u_u1583 = (match dtb_u_u1581 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1585) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1585))
  | Base_dDiag.C_Check_OkC (dtb_u_u1586) -> (let dtb_u_u1587 = ((B_dData_dList.v_append dtb_u_u1566) (Elab_dTypes.v_dtProgWarnings dtb_u_u1573)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1586; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1573; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1565); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1565); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1587 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1583))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1258 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtSplitProjectParts_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) _u_ueffTok -> (let dtb_u_u1559 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (match dtb_u_u1559 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1560) -> (let dtb_u_u1562 = (Base_dDiag.C_Check_ErrC (dtb_u_u1560)) in dtb_u_u1562)
  | Base_dDiag.C_Check_OkC (dtb_u_u1564) -> (let dtb_u_u1565 = (Driver_dDt_dCore.v_resolvedParts dtb_u_u1564) in (let dtb_u_u1566 = (Driver_dDt_dCore.v_resolvedWarns dtb_u_u1564) in (let dtb_u_u1567 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u1565)) in (let dtb_u_u1568 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u1567)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1565)) in (match (Elab_dDriver.v_elabProgramFull dtb_u_u1568) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1569) -> (let dtb_u_u1571 = (Base_dDiag.C_Check_ErrC (dtb_u_u1569)) in dtb_u_u1571)
  | Base_dDiag.C_Check_OkC (dtb_u_u1573) -> (let dtb_u_u1581 = ((((((((((((v_splitGenerate_u_udirect nFs) nConsole) nEnv) nProcess) ctx) ((v_unitOwnersOfModules dtb_u_u1567) B_dData_dList.C_List_Nil)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1565)) dtb_u_u1573) printResult) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing) _u_ueffTok) in (let dtb_u_u1583 = (match dtb_u_u1581 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1585) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1585))
  | Base_dDiag.C_Check_OkC (dtb_u_u1586) -> (let dtb_u_u1587 = ((B_dData_dList.v_append dtb_u_u1566) (Elab_dTypes.v_dtProgWarnings dtb_u_u1573)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1586; B_dData_dTuple.f_Tuple2_t2_u1 = { f_CheckedPackage_checkedProgram = dtb_u_u1573; f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1565); f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1565); f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; f_CheckedPackage_checkedWarnings = dtb_u_u1587 } })))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1583))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1288 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarnsPair = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (let checked = (B_dData_dTuple_dOps.v_secondOf p) in (let prog = (checked).f_CheckedPackage_checkedProgram in (let warns = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) (((((Driver_dDt_dWarn.v_unusedWarns ctx) (checked).f_CheckedPackage_checkedModules) (Driver_dDt_dCore.v_instSymsOf prog)) (Elab_dTypes.v_dtProgDatas prog)) (Elab_dTypes.v_dtProgDefs prog))) in { B_dData_dTuple.f_Tuple2_t2_u0 = warns; B_dData_dTuple.f_Tuple2_t2_u1 = { checked with f_CheckedPackage_checkedWarnings = warns } }))))

# 1011 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetIncrementalParts = (fun (dtb_u_u1593 : string) (dtb_u_u1594 : string) (dtb_u_u1595 : string) (dtb_u_u1600 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1601 : t_CheckTarget) (dtb_u_u1602 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1603 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1608 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1611 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u1593) dtb_u_u1594) dtb_u_u1595) dtb_u_u1600) dtb_u_u1601) dtb_u_u1602) dtb_u_u1603) dtb_u_u1608) in (let dtb_u_u1613 = (match dtb_u_u1611 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1615) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1615))
  | Base_dDiag.C_Check_OkC (dtb_u_u1616) -> (match ((((v_dtIncrementalChecked dtb_u_u1600) dtb_u_u1616) (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1600)) (Driver_dDt_dCore.v_resolvedParts dtb_u_u1616)) dtb_u_u1602)) (((Driver_dDt_dMaterialize.v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1600)) (Driver_dDt_dCore.v_resolvedParts dtb_u_u1616)) dtb_u_u1603)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1617) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1617))
  | Base_dDiag.C_Check_OkC (dtb_u_u1618) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair dtb_u_u1600) { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u1618).f_CheckedPackage_checkedWarnings; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1618 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1613))))))

# 1011 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetIncrementalParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cleanIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1611 = ((((((((v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) ctx) target) depIfaces) cleanIfaces) _u_ueffTok) in (let dtb_u_u1613 = (match dtb_u_u1611 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1615) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1615))
  | Base_dDiag.C_Check_OkC (dtb_u_u1616) -> (match ((((v_dtIncrementalChecked ctx) dtb_u_u1616) (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Driver_dDt_dCore.v_resolvedParts dtb_u_u1616)) depIfaces)) (((Driver_dDt_dMaterialize.v_materializedOwn (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Driver_dDt_dCore.v_resolvedParts dtb_u_u1616)) cleanIfaces)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1617) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1617))
  | Base_dDiag.C_Check_OkC (dtb_u_u1618) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u1618).f_CheckedPackage_checkedWarnings; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1618 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1613)))

# 1180 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetWithIfacesParts = (fun (dtb_u_u1619 : string) (dtb_u_u1620 : string) (dtb_u_u1621 : string) (dtb_u_u1626 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1627 : t_CheckTarget) (dtb_u_u1628 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1633 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1636 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect dtb_u_u1619) dtb_u_u1620) dtb_u_u1621) dtb_u_u1626) dtb_u_u1627) dtb_u_u1628) dtb_u_u1633) in (let dtb_u_u1638 = (match dtb_u_u1636 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1640) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1640))
  | Base_dDiag.C_Check_OkC (dtb_u_u1641) -> (let dtb_u_u1642 = (Driver_dDt_dElabStart.v_depProgramsOf (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1626)) (Driver_dDt_dCore.v_resolvedParts dtb_u_u1641)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u1628))) in ((Base_dCommon.v_bind ((((v_dtCheckOursParts dtb_u_u1626) dtb_u_u1641) dtb_u_u1642) dtb_u_u1628)) (fun (dtb_u_u1643 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair dtb_u_u1626) dtb_u_u1643))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1638))))))

# 1180 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetWithIfacesParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1636 = (((((((v_dtLoadTargetPartsWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) target) ifaces) _u_ueffTok) in (let dtb_u_u1638 = (match dtb_u_u1636 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1640) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1640))
  | Base_dDiag.C_Check_OkC (dtb_u_u1641) -> (let dtb_u_u1642 = (Driver_dDt_dElabStart.v_depProgramsOf (((Driver_dDt_dMaterialize.v_materializedDeps (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Driver_dDt_dCore.v_resolvedParts dtb_u_u1641)) (Driver_dIface.v_restoreDefLocsSpans ifaces))) in ((Base_dCommon.v_bind ((((v_dtCheckOursParts ctx) dtb_u_u1641) dtb_u_u1642) ifaces)) (fun (dtb_u_u1643 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) dtb_u_u1643))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1638)))

# 1299 "Vuna/Compiler/Driver/Dt.vuna"
let v_addUnusedWarns = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (r : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiag.t_Check) -> ((Base_dCommon.v_bind r) (fun (p : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, t_CheckedPackage) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC (((v_addUnusedWarnsPair ctx) p))))))

# 179 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetParts = (fun (dtb_u_u1647 : string) (dtb_u_u1648 : string) (dtb_u_u1649 : string) (dtb_u_u1654 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1655 : t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u1660 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1663 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1654)) (((((v_dtLoadParts dtb_u_u1647) dtb_u_u1648) dtb_u_u1649) dtb_u_u1654) dtb_u_u1655)) dtb_u_u1660) in (let dtb_u_u1665 = ((v_addUnusedWarns dtb_u_u1654) dtb_u_u1663) in dtb_u_u1665))))))

# 179 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckTargetParts_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : t_CheckTarget) _u_ueffTok -> (let dtb_u_u1663 = (((v_dtCheckPartsWithProgram_u_udirect (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (((((v_dtLoadParts nFs) nEnv) nProcess) ctx) target)) _u_ueffTok) in (let dtb_u_u1665 = ((v_addUnusedWarns ctx) dtb_u_u1663) in dtb_u_u1665)))

# 1306 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering = (fun (dtb_u_u1667 : string) (dtb_u_u1668 : string) (dtb_u_u1669 : string) (dtb_u_u1674 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1675 : string) -> (Obj.repr ((fun (dtb_u_u1680 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1683 = ((((((v_dtLoad_u_udirect dtb_u_u1667) dtb_u_u1668) dtb_u_u1669) dtb_u_u1674) dtb_u_u1675) dtb_u_u1680) in (let dtb_u_u1685 = (match dtb_u_u1683 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1687) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1687))
  | Base_dDiag.C_Check_OkC (dtb_u_u1688) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u1688))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1685))))))

# 1306 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u1683 = ((((((v_dtLoad_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u1685 = (match dtb_u_u1683 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1687) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1687))
  | Base_dDiag.C_Check_OkC (dtb_u_u1688) -> (Elab_dDriver.v_elabProgramErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u1688))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1685)))

# 1317 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering = (fun (dtb_u_u1689 : string) (dtb_u_u1690 : string) (dtb_u_u1691 : string) (dtb_u_u1696 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1697 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1702 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1705 = ((((((v_dtLoadParts_u_udirect dtb_u_u1689) dtb_u_u1690) dtb_u_u1691) dtb_u_u1696) (C_CheckTarget_TargetModules (dtb_u_u1697))) dtb_u_u1702) in (let dtb_u_u1707 = (match dtb_u_u1705 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1709) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1709))
  | Base_dDiag.C_Check_OkC (dtb_u_u1710) -> (Elab_dDriver.v_elabProgramErrors (Driver_dDt_dCore.v_dtProjectDecls (Driver_dDt_dCore.v_resolvedParts dtb_u_u1710)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1707))))))

# 1317 "Vuna/Compiler/Driver/Dt.vuna"
let v_dtCheckLibraryRecovering_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1705 = ((((((v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (C_CheckTarget_TargetModules (names))) _u_ueffTok) in (let dtb_u_u1707 = (match dtb_u_u1705 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1709) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1709))
  | Base_dDiag.C_Check_OkC (dtb_u_u1710) -> (Elab_dDriver.v_elabProgramErrors (Driver_dDt_dCore.v_dtProjectDecls (Driver_dDt_dCore.v_resolvedParts dtb_u_u1710)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1707)))

# 69 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedProgram = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__371; f_CheckedPackage_checkedModules = dtb__372; f_CheckedPackage_checkedEntryDecls = dtb__373; f_CheckedPackage_checkedInherited = dtb__374; f_CheckedPackage_checkedWarnings = dtb__375 } -> dtb__371
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedModules = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__376; f_CheckedPackage_checkedModules = dtb__377; f_CheckedPackage_checkedEntryDecls = dtb__378; f_CheckedPackage_checkedInherited = dtb__379; f_CheckedPackage_checkedWarnings = dtb__380 } -> dtb__377
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedEntryDecls = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__381; f_CheckedPackage_checkedModules = dtb__382; f_CheckedPackage_checkedEntryDecls = dtb__383; f_CheckedPackage_checkedInherited = dtb__384; f_CheckedPackage_checkedWarnings = dtb__385 } -> dtb__383
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedInherited = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__386; f_CheckedPackage_checkedModules = dtb__387; f_CheckedPackage_checkedEntryDecls = dtb__388; f_CheckedPackage_checkedInherited = dtb__389; f_CheckedPackage_checkedWarnings = dtb__390 } -> dtb__389
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vuna/Compiler/Driver/Dt.vuna"
let v_checkedWarnings = (fun (p : t_CheckedPackage) -> (match p with
  | { f_CheckedPackage_checkedProgram = dtb__391; f_CheckedPackage_checkedModules = dtb__392; f_CheckedPackage_checkedEntryDecls = dtb__393; f_CheckedPackage_checkedInherited = dtb__394; f_CheckedPackage_checkedWarnings = dtb__395 } -> dtb__395
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteKind = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__396; f_PreparedTestEntry_pteOutput = dtb__397; f_PreparedTestEntry_pteParts = dtb__398; f_PreparedTestEntry_pteIfaces = dtb__399; f_PreparedTestEntry_pteChecked = dtb__400 } -> dtb__396
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteOutput = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__401; f_PreparedTestEntry_pteOutput = dtb__402; f_PreparedTestEntry_pteParts = dtb__403; f_PreparedTestEntry_pteIfaces = dtb__404; f_PreparedTestEntry_pteChecked = dtb__405 } -> dtb__402
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteParts = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__406; f_PreparedTestEntry_pteOutput = dtb__407; f_PreparedTestEntry_pteParts = dtb__408; f_PreparedTestEntry_pteIfaces = dtb__409; f_PreparedTestEntry_pteChecked = dtb__410 } -> dtb__408
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteIfaces = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__411; f_PreparedTestEntry_pteOutput = dtb__412; f_PreparedTestEntry_pteParts = dtb__413; f_PreparedTestEntry_pteIfaces = dtb__414; f_PreparedTestEntry_pteChecked = dtb__415 } -> dtb__414
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Driver/Dt.vuna"
let v_pteChecked = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__416; f_PreparedTestEntry_pteOutput = dtb__417; f_PreparedTestEntry_pteParts = dtb__418; f_PreparedTestEntry_pteIfaces = dtb__419; f_PreparedTestEntry_pteChecked = dtb__420 } -> dtb__420
  | _ -> failwith "DT: impossible branch"
))

# 759 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartEc = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__421; f_DtIncrSetup_dsStartGlobals = dtb__422; f_DtIncrSetup_dsTermRecords = dtb__423; f_DtIncrSetup_dsPrepared = dtb__424; f_DtIncrSetup_dsDecls = dtb__425; f_DtIncrSetup_dsWarns = dtb__426; f_DtIncrSetup_dsDepCps = dtb__427; f_DtIncrSetup_dsCleanCps = dtb__428; f_DtIncrSetup_dsNext = dtb__429 } -> dtb__421
  | _ -> failwith "DT: impossible branch"
))

# 760 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsStartGlobals = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__430; f_DtIncrSetup_dsStartGlobals = dtb__431; f_DtIncrSetup_dsTermRecords = dtb__432; f_DtIncrSetup_dsPrepared = dtb__433; f_DtIncrSetup_dsDecls = dtb__434; f_DtIncrSetup_dsWarns = dtb__435; f_DtIncrSetup_dsDepCps = dtb__436; f_DtIncrSetup_dsCleanCps = dtb__437; f_DtIncrSetup_dsNext = dtb__438 } -> dtb__431
  | _ -> failwith "DT: impossible branch"
))

# 761 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsTermRecords = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__439; f_DtIncrSetup_dsStartGlobals = dtb__440; f_DtIncrSetup_dsTermRecords = dtb__441; f_DtIncrSetup_dsPrepared = dtb__442; f_DtIncrSetup_dsDecls = dtb__443; f_DtIncrSetup_dsWarns = dtb__444; f_DtIncrSetup_dsDepCps = dtb__445; f_DtIncrSetup_dsCleanCps = dtb__446; f_DtIncrSetup_dsNext = dtb__447 } -> dtb__441
  | _ -> failwith "DT: impossible branch"
))

# 762 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsPrepared = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__448; f_DtIncrSetup_dsStartGlobals = dtb__449; f_DtIncrSetup_dsTermRecords = dtb__450; f_DtIncrSetup_dsPrepared = dtb__451; f_DtIncrSetup_dsDecls = dtb__452; f_DtIncrSetup_dsWarns = dtb__453; f_DtIncrSetup_dsDepCps = dtb__454; f_DtIncrSetup_dsCleanCps = dtb__455; f_DtIncrSetup_dsNext = dtb__456 } -> dtb__451
  | _ -> failwith "DT: impossible branch"
))

# 763 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDecls = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__457; f_DtIncrSetup_dsStartGlobals = dtb__458; f_DtIncrSetup_dsTermRecords = dtb__459; f_DtIncrSetup_dsPrepared = dtb__460; f_DtIncrSetup_dsDecls = dtb__461; f_DtIncrSetup_dsWarns = dtb__462; f_DtIncrSetup_dsDepCps = dtb__463; f_DtIncrSetup_dsCleanCps = dtb__464; f_DtIncrSetup_dsNext = dtb__465 } -> dtb__461
  | _ -> failwith "DT: impossible branch"
))

# 764 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsWarns = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__466; f_DtIncrSetup_dsStartGlobals = dtb__467; f_DtIncrSetup_dsTermRecords = dtb__468; f_DtIncrSetup_dsPrepared = dtb__469; f_DtIncrSetup_dsDecls = dtb__470; f_DtIncrSetup_dsWarns = dtb__471; f_DtIncrSetup_dsDepCps = dtb__472; f_DtIncrSetup_dsCleanCps = dtb__473; f_DtIncrSetup_dsNext = dtb__474 } -> dtb__471
  | _ -> failwith "DT: impossible branch"
))

# 765 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsDepCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__475; f_DtIncrSetup_dsStartGlobals = dtb__476; f_DtIncrSetup_dsTermRecords = dtb__477; f_DtIncrSetup_dsPrepared = dtb__478; f_DtIncrSetup_dsDecls = dtb__479; f_DtIncrSetup_dsWarns = dtb__480; f_DtIncrSetup_dsDepCps = dtb__481; f_DtIncrSetup_dsCleanCps = dtb__482; f_DtIncrSetup_dsNext = dtb__483 } -> dtb__481
  | _ -> failwith "DT: impossible branch"
))

# 766 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsCleanCps = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__484; f_DtIncrSetup_dsStartGlobals = dtb__485; f_DtIncrSetup_dsTermRecords = dtb__486; f_DtIncrSetup_dsPrepared = dtb__487; f_DtIncrSetup_dsDecls = dtb__488; f_DtIncrSetup_dsWarns = dtb__489; f_DtIncrSetup_dsDepCps = dtb__490; f_DtIncrSetup_dsCleanCps = dtb__491; f_DtIncrSetup_dsNext = dtb__492 } -> dtb__491
  | _ -> failwith "DT: impossible branch"
))

# 767 "Vuna/Compiler/Driver/Dt.vuna"
let v_dsNext = (fun (p : t_DtIncrSetup) -> (match p with
  | { f_DtIncrSetup_dsStartEc = dtb__493; f_DtIncrSetup_dsStartGlobals = dtb__494; f_DtIncrSetup_dsTermRecords = dtb__495; f_DtIncrSetup_dsPrepared = dtb__496; f_DtIncrSetup_dsDecls = dtb__497; f_DtIncrSetup_dsWarns = dtb__498; f_DtIncrSetup_dsDepCps = dtb__499; f_DtIncrSetup_dsCleanCps = dtb__500; f_DtIncrSetup_dsNext = dtb__501 } -> dtb__501
  | _ -> failwith "DT: impossible branch"
))
